# Ultima I for Apple II — Korean implementation plan

Build a bootable Korean edition of the [ProDOS rewrite](PRD-korean.md) for a 128 KiB Apple //e. Keep Apple II TEXT mode output in English, including boot and error messages. Keep keyboard commands, name entry and save data compatible with the English game. No Korean input method is required.

Work through the checklists in order. Steps 1–3 produce the translation, ending with human approval. Steps 4–7 turn the approved text into a tested disk. Paths under `korean/` and the Korean build commands below are proposed additions. Keep the [English build](README.md) reproducible throughout.

**Stop on insufficient capacity at any step.** Report the measured available and required bytes by bank and phase, disk blocks including allocation overhead, and the exact shortfall for each failing resource. Identify the limiting component and describe alternatives with their tradeoffs. Wait for explicit user confirmation of an alternative before proceeding. Do not silently shorten translations, drop content, take over /RAM or change the target hardware or media.

## 1. Extract and classify the text

- [ ] Skip the first text-only loading screen. Leave it unchanged and exclude it from extraction, translation, review and screen checks. Continue booting through it for gameplay tests. Apply the English-only rule to all later TEXT mode output.
- [ ] Run the baseline commands below. Record the reference hash, tool versions and English replay checkpoints. Use copies for emulator runs.

  ```sh
  python3 tools/build.py baseline
  python3 tools/build.py build
  python3 tools/build.py verify
  python3 tools/replay.py
  ```

- [ ] Trace output from each call site to the active display mode using the [memory map](docs/memory-map.md), linked listings and Apple2TS. Cover startup, intro, initialization, resident code, all seven overlays and error paths. In mixed mode classify the destination of each write. Mark TEXT output as locked English. Split shared display and parser uses before translating.
- [ ] Implement `python3 tools/korean.py extract`. Start from the [asset formats](docs/assets.md) and assembly declarations. Use the following inventory to cross-check the extractor against actual readers.

  | Source | What to recover and preserve |
  | --- | --- |
  | `MI.U1` vocabulary, creatures and places, OUT signs, TWN shops, CAS court, DNG dungeon words | List bases and indexes, overlapping sublists, high-bit final bytes, blanks, spacing operands and overlay-specific readers |
  | `MI.U1` and overlay calls to print_at ($8115) and print_inline ($8119) | Bytes through the zero terminator, column and row, $7F plus operand, control characters handled by $8068 and the next instruction address |
  | Direct glyph calls, tables and generated messages | Single letters, prompts, capitalization, concatenation order, names, numbers, key echoes and variable widths |
  | `U1.SYSTEM`, intro, title, logo and ending | Identify TEXT strings separately from lettering drawn into graphics. Record visible bitmap text with frame, bounds and source asset for review |

- [ ] Write `korean/source.jsonl` with stable IDs based on module and label or table entry. Include original offsets, bytes, English, controls, references, screen context, available cells and disposition. Track non-display data and exclusions with reasons. Keep translations separate so re-extraction cannot overwrite edits.
- [ ] Re-encode each original record byte for byte and verify every pointer, index and inline return location. Compare traced output sites with the inventory and resolve unmatched sites. Report counts by module and disposition.

**Done when** a repeat extraction is identical, all candidate sites are classified and each translatable item has a source and a display context.

## 2. Translate in context

- [ ] Create `korean/glossary.md` for recurring names, places, commands, attributes, equipment, spells and quest terms. Use the PRD walkthroughs to check clues and progression against this release.
- [ ] Fill `korean/ko.jsonl` by source ID in NFC UTF-8. Start with shared vocabulary, then GEN and OUT, TWN and CAS, DNG, SPA and TM. Include eligible intro and graphical lettering. Preserve accepted English key hints, directional cues, quantities and puzzle meaning.
- [ ] Represent controls and variable insertions as typed placeholders. Preview full sentences with actual substitutions, including Korean particles, longest names, maximum numbers and every menu choice. Handle word order explicitly where English fragments cannot form a Korean sentence.
- [ ] Add a `check` command to reject missing, duplicate or stale IDs, edits to locked content, invalid controls and missing substitutions. Report screen overflow by ID and distinguish encoded bytes from display cells. Resolve wording and layout issues before review.

**Done when** every eligible item has a draft and a composed preview, with intentional English terms explained.

## 3. Request and confirm human review

- [ ] Generate a review packet grouped by scene with IDs, English and Korean side by side, glossary, control and input hints, screen previews and any deliberate retained lettering. Include a digest of the source, translations and relevant layout choices.
- [ ] Ask the user for human review. Apply corrections, rerun checks and show revised scenes, including all uses of changed shared terms.
- [ ] Record explicit approval and the reviewed digest in `korean/review.md`. Block patch generation while approval is missing or stale. Return changed wording or presentation to review if later work affects it.

**Done when** the human reviewer has confirmed the exact revision to be patched.

## 4. Prove the approved text fits

- [ ] Add a `budget` command that builds host-side candidate data under `build/korean/`. Count unique approved syllables and punctuation. Evaluate GalmuriMono7 from [Galmuri](https://github.com/quiple/galmuri/) after checking its license, source revision, coverage and actual 7×8 fit. Budget eight bytes per packed glyph plus mapping data. Reuse existing Latin glyphs where possible.
- [ ] Size a candidate message pool keyed by ID with explicit lengths and separate control operations. Compare the costs of encoded text, lookup tables, references, code, bitmap edits, scratch buffers and font data against the original ranges they replace. Measure the largest live expansion and assembled code sizes with a trial link.
- [ ] Trace main and auxiliary RAM ownership during boot, /RAM cache misses and hits, overlay loads, rendering, saves and restores. Account for the resident boundary at $8955, overlays at $8956, HGR pages, map buffers, zero page, stack and ProDOS. Verify candidate ranges with write traces. Installed RAM alone gives no free-space guarantee.
- [ ] Recheck `a2kit catalog -d org/ultima_i_rewrite.dsk` and `disk/layout.json`. The reference has 21 free 512-byte blocks (10,752 raw bytes) out of 280. Model changed EOFs, rounding, index blocks and directory entries. Count reclaimed ranges only after proving their old users are gone.
- [ ] Emit `build/korean/budget.json` with per-file allocation, per-phase live ranges, peak demand and remaining headroom. Repeat after every catalog, font, code or layout change.

**Done when** a concrete placement fits every phase and the disk, with no conflicting owners. Apply the stop rule above on any deficit.

## 5. Implement the codec and HGR renderer

- [ ] Specify the chosen format, reserved values, bounds and malformed-input behavior. Generate the message data, references and deterministic glyph map together. Test round trips, all glyph IDs, truncated sequences, terminators and spacing operands.
- [ ] Update readers and callers together. For a separate pool, resolve references before legacy byte scanning. Preserve indexed selection ($80B8), first-item and capitalization paths, inline stack return addresses and direct readers. Relocate pointers and check branch ranges whenever instructions move.
- [ ] Integrate Hangul at the STUPH draw path ($15B0 entry, $1A1D font consumer). Define register, flag, cursor, scratch and bank ownership. Preserve HGR row order, phase bits, clipping, scrolling and ASCII drawing. Test the $0800 font exchange with MAPCHARS at $B000 in towns and castles.
- [ ] Load resources according to the measured lifetime plan. Restore bank switches on success and error. Rebuild approved bitmap lettering with its native packing. Test one mixed Korean and Latin prompt, an indexed list, a dynamic sentence and a map transition before expanding to every scene.

**Done when** native consumer tests verify pixels, cursor position, next instruction, bank state and unchanged neighboring memory for each path.

## 6. Build the Korean disk

- [ ] Implement `python3 tools/korean.py build` using separate generated includes and a Korean layout derived from the English build. Keep original fixed-size checks active for unchanged assets. Verify review status, linked ranges and final capacity before emitting the image.
- [ ] Write `build/korean/ultima_i_korean.dsk` in DOS sector order. Update affected ProDOS entries, allocation bitmap and block chains consistently. Re-extract with a2kit and compare payloads to the linked outputs. Explain every changed range, including metadata.
- [ ] Build twice from clean output directories and compare hashes. Rerun English verification and confirm the original disk and all in-scope locked English output remain intact.

**Done when** the Korean disk builds deterministically, all changed bytes have known owners and the English disk still matches the reference.

## 7. Verify gameplay and deliver

- [ ] Run `python3 -m unittest discover -s tests -v`. Extend `tests/consumer.cjs` and the Apple2TS replay harness with Korean cases. Compare game state and accepted keys at equivalent checkpoints while checking translated screens against approved previews.
- [ ] Cold boot a copy on the README's 128 KiB enhanced IIe configuration. Use a disposable player disk. Exercise character creation, outdoor commands, shops, castle dialogue, dungeon navigation, space and finale. Check clipping, stale glyphs, repeated overlay changes, disk errors and recovery.
- [ ] Save outdoors with Q, reboot and continue with B. Test English saves in the Korean build and the reverse on copies. Compare character values, inventory, location and progression.
- [ ] Record screenshots and input sequences. Separate normal play, injected tests and untested paths. Existing SPA and TM injection alone cannot establish a full playthrough.
- [ ] Publish build instructions in the repository with the disk path, SHA-256, review revision, font provenance and license, final capacity report, coverage and known limitations.

**Done when** the disk boots, reviewed Korean appears on the intended screens, TEXT output stays English, gameplay and save checks pass, and any remaining coverage gaps are documented.
