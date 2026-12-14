"""Collect English physical-write evidence, including an injected cache hit."""

import json
import os
import subprocess
import tempfile
from pathlib import Path

from replay import LOAD, OUT, REF, ROOT, RUNS, checked, session


def collect():
    os.environ["U1_WRITES"] = "1"
    checked(REF)
    dest = Path(tempfile.mkdtemp(prefix="writes-", dir=OUT))
    print(dest, flush=True)
    blank = dest / "blank.dsk"
    subprocess.run(
        ["a2kit", "mkdsk", "-t", "do", "-o", "prodos", "-v", "U1.PLAYER", "-d", blank],
        check=True,
    )
    cases = {}
    baseline = json.loads((ROOT / "korean/baseline.json").read_text())
    for case, (events, times) in RUNS.items():
        disk = (
            blank
            if case == "create"
            else dest / ("save" if case == "reload" else "create") / "saved.woz"
        )
        folder = dest / case
        result = session(folder, REF, disk, events, times)
        if result != baseline[case]["checkpoints"]:
            raise ValueError(case)
        cases[case] = json.loads((folder / "writes.json").read_text())
        print(case, flush=True)
    folder = dest / "hit" / "reload"
    folder.parent.mkdir()
    session(folder, REF, dest / "save/saved.woz", LOAD + ["7:@4"], [45])
    opens = [
        s.split()[-1]
        for s in (folder / "events.log").read_text().splitlines()
        if " MLI " in s and " c8 " in s
    ]
    if opens[-3:] != ["OUT", "/RAM/OUT", "/RAM/OUT"]:
        raise ValueError(opens)
    cases["injected_hit"] = json.loads((folder / "writes.json").read_text())
    (ROOT / "korean/writes.json").write_text(
        json.dumps(cases, separators=(",", ":")) + "\n"
    )


if __name__ == "__main__":
    collect()
