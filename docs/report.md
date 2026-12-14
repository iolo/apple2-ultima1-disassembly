# Reconstruction report

## Comparison and authority

The reference, export repack and source build match at **all 143,360 bytes**.
The SHA-256 of each is
`d87e4d766267f29d371e297f4cabd0df3091e44188496009c781a9f922294b0e`.
There are no unexplained disk differences. Two fresh source-only trees built
the same bytes. The [README workflow](../README.md) also passed in a fresh
workspace with a reference copy for the comparison and emulator checks.

[layout.json](../disk/layout.json) records the directory fields, packed ProDOS
dates as on-disk hex, sapling index blocks, ordered data blocks and payload
hashes. Each range gives logical byte start, length, owner, and file offset
when the owner is a file. For logical block b use sectors 2b and 2b+1.
Within a track, the corresponding image sectors are 0,14,13,…,1,15. This
permutation produced valid directory, bitmap and chain accounting and all
16 hashes matched independent a2kit exports. The volume has 259 used blocks.

| Producer | Bytes |
|---|---:|
| Original boot pair, blocks 0–1 | 1024 |
| Original ProDOS directory, blocks 2–5 | 2048 |
| Generated bitmap, block 6 | 512 |
| Generated split low/high index tables | 8192 |
| File payloads | 118224 |
| Zero final-block slack | 2608 |
| Zero free space | 10752 |

No nonzero data was found in slack or free blocks. The packer starts blank,
rejects gaps and duplicate writes and checks the stored payloads after
packaging. Verification also reparses the metadata and requires cmp equality.
The mutation test changes the error tone operand at U1.SYSTEM +$574. The
only changed image byte was decimal 116852. Reverting restored the hash.
The guard rejected both a shortened image and a same-length altered copy.

Preserved components from this release are listed with SHA-256 below.

| Input | Origin | SHA-256 |
|---|---|---|
| disk/boot.bin | Logical blocks 0–1 | `0f297e2498a909642574c6307c89887a193b1a92d6b62b3c1cc092440927921f` |
| disk/directory.bin | Logical blocks 2–5 including unused entries | `ee154b03f1635bf01694e992d1dc28cfc39d3751d0f12f9be5dca3ef1ec5a399` |
| disk/PRODOS | Complete SYS file | `ba4831cd5602a503d31ca009f6d04fefcc6f9d12d5a07c1f08592b8b00ddd6f9` |
| disk/player-boot.bin | GEN +$1A6F, two system boot templates for player media | `c2fbea74f62fef2cb63d2508d30ef51e2803250484ab54556d9bd6171391e130` |

## Source coverage

Byte counts partition each file. Instructions count assembled opcodes and
operands. Inline includes text, parameters and dispatch words. Assets are
encoded by [the codecs](../tools/assets.py). Other is a conservative group
for local tables, state, padding, overlapping instruction bytes and unresolved
data. System counts retained system components. No temporary payloads remain.
Each [promotion](stages.json) checked the substituted files, the full disk
and a cold-boot route. The last screen digest of each stage matches its
[corresponding replay](replay.json).

| Module | Instructions | Inline | Assets | Other | System |
|---|---:|---:|---:|---:|---:|
| U1.SYSTEM |1170|155|0|357|0|
| U1.INTRO |1894|18|0|557|0|
| MAKE.INDATA |600|0|13254|23|0|
| MI.U1 |2152|291|3315|831|0|
| STUPH |2103|40|2560|1441|0|
| GEN |3275|1030|3273|330|1024|
| OUT |3601|806|702|121|0|
| TWN |5030|2059|1054|318|0|
| CAS |3654|1626|105|139|0|
| DNG |5924|894|2701|532|0|
| SPA |4935|1019|3665|311|0|
| TM |4856|1700|780|787|0|
| TCMAPS |0|0|7660|0|0|
| MAPCHARS |0|0|1024|0|0|
| NIF |0|0|7680|0|0|
| PRODOS |0|0|0|0|14848|
| Total |39194|9638|47773|5747|15872|

### Limits of interpretation

The assembly uses separate fixed origins and named routines for the traced
interfaces. Address labels remain for local branches and routines whose full
contracts are unclear. Some alternate entries share bytes, e.g. MI.U1
$7DCE and $80B5 use BIT to skip an immediate LDX, while $82E3 uses a
never-taken branch to skip SEC. A byte match alone cannot validate a label.

The [residual range inventory](ranges.md) enumerates local data conservatively,
including known workspace and partially understood fields. Important open
details include the intro sprite masks and motion tables, STUPH lookup and
seed tails, default character and object fields, shop and encounter parameters,
dungeon generation constants, space scratch arrays and TM animation controls.
The [asset guide](assets.md) describes which image fragments are still edited
in native packed form. No opaque game file is imported as a build shortcut.

## Tests and observed behavior

All five unittest cases passed. All 21 editable asset sources decoded and
re-encoded identically. Each passed an overflow rejection and an edit through
the assembled disk and a guest reader. Changing the STUPH pulse delay also
increased measured guest cycles to a speaker toggle. Restoring the original
inputs restored the disk. The speaker tests measure timing, not audible output.

The [memory map](memory-map.md) connects loader requests to execution and
bank states. [Replay results](replay.json) give exact input events, image
hashes, state hashes and status. Each event is a wait in millions of CPU
cycles, optionally followed after a colon by the hexadecimal key sent
**before** waiting. At each selected time, both HGR pages including holes,
main RAM below $C000 and the player range were compared. The full event
logs, first-visit traces and exported drive-two WOZ files also matched.
The drive-one bitstream was checked for writes. The WOZ CRC field is
cleared before export on both sides.

| Case | Method | Result |
|---|---|---|
| Title | Leave the keyboard idle for 70 million cycles through the lettered title, then Space and B | Pass |
| Create | Space, A, 15 right, down, 15 right, Space, A/A/A, U, Return, Y, B | Pass, outdoor map (39,33) |
| Save | Cold B, east then Q | Pass, (40,33), 458 bytes in /U1.PLAYER/U1.VARS |
| Reload | New emulator process and saved drive two, Space then B | Pass, all 458 bytes including character and position |
| Town | From original saved start, north, west ×10, E | Pass, Britain (29,32) |
| Castle | North ×2, west ×9, E | Pass, Castle of Lord British (30,31) |
| Dungeon | North ×17, east ×4, north, E | Pass, Dungeon of Montor (43,15) |
| Injected | Force $88FD with A=8,20,24, then PC=$9052 | Pass for DNG entry, SPA countdown, TM launch narrative and NIF scrolling |

The harness uses the enhanced IIe ROM in Apple2TS, 64 KiB main and 64 KiB
auxiliary RAM, slot 1 SSC, 3 auxiliary, 6 Disk II, 7 SmartPort. Slots 2, 4
and 5 are empty. The mouse-card configuration stalled at the $1C15 wait
in an exploratory run. The driver steps guest instructions, models the
17030-cycle frame and 4550-cycle blanking interval, and seeds the emulator's
host random stream at 1986 for reproducible soft-switch reads. An earlier
unseeded comparison differed in the values written to $C00C and $C000
during ProDOS startup. No game RNG bytes are patched for keyboard runs.

Route selection used the supplied manual, reference card, control notes and
[Ultima Codex walkthrough](https://wiki.ultimacodex.com/wiki/Ultima_I_walkthrough).
The decoded map and live position determined the actual paths. The earlier
local Mask of the Sun replay comparison provided an example of separating
state and display checks. The notes describe a list after B. This release
immediately continues the single record. Its Q command saves and returns
to play. Space finishes point allocation. Return moves the cursor.

Skipped in normal play are the player-media formatter, low-memory/no-cache
fallbacks, error recovery, the full quest, space flight, time travel and
victory. No claim is made about unvisited branches, physical hardware,
full audio fidelity or cycle equivalence on other emulator versions.
