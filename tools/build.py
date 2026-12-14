"""Reconstruct the DOS-sector-order 140K release."""

import argparse
import hashlib
import json
import os
import platform
import subprocess
from pathlib import Path

if __package__:
    from . import assets
else:
    import assets

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build"
DISK = ROOT / "disk"
NAME = "ultima_i_rewrite.dsk"
REF = ROOT / "org" / NAME
SHA = "d87e4d766267f29d371e297f4cabd0df3091e44188496009c781a9f922294b0e"
ORDER = (0, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 15)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def checked(path):
    data = path.read_bytes()
    if len(data) != 143360 or digest(data) != SHA:
        raise ValueError(f"Wrong reference {path}: {len(data)} bytes, {digest(data)}")
    return data


def sector(i):
    return 256 * ((i // 16) * 16 + ORDER[i % 16])


def blocks(data):
    return b"".join(data[sector(i) : sector(i) + 256] for i in range(560))


def parse(raw, *, expected_free=21):
    files = {}
    owners = ["free"] * 280

    def claim(b, role):
        if owners[b] != "free":
            raise ValueError(f"Block {b} conflict: {owners[b]}, {role}")
        owners[b] = role
        return raw[b * 512 : b * 512 + 512]

    claim(0, "boot")
    claim(1, "boot")
    bitmap = claim(6, "bitmap")
    for b in range(2, 6):
        directory = claim(b, "directory")
        for pos in range(43 if b == 2 else 4, 512 - 38, 39):
            e = directory[pos : pos + 39]
            if not e[0]:
                continue
            if e[0] >> 4 != 2:
                raise ValueError("Expected a sapling file")
            name = e[1 : 1 + (e[0] & 15)].decode()

            def number(i, n=2):
                return int.from_bytes(e[i : i + n], "little")

            index = number(17)
            table = claim(index, "index " + name)
            eof = number(21, 3)
            chain = [table[i] + 256 * table[i + 256] for i in range((eof + 511) // 512)]
            if len(chain) + 1 != number(19):
                raise ValueError(f"Wrong block count for {name}")
            payload = b"".join(claim(k, name) for k in chain)[:eof]
            files[name] = dict(
                type=e[16],
                aux=number(31),
                created=e[24:28].hex(),
                modified=e[33:37].hex(),
                eof=eof,
                index=index,
                blocks=chain,
                sha256=digest(payload),
            )
    if len(files) != 16 or owners.count("free") != expected_free:
        raise ValueError("Unexpected catalog")
    for i, owner in enumerate(owners):
        if bool(bitmap[i // 8] & (128 >> (i % 8))) != (owner == "free"):
            raise ValueError(f"Bitmap mismatch at block {i}")
    ranges = []
    for i, owner in enumerate(owners):
        start = i * 512
        if owner in files:
            f = files[owner]
            offset = f["blocks"].index(i) * 512
            size = min(512, f["eof"] - offset)
            ranges.append([start, size, owner, offset])
            if size == 512:
                continue
            start += size
            owner = "slack " + owner
        ranges.append([start, 512 * (i + 1) - start, owner, 0])
    return files, ranges


def baseline(path):
    raw = blocks(checked(path))
    files, ranges = parse(raw)
    exports = OUT / "exports"
    exports.mkdir(exist_ok=True)
    for name, f in files.items():
        data = subprocess.check_output(
            ["a2kit", "get", "-d", path, "-f", name, "-t", "raw", "--trunc"]
        )
        if digest(data) != f["sha256"]:
            raise ValueError(f"a2kit mismatch for {name}")
        (exports / name).write_bytes(data)
    manifest = dict(files=files, ranges=ranges)
    (OUT / "layout.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print("Python", platform.python_version())
    for tool in ["a2kit", "cl65", "ca65", "ld65", "da65", "node"]:
        subprocess.run([tool, "--version"], check=True)
    emulator = Path(os.getenv("APPLE2TS", ROOT.parent / "apple2ts")).resolve()
    if (emulator / ".git").exists():
        print(
            "Apple2TS",
            subprocess.check_output(
                ["git", "-C", emulator, "rev-parse", "HEAD"], text=True
            ).strip(),
        )
    else:
        print("Apple2TS checkout unavailable")
    subprocess.run(
        [
            "da65",
            "-S",
            "0x2000",
            exports / "U1.SYSTEM",
            "-o",
            OUT / "system-candidate.s",
        ],
        check=True,
    )
    print("16 payloads match a2kit")
    return raw, files, ranges


def pack(files, ranges, payloads):
    data = bytearray(143360)
    used = bytearray(len(data))
    system = (DISK / "boot.bin").read_bytes() + (DISK / "directory.bin").read_bytes()
    bitmap = bytearray(512)
    for pos, n, key, offset in ranges:
        if key == "free":
            b = pos // 512
            bitmap[b // 8] |= 128 >> (b % 8)
    for name, f in files.items():
        if len(payloads[name]) != f["eof"]:
            raise ValueError(f"{name}: expected {f['eof']} bytes")
    for pos, n, key, offset in ranges:
        if pos < 0 or n <= 0 or pos + n > len(data) or any(used[pos : pos + n]):
            raise ValueError(f"Invalid or overlapping range at {pos}")
        if key in files:
            chunk = payloads[key][offset : offset + n]
        elif key in ("boot", "directory"):
            chunk = system[pos : pos + n]
        elif key == "bitmap":
            chunk = bitmap
        elif key.startswith("index "):
            chunk = bytearray(512)
            for i, b in enumerate(files[key.split()[1]]["blocks"]):
                chunk[i], chunk[i + 256] = b % 256, b // 256
        elif key == "free" or key.startswith("slack "):
            chunk = bytes(n)
        else:
            raise ValueError(key)
        if len(chunk) != n:
            raise ValueError(key)
        used[pos : pos + n] = bytes([1]) * n
        data[pos : pos + n] = chunk
    if not all(used):
        raise ValueError(f"Gap at {used.index(0)}")
    return blocks(data)  # the sector permutation is its own inverse


def compare(path, ref, files, ranges):
    original = checked(ref)
    actual = path.read_bytes()
    if len(actual) != len(original):
        raise ValueError(f"Image size {len(actual)}")
    differences = []
    for i, (a, b) in enumerate(zip(original, actual)):
        if a != b:
            p = sector(i // 256) + i % 256
            start, _, key, off = next(r for r in ranges if r[0] <= p < r[0] + r[1])
            differences.append(
                f"image {i:#x}, block {p // 512}, {key}+{off + p - start:#x}: expected {a:02x}, got {b:02x}"
            )
    if differences:
        report = path.with_suffix(".diff.txt")
        report.write_text("\n".join(differences) + "\n")
        raise ValueError(
            f"{differences[0]} ({len(differences)} differences in {report})"
        )
    if parse(blocks(actual)) != (files, ranges):
        raise ValueError("Manifest differs")
    subprocess.run(["cmp", ref, path], check=True)
    print(path, digest(actual), "identical")


def produce(name, meta):
    if name == "PRODOS":
        return (DISK / name).read_bytes()
    for asset, (owner, offset, size) in assets.REGIONS.items():
        if owner == name:
            data = assets.encode(
                asset, (ROOT / "assets" / (asset + ".txt")).read_text()
            )
            if size == meta["eof"]:
                return data
            (OUT / (asset + ".bin")).write_bytes(data)
    obj = OUT / (name + ".o")
    binary = OUT / (name + ".bin")
    subprocess.run(
        [
            "ca65",
            "-I",
            ".",
            "--bin-include-dir",
            ".",
            "-o",
            obj,
            "-l",
            OUT / (name + ".lst"),
            ROOT / "src" / (name + ".s"),
        ],
        cwd=ROOT,
        check=True,
    )
    subprocess.run(
        ["ld65", "-C", DISK / "link.cfg", "-o", binary, obj], cwd=ROOT, check=True
    )
    linked = binary.read_bytes()
    for asset, (owner, offset, size) in assets.REGIONS.items():
        if (
            owner == name
            and linked[offset : offset + size] != (OUT / (asset + ".bin")).read_bytes()
        ):
            raise ValueError(f"{asset} moved from {name}+{offset:#x}")
    return linked


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("command", choices=["baseline", "repack", "build", "verify"])
    parser.add_argument("--reference", type=Path, default=REF)
    args = parser.parse_args()
    OUT.mkdir(exist_ok=True)
    if args.command in ("baseline", "repack"):
        baseline(args.reference)
        if args.command == "baseline":
            return
    layout = json.loads((DISK / "layout.json").read_text())
    files, ranges = layout["files"], layout["ranges"]
    if args.command == "verify":
        return compare(OUT / NAME, args.reference, files, ranges)
    if args.command == "repack":
        payloads = {k: (OUT / "exports" / k).read_bytes() for k in files}
        path = OUT / "repack.dsk"
        path.write_bytes(pack(files, ranges, payloads))
        return compare(path, args.reference, files, ranges)
    payloads = {k: produce(k, f) for k, f in files.items()}
    image = pack(files, ranges, payloads)
    actual, allocation = parse(blocks(image))
    if allocation != ranges or any(
        actual[k]["sha256"] != digest(v) for k, v in payloads.items()
    ):
        raise ValueError("Stored payload or allocation differs from build inputs")
    (OUT / NAME).write_bytes(image)
    print(NAME, digest(image))


if __name__ == "__main__":
    main()
