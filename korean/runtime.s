; 6502 linked fragments. All operands are in main RAM. No new zero page.
.setcpu "6502"
.include "runtime.inc"
.segment "CODE"
next = $8043
src = $8044
arg = $8040
take = $8037

; Keep $80B1, $80B6, the original pointer fetch and stack fixup.
.org $80d4
.export select_start, select_end
select_start:
        cpx #0
        beq selected
skip:   jsr next
        clc
        adc src
        sta src
        bcc :+
        inc src+1
:       dex
        bne skip
selected:
        jsr next
        jsr decode
        lsr $7e37
        rts
space:  jsr next
        dex
        clc
        adc $24
        sta $24
        jmp more
redirect:
        jsr next
        pha
        jsr next
        sta src+1
        pla
        sta src
        jsr next
        jmp decode
select_end:

.org $8119
.export inline_start, inline_end
inline_start:
        pla
        sta arg
        pla
        sta arg+1
        txa
        pha
        jsr take
        tax
        clc
        lda arg
        adc #1
        sta src
        lda arg+1
        adc #0
        sta src+1
        jmp finish_inline
inline_end:

.org $77d8
.export body_start, body_end
body_start:
finish_inline:
        txa
        cmp #$ff            ; the single long TM slot has 269 bytes
        bne :+
        inc arg+1
        lda #13
:       clc
        adc arg
        sta arg
        bcc :+
        inc arg+1
:       txa
        jsr decode
        pla
        tax
        lda arg+1
        pha
        lda arg
        pha
        lda #0
        rts

; X counts bytes including operands. $00 ends unused slot padding.
decode: tax
loop:   jsr next
        cmp #0
        beq done
        bmi korean
        cmp #1
        bne :+
        jmp redirect
:
        cmp #2
        beq male
        cmp #$7f
        bne :+
        jmp space
:
        jsr $8068
more:   dex
        bne loop
done:   rts
male:   lda $7eb7
        bne more
        lda #MALE
korean: jsr glyph
        jmp more
body_end:

; Each glyph has eight packed rows. Restore the original glyph after use.
; The plot routine retains clipping, page selection and mask handling.
.org $7bb0
.export glyph_start, glyph_end
glyph_start:
glyph:  cmp #$fc
        bcc common
        tay
        jsr next
        dex
        cpy #$fe
        beq textpage
        bcs tail
        cpy #$fd
        bcs upper
        bcc lower
common: and #$7f
lower:  ldy #$d4
        bne scale
upper:  ldy #$dc
        bne scale
textpage:
        ldy #4
half:   cmp #15
        bcc scale
        sbc #15
        cmp #15
        bcc second
        sbc #15
        iny
        bne half
second: ora #16
        bne scale
tail:   ldy #$7c
        clc
        adc #TAIL_OFFSET
scale:  sty fetch+2
        asl
        rol carry
        asl
        rol carry
        asl
        rol carry
        sta fetch+1
        lda carry
        and #7
        clc
        adc fetch+2
        sta fetch+2
        bit $c080
        .repeat 8,I
        lda $087f+I*$80
        pha
        ldy #I
        jsr fetch
        sta $087f+I*$80
        .endrepeat
        bit $c082
        lda #$7f
        jsr $8062
        .repeat 8,I
        pla
        sta $0bff-I*$80
        .endrepeat
        rts
fetch:  lda $ffff,y
        rts
carry:  .byte 0
glyph_end:

; Installed after HOME. MI.U1's transient tail dies on GEN load.
.org $89bd
.export install_start, install_end, font_start
install_start:
        bit $c083
        bit $c083
        ldx #0
:       .repeat 12,I
        lda font_start+I*256,x
        sta $d400+I*256,x
        .endrepeat
        inx
        bne :-
        bit $c082
        ldx #119
:       .repeat 8,I
        lda font_start+3072+I*120,x
        sta $0400+I*128,x
        .endrepeat
        dex
        bpl :-
        lda #0
        jmp $88fd
install_end:
font_start:

; NIF takes $6000..$7FFF after the final successful disk call. Suspend
; the decoder, font tail and mutable player state until the scroll ends.
.org $a911
.export finale_start, finale_end, restore
finale_start:
        ldy #0
:       .repeat 9,I
        lda $7700+256*I,y
        sta $aa00+256*I,y
        .endrepeat
        iny
        bne :-
        ldx #$1f
        rts
restore:
        ldy #0
:       .repeat 9,I
        lda $aa00+256*I,y
        sta $7700+256*I,y
        .endrepeat
        iny
        bne :-
        jmp $159e
finale_end:
