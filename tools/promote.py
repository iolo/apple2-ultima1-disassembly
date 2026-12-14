"""Check each incremental substitution against the same release and boot it."""

import json
import subprocess
import tempfile
from pathlib import Path

import replay

import build

STAGES = [
    ("create", ["U1.SYSTEM"]),
    ("create", ["U1.INTRO"]),
    ("create", ["MAKE.INDATA"]),
    ("create", ["MI.U1"]),
    ("create", ["STUPH"]),
    ("create", ["GEN"]),
    ("save", ["OUT"]),
    ("town", ["TWN", "TCMAPS", "MAPCHARS"]),
    ("castle", ["CAS"]),
    ("dungeon", ["DNG"]),
    ("injected", ["SPA"]),
    ("injected", ["TM", "NIF"]),
]


def main():
    build.OUT.mkdir(exist_ok=True)
    _, files, ranges = build.baseline(build.REF)
    payloads = {k: (build.OUT / "exports" / k).read_bytes() for k in files}
    payloads["PRODOS"] = build.produce("PRODOS", files["PRODOS"])
    dest = Path(tempfile.mkdtemp(prefix="stages-", dir=build.OUT))
    blank = dest / "blank.dsk"
    subprocess.run(
        ["a2kit", "mkdsk", "-t", "do", "-o", "prodos", "-v", "U1.PLAYER", "-d", blank],
        check=True,
    )
    log = []
    temporary = set(files) - {"PRODOS"}
    for case, group in STAGES:
        for name in group:
            data = build.produce(name, files[name])
            if data != payloads[name]:
                raise ValueError(f"{name} differs before packaging")
            payloads[name] = data
            temporary.remove(name)
        stage = dest / group[0]
        stage.mkdir()
        image = stage / build.NAME
        image.write_bytes(build.pack(files, ranges, payloads))
        build.compare(image, build.REF, files, ranges)
        player = blank if case == "create" else dest / "GEN/create/saved.woz"
        checks = replay.session(stage / case, image, player, *replay.RUNS[case])
        log.append(
            dict(
                promoted=group,
                temporary=sorted(temporary),
                case=case,
                sha256=build.digest(image.read_bytes()),
                screens=list(checks.values())[-1]["screens"],
            )
        )
        (dest / "stages.json").write_text(json.dumps(log, indent=2) + "\n")
        print(group, "pass", flush=True)
    if temporary:
        raise ValueError(temporary)


if __name__ == "__main__":
    main()
