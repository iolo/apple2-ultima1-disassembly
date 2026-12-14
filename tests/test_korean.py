import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import korean as ko


class KoreanCatalog(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        subprocess.run(["python3", "tools/build.py", "build"], cwd=ko.ROOT, check=True)
        cls.rows = ko.extract()
        cls.lines = (ko.KO / "ko.jsonl").read_text().splitlines()

    def test_extraction(self):
        source = ko.dump(self.rows)
        self.assertEqual(source, (ko.KO / "source.jsonl").read_text())
        self.assertEqual(source, ko.dump(ko.extract()))
        self.assertEqual(
            [r["offset"] for r in self.rows if r["module"] == "U1.SYSTEM"],
            [0x1B7, 0x26B],
        )
        self.assertEqual(sum(r["kind"] == "inline" for r in self.rows), 416)
        self.assertEqual(sum(r["kind"] == "indexed" for r in self.rows), 369)
        by_id = {r["id"]: r for r in self.rows}
        self.assertIn("MI.U1:82d0/93de+3", by_id["SPA.flight.003"]["references"])
        self.assertIn("TWN:9187/a50f+7", by_id["TWN.shops.007"]["references"])
        self.assertEqual(by_id["GEN.inline.896c"]["resume"], 0x89FA)
        self.assertIn("Mondain's magical aura", by_id["TM.inline.95b1"]["english"])
        self.assertEqual(by_id["GEN.inline.896c"]["x"], 12)

    def test_bad_catalogs(self):
        for lines in [
            self.lines[1:],
            self.lines + self.lines[:1],
            self.lines + ['{"id":"U1.SYSTEM.error.01b7","ko":"금지"}'],
            self.lines + ['{"id":"missing","ko":"없음"}'],
        ]:
            with self.assertRaises(ValueError):
                ko.translations(self.rows, lines)
        for old, new in [
            ("{number:price}", "9"),
            ("{key:item}", "a"),
            ("Y-N", "Y"),
            ("{line}", "{bogus}"),
            ("인간", "인간"),
            ("인간", "인간|"),
        ]:
            changed = [x.replace(old, new) for x in self.lines]
            self.assertNotEqual(self.lines, changed)
            with self.assertRaises(ValueError):
                ko.translations(self.rows, changed)

    def test_layout(self):
        self.assertEqual(ko.render("A{space:2}B{indent}다{line}라"), "A  B\n 다\n라")
        self.assertEqual(ko.render("AB{fresh}C"), "AB\n C")
        with self.assertRaisesRegex(ValueError, "GEN.inline.896c"):
            ko.measure(
                next(r for r in self.rows if r["id"] == "GEN.inline.896c"), "가" * 29
            )

    def test_packet_and_approval(self):
        t = ko.translations(self.rows, self.lines)
        digest, body = ko.packet(self.rows, t)
        self.assertEqual(body, (ko.KO / "packet.md").read_text())
        self.assertIn("레벨 10 여성 인간 전사", body)
        self.assertNotIn("여성 남성", body)
        with tempfile.TemporaryDirectory() as tmp, patch.object(ko, "KO", Path(tmp)):
            packet = Path(tmp) / "packet.md"
            packet.write_text(body)
            review = Path(tmp) / "review.md"
            review.write_text("Pending")
            with self.assertRaisesRegex(ValueError, "Human approval"):
                ko.require_approval(digest, body)
            review.write_text("Approved SHA-256 " + digest)
            ko.require_approval(digest, body)
            with self.assertRaisesRegex(ValueError, "Human approval"):
                ko.require_approval("0" * 64, body)
            packet.write_text(body.replace("여성 인간 전사", "여성 엘프 전사"))
            with self.assertRaisesRegex(ValueError, "Review packet"):
                ko.require_approval(digest, body)
            packet.unlink()
            with self.assertRaisesRegex(ValueError, "Review packet"):
                ko.require_approval(digest, body)

    def test_changed_inputs_invalidate_review(self):
        files = {
            name: (ko.KO / name).read_bytes()
            for name in ("source.jsonl", "ko.jsonl", "glossary.md")
        }
        draft = ko.translations(self.rows, self.lines)
        digest, body = ko.packet(self.rows, draft)
        with tempfile.TemporaryDirectory() as tmp, patch.object(ko, "KO", Path(tmp)):
            for name, data in files.items():
                (ko.KO / name).write_bytes(data)
            self.assertEqual((digest, body), ko.packet(self.rows, draft))
            for name, data in files.items():
                with self.subTest(name=name):
                    (ko.KO / name).write_bytes(data + b"\n")
                    self.assertNotEqual(digest, ko.packet(self.rows, draft)[0])
                    (ko.KO / name).write_bytes(data)
            revised = dict(draft)
            revised["GEN.inline.8e67"] = "이름을 적으시오: "
            self.assertNotEqual(digest, ko.packet(self.rows, revised)[0])


class KoreanCodec(unittest.TestCase):
    def test_all_ordinals_and_controls(self):
        from tools.korean_budget import address, decode, encode

        chars = "".join(chr(0xAC00 + i) for i in range(540))
        ids = {c: i for i, c in enumerate(chars)}
        text = chars + "Y-N{line}{fresh}{indent}{space:14}{glyph:0e}"
        self.assertEqual(decode(encode(text, ids), chars), text)
        self.assertEqual(len({address(i) for i in range(540)}), 540)
        self.assertEqual(
            [address(i) for i in [0, 383, 384, 399, 503, 504, 539]],
            [0xD400, 0xDFF8, 0x400, 0x480, 0x7F0, 0x7CA8, 0x7DC0],
        )

    def test_bad_payloads(self):
        from tools.korean_budget import decode

        for data in [
            b"A\0B",
            b"\1xx",
            b"\2",
            b"\x7b",
            b"\x7f",
            b"\x7f\0",
            b"\x7f)",
            b"\xfc",
            b"\xfd",
            b"\xfe",
            b"\xff",
            b"\xfc\x7b",
            b"\xfd\x80",
            b"\xfe\x78",
            b"\xff\x24",
        ]:
            with self.subTest(data=data), self.assertRaises(ValueError):
                decode(data, "가" * 540)

    def test_reproducible_disk(self):
        import hashlib
        import json

        from tools import build

        subprocess.run(["python3", "tools/build.py", "build"], cwd=ko.ROOT, check=True)
        with tempfile.TemporaryDirectory() as tmp:
            images = []
            for label in ("first", "second"):
                target = Path(tmp) / label
                subprocess.run(
                    ["python3", "tools/korean.py", "build", "--output", target],
                    cwd=ko.ROOT,
                    check=True,
                )
                images.append((target / "ultima_i_korean.dsk").read_bytes())
                report = json.loads((target / "budget.json").read_text())
                self.assertEqual(report["failures"], [])
                self.assertEqual(report["disk"]["free"], 11)
                self.assertEqual(report["font"]["covered"], 556)
                for name in (
                    "U1.SYSTEM",
                    "U1.INTRO",
                    "PRODOS",
                    "STUPH",
                    "MAPCHARS",
                    "TCMAPS",
                ):
                    self.assertEqual(
                        hashlib.sha256(
                            (target / "payloads" / name).read_bytes()
                        ).hexdigest(),
                        json.loads((ko.ROOT / "disk/layout.json").read_text())["files"][
                            name
                        ]["sha256"],
                    )
            self.assertEqual(images[0], images[1])
            self.assertEqual(
                build.checked(build.REF), build.checked(build.OUT / build.NAME)
            )
