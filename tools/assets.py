"""Lossless text sources for fixed-size Apple II assets."""

import itertools
import re
import struct

# file, offset, length. The ending screen occupies 192 packed scanlines.
REGIONS = {
    "shops": ("TWN", 0xA50F - 0x8956, 0xA92D - 0xA50F),
    "signs": ("OUT", 0x9ADE - 0x8956, 0x9D9C - 0x9ADE),
    "court": ("CAS", 0x9E3F - 0x8956, 0x9EA8 - 0x9E3F),
    "intro_frames": ("MAKE.INDATA", 0x9BD, 5 * 43 * 31),
    "intro_parts": ("MAKE.INDATA", 0x9BD + 5 * 43 * 31, 0x2BEC - 0x9BD - 5 * 43 * 31),
    "dungeon_words": ("DNG", 0xA538 - 0x8956, 134),
    "vectors": ("DNG", 0xA692 - 0x8956, 2567),
    "space": ("SPA", 0xA1CF - 0x8956, 3665),
    "time": ("TM", 0xA47E - 0x8956, 0xA78A - 0xA47E),
    "ending": ("NIF", 0, 7680),
    "town_tiles": ("MAPCHARS", 0, 1024),
    "locations": ("TCMAPS", 0, 7660),
    "font": ("STUPH", 0, 1024),
    "terrain": ("STUPH", 1024, 1536),
    "world": ("GEN", 0x9440 - 0x8956, 3273),
    "logo": ("MAKE.INDATA", 0x26F, 0x9BD - 0x26F),
    "title": ("MAKE.INDATA", 0x2BEC, 0x3635 - 0x2BEC),
    "skull": ("MI.U1", 3, 940),
    "vocabulary": ("MI.U1", 0x3AF, 0x6A8 - 0x3AF),
    "creatures": ("MI.U1", 0x6D6, 0x86F - 0x6D6),
    "places": ("MI.U1", 0x917, 0xDCC - 0x917),
}
RASTERS = {
    "intro_frames": (215, 31),
    "font": (8, 128),
    "terrain": (16, 96),
    "town_tiles": (16, 64),
    "ending": (192, 40),
    "skull": (94, 10),
}
WORDS = {
    "shops",
    "signs",
    "court",
    "dungeon_words",
    "vocabulary",
    "creatures",
    "places",
}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rows(data, width):
    for i in range(0, len(data), width):
        yield data[i : i + width]


def dots(byte):
    return ("+" if byte & 128 else "-") + "".join(
        "#" if byte >> bit & 1 else "." for bit in range(7)
    )


def tokens(data, logo=False):
    i = 0
    while i < len(data):
        n = data[i]
        i += 1
        if logo and n >= 128:
            yield f"{n & 127:02x}*{(data[i] or 256) + 1}"
            i += 1
        elif not logo and n == 247:
            yield f"{data[i + 1]:02x}*{data[i]}"
            i += 2
        elif not logo and n == 249:
            size, count = data[i : i + 2]
            i += 2
            yield f"{count}(" + " ".join(tokens(data[i : i + size])) + ")"
            i += size
        else:
            yield f"{n:02x}"


def decode(name, data):
    if name in RASTERS:
        height, width = RASTERS[name]
        # Font and tile tables store all patterns of each scanline together.
        if name in ("font", "terrain", "town_tiles"):
            groups = zip(*rows(data, width))
        else:
            groups = rows(data, width)
        lines = [" ".join(map(dots, g)) for g in groups]
    elif name == "intro_parts":
        lines = [" ".join(map(dots, line)) for line in rows(data, 8)]
    elif name == "vectors":
        offsets = struct.unpack("<25H", data[:50]) + (len(data),)
        lines = []
        for a, b in zip(offsets, offsets[1:]):
            for x, y, pen in struct.iter_unpack("bbB", data[a:b]):
                lines.append(
                    "end" if x == y == 0 else f"{'draw' if pen else 'move'} {x} {y}"
                )
    elif name in ("space", "time"):
        lines = []
        pos = 252 if name == "space" else 0
        for i in range(36 if name == "space" else 24):
            if name == "space":
                lo, hi, x, y, w, h, size = data[i:252:36]
                require(
                    lo + 256 * hi == 0xA1CF + pos and w * h == size, "space pointer"
                )
                copies = 7 if i < 9 else 1
                lines.append(f"{w} {h} {x} {y}")
            else:
                w, h = data[pos : pos + 2]
                pos += 2
                copies = 1
                lines.append(f"{w} {h}")
            end = pos + w * h * copies
            lines.extend(" ".join(map(dots, line)) for line in rows(data[pos:end], w))
            pos = end
        require(pos == len(data), "sprite extent")
    elif name in WORDS:
        lines = []
        start = 0
        for i, n in enumerate(data):
            if n & 128:
                word = data[start:i] + bytes([n & 127])
                lines.append(
                    "".join(
                        chr(v)
                        if 32 <= v < 127
                        and v != 92
                        and (v != 32 or idx < len(word.rstrip()))
                        else f"\\x{v:02x}"
                        for idx, v in enumerate(word)
                    )
                )
                start = i + 1
        require(start == len(data), "unterminated word")
    elif name == "locations":
        lines = []
        for record in rows(data[20:], 764):
            lines.extend(row.hex(" ") for row in rows(record[:684], 38))
            lines.extend(row.hex(" ") for row in rows(record[684:], 16))
    elif name == "world":
        lines = []
        for offset in struct.unpack("<4H", data[:8]):
            pixels = "".join(
                str(n & 7) * (n >> 3) for n in data[offset : data.index(0, offset)]
            )
            require(len(pixels) == 4096, "world extent")
            lines.extend(rows(pixels, 64))
    elif name in ("logo", "title"):
        stream = list(tokens(data if name == "logo" else data[2:-2], name == "logo"))
        lines = [" ".join(row) for row in rows(stream, 12)]
    else:
        raise KeyError(name)
    return "\n".join(lines) + "\n"


def compress(source, logo=False):
    """Return the packed bytes and expansion length. F9 counts *stored* bytes."""
    output = bytearray()
    length = 0
    for token in re.findall(r"\d+\([^()]*\)|\S+", source):
        if "(" in token:
            count, sub = token[:-1].split("(")
            packed, size = compress(sub)
            require(not logo and packed and int(count) > 0, "bad pattern")
            output.extend([249, len(packed), int(count)])
            output.extend(packed)
            length += int(count) * size
        else:
            value, star, count = token.partition("*")
            n = int(value, 16)
            require(0 <= n < 128 if logo else n not in (247, 249), "reserved symbol")
            if not star:
                output.append(n)
                length += 1
            elif logo:
                require(2 <= int(count) <= 257, "logo run")
                output.extend([128 + n, (int(count) - 1) % 256])
                length += int(count)
            else:
                require(int(count) > 0, "empty run")
                output.extend([247, int(count), n])
                length += int(count)
    return output, length


def parse_row(line):
    row = line.split()
    require(all(re.fullmatch("[+-][.#]{7}", v) for v in row), "bad dots")
    return bytes(
        128 * (v[0] == "+") + sum((c == "#") << i for i, c in enumerate(v[1:]))
        for v in row
    )


def encode(name, source):
    lines = source.splitlines()
    out = bytearray()
    if name in RASTERS:
        h, w = RASTERS[name]
        patterns = name in ("font", "terrain", "town_tiles")
        require(len(lines) == (w if patterns else h), "raster count")
        grid = []
        for line in lines:
            row = parse_row(line)
            require(len(row) == (h if patterns else w), "raster width")
            grid.append(row)
        for row in zip(*grid) if patterns else grid:
            out.extend(row)
    elif name == "intro_parts":
        for line in lines:
            out.extend(parse_row(line))
    elif name == "vectors":
        pointers = [50]
        for line in lines:
            if line == "end":
                out.extend(bytes(3))
                pointers.append(50 + len(out))
                continue
            mode, x, y = line.split()
            require(mode in ("draw", "move") and (int(x) or int(y)), "bad vector")
            out.extend(struct.pack("bbB", int(x), int(y), mode == "draw"))
        require(len(pointers) == 26 and lines[-1] == "end", "expected 25 shapes")
        out = struct.pack("<25H", *pointers[:-1]) + out
    elif name in ("space", "time"):
        stream = iter(lines)
        if name == "space":
            out.extend(bytes(252))
        for i in range(36 if name == "space" else 24):
            dims = list(map(int, next(stream).split()))
            w, h = dims[:2]
            require(w > 0 and h > 0, "bad dimensions")
            if name == "space":
                _, _, x, y = dims
                addr = 0xA1CF + len(out)
                out[i:252:36] = bytes([addr % 256, addr // 256, x, y, w, h, w * h])
                copies = 7 if i < 9 else 1
            else:
                require(len(dims) == 2, "expected width height")
                out.extend(dims)
                copies = 1
            for _ in range(copies * h):
                row = parse_row(next(stream))
                require(len(row) == w, "sprite width")
                out.extend(row)
        require(next(stream, None) is None, "trailing sprite data")
    elif name in WORDS:
        for line in lines:
            require(line and line.isascii(), "invalid word")
            raw = re.sub(r"\\x([\da-fA-F]{2})", lambda m: chr(int(m[1], 16)), line)
            require(raw.isascii(), "use 7-bit text")
            out.extend(raw.encode())
            out[-1] |= 128
    elif name == "locations":
        out.extend(struct.pack("<10H", *range(0x4014, 0x4014 + 7640, 764)))
        for i, line in enumerate(lines):
            row = bytes.fromhex(line)
            require(len(row) == (38 if i % 23 < 18 else 16), "location width")
            out.extend(row)
    elif name == "world":
        require(
            len(lines) == 256 and all(re.fullmatch("[0-7]{64}", r) for r in lines),
            "world grid",
        )
        out.extend(bytes(8))
        for i, region in enumerate(rows(lines, 64)):
            struct.pack_into("<H", out, 2 * i, len(out))
            for tile, run in itertools.groupby("".join(region)):
                count = len(list(run))
                while count:
                    size = min(count, 31)
                    out.append(size * 8 + int(tile))
                    count -= size
            out.append(0)
    elif name in ("logo", "title"):
        out, size = compress(source, name == "logo")
        if name == "title":
            require(size == 7680, "wrong title expansion")
            out = b"\xf7\xf9" + out + b"\0\0"
        else:
            require(size == 8194, "wrong logo expansion")
    expected = REGIONS[name][2]
    require(len(out) == expected, f"{name} occupies {len(out)}, expected {expected}")
    return bytes(out)
