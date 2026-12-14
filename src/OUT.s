; OUT | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

scroll                 = $1598
flip_page              = $15ad
draw_view              = $15b3
random                 = $15b9
poll_command           = $15c5
sound_now              = $15cb
queue_sound            = $15ce
delay                  = $15e9
check_player_disk      = $7dcf
command_keys           = $7e53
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
wisdom                 = $7ed0
intelligence           = $7ed2
coins                  = $7ed4
profession             = $7ed8
food                   = $7ee5
location_id            = $7eed
print_nibble           = $8058
emit_char              = $8062
fresh_line             = $8078
indent                 = $8081
print_capitalized      = $80b1
print_first            = $80b6
print_indexed          = $80b8
print_inline           = $8119
binary_to_bcd          = $81ad
div_ten                = $824a
random_below           = $8254
interruptible_pause    = $826c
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
player_death           = $8870
dispatch_overlay       = $88fd
write_file             = $b724

.org $8956  ; stored +$0000

; +$0000  $8956
; Restore map coordinates to $00/01. Copy 14 pages from $6000 to
; $A900 before decompression reuses the staging area.
overlay_entry:
        lda world_x
        sta $00
        lda world_y
        sta $01
        lda #$60
        sta $80
        sta $7f
        jsr $158f
        ldx #$0e
        ldy #$00
L896D:
        lda $6000,y
        sta $a900,y
        iny
        bne L896D
        inc $896f
        inc $8972
        dex
        bne L896D
        stx $7e52
        lda $b600
        bne L898A
        jsr clear_monsters
L898A:
        jsr expand_continent
        lda hit_points
        ora $7ec7
        beq L89E8

; +$003f  $8995
; Discard the previous command stack. HP and food must both be nonzero.
; On a valid key replace the JSR operand at $89dd with the command vector.
turn:
        ldx #$ff
        txs
        jsr print_inline
        .byte "|", $0e, $00
        jsr select_avatar
L89A1:
        jsr refresh_stats
        lda hit_points
        ora $7ec7
        beq L89E5
        lda food
        ora $7ee6
        beq L89E5
        jsr timed_key
        bne L89CB
        ldy #$05
        lda #$50
        jsr advance_noisy
        jsr L96B0
        lda $24
        cmp #$02
        bcc L89A1
        bcs turn
L89CB:
        jsr command_index
        bcs L89DF
        lda $9aaa,x
        sta $89dd
        lda $9aab,x
        sta $89de
        jsr $841d
L89DF:
        jsr L96B0
        jmp turn

L89E5:
        jsr player_death
L89E8:
        ldx #$0a
L89EA:
        jsr delay
        dex
        bpl L89EA
        jsr L9461
        stx $00
        sty $01
        jsr clear_monsters
        lda #$00
        ldx vehicle
        beq L8A0C
        sta vehicle
        ldy $7e9e,x
        beq L8A0C
        dec $7e9e,x
L8A0C:
        ldx #$0f
L8A0E:
        sta $7e83,x
        dex
        bne L8A0E
        sta $7e7b
        sta weapon
        sta spell
        jsr print_inline
        .byte "~Attempting resurrection!", $00
L8A3A:
        inc hit_points
        jsr L8A5F
        lda hit_points
        cmp #$63
        bcc L8A3A
L8A47:
        inc food
        jsr L8A5F
        lda food
        cmp #$63
        bcc L8A47
        jsr clear_input
        lda #$0a
        jsr queue_sound
        jmp turn

L8A5F:
        jsr refresh_stats
        lda #$68
        jsr delay
        jmp $15e6

; +$0114  $8a6a
timed_key:
        ldx #$80
L8A6C:
        jsr poll_command
        bne L8A74
        dex
        bne L8A6C
L8A74:
        tax
        rts

; +$0120  $8a76
do_pass_9aaa:
        ldy #$05
        lda #$50
        jmp advance_time

; +$0127  $8a7d
point_at_tile:
        lda #$00
        sta $72
        lda $03
        lsr a
        ror $72
        lsr a
        ror $72
        adc #$60
        sta $73
        ldy $02
        rts

; +$013a  $8a90
ask_direction:
        jsr print_inline
        .byte ": ", $00
        jsr timed_key
        jsr normalize_key
        ldx #$03
L8A9E:
        cmp command_keys,x
        bne L8AD2
        stx $04
        jsr print_indexed
        .word $75cb
        ldx $00
        ldy $01
        stx $02
        sty $03
        ldx #$00
        ldy #$00
        dec $04
        bmi L8AC9
        dec $04
        bmi L8ACC
        dec $04
        bmi L8ACF
        dex
L8AC3:
        stx $04
        sty $05
        clc
        rts

L8AC9:
        dey
        bne L8AC3
L8ACC:
        iny
        bne L8AC3
L8ACF:
        inx
        bne L8AC3
L8AD2:
        dex
        bpl L8A9E
        jsr print_first
        .word $84c4
        sec
        rts

L8ADC:
        lda $02
        clc
        adc $04
        sta $02
        tax
        lda $03
        clc
        adc $05
        sta $03
        tay
        jsr read_tile
        cmp #$03
        beq L8AFE
        jsr find_target
        bcc L8AFE
        dec $9dc8
        bne L8ADC
        sec
L8AFE:
        rts

; +$01a9  $8aff
find_target:
        ldx $7ef6
        beq L8B34
L8B04:
        dex
        lda $7ef7,x
        cmp $02
        bne L8B31
        lda $7f47,x
        and #$3f
        cmp $03
        bne L8B31
        lda $7f97,x
        cmp #$20
        bcc L8B31
        cmp #$5a
        bcs L8B31
        lsr a
        lsr a
        adc #$fe
        sta $7ef2
        stx $6a
        stx $7ef3
        jsr L98FA
        clc
        rts

L8B31:
        txa
        bne L8B04
L8B34:
        sec
        rts

; +$01e0  $8b36
do_attack_9aaa:
        jsr print_inline
        .byte "with ", $00
        ldx weapon
        jsr print_indexed
        .word $7438
        ldx weapon
        lda $9db4,x
        bne L8B52
        jmp invalid_command

L8B52:
        sta $9dc8
        jsr ask_direction
        bcc L8B66
        rts

L8B5B:
        jsr print_inline
        .byte "~Miss!", $00
        rts

L8B66:
        lda #$06
        jsr queue_sound
        jsr L8ADC
        bcs L8B5B
        lda #$5e
        sta ($72),y
        jsr draw_view
        jsr L98F8
        lda $7f97,x
        sta ($72),y
        lda agility
        clc
        adc #$80
        sta $69
        jsr random
        cmp $69
        bcc L8B9C
        jsr print_inline
        .byte "~Missed", $00
        jmp L8C84

L8B9C:
        lda weapon
        asl a
        asl a
        asl a
        adc strength
        jsr random_below
        lsr a
        clc
        adc #$01
L8BAC:
        sta $7e4b
        lda #$00
        sta $8249
        ldx $6a
        lda $b600,x
        sec
        sbc $7e4b
        beq L8BEE
        bcc L8BEE
        sta $b600,x
        jsr print_inline
        .byte "~Hit", $00
        jsr L8C84
        lda $24
        cmp #$15
        bcc L8BD8
        jsr $807e
L8BD8:
        lda $7e4b
        jsr $820d
        jsr print_inline
        .byte " damage", $00
L8BE9:
        lda #$02
        jmp sound_now

L8BEE:
        jsr print_inline
        .byte "~Killed", $00
        jsr L8C84
        jsr L8BE9
        ldx $7ef2
        ldy $76a8,x
        lda $9686,y
        lsr a
        cmp #$02
        bcc L8C10
        jsr random_below
L8C10:
        adc $7ee7
        sta $7ee7
        bcc L8C1B
        inc $7ee8
L8C1B:
        tya
        asl a
        asl a
        jsr random_below
        clc
        adc #$0a
        pha
        tax
        lda #$00
        jsr binary_to_bcd
        lda $62
        and #$0f
        beq L8C3D
        jsr L8C71
        .byte "copper! ", $00
L8C3D:
        lda $62
        lsr a
        lsr a
        lsr a
        lsr a
        beq L8C51
        jsr L8C71
        .byte "silver! ", $00
L8C51:
        lda $63
        beq L8C5E
        jsr L8C71
        .byte "gold!", $00
L8C5E:
        pla
        clc
        adc coins
        sta coins
        bcc L8C6B
        inc $7ed5
L8C6B:
        jsr L8CC1
        jmp L8C9C

L8C71:
        pha
        lda $24
        cmp #$15
        bcc L8C7B
        jsr $807e
L8C7B:
        pla
        jsr print_nibble
        inc $24
        jmp print_inline

L8C84:
        jsr print_inline
        .byte " the ", $00
        ldx $7ef2
        jsr print_indexed
        .word $76d6
        jsr print_inline
        .byte "! ", $00
        rts

L8C9C:
        ldx $7ef3
        cpx $7ef6
        bcs L8CBF
        lda $7f97,x
        cmp #$20
        bcc L8CBF
        cmp #$5a
        bcs L8CBF
        jsr L997D
        ldx #$00
        stx $7ef2
        stx $6a
        dex
        stx $7ef3
        clc
        rts

L8CBF:
        sec
        rts

L8CC1:
        lda $7ee7
        cmp #$10
        lda $7ee8
        sbc #$27
        bcc L8CD7
        lda #$0f
        sta $7ee7
        lda #$27
        sta $7ee8
L8CD7:
        lda coins
        cmp #$10
        lda $7ed5
        sbc #$27
        bcc L8CED
        lda #$0f
        sta coins
        lda #$27
        sta $7ed5
L8CED:
        jmp refresh_stats

; +$039a  $8cf0
do_board_9aaa:
        lda vehicle
        beq L8D14
        jsr indent
        jsr print_inline
        .byte "X-it thy craft first!", $00
        jmp $840f

L8D14:
        jsr tile_under_player
        cmp #$10
        bcs L8D1F
        cmp #$08
        bcs L8D3A
L8D1F:
        jsr indent
        jsr print_inline
        .byte "nothing to Board!", $00
        jmp $840f

L8D3A:
        and #$07
        cmp #$07
        bcc L8D42
        lda #$0a
L8D42:
        sta vehicle
        pha
        jsr L9959
        jsr select_avatar
        jsr draw_view
        pla
        cmp #$03
        bcs L8D61
        jsr indent
        jsr print_inline
        .byte "Mount ", $00
L8D61:
        jsr L9A83
        lda vehicle
        cmp #$06
        beq L8D6E
        bcs L8D73
        rts

L8D6E:
        lda #$14
L8D70:
        jmp L8EFA

L8D73:
        lda $7e75
        beq L8D8B
        lda $7e76
        beq L8D8B
        lda $7e77
        beq L8D8B
        lda $7e78
        beq L8D8B
        lda #$18
        bne L8D70
L8D8B:
        jsr save_window
        jsr $15aa
        jsr $15a7
        sta $80
        jsr $80a1
        jsr print_inline
        .byte "||||", $7f, $03, "Entering the craft, thou dost|", $7f, $03, "remark upon four holes"
        .byte " marked:||", $7f, $0d, "o  o  o  o|", $7f, $0d, "R  G  B  W||", $00
        lda $7e75
        ora $7e76
        ora $7e77
        ora $7e78
        bne L8E63
        jsr print_inline
        .byte $7f, $02, "Thou canst not determine how to|", $7f, $02, "operate the craft at thi"
        .byte "s time.", $00
L8E53:
        lda #$60
        sta $80
        jsr flip_page
        jsr restore_window
        jsr interruptible_pause
        jmp $826f

L8E63:
        lda $7e75
        beq L8E6F
        ldx #$5e
        lda #$05
        jsr L8ED5
L8E6F:
        lda $7e76
        beq L8E7B
        ldx #$73
        lda #$01
        jsr L8ED5
L8E7B:
        lda $7e77
        beq L8E87
        ldx #$88
        lda #$06
        jsr L8ED5
L8E87:
        lda $7e78
        beq L8E93
        ldx #$9d
        lda #$07
        jsr L8ED5
L8E93:
        jsr print_inline
        .byte $7f, $05, "Thou hast not all the gems|", $7f, $04, "needed to operate thy craft!", $00
        jmp L8E53

L8ED5:
        stx $6c
        inx
        inx
        inx
        inx
        stx $6d
        ldy #$39
        sty $07
        jsr $15d4
        jsr L8EE7
L8EE7:
        jsr L8EED
        jsr L8EED
L8EED:
        ldx $6c
        stx $06
        ldx $6d
        inc $07
        ldy $07
        jmp $15da

L8EFA:
        ldx $00
        ldy $01
        stx world_x
        sty world_y
        pha
        ldx #$0e
        ldy #$00
L8F09:
        lda $a900,y
        sta $6000,y
        iny
        bne L8F09
        inc $8f0b
        inc $8f0e
        dex
        bne L8F09
        pla
        jmp dispatch_overlay

; +$05c9  $8f1f
do_cast_9aaa:
        jsr print_spell
        ldx spell
        bne L8F2A
        jmp L9040

L8F2A:
        lda $7e93,x
        bne L8F51
        jsr print_inline
        .byte "~You've used up that spell!", $00
        jmp $8403

L8F51:
        cpx #$03
        beq L8F7F
        cpx #$0a
        beq L8F7F
        dec $7e93,x
        jsr print_inline
        .byte "~Failed, dungeon spell only!", $00
        jmp $8403

L8F7F:
        jsr ask_direction
        bcc L8F87
        jmp turn

L8F87:
        lda #$0a
        jsr queue_sound
        ldx spell
        dec $7e93,x
        cpx #$0a
        ldx #$00
        bcc L8F99
        inx
L8F99:
        jsr print_indexed
        .word $901a
        ldx #$03
        stx $9dc8
        dex
        cpx profession
        beq L8FD5
        lda #$80
        clc
        adc wisdom
        sta $69
        jsr random
        cmp $69
        bcc L8FD5
        jsr print_inline
        .byte "Failed!", $00
L8FC3:
        jsr $8403
        jmp turn

L8FC9:
        jsr print_inline
        .byte "Miss!", $00
        jmp L8FC3

L8FD5:
        jsr L8ADC
        bcs L8FC9
        lda #$5c
        sta ($72),y
        jsr draw_view
        jsr L98F8
        lda $7f97,x
        sta ($72),y
        lda spell
        cmp #$03
        beq L8FF5
        lda #$ff
        jmp L8BAC

L8FF5:
        lda intelligence
        jsr random_below
        inc $69
        lda $69
        ldx weapon
        cpx #$08
        bcc L9017
        cpx #$0c
        bcs L9017
        asl a
        cpx #$09
        beq L9017
        clc
        adc $69
        cpx #$08
        bne L9017
        lsr a
L9017:
        jmp L8BAC

        ; +$06c4  $901a  (38 bytes)
        .byte "~", $22, "DELCIO-ERE-UI!"
        .byte $22, $a0, "~", $22, "INTERFICIO-N"
        .byte "UNC!", $22, $a0
L9040:
        jsr print_inline
        .byte "~", $22, "POTENTIS-LAUDIS!", $22, $00
        lda #$0a
        jsr queue_sound
        ldy #$0f
        lda $7ec7
        bne L907A
        cpy hit_points
        bcc L907A
        beq L907A
        sty hit_points
L906D:
        jsr print_inline
        .byte " Shazam!", $00
        rts

L907A:
        lda $7ee6
        bne L908B
        cpy food
        bcc L908B
        beq L908B
        sty food
        bne L906D
L908B:
        jsr random
        and #$03
        bne L90AD
        jsr L8C9C
        bcs L90AD
        jsr print_inline
        .byte "~Monster removed!", $00
        rts

L90AD:
        jmp no_effect

L90B0:
        lda $9dc6
        cmp #$35
        bcs L90C2
        jsr read_tile
        cmp #$03
        bcs L90C2
        inc $9dc6
        rts

L90C2:
        lda #$ff
        rts

L90C5:
        jmp invalid_command

; +$0772  $90c8
; Only tile IDs 4..7 are enterable. Save position and resolve ID via
; the resident coordinate tables before dispatching or reading a sign.
enter_location:
        ldx $00
        ldy $01
        stx world_x
        sty world_y
        jsr tile_under_player
        cmp #$04
        bcc L90C5
        cmp #$08
        bcs L90C5
        jsr print_inline
        .byte "ing...", $00
        jsr do_inform_9aaa
        lda $9dc5
        cmp #$05
        bne L90FF
        lda location_id
        ldx #$07
L90F6:
        cmp $9d9c,x
        beq L913A
        dex
        bpl L90F6
        rts

L90FF:
        cmp #$04
        bne L9107
        lda #$10
        bne L9137
L9107:
        cmp #$06
        bne L9135
        jsr L9597
        ldx $00
        ldy $01
        dey
        jsr L90B0
        sta $7eb1
        iny
        dex
        jsr L90B0
        sta $7eb2
        inx
        inx
        jsr L90B0
        sta $7eb3
        dex
        iny
        jsr L90B0
        sta $7eb4
        lda #$0c
        bne L9137
L9135:
        lda #$08
L9137:
        jmp L8EFA

L913A:
        stx $9dc4
        jsr message_window
        ldx $9dc4
        jsr print_indexed
        .word $9b6f
        jsr restore_window
        jsr clear_input
        ldx $9dc4
        ldy $9dac,x
        bmi L917F
        lda $7ea9,y
        beq L917F
        bmi L917F
        lda #$ff
        sta $7ea9,y
        jsr print_inline
        .byte "}A Quest is completed!", $00
        jsr L9235
L917F:
        ldx $9dc4
        lda $9da4,x
        bne L91E4
        cpx #$04
        bne L91D8
        cpx $7eee
        beq L919C
        ldx #$00
L9192:
        inx
        lda $7e83,x
        beq L91A2
        cpx #$0f
        bcc L9192
L919C:
        jsr no_effect
        jmp L91D8

L91A2:
        lda #$01
        sta $7e83,x
        stx $6c
        jsr print_inline
        .byte "~You find a", $00
        ldx $6c
        cpx #$03
        beq L91C2
        cpx #$08
        bne L91C7
L91C2:
        lda #$6e
        jsr emit_char
L91C7:
        inc $24
        ldx $6c
        jsr print_indexed
        .word $73c8
        lda #$21
        jsr emit_char
L91D5:
        jsr L9235
L91D8:
        lda $9dc4
        sta $7eee
        jmp interruptible_pause

L91E1:
        jmp L919C

L91E4:
        cpx $7eee
        beq L91E1
        sta $6c
        asl a
        tax
        lda hit_points,x
        sta $6d
        sec
        lda #$63
        sbc hit_points,x
        bcc L91E1
        adc #$08
        jsr div_ten
        adc hit_points,x
        cmp #$63
        bcc L9208
        lda #$63
L9208:
        sta hit_points,x
        sec
        sbc $6d
        beq L91E1
        pha
        jsr print_inline
        .byte "}Thou dost gain ", $00
        pla
        jsr print_nibble
        inc $24
        ldx $6c
        jsr print_indexed
        .word $748e
        jmp L91D5

L9235:
        lda #$07
        jsr $8437
        lda #$0a
        jsr sound_now
        jsr L9245
        jsr $8435
L9245:
        lda #$e6
        jmp delay

; +$08f4  $924a
do_fire_9aaa:
        ldx vehicle
        cpx #$04
        bne L925F
        jsr print_inline
        .byte "cannons", $00
        jmp L9278

L925F:
        cpx #$05
        beq L926E
        jsr print_inline
        .byte "what", $00
        jmp invalid_command

L926E:
        jsr print_inline
        .byte "lasers", $00
L9278:
        jsr ask_direction
        bcc L9289
        rts

L927E:
        jsr print_inline
        .byte "~Miss!", $00
        rts

L9289:
        lda #$0c
        jsr queue_sound
        lda #$03
        sta $9dc8
        jsr L8ADC
        bcs L927E
        lda #$5e
        sta ($72),y
        jsr draw_view
        jsr L98F8
        lda $7f97,x
        sta ($72),y
        jsr random
        cmp #$33
        bcs L92BC
        jsr print_inline
        .byte "~Missed", $00
        jmp L8C84

L92BC:
        ldx vehicle
        lda $9686,x
        jsr random_below
        adc #$1e
        jmp L8BAC

; +$0974  $92ca
; Q copies the live position and writes one 458-byte player record.
; The success path prints saved and returns to play.
save_player:
        ldx $00
        ldy $01
        stx world_x
        sty world_y
        jsr save_window
L92D7:
        jsr write_file
        .word $7e6d, $01ca, $7e38
        jsr check_player_disk
        bcs L92D7
        jsr print_inline
        .byte "saved.", $00
        jmp scroll

; +$099c  $92f2
do_ready_9aaa:
        jsr timed_key
        jmp ready_item

; +$09a2  $92f8
do_exit_9aaa:
        lda vehicle
        bne L9309
        jsr print_inline
        .byte " what", $00
        jmp invalid_command

L9309:
        jsr tile_under_player
        cmp #$03
        bcc L9337
L9310:
        jsr indent
        jsr print_inline
        .byte "Thou canst not leave it here!", $00
        jmp $840f

L9337:
        ldx $00
        ldy $01
        lda vehicle
        cmp #$07
        bcc L9344
        lda #$07
L9344:
        ora #$08
        jsr L9927
        bcs L9310
        lda #$00
        sta vehicle
        rts

L9351:
        ldx $00
        ldy $01
        clc
        rts

; +$0a01  $9357
do_north_9aaa:
        jsr L9351
        dey
        bcc L936D

; +$0a07  $935d
do_south_9aaa:
        jsr L9351
        iny
        bcc L936D

; +$0a0d  $9363
do_east_9aaa:
        jsr L9351
        inx
        bcc L936D

; +$0a13  $9369
do_west_9aaa:
        jsr L9351
        dex
L936D:
        jsr indent
        stx $0c
        sty $0d
        lda vehicle
        cmp #$06
        bcc L9397
        jsr print_inline
        .byte "Can't travel on land!", $00
        jmp L93D3

L9397:
        jsr read_tile
        tax
        bne L93A6
        lda vehicle
        cmp #$03
        bcs L9416
        bcc L93CE
L93A6:
        ldx #$01
        cmp #$03
        beq L93CE
        cmp #$10
        bcs L93D8
        inx
        cmp #$02
        bne L93BC
        lda vehicle
        cmp #$05
        beq L93CE
L93BC:
        ldx vehicle
        cpx #$03
        beq L93C7
        cpx #$04
        bne L9416
L93C7:
        jsr print_capitalized
        .word $757c
        ldx #$03
L93CE:
        jsr print_indexed
        .word $9b18
L93D3:
        lda #$0e
        jmp $8411

L93D8:
        pha
        jsr print_inline
        .byte "Blocked by a", $00
        pla
        sec
        sbc #$04
        lsr a
        tax
        cpx #$0e
        beq L93FB
        cpx #$10
        beq L93FB
        cpx #$13
        bne L9400
L93FB:
        lda #$6e
        jsr emit_char
L9400:
        inc $24
        cpx #$14
        bne L9409
        jsr $807e
L9409:
        jsr print_indexed
        .word $76d6
        lda #$21
        jsr emit_char
        jmp L93D3

L9416:
        ldx $0c
        ldy $0d
        stx $00
        sty $01
        jsr L9477
        ldx vehicle
        bne L942B
        jsr $8320
        ldx #$00
L942B:
        ldy $943e,x
        lda $9448,x
        ldx vehicle
        cpx #$03
        bcs L943B
        jmp advance_noisy

L943B:
        jmp advance_time

        ; +$0ae8  $943e  (21 bytes)
        .byte "PC6)!", $14, $07, $00, $00, $00, $00, $86, "qWC)"
        .byte $14,$00,$00,$00,$00
L9453:
        lda #$00
        sta $65
L9457:
        jsr L99C5
        beq L9460
        dec $65
        bne L9457
L9460:
        rts

L9461:
        lda #$00
        sta $65
L9465:
        jsr L99C5
        beq L9472
        cmp #$08
        bcs L9472
        cmp #$03
        bne L9476
L9472:
        dec $65
        bne L9465
L9476:
        rts

L9477:
        lda $00
        bmi L9481
        cmp #$4a
        bcc L9487
        bcs L9496
L9481:
        cmp #$f6
        bcs L9487
        bcc L949F
L9487:
        lda $01
        bmi L9491
        cmp #$4a
        bcc L9495
        bcs L94A8
L9491:
        cmp #$f6
        bcc L94B4
L9495:
        rts

L9496:
        inc continent
        lda #$f6
        sta $00
        bne L94BE
L949F:
        dec continent
        lda #$48
        sta $00
        bne L94BE
L94A8:
        dec continent
        dec continent
        lda #$fb
        sta $01
        bne L94BE
L94B4:
        inc continent
        inc continent
        lda #$43
        sta $01
L94BE:
        jsr clear_monsters

; +$0b6b  $94c1
; Select one of four offsets at $A900. High five bits give the run,
; low three give the terrain. Double each index for the tile renderer.
expand_continent:
        lda continent
        and #$03
        sta continent
        asl a
        tax
        lda $a900,x
        adc #$00
        sta $28
        lda $a901,x
        adc #$a9
        sta $29
        lda #$00
        sta $2a
        lda #$60
        sta $2b
        ldy #$00
L94E3:
        lda ($28),y
        beq L9503
        lsr a
        lsr a
        lsr a
        tax
        lda ($28),y
        and #$07
        asl a
L94F0:
        sta ($2a),y
        inc $2a
        bne L94F8
        inc $2b
L94F8:
        dex
        bne L94F0
        inc $28
        bne L94E3
        inc $29
        bne L94E3
L9503:
        lda continent
        lsr a
        ror a
        ror a
        sta continent_bits
        ldx $7ef6
        beq L952C
L9511:
        dex
        lda $7f47,x
        and #$c0
        cmp continent_bits
        bne L9529
        jsr L98FA
        lda ($72),y
        sta $7fe7,x
        lda $7f97,x
        sta ($72),y
L9529:
        txa
        bne L9511
L952C:
        stx $65
        ldx $00
        ldy $01
        dey
        lda $7eb1
        jsr L9911
        ldx $00
        ldy $01
        dex
        lda $7eb2
        jsr L9911
        ldx $00
        ldy $01
        inx
        lda $7eb3
        jsr L9911
        ldx $00
        ldy $01
        iny
        lda $7eb4
        jsr L9911
        ldx #$03
        lda #$ff
L955E:
        sta $7eb1,x
        dex
        bpl L955E
        jsr L9597
        lda $7eb5
        beq L9591
        lda $7ea8
        cmp #$07
        bcs L9591
L9573:
        jsr random
        and #$07
        tay
        iny
        jsr random
        and #$07
        tax
        inx
        jsr read_tile
        cmp #$02
        beq L958C
        dec $65
        bne L9573
L958C:
        lda #$0f
        jsr L9927
L9591:
        lda #$00
        sta $7eb5
        rts

L9597:
        lda #$00
        ldx #$0a
L959B:
        sta $7e9e,x
        dex
        bne L959B
        sta $9dc6
        ldx vehicle
        beq L95AF
        inc $7e9e,x
        inc $9dc6
L95AF:
        ldy $7ef6
        beq L95D1
L95B4:
        dey
        lda $7f97,y
        cmp #$20
        bcs L95CE
        cmp #$12
        bcc L95CE
        inc $9dc6
        lsr a
        cmp #$0f
        bcc L95CA
        lda #$12
L95CA:
        tax
        inc $7e96,x
L95CE:
        tya
        bne L95B4
L95D1:
        rts

L95D2:
        lda $7ef6
        cmp #$41
        bcs L9608
        jsr random
        cmp #$0c
        bcc L95EB
        and #$3f
        cmp $7ee8
        bcs L9608
        and #$07
        bne L9608
L95EB:
        sta $28
        jsr random
        and #$07
        beq L9608
        asl a
        sta $02
L95F7:
        lda #$0f
        jsr random_below
        tax
        lda $76ae,x
        cmp $02
        bcc L9609
        dec $28
        bne L95F7
L9608:
        rts

L9609:
        ldy #$00
        cpx #$04
        bcc L9617
        ldy #$02
        cpx #$09
        bcc L9617
        ldy #$01
L9617:
        sty $03
        stx $7ef2
        txa
        asl a
        adc #$10
        sta $02
        lda $00
        sbc #$09
        bpl L962A
        lda #$00
L962A:
        sta $06
        lda $00
        adc #$09
        sta $08
        lda $01
        sbc #$04
        bpl L963A
        lda #$00
L963A:
        sta $07
        lda $01
        adc #$04
        sta $09
L9642:
        jsr L99C5
        cmp $03
        bne L9642
        cpx $06
        bcc L965E
        cpx $08
        bcs L965E
        cpy $07
        bcc L965E
        cpy $09
        bcs L965E
        dec $60
        bne L9642
        rts

L965E:
        lda $02
        jsr L9927
        bcs L9685
        lda $7ee8
        ldx $7ef2
        ldy $76ae,x
        adc $9686,y
        lsr a
        cmp #$05
        bcc L967F
        pha
        jsr random_below
        pla
        sec
        adc $69
        ror a
L967F:
        ldx $7ef6
        sta $b5ff,x
L9685:
        rts

        ; +$0d30  $9686  (11 bytes)
        .byte $00, $0a, $14, $1e, "(2<FPZd"

; +$0d3b  $9691
clear_monsters:
        ldx $7ef6
        beq L96A8
L9696:
        dex
        lda $7f97,x
        cmp #$20
        bcc L96A5
        cmp #$5a
        bcs L96A5
        jsr L997D
L96A5:
        txa
        bne L9696
L96A8:
        stx $7ef2
        dex
        stx $b600
        rts

L96B0:
        jsr L95D2
        ldx $7ef6
        beq L96CD
L96B8:
        dex
        stx $6a
        lda $7f97,x
        cmp #$20
        bcc L96C9
        cmp #$5a
        bcs L96C9
        jsr L97BF
L96C9:
        ldx $6a
        bne L96B8
L96CD:
        rts

        ; +$0d78  $96ce  (11 bytes)
        .byte $00,$80,$aa,$00,$80,$c0,$e6,$e6,$e6,$e6,$e6
L96D9:
        jsr random
        ldx vehicle
        cmp $96ce,x
        bcc L96CD
        ldx $6a
        lda $7f97,x
        ldy #$00
        cmp #$30
        bcc L96FB
        ldy #$01
        cmp #$38
        beq L96F9
        cmp #$40
        bne L96FB
L96F9:
        ldy #$02
L96FB:
        sty $9dc7
        lda #$00
        sta $04
        sta $05
        lda $7ef7,x
        sta $02
        lda $00
        bmi L9717
        cmp $02
        bcc L9717
        beq L9719
        inc $04
        bcs L9719
L9717:
        dec $04
L9719:
        lda $7f47,x
        and #$3f
        sta $03
        lda $01
        bmi L972E
        cmp $03
        bcc L972E
        beq L9730
        inc $05
        bcs L9730
L972E:
        dec $05
L9730:
        jsr random
        bmi L973A
        jsr L976F
        bcc L974C
L973A:
        ldx $02
        lda $03
        clc
        adc $05
        tay
        jsr L9777
        bcc L974C
        jsr L976F
        bcs L976E
L974C:
        jsr L98F8
        lda $7fe7,x
        sta ($72),y
        lda $0c
        sta $7ef7,x
        lda $0d
        ora continent_bits
        sta $7f47,x
        jsr L98FA
        lda ($72),y
        sta $7fe7,x
        lda $7f97,x
        sta ($72),y
L976E:
        rts

L976F:
        ldy $03
        lda $02
        clc
        adc $04
        tax
L9777:
        cpx #$40
        bcs L97A4
        cpy #$40
        bcs L97A4
        cpx $00
        bne L9787
        cpy $01
        beq L97A4
L9787:
        jsr read_tile
        cmp #$08
        bcs L9794
        cmp #$04
        bcc L9794
        lda #$01
L9794:
        cmp $9dc7
        beq L97A6
        cmp #$02
        bne L97A4
        lda $9dc7
        cmp #$01
        beq L97A6
L97A4:
        sec
        rts

L97A6:
        stx $0c
        sty $0d
        clc
        rts

L97AC:
        tay
        beq L97BE
        bmi L97B4
        ldy #$01
        rts

L97B4:
        ldy #$ff
        sta $97bd
        lda #$00
        sec
        sbc #$00
L97BE:
        rts

L97BF:
        ldx $6a
        lda $7ef7,x
        sta $02
        sec
        sbc $00
        jsr L97AC
        sty $6e
        sta $04
        lda $7f47,x
        and #$3f
        sta $03
        sec
        sbc $01
        jsr L97AC
        sty $6f
        sta $05
        tay
        lda $04
        beq L97F1
        cpy #$00
        beq *+8
        cpy $04
        bne L980C
        iny
        cmp #$a8
L97F1:
        cpy #$02
        bcc L9830
        cpy #$04
        bcs L980C
        lda $7f97,x
        cmp #$28
        beq L980F
        cmp #$2c
        beq L980F
        cmp #$38
        beq L980F
        cmp #$58
        beq L980F
L980C:
        jmp L96D9

L980F:
        lda #$02
        sta $9dc8
L9814:
        sec
        lda $02
        sbc $6e
        tax
        sec
        lda $03
        sbc $6f
        tay
        stx $02
        sty $03
        jsr read_tile
        cmp #$03
        beq L980C
        dec $9dc8
        bne L9814
L9830:
        jsr fresh_line
        ldx $6a
        stx $7ef3
        lda $7f97,x
        lsr a
        lsr a
        adc #$fe
        sta $7ef2
        tax
        jsr print_capitalized
        .word $76d6
        jsr print_inline
        .byte " attacks! ", $00
        lda #$04
        jsr queue_sound
        lda #$5e
        sta $1582
        jsr draw_view
        lda $7ecc
        lsr a
        sta $69
        lda $7e7b
        asl a
        asl a
        asl a
        adc $69
        sta $69
        sec
        lda #$c8
        sbc $69
        sta $69
        jsr random
        cmp $69
        bcc L9898
        lda $24
        cmp #$17
        bcc L988A
        jsr $807e
L988A:
        jsr print_inline
        .byte "Missed!", $00
        jmp L98F2

L9898:
        lda $24
        cmp #$1a
        bcc L98A1
        jsr $807e
L98A1:
        jsr print_inline
        .byte "Hit! ", $00
        lda $24
        cmp #$15
        bcc L98B3
        jsr $807e
L98B3:
        ldx $7ef2
        lda $76a8,x
        asl a
        jsr random_below
        clc
        adc #$01
        sta $7e4b
        jsr $820d
        jsr print_inline
        .byte " damage", $00
        lda hit_points
        sec
        sbc $7e4b
        sta hit_points
        lda $7ec7
        sbc #$00
        bpl L98E7
        lda #$00
        sta hit_points
L98E7:
        sta $7ec7
        jsr refresh_stats
        lda #$02
        jsr sound_now
L98F2:
        jsr select_avatar
        jmp draw_view

L98F8:
        ldx $6a
L98FA:
        lda #$00
        sta $72
        lda $7f47,x
        and #$3f
        lsr a
        ror $72
        lsr a
        ror $72
        adc #$60
        sta $73
        ldy $7ef7,x
        rts

L9911:
        cmp #$08
        bcc L9958
        cmp #$10
        bcc L9927
        rts

        pha
        jsr L9453
        pla
        jmp L9927

        pha
        jsr L9461
        pla
L9927:
        cpx #$40
        bcs L9958
        cpy #$40
        bcs L9958
        stx $6c
        ldx $7ef6
        cpx #$50
        bcs L9958
        asl a
        sta $7f97,x
        pha
        tya
        ora continent_bits
        sta $7f47,x
        lda $6c
        sta $7ef7,x
        jsr L98FA
        lda ($72),y
        sta $7fe7,x
        pla
        sta ($72),y
        inc $7ef6
        clc
L9958:
        rts

L9959:
        ldx $00
        ldy $01
        cpx #$40
        bcs L9958
        cpy #$40
        bcs L9958
        stx $6c
        tya
        ora continent_bits
        ldx $7ef6
L996E:
        dex
        bmi L9958
        cmp $7f47,x
        bne L996E
        ldy $7ef7,x
        cpy $6c
        bne L996E
L997D:
        lda $7f47,x
        and #$c0
        cmp continent_bits
        bne L998F
        jsr L98FA
        lda $7fe7,x
        sta ($72),y
L998F:
        lda $7f97,x
        sta $60
        stx $6c
        dec $7ef6
        bne L99BB
        rts

L999C:
        lda $7ef8,x
        sta $7ef7,x
        lda $7f48,x
        sta $7f47,x
        lda $7f98,x
        sta $7f97,x
        lda $7fe8,x
        sta $7fe7,x
        lda $b601,x
        sta $b600,x
        inx
L99BB:
        cpx $7ef6
        bcc L999C
        ldx $6c
        lda $60
        rts

L99C5:
        jsr random
        and #$3f
        tay
        jsr random
        and #$3f
        tax

; +$107b  $99d1
; X,Y = world coordinates. A = undoubled terrain or zero outside 64x64.
read_tile:
        lda #$00
        cpy #$40
        bcs L99F6
        cpx #$40
        bcs L99F6
        tya
        sta $99f5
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
        txa
        tay
        lda ($72),y
        ldy #$00
L99F6:
        lsr a
        rts

; +$10a2  $99f8
tile_under_player:
        ldx $00
        ldy $01
        jsr read_tile
        sta $9dc5
        rts

; +$10ad  $9a03
do_inform_9aaa:
        jsr fresh_line
        jsr tile_under_player
        cmp #$03
        beq L9A2E
        cmp #$08
        bcc L9A30
        lda $01
        ora continent_bits
        ldx $7ef6
L9A19:
        cmp $7f46,x
        bne L9A2B
        ldy $7ef6,x
        cpy $00
        bne L9A2B
        lda $7fe6,x
        lsr a
        bpl L9A30
L9A2B:
        dex
        bne L9A19
L9A2E:
        lda #$01
L9A30:
        sta $9dc5
        cmp #$04
        bcs L9A4C
        tax
        jsr print_indexed
        .word $9ade
        ldx $9dc5
        dex
        bne L9A4B
        ldx continent
        jsr print_indexed
        .word $7831
L9A4B:
        rts

L9A4C:
        cmp #$06
        bne L9A60
        jsr print_inline
        .byte "the city of ", $00
L9A60:
        lda continent_bits
        ora $01
        ldx #$53
L9A67:
        cmp $786f,x
        bne L9A73
        ldy $78c3,x
        cpy $00
        beq L9A7A
L9A73:
        dex
        bpl L9A67
        stx location_id
        rts

L9A7A:
        stx location_id
        jsr print_indexed
        .word $7917
        rts

L9A83:
        ldx vehicle
        jsr print_indexed
        .word $757c
        rts

; +$1136  $9a8c
select_avatar:
        lda vehicle
        cmp #$0b
        bcc L9A98
        lda #$00
        sta vehicle
L9A98:
        cmp #$07
        bcc L9AA3
        lda #$0a
        sta vehicle
        lda #$07
L9AA3:
        ora #$08
        asl a
        sta $1582
        rts

        .word do_north_9aaa
        .word do_south_9aaa
        .word do_east_9aaa
        .word do_west_9aaa
        .word do_pass_9aaa
        .word $8845
        .word do_attack_9aaa
        .word do_board_9aaa
        .word do_cast_9aaa
        .word invalid_command
        .word enter_location
        .word do_fire_9aaa
        .word invalid_command
        .word invalid_command
        .word do_inform_9aaa
        .word invalid_command
        .word $885b
        .word invalid_command
        .word save_player
        .word do_ready_9aaa
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word invalid_command
        .word do_exit_9aaa
        .word $85a2
        .incbin "build/signs.bin"
        ; +$1446  $9d9c  (40 bytes)
        .byte "BA-,", $18, $17, $03, $02, $00, $03, $04, $03, $00, $05, $02, $06
        .byte $ff,$06,$ff,$04,$ff,$02,$ff,$00,$01,$01,$01,$01,$00,$01,$01,$03
        .byte $00,$00,$00,$01,$03,$01,$03,$03
