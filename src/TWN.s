; TWN | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

load_cached            = $158c
scroll                 = $1598
random                 = $15b9
wait_key               = $15bf
sound_now              = $15cb
play_queued            = $15d1
delay                  = $15e9
check_game_disk        = $7dcc
weapon                 = $7e7a
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
charisma               = $7ece
wisdom                 = $7ed0
intelligence           = $7ed2
coins                  = $7ed4
profession             = $7ed8
food                   = $7ee5
location_id            = $7eed
next_inline            = $8037
emit_char              = $8062
fresh_line             = $8078
indent                 = $8081
left_margin            = $809c
print_capitalized      = $80b1
print_indexed          = $80b8
print_at               = $8115
print_inline           = $8119
print_number           = $8207
key_count              = $8266
interruptible_pause    = $826c
normalize_key          = $827d
command_index          = $82a2
advance_noisy          = $82e4
refresh_stats          = $836e
restore_window         = $83a9
save_window            = $83b4
invalid_command        = $8407
clear_input            = $8414
message_window         = $841e
ready_item             = $8466
inventory              = $85a2
death_to_outside       = $88f8
cache_literal          = $b733

.org $8956  ; stored +$0000

; +$0000  $8956
; Reduce location_id modulo 21 and subtract 13. Skip the first two
; castle pointers. Load TCMAPS at $4000 and MAPCHARS at $B000.
overlay_entry:
        lda #$11
        sta $01
        lda #$13
        sta $00
        lda $7eb7
        beq L896E
        ldx #$05
L8965:
        lda $a967,x
        sta $a961,x
        dex
        bpl L8965
L896E:
        lda #$00
        sta $a933
        sta $7e52
        sta $a941
        lda location_id
L897C:
        cmp #$15
        bcc L8984
        sbc #$15
        bne L897C
L8984:
        sec
        sbc #$0d
        sta $9186
        pha
L898B:
        jsr cache_literal
        .byte "TCMAPS", $00
        lda #$40
        ldy #$00
        jsr load_cached
        jsr check_game_disk
        bcs L898B
L89A1:
        jsr cache_literal
        .byte "MAPCHARS", $00
        lda #$b0
        ldy #$00
        jsr load_cached
        jsr check_game_disk
        bcs L89A1
        pla
        asl a
        tax
        lda $4004,x
        sta $89cd
        lda $4005,x
        sta $89ce
        ldy #$03
        ldx #$00
L89CC:
        lda $ffff,x
        sta $b400,x
        dex
        bne L89CC
        inc $89ce
        inc $89d1
        dey
        bne L89CC
        jsr paint_town
        jmp L8A28

L89E4:
        jsr $1592
        lda #$0e
        jsr emit_char
L89EC:
        jsr refresh_stats
        jsr L8A1C
        bne L8A16
        lda #$00
        sta $a932
        jsr indent
        lda #$20
        jsr emit_char
        jsr L9F07
        jsr do_pass_8a56
        lda $a932
        bne L89E4
        lda #$17
        sta $25
        jsr indent
        jmp L89EC

L8A16:
        jsr command_index
        bcs L89E4
        rts

L8A1C:
        ldx #$80
L8A1E:
        jsr $15c2
        bne L8A26
        dex
        bne L8A1E
L8A26:
        tax
        rts

L8A28:
        lda hit_points
        ora $7ec7
        beq L8A38
        lda food
        ora $7ee6
        bne L8A3E
L8A38:
        jsr $1592
        jmp death_to_outside

L8A3E:
        jsr L89E4
        lda $8a56,x
        sta $8a4e
        lda $8a57,x
        sta $8a4f
        jsr $ffff  ; operand patched by the preceding table lookup
        jsr L9F07
        jmp L8A28

        .word do_north_8a56
        .word do_south_8a56
        .word do_east_8a56
        .word do_west_8a56
        .word do_pass_8a56
        .word $8845
        .word do_attack_8a56
        .word invalid_command
        .word do_cast_8a56
        .word do_drop_8a56
        .word invalid_command
        .word invalid_command
        .word do_get_8a56
        .word invalid_command
        .word do_inform_8a56
        .word invalid_command
        .word $885b
        .word invalid_command
        .word do_quit_8a56
        .word do_ready_8a56
        .word do_steal_8a56
        .word do_transact_8a56
        .word do_unlock_8a56
        .word invalid_command
        .word invalid_command
        .word do_stats_8a56

; +$0134  $8a8a
do_north_8a56:
        ldx #$00
        ldy #$ff
        bne L8AA0

; +$013a  $8a90
do_south_8a56:
        ldx #$00
        ldy #$01
        bne L8AA0

; +$0140  $8a96
do_east_8a56:
        ldx #$01
        ldy #$00
        beq L8AA0

; +$0146  $8a9c
do_west_8a56:
        ldx #$ff
        ldy #$00
L8AA0:
        txa
        clc
        adc $00
        sta $0c
        tax
        tya
        clc
        adc $01
        sta $0d
        tay
        jsr LA26F
        bcs L8AD8
        lda $0c
        cmp #$26
        bcs L8ABF
        lda $0d
        cmp #$12
        bcc L8AC2
L8ABF:
        jmp $88fb

L8AC2:
        lda #$0e
        jsr sound_now
        jsr indent
        jsr print_inline
        .byte "Blocked", $00
        jmp do_pass_8a56

L8AD8:
        ldx $00
        ldy $01
        lda #$20
        jsr LA257
        ldx $0c
        stx $00
        ldy $0d
        sty $01
        lda #$7b
        jsr LA257

; +$0198  $8aee
do_pass_8a56:
        ldy #$01
        lda #$10
        jsr advance_noisy
L8AF5:
        jsr play_queued
        bne L8AF5
        rts

; +$01a5  $8afb
do_attack_8a56:
        jsr print_inline
        .byte "with ", $00
        ldx weapon
        jsr print_indexed
        .word $7438
        ldx weapon
        cpx #$04
        beq L8B1B
        cpx #$08
        bcc L8B1E
        cpx #$0b
        bcs L8B1E
L8B1B:
        jmp invalid_command

L8B1E:
        jsr print_inline
        .byte ": ", $00
        jsr L8A1C
        beq L8B49
        jsr normalize_key
        ldx #$00
        ldy #$00
        cmp #$0b
        bne L8B37
        dey
        bne L8B56
L8B37:
        cmp #$0a
        bne L8B3E
        iny
        bne L8B56
L8B3E:
        cmp #$15
        bne L8B45
        inx
        bne L8B56
L8B45:
        cmp #$08
        beq L8B55
L8B49:
        jsr print_inline
        .byte "Nothing", $00
        rts

L8B55:
        dex
L8B56:
        stx $04
        sty $05
        jsr command_index
        jsr fresh_line
        ldx weapon
        lda $a991,x
        sta $a936
        lda $00
        sta $0c
        lda $01
        sta $0d
L8B71:
        lda $0c
        clc
        adc $04
        sta $0c
        tax
        lda $0d
        clc
        adc $05
        sta $0d
        tay
        jsr LA26F
        php
        cmp #$16
        bcc L8B99
        plp
        php
        bcs L8B99
        plp
        cmp #$30
        bcc L8B9F
        cmp #$36
        bcs L8B9F
        jmp L8BB0

L8B99:
        plp
        dec $a936
        bne L8B71
L8B9F:
        lda #$06
        jsr sound_now
        jsr print_inline
        .byte "Missed!", $00
        rts

L8BB0:
        sec
        sbc #$30
        sta $72
        ldx $72
        lda #$80
        clc
        adc agility
        sta $73
        jsr random
        cmp $73
        bcs L8B9F
        lda #$01
        sta $a933
        lda #$06
        jsr sound_now
        jsr print_inline
        .byte "Hit ", $00
        ldx $72
        jsr print_indexed
        .word $a942
        jsr print_inline
        .byte "! ", $00
        lda strength
        clc
        adc weapon
        adc weapon
        adc weapon
        sta $73
L8BF4:
        jsr random
        cmp #$00
        beq L8BF4
        cmp $73
        bcs L8BF4
        sta $73
        lda #$02
        jsr sound_now
        ldx $a937
        lda $b6dc,x
        sec
        sbc $73
        sta $b6dc,x
        lda $b6ec,x
        sbc #$00
        sta $b6ec,x
        bcc L8C32
        lda $73
        ldx #$00
        stx $8249
        jsr $820d
        jsr print_inline
        .byte " damage", $00
        rts

L8C32:
        lda #$ff
        sta $b6ac,x
        sta $b6bc,x
        sta $b6cc,x
        sta $b6ec,x
        jsr print_inline
        .byte "Killed!", $00
        lda $72
        cmp #$04
        bne L8C58
        lda #$01
        ldx #$00
        jmp L8C72

L8C58:
        cmp #$05
        bne L8C63
        lda #$02
        ldx #$00
        jmp L8C72

L8C63:
        cmp #$01
        bne L8C6E
        lda #$01
        ldx #$00
        jmp L8C72

L8C6E:
        lda #$0f
        ldx #$00
L8C72:
        clc
        adc $7ee7
        sta $7ee7
        txa
        adc $7ee8
        sta $7ee8
        lda $7ee7
        cmp #$0f
        lda $7ee8
        sbc #$27
        bcc L8C96
        lda #$0f
        sta $7ee7
        lda #$27
        sta $7ee8
L8C96:
        ldx $0c
        ldy $0d
        lda #$20
        jmp LA257

; +$0349  $8c9f
do_cast_8a56:
        jsr print_inline
        .byte "-- Hmmmm... no effect?", $00
        lda #$08
        jmp sound_now

; +$0368  $8cbe
do_drop_8a56:
        jsr print_inline
        .byte " Pence,Weapon,Armour: ", $00
        jsr L8A1C
        ldx #$06
        stx $24
        ldx #$03
L8CE1:
        cmp $8cfe,x
        beq L8CE9
        dex
        bne L8CE1
L8CE9:
        txa
        asl a
        tay
        lda $8d03,y
        pha
        lda $8d02,y
        pha
        jsr print_indexed
        .word $8e5e
        jsr scroll
        inc $24
        rts

        ; +$03a9  $8cff  (11 bytes)
        .byte $50,$57,$41,$fd,$8c,$09,$8d,$f9,$8d,$14,$8e
        jsr print_inline
        .byte "~How much? ", $00
        jsr LA2F9
        lda $aa69
        ora $aa6a
        bne L8D25
        rts

L8D25:
        lda coins
        cmp $aa69
        lda $7ed5
        sbc $aa6a
        bcs L8D53
        jsr print_inline
        .byte "~Thou hast not that much!", $00
        jmp $840f

L8D53:
        lda coins
        sec
        sbc $aa69
        sta coins
        lda $7ed5
        sbc $aa6a
        sta $7ed5
        ldx $00
        ldy $01
        jsr LA288
        cmp #$61
        beq L8D7A
        jsr print_inline
        .byte "~Ok!", $00
        rts

L8D7A:
        lda $aa69
        sta $72
        lda $aa6a
        lsr a
        sta $73
        ror $72
        lda $72
        clc
        adc $aa69
        sta $72
        lda $73
        adc $aa6a
        sta $73
        lda hit_points
        clc
        adc $72
        sta hit_points
        lda $7ec7
        adc $73
        sta $7ec7
        lda hit_points
        cmp #$0f
        lda $7ec7
        sbc #$27
        bcc L8DBD
        lda #$0f
        sta hit_points
        lda #$27
        sta $7ec7
L8DBD:
        jsr random
        cmp #$10
        bcc L8DD5
        jsr print_inline
        .byte "~Shazam!", $00
        lda #$0a
        jmp sound_now

L8DD5:
        jsr random
        and #$0f
        cmp #$08
        bcs L8DD5
        cmp #$03
        beq L8DD5
        tax
        inx
        inc $7e93,x
        jsr print_inline
        .byte "~Alakazot!", $00
        lda #$0a
        jmp sound_now

        jsr choose_goods
        .byte $0f, $83, "~", $c8, "s"
        bmi L8E12
        tax
        lda #$00
        sta $7e83,x
        cpx weapon
        bne L8E12
        sta weapon
L8E12:
        jmp paint_town

        jsr choose_goods
        .byte $05, "}~ u"
        bmi L8E12
        tax
        lda #$00
        sta $7e7d,x
        cpx $7e7b
        bne L8E12
        sta $7e7b
        jmp paint_town

L8E30:
        lda food
        cmp #$0f
        lda $7ee6
        sbc #$27
        bcc L8E46
        lda #$0f
        sta food
        lda #$27
        sta $7ee6
L8E46:
        rts

L8E47:
        lda coins
        cmp #$0f
        lda $7ed5
        sbc #$27
        bcc L8E5D
        lda #$0f
        sta coins
        lda #$27
        sta $7ed5
L8E5D:
        rts

        ; +$0508  $8e5e  (26 bytes)
        .byte "nothin", $e7, "penc", $e5, "weap"
        .byte "on", $ba, "armour", $ba

; +$0522  $8e78
; Five inline bytes supply a count and two little-endian pointers.
choose_goods:
        pla
        sta $8040
        pla
        sta $8041
        jsr next_inline
        sta $8f3e
        jsr next_inline
        sta $67
        jsr next_inline
        sta $68
        jsr next_inline
        sta $8f3a
        jsr next_inline
        sta $8f3b
        lda $8041
        pha
        lda $8040
        pha
        ldy $8f3e
        ldx #$00
L8EA9:
        lda ($67),y
        beq L8EAE
        inx
L8EAE:
        dey
        bne L8EA9
        stx $69
        cpx #$00
        bne L8EBC
        pla
        pla
        jmp L8F27

L8EBC:
        jsr save_window
        jsr $15a7
        ldx #$0f
        ldy #$00
        jsr print_at
        .byte $0e, " Drop ", $18, $00
        jsr $159b
        sec
        lda #$14
        sbc $69
        lsr a
        sta $25
        lda #$61
        sta $8eef
        ldy #$00
        beq L8EFA
L8EE6:
        tya
        pha
        lda #$0d
        sta $24
        jsr print_inline
        .byte "a) ", $00
        pla
        jsr L8F35
        tay
        inc $25
L8EFA:
        cpy $8f3e
        bcs L8F09
        inc $8eef
        iny
        lda ($67),y
        bne L8EE6
        beq L8EFA
L8F09:
        jsr restore_window
        jsr wait_key
        pha
        jsr $876c
        sec
        pla
        sbc #$41
        beq L8F27
        bmi L8F27
        cmp $8f3e
        bcc L8F22
        bne L8F27
L8F22:
        tay
        lda ($67),y
        bne L8F34
L8F27:
        ldy #$ff
        jsr print_inline
        .byte "none", $00
        tya
        tax
        rts

L8F34:
        tya
L8F35:
        tax
        pha
        jsr print_capitalized
        .word $0000
        pla
        rts

        ; +$05e8  $8f3e  (1 byte)
        .byte $0a

; +$05e9  $8f3f
do_get_8a56:
        jsr print_inline
        .byte " what", $00
        jmp invalid_command

; +$05f5  $8f4b
do_quit_8a56:
        lda #$12
        sta $24
        jsr print_inline
        .byte " is~only allowed outdoors!", $00
        jmp $840f

; +$061a  $8f70
do_ready_8a56:
        jsr L8A1C
        cmp #$53
        beq L8F80
        cmp #$57
        beq L8F80
        cmp #$41
        beq L8F80
        rts

L8F80:
        jsr ready_item
        jmp paint_town

; +$0630  $8f86
do_steal_8a56:
        ldx $00
        ldy $01
        jsr LA288
        cmp #$65
        beq L8FAD
        cmp #$67
        beq L8FAD
        cmp #$69
        beq L8FAD
        jsr print_inline
        .byte "~Nothing here", $00
        jmp invalid_command

L8FAD:
        sta $72
        jsr random
        cmp #$26
        bcc L8FC6
        ldy $a933
        bne L8FC6
        ldy profession
        cpy #$04
        beq L8FE9
        cmp #$4d
        bcs L8FE9
L8FC6:
        jsr print_inline
        .byte "~Oh no! Thou wert caught!", $00
        lda #$01
        sta $a933
        rts

L8FE9:
        jsr print_inline
        .byte "~Thou dost find~", $00
        lda $72
        cmp #$65
        bne L901B
L9003:
        jsr LA3A0
        lsr a
        lsr a
        lsr a
        and #$07
        beq L9003
        cmp #$06
        bcs L9003
        tax
        inc $7e7d,x
        jsr print_indexed
        .word $7520
        rts

L901B:
        cmp #$67
        bne L9057
L901F:
        jsr random
        and #$1f
        cmp #$02
        bcc L901F
        cmp #$1f
        bcs L901F
        pha
        ldx #$00
        stx $8249
        jsr $820d
        jsr print_inline
        .byte " bags of food!", $00
        pla
        clc
        adc food
        sta food
        bcc L9054
        inc $7ee6
L9054:
        jmp L8E30

L9057:
        jsr LA3AB
        lsr a
        and #$0f
        beq L9057
        cmp #$0c
        bcc L906E
        sta $72
        jsr random
        cmp #$30
        bcs L9057
        lda $72
L906E:
        pha
        lda #$61
        jsr emit_char
        pla
        pha
        cmp #$03
        beq L907E
        cmp #$08
        bne L9083
L907E:
        lda #$6e
        jsr emit_char
L9083:
        lda #$20
        jsr emit_char
        pla
        tax
        inc $7e83,x
        jsr print_indexed
        .word $73c8
        rts

; +$073d  $9093
do_transact_8a56:
        lda $a933
        beq L90B5
        jsr print_inline
        .byte "~None will talk to thee!", $00
        rts

L90B5:
        ldx $00
        ldy $01
        jsr LA288
        cmp #$64
        bcc L90D0
        cmp #$6d
        bcs L90D0
        sec
        sbc #$64
        tax
        lda $a9af,x
        sta $72
        jmp L90F0

L90D0:
        jsr print_inline
        .byte "~Thou art not by a counter!", $00
        rts

L90F0:
        jsr print_inline
        .byte "-Buy, Sell: ", $00
        jsr L8A1C
        ldx #$09
        stx $24
        cmp #$42
        beq L911E
        cmp #$53
        bne L9112
        jmp L913D

L9112:
        jsr print_inline
        .byte "-none", $00
        jmp scroll

L911E:
        jsr print_inline
        .byte "-Buy: ", $00
        jsr L915D
        lda $a9db,x
        sta $9138
        lda $a9dc,x
        sta $9139
        jsr $ffff  ; operand patched by the preceding table lookup
        jmp paint_town

L913D:
        jsr print_inline
        .byte "-Sell: ", $00
        jsr L915D
        lda $a9e7,x
        sta $9158
        lda $a9e8,x
        sta $9159
        jsr $ffff  ; operand patched by the preceding table lookup
        jmp paint_town

L915D:
        jsr scroll
        lda $72
        jsr message_window
        dec $21
        jsr L9175
        jsr $807e
        jsr $807e
        lda $72
        asl a
        tax
        rts

L9175:
        lda $72
        asl a
        tax
        lda $a9cf,x
        sta $918a
        lda $a9d0,x
        sta $918b
        ldx #$00
        jsr print_indexed
        .word $ffff
        rts

L918D:
        lda #$01
        sta $a93d
L9192:
        lda #$05
        sta $24
        lda #$61
        clc
        adc $a93d
        jsr emit_char
        jsr print_inline
        .byte ") ", $00
        ldx $a93d
        jsr print_indexed
        .word $7520
        lda #$17
        sta $24
        jsr print_inline
        .byte "- ", $00
        ldx $a93d
        jsr L9E94
        lda #$00
        sta $8249
        ldx $a939
        lda $a93a
        jsr print_number
        jsr $807e
        inc $a93d
        lda $a93d
        cmp #$06
        beq L91F2
        cmp #$04
        bcc L9192
        lda $7edb
        cmp #$d0
        lda $7edc
        sbc #$07
        lda $7edd
        sbc #$00
        lda $7ede
        sbc #$00
        bcs L9192
L91F2:
        jsr L9E24
        cmp #$42
        bcc L9208
        cmp #$45
        bcc L920B
        cmp #$47
        bcs L9208
        ldx $a93d
        cpx #$05
        bcs L920B
L9208:
        jmp L9239

L920B:
        sec
        sbc #$41
        sta $73
        tax
        jsr L9E94
        jsr L9E17
        bcc L9236
        ldx $73
        inc $7e7d,x
        jsr L9E01
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        ldx $73
        jsr print_indexed
        .word $7520
        jmp LA4FC

L9236:
        jsr L9E59
L9239:
        jsr $15a4
        lda #$0f
L923E:
        sta $24
        lda #$17
        sta $25
        jsr print_inline
        .byte "nothing", $00
        rts

L9250:
        jsr $15a4
        lda #$10
        bne L923E
L9257:
        ldx #$05
        lda intelligence
L925C:
        sec
        sbc #$14
        bcc L9265
        dex
        bne L925C
        inx
L9265:
        stx $aa6b
        txa
        clc
        adc #$30
        sta $928a
        jsr print_inline
        .byte "~ Packs of 10 food cost X pence~  each.  How many dost thou~"
        .byte $7f, $06, "wish to purchase?", $00
        jsr save_window
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        jsr LA2F9
        jsr restore_window
        lda $aa6a
        cmp #$1a
        bcc L92E0
        jmp L9239

L92E0:
        lda $aa69
        ora $aa6a
        bne L92EB
        jmp L9239

L92EB:
        ldx $aa6b
        lda #$00
        sta $72
        sta $73
L92F4:
        lda $72
        clc
        adc $aa69
        sta $72
        lda $73
        adc $aa6a
        sta $73
        dex
        bne L92F4
        asl $aa69
        rol $aa6a
        lda $aa6a
        pha
        lda $aa69
        pha
        asl $aa69
        rol $aa6a
        asl $aa69
        rol $aa6a
        pla
        clc
        adc $aa69
        sta $aa69
        pla
        adc $aa6a
        sta $aa6a
        lda coins
        cmp $72
        lda $7ed5
        sbc $73
        bcs L933E
        jmp L9236

L933E:
        lda coins
        sec
        sbc $72
        sta coins
        lda $7ed5
        sbc $73
        sta $7ed5
        lda food
        clc
        adc $aa69
        sta food
        lda $7ee6
        adc $aa6a
        sta $7ee6
        jsr L9E3B
        jsr $15a4
        lda #$17
        sta $25
        sta $24
        jsr $83c8
        jsr print_inline
        .byte " packs food", $00
        jmp L8E30

L9383:
        lda #$01
        sta $a93d
        lda #$07
        sta $25
        lda $7edb
        sta $72
        lda $7edc
        sta $73
        ldx #$00
        lda $7edd
        ora $7ede
        beq L93A5
        ldx #$04
        jmp L93B9

L93A5:
        lda $72
        sec
        sbc #$b8
        sta $72
        lda $73
        sbc #$0b
        sta $73
        bcc L93B9
        inx
        cpx #$04
        bcc L93A5
L93B9:
        lda $9186
        and #$01
        bne L93C1
        inx
L93C1:
        txa
        asl a
        asl a
        asl a
        asl a
        clc
        adc #$03
        sta $9466
        lda #$00
        adc #$aa
        sta $9467
L93D3:
        lda #$06
        sta $24
        ldx $a93d
        jsr L9465
        bne L93E2
        jmp L941A

L93E2:
        lda #$61
        clc
        adc $a93d
        jsr emit_char
        jsr print_inline
        .byte ") ", $00
        ldx $a93d
        jsr print_indexed
        .word $73c8
        lda #$17
        sta $24
        jsr print_inline
        .byte "- ", $00
        ldx $a93d
        jsr L9EA1
        lda #$00
        sta $8249
        ldx $a939
        lda $a93a
        jsr print_number
        jsr $807e
L941A:
        inc $a93d
        lda $a93d
        cmp #$10
        bcc L93D3
        jsr L9E24
        cmp #$42
        bcc L9438
        cmp #$51
        bcs L9438
        sec
        sbc #$41
        tax
        jsr L9465
        bne L943B
L9438:
        jmp L9239

L943B:
        stx $73
        jsr L9EA1
        jsr L9E17
        bcs L9448
        jmp L9236

L9448:
        ldx $73
        inc $7e83,x
        jsr L9E01
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        ldx $73
        jsr print_indexed
        .word $73c8
        jmp LA4FC

L9465:
        lda $ffff,x
        rts

L9469:
        lda #$01
        sta $a93d
        lda #$00
        sta $951c
        lda #$07
        sta $25
L9477:
        lda #$06
        sta $24
        lda $25
        cmp #$0f
        beq L94E2
        ldx $a93d
        lda $7e83,x
        bne L948C
        jmp L94E2

L948C:
        lda #$42
        clc
        adc $a93d
        sta $951c
        lda #$61
        clc
        adc $a93d
        jsr emit_char
        jsr print_inline
        .byte ") ", $00
        ldx $a93d
        jsr print_indexed
        .word $73c8
        lda #$17
        sta $24
        jsr print_inline
        .byte "- ", $00
        ldx $a93d
        lda charisma
        clc
        adc #$28
        sta $72
        lda $a9bf,x
        tax
        jsr L9ED3
        lda $a93a
        clc
        adc #$01
        sta $a939
        lda #$00
        sta $a93a
        sta $8249
        ldx $a939
        jsr print_number
        jsr $807e
L94E2:
        inc $a93d
        lda $a93d
        cmp #$10
        bcc L9477
        lda $951c
        bne L9514
        jsr print_inline
        .byte "~", $7f, $04, "Thou hast no weaponry!", $00
        jsr interruptible_pause
        jmp L9250

L9514:
        jsr L9E24
        cmp #$42
        bcc L9528
        cmp #$51
        bcs L9528
        sec
        sbc #$41
        tax
        lda $7e83,x
        bne L952B
L9528:
        jmp L9250

L952B:
        stx $73
        lda charisma
        clc
        adc #$28
        sta $72
        lda $a9bf,x
        tax
        jsr L9ED3
        lda $a93a
        clc
        adc #$01
        sta $a939
        lda #$00
        sta $a93a
        lda coins
        clc
        adc $a939
        sta coins
        lda $7ed5
        adc $a93a
        sta $7ed5
        jsr L8E47
        ldx $73
        dec $7e83,x
        bne L956C
        lda #$00
        sta weapon
L956C:
        jsr L9E4A
        jsr $15a4
        lda #$17
        sta $25
        lda #$10
        sta $24
        ldx $73
        jsr print_indexed
        .word $73c8
        jmp LA4FC

L9584:
        lda #$01
        sta $a93d
        lda $9186
        and #$01
        sta $73
L9590:
        lda #$06
        sta $24
        ldx $a93d
        cpx #$04
        beq L95AD
        cpx #$07
        bcc L95A6
        lda profession
        cmp #$03
        bne L95AD
L95A6:
        txa
        and #$01
        cmp $73
        bne L95B0
L95AD:
        jmp L95E8

L95B0:
        lda #$61
        clc
        adc $a93d
        jsr emit_char
        jsr print_inline
        .byte ") ", $00
        ldx $a93d
        jsr print_indexed
        .word $74d4
        lda #$17
        sta $24
        jsr print_inline
        .byte "- ", $00
        ldx $a93d
        jsr L9E84
        lda #$00
        sta $8249
        ldx $a939
        lda $a93a
        jsr print_number
        jsr $807e
L95E8:
        inc $a93d
        lda $a93d
        cmp #$0b
        bcc L9590
        jsr L9E24
        cmp #$42
        bcc L9607
        cmp #$4c
        bcs L9607
        sec
        sbc #$41
        tax
        and #$01
        cmp $73
        bne L960A
L9607:
        jmp L9239

L960A:
        stx $73
        jsr L9E84
        jsr L9E17
        bcs L9617
        jmp L9236

L9617:
        ldx $73
        cpx #$0a
        bne L963A
        lda $7ee8
        bne L962C
        lda $7ee7
        cmp #$0a
        bcs L962C
        jmp L9236

L962C:
        lda $7ee7
        sec
        sbc #$0a
        sta $7ee7
        bcs L963A
        dec $7ee8
L963A:
        inc $7e93,x
        jsr L9E01
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        ldx $73
        jsr print_indexed
        .word $74d4
        jmp LA4FC

L9655:
        lda coins
        ora $7ed5
        bne L96AB
        jsr print_inline
        .byte $7f, $07, "Thou art broke!~~", $7f, $03, "Come back when thou hast~", $7f, $05, "some money t"
        .byte "o spend.", $00
        jsr interruptible_pause
        jmp L9250

L96AB:
        dec coins
        lda coins
        cmp #$ff
        bne L96B8
        dec $7ed5
L96B8:
        jsr print_inline
        .byte "~", $7f, $02, "The tavern keeper sayeth:~~", $7f, $03, "Here, have a cold one!", $00
        jsr save_window
        jsr $15a4
        ldy #$17
        ldx #$0f
        jsr print_at
        .byte "ale", $00
        jsr restore_window
        jsr interruptible_pause
        jsr LA4E2
        lda #$08
        sta $25
        inc $a941
        lda $7ecc
        lsr a
        lsr a
        cmp $a941
        beq L971F
        bcs L9785
L971F:
        ldx #$01
        jsr LA3F6
        cmp #$02
        bcs L9785
        jsr print_inline
        .byte $7f, $03, "Thou hast been seduced!~~", $7f, $05, "After a long night,~", $7f, $07, "thou art "
        .byte "back.", $00
        lsr $7ed5
        ror coins
        dec wisdom
        lda wisdom
        cmp #$05
        bcs L9782
        lda #$05
        sta wisdom
L9782:
        jmp interruptible_pause

L9785:
        jsr random
        cmp #$4b
        bcs L978D
        rts

L978D:
        jsr print_inline
        .byte $7f, $06, "Thou had best know~", $00
        jsr random
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        asl a
        tax
        lda $a9f3,x
        sta $97bd
        lda $a9f4,x
        sta $97be
        jsr $ffff  ; operand patched by the preceding table lookup
        jmp interruptible_pause

L97C2:
        jsr print_inline
        .byte $7f, $05, "about space travel!~", $7f, $05, "Thou must destroy at~", $7f, $04, "least 20 enem"
        .byte "y vessels~", $7f, $06, "to become an ace!", $00
        rts

L9820:
        jsr print_inline
        .byte $7f, $05, "to watch the ", $00
        ldx #$05
        jsr print_indexed
        .word $a942
        lda #$2e
        jmp emit_char

L983F:
        jsr print_inline
        .byte " that the princess will give~ great reward to the one who~re"
        .byte "scues her, and an extra gift~", $7f, $05, "to an 8th level ace!", $00
        rts

L98B3:
        jsr print_inline
        .byte "  thou must go back in time.", $00
        rts

L98D4:
        jsr print_inline
        .byte $7f, $05, "thou should destroy~", $7f, $08, "the evil gem!", $00
        rts

L98FE:
        jsr print_inline
        .byte "  that many lakes and ponds~ have strong magical powers!", $00
        rts

L993B:
        jsr print_inline
        .byte $7f, $05, "this is a great game!", $00
        rts

L9957:
        jsr print_inline
        .byte "  that over 1000 years ago,~Mondain the Wizard created an~ e"
        .byte "vil gem.  With this gem, he~  is immortal and cannot be~", $7f, $0a, "de"
        .byte "feated.", $00
        jsr interruptible_pause
        jsr LA4E2
        lda #$08
        sta $25
        jsr print_inline
        .byte "The quest of --Ultima-- is to~ traverse the lands in search~"
        .byte $7f, $03, "of a time machine.  Upon~ finding such a device, thou~shou"
        .byte "ld go back in time to the~ days before Mondain created~the e"
        .byte "vil gem and destroy him.", $00
        jmp interruptible_pause

L9AB7:
        lda #$00
        sta $a93e
        sta $a93f
        sta $a940
        ldx #$06
L9AC4:
        sta $aa6b,x
        dex
        bpl L9AC4
        ldx #$03
L9ACC:
        lda $7eb1,x
        bne L9AD4
        inc $a93e
L9AD4:
        cmp #$01
        bne L9ADB
        inc $a93f
L9ADB:
        cmp #$02
        bne L9AE2
        inc $a940
L9AE2:
        dex
        bpl L9ACC
        lda $a93f
        ora $a940
        ora $a93e
        bne L9B0E
        jsr print_inline
        .byte $7f, $06, "Closed for the day", $00
        jsr interruptible_pause
        jmp L9239

L9B0E:
        lda $a93f
        ora $a940
        beq L9B46
        jsr print_inline
        .byte $7f, $07, "a) Horse   - ", $00
        ldx #$01
        jsr L9C44
        jsr print_inline
        .byte $7f, $07, "b) Cart    - ", $00
        ldx #$02
        jsr L9C44
L9B46:
        lda $a93e
        beq L9B7B
        jsr print_inline
        .byte $7f, $07, "c) Raft    - ", $00
        ldx #$03
        jsr L9C44
        jsr print_inline
        .byte $7f, $07, "d) Frigate - ", $00
        ldx #$04
        jsr L9C44
L9B7B:
        lda $a93f
        beq L9BCB
        lda $7edb
        cmp #$b8
        lda $7edc
        sbc #$0b
        lda $7edd
        sbc #$00
        lda $7ede
        sbc #$00
        bcc L9BCB
        jsr print_inline
        .byte $7f, $07, "e) Air Car - ", $00
        ldx #$05
        jsr L9C44
        lda $7ea4
        bne L9BCB
        jsr print_inline
        .byte $7f, $07, "f) Shuttle - ", $00
        ldx #$06
        jsr L9C44
L9BCB:
        jsr L9E24
        cmp #$41
        bcc L9BDF
        cmp #$47
        bcs L9BDF
        sec
        sbc #$40
        tax
        lda $aa6b,x
        bne L9BE2
L9BDF:
        jmp L9239

L9BE2:
        stx $73
        jsr L9EBF
        jsr L9E17
        bcs L9BEF
        jmp L9236

L9BEF:
        ldx $73
        inc $7e9e,x
        cpx #$06
        bne L9C08
        lda #$e8
        sta $7ee9
        sta $7eeb
        lda #$03
        sta $7eea
        sta $7eec
L9C08:
        lda $a9b8,x
        ldy #$03
L9C0D:
        cmp $7eb1,y
        beq L9C25
        cpx #$03
        bcs L9C21
        sta $72
        lda $7eb1,y
        cmp #$02
        beq L9C25
        lda $72
L9C21:
        dey
        bpl L9C0D
        iny
L9C25:
        txa
        clc
        adc #$08
        sta $7eb1,y
        jsr L9E01
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        ldx $73
        jsr print_indexed
        .word $757c
        jmp LA4FC

L9C44:
        inc $aa6b,x
        jsr L9EBF
        lda #$00
        sta $8249
        ldx $a939
        lda $a93a
        jsr print_number
        jmp $807e

L9C5B:
        lda #$01
        sta $a93d
        lda #$00
        sta $aa6b
L9C65:
        lda #$05
        sta $24
        ldx $a93d
        lda $7e7d,x
        beq L9CB3
        inc $aa6b
        lda #$61
        clc
        adc $a93d
        jsr emit_char
        jsr print_inline
        .byte ") ", $00
        ldx $a93d
        jsr print_indexed
        .word $7520
        lda #$17
        sta $24
        jsr print_inline
        .byte "- ", $00
        ldx $a93d
        lda charisma
        lsr a
        lsr a
        sta $72
        jsr L9ED3
        lda #$00
        sta $8249
        ldx $a939
        lda $a93a
        jsr print_number
        jsr $807e
L9CB3:
        inc $a93d
        lda $a93d
        cmp #$06
        bcc L9C65
        lda $aa6b
        bne L9CEA
        jsr print_inline
        .byte "~ Thou hast no armour to sell!", $00
        jsr interruptible_pause
        jmp L9250

L9CEA:
        jsr save_window
        jsr $15a4
        lda #$17
        sta $25
        lda #$10
        sta $24
        jsr wait_key
        pha
        jsr restore_window
        pla
        cmp #$42
        bcc L9D08
        cmp #$47
        bcc L9D0B
L9D08:
        jmp L9250

L9D0B:
        sec
        sbc #$41
        sta $73
        tax
        lda $7e7d,x
        beq L9D08
        ldx $73
        lda charisma
        lsr a
        lsr a
        sta $72
        jsr L9ED3
        ldx $73
        dec $7e7d,x
        bne L9D2E
        lda #$00
        sta $7e7b
L9D2E:
        lda coins
        clc
        adc $a939
        sta coins
        lda $7ed5
        adc $a93a
        sta $7ed5
        jsr L8E47
        jsr L9E4A
        jsr $15a4
        lda #$17
        sta $25
        lda #$10
        sta $24
        ldx $73
        jsr print_indexed
        .word $7520
        jmp LA4FC

L9D5C:
        jsr print_inline
        .byte "~", $7f, $04, "Used food?  No thanks!", $00
        jsr interruptible_pause
        jmp L9250

L9D7F:
        jsr print_inline
        .byte "~", $7f, $03, "Sorry, we don't deal in~", $7f, $09, "used stuff.", $00
        jsr interruptible_pause
        jmp L9250

L9DB1:
        jsr print_inline
        .byte "~", $7f, $05, "We don't buy spells!", $00
        jsr interruptible_pause
        jmp L9250

L9DD2:
        jsr print_inline
        .byte "~", $7f, $03, "We have plenty of booze~", $7f, $0a, "already!", $00
        jsr interruptible_pause
        jmp L9250

L9E01:
        lda coins
        sec
        sbc $a939
        sta coins
        lda $7ed5
        sbc $a93a
        sta $7ed5
        jmp L9E3B

L9E17:
        lda coins
        cmp $a939
        lda $7ed5
        sbc $a93a
        rts

L9E24:
        jsr save_window
        jsr $15a4
        lda #$17
        sta $25
        lda #$0f
        sta $24
        jsr wait_key
        pha
        jsr restore_window
        pla
        rts

L9E3B:
        jsr LA4E2
        jsr print_inline
        .byte $7f, $0b, "Sold!", $00
        rts

L9E4A:
        jsr LA4E2
        jsr print_inline
        .byte $7f, $0b, "Done!", $00
        rts

L9E59:
        jsr LA4E2
        jsr print_inline
        .byte "  Thou canst not afford it!   ", $00
        jsr $840f
        jmp LA4FC

L9E84:
        lda #$c8
        sec
        sbc wisdom
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        sta $72
        jmp L9ED3

L9E94:
        lda #$c8
        sec
        sbc intelligence
        lsr a
        lsr a
        sta $72
        jmp L9ED3

L9EA1:
        lda #$ff
        sec
        sbc intelligence
        sta $72
        lda $a9bf,x
        tax
        jsr L9ED3
        lda $a93a
        clc
        adc #$05
        sta $a939
        lda #$00
        sta $a93a
        rts

L9EBF:
        lda #$c8
        sec
        sbc intelligence
        ldy #$00
L9EC7:
        iny
        sec
        sbc #$05
        bcs L9EC7
        sty $72
        lda $a9bf,x
        tax
L9ED3:
        lda #$00
        sta $a939
        sta $a93a
L9EDB:
        dex
        cpx #$ff
        beq L9EF4
        lda $a939
        clc
        adc $72
        sta $a939
        lda $a93a
        adc #$00
        sta $a93a
        jmp L9EDB

L9EF4:
        rts

; +$159f  $9ef5
do_unlock_8a56:
        jsr print_inline
        .byte " what", $00
        jmp invalid_command

; +$15ab  $9f01
do_stats_8a56:
        jsr inventory
        jmp paint_town

L9F07:
        lda $a933
        bne L9F0F
        jmp LA07E

L9F0F:
        ldx #$0f
        stx $a934
L9F14:
        ldx $a934
        lda $b6ac,x
        cmp #$03
        beq L9F21
        jmp L9FD1

L9F21:
        jsr LA3F6
        cmp #$02
        bcs L9F2B
        jmp L9FDB

L9F2B:
        cmp #$09
        bcc L9F32
        jmp L9FD1

L9F32:
        ldy #$00
        ldx $a934
        lda $00
        cmp $b6bc,x
        beq L9F44
        bmi L9F43
        iny
        bne L9F44
L9F43:
        dey
L9F44:
        sty $04
        ldy #$00
        lda $01
        cmp $b6cc,x
        beq L9F55
        bmi L9F54
        iny
        bne L9F55
L9F54:
        dey
L9F55:
        sty $05
        lda $b6cc,x
        clc
        adc $05
        sta $0d
        lda $b6bc,x
        clc
        adc $04
        sta $0c
        jsr random
        ora #$01
        sta $9fda
L9F6F:
        lda $9fda
        bmi L9F8D
        ldx $a934
        lda $b6bc,x
        tax
        ldy $0d
        jsr LA26F
        bcc L9FC5
        ldx $a934
        lda $b6bc,x
        sta $0c
        jmp L9FA2

L9F8D:
        ldx $a934
        ldy $b6cc,x
        ldx $0c
        jsr LA26F
        bcc L9FC5
        ldx $a934
        ldy $b6cc,x
        sty $0d
L9FA2:
        ldx $a934
        ldy $b6cc,x
        lda $b6bc,x
        tax
        lda #$20
        jsr LA257
        ldx $a934
        lda $0d
        sta $b6cc,x
        tay
        lda $0c
        sta $b6bc,x
        tax
        lda #$2f
        jsr LA257
L9FC5:
        lda $9fda
        eor #$ff
        sta $9fda
        and #$01
        beq L9F6F
L9FD1:
        dec $a934
        bmi L9FD9
        jmp L9F14

L9FD9:
        rts

        ; +$1684  $9fda  (1 byte)
        .byte $00
L9FDB:
        jsr $15a4
        lda #$17
        sta $25
        jsr print_inline
        .byte "~Attacked by guard!~", $00
        lda #$04
        jsr sound_now
        lda $7ecc
        lsr a
        sta $72
        lda $7e7b
        asl a
        asl a
        asl a
        clc
        adc $72
        adc #$38
        sta $72
        sta $a932
        jsr random
        cmp $72
        bcs LA02A
        jsr print_inline
        .byte "Missed!", $00
        jmp L9FD1

LA02A:
        lda $7ec7
        asl a
        clc
        adc #$0f
        sta $72
LA033:
        jsr random
        cmp #$00
        beq LA033
        cmp $72
        bcs LA033
        sta $73
        jsr print_inline
        .byte "Hit... ", $00
        ldx #$00
        stx $8249
        lda $73
        jsr $820d
        jsr print_inline
        .byte " damage", $00
        lda #$02
        jsr sound_now
        lda hit_points
        sec
        sbc $73
        sta hit_points
        lda $7ec7
        sbc #$00
        sta $7ec7
        bcs LA07B
        jmp L8A38

LA07B:
        jmp L9FD1

LA07E:
        ldy #$0f
        sty $a934
LA083:
        lda $b6ac,y
        cmp #$04
        bne LA090
        jsr LA0A0
        jmp LA097

LA090:
        cmp #$05
        bne LA097
        jsr LA15B
LA097:
        dec $a934
        ldy $a934
        bpl LA083
        rts

LA0A0:
        jsr LA2E6
        ldx $0c
        ldy $0d
        jsr LA26F
        bcc LA0AF
        jmp LA138

LA0AF:
        cmp #$2f
        beq LA0EB
        jsr random
        cmp #$28
        bcs LA0EA
        lda #$17
        sta $25
        inc $a932
        jsr print_inline
        .byte "~Iolo the Bard sings:~Ho eyoh he hum!", $00
LA0EA:
        rts

LA0EB:
        lda #$00
        sta $72
        ldx #$0f
LA0F1:
        lda $7e83,x
        beq LA100
        cpx weapon
        beq LA100
        dec $7e83,x
        inc $72
LA100:
        dex
        bne LA0F1
        lda #$80
        clc
        adc wisdom
        sta $73
        jsr random
        cmp $72
        bcs LA137
        lda $72
        beq LA137
        lda #$17
        sta $25
        inc $a932
        jsr print_inline
        .byte "~Iolo stole something!", $00
LA137:
        rts

LA138:
        ldy $a934
        ldx $b6bc,y
        lda $b6cc,y
        tay
        lda #$20
        jsr LA257
        ldy $a934
        lda $0c
        sta $b6bc,y
        tax
        lda $0d
        sta $b6cc,y
        tay
        lda #$5c
        jmp LA257

LA15B:
        jsr LA2E6
        ldx $0c
        ldy $0d
        jsr LA26F
        bcs LA168
        rts

LA168:
        cmp #$6d
        bne LA16D
        rts

LA16D:
        ldy $a934
        ldx $b6bc,y
        lda $b6cc,y
        tay
        lda #$20
        jsr LA257
        ldy $a934
        lda $0c
        sta $b6bc,y
        tax
        lda $0d
        sta $b6cc,y
        tay
        lda #$5f
        jmp LA257

; +$183a  $a190
do_inform_8a56:
        ldx #$00
        ldy #$17
        jsr print_at
        .byte "~the city of ", $00
        ldx location_id
        jsr print_indexed
        .word $7917
        rts

; +$1858  $a1ae
; Emit 18 lines of 38 map characters from $B400. Advance the absolute
; load operand and exchange fonts again before returning to normal text.
paint_town:
        lda #$01
        sta $25
        jsr $15a7
        jsr swap_font
        lda #$00
        sta $a1c6
        lda #$b4
        sta $a1c7
LA1C2:
        jsr left_margin
LA1C5:
        lda $b400
        jsr emit_char
        inc $a1c6
        bne LA1D3
        inc $a1c7
LA1D3:
        lda $24
        cmp #$26
        bne LA1C5
        inc $25
        lda $25
        cmp #$13
        bne LA1C2
        jsr swap_font
        jmp LA221

; +$1891  $a1e7
; Exchange all four 256-byte pages with the resident character set.
swap_font:
        ldx #$00
LA1E9:
        lda $b000,x
        ldy $0800,x
        sta $0800,x
        tya
        sta $b000,x
        lda $b100,x
        ldy $0900,x
        sta $0900,x
        tya
        sta $b100,x
        lda $b200,x
        ldy $0a00,x
        sta $0a00,x
        tya
        sta $b200,x
        lda $b300,x
        ldy $0b00,x
        sta $0b00,x
        tya
        sta $b300,x
        dex
        bne LA1E9
        rts

LA221:
        jsr $15a7
        lda $00
        sta $24
        lda $01
        sta $25
        inc $25
        lda #$7b
        jsr emit_char
        ldy #$0f
LA235:
        lda $b6bc,y
        sta $24
        lda $b6cc,y
        sta $25
        inc $25
        lda $b6ac,y
        bmi LA251
        sty $72
        tax
        lda $a9a1,x
        jsr emit_char
        ldy $72
LA251:
        dey
        bpl LA235
        jmp $15a4

LA257:
        stx $72
        sty $73
        pha
        jsr $15a7
        pla
        ldx $72
        ldy $73
        stx $24
        iny
        sty $25
        jsr emit_char
        jmp $15a4

LA26F:
        jsr LA288
        bcs LA275
        rts

LA275:
        lda $00
        cmp $72
        bne LA285
        lda $01
        cmp $73
        bne LA285
        lda #$2f
        clc
        rts

LA285:
        tya
        sec
        rts

LA288:
        cpx #$26
        bcc LA290
LA28C:
        lda #$60
        clc
        rts

LA290:
        cpy #$12
        bcs LA28C
        lda $a96d,y
        clc
        adc #$00
        sta $a2a6
        lda $a97f,y
        adc #$b4
        sta $a2a7
        lda $ffff,x
        cmp #$60
        bcs LA2AD
        rts

LA2AD:
        stx $72
        sty $73
        ldx #$0f
        tay
LA2B4:
        lda $b6bc,x
        cmp $72
        bne LA2CC
        lda $b6cc,x
        cmp $73
        bne LA2CC
        stx $a937
        lda $b6ac,x
        clc
        adc #$30
        rts

LA2CC:
        dex
        bpl LA2B4
        tya
        sec
        rts

LA2D2:
        jsr random
        cmp #$55
        bcs LA2DC
        lda #$ff
        rts

LA2DC:
        cmp #$aa
        bcs LA2E3
        lda #$00
        rts

LA2E3:
        lda #$01
        rts

LA2E6:
        jsr LA2D2
        clc
        adc $b6bc,y
        sta $0c
        jsr LA2D2
        clc
        adc $b6cc,y
        sta $0d
        rts

LA2F9:
        lda #$00
        sta $aa69
        sta $aa6a
        sta $aa67
        sta $aa68
        sta $a935
LA30A:
        jsr $15c2
        beq LA30A
        cmp #$0d
        bne LA31E
        lda $a935
        bne LA31D
        jsr print_inline
        .byte "0", $00
LA31D:
        rts

LA31E:
        cmp #$08
        beq LA326
        cmp #$7f
        bne LA33E
LA326:
        lda $a935
        beq LA30A
        dec $a935
        ldx #$05
LA330:
        lda $aa63,x
        sta $aa65,x
        dex
        bpl LA330
        dec $24
        jmp LA30A

LA33E:
        cmp #$30
        bcc LA30A
        cmp #$3a
        bcs LA30A
        pha
        jsr emit_char
        pla
        sec
        sbc #$30
        pha
        ldx #$00
LA351:
        lda $aa65,x
        sta $aa63,x
        inx
        cpx #$06
        bne LA351
        asl $aa69
        rol $aa6a
        lda $aa6a
        pha
        lda $aa69
        pha
        asl $aa69
        rol $aa6a
        asl $aa69
        rol $aa6a
        pla
        clc
        adc $aa69
        sta $aa69
        pla
        adc $aa6a
        sta $aa6a
        pla
        clc
        adc $aa69
        sta $aa69
        bcc LA392
        inc $aa6a
LA392:
        inc $a935
        lda $a935
        cmp #$04
        bcs LA39F
        jmp LA30A

LA39F:
        rts

LA3A0:
        jsr random
LA3A3:
        sta $72
        sta $a938
        jmp LA3BB

LA3AB:
        jsr random
        pha
        jsr LA3A3
        sta $72
        pla
        sta $a938
        jmp LA3BB

LA3BB:
        lda #$00
        sta $73
        sta $a939
        sta $a93a
        ldx #$07
LA3C7:
        lda $a938
        and #$01
        bne LA3DF
        lda $a939
        clc
        adc $72
        sta $a939
        lda $a93a
        adc $73
        sta $a93a
LA3DF:
        lsr $a938
        asl $72
        rol $73
        dex
        bne LA3C7
        lda $a93a
        rts

        ; +$1a97  $a3ed  (9 bytes)
        .byte $20,$a4,$15,$20,$92,$15,$4c,$fa,$87
LA3F6:
        stx $a92d
        lda $b6bc,x
        cmp #$ff
        beq LA478
        lda $00
        cmp #$ff
        beq LA478
        sec
        sbc $b6bc,x
        bcs LA415
        sta $a93c
        sec
        lda #$00
        sbc $a93c
LA415:
        ldy #$00
        sty $a92e
        sty $a92f
        tay
        tax
        inx
LA420:
        dex
        beq LA432
        tya
        clc
        adc $a92e
        sta $a92e
        bcc LA420
        inc $a92f
        bcs LA420
LA432:
        ldx $a92d
        lda $01
        sec
        sbc $b6cc,x
        bcs LA446
        sta $a93c
        sec
        lda #$00
        sbc $a93c
LA446:
        ldy #$00
        sty $a930
        sty $a931
        tay
        tax
        inx
LA451:
        dex
        beq LA463
        tya
        clc
        adc $a930
        sta $a930
        bcc LA451
        inc $a931
        bcs LA451
LA463:
        clc
        lda $a930
        adc $a92e
        sta $a92e
        lda $a931
        adc $a92f
        sta $a92f
        bcc LA47E
LA478:
        lda #$ff
        sta $a92e
        rts

LA47E:
        ldy #$01
        sty $a930
        dey
        sty $a931
LA487:
        sec
        lda $a92e
        tax
        sbc $a930
        sta $a92e
        lda $a92f
        sbc $a931
        sta $a92f
        bcc LA4AD
        iny
        lda $a930
        adc #$01
        sta $a930
        bcc LA487
        inc $a931
        bcs LA487
LA4AD:
        sty $a92e
        stx $a92f
        tya
        rts

; +$1b5f  $a4b5
add_3000_capped:
        clc
        adc #$b8
        sta $72
        txa
        adc #$0b
        sta $73
        lda $72
        cmp #$0f
        lda $73
        sbc #$27
        bcc LA4CE
        lda #$0f
        ldx #$27
        rts

LA4CE:
        lda $72
        ldx $73
        rts

        lda #$ff
        jsr delay
        lda #$ff
        jsr delay
        lda #$ff
        jmp delay

LA4E2:
        lda #$06
        sta $25
        jsr indent
LA4E9:
        jsr print_inline
        .byte "~", $00
        jsr scroll
        lda $25
        cmp #$0e
        bne LA4E9
        lda #$0a
        sta $25
        rts

LA4FC:
        jsr clear_input
        ldy #$18
LA501:
        jsr key_count
        bne LA50C
        jsr delay
        dey
        bne LA501
LA50C:
        jmp clear_input

        .incbin "build/shops.bin"
        ; +$1fd7  $a92d  (174 bytes)
        .res 16,0
        .byte $00, $00, $00, $00, $00, "Kin", $e7, "Merchan"
        .byte $f4, "Princes", $f3, "Guar", $e4, "Je"
        .byte "ste", $f2, "Wenc", $e8, $00, "Leche", $f2
        .byte $00,$26,$4c,$72,$98,$be,$e4,$0a,$30,$56,$7c,$a2,$c8,$ee,$14,$3a
        .byte $60,$86,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
        .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01
        .byte $03, $01, $03, $03, $1e, "__/\_", $02, $07, $08, $07, $03, $0c
        .byte $04,$0b,$00,$00,$01,$01,$02,$02,$03,$04,$05,$01,$01,$01,$00,$00
        .byte $01, $01, $00, $01, $04, $09, $10, $19, "$1@Qdy", $90, $a9
        .byte $c4,$e1,$20,$a7,$7a,$a8,$de,$a7,$70,$a6,$de,$a5,$0f,$a5
        .word L918D
        .word L9257
        .word L9383
        .word L9584
        .word L9655
        .word L9AB7
        .word L9C5B
        .word L9D5C
        .word L9469
        .word L9DB1
        .word L9DD2
        .word L9D7F
        .word L97C2
        .word L9820
        .word L983F
        .word L98B3
        .word L98D4
        .word L98FE
        .word L993B
        .word L9957
        ; +$20ad  $aa03  (96 bytes)
        .byte $00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00
        .byte $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01
        .byte $00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00
