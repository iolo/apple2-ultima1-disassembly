# apple2-ultima1-korean

## GOAL

Korean translated version of the Apple II game "Ultima I".

## INPUT

- Original disk image(org/ultima_i_rewrite.dsk), materials and disassembled source code, assests and documents.

## OUTPUT

- Step1. Extract text to translate.
- Step2. Translate the extracted text into Korean.
- Step3. Request and confirm human review.
- Patch the original game with the translated Korean text.
- Target machine: 128K Apple //e

## Notes

- To simplify, no Korean Input Method.
- If available memory or disk space is insufficient for Korean support, stop and report the measured capacity and shortfall. Obtain the user's explicit confirmation of an alternative approach before proceeding.
- Do not translate any output displayed in Apple II TEXT MODE, including boot-loader messages. Keep those messages in English.
- If needed, define a custom game-text encoding to avoid conflicts with control bytes, string terminators, dictionary tokens, and glyph indexes; update the affected readers and renderers together.
- I remember the oringial(not cracked for PRODOS) game runs on 64K Apple II+. So, there're possible free memory for Korean support, I guess.
- You might use [GamuriMono7 Font](https://github.com/quiple/galmuri/) which has 7x8 pixels glyph(8bytes per glyph) like general Apple II fonts. You can ignore readability(character-spacing, line-scacing) of the font.
- You might extract used glyphs(english and hangul syllables) from the translated text, and create a custom font to reduce size.

## references

- Original materials in the `org` directory
- User Walkthroughs
  - https://wiki.ultimacodex.com/wiki/Ultima_I_walkthrough
  - https://gamefaqs.gamespot.com/appleii/917774-ultima-i/faqs/9073
  - https://gamefaqs.gamespot.com/appleii/917774-ultima-i/faqs/26869
- My earlier disassembly projects for Apple II games
  - https://github.com/iolo/apple2-carmen-world-disasm
  - https://github.com/iolo/apple2-mask-of-sun-disasm
  - https://github.com/iolo/apple2-oregon-trail-disasm
  - https://github.com/iolo/apple2-rescue-raiders-disasm
  - https://github.com/iolo/apple2-stella7-disasm
  - https://github.com/iolo/apple2-sundog-disasm
- and their korean patch
  - https://github.com/iolo/apple2-carmen-sandiego-world-disasm/tree/korean
  - https://github.com/iolo/apple2-mask-of-sun-disasm/tree/korean
