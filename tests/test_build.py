import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

from tools import assets, build


def clean(root):
    for folder in ("src", "disk", "assets"):
        shutil.copytree(build.ROOT / folder, root / folder)
    (root / "tools").mkdir()
    for tool in ("build.py", "assets.py"):
        shutil.copy(build.ROOT / "tools" / tool, root / "tools")


def assemble(root):
    subprocess.run(["python3", "tools/build.py", "build"], cwd=root, check=True)
    return (root / "build" / build.NAME).read_bytes()


def edit(name, source):
    if name == "vectors":
        return source.replace("move -25", "move -24", 1)
    if name == "world":
        return "1" * 31 + source[31:]
    if name == "locations":
        lines = source.splitlines()
        lines[46] = "1a" + lines[46][2:]
        return "\n".join(lines) + "\n"
    if name in assets.WORDS:
        return "Z" + source[4 if source.startswith(r"\x20") else 1 :]
    if name == "title":
        return "ab" + source[2:]
    if name == "logo":
        return "01" + source[2:]
    first = source.index("\n") + 1 if name in ("time", "space") else 0
    pos = first + 1
    return source[:pos] + ("#" if source[pos] == "." else ".") + source[pos + 1 :]


def consume(root, image):
    raw = build.blocks(image)
    files, _ = build.parse(raw)
    folder = root / "consumers"
    folder.mkdir()
    for name, f in files.items():
        data = b"".join(raw[b * 512 : b * 512 + 512] for b in f["blocks"])
        (folder / name).write_bytes(data[: f["eof"]])
    return json.loads(
        subprocess.check_output(["node", build.ROOT / "tests/consumer.cjs", folder])
    )


class Reconstruction(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.image = build.checked(build.REF)
        self.raw = build.blocks(self.image)
        self.files, self.ranges = build.parse(self.raw)
        self.payloads = {
            name: b"".join(self.raw[i * 512 : i * 512 + 512] for i in f["blocks"])[
                : f["eof"]
            ]
            for name, f in self.files.items()
        }

    def test_protect(self):
        for bad in (self.image[:-1], bytes([self.image[0] ^ 1]) + self.image[1:]):
            path = self.root / "changed.dsk"
            path.write_bytes(bad)
            result = subprocess.run(
                [
                    "python3",
                    build.ROOT / "tools/build.py",
                    "baseline",
                    "--reference",
                    path,
                ],
                capture_output=True,
            )
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(b"Wrong reference", result.stderr)
            self.assertEqual(build.checked(build.REF), self.image)

    def test_layout(self):
        self.assertEqual(build.pack(self.files, self.ranges, self.payloads), self.image)
        for bad in (self.ranges[1:], self.ranges + self.ranges[:1]):
            with self.assertRaises(ValueError):
                build.pack(self.files, bad, self.payloads)

    def test_round_trip(self):
        for key, (owner, start, size) in assets.REGIONS.items():
            with self.subTest(asset=key):
                data = self.payloads[owner][start : start + size]
                source = (build.ROOT / "assets" / (key + ".txt")).read_text()
                self.assertEqual(assets.decode(key, data), source)
                self.assertEqual(assets.encode(key, source), data)
                with self.assertRaises(ValueError):
                    assets.encode(key, source + source)

    def test_independent_builds(self):
        for name in ("one", "two"):
            root = self.root / name
            clean(root)
            self.assertEqual(assemble(root), self.image)
        # The immediate operand in the relocated error tone remains patchable.
        path = root / "src/U1.SYSTEM.s"
        path.write_text(
            path.read_text().replace(
                "lda #$20\n        sta tone_count", "lda #$21\n        sta tone_count"
            )
        )
        changed = assemble(root)
        delta = [i for i, v in enumerate(changed) if v != self.image[i]]
        offset = 0x574
        block = self.files["U1.SYSTEM"]["blocks"][offset // 512]
        self.assertEqual(
            delta, [build.sector(block * 2 + offset % 512 // 256) + offset % 256]
        )
        with self.assertRaisesRegex(ValueError, r"U1.SYSTEM\+0x574"):
            build.compare(
                root / "build" / build.NAME, build.REF, self.files, self.ranges
            )
        shutil.copy(build.ROOT / "src/U1.SYSTEM.s", path)
        self.assertEqual(assemble(root), self.image)

    def test_consumers(self):
        clean(self.root)
        base = consume(self.root, self.image)
        expected = {}
        for name, (owner, start, size) in assets.REGIONS.items():
            path = self.root / "assets" / (name + ".txt")
            text = edit(name, path.read_text())
            path.write_text(text)
            updated = assets.encode(name, text)
            before = self.payloads[owner][start : start + size]
            changes = [(x, y) for x, y in zip(before, updated) if x != y]
            self.assertEqual(len(changes), 1, name)
            original, new = changes[0]
            if name == "world":
                original, new = (original & 7) * 2, (new & 7) * 2
            self.assertEqual(base[name], original, name)
            expected[name] = new
        sound = self.root / "src/STUPH.s"
        sound.write_text(
            sound.read_text().replace("PULSE_DELAY = 48", "PULSE_DELAY = 49")
        )
        result = assemble(self.root)
        observed = consume(self.root / "build", result)
        self.assertGreater(observed.pop("pulse_cycles"), base["pulse_cycles"])
        self.assertEqual(observed, expected)
        shutil.copy(build.ROOT / "src/STUPH.s", sound)
        for asset in (build.ROOT / "assets").glob("*.txt"):
            shutil.copy(asset, self.root / "assets")
        self.assertEqual(assemble(self.root), self.image)


if __name__ == "__main__":
    unittest.main()
