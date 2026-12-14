# Memory and execution

All addresses are hexadecimal. These observations use the image and machine in
[the report](report.md). Cycle numbers are Apple2TS CPU counts from a cold boot.
Look in the named case under `build/replay-*/original/` or `rebuilt/`.
`events.log` records ProDOS calls and selected stores. `trace.json` records first
visits as [cycle, most recent OPEN, PC, three bytes, switch state]. An OPEN
identifies an I/O phase. The executing code can still belong to another module.
Use the load destination, opcode bytes and phase together. The trace deduplicates
by PC and first two bytes, clearing the set on injection.

## Boot and lifetime

All listed game entries were observed with main zero page, main read/write
and ROM visible (`---  --2`). For contiguous ranges the file offset is
PC minus the start plus the offset in the third column.

| Phase and owner | Main RAM | First file offset | Evidence in create unless noted |
|---|---|---|---|
| S6 firmware to boot block | $0801 | block 0 +1 | 1776220, SEC |
| PRODOS | $2000 | +0 | 5140348, LDA $43. Later $2000 is reused |
| ProDOS system loader | $0800 | system workspace | 7309146. OPEN at $086C, GET_EOF at $0874, READ at $0891, CLOSE at $089F |
| U1.SYSTEM | $2000–2691 | +0 | 8473941, JMP $2088 |
| U1.SYSTEM banner / launch | $0100–016E | +223 | ROM MOVE from $2223, PC $0100 at 8497268, $0136 at 8566843 |
| U1.SYSTEM disk library | $B700–BAFF | +292 | MOVE from $2292. First JMP at $B700 at 8566047. I/O buffer $BB00 |
| U1.INTRO | $0800–11A4 | +0 | 10533899, JMP $0F23. Title cycle $0F41 at 24227681 |
| MAKE.INDATA | $1E00–5434 | +0 | 14051745, JMP $1F17. Replaces original SYSTEM body |
| MAKE.INDATA logo expander | $8700–8EFF | +200 | $8700 at 15094108. Eight pages copied, last 67 bytes overlap the animation source |
| MAKE.INDATA animation | $6000–85FF | +9BD | $1F17 copies 38 pages. Title stream at +2BEC also starts at $822F in the copy |
| MI.U1 | $7000–89BC | +0 | 27156932. Jump into temporary installer $8956 at 27156935 |
| STUPH | $0800–1FFF | +0 | $1583 at 29339923. Replaces intro and first two MAKE pages. $1E00 now updates RNG state |
| MI.U1 persistent dispatcher | $88FD | +18FD | 29458071. Its stack reset makes overlay switches nonreturning |
| GEN | $8956–AC39 | +0 | 32026961, LDA #$FF. $8AC3 at 35038633 |
| OUT | $8956–9DC3 | +0 | 65858187, LDA $7E73. $94C1 at 66023891, STUPH view at 66157145 |
| TWN | $8956–AA62 | +0 | town 54712494, LDA #$11 |
| CAS | $8956–9EE9 | +0 | castle 54144916, LDA #$09 |
| DNG | $8956–B098 | +0 | dungeon 61608412, LDA #$38 |
| SPA | $8956–B01F | +0 | injected 60477446, LDA $7EEF |
| TM | $8956–A910 | +0 | injected 72246058, JMP $8AD7 |
| TCMAPS | $4000–5DEB | +0 | town and castle, $158C cached read. Selected layout copied to $B400 |
| MAPCHARS | $B000–B3FF | +0 | town and castle. Swapped with $0800 for map painting |
| NIF | $4000–5DFF | +0 | injected, $9052 requests file. $90D9 at 95058037 during scroll |

The game uses the common NMOS 6502 instruction set even though the enhanced
IIe can also execute 65C02 instructions. The fixed origins in ca65 describe
execution addresses. ld65 emits the fragments in file order without inserting
space between relocated sections.

## Disk calls and banks

The startup loader issues MLI $80 for directory blocks 2–5 into $0C00,
$0E00, $1000 and $1200. Block and payload storage are mapped in
[layout.json](../disk/layout.json). At 8255298 the loader requests $0692
bytes of U1.SYSTEM at $2000. The banner runs from the low end of the stack
page with S initially $FF. On this machine the stores at $2194 and $219D
toggle ALTZP via $C009 and $C008 around the two auxiliary writes to $0100/1.
The 6502 code later uses the relocated main-memory copy.

At $B700 the service dispatches by operation. The loader uses X/Y internally,
saves them for the caller and reports failures with carry set. $B942 advances
a patched absolute operand to read arguments following JSR. $B915 selects
that routine or $B94E for indirect names. $B9FE patches command and parameter
bytes at $BA0D/E. MLI logs show command, parameter address and ten bytes
starting there, including any bytes beyond short parameter lists. For $CA/CB
the bytes are count, refnum, little-endian buffer, request and previous transfer
count on entry. Use the next call or RAM to check the result.

For example $0136 calls $B727 with the word $2007. OPEN of U1.INTRO at
9212905 precedes READ at 10082395 (`04 01 00 08 a5 09`), then CLOSE at
10532461. $B801 jumps through $BAF2 at 10533893. Six cycles later $0800
holds the file's first instruction. The intro calls $B70C with an inline
MAKE.INDATA string. That initializer returns. The subsequent MI.U1 call
reaches a fresh stack and never unwinds normally.

STUPH uses /RAM when available. The trace shows ProDOS auxiliary-read and
write switches during RAM disk transfers, distinct from game execution.
For OUT the create run falls back from /RAM/OUT to OUT, reads $146E bytes
at $8956 at 64380479, then writes a cache copy at 65259524. The dispatcher
finishes drawing the frame before jumping to $8956. No game raw-block
requests outside the catalog were observed in ordinary play. GEN also
contains separate player-disk formatting code, including direct slot I/O.
The preformatted replay skips that path.

## Shared state and dispatch

* $00/01 are the unpack pointer during initialization and later the current
  X/Y on the outdoor map. $20–25 describe the text window and cursor.
  $26/27 and $72/73 are transient graphics pointers. $74–77 queue keys,
  $78 counts them and $79–7C queue sounds with count $7D. $7F/80 select
  HGR page combinations by XOR. Overlays also use these bytes as scratch.
* HGR pages start at $2000 and $4000. During initialization $9000 holds
  a background copy. During play the second page can instead hold map data.
  GEN copies 13 pages starting at $9440 to $6000. OUT stages 14 pages
  from there at $A900 before expanding the current continent at $6000.
* The resident lives through $8955. $8954/5 preserve the old reset vector.
  $7E16 contains GEN, OUT, DNG, TWN, CAS, SPA and TM at offsets
  0, 4, 8, 12, 16, 20 and 24. $88FD takes this offset in A, resets S,
  and overwrites the first name for cached loading. The last 103 bytes of
  MI.U1 are disposable. All seven overlays occupy independent symbol scopes.
* $82A2 maps a key through $7E53 and returns twice its index in X.
  OUT patches $89DD/E from $9AAA. In save, $9363 handles east, then
  $92CA handles Q. The other tables are TWN $8A56, CAS $8A5F, DNG
  $8E14, SPA $91D3 and $9BCB, TM $8EA8. Shared targets include
  $8407 for rejected commands. Local handlers usually RTS to their loop.
  Look for jumps to $88FD to follow changes of scene.
* OUT's E accepts tile IDs 4–7. $786F holds 84 packed continent/Y values,
  $78C3 the matching X values. $7EED holds the selected index. IDs modulo
  21 select castles 0–1, signs 2–3, dungeons 4–12 or towns 13–20.
  TWN and CAS use separate shop and occupant logic. DNG replaces the
  directional vocabulary and scales strokes by depth. SPA maintains
  separate navigation and view handlers. TM includes launch, combat
  and a victory branch into the NIF display.
* GEN reads /U1.PLAYER/U1.VARS at $6000, checks the leading $01CA,
  then copies through $8036. The live record starts at $7E6D. Offsets
  +6/+7 store outdoor coordinates, +75 the name (decimal offsets).
  HP is at $7EC6, six attributes at $7EC8–D3, coin at $7ED4 and food
  at $7EE5. Q synchronizes coordinates before $B724 writes the full
  record. At 47261759 in save, the request is `04 01 6d 7e ca 01`.
  SET_FILE_INFO, SET_EOF and CLOSE follow. The emulator exports drive
  two as WOZ. The game image remains unchanged.
