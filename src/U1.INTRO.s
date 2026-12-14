; U1.INTRO | ProDOS load $0800 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

title_key              = $1049
run_file               = $b70c
keyboard               = $c000
strobe                 = $c010
speaker                = $c030
graphics               = $c050
full_screen            = $c052
page_one               = $c054
page_two               = $c055
hires                  = $c057

.org $0800  ; stored +$0000

; +$0000  $0800
intro_entry:
        jmp load_initial_data

        jmp title_cycle

        rts

        ; HGR row address planes followed by frame pointers and motion state.
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$80,$80,$80,$80,$80,$80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$80,$80,$80,$80,$80,$80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$80,$80,$80,$80,$80,$80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$80,$80,$80,$80,$80,$80
        .byte "((((((((", $a8, $a8, $a8, $a8, $a8, $a8, $a8, $a8
        .byte "((((((((", $a8, $a8, $a8, $a8, $a8, $a8, $a8, $a8
        .byte "((((((((", $a8, $a8, $a8, $a8, $a8, $a8, $a8, $a8
        .byte "((((((((", $a8, $a8, $a8, $a8, $a8, $a8, $a8, $a8
        .byte "PPPPPPPP", $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
        .byte "PPPPPPPP", $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
        .byte "PPPPPPPP", $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
        .byte "PPPPPPPP", $d0, $d0, $d0, $d0, $d0, $d0, $d0, $d0
        .byte " $(,048< $(,048<"
        .byte "!%)-159=!%)-159="
        .byte $22, "&*.26:>", $22, "&*.26:>"
        .byte "#'+/37;?#'+/37;?"
        .byte " $(,048< $(,048<"
        .byte "!%)-159=!%)-159="
        .byte $22, "&*.26:>", $22, "&*.26:>"
        .byte "#'+/37;?#'+/37;?"
        .byte " $(,048< $(,048<"
        .byte "!%)-159=!%)-159="
        .byte $22, "&*.26:>", $22, "&*.26:>"
        .byte "#'+/37;?#'+/37;?"
        .byte $00, "`5ejj", $9f, "o", $d4, "t", $05, $01, $07, $18, $0a, $09
        .byte $0e, $04, $17, $17, $1c, $10, "%", $08, "1}M}i}", $85, "}"
        .byte $a1,$7d,$bd,$7d,$d9,$7d,$ca,$81,$1a,$82,$f2,$81,$06,$82,$1a,$82
        .byte $7e,$10,$57,$10,$00,$01,$00,$01,$02,$01,$00,$01,$02,$03,$04,$03
        .byte $04,$03,$02,$01,$00,$05,$06,$05,$06,$05,$06,$ff,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

; +$01e6  $09e6
draw_small_sprite:
        lda $09d3
        clc
        adc #$06
        sta $0a23
        lda $09d4
        tax
        clc
        adc #$12
        sta $0a28
L09F9:
        lda $0807,x
        sta $26
        sta $06
        lda $08c7,x
        sta $27
        adc #$70
        sta $07
        ldy $09d3
L0A0C:
        lda $6000
        inc $0a0d
        bne L0A17
        inc $0a0e
L0A17:
        ora ($06),y
        cpy #$28
        bcs L0A21
        and #$7f
        sta ($26),y
L0A21:
        iny
        cpy #$00
        bne L0A0C
        inx
        cpx #$00
        bne L09F9
        rts

; +$022c  $0a2c
reset_sprite:
        lda #$7a
        sta $0a0e
        lda #$09
        sta $0a0d
        rts

L0A37:
        jsr draw_small_sprite
        jsr draw_small_sprite
        jsr draw_small_sprite
        inc $09d4
        dec $09d3
        bmi L0A5D
        jsr draw_small_sprite
        jsr draw_small_sprite
        jsr draw_small_sprite
        inc $09d4
        dec $09d3
        jsr reset_sprite
        jmp L0A37

L0A5D:
        rts

L0A5E:
        jsr draw_small_sprite
        inc $09d7
        lda $09d7
        cmp #$06
        bne L0A7A
        jsr reset_sprite
        lda #$00
        sta $09d7
        inc $09d4
        dec $09d3
        rts

L0A7A:
        cmp #$03
        bne L0A8B
        inc $09d4
        dec $09d3
        lda $09d3
        cmp #$06
        bcc L0A8C
L0A8B:
        rts

L0A8C:
        lda #$60
        sta L0A5E
        ldx #$31
L0A93:
        lda $0807,x
        sta $26
        lda $08c7,x
        sta $27
        ldy #$07
        lda #$00
L0AA1:
        sta ($26),y
        iny
        cpy #$0a
        bne L0AA1
        inx
        cpx #$43
        bne L0A93
        lda #$01
        jsr draw_title_frame
        lda #$7c
        sta $0acc
        lda #$e1
        sta $0acb
        ldx #$38
L0ABE:
        lda $0807,x
        sta $26
        lda $08c7,x
        sta $27
        ldy #$04
L0ACA:
        lda $85dd
        inc $0acb
        bne L0AD5
        inc $0acc
L0AD5:
        sta ($26),y
        iny
        cpy #$09
        bne L0ACA
        inx
        cpx #$48
        bne L0ABE
        lda $09e5
        pha
        lda #$01
        jsr L0DA0
        pla
        sta $09e5
        lda #$91
        sta $0b09
        lda #$7c
        sta $0b0a
        ldx #$38
L0AFA:
        lda $0807,x
        sta $26
        lda $08c7,x
        sta $27
        sta $07
        ldy #$04
L0B08:
        lda $7ce1
        inc $0b09
        bne L0B13
        inc $0b0a
L0B13:
        sta ($26),y
        iny
        cpy #$09
        bne L0B08
        inx
        cpx #$48
        bne L0AFA
        lsr $09d8
        rts

L0B23:
        lda keyboard
        bpl L0B60
        bit strobe
        bit speaker
        ldx #$00
L0B30:
        dex
        bne L0B30
        bit speaker
        cmp #$cb
        beq L0B47
        cmp #$80
        bne start_game
        lda #$10
        sta $03ce
        bit speaker
        rts

L0B47:
        lda #$04
        sta $03ce
        bit speaker
        rts

; +$0350  $0b50
; Escape follows the alternate path. Other keys run MI.U1 at $7000.
start_game:
        cmp #$9b
        beq L0B61
        bit page_two
        jsr run_file
        .byte "MI.U1", $00
L0B60:
        rts

L0B61:
        lda keyboard
        bpl L0B61
        bit strobe
        rts

L0B6A:
        inc $09da
        lda $09da
        eor #$03
        bne L0BDD
        sta $09da
        lda $4e
        clc
        adc $4f
        ldx $4f
        stx $4e
        sta $4f
        bpl L0BDD
        ldy $09d9
        lda $09bb,y
        cmp #$ff
        bne L0B93
        lda #$00
        sta $09d9
L0B93:
        asl a
        tay
        lda $099f,y
        sta $0bb6
        lda $09a0,y
        sta $0bb7
        ldx #$95
L0BA3:
        lda $0807,x
        sta $26
        sta $08
        lda $08c7,x
        sta $27
        adc #$70
        sta $09
        ldy #$07
L0BB5:
        lda $7d31
        inc $0bb6
        bne L0BC0
        inc $0bb7
L0BC0:
        ora ($08),y
        sta ($26),y
        iny
        cpy #$09
        bne L0BB5
        inx
        cpx #$a3
        bne L0BA3
        inc $09d9
        bit hires
        bit page_one
        bit full_screen
        bit graphics
L0BDD:
        rts

L0BDE:
        lda #$f5
        sta $0c21
        lda #$7d
        sta $0c22
        lda #$60
        sta $0c1e
        lda #$7f
        sta $0c1f
        lda $09dc
        tax
        clc
        adc #$72
        sta $0c4b
L0BFC:
        stx $06
        cpx #$89
        bcs L0C2B
        cpx #$0e
        bcc L0C2B
        lda $0807,x
        sta $26
        sta $08
        lda $08c7,x
        sta $27
        clc
        adc #$70
        sta $09
        ldy #$1f
        ldx #$00
L0C1B:
        lda ($08),y
        and $7f60,x
        ora $7df5,x
        sta ($26),y
        inx
        iny
        cpy #$22
        bne L0C1B
L0C2B:
        lda #$03
        clc
        adc $0c21
        sta $0c21
        bcc L0C3A
        inc $0c22
        clc
L0C3A:
        lda #$03
        adc $0c1e
        sta $0c1e
        bcc L0C47
        inc $0c1f
L0C47:
        ldx $06
        inx
        cpx #$00
        bne L0BFC
        rts

L0C4F:
        lda $09dd
        cmp #$04
        bne L0C68
        lda $09dc
        eor #$17
        beq L0C69
        dec $09dc
        lda #$10
        sta $09de
        jsr L0BDE
L0C68:
        rts

L0C69:
        lda $09df
        cmp #$88
        beq L0C68
        cmp #$6a
        bne L0CA6
        lda #$cb
        sta $0c90
        lda #$80
        sta $0c91
        clc
        ldx #$6b
L0C81:
        lda $0807,x
        sta $26
        lda $08c7,x
        adc #$70
        sta $27
        ldy #$1f
L0C8F:
        lda $80cb
        inc $0c90
        bne L0C9A
        inc $0c91
L0C9A:
        sta ($26),y
        iny
        cpy #$22
        bne L0C8F
        inx
        cpx #$76
        bne L0C81
L0CA6:
        inc $09df
        ldx #$6b
        clc
L0CAC:
        lda $0807,x
        sta $26
        sta $08
        lda $08c7,x
        sta $27
        adc #$70
        sta $09
        ldy #$1f
L0CBE:
        lda ($08),y
        sta ($26),y
        iny
        cpy #$22
        bne L0CBE
        cpx $09df
        beq L0CCF
        inx
        bne L0CAC
L0CCF:
        lda #$5b
        sta $0cf1
        lda #$81
        sta $0cf2
        cpx #$88
        beq L0D0B
L0CDD:
        lda $0807,x
        sta $26
        sta $08
        lda $08c7,x
        sta $27
        clc
        adc #$70
        sta $09
        ldy #$1f
L0CF0:
        lda $815b
        inc $0cf1
        bne L0CFB
        inc $0cf2
L0CFB:
        ora ($08),y
        sta ($26),y
        iny
        cpy #$22
        bne L0CF0
        cpx #$88
        beq L0D0B
        inx
        bne L0CDD
L0D0B:
        rts

L0D0C:
        and #$01
        beq L0D28
        ldx $3733
        ldy $3b33
        stx $3b33
        sty $3733
        ldx $3732
        ldy $3b32
        stx $3b32
        sty $3732
L0D28:
        rts

L0D29:
        ldy #$00
        lda ($00),y
        lsr a
        lsr a
        inc $00
        and #$07
        pha
        jsr L0D0C
        bit $09d8
        bmi L0D5B
        lda $2f88
        and #$0d
        sta $2f88
        lda $4e
        clc
        adc $4f
        ldx $4e
        sta $4e
        stx $4f
        cmp #$e8
        bcc L0D5B
        lda $2f88
        ora #$02
        sta $2f88
L0D5B:
        pla
        cmp #$07
        beq L0D29
        asl a
        tax
        ldy $0992,x
        dey
        lda #$03
        sta $09
L0D6A:
        sty $08
        lda $0807,y
        sta $06
        lda $08c7,y
        sta $07
        ldy $0991,x
        lda ($06),y
        eor #$80
        sta ($06),y
        ldy $08
        iny
        dec $09
        bne L0D6A
        rts

L0D87:
        jsr draw_title_frame
        lda $09dd
        cmp #$04
        beq *+15
        ldx L0A5E
        cpx #$60
        bne *+5
        lda #$45
        bit $95a9
        bit $ffa9
L0DA0:
        sta $09e5
L0DA3:
        jsr L0B23
        jsr L0E21
        jsr L0A5E
        jsr L0E32
        jsr L0C4F
        jsr L0D29
        jsr L0B6A
        jsr L0E33
        jsr L0EB0
        jsr L1120
        lda $09e1
        eor #$ff
        sta $09e1
        dec $09e5
        bne L0DA3
        rts

; +$05cf  $0dcf
; A selects a word at $0987. Copy 43 lines of 31 bytes into
; columns 9..39 of both the screen and saved backdrop. Clobbers A,X,Y.
draw_title_frame:
        sta $09dd
        asl a
        tay
        lda $0987,y
        sta $0dfe
        lda $0988,y
        sta $0dff
        ldx #$28
        clc
L0DE3:
        stx $06
        lda $0807,x
        sta $0e01
        sta $0e04
        lda $08c7,x
        sta $0e02
        adc #$70
        sta $0e05
        ldx #$00
        ldy #$09
L0DFD:
        lda $6000,x
        sta $2000,y
        sta $4000,y
        inx
        iny
        cpy #$28
        bne L0DFD
        dex
        txa
        adc $0dfe
        sta $0dfe
        bcc L0E19
        inc $0dff
L0E19:
        ldx $06
        inx
        cpx #$53
        bne L0DE3
        rts

L0E21:
        lda #$c0

; +$0623  $0e23
pause:
        bit $c0e8
        sec
L0E27:
        pha
L0E28:
        sbc #$01
        bne L0E28
        pla
        sbc #$01
        bne L0E27
        rts

L0E32:
        rts

L0E33:
        bit $09e1
        bmi L0EAF
        lda $03ce
        cmp #$10
        bne L0EAF
        lda $09dd
        eor #$04
        bne L0EAF
        lda $09db
        asl a
        tay
        lda $09ad,y
        sta $0e7f
        lda $09ae,y
        sta $0e80
        lda $09d6
        tax
        clc
        adc #$05
        sta $0e9c
        lda $09d5
        clc
        adc #$04
        sta $0e97
L0E6A:
        lda $0807,x
        sta $26
        sta $08
        lda $08c7,x
        sta $27
        clc
        adc #$70
        sta $09
        ldy $09d5
L0E7E:
        lda $81ca
        inc $0e7f
        bne L0E89
        inc $0e80
L0E89:
        ora ($08),y
        cpy #$08
        bcs L0E95
        cpy #$02
        bcc L0E95
        sta ($26),y
L0E95:
        iny
        cpy #$00
        bne L0E7E
        inx
        cpx #$00
        bne L0E6A
        inc $09db
        lda $09db
        eor #$02
        bne L0EAF
        sta $09db
        inc $09d5
L0EAF:
        rts

L0EB0:
        ldx $09d5
        cpx #$0c
        bcs L0EBB
        cpx #$09
        bcs L0EE9
L0EBB:
        inx
        inx
        cpx #$02
        bcs L0EE8
        ldx $09e0
        cpx #$7a
        bcc L0EE8
        lda $0807,x
        sta $26
        lda $08c7,x
        sta $27
        ldy #$08
        lda ($26),y
        eor #$02
        sta ($26),y
        bit speaker
        ldx #$00
L0EDF:
        dex
        bne L0EDF
        bit speaker
        dec $09e0
L0EE8:
        rts

L0EE9:
        lda $09e0
        cmp #$82
        bcs L0F12
        inc $09e0
        ldx $09e0
        lda $0807,x
        sta $26
        lda $08c7,x
        sta $27
        ldy #$08
        lda ($26),y
        eor #$02
        sta ($26),y
        lda speaker
L0F0B:
        iny
        bne L0F0B
        lda speaker
        rts

L0F12:
        lda #$00
        sta $03ce
        rts

L0F18:
        lda #$ce
        sta $09d5
        lda #$7d
        sta $09d6
        rts

; +$0723  $0f23
; RUN loads by aux address then JSRs through the resident vector.
; The initialization routine returns here after showing the logo.
load_initial_data:
        lda #$00
        sta $03ce
L0F28:
        jsr run_file
        .byte "MAKE.INDATA", $00
        bcs L0F28
        lda #$c7
        sta $4e
        lda #$55
        sta $4f

; +$0741  $0f41
; Set up the page-one backdrop and a working copy at $9000.
; $0A5E changes between RTS and JSR to disable or enable animation.
title_cycle:
        lda #$87
        sta $00
        lda #$09
        sta $01
        sec
        ror $09d8
        lda #$20
        sta $07
        clc
        adc #$70
        sta $09
        jsr L0F18
        ldy #$e8
        sty $09e2
        ldy #$73
        sty $09e3
        ldy #$00
        sty $06
        sty $08
        sty $09d9
        sty $09e4
        sty $09dd
        sty $09de
        lda #$02
        sta $09da
        lda #$82
        sta $09e0
        lda #$6a
        sta $09df
        ldx #$20
L0F86:
        lda ($06),y
        sta ($08),y
        iny
        bne L0F86
        inc $07
        inc $09
        dex
        bne L0F86
        lda #$2c
        sta $09d3
        lda #$0b
        sta $09d4
        jsr reset_sprite
        sty $09d7
        sty $09e1
        lda #$60
        sta L0A5E
        lda #$25
        jsr L0DA0
        inc $03ce
        lda #$00
        sta $09db
        jsr L0F18
        lda #$00
        jsr L0D87
        bit $09d8
        bpl L0FCB
        lda #$20
        sta L0A5E
L0FCB:
        lda #$01
        jsr L0D87
        lda #$02
        jsr L0D87
        lda #$96
        sta $09dc
        lda #$04
        jsr L0D87
        jsr dissolve
        ldy #$00
        sty $06
        sty $08
        ldx #$20
        stx $07
        lda #$90
        sta $09
        bit page_two
L0FF3:
        lda ($08),y
        sta ($06),y
        iny
        bne L0FF3
        inc $09
        inc $07
        dex
        bne L0FF3
        ldx #$28
L1003:
        lda $0807,x
        sta $06
        lda $08c7,x
        sta $07
        ldy #$09
        lda #$00
L1011:
        sta ($06),y
        iny
        cpy #$28
        bne L1011
        inx
        cpx #$53
        bne L1003
        ldx #$6b
L101F:
        lda $0807,x
        sta $06
        lda $08c7,x
        sta $07
        ldy #$1f
        lda #$00
L102D:
        sta ($06),y
        iny
        cpy #$22
        bne L102D
        inx
        cpx #$76
        bne L101F
        lda #$00
        ldx #$20
L103D:
        bit keyboard
        bmi L104B
        jsr pause
        dex
        bne L103D
        jmp title_cycle

L104B:
        lda keyboard
        bit strobe
        jsr start_game
        jmp L103D

        ; +$0857  $1057  (78 bytes)
        .byte $00,$30,$03,$00,$60,$03,$00,$80,$03,$80,$80,$03,$80,$30,$03,$80
        .byte $30,$03,$80,$78,$0d,$00,$38,$1e,$80,$38,$0b,$80,$2e,$03,$00,$7d
        .byte $07,$00,$0a,$05,$00,$49,$04,$80,$00,$0c,$00,$80,$0f,$00,$40,$0d
        .byte $00,$80,$0c,$00,$40,$0d,$00,$40,$0d,$00,$60,$37,$00,$60,$79,$00
        .byte $60,$2d,$00,$38,$0d,$00,$74,$1f,$00,$48,$24,$00,$28,$14

; +$08a5  $10a5
blit_frame:
        inc $09e4
        lda $09e4
        eor #$03
        bne L111F
        sta $09e4
        ldy $09e1
        iny
        tya
        asl a
        tay
        lda $09b7,y
        sta $10ec
        lda $09b8,y
        sta $10ed
        lda $09e3
        tax
        clc
        adc #$0d
        sta $1113
        lda $09e2
        adc #$03
        sta $110e
L10D7:
        lda $0807,x
        sta $26
        sta $06
        lda $08c7,x
        sta $27
        clc
        adc #$70
        sta $07
        ldy $09e2
L10EB:
        lda $ffff
        inc $10ec
        bne L10F6
        inc $10ed
L10F6:
        cpy #$02
        bcc L110C
        cpy #$28
        bcs L110C
        cpy #$0e
        bcs L1106
        cpy #$08
        bcs L110C
L1106:
        and #$7f
        ora ($06),y
        sta ($26),y
L110C:
        iny
        cpy #$00
        bne L10EB
        inx
        cpx #$00
        bne L10D7
        lda $09e2
        sbc $09e1
        sta $09e2
L111F:
        rts

L1120:
        lda $09dd
        cmp #$04
        bne L114C
        lda $09e2
        bmi L1136
        cmp #$2c
        bne L1136
        lda #$01
        sta $09e5
        rts

L1136:
        lda $03ce
        cmp #$04
        beq L1146
        cmp #$08
        beq L1146
        cmp #$0c
        beq L1146
        rts

L1146:
        jsr blit_frame
        inc $09e5
L114C:
        rts

; +$094d  $114d
; Shift-register sequence chooses individual bits to transfer between pages.
dissolve:
        ldx #$ff
        stx $00
        stx $01
        inx
        stx $07
        stx $08
L1158:
        lsr $01
        ror $00
        bcc L1164
        lda $01
        eor #$b4
        sta $01
L1164:
        lda $00
        sta $02
        sta $05
        lda $01
        and #$1f
        clc
        adc #$20
        sta $03
        adc #$20
        sta $06
        lda $01
        and #$e0
        rol a
        rol a
        rol a
        rol a
        tay
        sec
        lda #$00
L1183:
        ror a
        dey
        bpl L1183
        iny
        tax
        and ($05),y
        sta $09
        txa
        eor #$ff
        and ($02),y
        ora $09
        sta ($02),y
        inc $07
        bne L1158
        inc $08
        bne L1158
        lda $4000
        sta $2000
        rts
