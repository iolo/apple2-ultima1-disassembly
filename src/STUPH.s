; STUPH | ProDOS load $0800 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

PULSE_EDGES = 16
PULSE_DELAY = 48
SHORT_EDGES = 50
SHORT_DELAY = 23

mli_call               = $b700
load_path              = $b71e
read_into              = $b721
write_file             = $b724
delete_file            = $b730
mute_errors            = $b73c
pathname               = $ba79
destination            = $baf2
transferred            = $baf6
prodos                 = $bf00
keyboard               = $c000
strobe                 = $c010
speaker                = $c030
graphics               = $c050
full_screen            = $c052
page_one               = $c054
page_two               = $c055
hires                  = $c057
home                   = $fc58

.org $0800  ; stored +$0000
        .incbin "build/font.bin"
        .incbin "build/terrain.bin"
        ; HGR address low and high planes, pixel columns and bit masks.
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
        .byte $00,$00,$02,$02,$02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03
        .byte $04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$06,$06
        .byte $06,$06,$06,$06,$06,$07,$07,$07,$07,$07,$07,$07,$08,$08,$08,$08
        .byte $08,$08,$08,$09,$09,$09,$09,$09,$09,$09,$0a,$0a,$0a,$0a,$0a,$0a
        .byte $0a,$0b,$0b,$0b,$0b,$0b,$0b,$0b,$0c,$0c,$0c,$0c,$0c,$0c,$0c,$0d
        .byte $0d,$0d,$0d,$0d,$0d,$0d,$0e,$0e,$0e,$0e,$0e,$0e,$0e,$0f,$0f,$0f
        .byte $0f,$0f,$0f,$0f,$10,$10,$10,$10,$10,$10,$10,$11,$11,$11,$11,$11
        .byte $11,$11,$12,$12,$12,$12,$12,$12,$12,$13,$13,$13,$13,$13,$13,$13
        .byte $14,$14,$14,$14,$14,$14,$14,$15,$15,$15,$15,$15,$15,$15,$16,$16
        .byte $16,$16,$16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
        .byte $18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$1a,$1a,$1a,$1a,$1a,$1a
        .byte $1a,$1b,$1b,$1b,$1b,$1b,$1b,$1b,$1c,$1c,$1c,$1c,$1c,$1c,$1c,$1d
        .byte $1d,$1d,$1d,$1d,$1d,$1d,$1e,$1e,$1e,$1e,$1e,$1e,$1e,$1f,$1f,$1f
        .byte $1f, $1f, $1f, $1f, "       !!!!!"
        .byte "!!", $22, $22, $22, $22, $22, $22, $22, "#######"
        .byte "$$$$$$$%%%%%%%", $00, $00
        .byte $a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0
        .byte $81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82
        .byte $84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88
        .byte $90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0
        .byte $c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81
        .byte $82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84
        .byte $88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90
        .byte $a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0
        .byte $81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82
        .byte $84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88
        .byte $90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0
        .byte $c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81
        .byte $82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84
        .byte $88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90
        .byte $a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0
        .byte $81,$82,$84,$88,$90,$a0,$c0,$81,$82,$84,$88,$90,$a0,$c0,$81,$82
        .byte $ff,$ff,$10

; +$0d83  $1583
; Stable service vectors used by the resident and overlays.
init_display:
        jmp L177F

; +$0d86  $1586
shutdown:
        jmp L1831

; +$0d89  $1589
load_module:
        jmp L1679

; +$0d8c  $158c
load_cached:
        jmp cached_read

        jmp L1719

        jmp L193E

        jmp L1987

; +$0d98  $1598
scroll:
        jmp L198F

        jmp L1A0F

        jmp L19F3

        jmp L19DC

        jmp L19D4

        jmp L1A01

        jmp L1617

; +$0dad  $15ad
flip_page:
        jmp L1637

; +$0db0  $15b0
draw_glyph:
        jmp plot_character

; +$0db3  $15b3
draw_view:
        jmp render_view

        jmp L1D7F

; +$0db9  $15b9
random:
        jmp random_byte

; +$0dbc  $15bc
scan_key:
        jmp buffer_key

; +$0dbf  $15bf
wait_key:
        jmp await_input

        jmp try_key

; +$0dc5  $15c5
poll_command:
        jmp view_and_key

        jmp L1DDF

; +$0dcb  $15cb
sound_now:
        jmp play_effect

; +$0dce  $15ce
queue_sound:
        jmp push_effect

; +$0dd1  $15d1
play_queued:
        jmp dequeue_effect

        jmp L173B

        jmp L1867

        jmp L1894

; +$0ddd  $15dd
draw_line:
        jmp L1898

        jmp L1651

        jmp L1670

        jmp wait_tick

; +$0de9  $15e9
delay:
        bit $175b
        bvs L1608
        sta $15fd
        lda $c036
        and #$9f
        pha
        and #$7f
        sta $c036
        lda #$00
        jsr L160B
        pla
        sta $c036
        lda #$00
        rts

L1608:
        bit $c0e8
L160B:
        sec
L160C:
        pha
L160D:
        sbc #$01
        bne L160D
        pla
        sbc #$01
        bne L160C
        rts

L1617:
        ldx #$08
L1619:
        lda $1200,x
        sta $162c
        lda $12c0,x
        eor $7f
        sta $162d
        ldy #$26
        lda #$80
L162B:
        sta $2000,y
        dey
        bne L162B
        inx
        cpx #$98
        bcc L1619
        rts

L1637:
        jsr wait_tick
        ldx #$00
        lda $7f
        beq L1641
        inx
L1641:
        cmp page_one,x
        eor $80
        sta $7f
        bit graphics
L164B:
        jsr dequeue_effect
        bne L164B
        rts

L1651:
        cmp #$00
        beq L1657
        lda #$ff
L1657:
        sta $1580
        pha
        bit $175b
        bvs L166E
        cmp #$01
        lda $c036
        and #$1f
        bcc L166B
        ora #$80
L166B:
        sta $c036
L166E:
        pla
        rts

L1670:
        bit $1580
        bmi L1678
        bit $c0e8
L1678:
        rts

L1679:
        jmp L1686

; +$0e7c  $167c
; A:Y supplies the destination. Patch the inline pointer at $16C4.
; Try /RAM first. A disk read may populate the cache using $BAF2..7.
cached_read:
        sta $16c5
        sty $16c4
        lda #$00
        beq L1688
L1686:
        lda #$80
L1688:
        sta $1703
        ldy pathname
        lda #$00
        sta $1709,y
        dey
L1694:
        lda $ba7a,y
        sta $1709,y
        dey
        bpl L1694
        lda mute_errors
        pha
        sty mute_errors
        lda $bf98
        and #$30
        cmp #$30
        bne L16B4
        jsr load_path
        .word $1704
        bcc L16FC
L16B4:
        bit $1703
        bpl L16C1
        jsr load_path
        .word $1709
        jmp L16C8

L16C1:
        jsr read_into
        .word $ffff, $1709
L16C8:
        bcs L16FC
        lda $bf98
        and #$30
        cmp #$30
        bne L16FC
        ldy #$01
L16D5:
        lda destination,y
        sta $16e7,y
        lda transferred,y
        sta $16e9,y
        dey
        bpl L16D5
        jsr write_file
        .word $0000, $0000, $1704
        bcc L16FC
        cmp #$09
        bne L16FB
        jsr delete_file
        .word $1704
        clc
        bcc L16FC
L16FB:
        sec
L16FC:
        tax
        pla
        sta mute_errors
        txa
        rts

        ; +$0f03  $1703  (22 bytes)
        .byte $00, "/RAM/", $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00,$00,$00,$00,$00,$00
L1719:
        lda #$20
        tax
        eor $7f
        sta $172d
        eor $80
        sta $172a
        ldy #$00
L1728:
        lda $4000,y
        sta $2000,y
        iny
        bne L1728
        inc $172a
        inc $172d
        dex
        bne L1728
        rts

L173B:
        and #$07
        tax
        lda $174b,x
        sta $1885
        lda $1753,x
        sta $1889
        rts

        ; +$0f4b  $174b  (31 bytes)
        .byte $00,$2a,$55,$7f,$80,$aa,$d5,$ff,$00,$55,$2a,$7f,$80,$d5,$aa,$ff
        .byte $ff,$00,$00,$c0,$00,$02,$00,$6a,$17,$00,$00,$01,$03,$02,$01
        cld
        jsr $c400
        dec $175d
        clc
        rts

L1773:
        ldx #$00
        stx $2a
        ldx $175e
        stx $2b
        lda ($2a),y
        rts

L177F:
        sei
        jsr L1856
        lda #$00
        sta $175c
        sta $2a
        sta $7e
        ldx #$c7
L178E:
        stx $2b
        ldy #$0c
        lda ($2a),y
        cmp #$20
        bne L17B6
        ldy #$11
        lda ($2a),y
        bne L17B6
        ldy #$fb
        lda ($2a),y
        cmp #$d6
        bne L17B6
        txa
        sta $175e
        asl a
        asl a
        asl a
        asl a
        sta $175f
        jsr L17FF
        bne L17BB
L17B6:
        dex
        cpx #$c1
        bcs L178E
L17BB:
        ldx $fbb3
        cpx #$06
        bne L17EA
        ldx $fbc0
        cpx #$f0
        bcs L17EA
        cpx #$e0
        bcc L17EA
        php
        dec $175c
        plp
        bne L17EA
        jsr $fe1f
        bcs L17EA
        lda $c036
        pha
        and #$80
        sta $175b
        pla
        and #$9f
        ora #$80
        sta $c036
L17EA:
        lda #$00
        sta $78
        sta $7d
        sta $7f
        sta $80
        cli
        bit hires
        bit page_two
        bit full_screen
L17FE:
        rts

L17FF:
        lda $175f
        beq L17FE
        lda #$02
        sta $1760
        jsr prodos
        .byte "@`", $17
        ldy #$13
        jsr L1773
        sta $176c
        stx $176d
        ldy #$19
        jsr L1823
        lda #$08
L1821:
        ldy #$12
L1823:
        sei
        pha
        jsr L1773
        sta $2a
        ldy $175f
        pla
        jmp ($002a)

L1831:
        bit $c082
        jsr L19F3
        jsr home
        jsr $fb2f
        lda $175f
        beq L1856
        lda #$00
        jsr L1821
        ldy #$00
        sty $175f
        iny
        sty $1760
        jsr prodos
        .byte "A`", $17
L1856:
        bit $175b
        bvs L1866
        lda $c036
        and #$1f
        ora $175b
        sta $c036
L1866:
        rts

L1867:
        ldy $07
        bmi L1893
        ldx $06
        lda $1210,y
        sta $26
        lda $12d0,y
        eor $7f
        sta $27
L1879:
        jsr L187D
        inx
L187D:
        ldy $1380,x
        beq L1893
        tya
        lsr a
        lda #$80
        bcc L188A
        lda #$80
L188A:
        eor ($26),y
        and $1480,x
        eor ($26),y
        sta ($26),y
L1893:
        rts

L1894:
        stx $08
        sty $09
L1898:
        jsr L1867
        lda $08
        cmp $06
        bne L18A7
        lda $09
        cmp $07
        beq L1893
L18A7:
        lda #$01
        sta $0a
        sta $0b
        ldx #$ff
        sec
        lda $08
        sbc $06
        bcs L18BD
        sec
        lda $06
        sbc $08
        stx $0a
L18BD:
        sta $04
        sec
        lda $09
        sbc $07
        bcs L18CD
        sec
        lda $07
        sbc $09
        stx $0b
L18CD:
        sta $05
        cmp $04
        bcc L18FC
        sta $60
        lsr a
        sta $61
L18D8:
        clc
        lda $61
        adc $04
        sta $61
        sec
        sbc $05
        bcc L18ED
        sta $61
        clc
        lda $06
        adc $0a
        sta $06
L18ED:
        clc
        lda $07
        adc $0b
        sta $07
        jsr L1867
        dec $60
        bne L18D8
        rts

L18FC:
        lda $04
        sta $60
        lsr a
        sta $61
L1903:
        clc
        lda $06
        adc $0a
        sta $06
        tax
        clc
        lda $61
        adc $05
        sta $61
        bcc L1919
        sbc $04
        jmp L191E

L1919:
        sec
        sbc $04
        bcc L1936
L191E:
        sta $61
        clc
        lda $07
        adc $0b
        sta $07
        tay
        bmi L1939
        lda $1210,y
        sta $26
        lda $12d0,y
        eor $7f
        sta $27
L1936:
        jsr L1879
L1939:
        dec $60
        bne L1903
        rts

L193E:
        ldx $23
        dex
        txa
        sta $25
        asl a
        asl a
        asl a
        sta $69
        lda $22
        asl a
        asl a
        asl a
        tax
L194F:
        lda $1200,x
        adc $20
        sta $197a
        sta $197d
        lda $12c0,x
        sta $197b
        eor $80
        sta $197e
        lda $1208,x
        adc $20
        sta $1977
        lda $12c8,x
        sta $1978
        ldy $21
        dey
L1976:
        lda $2100,y
        sta $2000,y
        sta $4000,y
        dey
        bpl L1976
        inx
        cpx $69
        bcc L194F
L1987:
        lda $25
L1989:
        ldx #$00
        stx $24
        beq L1997
L198F:
        ldx $24
        cpx $21
        bcs L19D1
        lda $25
L1997:
        asl a
        asl a
        asl a
        tax
        lda #$08
        sta $69
        lda $1200,x
        adc $20
        sta $19be
        sta $19c1
        lda $12c0,x
        eor $7f
L19AF:
        sta $19bf
        eor $80
        sta $19c2
        lda #$80
        eor $7e
        ldx $24
L19BD:
        sta $2000,x
        sta $4000,x
        inx
        cpx $21
        bcc L19BD
        lda $19bf
        adc #$03
        dec $69
        bne L19AF
L19D1:
        jmp buffer_key

L19D4:
        lda #$1e
        sta $21
        lda #$00
        beq L19E2
L19DC:
        lda #$09
        sta $21
        lda #$1f
L19E2:
        sta $20
        lda #$18
        sta $23
        lda #$14
L19EA:
        sta $22
        sta $25
        lda #$00
        sta $24
        rts

L19F3:
        lda #$28
        sta $21
        lda #$18
        sta $23
        lda #$00
        sta $20
        beq L19EA
L1A01:
        lda #$26
        sta $21
        lda #$13
        sta $23
        lda #$01
        sta $20
        bne L19EA
L1A0F:
        ldy $22
        sty $25
L1A13:
        tya
        jsr L1989
        iny
        cpy $23
        bcc L1A13
        rts

; +$121d  $1a1d
; A = glyph. Cursor $24/$25 indexes a page-one address. XOR the high
; byte with $7f and $80 for the two stores. Alternate $08xx/$09xx
; while stepping through the eight rows. $7e is the inverse mask.
plot_character:
        pha
        stx $1a84
        ldx $24
        cpx $21
        bcs L1A7F
        and #$7f
        tay
        lda $25
        asl a
        asl a
        asl a
        tax
        lda $1200,x
        adc $20
        adc $24
        sta $1a5e
        sta $1a61
        lsr a
        bcc L1A45
        cpy #$1a
        bcs L1A45
        iny
L1A45:
        lda $12c0,x
        eor $7f
        sta $1a5f
        eor $80
        sta $1a62
        clc
        ldx #$08
L1A55:
        stx $1a5a
L1A58:
        lda $0800,y
        eor $7e
        sta $2000
        sta $4000
        lda $1a5f
        adc #$04
        sta $1a5f
        eor $80
        sta $1a62
        lda $1a59
        eor #$80
        sta $1a59
        bmi L1A58
        inx
        cpx #$0c
        bcc L1A55
L1A7F:
        ldx $1a84
        pla
        rts

        ; +$1284  $1a84  (1 byte)
        .byte $00
L1A85:
        jsr L1A89
        iny
L1A89:
        lda #$00
        sta $72
        lda #$0c
        sta $73
        ldx $11a0,y
        clc
L1A95:
        lda ($72),y
        pha
        txa
        sta ($72),y
        pla
        tax
        lda $72
        adc #$60
        sta $72
        bcc L1A95
        inc $73
        lda $73
        cmp #$12
        bcc L1A95
        txa
        sta $0c00,y
        rts

        .word noise_burst-1
        .word L1BEE-1
        .word L1BCE-1
        .word L1B4E-1
        .word falling_clicks-1
        .word L1B48-1
        .word rising_clicks-1
        .word pulse_train-1
        .word L1B42-1

; +$12c4  $1ac4
; A = even effect offset 0..16. The enabled path indexes the address
; minus one table at $1AB2. Dispatch pushes high then low for RTS.
play_effect:
        stx $69
        tax
        lsr a
        bcs L1AFF
        cpx #$12
        bcs L1AFF
        lda $1581
        beq L1AFF
        lda $1580
        beq L1AF0
        bit $175b
        bvs L1AF0
        lda $c036
        and #$1f
        pha
        sta $c036
        jsr L1AF0
        pla
        ora #$80
        sta $c036
        rts

L1AF0:
        php
        sei
        jsr dispatch_effect
        plp
        rts

; +$12f7  $1af7
dispatch_effect:
        lda $1ab3,x
        pha
        lda $1ab2,x
        pha
L1AFF:
        ldx $69
        rts

; +$1302  $1b02
dequeue_effect:
        lda $7d
        beq L1B18
        lda $79
        ldx #$01
L1B0A:
        ldy $79,x
        sty $78,x
        inx
        cpx #$04
        bcc L1B0A
        jsr play_effect
        dec $7d
L1B18:
        rts

; +$1319  $1b19
; Append A to the small pending sound queue. Drain one when full.
push_effect:
        ldx $7d
        beq L1B2D
        ldy $78,x
        bne L1B22
        dex
L1B22:
        cpx #$04
        bcc L1B2D
        pha
        jsr dequeue_effect
        pla
        ldx $7d
L1B2D:
        sta $79,x
        inc $7d
        rts

; +$1332  $1b32
; X is restored by dispatch. A sets the delay, Y counts speaker edges.
pulse_train:
        ldy #PULSE_EDGES
        lda #PULSE_DELAY
L1B36:
        pha
        jsr L1608
        bit speaker
        pla
        dey
        bne L1B36
        rts

L1B42:
        ldy #SHORT_EDGES
        lda #SHORT_DELAY
        bne L1B36
L1B48:
        ldx #$40
        ldy #$40
        bne L1B52
L1B4E:
        ldx #$e0
        ldy #$06
L1B52:
        stx $60
        stx $0a
        sty $61
        lda #$01
        sta $0b
L1B5C:
        lda $61
        sta $69
L1B60:
        ldx $0a
L1B62:
        dex
        bne L1B62
        bit speaker
        bit $c0e8
        ldx $0b
L1B6D:
        dex
        bne L1B6D
        bit speaker
        bit $c0e8
        dec $69
        bne L1B60
        dec $0a
        inc $0b
        lda $0b
        cmp #$1b
        bne L1B5C
L1B84:
        lda $61
        sta $69
L1B88:
        ldx $0a
L1B8A:
        dex
        bne L1B8A
        bit speaker
        bit $c0e8
        ldx $0b
L1B95:
        dex
        bne L1B95
        bit speaker
        bit $c0e8
        dec $69
        bne L1B88
        inc $0a
        dec $0b
        bne L1B84
        rts

; +$13a9  $1ba9
rising_clicks:
        lda #$fb
        sta $60
L1BAD:
        inx
        bne L1BAD
        bit speaker
        bit $c0e8
        dec $60
        ldx $60
        bne L1BAD
        rts

; +$13bd  $1bbd
falling_clicks:
        ldy #$a0
L1BBF:
        tya
        tax
L1BC1:
        dex
        bne L1BC1
        bit speaker
        bit $c0e8
        dey
        bne L1BBF
        rts

L1BCE:
        lda #$40
        sta $60
        lda #$e0
        sta $61
L1BD6:
        jsr random_byte
        ora $61
        tax
L1BDC:
        dex
        bne L1BDC
        bit speaker
        bit $c0e8
        dec $61
        lda $61
        cmp $60
        bcs L1BD6
        rts

L1BEE:
        lda #$e8
        ldx #$ff
        bne L1BF8

; +$13f4  $1bf4
noise_burst:
        lda #$00
        ldx #$08
L1BF8:
        stx $60
        sta $1c0e
        lda #$00
        sta $61
L1C01:
        jsr random_byte
        ora $61
        tax
L1C07:
        dex
        bne L1C07
        bit speaker
        bit $c0e8
        dec $60
        bne L1C01
        rts

; +$1415  $1c15
; Poll the buffered keyboard while waiting for the mouse-card tick.
; With no card installed the zero flag byte at $175F bypasses the wait.
wait_tick:
        jsr buffer_key
        lda $175f
        beq L1C29
        ldy $175d
L1C20:
        jsr buffer_key
        cpy $175d
        beq L1C20
        rts

L1C29:
        lda $175c
        beq L1C38
L1C2E:
        lda $c019
        bpl L1C2E
L1C33:
        lda $c019
        bmi L1C33
L1C38:
        rts

; +$1439  $1c39
; $00/$01 = center of 19 by 9 window into the expanded map at $6000.
; Build 38 half-tile indices in $81..$a6, then draw 16 rows at stride 96.
render_view:
        lda #$08
        sta $6b
        sec
        lda $00
        sbc #$09
        sta $6c
        sec
        lda $01
        sbc #$04
        sta $6d
L1C4B:
        lda #$10
        sta $69
        lda #$00
        sta $1ceb
        lda #$0c
        sta $1cec
        lda keyboard
        bpl L1C61
        jsr L1D69
L1C61:
        lda $6d
        cmp #$40
        bcs L1C84
        lsr a
        sta $73
        lda #$00
        ror a
        lsr $73
        ror a
        sta $72
        lda $73
        adc #$60
        sta $73
        ldx #$00
        ldy $6c
L1C7C:
        cpy #$40
        bcc L1C94
        lda #$00
        beq L1CB3
L1C84:
        ldx #$25
L1C86:
        lda #$01
        sta $81,x
        dex
        lda #$00
        sta $81,x
        dex
        bpl L1C86
        bmi L1CC1
L1C94:
        lda ($72),y
        and #$7e
        cmp #$20
        bcc L1CB3
        cmp #$59
        bcs L1CB3
        stx $6e
        sta $6f
        inc $1769
        ldx $1769
        lda mli_call,x
        and #$02
        adc $6f
        ldx $6e
L1CB3:
        sta $81,x
        inx
        clc
        adc #$01
        sta $81,x
        inx
        iny
        cpx #$26
        bcc L1C7C
L1CC1:
        lda $6d
        inc $6d
        cmp $01
        bne L1CD1
        ldy $1582
        sty $93
        iny
        sty $94
L1CD1:
        ldy $6b
        inc $6b
        clc
        lda $1200,y
        adc #$01
        sta $1cee
        lda $12c0,y
        eor $7f
        sta $1cef
        ldx #$25
L1CE8:
        ldy $81,x
        lda $0c00,y
        sta $2000,x
        dex
        bpl L1CE8
        clc
        lda $1ceb
        adc #$60
        sta $1ceb
        bcc L1D01
        inc $1cec
L1D01:
        dec $69
        bne L1CD1
        lda $6b
        cmp #$98
        bcs L1D0E
        jmp L1C4B

L1D0E:
        jsr L1637
        dec $1766
        bne L1D20
        lda #$02
        sta $1766
        ldy #$00
        jsr L1A85
L1D20:
        dec $1767
        bne L1D36
        lda #$03
        sta $1767
        ldx $0c69
        ldy $0cc9
        sty $0c69
        stx $0cc9
L1D36:
        dec $1768
        bne L1D4C
        lda #$02
        sta $1768
        ldx $0d2c
        ldy $0d8c
        sty $0d2c
        stx $0d8c
L1D4C:
        ldx $0cd9
        ldy $0d39
        sty $0cd9
        stx $0d39
        ldx $0cd8
        ldy $0d38
        sty $0cd8
        stx $0d38

; +$1564  $1d64
; Poll $C000. Space flushes queued keys. Up to four codes at $74..77
; with count $78. Reading $C010 acknowledges a latched key.
buffer_key:
        lda keyboard
        bpl L1D7E
L1D69:
        cmp #$a0
        bne L1D71
        ldx #$00
        stx $78
L1D71:
        ldx $78
        cpx #$04
        bcs L1D7E
        sta $74,x
        inc $78
        bit strobe
L1D7E:
        rts

L1D7F:
        ldy #$07
L1D81:
        jsr buffer_key
        lda $78
        bne L1D7E
        lda #$4f
        jsr L160B
        dey
        bne L1D81
        rts

; +$1591  $1d91
await_input:
        jsr try_key
        beq await_input
        rts

; +$1597  $1d97
try_key:
        jsr L1DD6
        jsr L1D7F
        lda $78
        bne L1DAD
        beq L1DCD

; +$15a3  $1da3
view_and_key:
        jsr L1DD6
        jsr render_view
        lda $78
        beq L1DCD
L1DAD:
        lda #$20
        jsr plot_character
        lda $74
        dec $78
        ldx #$01
        cmp #$ff
        bne L1DBE
        lda #$88
L1DBE:
        cmp #$e0
        bcc L1DC4
        eor #$20
L1DC4:
        ldy $74,x
        sty $73,x
        inx
        cpx #$04
        bcc L1DC4
L1DCD:
        ldx $1764
        ldy $1765
        and #$7f
        rts

L1DD6:
        stx $1764
        sty $1765
        jsr L1670
L1DDF:
        ldx $1ded
        dex
        cpx #$7c
        bcs L1DE9
        ldx #$7f
L1DE9:
        stx $1ded
        lda #$7c
        jsr plot_character

; +$15f1  $1df1
; Accumulate the 16-byte seed at $1E18 and update it in place.
; This page replaces the intro decompressor.
random_byte:
        clc
        lda $1e27
        ldx #$0e
L1DF7:
        adc $1e18,x
        sta $1e18,x
        dex
        bpl L1DF7

; +$1600  $1e00
rng_step:
        lda $1e27
        clc
        adc $1e18
        sta $1e18
        ldx #$0f
L1E0C:
        inc $1e18,x
        bne L1E14
        dex
        bpl L1E0C
L1E14:
        lda $1e18
        rts

        ; +$1618  $1e18  (488 bytes)
        .byte $64,$76,$85,$54,$f6,$5c,$76,$1f,$e7,$12,$a7,$6b,$93,$c4,$6e,$1b
        .byte $e7,$12,$a7,$6b,$93,$c4,$6e,$1b,$76,$1f,$e7,$12,$a7,$6b,$93,$c4
        .byte $6e,$1b,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .res 432,0
        .byte $00,$00,$00,$00,$00,$00,$00,$00
