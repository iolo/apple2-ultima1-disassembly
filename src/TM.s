; TM | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

reset_vector           = $03f2
scroll                 = $1598
flip_page              = $15ad
draw_glyph             = $15b0
random                 = $15b9
wait_key               = $15bf
sound_now              = $15cb
play_queued            = $15d1
delay                  = $15e9
check_game_disk        = $7dcc
spell                  = $7e79
weapon                 = $7e7a
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
wisdom                 = $7ed0
intelligence           = $7ed2
profession             = $7ed8
food                   = $7ee5
indent                 = $8081
advance_line           = $8089
print_indexed          = $80b8
print_inline           = $8119
print_number           = $8207
random_below           = $8254
key_count              = $8266
normalize_key          = $827d
command_index          = $82a2
advance_time           = $82e2
advance_noisy          = $82e4
refresh_stats          = $836e
restore_window         = $83a9
save_window            = $83b4
print_spell            = $83bf
no_effect              = $83eb
invalid_command        = $8407
clear_input            = $8414
message_window         = $841e
ready_item             = $8466
inventory              = $85a2
death_to_outside       = $88f8
load_file              = $b703
keyboard               = $c000
strobe                 = $c010

.org $8956  ; stored +$0000

; +$0000  $8956
overlay_entry:
        jmp enter_machine

        php
        cld
        sta $02
        lda #$08
        sta $08
        lda #$00
        sta $04
L8965:
        lsr $02
        bcc L896C
        clc
        adc $00
L896C:
        ror a
        ror $04
        dec $08
        bne L8965
        plp
        rts

        php
        cld
        sta $02
        lda #$08
        sta $08
        lda #$00
        sta $05
        sta $06
L8983:
        lsr $02
        bcc L8992
        clc
        lda $05
        adc $00
        sta $05
        lda $06
        adc $01
L8992:
        ror a
        sta $06
        ror $05
        ror $04
        dec $08
        bne L8983
        plp
        rts

        php
        cld
        sta $03
        lda #$10
        sta $08
        lda #$00
        sta $07
        sta $06
L89AD:
        lsr $03
        ror $02
        bcc L89BE
        lda $06
        clc
        adc $00
        sta $06
        lda $07
        adc $01
L89BE:
        ror a
        sta $07
        ror $06
        ror $05
        ror $04
        dec $08
        bne L89AD
        plp
        rts

L89CD:
        sta $03
        php
        cld
        lda #$10
        sta $08
        lda #$00
        sta $06
        sta $07
L89DB:
        asl $04
        rol $05
        rol $06
        rol $07
        lda $06
        sec
        sbc $02
        sta $09
        lda $07
        sbc $03
        bcc L89F8
        inc $04
        sta $07
        lda $09
        sta $06
L89F8:
        dec $08
        bne L89DB
        plp
        rts

L89FE:
        php
        cld
        pha
        and #$0f
        sta $02
        pla
        and #$f0
        lsr a
        sta $03
        lsr a
        lsr a
        adc $03
        adc $02
        plp
        rts

        php
        cld
        sty $08
        stx $09
        ldy #$00
        sty $05
        lda ($00),y
        jsr L89FE
        sta $04
        iny
        lda ($00),y
        dey
        pha
        jsr L8A44
        pla
        iny
        jsr L8A40
        lda $05
        sta ($00),y
        dey
        lda $04
        sta ($00),y
        ldx $09
        ldy $08
        plp
        rts

L8A40:
        lsr a
        lsr a
        lsr a
        lsr a
L8A44:
        and #$0f
        tax
L8A47:
        dex
        bmi L8A5C
        clc
        lda $04
        adc $8a5d,y
        sta $04
        lda $05
        adc $8a5f,y
        sta $05
        jmp L8A47

L8A5C:
        rts

        ; +$0107  $8a5d  (4 bytes)
        .byte $64,$e8,$00,$03
        sty $08
        stx $09
        ldy #$00
        sty $04
        lda ($00),y
        pha
        jsr L8AB3
        pla
        iny
        jsr L8AAF
        dey
        lda $04
        sta ($00),y
        ldx $09
        ldy $08
        rts

        sty $08
        stx $09
        ldy #$00
        sty $04
        sty $05
        lda ($00),y
        pha
        jsr L8AB3
        pla
        iny
        jsr L8AAF
        lda ($00),y
        pha
        iny
        jsr L8AB3
        pla
        iny
        jsr L8AAF
        ldy #$00
        lda $04
        sta ($00),y
        iny
        lda $05
        sta ($00),y
        ldx $09
        ldy $08
        rts

L8AAF:
        lsr a
        lsr a
        lsr a
        lsr a
L8AB3:
        php
        sed
        and #$0f
        tax
L8AB8:
        dex
        bmi L8ACD
        clc
        lda $04
        adc $8acf,y
        sta $04
        lda $05
        adc $8ad3,y
        sta $05
        jmp L8AB8

L8ACD:
        plp
        rts

        ; +$0179  $8acf  (8 bytes)
        .byte $01,$16,$56,$96,$00,$00,$02,$40

; +$0181  $8ad7
; Initialize the time machine and begin the launch narrative.
enter_machine:
        ldx #$e8
        lda #$03
        stx $7ef4
        sta $7ef5
        lda #$00
        sta $7ef2
        lda #$00
        jsr L9E95
        jsr L9E50
        lda #$00
        ldy #$ff
        jsr L9E6C
        jsr LA43C
        .byte "|", $7f, $03, "Entering the craft, thou dost|", $7f, $03, "remark upon four holes ma"
        .byte "rked:|||", $7f, $0d, "R  G  B  W|| The proper gems fit in each hole.||", $7f, $05
        .byte "Further examination leads|", $7f, $06, "thee to two discoveries:||", $7f, $02, "Ther"
        .byte "e is a button marked LAUNCH,|", $7f, $04, "and thou art locked in, with|"
        .byte $7f, $04, "nothing to do but press it!", $00
        ldx #$5e
        lda #$05
        jsr LA44B
        ldx #$73
        lda #$01
        jsr LA44B
        ldx #$88
        lda #$06
        jsr LA44B
        ldx #$9d
        lda #$07
        jsr LA44B
        jsr $87f7
        inc $25
        jsr LA43C
        .byte "|||  As soon as thou hast pressed the|large black button, li"
        .byte "ghts begin to| dance across the control screens.||", $7f, $02, "Generato"
        .byte "rs shake the very floor|", $7f, $09, "beneath thy feet.|| The small craf"
        .byte "t begins to tremble|", $7f, $05, "and rattle as thy journey|", $7f, $07, "through ti"
        .byte "me begins...", $00
        jsr $87f7
        inc $25
        jsr LA43C
        .byte "|||||| After but a few moments thou dost| feel a strong magi"
        .byte "c pulling thee|", $7f, $09, "from thy craft...", $00
        jsr $87f7
        inc $25
        jsr LA43C
        .byte "||||", $7f, $09, "...A moment later,|", $7f, $07, "thou art face to face|", $7f, $03, "with the "
        .byte "evil Mondain himself!||||", $7f, $07, "Good luck, this is it!", $00
        jsr $87f7
        inc $25
        jsr L9DCB
        lda #$02
        sta $a476
        lda #$03
        sta $a477
        lda #$00
        sta $95ab
        lda #$05
        ldy #$03
        ldx #$05
        jsr L9D15
        lda #$01
        ldy #$05
        jsr L9E6C
        ldy #$05
        lda $a3e3,y
        clc
        adc #$03
        tay
        lda #$03
        sta $a2fc,y
        lda #$04
        sta $00
        lda #$05
        sta $01
        jsr L9C1F
        lda #$10
        sta $b628
        lda #$05
        sta $b629
        jsr L9C64
        lda #$0f
        sta $b62a
        lda #$05
        sta $b62b
        jsr L9CB5
L8E5E:
        ldx #$ff
        txs
        jsr print_inline
        .byte "|", $0e, $00
L8E67:
        jsr L9844
        jsr refresh_stats
        lda food
        ora $7ee6
        beq L8E7D
        lda hit_points
        ora $7ec7
        bne L8E80
L8E7D:
        jmp death_to_outside

L8E80:
        jsr L9815
        bne L8E8E
        jsr L9808
        jsr L9BDF
        jmp L8E67

L8E8E:
        jsr command_index
        bcs L8E5E
        lda $8ea8,x
        sta $8ea0
        lda $8ea9,x
        sta $8ea1
        jsr $841d
        jsr clear_input
        jmp L8E5E

        .word do_north_8ea8
        .word do_south_8ea8
        .word do_east_8ea8
        .word do_west_8ea8
        .word do_pass_8ea8
        .word $8845
        .word do_attack_8ea8
        .word invalid_command
        .word do_cast_8ea8
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word do_get_8ea8
        .word invalid_command
        .word do_inform_8ea8
        .word invalid_command
        .word $885b
        .word invalid_command
        .word do_quit_8ea8
        .word do_ready_8ea8
        .word do_steal_8ea8
        .word do_transact_8ea8
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word do_stats_8ea8

; +$0586  $8edc
do_attack_8ea8:
        lda $7ef2
        bne L8EE4
        inc $7ef2
L8EE4:
        jsr print_inline
        .byte "with ", $00
        ldx weapon
        jsr print_indexed
        .word $7438
        lda weapon
        cmp #$04
        beq L8F04
        cmp #$08
        bcc L8F07
        cmp #$0b
        bcs L8F07
L8F04:
        jmp invalid_command

L8F07:
        jsr print_inline
        .byte $ba, $a0, $00
        jsr L916F
        beq L8F19
        cpx #$02
        beq L8F22
        jmp L8F73

L8F19:
        jsr print_inline
        .byte "pass", $00
        rts

L8F22:
        lda #$06
        jsr sound_now
        ldx #$01
        ldy #$05
        lda weapon
        cmp #$07
        beq L8F3A
        cmp #$0c
        beq L8F3A
        cmp #$0e
        bcc L8F3E
L8F3A:
        ldx #$04
        ldy #$00
L8F3E:
        stx $a47a
        sty $a47b
        lda #$80
        clc
        adc agility
        sta $c3
        jsr random
        cmp $c3
        bcs L8F73
        lda weapon
        asl a
        clc
        adc weapon
        clc
        adc strength
        jsr random_below
        bne L8F66
        lda #$01
L8F66:
        sta $7e4b
        jsr L9D5C
        cmp $a47a
        bcc L8F80
        beq L8F80
L8F73:
        jsr print_inline
        .byte "~Missed!", $00
        rts

L8F80:
        jsr print_inline
        .byte "~Hit Mondain! ", $00
        lda $7e4b
        jsr $820d
        jsr print_inline
        .byte " damage", $00
        lda #$02
        jsr sound_now
        sec
        lda $7ef4
        sbc $7e4b
        sta $7ef4
        lda $7ef5
        sbc #$00
        sta $7ef5
        lda $7ef5
        bmi L8FEE
        cmp #$01
        bne L8FC8
        lda $7ef4
        cmp #$f4
L8FC8:
        bcs L8FED
        lda $7ef5
        bmi L8FEE
        bne L8FD6
        lda $7ef4
        beq L8FEE
L8FD6:
        lda $a476
        cmp #$07
        beq L8FED
        jsr L9C93
        lda #$07
        sta $a476
        lda #$02
        sta $7ef2
        jsr L9C64
L8FED:
        rts

L8FEE:
        lda $7ef2
        bmi L8FED
        jsr L9C93
        lda #$08
        sta $a476
        lda #$ff
        sta $7ef2
        jsr L9C64
        lda $7ef5
        bpl L8FED
        jsr print_inline
        .byte "~Mondain is dead!", $00
        lda $95ab
        bne L9034
        jsr print_inline
        .byte " ...or is he?", $00
        rts

L9034:
        jsr victory_message
        .byte "||||", $7f, $05, "THOU ART VICTORIOUS!", $00

; +$06fc  $9052
; On victory load NIF into $4000. Retry on disk error. Restore reset
; vector before scrolling in the picture.
load_finale:
        jsr load_file
        .byte "NIF", $00
        jsr check_game_disk
        bcs load_finale
        lda $8954
        sta reset_vector
        lda $8955
        sta $03f3
        eor #$a5
        sta $03f4

; +$0719  $906f
; Stage 31 pages including the 30 packed image pages at $6000.
; The $90D9 loop copies rows using STUPH scanline addresses.
copy_ending:
        ldy #$00
        ldx #$1f
L9073:
        lda $4000,y
        sta $6000,y
        lda #$00
        sta $4000,y
        iny
        bne L9073
        inc $9075
        inc $9078
        inc $907d
        dex
        bpl L9073
        stx $1581
        lda #$03
        sta $6d
L9094:
        lda #$0a
        jsr sound_now
        dec $6d
        bne L9094
        jsr LA3EE
        lda #$60
        sta $80
        sta $7f
        lda #$c0
        sta $6d
L90AA:
        ldx #$bf
        lda $7f
        sta $90d3
        eor #$60
        sta $90c5
        eor #$5f
        sta $90ec
L90BB:
        lda $1200,x
        sta $90da
        lda $12c0,x
        eor #$00
        sta $90db
        lda $11ff,x
        sta $90dd
        lda $12bf,x
        eor #$00
        sta $90de
        ldy #$27
L90D9:
        lda $4000,y
        sta $2000,y
        dey
        bpl L90D9
        dex
        bne L90BB
        ldy #$27
L90E7:
        lda $6000,y
        sta $5fd0,y
        dey
        bpl L90E7
        lda $90e8
        clc
        adc #$28
        sta $90e8
        bcc L90FE
        inc $90e9
L90FE:
        jsr flip_page
        bit strobe
        dec $6d
        bne L90AA
        jsr $159e
        sta $80
        jsr $159b
        lda #$0b
        sta $25
        lda #$22
        sta $24
        ldx #$1f
L911A:
        lda $914f,x
        jsr draw_glyph
        dec $24
        dex
        bne L911A
        stx $90e8
        lda #$60
        sta $90e9
        sta $80
L912F:
        bit strobe
L9132:
        lda keyboard
        bpl L9132
        jsr flip_page
        bit strobe
        ldx #$14
L913F:
        jsr delay
        bit keyboard
        bmi L914A
        dex
        bne L913F
L914A:
        jsr flip_page
        jmp L912F

        ; +$07fa  $9150  (31 bytes)
        .byte "Press Control-RE"
        .byte "SET to restart."
L916F:
        jsr L9815
        bne L9177
        ldx #$00
        rts

L9177:
        jsr normalize_key
        cmp #$0b
        bne L919A
        jsr print_inline
        .byte "North", $00
        ldy #$00
        lda $00
        cmp $b628
        bne L91B9
        lda $01
        cmp $b629
        bcc L91B9
        ldx #$02
        rts

L919A:
        cmp #$15
        bne L91BC
        jsr print_inline
        .byte "East", $00
        ldy #$01
        lda $01
        cmp $b629
        bne L91B9
        lda $00
        cmp $b628
        bcs L91B9
        ldx #$02
        rts

L91B9:
        ldx #$01
        rts

L91BC:
        cmp #$0a
        bne L91DC
        jsr print_inline
        .byte "South", $00
        ldy #$02
        lda $00
        cmp $b628
        bne L91B9
        lda $01
        cmp $b629
        bcs L91B9
        ldx #$02
        rts

L91DC:
        cmp #$08
        bne L916F
        jsr print_inline
        .byte "West", $00
        ldy #$03
        lda $01
        cmp $b629
        bne L91B9
        lda $00
        cmp $b628
        bcc L91B9
        ldx #$02
        rts

; +$08a5  $91fb
do_cast_8ea8:
        jsr print_spell
        ldx spell
        beq L922D
        lda $7e93,x
        bne L922D
        jsr print_inline
        .byte "~Thou hast used up that spell!", $00
        jmp $8403

L922D:
        lda $7ef2
        bne L9235
        inc $7ef2
L9235:
        lda spell
        asl a
        tay
        lda $9249,y
        sta $9247
        lda $924a,y
        sta $9248
        jmp L92CE

        .word L92CE
        .word L92B7
        .word L92B7
        .word L92D9
        .word L92B7
        .word L92B7
        .word L92B7
        .word L934A
        .word L9392
        .word L93E8
        .word L9475
L925F:
        ldx spell
        beq L9267
        dec $7e93,x
L9267:
        lda profession
        cmp #$02
        beq L9275
        lda #$03
        jsr random_below
        beq L929D
L9275:
        lda spell
        cmp #$08
        beq L9287
        cmp #$09
        beq L9287
        jsr L9D5C
        cmp #$07
        bcs L929D
L9287:
        lda #$0a
        jsr sound_now
        lda intelligence
        clc
        adc #$80
        sta $c3
        jsr random
        cmp $c3
        bcs L929D
        clc
        rts

L929D:
        sec
        rts

L929F:
        lda $24
        cmp #$16
        bcc L92A8
        jsr advance_line
L92A8:
        jsr print_inline
        .byte " failed!", $00
        jmp $8403

L92B7:
        jsr print_inline
        .byte "~Not applicable!", $00
        jmp $8403

L92CE:
        jsr L925F
        bcc L92D6
        jmp L929F

L92D6:
        jmp no_effect

L92D9:
        jsr print_inline
        .byte ": ", $00
        jsr L916F
        bne L92ED
        jsr print_inline
        .byte "pass", $00
        rts

L92ED:
        txa
        pha
        jsr L925F
        bcc L92F8
        pla
        jmp L929F

L92F8:
        pla
        cmp #$02
        beq L930A
        jsr print_inline
        .byte "~Missed!", $00
        rts

L930A:
        lda intelligence
        jsr random_below
        bne L9314
        lda #$01
L9314:
        sta $7e4b
        lda weapon
        cmp #$08
        bne L9329
        lda $7e4b
        lsr a
        clc
        adc $7e4b
        jmp L9344

L9329:
        cmp #$09
        bne L9334
        lda $7e4b
        asl a
        jmp L9344

L9334:
        cmp #$0a
        bcc L9347
        cmp #$0c
        bcs L9347
        lda $7e4b
        asl a
        clc
        adc $7e4b
L9344:
        sta $7e4b
L9347:
        jmp L8F80

L934A:
        jsr L925F
        bcc L9352
        jmp L929F

L9352:
        lda #$13
        jsr random_below
        sta $b62c
        inc $b62c
        lda #$09
        jsr random_below
        sta $b62d
        inc $b62d
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda $a2fc,y
        bne L934A
        jsr L9C47
        lda $b62c
        sta $00
        lda $b62d
        sta $01
        jsr L9C1F
        jsr print_inline
        .byte "~Done", $00
        rts

L9392:
        jsr print_inline
        .byte ": ", $00
        jsr L916F
        bne L93A6
        jsr print_inline
        .byte "pass", $00
        rts

L93A6:
        tya
        pha
        jsr L925F
        pla
        bcc L93B1
        jmp L929F

L93B1:
        tay
        jsr L9436
        beq L93BA
        jmp L929F

L93BA:
        lda #$04
        ldy $b62c
        ldx $b62d
        jsr L9D15
        ldx #$04
        lda #$00
        ldy #$01
        jsr LA034
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda #$02
        sta $a2fc,y
        jsr print_inline
        .byte "~Done", $00
        rts

L93E8:
        jsr print_inline
        .byte ": ", $00
        jsr L916F
        bne L93FC
        jsr print_inline
        .byte "pass", $00
        rts

L93FC:
        tya
        pha
        jsr L925F
        bcc L9407
        pla
        jmp L929F

L9407:
        pla
        tay
        jsr L9436
        cmp #$02
        beq L9413
        jmp L929F

L9413:
        ldy $b62c
        ldx $b62d
        jsr L9D06
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda #$00
        sta $a2fc,y
        jsr print_inline
        .byte "~Done", $00
        rts

L9436:
        lda $946d,y
        sta $04
        lda $9471,y
        sta $05
        bmi L9448
        clc
        adc $01
        jmp L9451

L9448:
        sec
        and #$7f
        sta $c3
        lda $01
        sbc $c3
L9451:
        sta $b62d
        lda $04
        bmi L945E
        clc
        adc $00
        jmp L9467

L945E:
        sec
        and #$7f
        sta $c3
        lda $00
        sbc $c3
L9467:
        sta $b62c
        jmp L9DBC

        ; +$0b17  $946d  (8 bytes)
        .byte $00,$01,$00,$81,$81,$00,$01,$00
L9475:
        jsr L925F
        bcc L947D
        jmp L929F

L947D:
        jsr print_inline
        .byte "~", $22, "INTERFICIO-NUNC!", $22, "~The spell doth seem~to make him stronger"
        .byte "!", $00
        lda $7ef5
        bmi L94D5
        lda $7ef4
        adc $7ef4
        sta $7ef4
        lda $7ef5
        adc $7ef5
        sta $7ef5
L94D5:
        rts

; +$0b80  $94d6
do_get_8ea8:
        lda $95ab
        bne L94FE
        lda $7ef2
        bne L94E3
        inc $7ef2
L94E3:
        lda $00
        sta $06
        lda $01
        sta $07
        lda $b62a
        sta $08
        lda $b62b
        sta $09
        jsr LA26E
        lda $c3
        cmp #$02
        bcc L951A
L94FE:
        jsr print_inline
        .byte "...'tis nothing here!?!", $00
        rts

L951A:
        inc $95ab
        jsr L9CE4
        lda $7ec7
        lsr a
        sta $c4
        lda hit_points
        ror a
        sta $c3
        lsr $c4
        ror $c3
        lda $c3
        asl a
        sta $7e4b
        lda $c4
        rol a
        sta $7e4c
        clc
        lda $7e4b
        adc $c3
        sta $7e4b
        lda $7e4c
        adc $c4
        sta $7e4c
        lda #$05
        sta $c3
L9551:
        lda #$02
        jsr sound_now
        dec $c3
        bpl L9551
        jsr print_inline
        .byte "...", $00
        lda $7e4c
        ldx $7e4b
        jsr print_number
        jsr print_inline
        .byte " damage", $00
        sec
        lda hit_points
        sbc $7e4b
        sta hit_points
        lda $7ec7
        sbc $7e4c
        sta $7ec7
        jsr print_inline
        .byte "~The Gem is DESTROYED!", $00
        lda $7ef2
        bpl L95AA
        jmp L9034

L95AA:
        rts

        ; +$0c55  $95ab  (1 byte)
        .byte $00

; +$0c56  $95ac
do_inform_8ea8:
        lda $95ab
        beq L960B
        jsr print_inline
        .byte "~", $cd, $ef, $ee, $e4, $e1, $e9, $ee, $a7, $f3, $a0, $ed, $e1, $e7, $e9, $e3, $e1, $ec, $a0, $e1, $f5, $f2, $e1, $a0, $e4, $ef, $f4, $e8, "~", $f3, $e5, $e5, $ed, $a0, $f3, $f5, $e2, $f3, $f4, $e1, $ee, $f4, $e9, $e1, $ec, $ec, $f9, $a0, $e4, $e9, $ed, $e9, $ee, $e9, $f3, $e8, $e5, $e4, "~", $e9
        .byte $ee, $a0, $f4, $e8, $e5, $a0, $e1, $e2, $f3, $e5, $ee, $e3, $e5, $a0, $ef, $e6, $a0, $f4, $e8, $e5, $a0, $e7, $e5, $ed, $ae, $00
        rts

L960B:
        jsr print_inline
        .byte $ae, $ae, $ae, $e9, $f4, $a0, $ec, $ef, $ef, $eb, $f3, "~", $e1, $f3, $a0, $e9, $e6, $a0, $e8, $e5, $a0, $e9, $f3, $a0, $e3, $f2, $e5, $e1, $f4, $e9, $ee, $e7, $a0, $f4, $e8, $e5, $a0, $e5, $f6, $e9, $ec, "~", $e7, $e5, $ed, $bf, $a1, $00
        rts

; +$0ce9  $963f
do_quit_8ea8:
        jsr print_inline
        .byte "~", $e9, $f3, $a0, $ee, $ef, $f4, $a0, $e1, $ec, $ec, $ef, $f7, $e5, $e4, $a1, $00
        rts

; +$0cfe  $9654
do_ready_8ea8:
        jsr L9815
        jsr ready_item
        jmp L9DCB

; +$0d07  $965d
do_steal_8ea8:
        jsr print_inline
        .byte $ae, $ae, $ae, $e8, $e5, $a7, $f3, $a0, $f7, $e1, $f4, $e3, $e8, $e9, $ee, $e7, $ac, "~", $f4, $e8, $e1, $f4, $a0, $f7, $ef, $f5, $ec, $e4, $a0, $e2, $e5, $a0, $e6, $ef, $ef, $ec, $e9, $f3, $e8, $a1, $00
        rts

; +$0d34  $968a
do_transact_8ea8:
        jsr print_inline
        .byte $ae, $ae, $ae, $cd, $ef, $ee, $e4, $e1, $e9, $ee, $a0, $f7, $e9, $ec, $ec, "~", $ee, $ef, $f4, $a0, $ee, $e5, $e7, $ef, $f4, $e9, $e1, $f4, $e5, $a1, $00
        rts

; +$0d57  $96ad
do_stats_8ea8:
        jsr inventory
        lda #$00
        sta $8249
        jmp L9DCB

; +$0d62  $96b8
do_north_8ea8:
        ldx #$00
        ldy #$81
        bne L96CE

; +$0d68  $96be
do_south_8ea8:
        ldx #$00
        ldy #$01
        bne L96CE

; +$0d6e  $96c4
do_east_8ea8:
        ldx #$01
        ldy #$00
        beq L96CE

; +$0d74  $96ca
do_west_8ea8:
        ldx #$81
        ldy #$00
L96CE:
        stx $04
        sty $05
        lda $04
        bmi L96DF
        clc
        adc $00
        sta $b62c
        jmp L96EB

L96DF:
        sec
        and #$7f
        sta $c3
        lda $00
        sbc $c3
        sta $b62c
L96EB:
        lda $05
        bmi L96F8
        clc
        adc $01
        sta $b62d
        jmp L9704

L96F8:
        sec
        and #$7f
        sta $c3
        lda $01
        sbc $c3
        sta $b62d
L9704:
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda $a2fc,y
        bne L9717
        jmp L97BA

L9717:
        cmp #$03
        bne L9735
L971B:
        jsr indent
        jsr print_inline
        .byte "Blocked!", $00
        jsr scroll
        lda #$0e
        jsr sound_now
        jmp do_pass_8ea8

L9735:
        jsr L971B
        jsr L9791
        jsr print_inline
        .byte "~Burned! ", $00
        lda hit_points
        sta $04
        lda $7ec7
        sta $05
        lda #$0a
        sta $02
        lda #$00
        jsr L89CD
        lda $05
        sta $b627
        lda $04
        sta $b626
        sec
        lda hit_points
        sbc $b626
        sta hit_points
        lda $7ec7
        sbc $b627
        sta $7ec7
        ldx $b626
        lda $b627
        jsr print_number
        jsr print_inline
        .byte " points", $00
        lda #$02
        jsr sound_now
L9791:
        ldx #$08
L9793:
        lda $1200,x
        sta $97a8
        sta $97ad
        lda $12c0,x
        sta $97a9
        sta $97ae
        ldy #$26
L97A7:
        lda $2000,y
        eor #$7f
        sta $2000,y
        dey
        bne L97A7
        inx
        cpx #$98
        bcc L9793
        jmp $15e6

L97BA:
        jsr L9C47
        lda $b62c
        sta $00
        lda $b62d
        sta $01
        jsr L9C1F
        lda #$00
        jsr sound_now
        jsr do_pass_8ea8
        lda $7ef2
        bne L9800
        lda $00
        sta $06
        lda $01
        sta $07
        lda $b62a
        sta $08
        lda $b62b
        sta $09
        jsr LA26E
        lda $c3
        cmp #$02
        bcs L9800
        inc $7ef2
        jsr L9CE4
        lda #$06
        sta $a477
        jsr L9CB5
L9800:
        rts

; +$0eab  $9801
do_pass_8ea8:
        ldy #$01
        lda #$10
        jmp advance_time

L9808:
        ldy #$05
        lda #$50
        jsr advance_noisy
L980F:
        jsr play_queued
        bne L980F
        rts

L9815:
        ldx #$23
        stx $9826
L981A:
        jsr L9827
        bne L9824
        dec $9826
        bne L981A
L9824:
        tax
        rts

        ; +$0ed0  $9826  (1 byte)
        .byte $00
L9827:
        lda #$0f
        sta $9843
L982C:
        jsr LA07B
        jsr $15e3
        dec $9843
        bne L982C
        jsr $15c8
        jsr key_count
        bne L9840
        rts

L9840:
        jmp wait_key

        ; +$0eed  $9843  (1 byte)
        .byte $00
L9844:
        lda $7ef2
        bne L9872
        lda #$06
        jsr random_below
        bne L9871
        jsr print_inline
        .byte $d9, $ef, $f5, $a0, $e8, $e5, $e1, $f2, $a0, $e1, $a0, $f3, $f4, $f2, $e1, $ee, $e7, $e5, $a0, $e3, $e8, $e1, $ee, $f4, $e9, $ee, $e7, "|", $0e, $00
L9871:
        rts

L9872:
        lda $7ef2
        bpl L989B
        clc
        lda #$19
        adc $7ef4
        sta $7ef4
        lda #$00
        adc $7ef5
        sta $7ef5
        bmi L989A
        jsr L9C93
        lda #$07
        sta $a476
        jsr L9C64
        lda #$02
        sta $7ef2
L989A:
        rts

L989B:
        ldy #$00
        lda $01
        cmp $b629
        bcc L98AA
        beq L98AC
        ldy #$01
        bne L98AC
L98AA:
        ldy #$81
L98AC:
        sty $05
        ldx #$00
        lda $00
        cmp $b628
        bcc L98BD
        beq L98BF
        ldx #$01
        bne L98BF
L98BD:
        ldx #$81
L98BF:
        stx $04
        lda $7ef2
        cmp #$02
        beq L98E3
        jsr L9D5C
        cmp #$02
        bcs L98D2
        jmp L9971

L98D2:
        cmp #$07
        bcs L98E0
        lda #$02
        jsr random_below
        beq L98E0
        jmp L99E7

L98E0:
        jmp L9936

L98E3:
        lda $04
        bne L98ED
        jsr random
        jsr L9E45
L98ED:
        eor #$80
        sta $04
        lda $05
        bne L98FB
        jsr random
        jsr L9E45
L98FB:
        eor #$80
        sta $05
        jsr L9936
        bcc L9935
        lda $7ef5
        bmi L9935
        clc
        lda $7ef4
        adc #$05
        sta $7ef4
        lda $7ef5
        adc #$00
        sta $7ef5
        cmp #$01
        bne L9923
        lda $7ef4
        cmp #$f4
L9923:
        bcc L9935
        lda #$01
        sta $7ef2
        jsr L9C93
        lda #$02
        sta $a476
        jsr L9C64
L9935:
        rts

L9936:
        lda #$02
        jsr random_below
        beq L9947
        lda $04
        beq L9947
        jsr L9D98
        tay
        beq L995B
L9947:
        lda $05
        beq L9951
        jsr L9D74
        tay
        beq L995B
L9951:
        lda $04
        beq L996F
        jsr L9D98
        tay
        bne L996F
L995B:
        jsr L9C93
        lda $b62c
        sta $b628
        lda $b62d
        sta $b629
        jsr L9C64
        clc
        rts

L996F:
        sec
        rts

L9971:
        lda #$04
        jsr sound_now
        jsr print_inline
        .byte "Attacked by Mondain!~", $00
        lda $7ecc
        lsr a
        sta $c3
        lda $7e7b
        asl a
        asl a
        asl a
        clc
        adc $c3
        sta $c3
        sec
        lda #$b9
        sbc $c3
        bmi L99BF
        asl a
        sta $c3
        jsr random
        cmp $c3
        bcc L99BF
        jsr print_inline
        .byte "Missed!|", $0e, $00
        rts

L99BF:
        lda hit_points
        sta $c3
        lda $7ec7
        sta $c4
        ldy #$05
L99CB:
        lsr $c4
        ror $c3
        dey
        bne L99CB
        lda #$14
        jsr random_below
        clc
        adc $c3
        sta $7e4b
        lda $c4
        adc #$00
        sta $7e4c
        jmp L9B15

L99E7:
        jsr print_inline
        .byte "Mondain casts ", $00
        lda #$03
        jsr random_below
        asl a
        tay
        lda $9a0f,y
        sta $9a0d
        lda $9a10,y
        sta $9a0e
        jmp L9A15

        .word L9A15
        .word L9A5B
        .word L9ACD
L9A15:
        jsr print_inline
        .byte "magic missile!~", $00
        lda #$0a
        jsr sound_now
        lda wisdom
        clc
        adc intelligence
        lsr a
        sta $c3
        sec
        lda #$c3
        sbc $c3
        bmi L9A4B
        asl a
        sta $c3
        jsr random
        cmp $c3
        bcc L9A4B
        jmp L9ABF

L9A4B:
        lda #$65
        jsr random_below
        sta $7e4b
        lda #$00
        sta $7e4c
        jmp L9B15

L9A5B:
        jsr print_inline
        .byte "mind blaster!~", $00
        lda #$0a
        jsr sound_now
        lda #$64
        jsr random_below
        cmp #$46
        bcs L9A7E
        jmp L9ABF

L9A7E:
        jsr print_inline
        .byte "Hit! Stats are reduced.|", $0e, $00
        ldx #$0a
L9A9D:
        lda strength,x
        beq L9ABA
        pha
        cmp #$10
        bcs L9AA9
        lda #$10
L9AA9:
        lsr a
        lsr a
        lsr a
        lsr a
        sta $c3
        sec
        pla
        sbc $c3
        bcs L9AB7
        lda #$00
L9AB7:
        sta strength,x
L9ABA:
        dex
        dex
        bpl L9A9D
        rts

L9ABF:
        jsr print_inline
        .byte "Missed!|", $0e, $00
        rts

L9ACD:
        jsr print_inline
        .byte "psionic shock!~", $00
        jsr L9791
        lda #$0a
        jsr sound_now
        jsr L9791
        lda #$64
        jsr random_below
        cmp #$46
        bcs L9AF7
        jmp L9ABF

L9AF7:
        lda hit_points
        sta $c3
        lda $7ec7
        sta $c4
        ldy #$05
L9B03:
        lsr $c4
        ror $c3
        dey
        bne L9B03
        sty $7e4c
        lda $c3
        jsr random_below
        sta $7e4b
L9B15:
        jsr print_inline
        .byte "Hit! ", $00
        lda $7e4c
        ldx $7e4b
        jsr print_number
        jsr print_inline
        .byte " damage", $00
        lda #$02
        jsr sound_now
        lda $7e4c
        cmp $7ec7
        bne L9B45
        lda $7e4b
        cmp hit_points
L9B45:
        bcs L9B61
        jsr print_inline
        .byte "|", $0e, $00
        sec
        lda hit_points
        sbc $7e4b
        sta hit_points
        lda $7ec7
        sbc $7e4c
        sta $7ec7
        rts

L9B61:
        jsr print_inline
        .byte "~THOU ART DEAD!", $00
        lda #$00
        sta hit_points
        sta $7ec7
        jsr refresh_stats
        jsr victory_message
        .byte "||", $a0, $d4, $e8, $ef, $f5, $a0, $e8, $e1, $f3, $f4, $a0, $e2, $e5, $e5, $ee, $a0, $e4, $e5, $e6, $e5, $e1, $f4, $e5, $e4, $a0, $e2, $f9, "|", $a0, $a0, $a0, $a0, $a0, $cd, $ef, $ee, $e4, $e1, $e9, $ee, $a0, $f4, $e8, $e5, $a0, $d7, $e9, $fa, $e1, $f2, $e4, $a1, "|||", $a0, $a0, $d4
        .byte $c8, $c5, $a0, $d5, $ce, $c9, $d6, $c5, $d2, $d3, $c5, $a0, $c9, $d3, $a0, $c4, $cf, $cf, $cd, $c5, $c4, $a1, $a1, $00
        jsr restore_window
        jsr $87f7
        jmp death_to_outside

L9BDF:
        lda $7ef2
        beq L9C1E
        lda #$13
        jsr random_below
        sta $b62c
        inc $b62c
        lda #$09
        jsr random_below
        sta $b62d
        inc $b62d
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda $a2fc,y
        bne L9BDF
        lda #$09
        ldy $b62c
        ldx $b62d
        jsr L9D15
        ldx #$09
        lda #$00
        ldy #$00
        jsr LA034
L9C1E:
        rts

L9C1F:
        lda #$01
        ldy $00
        ldx $01
        jsr L9D15
        ldx #$01
        lda #$00
        ldy #$01
        jsr LA034
        lda #$01
        ldy #$01
        jsr L9E6C
        ldy $01
        lda $a3e3,y
        clc
        adc $00
        tay
        lda #$09
        sta $a2fc,y
        rts

L9C47:
        lda #$00
        ldy #$01
        jsr L9E6C
        ldy $00
        ldx $01
        jsr L9D06
        ldy $01
        lda $a3e3,y
        clc
        adc $00
        tay
        lda #$00
        sta $a2fc,y
        rts

L9C64:
        lda $a476
        ldy $b628
        ldx $b629
        jsr L9D15
        ldx $a476
        lda #$00
        ldy #$01
        jsr LA034
        lda #$01
        ldy $a476
        jsr L9E6C
        ldy $b629
        lda $a3e3,y
        clc
        adc $b628
        tay
        lda #$08
        sta $a2fc,y
        rts

L9C93:
        lda #$00
        ldy $a476
        jsr L9E6C
        ldy $b628
        ldx $b629
        jsr L9D06
        ldy $b629
        lda $a3e3,y
        clc
        adc $b628
        tay
        lda #$00
        sta $a2fc,y
        rts

L9CB5:
        lda $a477
        ldy $b62a
        ldx $b62b
        jsr L9D15
        ldx $a477
        lda #$00
        ldy #$01
        jsr LA034
        lda #$01
        ldy $a477
        jsr L9E6C
        ldy $b62b
        lda $a3e3,y
        clc
        adc $b62a
        tay
        lda #$07
        sta $a2fc,y
        rts

L9CE4:
        lda #$00
        ldy $a477
        jsr L9E6C
        ldy $b62a
        ldx $b62b
        jsr L9D06
        ldy $b62b
        lda $a3e3,y
        clc
        adc $b62a
        tay
        lda #$00
        sta $a2fc,y
        rts

L9D06:
        lda #$00
        jsr L9D15
        ldx #$00
        lda #$00
        ldy #$01
        jsr LA034
        rts

L9D15:
        sta $c3
        lda $9d2a,y
        sta $c5
        lda $9d3e,y
        sta $c6
        lda $9d52,x
        tax
        ldy $c3
        jmp LA018

        ; +$13d4  $9d2a  (50 bytes)
        .byte $00, $07, $15, "#1?M[iw", $85, $93, $a1, $af, $bd, $cb
        .byte $d9,$e7,$f5,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00, $00, $00, $00, $00, $00, $00, $01, $00, $08, $18, "(8HXh"
        .byte $78,$88
L9D5C:
        lda $00
        sta $06
        lda $01
        sta $07
        lda $b628
        sta $08
        lda $b629
        sta $09
        jsr LA26E
        lda $c3
        rts

L9D74:
        lda $05
        bmi L9D82
        clc
        adc $b629
        sta $b62d
        jmp L9D8F

L9D82:
        sec
        and #$7f
        sta $c3
        lda $b629
        sbc $c3
        sta $b62d
L9D8F:
        lda $b628
        sta $b62c
        jmp L9DBC

L9D98:
        lda $04
        bmi L9DA6
        clc
        adc $b628
        sta $b62c
        jmp L9DB3

L9DA6:
        sec
        and #$7f
        sta $c3
        lda $b628
        sbc $c3
        sta $b62c
L9DB3:
        lda $b629
        sta $b62d
        jmp L9DBC

L9DBC:
        ldy $b62d
        lda $a3e3,y
        clc
        adc $b62c
        tay
        lda $a2fc,y
        rts

L9DCB:
        jsr $15aa
        jsr L9EB5
        ldy #$00
L9DD3:
        lda ($e4),y
        sta $9e31,y
        bmi L9DE1
        lda #$00
        sta ($e4),y
        iny
        bne L9DD3
L9DE1:
        lda #$01
        ldy #$04
        jsr L9E6C
        lda #$13
        sta $b62c
L9DED:
        lda #$09
        sta $b62d
L9DF2:
        jsr L9DBC
        cmp #$02
        bne L9E13
        ldy #$04
        ldx $b62c
        lda $9d2a,x
        sta ($e8),y
        lda $9d3e,x
        sta ($ea),y
        ldx $b62d
        lda $9d52,x
        sta ($ec),y
        jsr animate
L9E13:
        dec $b62d
        bne L9DF2
        dec $b62c
        bne L9DED
        ldy #$00
L9E1F:
        lda $9e31,y
        sta ($e4),y
        bmi L9E29
        iny
        bne L9E1F
L9E29:
        lda #$00
        ldy #$04
        jsr L9E6C
        rts

        ; +$14db  $9e31  (20 bytes)
        .res 20, $00
L9E45:
        tay
        bmi L9E4D
        beq L9E4F
        lda #$01
        rts

L9E4D:
        lda #$81
L9E4F:
        rts

L9E50:
        ldx #$00
        ldy #$00
        sty $28
L9E56:
        lda $28
        sta $b400,y
        txa
        sta $b500,y
        inx
        cpx #$07
        bcc L9E68
        ldx #$00
        inc $28
L9E68:
        iny
        bne L9E56
        rts

L9E6C:
        sta $b626
        sty $b627
        jsr L9EB5
        lda $b626
        ldy $b627
        cpy #$ff
        beq L9E84
        sta ($e4),y
        jmp L9ED9

L9E84:
        ldy #$00
L9E86:
        lda ($e4),y
        bmi L9E92
        lda $b626
        sta ($e4),y
        iny
        bne L9E86
L9E92:
        jmp L9ED9

L9E95:
        asl a
        tax
        lda $9eb3,x
        sta $d2
        inx
        lda $9eb3,x
        sta $d3
        ldy #$00
        lda ($d2),y
        clc
        adc $d2
        sta $d4
        iny
        lda ($d2),y
        adc $d3
        sta $d5
        rts

        ; +$155d  $9eb3  (2 bytes)
        .byte $7c,$a4
L9EB5:
        ldy #$00
L9EB7:
        lda a:$00d6,y
        sta $b600,y
        lda ($d4),y
        clc
        adc $d2
        sta a:$00d6,y
        iny
        lda a:$00d6,y
        sta $b600,y
        lda ($d4),y
        adc $d3
        sta a:$00d6,y
        iny
        cpy #$26
        bne L9EB7
        rts

L9ED9:
        ldy #$25
L9EDB:
        lda $b600,y
        sta a:$00d6,y
        dey
        bpl L9EDB
        rts

L9EE5:
        bit $b0
        bpl L9EF4
        ldy #$06
        lda ($b2),y
        sta $b0
        iny
        lda ($b2),y
        sta $b1
L9EF4:
        ldy #$00
        lda ($b2),y
        clc
        adc $b1
        sta $b5
        lda ($b2),y
        and #$01
        sta $a005
        iny
        lda ($b2),y
        clc
        adc $b0
        sta $b4
        dec $b4
        lda #$ff
        sta $bd
        iny
        lda ($b2),y
        ror a
        bcc L9F1A
        inc $bd
L9F1A:
        lda #$ff
        sta $c5
        lda #$09
        sta L9FF8
        iny
        lda ($b2),y
        sta $9ff9
        beq L9F44
        bmi L9F32
        lda #$29
        sta L9FF8
L9F32:
        lda #$80
        sta $9f9d
        sta $9fcb
        lda #$08
        sta $9fa1
        sta $9fcf
        bpl L9F54
L9F44:
        lda #$01
        sta $9f9d
        sta $9fcb
        lda #$00
        sta $9fa1
        sta $9fcf
L9F54:
        clc
        lda #$08
        adc $b2
        sta $be
        lda #$00
        adc $b3
        sta $bf
        iny
        clc
        lda ($b2),y
        adc $b2
        sta $c1
        iny
        lda ($b2),y
        adc $b3
        sta $c2
        lda $b4
        sta $bc
        ldy #$00
        sty $c0
        sty $c4
L9F7A:
        ldx $b1
L9F7C:
        lda $12c0,x
        sta $b9
        lda $1200,x
        sta $b8
        bit $c5
        bpl L9FBC
        bit $bd
        bmi L9F90
        inc $c5
L9F90:
        ldy $c0
        bne L9FB6
        lda ($be),y
        inc $be
        bne L9F9C
        inc $bf
L9F9C:
        cmp #$01
        bcs L9FE8
        bcc L9FA2
L9FA2:
        lda ($be),y
        inc $be
        bne L9FAA
        inc $bf
L9FAA:
        sta $c0
        lda ($be),y
        sta $ba
        inc $be
        bne L9FB6
        inc $bf
L9FB6:
        dec $c0
        lda $ba
        bne L9FE8
L9FBC:
        dec $c5
        ldy $c4
        bne L9FE4
        lda ($c1),y
        inc $c1
        bne L9FCA
        inc $c2
L9FCA:
        cmp #$01
        bcs L9FE8
        bcc L9FD0
L9FD0:
        lda ($c1),y
        inc $c1
        bne L9FD8
        inc $c2
L9FD8:
        sta $c4
        lda ($c1),y
        sta $bb
        inc $c1
        bne L9FE4
        inc $c2
L9FE4:
        dec $c4
        lda $bb
L9FE8:
        cpx #$c0
        bcs L9FFC
        ldy $bc
        cpy #$28
        bcs L9FFC
        cmp #$80
        bne L9FF8
        lda #$00
L9FF8:
        ora #$00
        sta ($b8),y
L9FFC:
        inx
        cpx $b5
        beq LA004
        jmp L9F7C

LA004:
        lda #$00
        beq LA00A
        dec $c5
LA00A:
        dec $bc
        bmi LA017
        ldy $bc
        cpy $b0
        bcc LA017
        jmp L9F7A

LA017:
        rts

LA018:
        sty $b626
        stx $b627
        jsr L9EB5
        ldy $b626
        lda $c5
        sta ($e8),y
        lda $c6
        sta ($ea),y
        lda $b627
        sta ($ec),y
        jmp L9ED9

LA034:
        sta $b626
        sty $b627
        stx $a471
        jsr L9EB5
        ldy $a471
        lda $b626
        cmp #$ff
        beq LA04C
        sta ($ee),y
LA04C:
        lda ($e6),y
        ldx $b627
        beq LA05D
        cpx #$ff
        beq LA05A
        txa
        bne LA05D
LA05A:
        sec
        sbc ($ee),y
LA05D:
        sta $a470
        lda #$01
        sta ($e4),y
LA064:
        jsr animate
        lda $a475
        bne LA064
        dec $a470
        bne LA064
        ldy $a471
        lda #$00
        sta ($e4),y
        jmp L9ED9

LA07B:
        jsr L9EB5
        jsr animate
        jmp L9ED9

; +$172e  $a084
; Walk active objects, skipping zero entries until the negative sentinel.
animate:
        lda #$ff
        sta $a472
        sta $a475
LA08C:
        inc $a472
        ldy $a472
        lda ($e4),y
        beq LA08C
        bpl LA099
        rts

LA099:
        jsr LA09F
        jmp LA08C

LA09F:
        lda ($f4),y
        clc
        adc $d2
        sta $bf
        lda ($f6),y
        adc $d3
        sta $c0
        lda ($e8),y
        sta $c3
        lda ($ea),y
        sta $c4
        lda ($ee),y
        tay
        lda ($bf),y
        sta $a474
        tay
        lda ($da),y
        tax
        bpl LA0D6
        and #$3f
        sta $b9
        sec
        lda $c3
        sbc ($d8),y
        sta $c3
        lda $c4
        sbc $b9
        sta $c4
        jmp LA0E7

LA0D6:
        and #$3f
        sta $b9
        clc
        lda $c3
        adc ($d8),y
        sta $c3
        lda $c4
        adc $b9
        sta $c4
LA0E7:
        ldy $a472
        txa
        and #$40
        beq LA0FA
        lda ($ec),y
        ldy $a474
        sec
        sbc ($dc),y
        jmp LA102

LA0FA:
        lda ($ec),y
        ldy $a474
        clc
        adc ($dc),y
LA102:
        sta $b1
        lda $c3
        tax
        lda $c4
        beq LA117
        lda $b404,x
        clc
        adc #$24
        ldy $b504,x
        jmp LA11D

LA117:
        lda $b400,x
        ldy $b500,x
LA11D:
        sta $c5
        sta $b0
        sty $c6
        ldy $a474
        lda ($d6),y
        cmp #$ff
        beq LA158
        clc
        adc $c6
        sta $a473
        tay
        lda ($f8),y
        clc
        adc $d2
        sta $b2
        lda ($fa),y
        adc $d3
        sta $b3
        clc
        lda $b2
        adc #$02
        sta $c1
        lda $b3
        adc #$00
        sta $c2
        ldy #$00
        lda ($b2),y
        sta $b4
        iny
        lda ($b2),y
        sta $b5
LA158:
        ldy $a474
        lda ($de),y
        asl a
        tax
        lda $a16e,x
        sta $a16c
        lda $a16f,x
        sta $a16d
        jmp $1111  ; operand patched by the preceding table lookup

        ; +$1818  $a16e  (6 bytes)
        .byte $74,$a1,$b8,$a1,$be,$a1
        ldx #$00
LA176:
        ldy $b1
        cpy #$c0
        bcc LA18C
        lda $b4
        clc
        adc $c1
        sta $c1
        lda #$00
        adc $c2
        sta $c2
        jmp LA1AF

LA18C:
        lda $1200,y
        sta $b2
        lda $12c0,y
        sta $b3
        lda $b4
        sta $b8
        ldy $b0
LA19C:
        cpy #$28
        bcs LA1A4
        lda ($c1,x)
        sta ($b2),y
LA1A4:
        inc $c1
        bne LA1AA
        inc $c2
LA1AA:
        iny
        dec $b8
        bne LA19C
LA1AF:
        inc $b1
        dec $b5
        bne LA176
        jmp LA206

        jsr L9EE5
        jmp LA206

        ldx #$00
LA1C0:
        ldy $b1
        cpy #$c0
        bcc LA1D6
        lda $b4
        clc
        adc $c1
        sta $c1
        lda #$00
        adc $c2
        sta $c2
        jmp LA1FD

LA1D6:
        lda $1200,y
        sta $b2
        lda $12c0,y
        sta $b3
        lda $b4
        sta $b8
        ldy $b0
LA1E6:
        cpy #$28
        bcs LA1F2
        lda ($c1,x)
        and #$7f
        eor ($b2),y
        sta ($b2),y
LA1F2:
        inc $c1
        bne LA1F8
        inc $c2
LA1F8:
        iny
        dec $b8
        bne LA1E6
LA1FD:
        inc $b1
        dec $b5
        bne LA1C0
        jmp LA206

LA206:
        ldy $a472
        lda ($f0),y
        bne LA211
        lda ($f2),y
        beq LA224
LA211:
        lda ($f0),y
        bne LA21C
        sec
        lda ($f2),y
        sbc #$01
        sta ($f2),y
LA21C:
        sec
        lda ($f0),y
        sbc #$01
        sta ($f0),y
        rts

LA224:
        lda #$01
        clc
        adc ($ee),y
        cmp ($e6),y
        bcc LA22F
        lda #$00
LA22F:
        sta ($ee),y
        tay
        lda ($bf),y
        sta $a474
        tay
        lda ($e0),y
        tax
        lda ($e2),y
        ldy $a472
        sta ($f2),y
        txa
        sta ($f0),y
        cpy $a471
        bne LA24D
        inc $a475
LA24D:
        rts

; +$18f8  $a24e
draw_object:
        stx $b0
        sty $b1
        sta $b626
        jsr L9EB5
        ldy $b626
        lda ($f8),y
        clc
        adc $d2
        sta $b2
        lda ($fa),y
        adc $d3
        sta $b3
        jsr L9EE5
        jmp L9ED9

LA26E:
        sec
        lda $06
        sbc $08
        bcs LA27E
        sta $b626
        sec
        lda #$00
        sbc $b626
LA27E:
        ldy #$00
        sty $c3
        sty $c4
        tay
        tax
        inx
LA287:
        dex
        beq LA296
        tya
        clc
        adc $c3
        sta $c3
        bcc LA287
        inc $c4
        bcs LA287
LA296:
        sec
        lda $07
        sbc $09
        bcs LA2A6
        sta $b626
        sec
        lda #$00
        sbc $b626
LA2A6:
        ldy #$00
        sty $b9
        sty $ba
        tay
        tax
        inx
LA2AF:
        dex
        beq LA2BE
        tya
        clc
        adc $b9
        sta $b9
        bcc LA2AF
        inc $ba
        bcs LA2AF
LA2BE:
        clc
        lda $b9
        adc $c3
        sta $c3
        lda $ba
        adc $c4
        sta $c4
        bcc LA2D2
        lda #$ff
        sta $c3
        rts

LA2D2:
        ldy #$01
        sty $b9
        dey
        sty $ba
LA2D9:
        sec
        lda $c3
        tax
        sbc $b9
        sta $c3
        lda $c4
        sbc $ba
        sta $c4
        bcc LA2F6
        iny
        lda $b9
        adc #$01
        sta $b9
        bcc LA2D9
        inc $ba
        bcs LA2D9
LA2F6:
        sty $c3
        tya
        stx $c4
        rts

        ; +$19a6  $a2fc  (242 bytes)
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
        .byte $01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$02,$02,$02,$00,$02,$02,$02,$00,$01,$01
        .byte $00,$00,$00,$00,$00,$02,$02,$02,$02,$02,$00,$02,$00,$00,$00,$00
        .byte $00,$02,$00,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $02,$00,$00,$00,$00,$00,$02,$00,$01,$01,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00
        .byte $02,$00,$01,$01,$00,$00,$00,$00,$00,$02,$02,$02,$02,$02,$00,$02
        .byte $00,$00,$00,$00,$00,$02,$00,$01,$01,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$02,$02,$02,$00,$02,$02,$02,$00,$01,$01,$00,$00
        .res 16,0
        .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
        .byte $01, $01, $01, $01, $01, $01, $01, $00, $15, "*?Ti~", $93, $a8
        .byte $bd,$d2
LA3EE:
        ldy #$ff
        sty $00
        sty $01
        iny
        sty $07
        sty $08
LA3F9:
        lsr $01
        ror $00
        bcc LA405
        lda $01
        eor #$b4
        sta $01
LA405:
        lda $00
        sta $02
        lda $01
        and #$1f
        clc
        adc #$20
        sta $03
        lda $01
        and #$e0
        rol a
        rol a
        rol a
        rol a
        tax
        lda $a42e,x
        and ($02),y
        sta ($02),y
        inc $07
        bne LA3F9
        inc $08
        bne LA3F9
        sty $2000
        rts

        ; +$1ad8  $a42e  (8 bytes)
        .byte $ff,$bf,$df,$ef,$f7,$fb,$fd,$fe

; +$1ae0  $a436
victory_message:
        jsr message_window
        jmp LA445

LA43C:
        jsr save_window
        jsr $15aa
        jsr $15a7
LA445:
        jsr $80a1
        jmp print_inline

LA44B:
        stx $6c
        inx
        inx
        inx
        inx
        stx $6d
        ldy #$21
        sty $07
        jsr $15d4
        jsr LA463
        jsr LA463
        jsr LA463
LA463:
        ldx $6c
        stx $06
        ldx $6d
        inc $07
        ldy $07
        jmp $15da

        ; +$1b1a  $a470  (14 bytes)
        .byte $00,$00,$00,$00,$00,$ff,$00,$00,$00,$00,$00,$00,$3e,$03
        .incbin "build/time.bin"
        ; +$1e34  $a78a  (391 bytes)
        .byte $02,$24,$44,$64,$84,$a4,$c6,$e6,$06,$26,$46,$66,$86,$a8,$ca,$ec
        .byte $0e,$2e,$4e,$6e,$8e,$ae,$ce,$ee,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02
        .byte $65,$03,$7d,$03,$95,$03,$ad,$03,$c5,$03,$dd,$03,$f5,$03,$0d,$04
        .byte $18,$04,$22,$04,$2c,$04,$36,$04,$40,$04,$4a,$04,$54,$04,$5e,$04
        .byte $68,$04,$0e,$03,$26,$03,$0a,$00,$01,$02,$03,$04,$05,$06,$07,$08
        .byte $09,$0a,$0b,$0c,$0d,$0e,$0f,$10,$11,$12,$13,$14,$15,$16,$17,$00
        .res 96,0
        .byte $00,$14,$1e,$00,$00,$00,$0a,$0a,$0a,$0a,$0a,$0c,$0c,$0c,$0c,$00
        .byte $0a,$0a,$0a,$0a,$0a,$0a,$0a,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .res 16,0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$ff,$01,$01,$0a,$01,$01,$01
        .byte $08,$04,$01,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .res 48,0
        .byte "rst~", $7f, $80, $81, $89, $8d, $8e, $04, $04, $04, $04, $04, $04
        .byte $04,$04,$04,$04,$00,$01,$02,$02,$03,$02,$02,$02,$02,$03,$02,$03
        .byte $04,$05,$06,$07,$08,$09,$0a,$0b,$0a,$09,$08,$0c,$0d,$0e,$0f,$10
        .byte $11,$12,$13,$14,$15,$16,$17
