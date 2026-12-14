"""Cold-boot comparisons on disposable game and player disks."""

import json
import os
import shutil
import subprocess
from pathlib import Path

from build import NAME, OUT, REF, ROOT, checked, digest

EMU = Path(os.getenv("APPLE2TS", ROOT.parent / "apple2ts")).resolve()
START = ["25", "10:20"]
NEW = START + ["2:41"] + ["0.2:15"] * 15 + ["1:0a"] + ["0.2:15"] * 15
NEW += ["1:20", "1:41", "1:41", "1:41", "1:55", "1:0d", "12:59", "5:42"]
LOAD = START + ["10:42"]
RUNS = {
    "create": (NEW, [25, 35, 37, 44, 45, 48, 50, 62, 67]),
    "title": (
        ["30", "10", "10", "10", "10", "10:20", "10:42"],
        [30, 40, 50, 60, 70, 80, 90],
    ),
    "save": (LOAD + ["1:15", "10:51"], [45, 46, 56]),
    "reload": (LOAD, [45]),
    "town": (LOAD + ["0.6:0b"] + ["0.6:08"] * 10 + ["10:45"], [61.6]),
    "castle": (LOAD + ["0.6:0b"] * 2 + ["0.6:08"] * 9 + ["10:45"], [61.6]),
    "dungeon": (LOAD + ["0.6:0b"] * 17 + ["0.6:15"] * 4 + ["0.6:0b", "12:45"], [70.2]),
    "injected": (LOAD + ["12:@8", "12:@20", "15:@24", "12:!9052"], [57, 69, 84, 96]),
}


def save_data(path):
    return subprocess.check_output(
        ["a2kit", "get", "-d", path, "-t", "raw", "--trunc", "-f", "U1.VARS"]
    )


def session(folder, game, player, events, times, *, case=None):
    folder.mkdir(parents=True)
    media = folder / "game.dsk"
    shutil.copyfile(game, media)
    disk = folder / player.name
    shutil.copyfile(player, disk)
    with (folder / "events.log").open("w") as log:
        subprocess.run(
            ["node", ROOT / "tools/trace.cjs", media, disk, *events],
            cwd=folder,
            env=dict(os.environ, APPLE2TS=str(EMU)),
            stdout=log,
            check=True,
            timeout=180,
        )
    receipt = {}
    for time in times:
        data = (folder / f"{round(time * 1e6)}.ram").read_bytes()
        receipt[str(time)] = dict(
            main_ram=digest(data[:0xC000]),
            screens=digest(data[0x2000:0x6000]),
            player=digest(data[0x7E6D:0x8037]),
            xy=list(data[:2]),
        )
    trace = json.loads((folder / "trace.json").read_text())
    expected = [
        ("U1.SYSTEM", "2000"),
        ("U1.INTRO", "800"),
        ("MAKE.INDATA", "1e00"),
        ("MI.U1", "7000"),
        ("STUPH", "1583"),
        ("GEN", "8956"),
        ("/RAM/OUT", "8956"),
    ]
    if case == "error":
        expected.pop()  # No OUT dispatch with an empty player disk.
    expected += {
        "error": [("GEN", "8a33")],
        "create": [("GEN", "8ac3")],
        "title": [("MAKE.INDATA", "dfd")],
        "save": [("/RAM/OUT", "92ca")],
        "reload": [("/U1.PLAYER/U1.VARS", "8a5b")],
        "town": [("/RAM/TWN", "8956"), ("/RAM/MAPCHARS", "a1ae")],
        "castle": [("/RAM/CAS", "8956")],
        "dungeon": [("/RAM/DNG", "8956")],
        "injected": [
            ("/RAM/DNG", "8956"),
            ("/RAM/SPA", "8956"),
            ("/RAM/TM", "8956"),
            ("NIF", "90d9"),
        ],
    }[case or folder.name]
    for module, pc in expected:
        if not any(row[1:3] == [module, pc] for row in trace):
            raise RuntimeError(f"Missing {module} at ${pc} in {folder}")
    return receipt


def ram_xy(folder, time):
    return (folder / f"{round(time * 1e6)}.ram").read_bytes()[0x7E73:0x7E75]


def main():
    checked(REF)
    game = OUT / NAME
    checked(game)
    from tempfile import mkdtemp

    dest = Path(mkdtemp(prefix="replay-", dir=OUT))
    print(dest, flush=True)
    blank = dest / "blank.dsk"
    subprocess.run(
        ["a2kit", "mkdsk", "-t", "do", "-o", "prodos", "-v", "U1.PLAYER", "-d", blank],
        check=True,
    )
    result = {
        "reference": digest(REF.read_bytes()),
        "build": digest(game.read_bytes()),
        "apple2ts": subprocess.check_output(
            ["git", "-C", EMU, "rev-parse", "HEAD"], text=True
        ).strip(),
    }
    for case, (events, times) in RUNS.items():
        runs = []
        for label, image in [("original", REF), ("rebuilt", game)]:
            directory = dest / label
            player = (
                blank
                if case == "create"
                else directory
                / ("save" if case == "reload" else "create")
                / "saved.woz"
            )
            folder = directory / case
            runs.append(session(folder, image, player, events, times))
            record = save_data(folder / "saved.woz")
            if len(record) != 458 or record[75:77] != b"U\0":
                raise ValueError("Unexpected player record")
            if record[6:8] != bytes([40 if case in ("save", "reload") else 39, 33]):
                raise ValueError("Wrong saved position")
            if case in ("save", "reload"):
                ram = (folder / f"{times[-1] * 1000000}.ram").read_bytes()
                if ram[0x7E6D:0x8037] != record or ram[:2] != record[6:8]:
                    raise ValueError("Live state differs from the full saved record")
                if case == "reload" and record != save_data(player):
                    raise ValueError("Reload changed the record")
        if case in ("town", "castle", "dungeon"):
            pos = {"town": [29, 32], "castle": [30, 31], "dungeon": [43, 15]}[case]
            if list(ram_xy(folder, times[-1])) != pos:
                raise ValueError("Wrong entrance")
        if runs[0] != runs[1]:
            raise ValueError(f"Checkpoint mismatch in {case}")
        for item in ["events.log", "trace.json", "display.json", "saved.woz"]:
            subprocess.run(
                [
                    "cmp",
                    dest / "original" / case / item,
                    dest / "rebuilt" / case / item,
                ],
                check=True,
            )
        result[case] = dict(
            events=events, checkpoints=runs[0], record=digest(record), status="pass"
        )
        print(case, "pass", flush=True)
        (dest / "results.json").write_text(json.dumps(result, indent=2) + "\n")


if __name__ == "__main__":
    main()
