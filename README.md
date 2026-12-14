# Ultima I for Apple II

This reconstruction targets the 143,360-byte ProDOS /U1 release in
`org/ultima_i_rewrite.dsk`. The [verification report](docs/report.md) covers
disk equality, source coverage, asset edits and emulator results separately.

The [Korean edition](korean/README.md) includes build instructions, the [approved translation](korean/packet.md), screenshots and save compatibility checks.

## Build

Run from the repository root with Python 3.10+ and ca65 and ld65 on PATH.
The build has no Python package dependencies. The output is a bootable
DOS-sector-order image at `build/ultima_i_rewrite.dsk`.

```sh
python3 tools/build.py build
```

The build needs only `src/*.s`, `assets/*.txt`, the contents of `disk/`,
`tools/build.py` and `tools/assets.py`. It works with no reference or existing
build directory. Edit fixed-size fields in those inputs and rebuild.
Generated objects, binaries, listings and traces under `build/` are disposable.

For reference checks, supply the original at the path above. Install a2kit,
the full cc65 tools including da65 and cl65, Node and cmp. For the CPU tests
and replays also install a local [Apple2TS](https://github.com/ct6502/apple2ts)
checkout with its npm dependencies. Use the tested revision below. Set
`APPLE2TS` to its absolute path if it isn't the sibling directory shown here.

```sh
export APPLE2TS="$(realpath ../apple2ts)"
python3 tools/build.py baseline
python3 tools/build.py repack
python3 tools/build.py build
python3 tools/build.py verify
python3 -m unittest discover -s tests -v
python3 tools/replay.py
python3 tools/promote.py
```

* Baseline checks the identity before any export, cross-checks the catalog
  payloads with a2kit and generates `build/layout.json`, `build/exports/` and
  `build/system-candidate.s`. Use `--reference PATH` for another copy.
* Repack writes `build/repack.dsk` from exports and the recorded layout.
  Verify separately checks the source-built image. A byte mismatch produces
  a sibling `.diff.txt` with image, block and owner offsets.
* Tests include two independent builds with only the declared inputs.
  Replays use private copies under `build/replay-*/`. The promotion check
  repeats the substitution of assembled modules for exports, compares each
  image and boots each stage under `build/stages-*/`.
* Tested with Python 3.14.4, cc65 V2.19 Git a162565ec, a2kit 4.5.0,
  Node v26.15.0 and Apple2TS 3.8.0 at
  `889e54b93780db603ded9d3048e6fbe7ebe38492`. The harness uses the TypeScript
  worker directly, with the CPU, disk controller, firmware and keyboard.
  It runs headlessly without a browser or server.

## Play on copies

Use an enhanced IIe with 128 KiB, auxiliary memory in slot 3, empty slots
4 and 5 and a Disk II controller in slot 6. Use a copy of the build in
drive 1. For drive 2 use a fresh player disk. The following creates one
at a new path.

```sh
a2kit mkdsk -t do -o prodos -v U1.PLAYER -d build/new-player.dsk
```

Press Space at the title, A to generate, arrows to distribute points
and Space to finish. Select the race, sex and class, enter the name and
confirm with Y. B continues the saved character. Q saves outdoors.

## Source guide

Start with [U1.SYSTEM](src/U1.SYSTEM.s), then [the intro](src/U1.INTRO.s)
and [initializer](src/MAKE.INDATA.s). [MI.U1](src/MI.U1.s) installs the
resident dispatcher and [STUPH](src/STUPH.s) provides graphics, input,
sound and disk caching. Each overlay has its own assembly file and scope.
Follow [GEN](src/GEN.s) into [OUT](src/OUT.s), then [TWN](src/TWN.s),
[CAS](src/CAS.s), [DNG](src/DNG.s), [SPA](src/SPA.s) and [TM](src/TM.s).

See the [memory map](docs/memory-map.md) for relocated origins and the
[asset guide](docs/assets.md) for editing and packing rules. Some data tables
and branch purposes remain unresolved. Space and the finale have only
injected coverage. The report lists preserved system binaries and test limits.
