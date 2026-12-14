; CAS | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

load_cached            = $158c
scroll                 = $1598
draw_glyph             = $15b0
random                 = $15b9
wait_key               = $15bf
sound_now              = $15cb
play_queued            = $15d1
check_game_disk        = $7dcc
continent              = $7e6f
weapon                 = $7e7a
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
wisdom                 = $7ed0
coins                  = $7ed4
profession             = $7ed8
food                   = $7ee5
location_id            = $7eed
next_inline            = $8037
emit_char              = $8062
indent                 = $8081
left_margin            = $809c
print_capitalized      = $80b1
print_indexed          = $80b8
print_at               = $8115
print_inline           = $8119
print_number           = $8207
normalize_key          = $827d
command_index          = $82a2
advance_noisy          = $82e4
refresh_stats          = $836e
restore_window         = $83a9
save_window            = $83b4
invalid_command        = $8407
message_window         = $841e
ready_item             = $8466
inventory              = $85a2
print_player           = $8837
death_to_outside       = $88f8
cache_literal          = $b733

.org $8956  ; stored +$0000

; +$0000  $8956
; The first two location IDs of each continent select castle maps.
; Preserve the local index on the stack across both cached loads.
overlay_entry:
        lda #$09
        sta $01
        lda #$00
        sta $00
        sta $9e2a
        sta $7e52
        sta $9e37
        sta $9e3d
        lda location_id
L896D:
        cmp #$15
        bcc L8975
        sbc #$15
        bne L896D
L8975:
        pha
        clc
        adc continent
        adc continent
        sta $9e3b
        and #$01
        bne L898D
        lda #$06
        sec
        sbc $9e3b
        sta $9e3b
L898D:
        jsr cache_literal
        .byte "TCMAPS", $00
        lda #$40
        ldy #$00
        jsr load_cached
        jsr check_game_disk
        bcs L898D
L89A3:
        jsr cache_literal
        .byte "MAPCHARS", $00
        lda #$b0
        ldy #$00
        jsr load_cached
        jsr check_game_disk
        bcs L89A3
        pla
        asl a
        tax
        lda $4000,x
        sta $89cf
        lda $4001,x
        sta $89d0
        ldy #$03
        ldx #$00
; Read three pages from the selected map into $B400. Four trailing
; bytes extend beyond the logical record. Keep the original copy length.
L89CE:
        lda $ffff,x
        sta $b400,x
        dex
        bne L89CE
        inc $89d0
        inc $89d3
        dey
        bne L89CE
        jsr L9B06
        jmp L8A31

L89E6:
        jsr $1592
        lda #$0e
        jsr emit_char
L89EE:
        jsr refresh_stats
        jsr L8A25
        bne L8A1F
        lda #$00
        sta $9e29
        jsr indent
        lda #$20
        jsr draw_glyph
        jsr L9804
        ldy #$01
        lda #$10
        jsr advance_noisy
        jsr play_queued
        lda $9e29
        bne L89E6
        lda #$17
        sta $25
        jsr indent
        jmp L89EE

L8A1F:
        jsr command_index
        bcs L89E6
        rts

L8A25:
        ldx #$80
L8A27:
        jsr $15c2
        bne L8A2F
        dex
        bne L8A27
L8A2F:
        tax
        rts

L8A31:
        lda hit_points
        ora $7ec7
        beq L8A41
        lda food
        ora $7ee6
        bne L8A47
L8A41:
        jsr $1592
        jmp death_to_outside

L8A47:
        jsr L89E6
        lda $8a5f,x
        sta $8a57
        lda $8a60,x
        sta $8a58
        jsr $ffff  ; operand patched by the preceding table lookup
        jsr L9804
        jmp L8A31

        .word do_north_8a5f
        .word do_south_8a5f
        .word do_east_8a5f
        .word do_west_8a5f
        .word do_pass_8a5f
        .word $8845
        .word do_attack_8a5f
        .word invalid_command
        .word do_cast_8a5f
        .word do_drop_8a5f
        .word invalid_command
        .word invalid_command
        .word do_get_8a5f
        .word invalid_command
        .word do_inform_8a5f
        .word invalid_command
        .word $885b
        .word invalid_command
        .word do_quit_8a5f
        .word do_ready_8a5f
        .word do_steal_8a5f
        .word do_transact_8a5f
        .word do_unlock_8a5f
        .word invalid_command
        .word invalid_command
        .word do_stats_8a5f

; +$013d  $8a93
do_north_8a5f:
        ldx #$00
        ldy #$ff
        jmp L8AAC

; +$0144  $8a9a
do_south_8a5f:
        ldx #$00
        ldy #$01
        jmp L8AAC

; +$014b  $8aa1
do_east_8a5f:
        ldx #$01
        ldy #$00
        jmp L8AAC

; +$0152  $8aa8
do_west_8a5f:
        ldx #$ff
        ldy #$00
L8AAC:
        lda $00
        beq L8AB3
L8AB0:
        jmp L8C00

L8AB3:
        cpx #$ff
        bne L8AB0
        lda $b6bd
        cmp #$05
        bcc L8AC1
        jmp L8BFD

L8AC1:
        jsr message_window
        jsr print_inline
        .byte "~ Thou hast saved the Princess~", $00
        ldx $9e3b
        jsr print_indexed
        .word $9e63
        jsr print_inline
        .byte ".  She giveth thee~  500 hit points, pence and~", $7f, $06, "experience "
        .byte "points.~~", $00
        lda hit_points
        ldx $7ec7
        jsr L9E06
        sta hit_points
        stx $7ec7
        lda coins
        ldx $7ed5
        jsr L9E06
        sta coins
        stx $7ed5
        lda $7ee7
        ldx $7ee8
        jsr L9E06
        sta $7ee7
        stx $7ee8
        lda $7eb6
        cmp #$14
        bcc L8B78
        lda $7ee7
        cmp #$58
        lda $7ee8
        sbc #$1b
        bcs L8B7B
L8B78:
        jmp L8BFA

L8B7B:
        jsr print_inline
        .byte "  She informs thee that thou~art now ready for time travel,~"
        .byte "   and that there is a time~ machine far to the northwest!", $00
        lda #$01
        sta $7eb5
L8BFA:
        jsr L9D3E
L8BFD:
        jmp $88fb

L8C00:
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
        jsr L9BC0
        bcs L8C29
        lda #$0e
        jsr sound_now
        jsr indent
        jsr print_inline
        .byte "Blocked", $00
        jmp L8C3F

L8C29:
        ldx $00
        ldy $01
        lda #$20
        jsr L9BA8
        ldx $0c
        stx $00
        ldy $0d
        sty $01
        lda #$7b
        jsr L9BA8
L8C3F:
        ldy #$01
        lda #$10
        jsr advance_noisy
        jsr play_queued
        jmp refresh_stats

; +$02f6  $8c4c
do_pass_8a5f:
        ldy #$01
        lda #$10
        jsr advance_noisy
        jmp play_queued

; +$0300  $8c56
do_attack_8a5f:
        jsr print_inline
        .byte "with ", $00
        ldx weapon
        jsr print_indexed
        .word $7438
        ldx weapon
        cpx #$04
        beq L8C76
        cpx #$08
        bcc L8C79
        cpx #$0b
        bcs L8C79
L8C76:
        jmp invalid_command

L8C79:
        jsr print_inline
        .byte ": ", $00
        jsr L8A25
        beq L8CA4
        jsr normalize_key
        ldx #$00
        ldy #$00
        cmp #$0b
        bne L8C92
        dey
        bne L8CAE
L8C92:
        cmp #$0a
        bne L8C99
        iny
        bne L8CAE
L8C99:
        cmp #$15
        bne L8CA0
        inx
        bne L8CAE
L8CA0:
        cmp #$08
        beq L8CAD
L8CA4:
        jsr print_inline
        .byte "Pass", $00
        rts

L8CAD:
        dex
L8CAE:
        stx $04
        sty $05
        jsr command_index
        jsr $807e
        ldx weapon
        lda $9ecc,x
        sta $9e35
        lda $00
        sta $0c
        lda $01
        sta $0d
L8CC9:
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
        jsr L9BC0
        php
        cmp #$16
        bcc L8CF1
        plp
        php
        bcs L8CF1
        plp
        cmp #$30
        bcc L8CF7
        cmp #$36
        bcs L8CF7
        jmp L8D08

L8CF1:
        plp
        dec $9e35
        bne L8CC9
L8CF7:
        lda #$06
        jsr sound_now
        jsr print_inline
        .byte "Missed!", $00
        rts

L8D08:
        sec
        sbc #$30
        sta $72
        cmp #$00
        bne L8D16
        lda #$01
        sta $9e2a
L8D16:
        ldx $72
        lda #$80
        clc
        adc agility
        sta $73
        jsr random
        cmp $73
        bcs L8CF7
        lda #$01
        sta $9e2a
        lda #$06
        jsr sound_now
        jsr print_inline
        .byte "Hit ", $00
        ldx $72
        jsr print_indexed
        .word $9e3f
        jsr print_inline
        .byte "! ", $00
        lda strength
        clc
        adc weapon
        adc weapon
        adc weapon
        sta $73
L8D55:
        jsr random
        cmp #$00
        beq L8D55
        cmp $73
        bcs L8D55
        sta $73
        lda #$02
        jsr sound_now
        ldx $9e36
        bne L8D71
        lda location_id
        beq L8D84
L8D71:
        lda $b6dc,x
        sec
        sbc $73
        sta $b6dc,x
        lda $b6ec,x
        sbc #$00
        sta $b6ec,x
        bcc L8D9A
L8D84:
        lda $73
        ldx #$00
        stx $8249
        jsr $820d
        jsr print_inline
        .byte " damage", $00
        rts

L8D9A:
        lda #$ff
        sta $b6ac,x
        sta $b6bc,x
        sta $b6cc,x
        sta $b6ec,x
        jsr print_inline
        .byte "Killed!", $00
        lda $72
        cmp #$04
        bne L8DEA
        lda #$01
        sta $9e37
        jsr random
        cmp #$80
        bcs L8DC8
        inc $9e37
L8DC8:
        jsr print_inline
        .byte "~Thou hast found a key!", $00
        lda #$01
        ldx #$00
        jmp L8E0F

L8DEA:
        cmp #$00
        bne L8DF5
        lda #$14
        ldx #$00
        jmp L8E0F

L8DF5:
        cmp #$ca
        bne L8E00
        lda #$02
        ldx #$00
        jmp L8E0F

L8E00:
        cmp #$01
        bne L8E0B
        lda #$01
        ldx #$00
        jmp L8E0F

L8E0B:
        lda #$0f
        ldx #$00
L8E0F:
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
        bcc L8E33
        lda #$0f
        sta $7ee7
        lda #$27
        sta $7ee8
L8E33:
        ldx $0c
        ldy $0d
        lda #$20
        jmp L9BA8

; +$04e6  $8e3c
do_cast_8a5f:
        jsr print_inline
        .byte "-- Hmmmm... no effect?", $00
        lda #$08
        jmp sound_now

; +$0505  $8e5b
do_drop_8a5f:
        jsr print_inline
        .byte " Pence,Weapon,Armour: ", $00
        jsr L8A25
        ldx #$06
        stx $24
        ldx #$03
L8E7E:
        cmp $8e9b,x
        beq L8E86
        dex
        bne L8E7E
L8E86:
        txa
        asl a
        tay
        lda $8ea0,y
        pha
        lda $8e9f,y
        pha
        jsr print_indexed
        .word $8ff3
        jsr scroll
        inc $24
        rts

        ; +$0546  $8e9c  (11 bytes)
        .byte $50,$57,$41,$9a,$8e,$a6,$8e,$a5,$8f,$c0,$8f
        jsr print_inline
        .byte "~How much? ", $00
        jsr L9C4A
        lda $9e32
        ora $9e33
        bne L8EC2
        rts

L8EC2:
        lda coins
        cmp $9e32
        lda $7ed5
        sbc $9e33
        bcs L8EF3
        jsr print_inline
        .byte "~Thou dost not have so much!", $00
        jmp $840f

L8EF3:
        lda coins
        sec
        sbc $9e32
        sta coins
        lda $7ed5
        sbc $9e33
        sta $7ed5
        ldx $00
        ldy $01
        jsr L9BD9
        cmp #$61
        bcc L8F15
        cmp #$64
        bcc L8F1E
L8F15:
        jsr print_inline
        .byte "~Ok!", $00
        rts

L8F1E:
        pha
        jsr print_inline
        .byte "~Shazam!", $00
        lda #$0a
        jsr sound_now
        pla
        cmp #$61
        bne L8F51
L8F35:
        jsr random
        and #$07
        cmp #$06
        bcs L8F35
        asl a
        tax
        lda strength,x
        clc
        adc $9e30
        cmp #$63
        bcc L8F4D
        lda #$63
L8F4D:
        sta strength,x
        rts

L8F51:
        cmp #$62
        bne L8F6D
        lda $9e30
        ora $9e31
        bne L8F5E
        rts

L8F5E:
        jsr random
        and #$0f
        cmp #$0f
        bcs L8F5E
        tax
        inx
        inc $7e83,x
        rts

L8F6D:
        lda $9e33
        pha
        lda $9e32
        pha
        asl $9e32
        rol $9e33
        asl $9e32
        rol $9e33
        pla
        clc
        adc $9e32
        sta $9e32
        pla
        adc $9e33
        sta $9e33
        lda food
        clc
        adc $9e32
        sta food
        lda $7ee6
        adc $9e33
        sta $7ee6
        jmp L8FDC

        jsr choose_goods
        .byte $0f, $83, "~", $c8, "s"
        bmi L8FBE
        tax
        lda #$00
        sta $7e83,x
        cpx weapon
        bne L8FBE
        sta weapon
L8FBE:
        jmp L9B06

        jsr choose_goods
        .byte $05, "}~ u"
        bmi L8FBE
        tax
        lda #$00
        sta $7e7d,x
        cpx $7e7b
        bne L8FBE
        sta $7e7b
        jmp L9B06

L8FDC:
        lda food
        cmp #$0f
        lda $7ee6
        sbc #$27
        bcc L8FF2
        lda #$0f
        sta food
        lda #$27
        sta $7ee6
L8FF2:
        rts

        ; +$069d  $8ff3  (26 bytes)
        .byte "nothin", $e7, "penc", $e5, "weap"
        .byte "on", $ba, "armour", $ba

; +$06b7  $900d
; Read count, inventory pointer and name table from the caller stream.
choose_goods:
        pla
        sta $8040
        pla
        sta $8041
        jsr next_inline
        sta $90d3
        jsr next_inline
        sta $67
        jsr next_inline
        sta $68
        jsr next_inline
        sta $90cf
        jsr next_inline
        sta $90d0
        lda $8041
        pha
        lda $8040
        pha
        ldy $90d3
        ldx #$00
L903E:
        lda ($67),y
        beq L9043
        inx
L9043:
        dey
        bne L903E
        stx $69
        cpx #$00
        bne L9051
        pla
        pla
        jmp L90BC

L9051:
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
        sta $9084
        ldy #$00
        beq L908F
L907B:
        tya
        pha
        lda #$0d
        sta $24
        jsr print_inline
        .byte "a) ", $00
        pla
        jsr L90CA
        tay
        inc $25
L908F:
        cpy $90d3
        bcs L909E
        inc $9084
        iny
        lda ($67),y
        bne L907B
        beq L908F
L909E:
        jsr restore_window
        jsr wait_key
        pha
        jsr $876c
        sec
        pla
        sbc #$41
        beq L90BC
        bmi L90BC
        cmp $90d3
        bcc L90B7
        bne L90BC
L90B7:
        tay
        lda ($67),y
        bne L90C9
L90BC:
        ldy #$ff
        jsr print_inline
        .byte "none", $00
        tya
        tax
        rts

L90C9:
        tya
L90CA:
        tax
        pha
        jsr print_capitalized
        .word $0000
        pla
        rts

        ; +$077d  $90d3  (1 byte)
        .byte $0a

; +$077e  $90d4
do_get_8a5f:
        ldx $00
        ldy $01
        jsr L9BD9
        cmp #$65
        beq L90FB
        cmp #$67
        beq L90FB
        cmp #$69
        beq L90FB
        jsr print_inline
        .byte "~Nothing here", $00
        jmp invalid_command

L90FB:
        sta $72
        lda $9e3d
        bne L912E
        jsr print_inline
        .byte "~Thou hast not the king's~permission!", $00
        jmp $840f

L912E:
        dec $9e3d
        jmp L91D2

; +$07de  $9134
do_quit_8a5f:
        lda #$12
        sta $24
        jsr print_inline
        .byte " is~only allowed outdoors!", $00
        jmp $840f

; +$0803  $9159
do_ready_8a5f:
        jsr L8A25
        cmp #$53
        beq L9169
        cmp #$57
        beq L9169
        cmp #$41
        beq L9169
        rts

L9169:
        jsr ready_item
        jmp L9B06

; +$0819  $916f
do_steal_8a5f:
        ldx $00
        ldy $01
        jsr L9BD9
        cmp #$65
        beq L9196
        cmp #$67
        beq L9196
        cmp #$69
        beq L9196
        jsr print_inline
        .byte "~Nothing here", $00
        jmp invalid_command

L9196:
        sta $72
        jsr random
        cmp #$26
        bcc L91AF
        ldy $9e2a
        bne L91AF
        ldy profession
        cpy #$04
        beq L91D2
        cmp #$4d
        bcs L91D2
L91AF:
        jsr print_inline
        .byte "~Oh no! Thou wert caught!", $00
        lda #$01
        sta $9e2a
        rts

L91D2:
        jsr print_inline
        .byte "~Thou dost find~", $00
        lda $72
        cmp #$65
        bne L9204
L91EC:
        jsr L9CF1
        lsr a
        lsr a
        lsr a
        and #$07
        beq L91EC
        cmp #$06
        bcs L91EC
        tax
        inc $7e7d,x
        jsr print_indexed
        .word $7520
        rts

L9204:
        cmp #$67
        bne L9240
L9208:
        jsr random
        and #$1f
        cmp #$02
        bcc L9208
        cmp #$1f
        bcs L9208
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
        bcc L923D
        inc $7ee6
L923D:
        jmp L8FDC

L9240:
        jsr L9CFC
        lsr a
        and #$0f
        beq L9240
        cmp #$0c
        bcc L9257
        sta $72
        jsr random
        cmp #$30
        bcs L9240
        lda $72
L9257:
        pha
        lda #$61
        jsr emit_char
        pla
        pha
        cmp #$03
        beq L9267
        cmp #$08
        bne L926C
L9267:
        lda #$6e
        jsr emit_char
L926C:
        lda #$20
        jsr emit_char
        pla
        tax
        inc $7e83,x
        jsr print_indexed
        .word $73c8
        rts

; +$0926  $927c
do_transact_8a5f:
        jsr print_inline
        .byte " with King", $00
        ldx $00
        ldy $01
        jsr L9BD9
        cmp #$6c
        beq L92AA
        jsr print_inline
        .byte "~He is not here!", $00
        rts

L92AA:
        lda $9e2a
        beq L92CC
        jsr print_inline
        .byte "~He rejects thine offer!", $00
        rts

L92CC:
        ldx $9e3b
        lda $7ea9,x
        bpl L92D7
        jmp L94E7

L92D7:
        jsr print_inline
        .byte "~Dost thou offer pence~or service: ", $00
        jsr L8A25
        beq L930E
        cmp #$50
        beq L931A
        cmp #$53
        bne L930E
        jmp L93FB

L930E:
        jsr print_inline
        .byte "neither", $00
        rts

L931A:
        jsr print_inline
        .byte "pence~How much? ", $00
        jsr L9C4A
        lda $9e32
        ora $9e33
        bne L933A
        rts

L933A:
        lda coins
        cmp $9e32
        lda $7ed5
        sbc $9e33
        bcs L9368
        jsr print_inline
        .byte "~Thou hast not that much!", $00
        jmp $840f

L9368:
        lda coins
        sec
        sbc $9e32
        sta coins
        lda $7ed5
        sbc $9e33
        sta $7ed5
        lda $9e32
        sta $72
        lda $9e33
        lsr a
        sta $73
        ror $72
        lda $72
        clc
        adc $9e32
        sta $72
        lda $73
        adc $9e33
        sta $73
        jsr print_inline
        .byte "~In return I give unto~thee ", $00
        lda #$00
        sta $8249
        ldx $72
        lda $73
        jsr print_number
        jsr print_inline
        .byte " hit points!", $00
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
        bcc L93FA
        lda #$0f
        sta hit_points
        lda #$27
        sta $7ec7
L93FA:
        rts

L93FB:
        jsr print_inline
        .byte "service", $00
        ldx $9e3b
        lda $7ea9,x
        beq L9437
        jsr print_inline
        .byte "~Thou art on a quest~for me already!", $00
        rts

L9437:
        inc $7ea9,x
        jsr message_window
        ldx #$07
        ldy #$07
        lda $9e3b
        lsr a
        bcs L94B4
        jsr print_at
        .byte "Go forth and find||", $00
        ldx $9e3b
        lda $9ee2,x
        sta $24
        lda #$03
        sec
        sbc continent
        tax
        lda #$02
L946F:
        dex
        bmi L9478
        clc
        adc #$15
        jmp L946F

L9478:
        tax
        jsr print_indexed
        .word $7917
L947E:
        jsr print_inline
        .byte "||", $7f, $06, "Do not return until|", $7f, $06, "thy quest is done!", $00
        jsr L9D3E
        jmp L9B06

L94B4:
        jsr print_at
        .byte "Go now and kill a||", $00
        ldx $9e3b
        lda $9ee2,x
        sta $24
        lda continent
        asl a
        asl a
        clc
        adc continent
        adc #$1e
        tax
        jsr print_indexed
        .word $76d6
        jmp L947E

L94E7:
        jsr message_window
        ldx $9e3b
        lda #$00
        sta $7ea9,x
        jsr print_inline
        .byte "~Ah, ", $00
        jsr print_player
        jsr print_inline
        .byte "!  Thou hast~completed thy quest!~", $00
        lda $9e3b
        and #$01
        bne L959D
        jsr print_inline
        .byte "~For this I will give thee~", $00
        lda #$63
        sec
        sbc strength
        lsr a
        lsr a
        lsr a
        bne L955E
        ldx strength
        cpx #$63
        beq L955E
        lda #$01
L955E:
        sta $72
        ldx #$00
        stx $8249
        jsr $820d
        jsr print_inline
        .byte " point", $00
        lda $72
        cmp #$01
        beq L957D
        lda #$73
        jsr emit_char
L957D:
        jsr print_inline
        .byte " of strength.", $00
        lda strength
        clc
        adc $72
        sta strength
        jsr L9D3E
        jmp L9B06

L959D:
        jsr print_inline
        .byte "For this I shall tell thee~", $00
        lda continent
        asl a
        tay
        lda $95d6,y
        sta $95ce
        lda $95d7,y
        sta $95cf
        jsr $ffff  ; operand patched by the preceding table lookup
        jsr L9D3E
        jmp L9B06

        ; +$0c80  $95d6  (8 bytes)
        .byte $de,$95,$3e,$96,$9b,$96,$f4,$96
        jsr print_inline
        .byte "that it requires all four gems~to launch a time machine!~~Th"
        .byte "e king gives thee a red gem.", $00
        inc $7e75
        rts

        jsr print_inline
        .byte "that the time machine must be~used in order to win!~~The kin"
        .byte "g gives thee a~green gem!", $00
        inc $7e76
        rts

        jsr print_inline
        .byte "the princess will help a~space ace through time!~~The king g"
        .byte "ives thee a~blue gem!", $00
        inc $7e77
        rts

        jsr print_inline
        .byte "to take nine items from my~storerooms - but only nine!~~The "
        .byte "king also gives thee a~white gem!", $00
        inc $7e78
        lda #$09
        sta $9e3d
        rts

; +$0e08  $975e
do_unlock_8a5f:
        ldx $00
        ldy $01
        jsr L9BD9
        cmp #$6a
        beq L9779
        cmp #$6b
        beq L9783
        jsr print_inline
        .byte " what", $00
        jmp invalid_command

L9779:
        lda $9e37
        cmp #$01
        beq L97C3
        jmp L978A

L9783:
        lda $9e37
        cmp #$02
        beq L97C3
L978A:
        jsr print_inline
        .byte "~Thou hast not ", $00
        lda $9e37
        beq L97B4
        jsr print_inline
        .byte "the~correct", $00
        jmp L97B9

L97B4:
        lda #$61
        jsr emit_char
L97B9:
        jsr print_inline
        .byte " key!", $00
        rts

L97C3:
        ldy $01
        dey
        lda $9ea8,y
        clc
        adc #$00
        sta $97dc
        lda $9eba,y
        adc #$b4
        sta $97dd
        ldx $00
        lda #$60
        sta $ffff,x
        jsr print_inline
        .byte "~The door is open!", $00
        ldx $00
        ldy $01
        dey
        lda #$20
        jmp L9BA8

; +$0ea8  $97fe
do_stats_8a5f:
        jsr inventory
        jmp L9B06

L9804:
        lda $9e2a
        bne L980C
        jmp L99E4

L980C:
        ldx #$01
        jsr L9D47
        cmp #$02
        bcc L9868
        ldx #$00
        lda $00
        cmp $b6bd
        beq L9824
        bmi L9823
        inx
        bne L9824
L9823:
        dex
L9824:
        ldy #$00
        lda $01
        cmp $b6cd
        beq L9833
        bmi L9832
        iny
        bne L9833
L9832:
        dey
L9833:
        stx $04
        sty $05
        lda $b6bd
        clc
        adc $04
        sta $0c
        tax
        lda $b6cd
        clc
        adc $05
        sta $0d
        tay
        jsr L9BC0
        bcc L9868
        ldx $b6bd
        ldy $b6cd
        lda #$20
        jsr L9BA8
        ldx $0c
        stx $b6bd
        ldy $0d
        sty $b6cd
        lda #$5f
        jsr L9BA8
L9868:
        ldx #$0f
        stx $9e2b
L986D:
        ldx $9e2b
        lda $b6ac,x
        cmp #$03
        beq L987A
        jmp L992A

L987A:
        jsr L9D47
        cmp #$02
        bcs L9884
        jmp L9933

L9884:
        cmp #$08
        bcc L988B
        jmp L992A

L988B:
        ldy #$00
        ldx $9e2b
        lda $00
        cmp $b6bc,x
        beq L989D
        bmi L989C
        iny
        bne L989D
L989C:
        dey
L989D:
        sty $04
        ldy #$00
        lda $01
        cmp $b6cc,x
        beq L98AE
        bmi L98AD
        iny
        bne L98AE
L98AD:
        dey
L98AE:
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
        sta $9e3e
L98C8:
        lda $9e3e
        bmi L98E6
        ldx $9e2b
        lda $b6bc,x
        tax
        ldy $0d
        jsr L9BC0
        bcc L991E
        ldx $9e2b
        lda $b6bc,x
        sta $0c
        jmp L98FB

L98E6:
        ldx $9e2b
        ldy $b6cc,x
        ldx $0c
        jsr L9BC0
        bcc L991E
        ldx $9e2b
        ldy $b6cc,x
        sty $0d
L98FB:
        ldx $9e2b
        ldy $b6cc,x
        lda $b6bc,x
        tax
        lda #$20
        jsr L9BA8
        ldx $9e2b
        lda $0d
        sta $b6cc,x
        tay
        lda $0c
        sta $b6bc,x
        tax
        lda #$2f
        jsr L9BA8
L991E:
        lda $9e3e
        eor #$ff
        sta $9e3e
        and #$01
        beq L98C8
L992A:
        dec $9e2b
        bmi L9932
        jmp L986D

L9932:
        rts

L9933:
        jsr $15a4
        jsr $1592
        jsr print_inline
        .byte " Attacked by guard!~", $00
        lda #$04
        jsr sound_now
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
        sta $72
        sta $9e29
        jsr random
        cmp $72
        bcs L998F
        jsr print_inline
        .byte "Missed!", $00
        jmp L992A

L998F:
        lda $7ec7
        asl a
        asl a
        clc
        adc #$14
        sta $72
L9999:
        jsr random
        cmp #$00
        beq L9999
        cmp $72
        bcs L9999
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
        bcs L99E1
        jmp L8A41

L99E1:
        jmp L992A

L99E4:
        ldy #$0f
        sty $9e2b
L99E9:
        lda $b6ac,y
        cmp #$04
        bne L99F6
        jsr L9A06
        jmp L99FD

L99F6:
        cmp #$02
        bne L99FD
        jsr L9ACA
L99FD:
        dec $9e2b
        ldy $9e2b
        bpl L99E9
        rts

L9A06:
        jsr L9C37
        ldx $0c
        ldy $0d
        jsr L9BC0
        bcc L9A15
        jmp L9AA7

L9A15:
        cmp #$2f
        beq L9A55
        jsr random
        cmp #$28
        bcs L9A54
        inc $9e29
        jsr $1592
        jsr print_inline
        .byte " Gwino the Jester sings:~I've got the key!", $00
L9A54:
        rts

L9A55:
        lda #$00
        sta $72
        ldx #$0f
L9A5B:
        lda $7e83,x
        beq L9A6A
        cpx weapon
        beq L9A6A
        dec $7e83,x
        inc $72
L9A6A:
        dex
        bne L9A5B
        lda #$80
        clc
        adc wisdom
        sta $73
        jsr random
        cmp $73
        bcs L9AA6
        lda $72
        beq L9AA6
        inc $9e29
        jsr $1592
        jsr print_inline
        .byte " The jester stole something!", $00
L9AA6:
        rts

L9AA7:
        ldy $9e2b
        ldx $b6bc,y
        lda $b6cc,y
        tay
        lda #$20
        jsr L9BA8
        ldy $9e2b
        lda $0c
        sta $b6bc,y
        tax
        lda $0d
        sta $b6cc,y
        tay
        lda #$5c
        jmp L9BA8

L9ACA:
        jsr L9C37
        ldx $0c
        ldy $0d
        jsr L9BC0
        bcs L9AD7
        rts

L9AD7:
        ldy $9e2b
        ldx $b6bc,y
        lda $b6cc,y
        tay
        lda #$20
        jsr L9BA8
        ldy $9e2b
        lda $0c
        sta $b6bc,y
        tax
        lda $0d
        sta $b6cc,y
        tay
        lda #$5f
        jmp L9BA8

; +$11a4  $9afa
do_inform_8a5f:
        jsr $1592
        ldx location_id
        jsr print_indexed
        .word $7917
        rts

L9B06:
        jsr $15a7
        jsr L9B6E
        lda #$00
        sta $9b1a
        lda #$b4
        sta $9b1b
L9B16:
        jsr left_margin
L9B19:
        lda $b400
        jsr emit_char
        inc $9b1a
        bne L9B27
        inc $9b1b
L9B27:
        lda $24
        cmp #$26
        bne L9B19
        inc $25
        lda $25
        cmp #$13
        bne L9B16
        jsr L9B6E
        jsr $15a7
        lda $00
        sta $24
        lda $01
        sta $25
        inc $25
        lda #$7b
        jsr emit_char
        ldy #$0f
L9B4C:
        lda $b6bc,y
        sta $24
        lda $b6cc,y
        sta $25
        inc $25
        lda $b6ac,y
        bmi L9B68
        sty $72
        tax
        lda $9edc,x
        jsr emit_char
        ldy $72
L9B68:
        dey
        bpl L9B4C
        jmp $15a4

L9B6E:
        ldx #$00
L9B70:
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
        bne L9B70
        rts

L9BA8:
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

L9BC0:
        jsr L9BD9
        bcs L9BC6
        rts

L9BC6:
        lda $00
        cmp $72
        bne L9BD6
        lda $01
        cmp $73
        bne L9BD6
        lda #$2f
        clc
        rts

L9BD6:
        tya
        sec
        rts

L9BD9:
        cpx #$26
        bcc L9BE1
L9BDD:
        lda #$60
        clc
        rts

L9BE1:
        cpy #$12
        bcs L9BDD
        lda $9ea8,y
        clc
        adc #$00
        sta $9bf7
        lda $9eba,y
        adc #$b4
        sta $9bf8
        lda $ffff,x
        cmp #$60
        bcs L9BFE
        rts

L9BFE:
        stx $72
        sty $73
        ldx #$0f
        tay
L9C05:
        lda $b6bc,x
        cmp $72
        bne L9C1D
        lda $b6cc,x
        cmp $73
        bne L9C1D
        stx $9e36
        lda $b6ac,x
        clc
        adc #$30
        rts

L9C1D:
        dex
        bpl L9C05
        tya
        sec
        rts

L9C23:
        jsr random
        cmp #$55
        bcs L9C2D
        lda #$ff
        rts

L9C2D:
        cmp #$aa
        bcs L9C34
        lda #$00
        rts

L9C34:
        lda #$01
        rts

L9C37:
        jsr L9C23
        clc
        adc $b6bc,y
        sta $0c
        jsr L9C23
        clc
        adc $b6cc,y
        sta $0d
        rts

L9C4A:
        lda #$00
        sta $9e32
        sta $9e33
        sta $9e30
        sta $9e31
        sta $9e34
L9C5B:
        jsr $15c2
        beq L9C5B
        cmp #$0d
        bne L9C6F
        lda $9e34
        bne L9C6E
        jsr print_inline
        .byte "0", $00
L9C6E:
        rts

L9C6F:
        cmp #$08
        beq L9C77
        cmp #$7f
        bne L9C8F
L9C77:
        lda $9e34
        beq L9C5B
        dec $9e34
        ldx #$05
L9C81:
        lda $9e2c,x
        sta $9e2e,x
        dex
        bpl L9C81
        dec $24
        jmp L9C5B

L9C8F:
        cmp #$30
        bcc L9C5B
        cmp #$3a
        bcs L9C5B
        pha
        jsr emit_char
        pla
        sec
        sbc #$30
        pha
        ldx #$00
L9CA2:
        lda $9e2e,x
        sta $9e2c,x
        inx
        cpx #$06
        bne L9CA2
        asl $9e32
        rol $9e33
        lda $9e33
        pha
        lda $9e32
        pha
        asl $9e32
        rol $9e33
        asl $9e32
        rol $9e33
        pla
        clc
        adc $9e32
        sta $9e32
        pla
        adc $9e33
        sta $9e33
        pla
        clc
        adc $9e32
        sta $9e32
        bcc L9CE3
        inc $9e33
L9CE3:
        inc $9e34
        lda $9e34
        cmp #$04
        bcs L9CF0
        jmp L9C5B

L9CF0:
        rts

L9CF1:
        jsr random
L9CF4:
        sta $72
        sta $9e38
        jmp L9D0C

L9CFC:
        jsr random
        pha
        jsr L9CF4
        sta $72
        pla
        sta $9e38
        jmp L9D0C

L9D0C:
        lda #$00
        sta $73
        sta $9e39
        sta $9e3a
        ldx #$07
L9D18:
        lda $9e38
        and #$01
        bne L9D30
        lda $9e39
        clc
        adc $72
        sta $9e39
        lda $9e3a
        adc $73
        sta $9e3a
L9D30:
        lsr $9e38
        asl $72
        rol $73
        dex
        bne L9D18
        lda $9e3a
        rts

L9D3E:
        jsr $15a4
        jsr $1592
        jmp $87fa

L9D47:
        stx $9e24
        lda $b6bc,x
        cmp #$ff
        beq L9DC9
        lda $00
        cmp #$ff
        beq L9DC9
        sec
        sbc $b6bc,x
        bcs L9D66
        sta $9e3c
        sec
        lda #$00
        sbc $9e3c
L9D66:
        ldy #$00
        sty $9e25
        sty $9e26
        tay
        tax
        inx
L9D71:
        dex
        beq L9D83
        tya
        clc
        adc $9e25
        sta $9e25
        bcc L9D71
        inc $9e26
        bcs L9D71
L9D83:
        ldx $9e24
        lda $01
        sec
        sbc $b6cc,x
        bcs L9D97
        sta $9e3c
        sec
        lda #$00
        sbc $9e3c
L9D97:
        ldy #$00
        sty $9e27
        sty $9e28
        tay
        tax
        inx
L9DA2:
        dex
        beq L9DB4
        tya
        clc
        adc $9e27
        sta $9e27
        bcc L9DA2
        inc $9e28
        bcs L9DA2
L9DB4:
        clc
        lda $9e27
        adc $9e25
        sta $9e25
        lda $9e28
        adc $9e26
        sta $9e26
        bcc L9DCF
L9DC9:
        lda #$ff
        sta $9e25
        rts

L9DCF:
        ldy #$01
        sty $9e27
        dey
        sty $9e28
L9DD8:
        sec
        lda $9e25
        tax
        sbc $9e27
        sta $9e25
        lda $9e26
        sbc $9e28
        sta $9e26
        bcc L9DFE
        iny
        lda $9e27
        adc #$01
        sta $9e27
        bcc L9DD8
        inc $9e28
        bcs L9DD8
L9DFE:
        sty $9e25
        stx $9e26
        tya
        rts

L9E06:
        clc
        adc #$f4
        sta $72
        txa
        adc #$01
        sta $73
        lda $72
        cmp #$0f
        lda $73
        sbc #$27
        bcc L9E1F
        lda #$0f
        ldx #$27
        rts

L9E1F:
        lda $72
        ldx $73
        rts

        ; +$14ce  $9e24  (27 bytes)
        .res 27, $00
        .incbin "build/court.bin"
        ; +$1552  $9ea8  (66 bytes)
        .byte $00,$26,$4c,$72,$98,$be,$e4,$0a,$30,$56,$7c,$a2,$c8,$ee,$14,$3a
        .byte $60,$86,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01
        .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01
        .byte $03, $01, $03, $03, $1e, "__/\_", $04, $07, $03, $07, $08, $0c
        .byte $02,$0b
