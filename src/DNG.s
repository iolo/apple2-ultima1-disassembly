; DNG | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

flip_page              = $15ad
random                 = $15b9
sound_now              = $15cb
queue_sound            = $15ce
play_queued            = $15d1
draw_line              = $15dd
continent              = $7e6f
world_x                = $7e73
world_y                = $7e74
spell                  = $7e79
weapon                 = $7e7a
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
intelligence           = $7ed2
coins                  = $7ed4
profession             = $7ed8
food                   = $7ee5
location_id            = $7eed
emit_char              = $8062
indent                 = $8081
print_capitalized      = $80b1
print_indexed          = $80b8
print_at               = $8115
print_inline           = $8119
draw_frame             = $8151
print_number           = $8207
random_below           = $8254
command_index          = $82a2
advance_noisy          = $82e4
refresh_stats          = $836e
restore_window         = $83a9
save_window            = $83b4
invalid_command        = $8407
ready_item             = $8466
inventory              = $85a2
death_to_outside       = $88f8

.org $8956  ; stored +$0000

; +$0000  $8956
; Replace the direction strings and start at level one.
; $A4E8/9 hold dungeon coordinates independent of the outdoor position.
overlay_entry:
        lda #$38
        sta $7e51
        lda #$a5
        sta $7e52
        lda #$01
        sta $a4e8
        sta $a4e9
        sta $a4ed
        sta $a506
        lda #$00
        sta $a4ec
        jsr L8C5D
        lda #$60
        sta $80
        sta $7f
        jsr $158f
        jmp L8DE6

L8982:
        jsr $15aa
        jsr save_window
        jsr $159e
        ldy #$00
        ldx #$0e
        jsr print_at
        .byte $0e, " Level ", $00
        ldx #$00
        stx $8249
        lda $a506
        jsr $820d
        lda #$20
        jsr emit_char
        lda #$18
        jsr emit_char
        lda #$04
        jsr emit_char
        ldy #$13
        ldx #$0f
        lda $a4ed
        beq L89E0
        bmi L89D0
        jsr print_at
        .byte $0e, " South ", $18, $00
        jmp L8A02

L89D0:
        jsr print_at
        .byte $0e, " North ", $18, $00
        jmp L8A02

L89E0:
        lda $a4ec
        bpl L89F5
        jsr print_at
        .byte $0e, " West ", $18, $06, $00
        jmp L8A02

L89F5:
        jsr print_at
        .byte $0e, " East ", $18, $06, $00
L8A02:
        jsr restore_window
        lda #$00
        sta $a4f7
        sta $a52b
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        cmp #$03
        beq L8A22
        cmp #$01
        beq L8A22
        cmp #$04
        bne L8A4E
L8A22:
        jsr LA438
        jsr dungeon_tile
        cmp #$01
        bne L8A4E
        sta $a52b
        lda #$00
        sta $06
        lda #$ff
        sta $08
        lda #$7f
        sta $07
        sta $09
        jsr draw_line
        lda #$00
        sta $08
        sta $07
        sta $09
        jsr draw_line
        jmp L8C4F

L8A4E:
        lda $a527
        sta $a529
        lda $a528
        sta $a52a
        lda #$07
        jsr $15d4
        lda $a4e8
        ldx $a4f7
L8A65:
        beq L8A6F
        clc
        adc $a4ec
        dex
        jmp L8A65

L8A6F:
        sta $a4ee
        lda $a4e9
        ldx $a4f7
L8A78:
        beq L8A82
        clc
        adc $a4ed
        dex
        jmp L8A78

L8A82:
        sta $a4ef
        tay
        ldx $a4ee
        jsr dungeon_tile
        pha
        lsr a
        lsr a
        lsr a
        lsr a
        sta $a4fe
        pla
        and #$0f
        sta $a526
        lda $a4ee
        clc
        adc $a4ed
        tax
        lda $a4ef
        sec
        sbc $a4ec
        tay
        jsr L9D43
        sta $a527
        lda $a4ee
        sec
        sbc $a4ed
        tax
        lda $a4ef
        clc
        adc $a4ec
        tay
        jsr L9D43
        sta $a528
        lda $a526
        cmp #$01
        beq L8AD5
        cmp #$03
        beq L8AD5
        cmp #$04
        bne L8AD8
L8AD5:
        jsr LA2AF
L8AD8:
        lda $a526
        cmp #$01
        beq L8AE8
        cmp #$03
        bne L8AF0
        lda $a4f7
        beq L8AF7
L8AE8:
        lda #$01
        sta $a52b
        jmp L8BFA

L8AF0:
        lda $a526
        cmp #$04
        bne L8B02
L8AF7:
        jsr LA347
        lda $a4f7
        bne L8AE8
        jmp L8BFA

L8B02:
        lda $a526
        cmp #$06
        bne L8B1E
        jsr L9F04
        jsr $15a4
        ldx #$00
        ldy #$17
        jsr print_at
        .byte "~Coffin", $00
L8B1E:
        lda $a526
        cmp #$0c
        bne L8B28
        jsr LA0AE
L8B28:
        lda $a527
        cmp #$01
        beq L8B37
        cmp #$03
        beq L8B37
        cmp #$04
        bne L8B3A
L8B37:
        jsr LA249
L8B3A:
        lda $a528
        cmp #$01
        beq L8B49
        cmp #$03
        beq L8B49
        cmp #$04
        bne L8B4C
L8B49:
        jsr LA27C
L8B4C:
        lda $a527
        cmp #$04
        bne L8B61
        lda $a4f7
        beq L8B5E
        jsr LA38A
        jmp L8B61

L8B5E:
        jsr LA38A
L8B61:
        lda $a528
        cmp #$04
        bne L8B76
        lda $a4f7
        beq L8B73
        jsr LA3BC
        jmp L8B76

L8B73:
        jsr LA3BC
L8B76:
        lda $a527
        cmp #$01
        beq L8B88
        cmp #$03
        beq L8B88
        cmp #$04
        beq L8B88
        jsr LA17B
L8B88:
        lda $a528
        cmp #$01
        beq L8B9A
        cmp #$03
        beq L8B9A
        cmp #$04
        beq L8B9A
        jsr LA1D7
L8B9A:
        lda $a526
        cmp #$07
        beq L8BA5
        cmp #$09
        bne L8BA8
L8BA5:
        jsr LA0F2
L8BA8:
        lda $a526
        cmp #$08
        bne L8BB2
        jsr LA132
L8BB2:
        lda $a526
        cmp #$07
        beq L8BBD
        cmp #$08
        bne L8BC0
L8BBD:
        jsr LA00F
L8BC0:
        lda $a526
        cmp #$05
        bne L8BFA
        lda $a4fe
        beq L8BDB
        clc
        adc $a507
        cmp #$1e
        beq L8BDB
        cmp #$29
        beq L8BDB
        jmp L8BFA

L8BDB:
        jsr $15a4
        ldx #$00
        ldy #$17
        jsr print_at
        .byte "~Chest", $00
        lda #$0b
        ldx $a4f7
        inc $a4f7
        jsr draw_shape
        dec $a4f7
L8BFA:
        lda $a4fe
        beq L8C4F
        clc
        adc $a507
        pha
        jsr $15a4
        ldx #$00
        ldy #$17
        jsr print_at
        .byte "~", $00
        pla
        pha
        tax
        cmp #$29
        beq L8C2C
        cmp #$20
        bne L8C27
        jsr print_inline
        .byte "Chest", $00
        jmp L8C2C

L8C27:
        jsr print_capitalized
        .word $76d6
L8C2C:
        pla
        cmp #$29
        beq L8C4F
        sec
        sbc #$15
        ldx $a4f7
        dex
        jsr draw_shape
        lda $a4fe
        clc
        adc $a507
        cmp #$1e
        beq L8C4F
        cmp #$20
        beq L8C4F
        lda #$01
        sta $a52b
L8C4F:
        lda $a52b
        beq L8C57
        jmp flip_page

L8C57:
        inc $a4f7
        jmp L8A4E

L8C5D:
        lda location_id
        asl a
        asl a
        asl a
        eor world_x
        eor $a506
        sta $a504
        lda world_y
        asl a
        asl a
        eor continent
        sta $a505
        ldy #$78
L8C79:
        lda $a619,y
        sta $b099,y
        dey
        bpl L8C79
        lda #$08
        sta $a4ee
L8C87:
        lda #$09
        sta $a4ef
L8C8C:
        jsr LA406
        ldx $a4ee
        ldy $a4ef
        jsr LA41F
        jsr LA406
        ldx $a4ef
        ldy $a4ee
        jsr LA41F
        dec $a4ef
        dec $a4ef
        bpl L8C8C
        dec $a4ee
        dec $a4ee
        bne L8C87
        lda $a506
        asl a
        sta $a4f2
L8CBB:
        jsr LA3F3
        ldx #$01
        cmp #$a0
        bcc L8CC6
        ldx #$0c
L8CC6:
        stx $a4f3
        jsr LA3F3
        and #$0f
        tax
        lda $a506
        and #$01
        beq L8CE1
        lda $a5ce,x
        tay
        lda $a5be,x
        tax
        jmp L8CE9

L8CE1:
        lda $a5be,x
        tay
        lda $a5ce,x
        tax
L8CE9:
        lda $a4f3
        jsr LA41F
        dec $a4f2
        bpl L8CBB
        lda $a506
        sta $a4f2
L8CFA:
        jsr LA3F3
        and #$03
        clc
        adc #$01
        asl a
        sta $a4ee
        jsr LA3F3
        and #$03
        clc
        adc #$01
        asl a
        sta $a4ef
        jsr LA3F3
        bmi L8D1D
        inc $a4ef
        jmp L8D20

L8D1D:
        inc $a4ee
L8D20:
        jsr random
        and #$01
        clc
        adc #$05
        ldx $a4ee
        ldy $a4ef
        jsr LA41F
        dec $a4f2
        bne L8CFA
        lda #$00
        ldx #$01
        ldy #$02
        jsr LA41F
        lda $a506
        and #$01
        bne L8D5B
        lda #$07
        ldx #$07
        ldy #$03
        jsr LA41F
        lda #$08
        ldx #$03
        ldy #$07
        jsr LA41F
        jmp L8D6D

L8D5B:
        lda #$08
        ldx #$07
        ldy #$03
        jsr LA41F
        lda #$07
        ldx #$03
        ldy #$07
        jsr LA41F
L8D6D:
        lda $a506
        cmp #$0a
        bne L8D7D
        lda #$00
        ldx #$07
        ldy #$03
        jsr LA41F
L8D7D:
        lda $a506
        cmp #$01
        bne L8D96
        lda #$08
        ldx #$01
        ldy #$01
        jsr LA41F
        lda #$00
        ldx #$07
        ldy #$03
        jsr LA41F
L8D96:
        jmp L9BED

L8D99:
        ldx #$00
        ldy #$17
        jsr print_at
        .byte "|", $0e, $00
L8DA3:
        jsr refresh_stats
        jsr L8DDA
        bne L8DD4
        lda #$00
        sta $a4fc
        jsr indent
        lda #$20
        jsr emit_char
        jsr L98EC
        ldy #$01
        lda #$10
        jsr advance_noisy
        jsr play_queued
        lda $a4fc
        bne L8D99
        lda #$17
        sta $25
        jsr indent
        jmp L8DA3

L8DD4:
        jsr command_index
        bcs L8D99
        rts

L8DDA:
        ldx #$80
L8DDC:
        jsr $15c2
        bne L8DE4
        dex
        bne L8DDC
L8DE4:
        tax
        rts

L8DE6:
        jsr L8982
        lda hit_points
        ora $7ec7
        bne L8DF4
L8DF1:
        jmp L98DD

L8DF4:
        lda food
        ora $7ee6
        beq L8DF1
        jsr L8D99
        lda $8e14,x
        sta $8e0c
        lda $8e15,x
        sta $8e0d
        jsr $ffff  ; operand patched by the preceding table lookup
        jsr L98EC
        jmp L8DE6

        .word do_north_8e14
        .word do_south_8e14
        .word do_east_8e14
        .word do_west_8e14
        .word do_pass_8e14
        .word $8845
        .word do_attack_8e14
        .word invalid_command
        .word do_cast_8e14
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word do_inform_8e14
        .word do_climb_8e14
        .word $885b
        .word do_open_8e14
        .word do_quit_8e14
        .word do_ready_8e14
        .word invalid_command
        .word invalid_command
        .word do_unlock_8e14
        .word invalid_command
        .word invalid_command
        .word do_stats_8e14

; +$04f2  $8e48
do_south_8e14:
        lda $a4ec
        jsr LA432
        sta $a4ec
        lda $a4ed
        jsr LA432
        sta $a4ed
        rts

; +$0505  $8e5b
do_east_8e14:
        lda $a4ec
        beq L8E69
        sta $a4ed
        lda #$00
        sta $a4ec
        rts

L8E69:
        lda $a4ed
        jsr LA432
        sta $a4ec
        lda #$00
        sta $a4ed
        rts

; +$0522  $8e78
do_west_8e14:
        lda $a4ec
        beq L8E89
        jsr LA432
        sta $a4ed
        lda #$00
        sta $a4ec
        rts

L8E89:
        lda $a4ed
        sta $a4ec
        lda #$00
        sta $a4ed
        rts

; +$053f  $8e95
do_north_8e14:
        jsr LA438
        jsr dungeon_tile
        cmp #$01
        beq L8EA7
        cmp #$03
        beq L8EA7
        cmp #$0a
        bcc L8EBE
L8EA7:
        jsr print_inline
        .byte " - path blocked!", $00
        jmp $840f

L8EBE:
        pha
        jsr LA438
        stx $a4e8
        sty $a4e9
        pla
        cmp #$02
        beq L8ECE
        rts

L8ECE:
        lda $7e87
        beq L8F07
        dec $7e87
        jsr print_inline
        .byte "~Thy rope and spikes saved~thee from a trap!", $00
        rts

L8F07:
        jsr print_inline
        .byte " - a trap!", $00
        lda #$02
        jsr sound_now
        lda $a506
        asl a
        sta $a4f2
        lda hit_points
        sec
        sbc $a4f2
        sta hit_points
        lda $7ec7
        sbc #$00
        sta $7ec7
        bcc L8F40
        ora hit_points
        beq L8F40
        jsr refresh_stats
        jmp L972C

L8F40:
        jmp L98DD

        ; +$05ed  $8f43  (3 bytes)
        .byte $4c,$dd,$98
        txa
        clc
        adc $a4e8
        sta $a4ea
        tax
        tya
        clc
        adc $a4e9
        sta $a4eb
        tay
        jsr dungeon_tile
        bcs L8F73
        lda #$0e
        jsr sound_now
        jsr indent
        jsr print_inline
        .byte "Blocked", $00
        jmp L8F7F

L8F73:
        ldx $a4ea
        stx $a4e8
        ldy $a4eb
        sty $a4e9
L8F7F:
        ldy #$01
        lda #$10
        jsr advance_noisy
        jsr play_queued
        jmp refresh_stats

; +$0636  $8f8c
do_pass_8e14:
        ldy #$01
        lda #$10
        jsr advance_noisy
        jmp play_queued

; +$0640  $8f96
do_attack_8e14:
        jsr print_inline
        .byte "with ", $00
        ldx weapon
        jsr print_indexed
        .word $7438
        ldx weapon
        cpx #$04
        beq L8FB6
        cpx #$08
        bcc L8FC5
        cpx #$0b
        bcs L8FC5
L8FB6:
        jmp invalid_command

L8FB9:
        jsr print_inline
        .byte "Nothing", $00
        rts

L8FC5:
        jsr print_inline
        .byte "~", $00
        ldx weapon
        lda $a5e9,x
        sta $a4ff
        lda $a4e8
        sta $a4ea
        lda $a4e9
        sta $a4eb
L8FDF:
        lda $a4ea
        clc
        adc $a4ec
        sta $a4ea
        tax
        lda $a4eb
        clc
        adc $a4ed
        sta $a4eb
        tay
        jsr dungeon_tile
        cmp #$01
        beq L8FB9
        cmp #$03
        beq L8FB9
        cmp #$04
        beq L8FB9
        cmp #$0c
        beq L8FB9
        cmp #$10
        bcs L9025
        dec $a4ff
        bne L8FDF
        jmp L8FB9

L9014:
        lda #$06
        jsr sound_now
        jsr print_inline
        .byte "Missed!", $00
        rts

L9025:
        lsr a
        lsr a
        lsr a
        lsr a
        sta $a4f2
        ldx $a4f2
        lda #$80
        clc
        adc agility
        sta $a4f3
        jsr random
        cmp $a4f3
        bcs L9014
        lda #$06
        jsr sound_now
        lda strength
        clc
        adc weapon
        adc weapon
        adc weapon
        sta $a4f3
L9055:
        jsr random
        cmp #$00
        beq L9055
        cmp $a4f3
        bcs L9055
        sta $a4f3
        lda #$00
        sta $a4f4
        lda #$02
        jsr sound_now
L906E:
        jsr print_inline
        .byte "Hit! ", $00
        ldx $a4f2
        lda $a51a,x
        sec
        sbc $a4f3
        sta $a51a,x
        lda $a520,x
        sbc $a4f4
        sta $a520,x
        bcc L90A9
        lda $a4f4
        ldx $a4f3
        ldy #$00
        sty $8249
        jsr print_number
        jsr print_inline
        .byte " damage", $00
        rts

L90A9:
        lda $a4f2
        clc
        adc $a507
        tax
        jsr print_capitalized
        .word $76d6
        jsr print_inline
        .byte " killed!", $00
        jmp L93A7

; +$076f  $90c5
do_cast_8e14:
        ldx spell
        beq L90F6
        lda $7e93,x
        bne L90F6
        jsr print_inline
        .byte "~Thou hast used up that spell!", $00
        lda #$08
        jmp sound_now

L90F6:
        dec $7e93,x
        jsr print_capitalized
        .word $74d4
        lda spell
        beq L912E
        lda profession
        cmp #$02
        beq L912E
        lda #$80
        clc
        adc intelligence
        sta $a4f2
        jsr random
        cmp $a4f2
        bcc L912E
        jsr print_inline
        .byte " - failed!", $00
        lda #$08
        jmp sound_now

L912E:
        lda spell
        bne L9159
L9133:
        jsr random
        and #$0f
        beq L9133
        cmp #$0b
        bcs L9133
        pha
        jsr print_inline
        .byte "~", $22, "POTENTIS-LAUDIS!", $22, $00
        jmp L9168

L9159:
        pha
        jsr print_inline
        .byte "~", $00
        pla
        pha
        tax
        dex
        jsr print_indexed
        .word $a55d
L9168:
        jsr print_inline
        .byte "~", $00
        pla
        asl a
        tax
        dex
        dex
        lda $9181,x
        sta $917f
        lda $9182,x
        sta $9180
        jmp $ffff  ; operand patched by the preceding table lookup

        .word L9195
        .word L91DB
        .word L91F4
        .word L92A3
        .word L92A6
        .word L92D3
        .word L92D8
        .word L9317
        .word L9341
        .word L936F
L9195:
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        cmp #$06
        bne L91CB
        jsr print_inline
        .byte "Coffin", $00
L91AC:
        jsr print_inline
        .byte " opened!", $00
        lda #$00
        ldx $a4e8
        ldy $a4e9
        jsr LA41F
        lda #$0a
        jsr sound_now
        jmp L94E0

L91CB:
        jsr print_inline
        .byte "Failed!", $00
        lda #$08
        jmp sound_now

L91DB:
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        cmp #$05
        bne L91CB
        jsr print_inline
        .byte "Chest", $00
        jmp L91AC

L91F4:
        lda #$05
        sta $a4f2
        lda $a4e8
        sta $a4ea
        lda $a4e9
        sta $a4eb
L9205:
        lda $a4ea
        clc
        adc $a4ec
        sta $a4ea
        tax
        lda $a4eb
        clc
        adc $a4ed
        sta $a4eb
        tay
        jsr dungeon_tile
        cmp #$10
        bcc L928D
        lsr a
        lsr a
        lsr a
        lsr a
        sta $a4f2
L9229:
        jsr random
        and #$7f
        cmp intelligence
        bcs L9229
        clc
        adc #$01
        sta $a4f3
        sta $a4f0
        lda #$00
        sta $a4f4
        sta $a4f1
        lda weapon
        cmp #$08
        bne L9267
        lsr $a4f1
        ror $a4f0
L9251:
        lda $a4f3
        clc
        adc $a4f0
        sta $a4f3
        lda $a4f4
        adc $a4f1
        sta $a4f4
        jmp L9285

L9267:
        cmp #$09
        bne L9274
        asl $a4f3
        rol $a4f4
        jmp L9285

L9274:
        cmp #$0a
        beq L927C
        cmp #$0b
        bne L9285
L927C:
        asl $a4f3
        rol $a4f4
        jmp L9251

L9285:
        lda #$0a
        jsr sound_now
        jmp L906E

L928D:
        cmp #$00
        beq L9298
        cmp #$05
        bcs L9298
        jmp L91CB

L9298:
        dec $a4f2
        beq L92A0
        jmp L9205

L92A0:
        jmp L91CB

L92A3:
        jmp L91CB

L92A6:
        lda $a506
        cmp #$0a
        bne L92B0
        jmp L91CB

L92B0:
        lda #$07
L92B2:
        ldx $a4e8
        ldy $a4e9
        jsr LA41F
        jsr print_inline
        .byte "Ladder created!", $00
        lda #$0a
        jmp sound_now

L92D3:
        lda #$08
        jmp L92B2

L92D8:
        jsr L9CA4
        sta $a4ee
        jsr L9CA4
        sta $a4ef
        tay
        ldx $a4ee
        cpx $a4e8
        bne L92F2
        cpy $a4e9
        beq L92D8
L92F2:
        jsr dungeon_tile
        bne L92D8
        lda $a4ef
        sta $a4e9
        lda $a4ee
        sta $a4e8
        jsr print_inline
        .byte "Teleported!", $00
        lda #$0a
        jmp sound_now

L9317:
        jsr LA438
        jsr dungeon_tile
        beq L9322
        jmp L91CB

L9322:
        jsr LA438
        lda #$0c
        jsr LA41F
        jsr print_inline
        .byte "Field created!", $00
        lda #$0a
        jmp sound_now

L9341:
        jsr LA438
        jsr dungeon_tile
        cmp #$0c
        beq L934E
        jmp L91CB

L934E:
        jsr LA438
        lda #$00
        jsr LA41F
        jsr print_inline
        .byte "Field destroyed!", $00
        lda #$0a
        jmp sound_now

L936F:
        jsr LA438
        stx $a4ea
        sty $a4eb
        jsr dungeon_tile
        cmp #$10
        bcs L9382
        jmp L91CB

L9382:
        lsr a
        lsr a
        lsr a
        lsr a
        sta $a4f2
        clc
        adc $a507
        tax
        jsr print_capitalized
        .word $76d6
        jsr print_inline
        .byte " destroyed!", $00
        lda #$0a
        jsr sound_now
L93A7:
        ldx $a4f2
        stx $a52e
        lda #$01
        sta $a508,x
        ldx $a4ea
        ldy $a4eb
        jsr dungeon_tile
        and #$0f
        ldx $a4ea
        ldy $a4eb
        jsr LA41F
L93C6:
        jsr random
        and #$07
        beq L93C6
        cmp #$06
        bcs L93C6
        sta $a4fe
        tax
        lda $a508,x
        beq L93C6
        dec $a508,x
        lda #$0a
        sta $a4f2
        lda #$00
        sta $a4f3
        ldy $a506
        lda $a60d,y
        cmp #$01
        beq L93F4
        jsr random_below
L93F4:
        ldy $a4fe
        jsr L9CBC
        ldx $a4fe
        lda $a4f2
        sta $a51a,x
        lda $a4f3
        sta $a520,x
L9409:
        jsr L9CA4
        ldx $a4fe
        sta $a514,x
        jsr L9CA4
        ldx $a4fe
        sta $a50e,x
        ldy $a514,x
        tax
        jsr dungeon_tile
        bne L9409
        ldx $a4fe
        lda $a50e,x
        cmp $a4e8
        bne L9437
        lda $a514,x
        cmp $a4e9
        beq L9409
L9437:
        ldx $a4fe
        jsr L9C9B
        lda $a4fe
        asl a
        asl a
        asl a
        asl a
        jsr LA41F
        lda #$00
        ldx $a506
L944C:
        clc
        adc $a52e
        dex
        bne L944C
        sta $a4f2
        asl a
        asl a
        clc
        adc $a4f2
        sta $a4f2
L945F:
        jsr random
        cmp $a4f2
        bcs L945F
        clc
        adc #$01
        sta $a4f2
        lda $a52c
        clc
        adc $a4f2
        sta $a52c
        lda $a52d
        adc #$00
        sta $a52d
        lda $7ee7
        clc
        adc $a4f2
        sta $7ee7
        lda $7ee8
        adc #$00
        sta $7ee8
        lda $7ee7
        cmp #$0f
        lda $7ee8
        sbc #$27
        bcc L94A7
        lda #$0f
        sta $7ee7
        lda #$27
        sta $7ee8
L94A7:
        lda $a52e
        cmp #$05
        bne L94E0
        lda $a506
        sec
        sbc #$01
        lsr a
        beq L94E0
        asl a
        tax
        dex
        lda $7ea9,x
        beq L94E0
        bmi L94E0
        lda #$ff
        sta $7ea9,x
        jsr print_inline
        .byte "~A quest is completed!", $00
L94E0:
        lda #$09
        sta $a4f2
        lda #$00
        sta $a4f3
        ldy $a506
        lda $a60d,y
        cmp #$01
        beq L94FA
        jsr random_below
        jmp L94FF

L94FA:
        jsr random
        and #$01
L94FF:
        pha
        jsr random
        and #$07
        clc
        adc #$05
        tay
        pla
        jsr L9CBC
        lda coins
        clc
        adc $a4f2
        sta coins
        lda $7ed5
        adc $a4f3
        sta $7ed5
        lda coins
        cmp #$0f
        lda $7ed5
        sbc #$27
        bcc L9536
        lda #$0f
        sta coins
        lda #$27
        sta $7ed5
L9536:
        jsr print_inline
        .byte "~Thou dost find: ", $00
        lda #$00
        sta $8249
        sta $a4f4
        lda #$00
        sta $a4f0
        sta $a4f1
L955B:
        lda $a4f2
        cmp #$64
        lda $a4f3
        sbc #$00
        bcc L957D
        sta $a4f3
        lda $a4f2
        sbc #$64
        sta $a4f2
        inc $a4f0
        bne L955B
        inc $a4f1
        jmp L955B

L957D:
        lda $a4f0
        ora $a4f1
        beq L959A
        inc $a4f4
        ldx $a4f0
        lda $a4f1
        jsr print_number
        jsr print_inline
        .byte " gold", $00
L959A:
        ldx #$00
        lda $a4f2
L959F:
        cmp #$0a
        bcc L95A9
        sec
        sbc #$0a
        inx
        bne L959F
L95A9:
        sta $a4f2
        stx $a4f0
        lda $a4f0
        beq L95E3
        lda $a4f4
        beq L95CC
        jsr print_inline
        .byte ",~", $00
        lda $a4f2
        bne L95CC
        jsr print_inline
        .byte "and ", $00
L95CC:
        inc $a4f4
        ldx $a4f0
        lda $a4f1
        jsr print_number
        jsr print_inline
        .byte " silver", $00
L95E3:
        lda $a4f2
        beq L9616
        lda $a4f4
        beq L9605
        jsr print_inline
        .byte ", ", $00
        lda $a4f4
        cmp #$01
        bne L95FD
        jsr $807e
L95FD:
        jsr print_inline
        .byte "and ", $00
L9605:
        lda $a4f2
        jsr $820d
        jsr print_inline
        .byte " copper", $00
L9616:
        lda #$21
        jmp emit_char

; +$0cc5  $961b
do_climb_8e14:
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        sta $a4f2
        cmp #$07
        beq L963F
        cmp #$08
        beq L963F
        cmp #$09
        beq L9666
        jsr print_inline
        .byte " what", $00
        jmp invalid_command

L963F:
        lda $a4ed
        bne L9666
        jsr print_inline
        .byte "~Thou must face the ladder!", $00
        jmp $840f

L9666:
        lda $a4f2
        cmp #$08
        beq L9670
        jmp L972C

L9670:
        dec $a506
        jsr print_inline
        .byte " up to level ", $00
        lda $a506
        ldx #$00
        stx $8249
        jsr $820d
        lda $a506
        beq L9697
        jmp L9728

L9697:
        asl $a52c
        rol $a52d
        lda hit_points
        sta $a4f2
        lda $7ec7
        sta $a4f3
        lda hit_points
        clc
        adc $a52c
        sta hit_points
        lda $7ec7
        adc $a52d
        sta $7ec7
        lda hit_points
        cmp #$0f
        lda $7ec7
        sbc #$27
        bcc L96D2
        lda #$0f
        sta hit_points
        lda #$27
        sta $7ec7
L96D2:
        lda hit_points
        sec
        sbc $a4f2
        sta $65
        lda $7ec7
        sbc $a4f3
        sta $66
        ora $65
        beq L9716
        jsr print_inline
        .byte "~Thou dost gain ", $00
        lda #$00
        sta $8249
        ldx $65
        lda $66
        jsr print_number
        jsr print_inline
        .byte " hit points", $00
L9716:
        jsr refresh_stats
        jsr save_window
        jsr draw_frame
        jsr restore_window
        jsr $158f
        jmp $88fb

L9728:
        jsr L8C5D
        rts

L972C:
        inc $a506
        jsr print_inline
        .byte " down to level ", $00
        lda $a506
        ldx #$00
        stx $8249
        jsr $820d
        jsr L8C5D
        rts

        ; +$0dfb  $9751  (23 bytes)
        .byte $ad,$e5,$7e,$c9,$0f,$ad,$e6,$7e,$e9,$27,$90,$0a,$a9,$0f,$8d,$e5
        .byte $7e,$a9,$27,$8d,$e6,$7e,$60

; +$0e12  $9768
do_open_8e14:
        jsr print_inline
        .byte " coffin", $00
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        cmp #$06
        beq L9783
        jmp L985F

L9783:
        jsr random
        cmp #$68
        bpl L97A6
        lda $a508
        ora $a509
        ora $a50a
        ora $a50b
        ora $a50c
        ora $a50d
        beq L97A6
        jsr LA438
        jsr dungeon_tile
        beq L97A9
L97A6:
        jmp L98C3

L97A9:
        jsr random
        and #$07
        beq L97A9
        cmp #$06
        bcs L97A9
        sta $a4fe
        tax
        lda $a508,x
        beq L97A9
        lda #$00
        sta $a508,x
        jsr print_inline
        .byte "~Watch out!", $00
        jsr LA438
        txa
        ldx $a4fe
        sta $a50e,x
        tya
        sta $a514,x
        jsr LA438
        lda $a4fe
        asl a
        asl a
        asl a
        asl a
        jsr LA41F
        lda $a506
        asl a
        asl a
        clc
        adc $a506
        adc $a4fe
        ldx $a4fe
        sta $a51a,x
        lda #$00
        sta $a520,x
        rts

; +$0eae  $9804
do_quit_8e14:
        lda #$12
        sta $24
        jsr print_inline
        .byte " is~only allowed outdoors!", $00
        jmp $840f

; +$0ed3  $9829
do_ready_8e14:
        jsr L8DDA
        cmp #$53
        beq L9839
        cmp #$57
        beq L9839
        cmp #$41
        beq L9839
        rts

L9839:
        pha
        jsr save_window
        jsr draw_frame
        jsr restore_window
        pla
        jsr ready_item
        rts

; +$0ef2  $9848
do_unlock_8e14:
        jsr print_inline
        .byte " chest", $00
        ldx $a4e8
        ldy $a4e9
        jsr dungeon_tile
        cmp #$05
        beq L9873
L985F:
        jsr print_inline
        .byte " - none here!", $00
        jmp $840f

L9873:
        lda profession
        cmp #$04
        beq L98C3
        lda #$80
        clc
        adc agility
        sta $a4f2
        jsr random
        cmp $a4f2
        bcc L98C3
        jsr print_inline
        .byte "~Thou hast set off a trap!", $00
        lda #$02
        jsr sound_now
        lda hit_points
        sec
        sbc $a506
        sta hit_points
        lda $7ec7
        sbc #$00
        sta $7ec7
        bcc L98DD
        rts

L98C3:
        ldx $a4e8
        ldy $a4e9
        lda #$00
        jsr LA41F
        jmp L94E0

; +$0f7b  $98d1
do_stats_8e14:
        jsr save_window
        jsr draw_frame
        jsr restore_window
        jmp inventory

L98DD:
        jsr save_window
        jsr draw_frame
        jsr restore_window
        jsr $158f
        jmp death_to_outside

L98EC:
        ldx #$05
        stx $a4fe
L98F1:
        ldx $a4fe
        lda $a508,x
        beq L98FC
        jmp L9A01

L98FC:
        jsr L9D81
        beq L9908
        cmp #$02
        bcs L990B
        txa
        bne L990B
L9908:
        jmp L9A0A

L990B:
        cmp #$04
        bcc L9912
        jmp L9A01

L9912:
        ldy #$00
        ldx $a4fe
        lda $a4e8
        cmp $a50e,x
        beq L9925
        bmi L9924
        iny
        bne L9925
L9924:
        dey
L9925:
        sty $a500
        ldy #$00
        lda $a4e9
        cmp $a514,x
        beq L9938
        bmi L9937
        iny
        bne L9938
L9937:
        dey
L9938:
        sty $a501
        lda $a514,x
        clc
        adc $a501
        sta $a4eb
        tay
        lda $a50e,x
        tax
        clc
        adc $a500
        sta $a4ea
        lda $a4ea
        ldx $a4fe
        cmp $a50e,x
        beq L99AD
        ldy $a514,x
        tax
        jsr dungeon_tile
        cmp #$01
        beq L99AD
        cmp #$02
        beq L99AD
        cmp #$0c
        bcs L99AD
        ldx $a4fe
        jsr L9C9B
        jsr dungeon_tile
        pha
        ldx $a4fe
        jsr L9C9B
        pla
        and #$0f
        jsr LA41F
        ldx $a4fe
        lda $a4ea
        sta $a50e,x
        jsr L9C9B
        jsr dungeon_tile
        sta $a4f2
        ldx $a4fe
        jsr L9C9B
        lda $a4fe
        asl a
        asl a
        asl a
        asl a
        ora $a4f2
        jsr LA41F
        jmp L9A01

L99AD:
        ldx $a4fe
        lda $a50e,x
        tax
        ldy $a4eb
        jsr dungeon_tile
        cmp #$01
        beq L9A01
        cmp #$02
        beq L9A01
        cmp #$0c
        bcs L9A01
        ldx $a4fe
        jsr L9C9B
        jsr dungeon_tile
        pha
        ldx $a4fe
        jsr L9C9B
        pla
        and #$0f
        jsr LA41F
        ldx $a4fe
        lda $a4eb
        sta $a514,x
        jsr L9C9B
        jsr dungeon_tile
        sta $a4f2
        ldx $a4fe
        jsr L9C9B
        lda $a4fe
        asl a
        asl a
        asl a
        asl a
        ora $a4f2
        jsr LA41F
L9A01:
        dec $a4fe
        beq L9A09
        jmp L98F1

L9A09:
        rts

L9A0A:
        lda #$17
        sta $25
        jsr print_inline
        .byte "~Attacked by ", $00
        lda $a4fe
        clc
        adc $a507
        tax
        jsr print_capitalized
        .word $76d6
        jsr print_inline
        .byte "!~", $00
        lda #$04
        jsr queue_sound
        lda $7ecc
        lsr a
        clc
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc $7e7b
        adc #$38
        sta $a4f2
        sta $a4fc
        jsr random
        cmp $a4f2
        bcs L9A72
        jsr print_inline
        .byte "Missed!", $00
        jmp L9A01

L9A72:
        lda $a4fe
        clc
        adc $a507
        cmp #$17
        bne L9A80
        jmp L9B20

L9A80:
        cmp #$1e
        bne L9A87
        jmp L9B23

L9A87:
        cmp #$25
        bne L9A8E
        jmp L9B26

L9A8E:
        cmp #$2a
        bne L9A95
        jmp L9B29

L9A95:
        ldy $a506
        sty $a4f2
        lda #$00
        sta $a4f3
        sta $a4f1
        lda $a60d,y
        ldy $a4fe
        jsr L9CBC
L9AAC:
        jsr random
        sta $a4f0
        lda $a4f1
        beq L9ABD
        jsr random
        sta $a4f1
L9ABD:
        lda $a4f0
        cmp $a4f2
        lda $a4f1
        sbc $a4f3
        bcs L9AAC
        lda $a4f0
        clc
        adc #$01
        sta $a4f2
        lda $a4f1
        adc #$00
        sta $a4f3
        jsr print_inline
        .byte "Hit... ", $00
        ldx #$00
        stx $8249
        lda $a4f3
        ldx $a4f2
        jsr print_number
        jsr print_inline
        .byte " damage", $00
        lda #$02
        jsr queue_sound
        lda hit_points
        sec
        sbc $a4f2
        sta hit_points
        lda $7ec7
        sbc $a4f3
        sta $7ec7
        bcc L9B1D
        jmp L9A01

L9B1D:
        jmp L98DD

L9B20:
        jmp L9B4E

L9B23:
        jmp L9B9B

L9B26:
        jmp L9BC6

L9B29:
        jsr random
        bmi L9B31
        jmp L9A95

L9B31:
        jsr print_inline
        .byte "Mental attack!", $00
        lda intelligence
        lsr a
        clc
        adc #$05
        sta intelligence
        rts

L9B4E:
        ldx #$01
L9B50:
        lda $7e83,x
        beq L9B93
        cpx weapon
        beq L9B93
        dec $7e83,x
        stx $a4f2
        jsr print_inline
        .byte "Thief stole a", $00
        lda $a4f2
        cmp #$03
        beq L9B7C
        cmp #$08
        bne L9B81
L9B7C:
        lda #$6e
        jsr emit_char
L9B81:
        lda #$20
        jsr emit_char
        ldx $a4f2
        jsr print_indexed
        .word $73c8
        lda #$21
        jmp emit_char

L9B93:
        inx
        cpx #$10
        bne L9B50
        jmp L9A95

L9B9B:
        lda $7e7b
        bne L9BA3
        jmp L9A95

L9BA3:
        jsr print_inline
        .byte "Armour destroyed!", $00
        ldx $7e7b
        dec $7e7d,x
        lda #$00
        sta $7e7b
        jmp L9A01

L9BC6:
        jsr print_inline
        .byte "A gremlin stole some food!", $00
        lsr $7ee6
        ror food
        jmp L9A01

L9BED:
        lda $a506
        sec
        sbc #$01
        lsr a
        sta $a4f2
        asl a
        asl a
        clc
        adc $a4f2
        adc #$14
        sta $a507
        ldx #$05
        lda #$01
L9C06:
        sta $a508,x
        dex
        bne L9C06
        lda #$03
        sta $a4ee
L9C11:
        jsr random
        and #$07
        beq L9C11
        cmp #$06
        bcs L9C11
        sta $a4fe
        tax
        lda $a508,x
        beq L9C11
        dec $a508,x
        lda #$0a
        sta $a4f2
        lda #$00
        sta $a4f3
        ldy $a506
        lda $a60d,y
        cmp #$01
        beq L9C3F
        jsr random_below
L9C3F:
        ldy $a4fe
        jsr L9CBC
        ldx $a4fe
        lda $a4f2
        sta $a51a,x
        lda $a4f3
        sta $a520,x
L9C54:
        jsr L9CA4
        ldx $a4fe
        sta $a514,x
        jsr L9CA4
        ldx $a4fe
        sta $a50e,x
        ldy $a514,x
        tax
        jsr dungeon_tile
        bne L9C54
        ldx $a4fe
        lda $a50e,x
        cmp $a4e8
        bne L9C82
        lda $a514,x
        cmp $a4e9
        beq L9C54
L9C82:
        ldx $a4fe
        jsr L9C9B
        lda $a4fe
        asl a
        asl a
        asl a
        asl a
        jsr LA41F
        dec $a4ee
        beq L9C9A
        jmp L9C11

L9C9A:
        rts

L9C9B:
        lda $a514,x
        tay
        lda $a50e,x
        tax
        rts

L9CA4:
        stx $a4f2
        sty $a4f3
L9CAA:
        jsr random
        and #$0f
        beq L9CAA
        cmp #$0a
        bcs L9CAA
        ldx $a4f2
        ldy $a4f3
        rts

L9CBC:
        sta $a4f0
L9CBF:
        lda $a4f2
        clc
        adc $a4f0
        sta $a4f2
        bcc L9CCE
        inc $a4f3
L9CCE:
        dey
        bne L9CBF
        rts

; +$137c  $9cd2
do_inform_8e14:
        jsr print_inline
        .byte "~Thou dost find ", $00
        jsr LA438
        jsr dungeon_tile
        cmp #$02
        bne L9D07
        jsr print_inline
        .byte "a trapdoor!", $00
        jsr LA438
        lda #$09
        jmp LA41F

L9D07:
        cmp #$03
        bne L9D25
        jsr print_inline
        .byte "a secret door!", $00
        jsr LA438
        lda #$04
        jmp LA41F

L9D25:
        jsr print_inline
        .byte "nothing.", $00
        rts

; +$13dc  $9d32
dungeon_tile:
        txa
        cpy #$00
L9D35:
        beq L9D3E
        clc
        adc #$0b
        dey
        jmp L9D35

L9D3E:
        tax
        lda $b099,x
        rts

L9D43:
        jsr dungeon_tile
        and #$0f
        rts

L9D49:
        jsr random
        cmp #$55
        bcs L9D53
        lda #$ff
        rts

L9D53:
        cmp #$aa
        bcs L9D5A
        lda #$00
        rts

L9D5A:
        lda #$01
        rts

        jsr L9D49
        clc
        adc $a50e,y
        sta $a4ea
        jsr L9D49
        clc
        adc $a514,y
        sta $a4eb
        rts

        ; +$141c  $9d72  (15 bytes)
        .byte $20,$a4,$15,$a2,$00,$a0,$17,$20,$15,$81,$7e,$00,$4c,$fa,$87
L9D81:
        stx $a4f6
        lda $a50e,x
        cmp #$ff
        beq L9E05
        lda $a4e8
        cmp #$ff
        beq L9E05
        sec
        sbc $a50e,x
        bcs L9DA1
        sta $a503
        sec
        lda #$00
        sbc $a503
L9DA1:
        ldy #$00
        sty $a4f8
        sty $a4f9
        tay
        tax
        inx
L9DAC:
        dex
        beq L9DBE
        tya
        clc
        adc $a4f8
        sta $a4f8
        bcc L9DAC
        inc $a4f9
        bcs L9DAC
L9DBE:
        ldx $a4f6
        lda $a4e9
        sec
        sbc $a514,x
        bcs L9DD3
        sta $a503
        sec
        lda #$00
        sbc $a503
L9DD3:
        ldy #$00
        sty $a4fa
        sty $a4fb
        tay
        tax
        inx
L9DDE:
        dex
        beq L9DF0
        tya
        clc
        adc $a4fa
        sta $a4fa
        bcc L9DDE
        inc $a4fb
        bcs L9DDE
L9DF0:
        clc
        lda $a4fa
        adc $a4f8
        sta $a4f8
        lda $a4fb
        adc $a4f9
        sta $a4f9
        bcc L9E0B
L9E05:
        lda #$ff
        sta $a4f8
        rts

L9E0B:
        ldy #$01
        sty $a4fa
        dey
        sty $a4fb
L9E14:
        sec
        lda $a4f8
        tax
        sbc $a4fa
        sta $a4f8
        lda $a4f9
        sbc $a4fb
        sta $a4f9
        bcc L9E3A
        iny
        lda $a4fa
        adc #$01
        sta $a4fa
        bcc L9E14
        inc $a4fb
        bcs L9E14
L9E3A:
        sty $a4f8
        stx $a4f9
        tya
        rts

        ; +$14ec  $9e42  (194 bytes)
        .byte $00, "@`px|~", $7f, $7f, $7f, $7f, $ff, $bf, $9f, $8f, $87
        .byte $83, $81, $80, $80, $80, $80, $00, " 08<>????"
        .byte "?", $7f, "_OGCA@@@@@", $10, "Hdr"
        .byte "y|", $7f, $7f, $7f, $7f, "0Xlv{|", $7f, $7f, $7f, $7f
        .byte $ef,$b7,$9b,$8d,$86,$83,$80,$80,$80,$80,$cf,$a7,$93,$89,$84,$83
        .byte $80, $80, $80, $80, "w[MFB@@@@@gS"
        .byte "IDB@@@@@*5;=>???"
        .byte "??8\nz}~", $7f, $7f, $7f, $7f, $c7, $a3, $91, $85
        .byte $82,$81,$80,$80,$80,$80,$10,$08,$04,$02,$01,$00,$00,$00,$00,$00
        .byte "oWKEB@@@@@Lfsy|~"
        .byte $7f, $7f, $7f, $7f, "Xlvz}~", $7f, $7f, $7f, $7f, $b0, $98
        .byte $8c,$86,$83,$82,$81,$80,$80,$80,$a8,$94,$8a,$85,$82,$81,$80,$80
        .byte $80,$80
L9F04:
        lda $a4fe
        beq L9F16
        clc
        adc $a507
        cmp #$1e
        beq L9F16
        cmp #$29
        beq L9F16
        rts

L9F16:
        ldx $a4f7
        lda $9e96,x
        sta $a536
        lda $9e64,x
        sta $a537
        clc
        adc $9e96,x
        lsr a
        sta $a534
        clc
        adc $9e96,x
        lsr a
        sta $a535
        lda $a534
        clc
        adc $9e64,x
        lsr a
        sta $a533
        lda $9edc,x
        sta $a52f
        lda $9ef0,x
        sta $a532
        lda $9ee6,x
        sta $a530
        lda $9efa,x
        sta $a531
        lda $a52f
        sta $06
        lda $a533
        sta $07
        lda $a530
        sta $08
        lda $a537
        sta $09
        jsr draw_line
        lda $a532
        sta $08
        lda $a533
        sta $09
        jsr draw_line
        lda $a532
        sta $08
        lda $a535
        sta $09
        jsr draw_line
        lda $a531
        sta $08
        lda $a536
        sta $09
        jsr draw_line
        lda $a530
        sta $08
        lda $a536
        sta $09
        jsr draw_line
        lda $a52f
        sta $08
        lda $a535
        sta $09
        jsr draw_line
        lda $a52f
        sta $08
        lda $a533
        sta $09
        jsr draw_line
        lda $a530
        sta $08
        lda $a534
        sta $09
        jsr draw_line
        lda $a531
        sta $08
        lda $a534
        sta $09
        jsr draw_line
        lda $a531
        sta $08
        lda $a536
        sta $09
        jsr draw_line
        lda $a530
        sta $06
        sta $08
        lda $a536
        sta $07
        lda $a534
        sta $09
        jsr draw_line
        lda $a531
        sta $06
        lda $a534
        sta $07
        lda $a532
        sta $08
        lda $a533
        sta $09
        jmp draw_line

LA00F:
        lda $a4fe
        beq LA025
        clc
        adc $a507
        cmp #$1e
        beq LA025
        cmp #$20
        beq LA025
        cmp #$29
        beq LA025
        rts

LA025:
        lda $a4ed
        bne LA040
        ldx $a4f7
        lda $9e96,x
        sta $07
        lda #$7f
        sta $06
        sta $08
        sec
        sbc $07
        sta $09
        jmp draw_line

LA040:
        ldx $a4f7
        lda $9e96,x
        sta $07
        lda #$7f
        sec
        sbc $07
        sta $09
        pha
        lda $9e7a,x
        sta $06
        sta $08
        jsr draw_line
        ldx $a4f7
        pla
        sta $09
        lda $9e96,x
        sta $07
        lda $9e8e,x
        sta $06
        sta $08
        jsr draw_line
        lda #$04
        sta $a4f2
        ldx $a4f7
        lda $9ec8,x
        lsr a
        lsr a
        sta $a4f3
        lda $9e58,x
        clc
        adc $a4f3
        sta $07
        sta $09
LA08A:
        ldx $a4f7
        lda $9e7a,x
        sta $06
        lda $9e8e,x
        sta $08
        lda $9ec8,x
        lsr a
        clc
        adc $9ec8,x
        adc $07
        sta $07
        sta $09
        jsr draw_line
        dec $a4f2
        bne LA08A
        rts

LA0AE:
        lda #$03
        sta $a4f2
        lda #$05
        jsr $15d4
        ldx $a4f7
        lda $9ec8,x
        lsr a
        lsr a
        sta $a4f3
        lda $9eaa,x
        sec
        sbc $a4f3
        sta $07
        sta $09
LA0CE:
        ldx $a4f7
        lda $9e6e,x
        sta $06
        lda $9e82,x
        sta $08
        lda $07
        clc
        adc $9ec8,x
        sta $07
        sta $09
        jsr draw_line
        dec $a4f2
        bne LA0CE
        lda #$07
        jmp $15d4

LA0F2:
        ldx $a4f7
        lda $9eb4,x
        sta $06
        lda $9e96,x
        sta $07
        lda $9e79,x
        sta $08
        lda $9ea0,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e8d,x
        sta $08
        jsr draw_line
        ldx $a4f7
        lda $9ebe,x
        sta $08
        lda $9e96,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9eb4,x
        sta $08
        jmp draw_line

LA132:
        ldx $a4f7
        lda $9eb4,x
        sta $06
        lda #$7f
        sec
        sbc $9e96,x
        sta $07
        lda $9e79,x
        sta $08
        lda #$7f
        sec
        sbc $9ea0,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e8d,x
        sta $08
        jsr draw_line
        ldx $a4f7
        lda $9ebe,x
        sta $08
        lda #$7f
        sec
        sbc $9e96,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9eb4,x
        sta $08
        jmp draw_line

LA17B:
        ldx $a4f7
        beq LA197
        lda $9e42,x
        sta $06
        sta $08
        lda $9e58,x
        sta $07
        lda $9e63,x
        sta $09
        jsr draw_line
        ldx $a4f7
LA197:
        lda $9e59,x
        sta $07
        sta $09
        lda $9e42,x
        sta $06
        lda $9e43,x
        sta $08
        jsr draw_line
        jsr LA233
        cmp #$01
        beq LA1C5
        cmp #$03
        beq LA1C5
        cmp #$04
        beq LA1C5
        ldx $a4f7
        lda $9e64,x
        sta $09
        jsr draw_line
LA1C5:
        ldx $a4f7
        lda $9e64,x
        sta $07
        sta $09
        lda $9e42,x
        sta $08
        jmp draw_line

LA1D7:
        ldx $a4f7
        beq LA1F3
        lda $9e4d,x
        sta $06
        sta $08
        lda $9e58,x
        sta $07
        lda $9e63,x
        sta $09
        jsr draw_line
        ldx $a4f7
LA1F3:
        lda $9e59,x
        sta $07
        sta $09
        lda $9e4d,x
        sta $06
        lda $9e4e,x
        sta $08
        jsr draw_line
        jsr LA233
        cmp #$01
        beq LA221
        cmp #$03
        beq LA221
        cmp #$04
        beq LA221
        ldx $a4f7
        lda $9e64,x
        sta $09
        jsr draw_line
LA221:
        ldx $a4f7
        lda $9e64,x
        sta $07
        sta $09
        lda $9e4d,x
        sta $08
        jmp draw_line

LA233:
        lda $a4ee
        clc
        adc $a4ec
        tax
        lda $a4ef
        clc
        adc $a4ed
        tay
        jsr dungeon_tile
        and #$0f
        rts

LA249:
        ldx $a4f7
        lda $9e42,x
        sta $06
        lda $9e43,x
        sta $08
        lda $9e58,x
        sta $07
        lda $9e59,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e42,x
        sta $08
        lda $9e63,x
        sta $09
        lda $9e64,x
        sta $07
        jsr draw_line
        ldx $a4f7
        rts

LA27C:
        ldx $a4f7
        lda $9e4d,x
        sta $06
        lda $9e4e,x
        sta $08
        lda $9e58,x
        sta $07
        lda $9e59,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e4d,x
        sta $08
        lda $9e63,x
        sta $09
        lda $9e64,x
        sta $07
        jsr draw_line
        ldx $a4f7
        rts

LA2AF:
        ldx $a4f7
        lda $9e42,x
        sta $06
        lda $9e58,x
        sta $07
        sta $09
        lda $9e4d,x
        sta $08
        jsr draw_line
        ldx $a4f7
        lda $9e4e,x
        sta $08
        lda $9e63,x
        sta $07
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e42,x
        sta $06
        lda $9e43,x
        sta $08
        jsr draw_line
        lda $a526
        cmp #$04
        bne LA2F4
        ldx $a4f7
        beq LA2FF
LA2F4:
        ldx $a4f7
        lda $9e4e,x
        sta $08
        jsr draw_line
LA2FF:
        lda $a529
        cmp #$01
        beq LA30E
        cmp #$03
        beq LA30E
        cmp #$04
        bne LA320
LA30E:
        ldx $a4f7
        lda $9e58,x
        sta $09
        lda $9e42,x
        sta $06
        sta $08
        jsr draw_line
LA320:
        lda $a52a
        cmp #$01
        beq LA32F
        cmp #$03
        beq LA32F
        cmp #$04
        bne LA346
LA32F:
        ldx $a4f7
        lda $9e4d,x
        sta $06
        sta $08
        lda $9e58,x
        sta $07
        lda $9e63,x
        sta $09
        jsr draw_line
LA346:
        rts

LA347:
        ldx $a4f7
        lda $a4fe
        beq LA360
        clc
        adc $a507
        cmp #$1e
        beq LA360
        cmp #$20
        beq LA360
        cmp #$29
        beq LA360
        rts

LA360:
        lda $9e43,x
        sta $06
        sta $08
        lda $9e63,x
        sta $07
        lda $9e59,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e4e,x
        sta $08
        jsr draw_line
        ldx $a4f7
        lda $9e63,x
        sta $09
        jmp draw_line

LA38A:
        ldx $a4f7
        lda $9e6e,x
        sta $06
        sta $08
        lda $9e96,x
        sta $07
        lda $9e59,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e78,x
        sta $08
        lda $9eaa,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9ea0,x
        sta $09
        jmp draw_line

LA3BC:
        ldx $a4f7
        lda $9e82,x
        sta $06
        sta $08
        lda $9e96,x
        sta $07
        lda $9e59,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9e8c,x
        sta $08
        lda $9eaa,x
        sta $09
        jsr draw_line
        ldx $a4f7
        lda $9ea0,x
        sta $09
        jmp draw_line

        ; +$1a98  $a3ee  (5 bytes)
        .byte $86,$24,$4c,$b0,$15
LA3F3:
        clc
        lda $a504
        adc #$09
        adc $a505
        ldx $a504
        sta $a504
        stx $a505
        rts

LA406:
        jsr LA3F3
        and #$1f
        cmp #$14
        bcs LA406
        tax
        lda $a5f9,x
        cmp #$09
        beq LA41C
        cmp #$02
        beq LA41C
        rts

LA41C:
        lda #$03
        rts

LA41F:
        pha
        txa
        cpy #$00
LA423:
        beq LA42C
        clc
        adc #$0b
        dey
        jmp LA423

LA42C:
        tay
        pla
        sta $b099,y
        rts

LA432:
        eor #$ff
        clc
        adc #$01
        rts

LA438:
        lda $a4e8
        clc
        adc $a4ec
        tax
        lda $a4e9
        clc
        adc $a4ed
        tay
        rts

; +$1af3  $a449
; A = shape number, X = shift count. Patch next_coordinate from
; the relative offset table. Stop when x and y both vanish. A zero pen
; starts a new stroke, otherwise draw from the previous point.
draw_shape:
        stx $a4f5
        asl a
        tay
        lda $a692,y
        clc
        adc #$92
        sta $a4c9
        lda $a693,y
        adc #$a6
        sta $a4ca
        ldx $a4f7
        dex
        lda $9ed2,x
        cpy #$12
        bne LA46D
        lda $9e64,x
LA46D:
        cpy #$16
        bne LA474
        lda $9e96,x
LA474:
        cpy #$1c
        bne LA47B
        lda $9ea0,x
LA47B:
        sta $a49c
LA47E:
        jsr next_coordinate
        sta $a4f2
        jsr scale_coordinate
        clc
        adc #$80
        sta $08
        jsr next_coordinate
        tax
        ora $a4f2
        bne LA496
        rts

LA496:
        txa
        jsr scale_coordinate
        clc
        adc #$5f
        sta $09
        lda $a4ee
        sta $06
        lda $a4ef
        sta $07
        jsr next_coordinate
        cmp #$00
        bne LA4B8
        lda $08
        sta $06
        lda $09
        sta $07
LA4B8:
        lda $08
        sta $a4ee
        lda $09
        sta $a4ef
        jsr draw_line
        jmp LA47E

; +$1b72  $a4c8
next_coordinate:
        lda $ffff
        inc $a4c9
        bne LA4D3
        inc $a4ca
LA4D3:
        rts

; +$1b7e  $a4d4
; Sign-extend A through successive right shifts using $A4F5.
scale_coordinate:
        clc
        cmp #$80
        bcc LA4DA
        sec
LA4DA:
        php
        ldx $a4f5
        beq LA4E6
LA4E0:
        plp
        php
        ror a
        dex
        bne LA4E0
LA4E6:
        plp
        rts

        ; +$1b92  $a4e8  (80 bytes)
        .res 80, $00
        .incbin "build/dungeon_words.bin"
        ; +$1c68  $a5be  (212 bytes)
        .byte $04,$08,$05,$02,$08,$01,$05,$04,$06,$01,$03,$07,$03,$09,$02,$06
        .byte $01,$01,$02,$03,$03,$04,$04,$05,$05,$06,$06,$06,$08,$08,$09,$09
        .byte $00, $0b, $16, "!,7BMXcn", $01, $01, $01, $01, $01
        .byte $01,$01,$05,$05,$05,$05,$01,$05,$01,$05,$05,$00,$00,$02,$09,$00
        .byte $00,$03,$03,$03,$03,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$00
        .byte $01, $04, $09, $10, $19, "$1@Qdy", $01, $01, $01, $01, $01
        .byte $01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $01,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$01,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$01,$01,$00,$01,$00,$01,$00,$01,$00,$01
        .byte $00,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$01
        .byte $00,$01,$00,$01,$00,$01,$00,$01,$01,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$01,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$01,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01
        .byte $01,$01,$01,$01
        .incbin "build/vectors.bin"
