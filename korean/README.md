# Ultima I in Korean

Use the [English prerequisites and emulator configuration](../README.md#build), including the supplied reference, a2kit and Apple2TS. Run from the repository root.

```sh
python3 tools/build.py build
python3 tools/build.py verify
python3 tools/korean.py check
python3 tools/korean.py budget
python3 tools/korean.py build
python3 -m unittest discover -s tests -v
python3 tools/korean_replay.py
```

Use a copy of **`build/korean/ultima_i_korean.dsk`** in drive 1 of the 128 KiB enhanced IIe. Follow [Play on copies](../README.md#play-on-copies) for drive 2, character creation and keyboard controls. Use Latin characters for names. Existing English saves work in both directions. Keep the [font license](font/LICENSE.txt) with the build.

| SHA-256 | Value |
|---|---|
| DOS-order Korean disk, 143,360 bytes | `f20ebc052d99ad50bf5294a3d96e869053ee79bb058908422918800a0793b2c4` |
| [Approved revision](review.md) | `9dace43ea6adb9c95b3350972279ae55e3a47e2ec00ac117e4b6d549049499b9` |

![Character menu](evidence/menu.png) ![Dungeon](evidence/dungeon.png)

## Test evidence

[Replay results](evidence/results.json) record 18 cold boots, input sequences, RAM and display digests, save checksums and 13 monochrome captures. The harness reads the active HGR page and looks for the specified approved phrases using 7×8 font rows. Captures omit composite color effects. Replays use disposable media under the printed `build/ko-test-*/` directory. Event durations are millions of CPU cycles, followed by an optional hexadecimal key.

- **Normal keyboard play** covers the [intro](evidence/intro.png), [attributes](evidence/attributes.png), name U, [outdoors](evidence/outdoors.png), moving east and saving with Q, cold B reload, town, castle and dungeon entry, turning and advancing in the dungeon, and [missing player data](evidence/error.png) followed by [recovery with A](evidence/recovery.png). Independent English and Korean creation can differ in GEN's two random SPA seeds at $7EEF–7EF0. The seven normal baseline comparisons normalize just those two bytes. Both cross-language reload tests compare every one of the 458 live bytes with the source save, including the seeds, name, inventory, coordinates and quest flags.
- **Injected tests** place the player on existing counter tiles with `xy` after normal entry. T/B opens the [shop](evidence/shop.png) and T/S obtains the [king's quest](evidence/king.png). The `shuttle` fixture sets vehicle 6 and supplies fuel and shields before [space flight and I scan](evidence/space.png). Decimal `@` events dispatch OUT again for a cache hit, or enter DNG, SPA and the [time machine](evidence/machine.png). `!9052` enters the victory sequence, runs the [ending](evidence/ending.png) through the entire scroll and checks the [restart page](evidence/restart.png) after Space.
- **Isolated CPU tests** cover 786 linked messages, four additional caller and substitution cases, all 540 live glyphs, clipping, inverse masking and both MAPCHARS exchanges. They compare both complete HGR pages, cursor, stack, return PC, ASCII glyph storage and bank state. The unit suite builds twice with fresh `--output` directories. Each build re-extracts all 16 files using a2kit.
- **Limits** include real hardware, a complete unaided playthrough, every possible combat or dialogue sequence, player disk formatting failures and physical media faults. Startup TEXT failures are checked through unchanged code. The ORIGIN trademark and English labels composed of town and castle map tiles remain part of the original artwork. Keyboard commands, TEXT output and Latin name entry remain English.

## Allocation and runtime

The [font manifest](font/source.json) pins Lee Minseo's [GalmuriMono7](https://github.com/quiple/galmuri/tree/71e1cacf1437a11220307120e63e30bc275312d4) under the SIL Open Font License 1.1. The build checks both file hashes and every painted pixel against the 7×8 cell. All 556 required syllables fit. Sixteen occur only in the five packed intro frames and ending artwork. Bitmap edits preserve bit 7 and the original bounds. Latin rows come from STUPH.

The [capacity report](evidence/budget.json) is regenerated as `build/korean/budget.json`. The image uses **269 of 280 blocks** including two boot blocks, four directory blocks, one bitmap and 16 sapling indexes. Eleven free blocks leave 5,632 raw bytes. MI.U1 grows from 6,589 to 10,765 bytes (blocks 260–268 added). TM grows from 8,123 to 8,247 (block 259 added). Other EOFs stay fixed. The build records the logical block layout in `layout.json` and half-open payload offsets by owner, directory entries, index blocks and bitmap in `changes.json`. The English image remains byte-identical.

- The trial link emits `runtime.inc`, labels, binary and listing for [runtime.s](runtime.s). The installer runs after HOME, before GEN displaces the staging area. The 4,320 live font bytes occupy LC bank 2 at $D400–DFFF (3,072), inactive main text rows (960, skipping eight holes of eight bytes each) and $7CA8–7DC7 (288). No extra auxiliary RAM, /RAM files or zero-page bytes are needed. Overlays still begin at $8956.
- Run `python3 tools/korean_trace.py` to refresh [physical write ranges](writes.json) from the English checkpoints and a repeated OUT load. Ranges are half-open, with LC bank 2 at physical $C000–CFFF. Distinct writes per phase measure activity. Placement also reserves the fixed owners in the [memory map](../docs/memory-map.md). The Korean replay checks the installed bytes after loads and saves. During NIF scrolling, TM saves $7700–7FFF at $AA00–B2FF and restores it before the restart reader runs.
- The two reworked resident lists free room at $77D8 and $7BB0. The reader uses the existing pointers at $8040 and $8044. Inline calls preserve X and return A=0. Indexed calls consume X and clear the capitalization request. Hangul has no case, and no approved indexed word begins with lowercase Latin. Treat A, Y and arithmetic flags as scratch. The game enters with interrupts disabled and main RAM selected. The reader temporarily selects LC2 with $C080, restores ROM with $C082 before drawing and borrows ASCII slot 127 for a single $8062 call. Eight stack bytes preserve that glyph. STUPH still applies page, mask and clipping rules. The budget reserves 24 extra stack bytes for nested calls and saved values.

## Message format

`pool.json` indexes 786 messages by source ID. They use 8,348 payload bytes, 814 length bytes and 28 three-byte redirects. The longest payload is 199 bytes and the largest individual increase including the header is seven bytes. The decoder streams without an expansion buffer. `glyphs.json` and `glyphs.bin` give deterministic ordinals, addresses and packed rows.

Indexed entries have a one-byte payload length. Inline slots start with the original remaining byte count so the reader can restore the JSR return address. A count of FF represents the single 269-byte TM slot. A short inline payload ends in 00 before any reclaimed space. A leading 01 followed by a little-endian address redirects once to a length-prefixed payload in the same overlay or resident memory. One SPA message uses a resident gap at $74B8.

| Hex byte | Operation |
|---|---|
| 02 | Conditional 남 in the shared gender suffix |
| 06, 0E, 18, 1B | Native symbols |
| 20–7A | Latin font, including mutable key and price cells |
| 7C–7E | Line, fresh line, indent |
| 7F | Advance by next byte, 1–40 |
| 80–FB | Glyph 0–123 |
| FC, FD, FE, FF | Add the next byte to 0, 256, 384 or 504 respectively. Legal decimal operands are 124–255, 0–127, 0–119 and 0–35 |

The builder rejects reserved codes, invalid or truncated operands, misplaced terminators, incorrect extents, overlaps and bad references. Operand bytes can themselves be zero. The 6502 assumes validated streams from the linked game. It does not decode player input as Korean or attempt to recover corrupted message data.

## Translation review

Start with the [packet](packet.md) and [glossary](glossary.md). Send corrections with the ID and preferred wording, or approve the SHA-256 at the top of the packet. The maintainer records the reviewer's explicit decision in [review.md](review.md). Changes to source records, Korean text, glossary or rendered packet content invalidate approval.

## Reproduce the catalog

Use the English [build and Apple2TS setup](../README.md). Run these from the repository root.

~~~sh
python3 tools/build.py baseline
python3 tools/build.py build
python3 tools/build.py verify
python3 tools/replay.py
python3 tools/korean.py extract
python3 tools/korean.py check
python3 tools/korean.py review
python3 -m unittest discover -s tests -v
~~~

Pass the directory printed by replay to `python3 tools/korean.py extract --replay DIRECTORY` to regenerate [observed.json](observed.json). Extraction only needs the linked build for normal editing. Edit [ko.jsonl](ko.jsonl) in NFC UTF-8. Extraction regenerates [source.jsonl](source.jsonl) separately. The final component of an inline ID is the hexadecimal caller PC. Indexed IDs use decimal, zero-based table positions. File offsets, widths, coordinates and resume addresses are decimal. References like `GEN:900d/748e+1` use hexadecimal PCs and list addresses with a decimal selector. They describe addressable sublists, including unselected slots. Only observed.json records runtime selections.

The reference and rebuilt images both have SHA-256
`d87e4d766267f29d371e297f4cabd0df3091e44188496009c781a9f922294b0e`.
The baseline used Python 3.14.4, a2kit 4.5.0, cl65/ca65/ld65/da65 V2.19 Git a162565ec, Node v26.15.0 and Apple2TS 889e54b93780db603ded9d3048e6fbe7ebe38492. [baseline.json](baseline.json) records input sequences, RAM, HGR, position, player and save checkpoints on disposable copies. The injected case enters DNG, SPA, TM and the NIF loader directly. It does not demonstrate progression through them.

## Display evidence

- The first loading screen stays outside the catalog. The two later U1.SYSTEM errors use the relocated $0100 banner and $0124 ROM COUT. The launch error also calls ROM $FDDA and $FD8E for the hexadecimal code and newline. These TEXT paths stay English. The ProDOS library's speaker signal has no message.
- MAKE.INDATA initializes full-screen HGR. The logo expands at $8700. The title stream supplies the castle background. U1.INTRO $0DCF overlays five 31-byte by 43-line frames starting at byte column 9, scanline 40. The trademark in the logo stays intact. Intro captions, title lettering, the NIF scroll and TM's reverse restart loop are separate review items.
- STUPH $15B0 routes to $1A1D. MI.U1 $8062 draws and increments the cursor. $8068 masks bit 7, including on TM's high-bit inline messages. $8115 sets X/Y before entering $8119. GEN $9388, OUT $8C71, TM $A436 and $A43C reach the same inline reader through tail calls. GEN's in-game disk prompts and MI.U1's insert-disk requests use HGR.
- MI.U1 $80B1/$80B6/$80B8 and the inventory tail call share the indexed reader. The three item selectors patch their name pointers from five inline bytes. TWN $9179 uses six bases and eight town offsets. TWN $8965 changes the sixth inhabitant for one player sex. TWN and CAS map painting temporarily replaces the font with MAPCHARS. Those glyph indices remain tiles. DNG and SPA replace direction labels through $7E51/52. Parser keys at $7E53 and the saved name remain independent.
- The replay probe tracks overlay entry separately from OPEN operations. It compares original and rebuilt reader calls, modes, windows and indexed selections. All observed game output calls used full-screen HGR. No mixed-mode output was observed. Remaining sites, including startup failures, are classified statically from the linked code. See [memory map](../docs/memory-map.md) and [assets](../docs/assets.md).

## Reading previews

The checker models one cell per character and reports the original byte length, draft UTF-8 length and peak line width. The 30-column command area, five label cells beside the numeric status fields, 32-column message box and positioned prompts have separate bounds. Repeated listings show candidate substitutions and the rendering order. Individual fragments with a runtime cursor are checked from the start of their window. These are host previews. See the replay and native tests above for coverage.

- `{line}`, `{fresh}` and `{indent}` correspond to $7C, $7D and $7E. `{space:N}` consumes the $7F operand and `{glyph:NN}` reserves one native symbol.
- `{key:item}` follows the current menu letter and `{number:price}` replaces TWN's mutable X digit. `{sex:male}` emits 남성 and a space only on the male path. The preceding conditional fragment already supplies 여성 on the female path. Empty grammar drafts remove English articles and plural suffixes.
- The rendered packet uses ◆ for native frame marks. Its typography is illustrative. The approval digest covers the three input files in source, translation and glossary order, then the packet body without its digest line.
