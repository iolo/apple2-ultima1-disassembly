"""Korean review catalog for the linked English game."""

import argparse
import hashlib
import json
import re
import unicodedata
from collections import Counter
from pathlib import Path

if __package__:
    from .assets import REGIONS, WORDS, encode, require
else:
    from assets import REGIONS, WORDS, encode, require

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"
KO = ROOT / "korean"
BASE = dict.fromkeys(["GEN", "OUT", "TWN", "CAS", "DNG", "SPA", "TM"], 0x8956)
BASE.update(
    {
        "MI.U1": 0x7000,
        "U1.SYSTEM": 0x2000,
        "MAKE.INDATA": 0x1E00,
        "U1.INTRO": 0x800,
        "STUPH": 0x800,
        "NIF": 0x4000,
    }
)
EXTRA = [
    ("MI.U1", "disk", 0x7DF9, 2),
    ("MI.U1", "ready", 0x84C4, 4),
    ("MI.U1", "enemy", 0x86C7, 1),
    ("GEN", "sex", 0x9043, 2),
    ("OUT", "incantation", 0x901A, 2),
    ("TWN", "drops", 0x8E5E, 4),
    ("CAS", "drops", 0x8FF3, 4),
    ("TWN", "people", 0xA942, 6),
    ("TWN", "alternate", 0xA967, 1),
    ("SPA", "orbit", 0x9219, 4),
    ("SPA", "flight", 0x93DE, 4),
]
WRAPPERS = {"GEN": {"L9388"}, "OUT": {"L8C71"}, "TM": {"LA43C", "victory_message"}}
INDEX = {
    "print_first",
    "print_indexed",
    "print_capitalized",
    "inventory_entry",
    "L87BB",
    "choose_goods",
    "choose_item",
}
DIRECT = {
    "L820D",
    "$820d",
    "emit_char",
    "draw_glyph",
    "print_number",
    "print_player",
    "print_spell",
    "print_nibble",
    "print_hex",
    "repeat_char",
    "emit_control",
}
CTRL = {124: "line", 125: "fresh", 126: "indent"}
TOKEN = re.compile(r"{([^{}]+)}")


def unpack(data):
    chars = []
    it = iter(data)
    for b in it:
        if b == 127:
            chars.append(f"{{space:{next(it)}}}")
        elif b in CTRL:
            chars.append("{" + CTRL[b] + "}")
        elif b < 32 or b > 127 or b == 123:
            chars.append(f"{{glyph:{b:02x}}}")
        else:
            chars.append(chr(b))
    return "".join(chars)


def pack(text):
    def token(match):
        name = match[1]
        if name.startswith("space:"):
            return chr(127) + chr(int(name[6:]))
        if name.startswith("glyph:"):
            return chr(int(name[6:], 16))
        return chr(next(k for k, v in CTRL.items() if v == name))

    return TOKEN.sub(token, text).encode("latin1")


def asset(name):
    return encode(name, (ROOT / "assets" / f"{name}.txt").read_text())


def listing(module):
    for line in (BUILD / f"{module}.lst").read_text().splitlines():
        if re.match(r"00[0-9A-F]{4}  1  [0-9A-F]", line) and line[24:].strip():
            yield int(line[:6], 16), line[24:].split(";")[0].strip()


def extract():
    files = {
        m: (BUILD / f"{m}.bin").read_bytes() if m != "NIF" else asset("ending")
        for m in BASE
    }
    layout = json.loads((ROOT / "disk/layout.json").read_text())["files"]
    for module, data in files.items():
        require(
            hashlib.sha256(data).hexdigest() == layout[module]["sha256"],
            module + " differs from English layout",
        )
    rows = []

    def add(
        m, key, start, raw, kind, text, refs, disposition="translate", cells=40, **kw
    ):
        require(files[m][start : start + len(raw)] == raw, key)
        row = dict(
            id=m + "." + key,
            module=m,
            offset=start,
            hex=raw.hex(),
            kind=kind,
            english=text,
            controls=TOKEN.findall(text),
            references=refs,
            screen="HGR"
            if disposition not in ("locked", "data")
            else ("TEXT" if disposition == "locked" else None),
            cells=cells,
            disposition=disposition,
            **kw,
        )
        rows.append(row)
        return row

    tables = {}

    def words(m, name, start, n):
        offset = start - BASE[m]
        data = files[m]
        for i in range(n):
            end = next(j + 1 for j in range(offset, len(data)) if data[j] & 128)
            raw = data[offset:end]
            text = unpack(raw[:-1] + bytes([raw[-1] & 127]))
            encoded = bytearray(pack(text))
            encoded[-1] |= 128
            require(encoded == raw, name)
            row = add(
                m,
                f"{name}.{i:03}",
                offset,
                raw,
                "indexed",
                text,
                [],
                "translate" if text.strip() else "blank",
                table=name,
                index=i,
                cells=30 if name in ("shops", "signs") else 40,
            )
            tables[m, offset + BASE[m]] = row
            offset = end
        return offset

    for name in sorted(WORDS):
        m, off, size = REGIONS[name]
        data = asset(name)
        require(files[m][off : off + size] == data, name)
        require(
            words(m, name, BASE[m] + off, sum(b >> 7 for b in data)) == off + size, name
        )
    for args in EXTRA:
        words(*args)

    def link(m, addr, ref, limit=None):
        owner = "MI.U1" if addr < 0x8956 else m
        first = tables[owner, addr]
        sizes = {
            "vocabulary": (0, 5, 21, 37, 47, 58, 64, 69, 80, 106, 110),
            "creatures": (0, 46, 50),
            "signs": (0, 3, 7, 15),
            "court": (0, 6, 14),
            "dungeon_words": (0, 4, 14),
        }
        if first["table"] in sizes:
            bound = next(i for i in sizes[first["table"]] if i > first["index"])
            limit = min(limit or bound, bound - first["index"])
        # Model the reader's skip loop independently of the asset boundaries.
        cursor = addr - BASE[owner]
        for entry in tables.values():
            index = entry["index"] - first["index"]
            if (
                (entry["module"], entry["table"]) == (owner, first["table"])
                and index >= 0
                and (limit is None or index < limit)
            ):
                require(entry["offset"] == cursor, ref + " list alignment")
                while not files[owner][cursor] & 128:
                    cursor += 1
                cursor += 1
                entry["references"].append(f"{ref}/{addr:04x}+{index}")

    for m, base in BASE.items():
        if m in ("NIF", "MAKE.INDATA", "U1.INTRO", "STUPH", "U1.SYSTEM"):
            continue
        data = files[m]
        ops = dict(listing(m))
        for pc, op in ops.items():
            if not op.startswith(("jsr ", "jmp ")):
                continue
            fn = op.split()[1]
            pos = pc - base + 3
            ref = f"{m}:{pc:04x}"
            if fn in DIRECT or op.startswith("jmp print_"):
                prev = ops.get(pc - 2, "")
                literal = prev.startswith("lda #$") and fn in (
                    "draw_glyph",
                    "emit_char",
                    "repeat_char",
                )
                text = unpack(data[pos - 4 : pos - 3]) if literal else "{" + fn + "}"
                add(
                    m,
                    f"call.{pc:04x}",
                    pos - 4 if literal else pos - 3,
                    data[pos - 4 : pos - 3] if literal else data[pos - 3 : pos],
                    "direct",
                    text,
                    [ref],
                    "grammar" if literal and text in ("a", "n", "s") else "generated",
                    reader=fn,
                    producer=prev or ops.get(pc - 3, ops.get(pc - 1, "")),
                )
            elif fn in INDEX:
                menu = fn.startswith("choose")
                if menu:
                    require(
                        data[pos : pos + 5]
                        in (
                            bytes.fromhex("0a937ed474"),
                            bytes.fromhex("0f837ec873"),
                            bytes.fromhex("057d7e2075"),
                        ),
                        ref + " menu operands",
                    )
                p = pos + 3 if menu else pos
                addr = int.from_bytes(data[p : p + 2], "little")
                require(base + p + 2 in ops, ref)
                if addr in (0, 65535):
                    require(
                        (m, pc, addr)
                        in (
                            ("MI.U1", 0x859A, 0),
                            ("TWN", 0x8F37, 0),
                            ("CAS", 0x90CC, 0),
                            ("TWN", 0x9187, 65535),
                        ),
                        ref,
                    )
                else:
                    link(
                        m,
                        addr,
                        ref,
                        data[pos] + 1 if menu else 1 if fn == "print_first" else None,
                    )
                add(
                    m,
                    f"pointer.{pc:04x}",
                    pos,
                    data[pos : p + 2],
                    "pointer",
                    "",
                    [ref],
                    "generated",
                    reader=fn,
                    target=addr,
                    resume=base + p + 2,
                )
            elif fn in ("print_inline", "print_at") or fn in WRAPPERS.get(m, ()):
                j = pos
                while data[j]:
                    j += 2 if data[j] == 127 else 1
                raw = data[pos : j + 1]
                text = unpack(bytes(b & 127 for b in raw[:-1]))
                require(pack(text) == bytes(b & 127 for b in raw[:-1]), ref)
                mask = bytes(b & 128 for b in raw[:-1])
                require(
                    bytes(a | b for a, b in zip(pack(text), mask)) + b"\0" == raw
                    and base + j + 1 in ops,
                    ref,
                )
                xy = {"x": None, "y": None}
                if fn == "print_at":
                    for a in (pc - 4, pc - 2):
                        match = re.fullmatch(r"ld([xy]) #\$(..)", ops.get(a, ""))
                        if match:
                            xy[match[1]] = int(match[2], 16)
                if fn == "L9388":
                    xy = {"x": 2, "y": 20}
                if fn == "print_at" and None in xy.values():
                    x, y = {
                        "GEN": (1, 15),
                        "MI.U1": (14 if pc == 0x851E else 12, 0),
                        "CAS": (7, 7),
                        "DNG": (15, 19),
                    }[m]
                    xy = {"x": x, "y": y}
                if (m, pc) in [("MI.U1", 0x8552), ("TWN", 0x8EEC), ("CAS", 0x9081)]:
                    text = "{key:item}" + text[1:]
                if m == "TWN" and pc == 0x926F:
                    text = text.replace("X", "{number:price}")
                add(
                    m,
                    f"inline.{pc:04x}",
                    pos,
                    raw,
                    "inline",
                    text,
                    [ref],
                    "translate" if TOKEN.sub("", text).strip() else "layout",
                    cells=40 - (xy["x"] or 0),
                    reader=fn,
                    resume=base + j + 1,
                    **xy,
                )
    for m, a in [("DNG", 0xA538), ("SPA", 0x9219), ("SPA", 0x93DE)]:
        link(m, a, "MI.U1:82d0", 4)
    for i in range(6):
        p = 0xA9CF - BASE["TWN"] + 2 * i
        addr = int.from_bytes(files["TWN"][p : p + 2], "little")
        require(
            tables["TWN", addr]["index"] == [24, 40, 32, 16, 8, 0][i], "shop pointer"
        )
        link("TWN", addr, "TWN:9187", 8)
    link("TWN", 0xA967, "TWN:8965", 1)
    raw = files["TM"][0x7FA:0x819]
    add(
        "TM",
        "restart",
        0x7FA,
        raw,
        "reverse",
        raw.decode(),
        ["TM:911a"],
        cells=31,
        x=4,
        y=11,
    )
    for off in (0x1B7, 0x26B):
        raw = files["U1.SYSTEM"][off : files["U1.SYSTEM"].index(0, off) + 1]
        text = unpack(bytes(b & 127 for b in raw[:-1]))
        require(bytes(b | 128 for b in pack(text)) + b"\0" == raw, "TEXT")
        add(
            "U1.SYSTEM",
            f"error.{off:04x}",
            off,
            raw,
            "high_text",
            text,
            ["ROM COUT"],
            "locked",
        )
    for off, n, reason in [
        (0xE38, 18, "ProDOS pathname"),
        (0xE53, 26, "accepted command keys"),
        (0xEB8, 14, "save name field"),
    ]:
        raw = files["MI.U1"][off : off + n]
        add(
            "MI.U1",
            f"data.{off:04x}",
            off,
            raw,
            "binary",
            unpack(raw),
            [],
            "data",
            reason=reason,
        )
    for module in ("U1.INTRO", "MI.U1", "TWN", "CAS", "TM"):
        for pc, op in listing(module):
            if op not in ("jsr cache_literal", "jsr run_file", "jsr load_file"):
                continue
            off = pc - BASE[module] + 3
            raw = files[module][off : files[module].index(0, off) + 1]
            add(
                module,
                f"path.{pc:04x}",
                off,
                raw,
                "path",
                raw[:-1].decode(),
                [f"{module}:{pc:04x}"],
                "data",
                reason="ProDOS loader operand",
            )
    for r in rows:
        if r["kind"] == "indexed":
            require(r["references"], r["id"])
    bitmaps(rows, add)
    classify(rows)
    return rows


def bitmaps(rows, add):
    frames = [
        "ORIGIN presents...",
        "...a new release of the best-selling personal computer role-playing adventure...",
        "...Lord British’s original fantasy masterpiece...",
        "...from darkest dungeons, to deepest space!",
        "Ultima I",
    ]
    for i, text in enumerate(frames):
        m, start, _ = REGIONS["intro_frames"]
        raw = asset("intro_frames")[i * 1333 : (i + 1) * 1333]
        add(
            m,
            f"frame.{i}",
            start + i * 1333,
            raw,
            "bitmap",
            text,
            ["U1.INTRO:0dcf"],
            cells=31,
            asset="intro_frames",
            bounds=[63, 40, 217, 43],
            frame=i,
        )
    for name, bounds, text, ref in [
        ("logo", [7, 32, 273, 63], "ORIGIN SYSTEMS INC.", "MAKE.INDATA:8700"),
        (
            "ending",
            [0, 0, 280, 192],
            "A rain of silver lightning heralds the death of Mondain. Fleeting glimpses of fates avoided rush through thy mind as the arcane power of the mage’s dying scream echoes in thy ears. A thousand years pass in but a moment’s time as a strange sleep overcomes thee.\n\nUpon awakening thou dost find thyself in new surroundings. A stately youth in velvet robes helps thee to thy feet whereupon thou dost see the thousands who gaze upon thee in adoration.\n\n“Thy selfless heroism hath saved our people, my worthy one. Should our gratitude alone not be enough to sustain thee, know that I, Lord British, hereby ordain that the entire realm of Sosaria be at thy service for all time henceforth. So let it be done.”",
            "TM:90e7",
        ),
    ]:
        m, start, _ = REGIONS[name]
        add(
            m,
            name,
            start,
            asset(name),
            "bitmap",
            text,
            [ref],
            asset=name,
            bounds=bounds,
            cells=bounds[2] // 7,
            frame=0,
        )


def dump(rows):
    return "".join(
        json.dumps(row, ensure_ascii=False, separators=(",", ":")) + "\n"
        for row in rows
    )


def classify(rows):
    for r in rows:
        m = r["module"]
        k = r["id"]
        if r["kind"] == "inline":
            pc = int(k[-4:], 16)
            width = 30
            if m == "GEN":
                width = 40
            elif r["reader"] == "LA43C":
                width = 36
            elif (
                r["reader"] == "victory_message"
                or (m == "CAS" and (pc < 0x8C00 or 0x9447 <= pc < 0x976D))
                or (m == "TWN" and 0x926F <= pc < 0x9EF5)
                or (m == "OUT" and 0x8D99 <= pc <= 0x8E93)
            ):
                width = 32
            elif m == "MI.U1" and 0x851E <= pc <= 0x8792:
                width = 36
            elif k in ("MI.U1.inline.8337", "SPA.inline.89b3"):
                width = 5
            elif r["reader"] == "print_at":
                width = 40
            if k == "GEN.inline.8fc6":
                r.update(x=5, y=3)
            if k in ("TWN.inline.8eec", "CAS.inline.9081", "MI.U1.inline.8552"):
                r["x"] = 13
            r.update(width=width, cells=width - (r["x"] or 0))
        if r["kind"] == "indexed":
            name = r["table"]
            if name == "vocabulary" and 80 <= r["index"] < 106:
                r["input"] = (
                    ["Up", "Down", "Right", "Left", "Space", "Ctrl-A"]
                    + list("ABCDEFGHIKNOQRSTUVXZ")
                )[r["index"] - 80]
            if name in ("flight", "orbit", "dungeon_words") and r["index"] < 4:
                r["input"] = ["Up", "Down", "Right", "Left"][r["index"]]
            if name in (
                "vocabulary",
                "creatures",
                "places",
                "court",
                "people",
                "drops",
                "ready",
            ):
                r["cells"] = 30
        if r["kind"] == "direct":
            ref = r["references"][0]
            fields = {
                "print_number": ("number:u16", 5),
                "$820d": ("number:u8", 3),
                "L820D": ("number:u8", 3),
                "print_player": ("name:player", 13),
                "print_nibble": ("number:nibble", 1),
                "print_hex": ("number:hex", 2),
            }
            by_site = {
                "GEN:8ecd": ("key:name", 1),
                "GEN:8f15": ("key:confirm", 1),
                "GEN:9298": ("name:volume", 15),
                "MI.U1:883e": ("name:player", 13),
                "SPA:915d": ("glyph:sector", 1),
                "SPA:919b": ("glyph:sector", 1),
            }
            if ref in by_site or r["reader"] in fields:
                field, maximum = by_site[ref] if ref in by_site else fields[r["reader"]]
                r.update(field=field, cells=maximum, reason="Generated display field")
            elif ref in (
                "TWN:a1c8",
                "TWN:a24c",
                "TWN:a269",
                "CAS:9b1c",
                "CAS:9b63",
                "CAS:9bba",
            ):
                r.update(reason="MAPCHARS tile index during font swap")
            elif r["disposition"] == "grammar":
                r.update(reason="Suppress English article or plural ending in Korean")
            elif r["reader"] in ("print_inline", "print_capitalized"):
                r.update(reason="Tail call consumes caller stream")
            else:
                r.update(
                    reason="Native glyph, numeric field, key echo or reader helper"
                )
        if k == "MI.U1.inline.8609":
            r["controls"].append("sex:male")
        if r["disposition"] == "blank":
            r.update(reason="Reserved high-bit space keeps list index")
        if r["disposition"] == "layout":
            r.update(reason="Cursor and frame operations only")
        if r["disposition"] == "locked":
            r.update(reason="ROM text mode startup error")


def audit(folder, rows):
    baseline = json.loads((KO / "baseline.json").read_text())
    require(
        json.loads((folder / "results.json").read_text()) == baseline,
        "English replay drift",
    )
    refs = {ref for r in rows for ref in r["references"]}
    cases = {}
    for name, case in baseline.items():
        if not isinstance(case, dict):
            continue
        log = (folder / "original" / name / "display.json").read_bytes()
        require(log == (folder / "rebuilt" / name / "display.json").read_bytes(), name)
        seen = set()
        for event in json.loads(log):
            site = f"{event['module']}:{event['pc']:04x}"
            require(event["mode"] == "HGR" and site in refs, site)
            if "index" in event:
                link = f"{site}/{event['pointer']:04x}+{event['index']}"
                require(link in refs, link)
                seen.add(link)
            seen.add(site)
        require(seen, name)
        cases[name] = sorted(seen)
    (KO / "observed.json").write_text(json.dumps(cases, indent=2) + "\n")
    print(len(set().union(*cases.values())), "observed sites and selections")


HINTS = {
    "GEN.inline.896c": ["a)", "b)"],
    "GEN.inline.8b34": ["/", "ESC"],
    "GEN.inline.8c8b": ["a)", "b)", "c)", "d)"],
    "GEN.inline.8d43": ["a)", "b)"],
    "GEN.inline.8d9f": ["a)", "b)", "c)", "d)"],
    "GEN.inline.8eee": ["Y-N"],
    "GEN.inline.8f5f": ["Y-N"],
    "GEN.inline.92a0": ["Y-N"],
    "MI.U1.vocabulary.099": ["W", "A", "S"],
    "CAS.inline.8e5b": ["P", "W", "A"],
    "TWN.inline.8cbe": ["P", "W", "A"],
    "TWN.inline.90f0": ["B", "S"],
    "CAS.inline.92d7": ["P", "S"],
    "TWN.inline.97c2": ["20척"],
    "TWN.inline.983f": ["8"],
    "CAS.inline.8aef": ["500"],
    "SPA.inline.8c9a": ["500"],
    "OUT.inline.8d99": ["R  G  B  W"],
    "TM.inline.8af5": ["R  G  B  W", "LAUNCH"],
    "TM.restart": ["Control-RESET"],
}


def translations(rows, lines):
    expected = {
        r["id"]: r for r in rows if r["disposition"] in ("translate", "grammar")
    }
    result = {}
    for line in lines:
        entry = json.loads(line)
        key = entry["id"]
        require(
            key in expected and key not in result,
            "duplicate, locked or stale ID " + key,
        )
        row = expected[key]
        text = entry["ko"]
        require(set(entry) == {"id", "ko"} and isinstance(text, str), key)
        require(unicodedata.is_normalized("NFC", text), "non-NFC " + key)
        require(
            bool(text) == (row["disposition"] != "grammar"),
            "empty draft or English inflection " + key,
        )
        require(TOKEN.findall(text) == row["controls"], "controls/substitutions " + key)
        literal = TOKEN.sub("", text)
        require(
            all(
                "가" <= c <= "힣"
                or " " <= c <= "z"
                or c == "\n"
                and row["kind"] == "bitmap"
                for c in literal
            ),
            "invalid glyph " + key,
        )
        if (
            re.search("[A-Za-z]", TOKEN.sub("", row["english"]))
            and row["disposition"] == "translate"
        ):
            require(
                re.search("[가-힣]", literal)
                or key
                in (
                    "MAKE.INDATA.logo",
                    "MI.U1.inline.8609",
                    "GEN.inline.92a0",
                    "MI.U1.inline.7dd3",
                ),
                "missing Korean " + key,
            )
        if key in HINTS:
            for hint in HINTS[key]:
                require(hint in text, "missing input or clue " + hint + " in " + key)
        result[key] = text
    require(
        expected.keys() == result.keys(),
        "missing " + str(sorted(expected.keys() - result.keys())),
    )
    return result


def render(text, **values):
    # At a fresh line $8078 sets column one. Otherwise it advances first.
    output = ""
    for i, part in enumerate(TOKEN.split(text)):
        if i % 2 == 0:
            output += part
        elif part == "line":
            output += "\n"
        elif part == "indent":
            output += "\n "
        elif part == "fresh":
            output = (
                output.rstrip(" ") + "\n "
                if len(output.split("\n")[-1]) >= 2
                else output.rstrip(" ") + " "
            )
        elif part.startswith("space:"):
            output += " " * int(part[6:])
        elif part.startswith("glyph:"):
            output += "◆"
        else:
            output += dict(
                {"number:price": "9", "sex:male": "남성 ", "key:item": "a"}, **values
            )[part]
    return output


def measure(row, text):
    preview = render(text)
    lines = preview.split("\n")
    for i, line in enumerate(lines):
        limit = row.get("width", row["cells"]) if i else row["cells"]
        require(
            len(line) <= limit, f"{row['id']} row {i + 1}: {len(line)} > {limit} cells"
        )
    if row["kind"] == "bitmap":
        require(len(lines) * 8 <= row["bounds"][3], row["id"] + " vertical overflow")
    if row.get("y") is not None and row["y"] < 20:
        require(row["y"] + len(lines) <= 24, row["id"] + " vertical overflow")
    return preview


def compositions(t):
    """Combine consecutive calls and fixed-column fields for host review."""
    name = "Abcdefghijklm"

    def v(i):
        return f"MI.U1.vocabulary.{i:03}"

    def part(m, pc):
        return f"{m}.inline.{pc}"

    def text(*keys):
        return "".join(t.get(k, k) for k in keys)

    for i in range(26):
        yield v(i + 80), text(v(i + 80)), 30
    for i in range(1, 7):
        k = v(37 + i)
        yield "GEN " + k, " " * 10 + "◆" + t[k].ljust(15, ".") + "99", 40
    yield "GEN.inline.8e67", text("GEN.inline.8e67", name), 38
    yield (
        "GEN.inline.9255",
        text("GEN.inline.9255", "U1.PLAYER123456", "GEN.inline.92a0"),
        38,
    )
    for n in range(2):
        yield (
            "MI.U1.disk",
            text("MI.U1.inline.7dd3", f"MI.U1.disk.{n:03}", "MI.U1.inline.7de8"),
            30,
        )
    for race in range(1, 5):
        for job in range(65, 69):
            for sex in (0, 1):
                gender = t["MI.U1.inline.8603"] if sex else t["MI.U1.inline.8609"]
                yield (
                    f"Inventory {race}/{job}/{sex}",
                    text(
                        "MI.U1.inline.85bc",
                        name,
                        "MI.U1.inline.85da",
                        "10 ",
                        gender,
                        v(race),
                        " ",
                        v(job),
                    ),
                    36,
                )
    yield "MI.U1.inline.8876", text(name, "MI.U1.inline.8876"), 30
    for i in range(84):
        place = f"MI.U1.places.{i:03}"
        yield place, text("OUT.inline.9a50" if i % 21 >= 13 else "", place), 30
    for i in range(4):
        yield "OUT.signs.001", text("OUT.signs.001", f"MI.U1.creatures.{46 + i:03}"), 30
        for pc, num in [
            ("9447", f"MI.U1.places.{(3 - i) * 21 + 2:03}"),
            ("94b4", f"MI.U1.creatures.{30 + i * 5:03}"),
        ]:
            yield (
                "CAS " + num,
                text(" " * 7, part("CAS", pc), num, "CAS.inline.947e"),
                32,
            )
    for i in range(6, 46):
        k = f"MI.U1.creatures.{i:03}"
        if i < 22:
            for pc in ("8b8e", "8bc4", "8bee"):
                yield (
                    "OUT " + k,
                    text(part("OUT", pc), "OUT.inline.8c84", k, "OUT.inline.8c95"),
                    30,
                )
            yield (
                "OUT " + k,
                text(k, "OUT.inline.9848", "OUT.inline.98a1", "255", "OUT.inline.98c6"),
                30,
            )
        else:
            yield (
                "DNG " + k,
                text(
                    "DNG.inline.9a0e",
                    k,
                    "DNG.inline.9a2c",
                    "DNG.inline.9adc",
                    "65535",
                    "DNG.inline.9af5",
                ),
                30,
            )
    for i in range(8):
        k = f"CAS.court.{6 + i:03}"
        yield (
            "CAS " + k,
            text("CAS.inline.8ac4", k, "CAS.inline.8aef", "CAS.inline.8b7b"),
            32,
        )
    yield (
        "CAS.inline.94f2",
        text(
            "CAS.inline.94f2",
            name,
            "CAS.inline.94fe",
            "CAS.inline.952b",
            "255",
            "CAS.inline.9568",
            "CAS.inline.957d",
        ),
        32,
    )
    yield "CAS.inline.9397", text("CAS.inline.9397", "65535", "CAS.inline.93c3"), 32
    for correct in (True, False):
        yield (
            "CAS.inline.978a",
            text(
                "CAS.inline.978a",
                "CAS.inline.97a2" if correct else "",
                "CAS.inline.97b9",
            ),
            30,
        )
    for start, count in [(5, 16), (47, 11), (58, 6)]:
        for index in range(count):
            k = v(start + index)
            for m, pc in [("MI.U1", "8552"), ("TWN", "8eec"), ("CAS", "9081")]:
                if m != "MI.U1" and (not index or start == 47):
                    continue
                key = part(m, pc)
                yield (
                    key + " " + k,
                    text(t[key].replace("{key:item}", chr(97 + index)), k),
                    23,
                )
            if index:
                label = chr(97 + index) + ") " + t[k]
                yield "TWN " + k, label.ljust(18) + "- 65535", 26
    for i in range(16):
        yield (
            "OUT " + v(i + 21),
            text(v(86), "OUT.inline.8b36", v(i + 21), "OUT.inline.8a90", v(80)),
            30,
        )
        yield "DNG " + v(i + 5), text("DNG.inline.9b60", " ", v(i + 5), "!"), 30
    for pc in ("97c2", "983f", "98b3", "98d4", "98fe", "993b", "9957"):
        yield "TWN gossip " + pc, text("TWN.inline.978d", part("TWN", pc)), 32
    for npc in ("TWN.people.005", "TWN.alternate.000"):
        yield (
            "TWN gossip " + npc,
            text("TWN.inline.978d", "TWN.inline.9820", npc, "."),
            32,
        )
    for pc in ("912f", "9140"):
        k = part("GEN", pc)
        col = 7 if pc == "912f" else 8
        require(
            t[k][col - 1 : col + 2] == "( )", k + " number field must stay at column 16"
        )
        yield k, t[k].replace("( )", "(6)" if col == 7 else "(2)"), 30
    for i in range(4):
        yield (
            "MI.U1.inline.8337",
            render(t["MI.U1.inline.8337"]).split("\n")[i].ljust(5) + "9999",
            9,
        )
    for i in range(1, 7):
        yield (
            "TWN vehicles",
            text(
                part("TWN", ("9b16", "9b2e", "9b4b", "9b63", "9b96", "9bb3")[i - 1]),
                "65535",
            ),
            31,
        )
    for i in range(1, 11):
        yield (
            "DNG spell " + str(i),
            text(v(88), v(47 + i), "{indent}", f"DNG.dungeon_words.{i + 3:03}"),
            30,
        )
    for i in (72, 73):
        yield "OUT.signs.006", text(v(i), "OUT.signs.006"), 30
    for pc in ("8e0c", "8e93"):
        yield "OUT.inline." + pc, text("OUT.inline.8d99", part("OUT", pc)), 32
    for pc in ["9a15", "9a5b", "9acd"]:
        yield "TM " + pc, text("TM.inline.99e7", part("TM", pc)), 30
    yield (
        "SPA.inline.9771",
        text("SPA.inline.9771", "SPA.inline.978d", "SPA.inline.97a2"),
        30,
    )
    yield (
        "DNG.inline.9536",
        text(
            "DNG.inline.9536",
            "65535",
            "DNG.inline.9591",
            "DNG.inline.95b9",
            "9",
            "DNG.inline.95d8",
            "DNG.inline.95ed",
            "DNG.inline.95fd",
            "9",
            "DNG.inline.960b",
        ),
        30,
    )


def screens(t):
    """Place review text on a cell grid, before choosing glyph artwork."""

    def panel(title, fields):
        grid = [[" "] * 40 for _ in range(24)]
        for x, y, key in fields:
            content = t.get(key, key)
            for i, line in enumerate(render(content).split("\n")):
                start = x if i == 0 else 0
                require(
                    y + i < 24 and start + len(line) <= 40, title + " overflow " + key
                )
                for j, c in enumerate(line, start):
                    require(grid[y + i][j] == " ", title + " overlap " + key)
                    grid[y + i][j] = c
        return (
            title + "\n" + "\n".join("".join(line).rstrip() for line in grid).rstrip()
        )

    yield panel("GEN · A / B", [(12, 6, "GEN.inline.896c")])
    yield panel(
        "GEN · Attributes",
        [
            (8, 0, "GEN.inline.8acd"),
            (5, 3, t["GEN.inline.8fc6"] + "30"),
            (1, 15, "GEN.inline.8b34"),
        ]
        + [
            (10, 5 + i, "◆" + t[f"MI.U1.vocabulary.{38 + i:03}"].ljust(15, ".") + "10")
            for i in range(6)
        ],
    )
    for pc, menu in [("8cbb", "8c8b"), ("8d5e", "8d43"), ("8dd4", "8d9f")]:
        yield panel(
            "GEN · " + pc,
            [
                (8, 0, "GEN.inline.8acd"),
                (2, 16, "GEN.inline." + pc),
                (11, 18, "GEN.inline." + menu),
            ],
        )
    yield panel(
        "OUT · HUD",
        [
            (0, 20, t["OUT.inline.91a9"] + " " + t["MI.U1.vocabulary.006"] + "!"),
            (0, 22, t["MI.U1.vocabulary.098"] + t["OUT.inline.92e5"]),
        ]
        + [
            (31, 20 + i, label.ljust(5) + "9999")
            for i, label in enumerate(render(t["MI.U1.inline.8337"]).split("\n"))
        ],
    )
    for i in range(5):
        key = f"MAKE.INDATA.frame.{i}"
        yield panel(
            key,
            [
                (9 + (31 - len(line)) // 2, 5 + j, line)
                for j, line in enumerate(t[key].split("\n"))
            ],
        )
    yield panel("NIF", [(0, 0, "NIF.ending")])


def revision(body):
    digest = hashlib.sha256()
    for path in ("source.jsonl", "ko.jsonl", "glossary.md"):
        digest.update((KO / path).read_bytes())
    digest.update(body.encode())
    return digest.hexdigest()


def packet(rows, t):
    import html

    def cell(value):
        return "<pre>" + html.escape(value).replace("\n", "<br>") + "</pre>"

    body = [
        "# 울티마 I 한국어판 검토본",
        "",
        "[용어 및 입력 안내](glossary.md) · [검토 절차](README.md)",
        "",
        "Each ◆ stands for one native frame glyph. The text previews use one cell per syllable or Latin character. Browser font widths vary. The byte column counts original game bytes and UTF-8 draft bytes including placeholders. Native Korean encoding follows approval.",
        "",
        "## Screen previews",
        "",
        "~~~text",
        "\n\n".join(screens(t)),
        "~~~",
        "",
        "## Composed examples",
        "",
        "The examples combine lookup entries, prompts and generated fields. The longest player name uses 13 letters. Numeric tests include 255 and 65535.",
        "",
        "~~~text",
    ]
    count = 0
    for key, sentence, width in compositions(t):
        preview = render(sentence)
        require(
            max(map(len, preview.split("\n"))) <= width,
            "composed overflow " + key + " " + preview,
        )
        body.extend([key, preview, ""])
        count += 1
    body += ["~~~", ""]
    for module in (
        "MAKE.INDATA",
        "MI.U1",
        "GEN",
        "OUT",
        "TWN",
        "CAS",
        "DNG",
        "SPA",
        "TM",
        "NIF",
    ):
        body.extend(
            [
                "## " + module,
                "",
                "<table>",
                "<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>",
            ]
        )
        for row in rows:
            key = row["id"]
            if key not in t or row["module"] != module:
                continue
            preview = measure(row, t[key])
            source = (
                row["english"].replace("{key:item}", "a").replace("{number:price}", "X")
            )
            detail = ", ".join(row["controls"])
            if "input" in row:
                detail += " " + row["input"]
            if row["kind"] == "bitmap":
                detail += f" {row['asset']} {row['frame']} {row['bounds']}"
            if row.get("x") is not None:
                detail += f" x={row['x']} y={row.get('y')}"
            if row["kind"] == "indexed":
                detail += " " + " ".join(row["references"])
            if row["disposition"] == "grammar":
                preview = "(생략)"
            size = f"{len(row['hex']) // 2} / {len(t[key].encode())}"
            peak = max(map(len, preview.split("\n")))
            body.append(
                f"<tr><td>{key}<br>{detail}</td><td>{cell(render(source))}</td><td>{cell(preview)}</td><td>{size}</td><td>{peak}</td></tr>"
            )
        body += ["</table>", ""]
    result = "\n".join(line.rstrip() for line in "\n".join(body).split("\n"))
    digest = revision(result)
    print(f"{len(t)} drafts, {count} compositions, SHA-256 {digest}")
    return digest, result.replace("\n", f"\n\nReview SHA-256 {digest}\n", 1)


def require_approval(digest, output):
    # A hand-edited packet may still carry the originally generated digest.
    packet_path = KO / "packet.md"
    require(
        packet_path.is_file() and packet_path.read_bytes() == output.encode("utf-8"),
        "Review packet missing or stale. Regenerate with python3 tools/korean.py review",
    )
    review = (KO / "review.md").read_text()
    require(
        f"Approved SHA-256 {digest}" in review.splitlines(),
        "Human approval missing or stale for " + digest,
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "command", choices=["extract", "check", "review", "budget", "build"]
    )
    parser.add_argument(
        "--replay", type=Path, help="English replay directory for the extraction audit"
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=BUILD / "korean",
        help="Korean trial link and disk directory",
    )
    args = parser.parse_args()
    rows = extract()
    require(len({r["id"] for r in rows}) == len(rows), "duplicate source ID")
    source = KO / "source.jsonl"
    if args.command == "extract":
        if args.replay:
            audit(args.replay, rows)
        source.write_text(dump(rows))
        for m in BASE:
            print(m, dict(Counter(r["disposition"] for r in rows if r["module"] == m)))
        return
    require(source.read_text() == dump(rows), "stale source, rerun extract")
    t = translations(rows, (KO / "ko.jsonl").read_text().splitlines())
    digest, output = packet(rows, t)
    if args.command == "review":
        (KO / "packet.md").write_text(output)
    if args.command in ("budget", "build"):
        require_approval(digest, output)
        from korean_budget import prepare

        trial = prepare(rows, t, digest, args.output)
        if args.command == "build":
            trial.build()


if __name__ == "__main__":
    try:
        main()
    except (ValueError, FileNotFoundError) as error:
        raise SystemExit(str(error)) from error
