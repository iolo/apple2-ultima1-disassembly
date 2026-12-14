"""Exercise the Korean disk and the English save boundary on disposable media."""

import json
import subprocess
import tempfile
from pathlib import Path

from replay import OUT, REF, ROOT, RUNS, checked, digest, save_data, session

from korean import require

GAME = OUT / "korean/ultima_i_korean.dsk"
EXTRA = {
    "shop": ("town", ["0.1:xy0e0e", "1:54", "1:42"], [63.7]),
    "king": ("castle", ["0.1:xy2106", "1:54", "1:53"], [63.7]),
    "walk": ("dungeon", ["1:15", "1:0b"], [71.2, 72.2]),
    "space": ("reload", ["0:shuttle", "12:@20", "3:20", "3:49"], [60, 63]),
    "hit": ("reload", ["7:@4"], [52]),
    "error": ("reload", ["3:20", "3:41"], [51]),
}


def run(dest):
    blank = dest / "blank.dsk"
    subprocess.run(
        ["a2kit", "mkdsk", "-t", "do", "-o", "prodos", "-v", "U1.PLAYER", "-d", blank],
        check=True,
    )
    results = {}
    for name in [
        *RUNS,
        *EXTRA,
        "english_create",
        "english_save",
        "en_to_ko",
        "ko_to_en",
    ]:
        case, extra, more = EXTRA.get(name, (name.removeprefix("english_"), [], []))
        if name in ("en_to_ko", "ko_to_en"):
            case = "reload"
        if name == "injected":
            extra = ["40", "0.1:20"]
            more = [136, 136.1]
        events, times = RUNS[case]
        game = REF if name.startswith("english_") or name == "ko_to_en" else GAME
        player = (
            blank
            if case == "create" or name == "error"
            else dest
            / {
                "english_save": "english_create",
                "en_to_ko": "english_save",
                "ko_to_en": "save",
                "reload": "save",
            }.get(name, "create")
            / "saved.woz"
        )
        result = session(
            dest / name,
            game,
            player,
            events + extra,
            times + more,
            case="error" if name == "error" else case,
        )
        results[name] = {"events": events + extra, "checkpoints": result}
        (dest / "runs.json").write_text(json.dumps(results, indent=2) + "\n")
        print(name, flush=True)


def snapshot(folder, when):
    return (folder / f"{round(when * 1e6)}.ram").read_bytes()


def screenshot(folder, when):
    data = snapshot(folder, when)
    page = int((folder / f"{round(when * 1e6)}.page").read_text())
    return [
        bytes(b & 127 for b in data[p : p + 40])
        for y in range(192)
        for p in [page * 8192 + (y % 8) * 1024 + (y // 8 % 8) * 128 + y // 64 * 40]
    ]


def png(lines):
    import struct
    import zlib

    def chunk(key, data):
        return (
            struct.pack(">I", len(data))
            + key
            + data
            + struct.pack(">I", zlib.crc32(key + data))
        )

    pixels = b"".join(
        b"\0" + bytes(255 * ((b >> i) & 1) for b in line for i in range(7))
        for line in lines
    )
    return (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", struct.pack(">IIBBBBB", 280, 192, 8, 0, 0, 0, 0))
        + chunk(b"IDAT", zlib.compress(pixels, 9))
        + chunk(b"IEND", b"")
    )


SCENES = {
    "intro": ("title", 50, "로드 브리티시"),
    "menu": ("create", 35, "새 인물 만들기"),
    "attributes": ("create", 37, "남은 능력치 점수"),
    "outdoors": ("reload", 45, "생명력"),
    "shop": ("shop", 63.7, "악동 노만의 무기점"),
    "king": ("king", 63.7, "떠나서 이곳을 찾게나"),
    "dungeon": ("walk", 72.2, "지하층"),
    "space": ("space", 63, "구역 탐색"),
    "error": ("error", 45, "플레이어 디스크를 넣으시오"),
    "recovery": ("error", 51, "남은 능력치 점수"),
    "machine": ("injected", 84, "안에 들어서니"),
    "ending": ("injected", 136, "은빛 번개가"),
    "restart": ("injected", 136.1, "다시 시작하려면"),
}


def verify(dest):
    from korean_budget import font_data

    evidence = dest / "evidence"
    evidence.mkdir(exist_ok=True)
    results = json.loads((dest / "runs.json").read_text())
    baseline = json.loads((ROOT / "korean/baseline.json").read_text())
    text = (ROOT / "korean/ko.jsonl").read_text()
    _, font = font_data(
        {c for _, _, line in SCENES.values() for c in line if not c.isascii()}
    )
    font[" "] = bytes(8)
    for name, (case, time, line) in SCENES.items():
        lines = screenshot(dest / case, time)
        (evidence / (name + ".png")).write_bytes(png(lines))
        require(line in text, line)
        pattern = [bytes(font[c][j] for c in line) for j in range(8)]
        require(
            any(
                all(
                    lines[y + j][x : x + len(line)] == pat
                    for j, pat in enumerate(pattern)
                )
                for y in range(185)
                for x in range(41 - len(line))
            ),
            f"{name}: {line}",
        )
    glyphs = (GAME.parent / "glyphs.bin").read_bytes()
    for name, result in results.items():
        folder = dest / name
        if name != "error":
            record = save_data(folder / "saved.woz")
            require(len(record) == 458 and record[75:77] == b"U\0", name)
            result["record"] = digest(record)
        if name in ("save", "reload", "english_save", "en_to_ko", "ko_to_en"):
            ram = snapshot(folder, 56 if "save" in name else 45)
            src = "english_save" if name == "en_to_ko" else "save"
            if "save" not in name:
                require(record == save_data(dest / src / "saved.woz"), name)
            require(
                ram[0x7E6D:0x8037] == record
                and ram[:2] == record[6:8] == bytes([40, 33]),
                name,
            )
        if name == "injected":
            # The restart text has run by now. Only the self-modifying
            # glyph fetch operand and carry accumulator may have changed.
            ram = snapshot(folder, 136)
            require(
                all(
                    ram[p] == ram[p + 0x3300]
                    for p in range(0x7700, 0x8000)
                    if p not in (0x7C94, 0x7C95, 0x7C97)
                ),
                "NIF restore",
            )
        if name.startswith("english_"):
            require(digest(record) == baseline[name[8:]]["record"], name)
            continue
        if name == "ko_to_en":
            continue
        if name in RUNS and name != "injected":
            when = RUNS[name][1][-1]
            ram = snapshot(folder, when)
            expected = baseline[name]["checkpoints"][str(when)]
            english = save_data(dest / "english_create/saved.woz")
            state = bytearray(ram[0x7E6D:0x8037])
            state[130:132] = english[130:132]  # GEN's two random SPA seeds
            require(
                digest(state) == expected["player"] and list(ram[:2]) == expected["xy"],
                name,
            )
        for when in result["checkpoints"]:
            ram = snapshot(folder, float(when))
            if (
                (name == "create" and when == "25")
                or (name == "title" and float(when) < 80)
                or (name == "injected" and when == "96")
            ):
                continue  # pre-install or NIF staging
            require(
                ram[0x7E53:0x7E6D] == b"\x0b\x0a\x15\x08 \x01ABCDEFGHIKNOQRSTUVXZ",
                name + " command keys",
            )
            installed = (
                ram[0xC400:0xD000]
                + b"".join(ram[p : p + 120] for p in range(1024, 2048, 128))
                + ram[0x7CA8:0x7DC8]
            )
            require(installed == glyphs, f"{name}/{when} glyph storage changed")
    opens = [
        s.split()[-1]
        for s in (dest / "hit/events.log").read_text().splitlines()
        if " MLI " in s and " c8 " in s
    ]
    require(opens[-3:] == ["OUT", "/RAM/OUT", "/RAM/OUT"], "cache hit")
    require(len(results) == len(RUNS) + len(EXTRA) + 4, "incomplete run")
    report = {"disk": digest(GAME.read_bytes()), "scenes": SCENES, "runs": results}
    (evidence / "results.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n"
    )
    print("Verified", len(results), "boots and", len(SCENES), "HGR captures")


if __name__ == "__main__":
    checked(REF)
    dest = Path(tempfile.mkdtemp(prefix="ko-test-", dir=OUT))
    print(dest, flush=True)
    run(dest)
    verify(dest)
