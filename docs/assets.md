# Editing assets

The authoritative inputs are UTF-8 text under `assets/` plus inline declarations
in `src/`. Keep the encoded size fixed. All ranges below are **inclusive file
offsets** in hexadecimal. The codec registry is `tools/assets.py`. A build
checks both the encoded size and its placement in the linked file. Changing
individual string lengths can invalidate embedded pointers even if the total
stays the same. Preserve individual lengths unless also adjusting references.

| Source stem | File and range | Consumer and layout |
|---|---|---|
| logo | MAKE.INDATA 026F–09BC | $8700, seven-bit RLE to $9600, sets phase bit |
| intro_frames | MAKE.INDATA 09BD–23C5 | U1.INTRO $0DCF indexes $0987, five 31-byte × 43-row frames at $6000 |
| intro_parts | MAKE.INDATA 23C6–2BEB | Additional sprite, mask and background data from $7A09. $0A2C sets the first pointer, $0A0C reads it |
| title | MAKE.INDATA 2BEC–3634 | $1E03 expands columns 39 to 0, bottom to top, to HGR page one |
| font | STUPH 0000–03FF | $1A1D, 128 glyphs × eight bytes |
| terrain | STUPH 0400–09FF | $1C39, 96 half tiles × 16 rows. The player uses index $1582 and its successor |
| town_tiles | MAPCHARS 0000–03FF | TWN $A1E7 exchanges the font. 64 pairs of scanline banks for 16-row tiles |
| locations | TCMAPS 0000–1DEB | TWN $89BC and CAS $89BF, ten absolute pointers relative to load address $4000 |
| world | GEN 0AEA–17B2 | OUT $94C1, four packed 64 × 64 continents |
| skull | MI.U1 0003–03AE | $88C8, 94 rows × ten bytes. Negative bytes OR into the screen |
| vocabulary | MI.U1 03AF–06A7 | $80B8, overlapping sublists of equipment, classes, commands and more |
| creatures | MI.U1 06D6–086E | $80B8, includes high-bit blanks, enemies and realm names |
| places | MI.U1 0917–0DCB | OUT $9A7A and $80B8, 84 indexed locations |
| signs | OUT 1188–1445 | $9A30 and $913A, terrain and sign messages |
| shops | TWN 1BB9–1FD6 | $9179, shop names and positioning codes |
| court | CAS 14E9–1551 | Castle inhabitants and princess names, $80B8 |
| dungeon_words | DNG 1BE2–1C67 | $8956 changes direction words to $A538. Also spell messages |
| vectors | DNG 1D3C–2742 | $A449, 25 shapes with relative offsets and signed coordinates |
| space | SPA 1879–26C9 | $9DE1 selects one of 36 sprites and stages it at $B112 |
| time | TM 1B28–1E33 | 24 width/height-prefixed images. $A14D reads dimensions, $A18C plots rows |
| ending | NIF 0000–1DFF | TM $906F stages 192 rows × 40 bytes for the scrolling picture |

## Formats

* A dot group is one byte. The leading + sets bit 7, - clears it. The
  seven marks run **least significant bit first**, # on and . off. Preserve
  the shared phase or mask bit. No RGB conversion is involved. Font and
  terrain lines are individual patterns transposed back to row banks.
  The town table uses the same 1024 bytes as the text renderer, indexed
  in pairs of alternating scanlines. The eight-byte wrapping of intro_parts
  is for editing, not a claim that every fragment is eight bytes wide.
* Logo tokens are hex values with an optional decimal repeat, e.g.
  `00*43`. A stored high bit introduces the number of *additional*
  copies. The stream describes 8194 bytes. $8748 stops at $B700 after
  8448 writes. The copy to $8700 contains only the first 67 trailing
  bytes from the next region. Further reads continue in adjacent RAM.
* The title uses literal octets, `aa*59` for $F7/count/value, and
  `2(80 00*4)` for an $F9 pattern. Pattern size counts packed bytes.
  The encoder restores the two marker bytes and two final zero bytes.
  It checks for exactly 7680 expanded bytes.
* Each location has 18 lines of 38 hex cells followed by five lines
  of 16 additional bytes. Preserve those 80 bytes of record data.
  The first two layouts are castles. The remaining eight are towns.
  Pointers start at $4014 and increase by 764. Both overlays copy 768
  bytes, so the four extra bytes come from the following memory.
* World rows contain tile IDs 0–7. Four little-endian offsets precede
  streams of (count << 3) | tile with zero terminators. Runs can cross
  rows and split at 31. OUT doubles IDs when expanding them at $6000.
* Word lists end each line by setting the high bit of its final byte.
  Use `\xNN` for control bytes and trailing spaces. $7F takes a spacing
  operand. The separate inline strings following $8115 or $8119 are
  zero terminated, with |, } and ~ interpreted by $8068. Startup uses
  a different high-bit convention in U1.SYSTEM's high_text macro.
* Vector lines are `move x y`, `draw x y` or `end`. The packed terminator
  is three zeroes. The guest tests the first two bytes. Space headers
  contain byte width, height and X/Y anchor. The first nine have seven
  phase copies each. Time images have only byte width and height.
* Sound is generated. Edit PULSE_EDGES, PULSE_DELAY, SHORT_EDGES and
  SHORT_DELAY in STUPH. $15CB dispatches even IDs through $1AB2 and
  $15CE queues them. Effects toggle $C030. The system error signal
  at $B9DA separately calls the ROM delay between toggles.

## Regression scope

`tests/test_build.py` decodes every reference slice, compares its text,
re-encodes it and rejects doubled input. It mutates one packed byte per
asset in a disposable source tree, including a same-length run substitution
on the world map. `tests/consumer.cjs` uses the actual readers from the
resulting disk at controlled PCs, with seeded pointers and registers.
It checks a representative fetch or output byte per asset and measures
cycles to the first speaker edge. These are isolated consumer tests.
They do not prove every sprite, animation or sound plays in normal gameplay.
