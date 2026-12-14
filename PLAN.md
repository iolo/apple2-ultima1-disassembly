# Ultima I for Apple II — implementation plan

Recover this release as readable 6502 assembly and editable assets, then build a bootable disk from those inputs. Aim for byte equality across the whole image. Track source readability, asset recovery, disk equality, and observed behavior separately.

## Starting point

The reference is `org/ultima_i_rewrite.dsk` (143,360 bytes). Its SHA-256 is
`d87e4d766267f29d371e297f4cabd0df3091e44188496009c781a9f922294b0e`.

`a2kit catalog -d org/ultima_i_rewrite.dsk` reports ProDOS volume `/U1` with 259 of 280 blocks used. The 16 files below form the initial work queue. The addresses come from catalog metadata. Confirm actual load addresses and entry points at runtime.

| Files | Type | Auxiliary value | First question |
| --- | --- | --- | --- |
| `PRODOS`, `U1.SYSTEM` | SYS | `$2000` | Where does the system hand control to game code? |
| `U1.INTRO`, `STUPH`, `MAPCHARS` | BIN | `$0800` | Which consumers use these bytes, and when? |
| `MAKE.INDATA` | BIN | `$1E00` | Does this contain initialization code, data, or both? |
| `TCMAPS`, `NIF` | BIN | `$4000` | How are the two payloads interpreted? |
| `MI.U1` | BIN | `$7000` | Which routines or data persist across transitions? |
| `GEN`, `OUT`, `TWN`, `CAS`, `DNG`, `SPA`, `TM` | BIN | `$8956` | Are these overlays, and what interface do they share? |

## Implementation sequence

Each step includes a completion check. Steps 5 and 6 repeat together as each module reveals new data formats.

### 1. Protect the reference and establish the workspace

- [x] Add a Python entry point at `tools/build.py`. Start with a `baseline` command that checks the size and hash above before extraction. Record Python, a2kit, cc65 and emulator versions.
- [x] Keep curated assembly in `src/`, editable data in `assets/`, disk layout in `disk/`, findings in `docs/` and regression cases in `tests/`. Ignore generated listings, reference exports, emulator copies and outputs under `build/`.
- [x] Verify that baseline rejects a deliberately changed copy and leaves the original untouched. Use disposable copies for every emulator session.

### 2. Map the disk and prove lossless repacking

- [x] Determine the image sector order by matching logical ProDOS blocks to the catalog and extracted payloads. Save file names, types, auxiliary values, dates, EOFs, block chains and payload hashes in a manifest.
- [x] Map boot blocks, directories, bitmap, index blocks, file contents, final-block slack and free space. Identify any raw game data outside files. Record a producer for each byte range and reject gaps or conflicting writes.
- [x] Implement `repack` using a blank output buffer, the recorded layout and temporary reference exports. Preserve nonzero unused bytes explicitly. Cross-check all 16 files with a2kit.
- [x] Require all 143,360 bytes to match with `cmp`. Report mismatches by image offset, block, file and file offset where applicable. This establishes the packaging baseline only.

### 3. Trace startup and establish runtime checkpoints

- [x] Boot a reference copy in Apple2TS or MAME. Record machine model, ROM, RAM, disk controller, input sequence and checkpoints for title, menu, character creation and first playable map.
- [x] Follow boot through ProDOS and `U1.SYSTEM`. Log file opens, reads, raw block accesses, destinations, transfers of control and writes. Check for relocation, unpacking, bank switches and patched instructions.
- [x] Build `docs/memory-map.md` keyed by module, phase, bank and address. Link entries to file offsets and trace evidence. Mark shared zero-page locations, persistent state and overwritten ranges.
- [x] Reproduce the first playable map from cold boot and explain at least one module transition from disk read to first executed instruction. Record any unobserved paths.

### 4. Build the first source-backed module

- [x] Start with the game entry in `U1.SYSTEM`. Use da65 for candidate listings and ca65 with ld65 for fixed-address assembly. Configure origins and CPU mode from the evidence in step 3.
- [x] Follow calls, branches and dispatch tables. Separate instructions, inline arguments, strings, tables and unknowns. Give routines meaningful labels and document inputs, outputs, clobbers and side effects. Keep mechanical listings out of curated source.
- [x] Implement `build` with a per-range choice of assembled code, encoded asset or explicitly tracked temporary input. Replace the reference payload for this module. Compare linked bytes, stored bytes and the complete repacked disk.
- [x] Boot the mixed build to the next confirmed handoff. Verify a deliberate source change affects the expected disk offset, then restore the baseline and rerun comparisons.

### 5. Recover the remaining game modules

- [x] Follow the observed startup chain through intro, initialization and shared routines. Investigate `U1.INTRO`, `MI.U1` and `MAKE.INDATA` first. Classify each by its actual use.
- [x] Work through the candidate overlays in a practical play order, starting with `GEN` and `OUT`, then `TWN`, `CAS`, `DNG`, `SPA` and `TM`. Adjust the order to match traced dependencies. Use separate symbol scopes for reused addresses.
- [x] For each module, document entry and return paths, shared state, dispatch rules and key gameplay decisions. Trace save and restore routines to their disk locations. Check remaining files and raw regions for additional code.
- [x] After each promotion, compare the module and disk, exercise its transition and update a coverage table with code, identified data, unknown ranges and temporary inputs. Investigate the first divergence before expanding scope.

### 6. Extract assets and connect them to the build

- [x] Trace readers of `MAPCHARS`, `TCMAPS`, `NIF` and `STUPH` and inspect embedded data in every module. Record source offsets, boundaries, encoding and consuming routines for each asset family.
- [x] Decode text with control codes and high bits intact. Recover graphics, maps, fonts and tiles where present, preserving native packing, palette or phase information and padding. For generated sound, document speaker routines and expose their parameters.
- [x] Write matching encoders and tests for each format. Keep previews separate from authoritative inputs. Reject edits that overflow fixed storage.
- [x] Require byte-exact decode and re-encode for each asset. Test a small edit per format through the build and its consumer, then revert it and verify the original hash.

### 7. Remove temporary dependencies and verify the disk

- [x] Replace every temporary game export with reviewed source or encoded data. Identify any preserved system components such as ProDOS and boot code, document their origin and hashes, and list any unresolved game bytes separately.
- [x] Run `python3 tools/build.py build` in two clean trees containing only declared inputs and tools, with no `org/`, extracted reference files or prior output. Compare both copies of `build/ultima_i_rewrite.dsk`.
- [x] Run a separate `verify` command against the reference. Compare all payloads, metadata and the full disk hash. For any difference, publish the affected ranges, cause and impact. Keep disk equality open until every byte matches.

### 8. Validate gameplay and document reproduction

- [x] Replay the reference checkpoints on a rebuilt copy under identical settings. Extend tests to town, castle, dungeon, space and endgame transitions where reachable. Compare screen memory, relevant game state and disk writes.
- [x] Save on disposable media, restart the emulator and reload. Verify character state and location. Distinguish normal play from tests that inject state. Record pass, fail or skipped with image hashes and coverage limits.
- [x] Use the manual, reference card and `org/ultima1.txt` listed in [PRD.md](PRD.md) for expected controls. Use walkthroughs to plan routes and earlier projects for tooling examples. Resolve discrepancies against this release.
- [x] Update `README.md` with prerequisites, exact commands, output paths, source and asset navigation, emulator settings and known gaps. Re-run the documented workflow from a clean tree.

## Completion report

See [the reconstruction report](docs/report.md) for results and remaining coverage limits.

Publish the final coverage table, asset test results, build input list, disk comparison and emulator results together. Explicitly identify any opaque game regions, preserved system binaries, unexplained differences and untested paths. Claim an identical disk only when the full-image comparison passes.
