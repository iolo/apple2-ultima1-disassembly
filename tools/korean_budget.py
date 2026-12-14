"""Trial link and placement for the reviewed Korean release."""

import json
import re
import subprocess
from collections import Counter, defaultdict

if __package__:
    from . import build
    from . import korean as ko
else:
    import build
    import korean as ko

ROOT, KO = ko.ROOT, ko.KO
require = ko.require
MI = "MI.U1"
TAIL = 0x7CA8
BANK = 0xD400
TABLES = {
    "vocabulary": (5, 21, 37, 47, 58, 64, 69, 80, 106),
    "court": (6,),
    "shops": (8, 16, 24, 32, 40),
    "signs": (3, 7),
    "creatures": (46,),
    "dungeon_words": (4,),
}
LIMITS = {0x76D6: 0x77D8, 0x7917: 0x7BB0}
OPS = {"line": 124, "fresh": 125, "indent": 126, "key:item": 97, "number:price": 48}


def word(n):
    return n.to_bytes(2, "little")


def font_data(chars):
    font = KO / "font"
    source = json.loads((font / "source.json").read_text())
    for path, digest in source["files"].items():
        require(build.digest((font / path).read_bytes()) == digest, path)
    glyphs = {}
    for block in (font / "GalmuriMono7.bdf").read_text().split("STARTCHAR ")[1:]:
        codepoint = int(block.split("ENCODING ")[1].splitlines()[0])
        if not 0xAC00 <= codepoint <= 0xD7A3:
            continue
        ch = chr(codepoint)
        if ch not in chars:
            continue
        w, h, x, y = map(int, block.split("BBX ")[1].splitlines()[0].split())
        pixels = block.split("BITMAP\n")[1].split("ENDCHAR")[0].splitlines()
        require(len(pixels) == h, ch)
        rows = bytearray(8)
        for j, line in enumerate(pixels):
            for i in range(w):
                if int(line, 16) & (1 << (8 * ((w + 7) // 8) - 1 - i)):
                    row = 7 - y - h + j
                    require(0 <= row < 8 and 0 <= x + i < 7, "7x8 overflow " + ch)
                    rows[row] |= 1 << (x + i)
        require(any(rows), "blank glyph " + ch)
        glyphs[ch] = bytes(rows)
    require(chars == glyphs.keys(), "uncovered " + str(chars - glyphs.keys()))
    return source, glyphs


def encode(text, ids):
    buf = bytearray()
    for i, part in enumerate(ko.TOKEN.split(text)):
        if i % 2:
            if part.startswith("space:"):
                buf.extend([127, int(part[6:])])
            elif part.startswith("glyph:"):
                buf.append(int(part[6:], 16))
            else:
                buf.append(OPS[part])
            continue
        for c in part:
            if ord(c) < 128:
                require(32 <= ord(c) < 123, c)
                buf.append(ord(c))
            else:
                n = ids[c]
                if n < 124:
                    buf.append(128 + n)
                elif n < 384:
                    buf.extend([252 + (n >> 8), n & 255])
                elif n < 504:
                    buf.extend([254, n - 384])
                else:
                    buf.extend([255, n - 504])
    return bytes(buf)


def decode(data, alphabet):
    """Validate an exact, resolved payload before emitting trusted game data."""
    result = []
    it = iter(data)
    controls = {124: "line", 125: "fresh", 126: "indent"}
    for b in it:
        if b >= 128:
            if b < 252:
                n = b - 128
            else:
                trail = next(it, None)
                require(trail is not None, "truncated glyph")
                lo, hi, base = [
                    (124, 255, 0),
                    (0, 127, 256),
                    (0, 119, 384),
                    (0, 35, 504),
                ][b - 252]
                require(lo <= trail <= hi, "invalid glyph operand")
                n = base + trail
            require(n < len(alphabet), "missing glyph")
            result.append(alphabet[n])
        elif b == 127:
            count = next(it, None)
            require(count is not None and 1 <= count <= 40, "invalid spacing")
            result.append("{space:" + str(count) + "}")
        elif b in controls:
            result.append("{" + controls[b] + "}")
        elif b in (6, 14, 24, 27):
            result.append(f"{{glyph:{b:02x}}}")
        elif 32 <= b <= 122:
            result.append(chr(b))
        else:
            raise ValueError(f"invalid payload opcode {b}")
    return "".join(result)


def address(n):
    if n < 384:
        return BANK + 8 * n
    if n < 504:
        group, cell = divmod(n - 384, 15)
        return 0x400 + 128 * group + 8 * cell
    return TAIL + 8 * (n - 504)


def link(out, ids):
    obj = out / "runtime.o"
    binary = out / "runtime.bin"
    labels = out / "runtime.lbl"
    (out / "runtime.inc").write_text(
        f"MALE={128 + ids['남']}\nTAIL_OFFSET={(TAIL - 0x7C00) // 8}\n"
    )
    subprocess.run(
        ["ca65", "-I", out, "-o", obj, "-l", out / "runtime.lst", KO / "runtime.s"],
        check=True,
    )
    subprocess.run(
        ["ld65", "-C", ROOT / "disk/link.cfg", "-o", binary, "-Ln", labels, obj],
        check=True,
    )
    names = {
        key[1:]: int(v, 16)
        for _, v, key in (line.split() for line in labels.read_text().splitlines())
    }
    data = binary.read_bytes()
    for name in ["select", "inline", "body", "glyph", "install", "finale"]:
        start = names[name + "_start"]
        size = names[name + "_end"] - start
        yield name, start, data[:size]
        data = data[size:]
    require(not data, "unclaimed runtime bytes")


def originals():
    build.checked(build.REF)
    raw = build.blocks(build.checked(build.OUT / build.NAME))
    files, ranges = build.parse(raw)
    require(
        json.loads((ROOT / "disk/layout.json").read_text())
        == {"files": files, "ranges": ranges},
        "layout drift",
    )
    return {
        name: b"".join(raw[b * 512 : b * 512 + 512] for b in meta["blocks"])[
            : meta["eof"]
        ]
        for name, meta in files.items()
    }


class Trial:
    def __init__(self, out, rows, t):
        self.out = out
        self.rows = rows
        self.t = t.copy()
        self.original = originals()
        self.files = {k: bytearray(v) for k, v in self.original.items()}
        self.owners = defaultdict(list)
        self.pool = {}
        self.holes = defaultdict(list)
        self.spills = []
        self.deficits = []
        self.report = {"failures": self.deficits}
        # Original fe/male split falls through. The shared suffix conditionally
        # emits 남 for male players, followed by 성 and a space in either case.
        require(
            t["MI.U1.inline.8603"] == "여성 "
            and t["MI.U1.inline.8609"] == "{sex:male}",
            "gender fragments",
        )
        self.t["MI.U1.inline.8603"] = "여"
        self.t["MI.U1.inline.8609"] = "성 "
        self.t["TM.restart"] = t["TM.restart"].ljust(31)
        all_text = "".join(t.values())
        source, self.glyphs = font_data(set(re.findall("[가-힣]", all_text)))
        counts = Counter(
            re.findall(
                "[가-힣]",
                "".join(
                    v for k, v in self.t.items() if not k.startswith(("NIF", "MAKE."))
                ),
            )
        )
        # Promote the gender prefix and characters in the two tight resident tables.
        for r in rows:
            if r.get("table") in ("creatures", "places") and r["id"] in t:
                counts.update(re.findall("[가-힣]", t[r["id"]]))
        alphabet = sorted(counts, key=lambda c: (c not in "남여", -counts[c], c))
        self.ids = {c: i for i, c in enumerate(alphabet)}
        self.font = b"".join(self.glyphs[c] for c in alphabet)
        self.report["font"] = {
            "source": source,
            "cell": [7, 8],
            "covered": len(self.glyphs),
            "live": len(alphabet),
            "packed": len(self.font),
            "mapping_bytes": 0,
            "mapping": "implicit glyph ordinal, host map only",
            "punctuation": sorted(
                {
                    c
                    for c in ko.TOKEN.sub("", all_text)
                    if not c.isalnum() and not c.isspace()
                }
            ),
        }
        (out / "glyphs.json").write_text(
            json.dumps(
                {c: [i, address(i)] for c, i in self.ids.items()},
                ensure_ascii=False,
                indent=2,
            )
            + "\n"
        )
        (out / "glyphs.bin").write_bytes(self.font)

    def put(self, m, pc, data, owner):
        off = pc - ko.BASE[m]
        require(0 <= off <= len(self.files[m]), owner)
        self.files[m][off : off + len(data)] = data
        self.owners[m].append([off, off + len(data), owner])

    def fit(self, m, role, start, end, size):
        if start + size > end:
            self.deficits.append(
                {
                    "module": m,
                    "resource": role,
                    "start": start,
                    "available": end - start,
                    "required": size,
                    "shortfall": start + size - end,
                }
            )

    def runtime(self):
        sizes = {}
        for name, pc, data in link(self.out, self.ids):
            sizes[name] = {"start": pc, "bytes": len(data)}
            if name == "finale":
                self.fit("TM", name, pc, 0xAA00, len(data))
                self.put("TM", pc, data, name)
                restore = int(
                    next(
                        line.split()[1]
                        for line in (self.out / "runtime.lbl").read_text().splitlines()
                        if line.endswith(".restore")
                    ),
                    16,
                )
                self.put("TM", 0x906F, b"\x20" + word(pc) + b"\xea", "suspend")
                self.put("TM", 0x9108, b"\x20" + word(restore), "resume")
                continue
            limit = {
                "body": 0x7831,
                "glyph": TAIL,
                "select": 0x8115,
                "inline": 0x8144,
                "install": 0xB700 - 4032,
            }[name]
            self.fit(MI, name, pc, limit, len(data))
            self.put(MI, pc, data, name)
        self.report["trial_link"] = sizes
        self.fit(MI, "glyph ordinals", 0, 540, len(self.ids))
        self.fit(MI, "font tail", TAIL, 0x7DCC, len(self.font) - 4032)
        self.put(MI, TAIL, self.font[4032:], "font tail")
        self.put(MI, 0x89BA, b"\x4c" + word(0x89BD), "install hook")
        self.put(MI, 0x7000 + len(self.files[MI]), self.font[:4032], "staged font")

    def messages(self):
        groups = defaultdict(list)
        for r in self.rows:
            m, k = r["module"], r["id"]
            pc = ko.BASE[m] + r["offset"]
            size = len(r["hex"]) // 2
            if r["disposition"] == "grammar":
                self.put(m, pc + 1, b"\xea" * 3, k)
                continue
            if r["kind"] not in ("inline", "indexed", "reverse"):
                continue
            text = self.t.get(k, r["english"])
            data = encode(text, self.ids)
            canonical = text.replace("{key:item}", "a").replace("{number:price}", "0")
            require(decode(data, list(self.ids)) == canonical, k + " codec round trip")
            if k == "MI.U1.inline.8609":
                data = b"\x02" + data
            self.pool[k] = {
                "module": m,
                "original": pc,
                "bytes": len(data),
                "replaces": size,
            }
            if r["kind"] == "indexed":
                group = sum(r["index"] >= x for x in TABLES.get(r["table"], ()))
                groups[m, r["table"], group].append((k, pc, size, data))
                continue
            if r["kind"] == "reverse":
                self.put(m, 0x9115, b"\x04", "restart x")
                self.put(m, 0x9118, b"\x20\x19\x81", "restart call")
                self.put(m, 0x9123, b"\xa2\x00", "restart X")
                self.holes[m].append([pc, pc + size])
                pc, size = 0x911B, 8
            require(size <= 255 or size == 270, k)
            header = bytes([min(size - 1, 255)])
            if len(data) >= size:
                require(size >= 4, k + " redirect")
                self.spills.append((k, m, pc + 1, data))
                self.put(m, pc, header, k)
                if size > 4:
                    self.holes[m].append([pc + 4, pc + size])
            else:
                self.put(m, pc, header + data + bytes(int(len(data) + 1 < size)), k)
                self.pool[k]["address"] = pc + 1
                if len(data) + 2 < size:
                    self.holes[m].append([pc + len(data) + 2, pc + size])
        for (m, name, group), items in groups.items():
            start = items[0][1]
            end = LIMITS.get(start, start + sum(x[2] for x in items))
            need = sum(1 + len(x[3]) for x in items)
            indirect = set()
            for k, _, _, data in sorted(items, key=lambda x: -len(x[3])):
                if need <= end - start or len(data) <= 3:
                    break
                indirect.add(k)
                need -= len(data) - 3
            self.fit(m, name, start, end, need)
            p = start
            for k, old, size, data in items:
                if k in indirect:
                    self.put(m, p, b"\x03", k)
                    self.spills.append((k, m, p + 1, data))
                    p += 4
                else:
                    self.put(m, p, bytes([len(data)]) + data, k)
                    self.pool[k]["address"] = p + 1
                    p += 1 + len(data)
            if p < end:
                self.holes[m].append([p, end])
        for k, m, ref, data in sorted(self.spills, key=lambda x: -len(x[3])):
            n = len(data) + 1
            space = min(
                (h for h in self.holes[m] if h[1] - h[0] >= n),
                key=lambda h: h[1] - h[0],
                default=None,
            )
            # All overlays share the resident half of the same absolute
            # address space. No pointer may reach a *different* overlay.
            owner = m
            if not space and m != MI:
                owner = MI
                space = min(
                    (h for h in self.holes[MI] if h[1] - h[0] >= n),
                    key=lambda h: h[1] - h[0],
                    default=None,
                )
            if not space:
                largest = max([b - a for a, b in self.holes[m]] + [0])
                self.fit(m, k, 0, largest, n)
                continue
            p = space[0]
            self.put(owner, p, bytes([len(data)]) + data, k + " spill")
            self.put(m, ref, b"\x01" + word(p), k + " redirect")
            self.pool[k].update(address=p + 1, redirect=ref, storage=owner)
            space[0] += n
        (self.out / "pool.json").write_text(json.dumps(self.pool, indent=2) + "\n")
        self.report["messages"] = {
            "count": len(self.pool),
            "payload": sum(x["bytes"] for x in self.pool.values()),
            "headers": len(self.pool) + len(self.spills),
            "peak_growth": max(
                x["bytes"] + 1 - x["replaces"] for x in self.pool.values()
            ),
            "references": 3 * len(self.spills),
            "redirects": len(self.spills),
            "original": sum(x["replaces"] for x in self.pool.values()),
            "longest": max(x["bytes"] for x in self.pool.values()),
            "decode_buffer": 0,
            "unused_fragments": {
                m: sum(b - a for a, b in spans) for m, spans in self.holes.items()
            },
        }

    def references(self):
        for k, writers in {
            "MI.U1.inline.8552": [0x8547, 0x8565],
            "TWN.inline.8eec": [0x8EDF, 0x8EFF],
            "CAS.inline.9081": [0x9074, 0x9094],
            "TWN.inline.926f": [0x926C],
            "TWN.people.005": [0x8968],
        }.items():
            info = self.pool[k]
            p = info["address"]
            if k == "TWN.inline.926f":
                p += len(encode(self.t[k].split("{number:price}")[0], self.ids))
            if k == "TWN.people.005":
                p -= 1
                n = self.pool["TWN.alternate.000"]["bytes"]
                require(n <= info["bytes"] and p + n < 0xA967, "alternate name range")
                self.put("TWN", 0x8964, bytes([n]), "alternate name count")
            for pc in writers:
                self.put(info["module"], pc + 1, word(p), k + " writer")

    def validate(self):
        """Resolve every reference again from the linked bytes before packaging."""
        for module, spans in self.owners.items():
            end = 0
            for a, b, owner in sorted(spans):
                require(a >= end, f"overlap {module} {owner}")
                end = b

        def read(m, p, size):
            offset = p - ko.BASE[m]
            buf = self.files[m][offset : offset + size]
            require(offset >= 0 and len(buf) == size, f"bad extent {m} {p:x}")
            return buf

        for r in self.rows:
            k = r["id"]
            if k not in self.pool:
                continue
            info = self.pool[k]
            m = info["module"]
            indexed = r["kind"] == "indexed"
            if indexed:
                base, index = r["references"][0].split("/")[1].split("+")
                p = int(base, 16)
                for _ in range(int(index)):
                    p += 1 + read(m, p, 1)[0]
            else:
                p = 0x911B if r["kind"] == "reverse" else info["original"]
            n = read(m, p, 1)[0]
            if not indexed:
                n = 269 if n == 255 else n
                require(
                    p + 1 + n == (0x9123 if r["kind"] == "reverse" else r["resume"]),
                    k + " return",
                )
            p += 1
            if read(m, p, 1)[0] == 1:
                require(p == info.get("redirect") and n >= 3, k + " redirect")
                p = int.from_bytes(read(m, p + 1, 2), "little")
                m = info["storage"]
                n = read(m, p, 1)[0]
                p += 1
            payload = encode(self.t.get(k, r["english"]), self.ids)
            if k == "MI.U1.inline.8609":
                payload = b"\x02" + payload
            require(p == info["address"] and 0 < len(payload) <= n, k + " length")
            require(read(m, p, len(payload)) == payload, k + " contents")
            if len(payload) < n:
                require(
                    not indexed
                    and "redirect" not in info
                    and read(m, p + len(payload), 1) == b"\0",
                    k + " padding",
                )

    def bitmaps(self):
        # Preserve the native bit-7 phase plane. Existing Latin glyphs
        # are transposed across eight 128-byte banks in STUPH.
        ascii_font = self.original["STUPH"]
        for r in self.rows:
            if r["kind"] != "bitmap" or r["asset"] == "logo":
                continue
            width = r["cells"]
            data = bytearray(b & 128 for b in bytes.fromhex(r["hex"]))
            for y, line in enumerate(self.t[r["id"]].splitlines()):
                left = (width - len(line)) // 2 if width == 31 else 0
                for x, c in enumerate(line, left):
                    rows = (
                        ascii_font[ord(c) : 1024 : 128]
                        if c.isascii()
                        else self.glyphs[c]
                    )
                    for j, b in enumerate(rows):
                        data[(8 * y + j) * width + x] |= b & 127
            self.put(r["module"], ko.BASE[r["module"]] + r["offset"], data, r["id"])

    def package(self):
        raw = bytearray(build.blocks(build.checked(build.OUT / build.NAME)))
        files, ranges = build.parse(raw)
        free = [pos // 512 for pos, n, key, _ in ranges if key == "free"]
        metadata = {}
        owners = {}
        for m, payload in self.files.items():
            original = self.original[m]
            meta = files[m]
            chain = meta["blocks"]
            extra = self.report["disk"]["files"][m]["added"]
            if extra:
                index = meta["index"] * 512
                for _ in range(extra):
                    block = free.pop(0)
                    i = len(chain)
                    raw[index + i] = block & 255
                    raw[index + 256 + i] = block >> 8
                    raw[6 * 512 + block // 8] &= ~(128 >> (block % 8))
                    chain.append(block)
                entry = next(
                    p
                    for b in range(2, 6)
                    for p in range(
                        512 * b + (43 if b == 2 else 4), 512 * (b + 1) - 38, 39
                    )
                    if raw[p + 1 : p + 1 + (raw[p] & 15)] == m.encode()
                )
                raw[entry + 19 : entry + 24] = word(len(chain) + 1) + len(
                    payload
                ).to_bytes(3, "little")
                metadata[m] = {
                    "directory": entry,
                    "index": meta["index"],
                    "added": chain[-extra:],
                    "eof": len(payload),
                }
            labels = [None] * len(payload)
            for lo, hi, owner in self.owners[m]:
                labels[lo:hi] = [owner] * (hi - lo)
            for off, b in enumerate(payload):
                if off >= len(original) or b != original[off]:
                    require(labels[off], f"unowned byte {m}+{off:04x}")
                    raw[chain[off // 512] * 512 + off % 512] = b
            if self.owners[m]:
                owners[m] = self.owners[m]
        final, layout = build.parse(raw, expected_free=len(free))
        for m, data in self.files.items():
            require(final[m]["sha256"] == build.digest(data), m)
        (self.out / "layout.json").write_text(
            json.dumps({"files": final, "ranges": layout}, indent=2) + "\n"
        )
        (self.out / "changes.json").write_text(
            json.dumps(
                {"payload": owners, "allocation": metadata, "bitmap_block": 6}, indent=2
            )
            + "\n"
        )
        image = bytearray(len(raw))
        for i in range(560):
            pos = build.sector(i)
            image[pos : pos + 256] = raw[i * 256 : i * 256 + 256]
        path = self.out / "ultima_i_korean.dsk"
        (self.out / "LICENSE.txt").write_bytes((KO / "font/LICENSE.txt").read_bytes())
        path.write_bytes(image)
        for m, data in self.files.items():
            actual = subprocess.check_output(
                ["a2kit", "get", "-d", path, "-t", "raw", "--trunc", "-f", m]
            )
            require(actual == data, "re-extraction " + m)
        print(path, build.digest(image))

    def build(self):
        self.consumers()
        self.package()

    def consumers(self):
        folder = self.out / "payloads"
        folder.mkdir(exist_ok=True)
        for m, data in self.files.items():
            (folder / m).write_bytes(data)
        cases = []
        for row in self.rows:
            k = row["id"]
            if k not in self.pool:
                continue
            info = self.pool[k]
            m = info["module"]
            case = {"id": k, "m": m, "x": 0}
            if row["kind"] == "indexed":
                _site, offset = row["references"][0].split("/")
                base, index = offset.split("+")
                case.update(
                    pc=0x300,
                    resume=0x305,
                    call=[32, 184, 128, *word(int(base, 16))],
                    x=int(index),
                )
            elif row["kind"] == "reverse":
                case.update(pc=0x9118, resume=0x9123)
            else:
                case.update(pc=info["original"] - 3, resume=row["resume"])
                # Exercise the common reader directly for wrappers that
                # change windows, wait on VBL, or consume a numeric prefix.
                if row["reader"] != "print_inline":
                    case.update(
                        pc=0x6000,
                        resume=0x6003 + info["replaces"],
                        call=[
                            32,
                            25,
                            129,
                            *self.files[m][
                                row["offset"] : row["offset"] + info["replaces"]
                            ],
                        ],
                    )
            text = self.t.get(k, row["english"])
            if k == "MI.U1.inline.8609":
                text = "남성 "
            x = y = 0
            cells = []
            for i, part in enumerate(ko.TOKEN.split(text)):
                if i % 2:
                    if part == "line":
                        x = 0
                        y += 1
                        continue
                    if part in ("fresh", "indent"):
                        y += int(x >= 2 or part == "indent")
                        x = 1
                        continue
                    if part.startswith("space:"):
                        x += int(part[6:])
                        continue
                    part = (
                        chr(int(part[6:], 16))
                        if part.startswith("glyph:")
                        else chr(OPS[part])
                    )
                for c in part:
                    cells.append([x, y, ord(c) if c.isascii() else 128 + self.ids[c]])
                    x += 1
            case.update(cells=cells, end=[x, y])
            cases.append(case)
        (self.out / "consumers.json").write_text(json.dumps(cases))
        subprocess.run(
            ["node", ROOT / "tests/consumer.cjs", folder, "korean"],
            cwd=ROOT,
            check=True,
        )

    def budget(self, digest):
        # All original files are saplings. The candidate keeps one index
        # per file, the existing 4 directory blocks and all 16 entries.
        catalog = subprocess.check_output(
            ["a2kit", "catalog", "-d", build.REF], text=True
        )
        require("BLOCKS FREE: 21" in catalog, "unexpected free blocks")
        (self.out / "catalog.txt").write_text(catalog)
        files = {}
        for m, data in self.files.items():
            before = len(self.original[m])
            files[m] = {
                "eof": len(data),
                "before": before,
                "data": (len(data) + 511) // 512,
                "index": 1,
                "added": (len(data) + 511) // 512 - (before + 511) // 512,
            }
        used = 7 + sum(f["data"] + 1 for f in files.values())
        self.report.update(
            revision=digest,
            disk={
                "files": files,
                "entries": 16,
                "directory_blocks": 4,
                "boot": 2,
                "bitmap": 1,
                "blocks": 280,
                "used": used,
                "free": 280 - used,
                "headroom": (280 - used) * 512,
            },
        )
        if used > 280:
            self.deficits.append(
                {
                    "resource": "disk blocks",
                    "available": 280,
                    "required": used,
                    "shortfall": used - 280,
                }
            )
        writes = json.loads((KO / "writes.json").read_text())
        require(
            set(writes)
            == {
                "create",
                "title",
                "save",
                "reload",
                "town",
                "castle",
                "dungeon",
                "injected",
                "injected_hit",
            },
            "incomplete traces",
        )
        # Physical C400..CFFF is LC bank 2, addressed as D400..DFFF.
        protected = [
            (0xC400, 0xD000),
            (0x77D8, 0x7831),
            (0x7BB0, 0x7DCC),
            (0x80D4, 0x8115),
            (0x8119, 0x8144),
        ]
        protected.extend((p, p + 120) for p in range(0x400, 0x800, 128))
        protected.extend(
            (info["address"] - 1, info["address"] + info["bytes"])
            for info in self.pool.values()
            if info.get("storage") == MI
        )
        phase_data = {}
        for case, phases in writes.items():
            for phase, banks in phases.items():
                stats = phase_data.setdefault(
                    phase, {"main_peak_writes": 0, "aux_peak_writes": 0}
                )
                for bank in ("main", "aux"):
                    size = sum(b - a for a, b in banks[bank])
                    field = bank + "_peak_writes"
                    stats[field] = max(stats[field], size)
                if phase.startswith("play:"):
                    low = min(
                        (a for a, b in banks["main"] if a < 512 and b > 256),
                        default=512,
                    )
                    peak = max(stats.get("stack_peak", 0), 512 - low)
                    stats.update(
                        stack_peak=peak,
                        stack_extra_bound=24,
                        stack_headroom=256 - peak - 24,
                    )
                    self.fit(case, phase + " stack", 0, 256, peak + 24)
                if phase in (
                    "boot",
                    "open:U1.SYSTEM",
                    "open:U1.INTRO",
                    "open:MAKE.INDATA",
                    "open:MI.U1",
                    "open:STUPH",
                ):
                    continue
                for a, b in banks["main"]:
                    if phase == "open:NIF":
                        require(b <= 0xAA00 or a >= 0xB300, "NIF save area conflict")
                        if a == 0x2000 and b == 0x8000:
                            continue
                    for x, y in protected:
                        require(
                            a >= y or b <= x,
                            f"{case} {phase} write conflict at {max(x, a):04x}",
                        )
        live = {}
        for m in ("GEN", "OUT", "TWN", "CAS", "DNG", "SPA", "TM"):
            base = ko.BASE[m]
            boundary = {
                "GEN": 0xB700,
                "OUT": 0xA900,
                "TWN": 0xB000,
                "CAS": 0xB000,
                "DNG": 0xB099,
                "SPA": 0xB020,
                "TM": 0xAA00,
            }[m]
            n = len(self.files[m])
            live[m] = {
                "start": base,
                "limit": boundary,
                "available": boundary - base,
                "required": n,
                "headroom": boundary - base - n,
            }
            self.fit(m, "overlay", base, boundary, n)
        self.report["ram"] = {
            "physical_write_evidence": "korean/writes.json",
            "unique_bytes_by_phase": phase_data,
            "protected_half_open": protected,
            "overlays": live,
            "installation": {
                "start": 0x7000,
                "limit": 0xB700,
                "required": len(self.files[MI]),
                "headroom": 0x4700 - len(self.files[MI]),
            },
            "gameplay": {
                "resident": [0x7000, 0x8956],
                "resident_bytes": 0x1956,
                "zp_new": 0,
                "stack_extra_bound": 24,
                "text_holes_reserved": 64,
                "tiles": [0xB000, 0xB400],
                "town_castle_map": [0xB400, 0xB700],
                "stuph": [0x800, 0x2000],
                "hgr": [0x2000, 0x6000],
                "map": [0x6000, 0x7000],
                "loader_prodos": [0xB700, 0xC000],
                "aux_reserved": 65536,
                "aux_requested": 0,
                "LC1_reserved": 4096,
                "common_reserved": 8192,
                "font": {
                    "LC2": [3072, 3072],
                    "text": [960, 960],
                    "resident": [0x7DCC - TAIL, len(self.font) - 4032],
                },
            },
            "phase_ownership": {
                "boot": "English until MI.U1, no additional storage",
                "install": "MI.U1 transient extension consumed after HOME before GEN",
                "cache": "hit and miss use existing /RAM, no new cached files",
                "play": "resident + one overlay + LC2 + inactive text screen, no auxiliary allocation",
                "save_reload": "play plus original 458-byte record, GEN stages at $6000",
                "scroll": "NIF stages $2000-$7fff while suspended bytes reside in TM scratch",
            },
            "finale": {
                "available": 2560,
                "required": 2304,
                "headroom": 256,
                "suspended": [0x7700, 0x8000],
                "save": [0xAA00, 0xB300],
                "scratch_boundary": 0xB400,
            },
            "bitmaps": {"intro": 6665, "ending": 7680, "extra": 0},
        }
        (self.out / "budget.json").write_text(json.dumps(self.report, indent=2) + "\n")
        print(
            f"{len(self.ids)} live syllables, {len(self.font)} font bytes, {used}/280 disk blocks including metadata"
        )
        require(not self.deficits, str(self.deficits))


def prepare(rows, t, digest, out):
    out.mkdir(exist_ok=True, parents=True)
    trial = Trial(out, rows, t)
    trial.bitmaps()
    trial.runtime()
    trial.messages()
    if not trial.deficits:
        trial.references()
    trial.budget(digest)
    trial.validate()
    return trial
