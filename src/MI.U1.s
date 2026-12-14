; MI.U1 | ProDOS load $7000 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

reset_vector           = $03f2
init_display           = $1583
shutdown               = $1586
load_module            = $1589
scroll                 = $1598
flip_page              = $15ad
draw_glyph             = $15b0
random                 = $15b9
scan_key               = $15bc
wait_key               = $15bf
sound_now              = $15cb
queue_sound            = $15ce
delay                  = $15e9
continent              = $7e6f
continent_bits         = $7e70
world_x                = $7e73
world_y                = $7e74
spell                  = $7e79
weapon                 = $7e7a
vehicle                = $7e7c
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
charisma               = $7ece
wisdom                 = $7ed0
intelligence           = $7ed2
coins                  = $7ed4
race                   = $7ed6
profession             = $7ed8
food                   = $7ee5
location_id            = $7eed
load_file              = $b703
cache_path             = $b736
strobe                 = $c010
page_one               = $c054
page_two               = $c055
home                   = $fc58

.org $7000  ; stored +$0000

; +$0000  $7000
; On first load $8956 is the installer. Its last 103 bytes will be overlaid.
resident_entry:
        jmp install_resident

overlay_start = $8956

        .incbin "build/skull.bin"
        .incbin "build/vocabulary.bin"
        ; +$06a8  $76a8  (46 bytes)
        .byte $0a,$05,$04,$03,$02,$01,$04,$06,$08,$0a,$01,$02,$04,$06,$08,$02
        .byte $04,$06,$08,$09,$0a,$02,$02,$03,$03,$03,$04,$04,$04,$05,$05,$05
        .byte $06,$06,$06,$07,$07,$07,$08,$08,$08,$09,$09,$09,$0a,$0a
        .incbin "build/creatures.bin"
        ; +$086f  $786f  (168 bytes)
        .byte $1f, $14, $03, $02, $06, "$", $16, "5", $1e, $04, "*", $0f, "= ", $22, "6"
        .byte $15, "8", $1b, "8", $0f, "^V{ZHC]qSft"
        .byte "k\]xOdjH|v", $a1, $a9, $84, $a5, $b7, $bc
        .byte $8e,$a2,$ac,$99,$8b,$94,$a3,$a2,$87,$b0,$9b,$95,$b7,$83,$89,$df
        .byte $d4,$c3,$c2,$c6,$e4,$d6,$f5,$de,$c4,$ea,$cf,$fd,$e0,$e2,$f6,$d5
        .byte $f8,$db,$f8,$cf,$1e,$16,$3b,$1a,$08,$03,$31,$1d,$13,$26,$34,$2b
        .byte $1c,$1d,$38,$0f,$24,$2a,$08,$3c,$36,$1f,$14,$03,$02,$06,$24,$35
        .byte $16, $1e, $04, "*", $0f, "= ", $22, "6", $15, "8", $1b, "8", $0f, $1f, $14
        .byte $03, $02, $06, "$", $16, "5", $1e, $04, "*", $0f, "= ", $22, "6", $15, "8"
        .byte $1b,$38,$0f,$21,$29,$04,$25,$37,$3c,$0e,$22,$2c,$19,$0b,$14,$23
        .byte $22,$07,$30,$1b,$15,$37,$03,$09
        .incbin "build/places.bin"

; +$0dcc  $7dcc
; Carry clear from a successful load returns immediately. On error,
; X selects the disk to request. BIT absolute skips the alternate LDX.
check_game_disk:
        ldx #$00
        .byte $2c
check_player_disk:
        ldx #$01
        bcc L7DF8
        jsr print_inline
        .byte "}Put in the ", $00
        jsr print_indexed
        .word $7df9
        jsr print_inline
        .byte " Disk", $00
        jsr L87FA
        jsr scroll
        sec
L7DF8:
        rts

        ; +$0df9  $7df9  (12 bytes)
        .byte "Ultim", $e1, "Playe", $f2

; +$0e05  $7e05
select_first_page:
        lda $7f
        bne L7E0C
        jsr $158f
L7E0C:
        bit page_one
        lda #$00
        sta $7f
        sta $80
        rts

; +$0e16  $7e16
module_names:
        ; +$0e16  $7e16  (34 bytes)
        .byte "GEN",0,"OUT",0,"DNG",0,"TWN",0,"CAS",0,"SPA",0,"TM",0
        .byte 0,40,0,24,0
        .byte $00,$00

; +$0e38  $7e38
player_path:
        ; +$0e38  $7e38  (27 bytes)
        .byte "/U1.PLAYER/U1.VARS",0,$00,$00,$00,$00,$05,$50,$00,$00

; +$0e53  $7e53
; The byte index times two selects a word in each overlay. The first
; four codes are directions, then space, Ctrl-A and 20 letter commands.
command_keys:
        ; +$0e53  $7e53  (26 bytes)
        .byte $0b, $0a, $15, $08, " ", $01, "ABCDEFGHIK"
        .byte "NOQRSTUVXZ"

; +$0e6d  $7e6d
; Saved range $7E6D..$8036. The built-in Glinda record is overwritten
; by character generation or by GEN copying the 458 bytes read at $6000.
player_record:
        ; +$0e6d  $7e6d  (75 bytes)
        .byte $ca,$01,$00,$00,$ff,$ff,$20,$20,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
        .byte $01,$01,$01,$01,$01,$01,$01,$03,$03,$03,$00,$03,$03,$03,$03,$03
        .byte $03,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$ff,$ff,$ff,$ff,$00,$00,$01

; +$0eb8  $7eb8
player_name:
        ; +$0eb8  $7eb8  (383 bytes)
        .byte "Glinda", $00, $00, $00, $00, $00, $00, $00, $00, $84, $03
        .byte $5a,$00,$5a,$00,$0f,$00,$0f,$00,$32,$00,$0f,$00,$38,$08,$02,$00
        .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$95,$59,$00,$37
        .byte $02,$e8,$03,$e8,$03,$00,$ff,$ef,$be,$00,$00,$00,$00,$00,$00,$00
        .res 304,0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

; +$1037  $8037
next_inline:
        inc $8040
        bne L803F
        inc $8041
L803F:
        lda $0200
        rts

; +$1043  $8043
next_string_byte:
        lda $0200
        inc $8044
        bne L804E
        inc $8045
L804E:
        rts

; +$104f  $804f
print_hex:
        pha
        lsr a
        lsr a
        lsr a
        lsr a
        jsr print_nibble
        pla

; +$1058  $8058
print_nibble:
        and #$0f
        ora #$30
        cmp #$3a
        bcc emit_char
        adc #$06

; +$1062  $8062
emit_char:
        jsr draw_glyph
        inc $24
L8067:
        rts

; +$1068  $8068
; A = character. Ignore bit 7. $7c advances the line, $7d conditionally
; starts a new line and $7e always starts an indented line.
emit_control:
        and #$7f
        cmp #$7c
        bcc emit_char
        beq advance_line
        cmp #$7e
        beq L807E
        cmp #$7d
        bne L8067

; +$1078  $8078
fresh_line:
        lda $24
        cmp #$02
        bcc indent
L807E:
        jsr advance_line

; +$1081  $8081
indent:
        lda #$01
        sta $24
        rts

L8086:
        jsr scroll

; +$1089  $8089
advance_line:
        inc $25
        lda $25
        cmp $23
        bcc left_margin
        tya
        pha
        txa
        pha
        jsr $1592
        pla
        tax
        pla
        tay

; +$109c  $809c
left_margin:
        lda #$00
        sta $24
        rts

L80A1:
        inc $22
        dec $23
        inc $20
        dec $21
        dec $21
        lda $22
        sta $25
        bne left_margin

; +$10b1  $80b1
print_capitalized:
        sec
        ror $7e37
        ; BIT absolute consumes LDX immediate as its address on this path.
        .byte $2c

; +$10b6  $80b6
print_first:
        ldx #$00

; +$10b8  $80b8
; X = zero-based item. Consume one inline pointer. Skip X high-bit
; terminators, emit through the next terminator, honor $7f spacing.
print_indexed:
        pla
        sta $8040
        pla
        sta $8041
        jsr next_inline
        sta $8044
        jsr next_inline
        sta $8045
        lda $8041
        pha
        lda $8040
        pha
        txa
        beq L80E0
L80D7:
        jsr next_string_byte
        asl a
        bcc L80D7
        dex
        bne L80D7
L80E0:
        jsr next_string_byte
        cmp #$7f
        beq L810A
        pha
        bit $7e37
        bpl L8100
        and #$7f
        cmp #$7c
        bcs L8100
        cmp #$61
        bcc L80FD
        cmp #$7b
        bcs L80FD
        eor #$20
L80FD:
        sta $7e37
L8100:
        jsr emit_control
        pla
        bpl L80E0
        lsr $7e37
        rts

L810A:
        jsr next_string_byte
        clc
        adc $24
        sta $24
        jmp L80E0

; +$1115  $8115
; X/Y = column/row. Continue into print_inline.
print_at:
        stx $24
        sty $25

; +$1119  $8119
; Pop return address into the operand of next_inline. A zero byte ends
; the message. $7f consumes a column delta. Return after the terminator.
print_inline:
        pla
        sta $8040
        pla
        sta $8041
L8121:
        jsr next_inline
        beq L813B
        cmp #$7f
        beq L8130
        jsr emit_control
        jmp L8121

L8130:
        jsr next_inline
        clc
        adc $24
        sta $24
        jmp L8121

L813B:
        lda $8041
        pha
        lda $8040
        pha
        rts

; +$1144  $8144
repeat_char:
        jsr emit_char
        dex
        bne repeat_char
        rts

        jsr $159e
        jsr $159b

; +$1151  $8151
draw_frame:
        jsr $159e
        lda #$10
        jsr emit_char
        ldx #$26
        lda #$04
        jsr repeat_char
        lda #$12
        jsr draw_glyph
L8165:
        inc $25
        jsr left_margin
        lda #$0a
        jsr draw_glyph
        lda #$27
        sta $24
        lda #$08
        jsr draw_glyph
        jsr scan_key
        lda $25
        eor #$12
        bne L8165
        sta $24
        inc $25
        lda #$04
        jsr emit_char
        ldx #$26
        lda #$06
        jsr repeat_char
        lda #$04
        jsr draw_glyph
        lda #$1e
        sta $24
        lda #$02
        jsr draw_glyph
        lda #$0c
L81A1:
        inc $25
        jsr draw_glyph
        ldx $25
        cpx #$17
        bcc L81A1
        rts

; +$11ad  $81ad
; A:X = unsigned value. Shift through decimal-mode doubling into $62..64.
; Destroys A,X and the temporary multiplier. Returns with decimal off.
binary_to_bcd:
        stx $65
        sta $66
        ldx #$00
        stx $62
        stx $63
        stx $64
        stx $8206
        stx $8205
        inx
        stx $8204
        sed
L81C4:
        lsr $66
        ror $65
        bcc L81E0
        clc
        lda $62
        adc $8204
        sta $62
        lda $63
        adc $8205
        sta $63
        lda $64
        adc $8206
        sta $64
L81E0:
        clc
        lda $8204
        adc $8204
        sta $8204
        lda $8205
        adc $8205
        sta $8205
        lda $8206
        adc $8206
        sta $8206
        lda $65
        ora $66
        bne L81C4
        cld
        rts

        ; +$1204  $8204  (3 bytes)
        .byte $01,$00,$00

; +$1207  $8207
print_number:
        jsr binary_to_bcd
        inx
        bne L8213
L820D:
        tax
        lda #$00
        jsr binary_to_bcd
L8213:
        sta $8248
        jmp L8222

L8219:
        lda $62,x
        lsr a
        lsr a
        lsr a
        lsr a
        jsr L8231
L8222:
        txa
        bne L8228
        inc $8248
L8228:
        lda $62,x
        jsr L8231
        dex
        bpl L8219
L8230:
        rts

L8231:
        and #$0f
        bne L8242
        cmp $8248
        bne L8245
        lda $8249
        beq L8230
        jmp emit_char

L8242:
        sta $8248
L8245:
        jmp print_nibble

        ; +$1248  $8248  (2 bytes)
        .byte $00,$00

; +$124a  $824a
div_ten:
        ldy #$ff
        sec
L824D:
        iny
        sbc #$0a
        bcs L824D
        tya
        rts

; +$1254  $8254
random_below:
        sta $69
        jsr random
L8259:
        cmp $69
        bcc L8261
        sbc $69
        bcs L8259
L8261:
        cmp #$00
        sta $69
        rts

; +$1266  $8266
key_count:
        jsr scan_key
        lda $78
        rts

; +$126c  $826c
interruptible_pause:
        jsr clear_input
        ldy #$3d
L8271:
        jsr key_count
        bne L827C
        jsr delay
        dey
        bne L8271
L827C:
        rts

; +$127d  $827d
normalize_key:
        cmp #$0d
        beq L8296
        cmp #$5b
        beq L8296
        cmp #$2f
        beq L8299
        cmp #$27
        beq L829C
        cmp #$3b
        beq L829F
        cmp #$7f
        beq L829F
        rts

L8296:
        lda #$0b
        rts

L8299:
        lda #$0a
        rts

L829C:
        lda #$15
        rts

L829F:
        lda #$08
        rts

; +$12a2  $82a2
; A = key. On success X = doubled dispatch index and carry clear.
; Unknown keys print Huh? and return carry set.
command_index:
        jsr normalize_key
        ldx #$19
L82A7:
        cmp command_keys,x
        beq L82BC
        dex
        bpl L82A7
        jsr print_inline
        .byte "Huh?", $00
        jsr L840F
        sec
        rts

L82BC:
        txa
        pha
        cmp #$04
        bcs L82D8
        lda $7e52
        beq L82D8
        sta $82d4
        lda $7e51
        sta $82d3
        jsr print_indexed
        .word $75cb
        jmp L82DD

L82D8:
        jsr print_indexed
        .word $75cb
L82DD:
        pla
        asl a
        tax
        clc
        rts

; +$12e2  $82e2
advance_time:
        clc
        .byte $b0  ; BCS never branches after CLC, consumes SEC as displacement
advance_noisy:
        sec
        sty $7e4f
        sta $7e50
        bcc L82F2
        lda #$00
        jsr queue_sound
L82F2:
        sed
        sec
        lda $7ee4
        sbc $7e4f
        sta $7ee4
        bcs L8312
        lda food
        ora $7ee6
        beq L8312
        lda food
        bne L830F
        dec $7ee6
L830F:
        dec food
L8312:
        clc
        lda $7eda
        adc $7e50
        sta $7eda
        bcs L8320
        cld
        rts

L8320:
        sed
        sec
        ldx #$00
L8324:
        lda $7edb,x
        adc #$00
        sta $7edb,x
        inx
        bcs L8324
        cld
        rts

L8331:
        jsr save_window
        jsr $15a1
        jsr print_inline
        .byte "Hits |Food |Exp. |Coin ", $00
        jmp L8371

L8355:
        cmp #$01
        bcs L8363
        cpx #$64
        bcs L8363
        pha
        lda #$7f
        sta $7e
        pla
L8363:
        jsr print_number
        jsr L8086
        lda #$00
        sta $7e
        rts

; +$136e  $836e
refresh_stats:
        jsr save_window
L8371:
        jsr $15a1
        sta $8249
        lda #$24
        sta $20
        lda #$04
        sta $21
        lda $7ec7
        ldx hit_points
        jsr L8355
        lda $7ee6
        ldx food
        jsr L8355
        lda $7ee8
        ldx $7ee7
        jsr print_number
        jsr L8086
        lda $7ed5
        ldx coins
        jsr print_number
        jsr scroll

; +$13a9  $83a9
restore_window:
        ldx #$05
L83AB:
        lda $7e31,x
        sta $20,x
        dex
        bpl L83AB
        rts

; +$13b4  $83b4
save_window:
        ldx #$05
L83B6:
        lda $20,x
        sta $7e31,x
        dex
        bpl L83B6
        rts

; +$13bf  $83bf
print_spell:
        ldx spell
        jsr print_indexed
        .word $74d4
        rts

L83C8:
        lda $25
        asl a
        asl a
        asl a
        tax
        lda $1207,x
        adc $20
        sta $28
        lda $12c7,x
        eor $7f
        sta $29
        ldy $24
        beq L83EA
L83E0:
        dey
        lda ($28),y
        asl a
        bne L83EA
        dec $24
        bne L83E0
L83EA:
        rts

; +$13eb  $83eb
no_effect:
        jsr print_inline
        .byte "}Hmmmm... no effect?", $00
        lda #$08
        bne L8411

; +$1407  $8407
invalid_command:
        jsr L83C8
        lda #$3f
        jsr draw_glyph
L840F:
        lda #$10
L8411:
        jsr sound_now

; +$1414  $8414
clear_input:
        bit strobe
        lda #$00
        sta $7d
        sta $78
        rts

; +$141e  $841e
message_window:
        jsr save_window
        lda #$04
        sta $22
        sta $20
        lda #$10
        sta $23
        lda #$20
        sta $21
        jsr $159b
        jsr L807E
        lda #$06
        jsr $15d4
        jsr L845F
        ldx #$12
        ldy #$12
        stx $06
        sty $07
        ldx #$eb
        jsr $15da
        ldx $06
        ldy #$6d
        jsr $15da
        ldx #$12
        ldy $07
        jsr $15da
        ldx $06
        ldy #$12
        jsr $15da
L845F:
        lda $7f
        eor $80
        sta $7f
        rts

; +$1466  $8466
ready_item:
        pha
        lda #$07
        sta $24
        pla
        ldx #$03
L846E:
        cmp $848b,x
        beq L8476
        dex
        bne L846E
L8476:
        txa
        asl a
        tay
        lda $8490,y
        pha
        lda $848f,y
        pha
        jsr print_indexed
        .word $84c4
        jsr scroll
        inc $24
        rts

        ; +$148c  $848c  (11 bytes)
        .byte $53,$57,$41,$8a,$84,$96,$84,$a5,$84,$b4,$84
        lda spell
        jsr choose_item
        .byte $0a, $93, "~", $d4, "t"
        sta spell
        rts

        lda weapon
        jsr choose_item
        .byte $0f, $83, "~", $c8, "s"
        sta weapon
        rts

        lda $7e7b
        jsr choose_item
        .byte $05, "}~ u"
        sta $7e7b
        rts

        ; +$14c4  $84c4  (27 bytes)
        .byte "nothin", $e7, "spell", $ba, "wea"
        .byte "pon", $ba, "armour", $ba

; +$14df  $84df
choose_item:
        sta $6c
        pla
        sta $8040
        pla
        sta $8041
        jsr next_inline
        sta $85a1
        jsr next_inline
        sta $67
        jsr next_inline
        sta $68
        jsr next_inline
        sta $859d
        jsr next_inline
        sta $859e
        lda $8041
        pha
        lda $8040
        pha
        jsr save_window
        jsr $15a7
        ldx #$0e
        ldy #$00
        lda $80
        sta $7e4d
        sty $80
        jsr print_at
        .byte $0e, " Ready ", $18, $00
        jsr $159b
        ldy $85a1
        ldx #$01
L8533:
        lda ($67),y
        beq L8538
        inx
L8538:
        dey
        bne L8533
        stx $69
        sec
        lda #$14
        sbc $69
        lsr a
        sta $25
        lda #$61
        sta $8555
        ldy #$00
L854C:
        tya
        pha
        lda #$0d
        sta $24
        jsr print_inline
        .byte "a) ", $00
        pla
        jsr L8598
        tay
        inc $25
L8560:
        cpy $85a1
        bcs L856F
        inc $8555
        iny
        lda ($67),y
        bne L854C
        beq L8560
L856F:
        jsr restore_window
        lda $7e4d
        sta $80
        jsr flip_page
        jsr wait_key
        pha
        jsr L876C
        sec
        pla
        sbc #$41
        beq L8598
        bmi L8595
        cmp $85a1
        bcc L8590
        bne L8595
L8590:
        tay
        lda ($67),y
        bne L8597
L8595:
        ldy $6c
L8597:
        tya
L8598:
        tax
        pha
        jsr print_capitalized
        .word $0000
        pla
        rts

        ; +$15a1  $85a1  (1 byte)
        .byte $0a

; +$15a2  $85a2
inventory:
        jsr $15aa
        jsr save_window
        jsr $15a7
        jsr L80A1
        ldx #$0c
        ldy #$00
        sty $8249
        lda $80
        sta $7e4d
        sty $80
        jsr print_at
        .byte $0e, " Inventory ", $18, "||Player: ", $00
        jsr print_player
        jsr print_inline
        .byte "|A level ", $00
        ldx $7ee7
        lda $7ee8
        jsr binary_to_bcd
        lda $63
        lsr a
        lsr a
        lsr a
        lsr a
        clc
        adc #$01
        jsr L820D
        inc $24
        lda $7eb7
        beq L8609
        jsr print_inline
        .byte "fe", $00
L8609:
        jsr print_inline
        .byte "male ", $00
        ldx race
        jsr print_indexed
        .word $73af
        inc $24
        ldx profession
        jsr print_indexed
        .word $755d
        jsr L87A6
        dec $25
        ldx #$00
        stx $7e4e
L862E:
        stx $6c
        txa
        asl a
        tay
        ldx hit_points,y
        lda $7ec7,y
        bne L863F
        cpx #$00
        beq L8644
L863F:
        jsr L87BB
        .word $748e
L8644:
        ldx $6c
        inx
        cpx #$07
        bcc L862E
        ldx coins
        lda $7ed5
        jsr binary_to_bcd
        lda $62
        and #$0f
        beq L8676
        jsr L8772
        jsr print_inline
        .byte "Copper pence....", $00
        lda $62
        jsr print_nibble
L8676:
        lda $62
        lsr a
        lsr a
        lsr a
        lsr a
        beq L869A
        pha
        jsr L8772
        jsr print_inline
        .byte "Silver pieces...", $00
        pla
        jsr print_nibble
L869A:
        lda $63
        beq L86D7
        jsr L8772
        jsr print_inline
        .byte "Gold Crowns....", $00
        lda $63
        cmp #$10
        bcs L86D4
        lda #$2e
        jsr emit_char
        lda $63
        jsr print_nibble
        jmp L86D7

        ; +$16c7  $86c7  (13 bytes)
        .byte "Enemy vessel", $f3
L86D4:
        jsr print_hex
L86D7:
        lda $7eb6
        beq L86E5
        ldx #$00
        stx $6c
        jsr inventory_entry
        .word $86c7
L86E5:
        lda $7e7b
        sta $7e4e
        ldx #$01
L86ED:
        stx $6c
        lda $7e7d,x
        beq L86F9
        jsr inventory_entry
        .word $7520
L86F9:
        ldx $6c
        inx
        cpx #$06
        bcc L86ED
        lda vehicle
        sta $7e4e
        ldx #$01
L8708:
        stx $6c
        lda $7e9e,x
        beq L8714
        jsr inventory_entry
        .word $757c
L8714:
        ldx $6c
        inx
        cpx #$0b
        bcc L8708
        ldx #$00
        stx $7e4e
L8720:
        stx $6c
        lda $7e75,x
        beq L872C
        jsr inventory_entry
        .word $7687
L872C:
        ldx $6c
        inx
        cpx #$04
        bcc L8720
        lda weapon
        sta $7e4e
        ldx #$01
L873B:
        stx $6c
        lda $7e83,x
        beq L8747
        jsr inventory_entry
        .word $73c8
L8747:
        ldx $6c
        inx
        cpx #$10
        bcc L873B
        lda spell
        sta $7e4e
        ldx #$01
L8756:
        stx $6c
        lda $7e93,x
        beq L8762
        jsr inventory_entry
        .word $74d4
L8762:
        ldx $6c
        inx
        cpx #$0b
        bcc L8756
        jsr L87EC
L876C:
        jsr draw_frame
        jmp restore_window

L8772:
        ldx #$00
        stx $24
        ldy $25
        iny
        cpy #$12
        bcc L878B
        ldy $22
        lda #$12
        sta $21
        adc $20
        cmp #$26
        bcs L878E
        sta $20
L878B:
        sty $25
        rts

L878E:
        ldx #$0d
        ldy #$12
        jsr print_at
        .byte "more", $00
        jsr L87EC
        lda #$00
        sta $80
        inc $24
        jsr save_window
L87A6:
        lda #$05
        sta $22
        lsr a
        sta $20
        lda #$24
        sta $21
        lda #$13
        sta $23
        jmp $159b

; +$17b8  $87b8
inventory_entry:
        tax
        lda #$00
L87BB:
        pha
        txa
        pha
        jsr L8772
        lda #$03
        sta $24
        ldx #$09
        lda #$2e
        sta $8249
        jsr repeat_char
        pla
        tax
        pla
        jsr print_number
        jsr left_margin
        ldx $6c
        lda $7e4e
        beq L87E9
        cpx $7e4e
        bne L87E9
        lda #$1b
        jsr emit_char
L87E9:
        jmp print_capitalized

L87EC:
        lda $7e4d
        sta $80
        jsr flip_page
        jsr $158f
        jsr restore_window
L87FA:
        jsr print_inline
        .byte "}Press Space to continue: ", $00
        jsr clear_input
L881B:
        jsr wait_key
        cmp #$0d
        beq L882A
        cmp #$1b
        beq L882A
        cmp #$20
        bne L881B
L882A:
        jsr $1595
        inc $24
        dec $25
        jsr clear_input
        jmp save_window

; +$1837  $8837
print_player:
        ldx #$00
L8839:
        lda player_name,x
        beq L8844
        jsr emit_char
        inx
        bne L8839
L8844:
        rts

; +$1845  $8845
toggle_speed:
        lda $1580
        eor #$ff
        jsr $15e0
        sta $7e71
        bne L8868
L8852:
        jsr print_inline
        .byte " off", $00
        rts

; +$185b  $885b
toggle_sound:
        lda $1581
        eor #$ff
        sta $1581
        sta $7e72
        beq L8852
L8868:
        jsr print_inline
        .byte " on", $00
        rts

; +$1870  $8870
; Clear money, food and HP. The preincrementing load at $88D0 starts
; at $7003. Composite 94 rows of ten bytes onto the chosen HGR page.
player_death:
        jsr fresh_line
        jsr print_player
        jsr print_inline
        .byte ", thou art dead.", $00
        jsr $158f
        lda #$00
        sta coins
        sta $7ed5
        sta food
        sta $7ee6
        sta hit_points
        sta $7ec7
        ldy $80
        sty $7e4d
        sta $80
        jsr refresh_stats
        jsr $15aa
        lda #$02
        sta $88d1
        lda #$70
        sta $88d2
        ldx #$20
L88BA:
        lda $1200,x
        sta $26
        lda $12c0,x
        eor $7f
        sta $27
        ldy #$0f
L88C8:
        inc $88d1
        bne L88D0
        inc $88d2
L88D0:
        lda $7003
        bpl L88D7
        ora ($26),y
L88D7:
        sta ($26),y
        iny
        cpy #$19
        bcc L88C8
        inx
        cpx #$7e
        bcc L88BA
        lda #$02
        jsr queue_sound
        lda #$02
        jsr queue_sound
        lda $7e4d
        sta $80
        jsr flip_page
        jmp clear_input

; +$18f8  $88f8
death_to_outside:
        jsr player_death
        lda #$04

; +$18fd  $88fd
; A = byte offset in module_names. Throw away the caller stack.
; Zero or >=25 loads GEN. All other callers must supply a name boundary.
dispatch_overlay:
        ldx #$ff
        txs
        cmp #$19
        bcs load_menu
        tax
        bne select_module

; +$1907  $8907
load_menu:
        jsr load_file
        .byte "GEN", $00
        bcs load_menu
        jmp overlay_start

; +$1913  $8913
; Copy the chosen ASCIIZ name over GEN. Cache in /RAM when possible.
select_module:
        ldy #$00
L8915:
        lda module_names,x
        sta module_names,y
        inx
        iny
        asl a
        bne L8915

; +$1920  $8920
retry_module:
        jsr clear_input
        jsr cache_path
        .word module_names
        jsr load_module
        jsr check_game_disk
        bcs retry_module
        jsr select_first_page
        jsr L8331
        jsr draw_frame
        jsr restore_window
        jmp overlay_start

; +$193f  $893f
restore_reset:
        jsr shutdown
        lda $8954
        sta reset_vector
        lda $8955
        sta $03f3
        eor #$a5
        sta $03f4
        jmp $ff59

; +$1956  $8956
; Save reset vector, install restore_reset, load STUPH, clear HGR
; screen holes, then dispatch A=0. No installer survives this jump.
install_resident:
        sei
        ldx #$ff
        txs
        lda reset_vector
        sta $8954
        lda $03f3
        sta $8955
        lda #$3f
        sta reset_vector
        lda #$89
        sta $03f3
        eor #$a5
        sta $03f4
L8975:
        jsr load_file
        .byte "STUPH", $00
        bcs L8975
        lda #$00
        ldx #$40
L8984:
        stx $898e
        stx $8991
        ldy #$78
L898C:
        sta $4000,y
        sta $4080,y
        iny
        bpl L898C
        inx
        cpx #$60
        bcc L8984
        jsr $159e
        jsr home
        jsr init_display
        lda #$60
        sta $7f
        sta $80
        jsr flip_page
        jsr select_first_page
        bit page_two
        lda $1580
        jsr $15e0
        lda #$00
        jmp dispatch_overlay
