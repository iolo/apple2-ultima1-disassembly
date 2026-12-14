; SPA | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

scroll                 = $1598
draw_glyph             = $15b0
random                 = $15b9
scan_key               = $15bc
wait_key               = $15bf
sound_now              = $15cb
delay                  = $15e9
vehicle                = $7e7c
coins                  = $7ed4
print_nibble           = $8058
emit_char              = $8062
fresh_line             = $8078
indent                 = $8081
print_inline           = $8119
print_number           = $8207
key_count              = $8266
interruptible_pause    = $826c
normalize_key          = $827d
command_index          = $82a2
advance_time           = $82e2
restore_window         = $83a9
save_window            = $83b4
invalid_command        = $8407
clear_input            = $8414
message_window         = $841e
ready_item             = $8466
inventory              = $85a2
toggle_speed           = $8845
toggle_sound          = $885b
death_to_outside       = $88f8
speaker                = $c030
graphics               = $c050

.org $8956  ; stored +$0000

; +$0000  $8956
; Clear two 121-byte arrays and change the direction vocabulary.
; Input during the countdown skips the remaining delays.
overlay_entry:
        lda $7eef
        sta $4e
        lda $7ef0
        sta $4f
        lda #$19
        sta $7e51
        lda #$92
        sta $7e52
        lda #$00
        ldy #$f2
L896E:
        sta $b01f,y
        dey
        bne L896E
        lda #$00
        sta $7f
        jsr fresh_line
        lda #$0a
        sta $a7
        lda #$00
        sta $8249

; +$002e  $8984
countdown:
        lda $a7
        jsr $820d
        dec $a7
        beq L89A7
        jsr key_count
        bne L89A7
        jsr print_inline
        .byte "..", $00
        lda #$06
        sta $a8
L899C:
        lda #$00
        jsr delay
        dec $a8
        bne L899C
        beq countdown
L89A7:
        jsr clear_input
        jsr L9A01
        jsr save_window
        jsr $15a1
        jsr print_inline
        .byte "Shld|Fuel", $00
        jsr restore_window
        jsr LA182
        ldy #$29
L89C8:
        jsr random
        sta $9bff,y
        jsr random
        lsr a
        sta $9c29,y
        dey
        bpl L89C8
        lda #$05
        sta $00
        sta $01
        lda #$08
        sta $6d
L89E2:
        lda #$08
        sta $6c
L89E6:
        jsr L9CBC
        jsr L9C53
        ldx $9287
        lda $9243,x
        sta $b020,y
        lda $924d,x
        sta $b099,y
        dec $6c
        lda $6c
        cmp #$02
        bcs L89E6
        dec $6d
        lda $6d
        cmp #$02
        bcs L89E2
        lda #$03
        sta $6c
        sta $6d
        jsr L9C53
        lda #$00
        sta $b020,y
        lda #$c0
        sta $b099,y
        lda $00
        sta $6c
        lda $01
        sta $6d
        jsr L9C53
        lda #$15
        sta $b020,y
        lda #$05
        sta $b099,y
        jsr print_inline
        .byte "~Thou hast lifted off!", $00
        jsr L9F7F
        jsr L9D89
L8A53:
        lda $24
        cmp #$02
        bcc L8A5F
        jsr print_inline
        .byte "|", $0e, $00
L8A5F:
        jsr $15c2
        beq L8AB3
        jsr LA1BD
        jsr command_index
        bcs L8AB3
        cpx #$08
        bcs L8AA4
        lda $7ee9
        ora $7eea
        bne L8AA4
        jsr print_inline
        .byte "~No fuel!!~Wilt thou drift forever?!?", $00
        jmp L8AB3

L8AA4:
        lda $91d3,x
        sta $8ab1
        lda $91d4,x
        sta $8ab2
        jmp L8A53

L8AB3:
        lda $9240
        bne L8A53
L8AB8:
        clc
        lda $928a
        adc $6e
        sta $9288
        clc
        lda $928b
        adc $6f
        and #$7f
        sta $9289
        lda $9288
        cmp #$0e
        bcs L8ADA
        lda #$f4
        sta $9288
        bne L8AE3
L8ADA:
        cmp #$f5
        bcc L8AE3
        lda #$0e
        sta $9288
L8AE3:
        dec $928c
        jsr L9D9E
        lda $9288
        sta $6e
        lda $9289
        sta $6f
        lda $923e
        sta $923f
        lda $928e
        beq L8B03
        dec $928e
        lda #$04
L8B03:
        sta $928d
        inc $928c
        jsr L9D9E
        lda $928a
        bne L8B31
        ldx $923f
        lda $928b
        cmp $8c4b,x
        bne L8B56
        lda $6e
        cmp $926f
        bne L8B56
        clc
        lda $9279
        adc $8c47,x
        cmp $6f
        bne L8B56
        jmp L8C4F

L8B31:
        lda $928b
        bne L8B56
        ldx $923f
        lda $928a
        cmp $8c4b,x
        bne L8B56
        lda $6f
        cmp $9279
        bne L8B56
        clc
        lda $926f
        adc $8c47,x
        cmp $6e
        bne L8B56
        jmp L8C4F

L8B56:
        lda $b9
        bne L8B5D
        jmp L8A53

L8B5D:
        lda $6e
        sta $9274
        lda $6f
        sta $927e
        lda #$09
        sta $9d87
        lda #$08
        sta $9d88
L8B71:
        jsr L9CE2
        cmp #$15
        bcc L8B85
        dec $9d88
        bpl L8B71
        lda #$0c
        jsr sound_now
        jmp L8A53

L8B85:
        lda $9d88
        bne L8BAE
        jsr print_inline
        .byte "Thy ship melts near the star!", $00
        jmp death_to_outside

L8BAE:
        cmp #$04
        bcs L8BB5
        jmp L8F4C

L8BB5:
        lda $24
        cmp #$02
        bcc L8BBE
        jsr $807e
L8BBE:
        jsr print_inline
        .byte "Crunch!", $00
        lda #$0e
        jsr sound_now
        lda #$0e
        jsr sound_now
        lda #$00
        sec
        sbc $928a
        sta $928a
        lda #$00
        sec
        sbc $928b
        sta $928b
        lda $7eeb
        sta $aa
        lda $7eec
        sta $ab
        lsr $ab
        ror $aa
        lsr $ab
        ror $aa
        clc
        lda #$05
        adc $aa
        sta $aa
        lda #$00
        adc $ab
        sta $ab
        sec
        lda $7eeb
        sbc $aa
        sta $7eeb
        lda $7eec
        sbc $ab
        sta $7eec
        php
        bcs L8C20
        lda #$00
        sta $7eeb
        sta $7eec
L8C20:
        jsr LA182
        plp
        bcs L8C44
        jsr print_inline
        .byte "~Thy shield is drained!", $00
        jmp death_to_outside

L8C44:
        jmp L8A53

        ; +$02f1  $8c47  (8 bytes)
        .byte $12,$ec,$ee,$12,$ff,$02,$01,$fe
L8C4F:
        jsr print_inline
        .byte "Docked! Welcome to Base!", $00
        lda #$00
        sta $928a
        sta $928b
        lda #$01
        sta $9240
        dec $928c
        jsr L9D9E
        inc $928c
        lda #$00
        sta $928e
        sta $928d
        jsr L9D9E
        lda $7ed5
        cmp #$01
        bne L8C98
        lda coins
        cmp #$f4
L8C98:
        bcs L8CED
        jsr print_inline
        .byte "~Sorry, but thou canst not~refuel thy ship without~the 500p "
        .byte "Docking Fee. ", $00
        jsr wait_key
        jmp L8A53

L8CED:
        lda $7e7b
        cmp #$05
        beq L8D38
        cmp #$04
        beq L8D38
        jsr print_inline
        .byte "~The spacedoors open, exposing~thee to a complete vacuum!", $00
        jmp death_to_outside

L8D38:
        clc
        lda $923f
        adc #$05
        tax
        lda $6e
        sta $926b,x
        lda $6f
        sta $9275,x
        lda $923f
        sta $9261,x
        sec
        lda coins
        sbc #$f4
        sta coins
        lda $7ed5
        sbc #$01
        sta $7ed5
        lda $00
        sta $6c
        lda $01
        sta $6d
        ldy vehicle
        lda $a0fe,y
        sta $9257,x
        lda #$40
        sta $aa
        lda #$00
        sta $ab
        tya
        sec
        sbc #$06
        tax
L8D7E:
        dex
        bmi L8D8C
        asl $aa
        rol $ab
        asl $aa
        rol $ab
        jmp L8D7E

L8D8C:
        jsr L9C53
        lda $b020,y
        ora $aa
        sta $b020,y
        lda $b099,y
        ora $ab
        sta $b099,y
        jsr L9C53
L8DA2:
        jsr print_inline
        .byte "~Choose thy ship: ", $00
L8DB8:
        jsr $15c2
        beq L8DB8
        jsr normalize_key
        cmp #$0b
        bne L8DC7
        jmp L8DE2

L8DC7:
        cmp #$0a
        bne L8DCE
        jmp L8E0D

L8DCE:
        cmp #$15
        bne L8DD5
        jmp L8E38

L8DD5:
        cmp #$08
        bne L8DDC
        jmp L8E62

L8DDC:
        jsr invalid_command
        jmp L8DA2

L8DE2:
        lda $925e
        bne L8DEA
        jmp L8E8B

L8DEA:
        jsr print_inline
        .byte "~Thou art in the top ship.", $00
        ldx #$07
        jmp L8EAE

L8E0D:
        lda $925c
        beq L8E8B
        jsr print_inline
        .byte "~Thou art in the bottom ship.", $00
        ldx #$05
        jmp L8EAE

L8E38:
        lda $925f
        beq L8E8B
        jsr print_inline
        .byte "~Thou art in the right ship.", $00
        ldx #$08
        jmp L8EAE

L8E62:
        lda $925d
        beq L8E8B
        jsr print_inline
        .byte "~Thou art in the left ship.", $00
        ldx #$06
        jmp L8EAE

L8E8B:
        jsr print_inline
        .byte "~That port is not available.", $00
        jmp L8DA2

L8EAE:
        lda $9257,x
        ldy #$02
L8EB3:
        cmp $a104,y
        beq L8EBC
        dey
        bpl L8EB3
        iny
L8EBC:
        tya
        pha
        clc
        adc #$06
        sta vehicle
        lda $926b,x
        sta $6e
        lda $9275,x
        sta $6f
        lda $9261,x
        sta $923f
        sta $923e
        lda #$00
        sta $9257,x
        sta $9261,x
        lda #$ff
        sta $926b,x
        sta $9275,x
        lda #$bf
        sta $aa
        lda #$ff
        sta $ab
        lda $00
        sta $6c
        lda $01
        sta $6d
        pla
        pha
        tax
L8EFA:
        dex
        bmi L8F0A
        sec
        rol $aa
        rol $ab
        sec
        rol $aa
        rol $ab
        jmp L8EFA

L8F0A:
        jsr L9C53
        lda $b020,y
        and $aa
        sta $b020,y
        lda $b099,y
        and $ab
        sta $b099,y
        jsr L9C53
        pla
        tax
        lda $8f40,x
        sta $7ee9
        lda $8f43,x
        sta $7eea
        lda $8f46,x
        sta $7eeb
        lda $8f49,x
        sta $7eec
        jsr LA182
        jmp L8A53

        ; +$05ea  $8f40  (12 bytes)
        .byte $e8,$c4,$88,$03,$09,$13,$e8,$88,$e8,$03,$13,$03
L8F4C:
        lda vehicle
        cmp #$06
        beq L8F8D
        jsr print_inline
        .byte "Only space shuttles are heat~shielded for landings!", $00
        jmp death_to_outside

L8F8D:
        jsr print_inline
        .byte "Thou hast landed safely! ", $00
        jmp $88fb

; +$0657  $8fad
do_north_91d3:
        lda $9240
        beq L8FBA
        lda #$00
        jsr sound_now
        jmp L8BB5

L8FBA:
        ldx $923f
        clc
        lda $928a
        adc $8ff4,x
        jsr L8FFC
        sta $928a
        clc
        lda $928b
        adc $8ff8,x
        jsr L8FFC
        sta $928b
        lda #$00
        jsr sound_now
        lda #$08
        adc $928e
        and #$7f
        sta $928e
        lda #$05
        jsr LA154
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB3

        ; +$069e  $8ff4  (8 bytes)
        .byte $00,$02,$00,$fe,$ff,$00,$01,$00
L8FFC:
        cmp #$80
        bcs L9007
        cmp #$09
        bcc L900D
        lda #$08
        rts

L9007:
        cmp #$f8
        bcs L900D
        lda #$f8
L900D:
        rts

; +$06b8  $900e
do_south_91d3:
        ldx $923f
        clc
        lda $928a
        adc $9046,x
        jsr L8FFC
        sta $928a
        clc
        lda $928b
        adc $904a,x
        jsr L8FFC
        sta $928b
        lda #$00
        jsr sound_now
        lda #$00
        sta $928e
        sta $9240
        lda #$05
        jsr LA154
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB3

        ; +$06f0  $9046  (8 bytes)
        .byte $00,$fe,$00,$02,$01,$00,$ff,$00

; +$06f8  $904e
do_east_91d3:
        lda $9240
        beq L9056
        jmp L8BB5

L9056:
        lda $923f
        clc
        adc #$01
        and #$03
        sta $923e
        lda #$00
        sta $928e
        lda #$02
        jsr LA154
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB8

; +$071e  $9074
do_west_91d3:
        lda $9240
        beq L907C
        jmp L8BB5

L907C:
        ldx $923f
        dex
        bpl L9084
        ldx #$03
L9084:
        stx $923e
        lda #$00
        sta $928e
        lda #$02
        jsr LA154
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB8

; +$0744  $909a
do_hyperjump_91d3:
        jsr invalid_command
        jsr print_inline
        .byte "~HyperJump can only be~used in front view mode.|", $0e, $00
        jmp L8AB3

; +$077f  $90d5
do_inform_91d3:
        jsr L90DE
        jsr L9D89
        jmp L8A53

L90DE:
        jsr message_window
        jsr print_inline
        .byte "Sector Scan:|", $00
        lda #$07
        jsr $15d4
        lda #$5f
        sta $06
        lda #$23
        sta $07
        ldx #$9a
        ldy $07
        jsr $15da
        ldx $06
        ldy #$64
        jsr $15da
        ldx #$5e
        ldy $07
        jsr $15da
        ldx $06
        ldy #$23
        jsr $15da
        lda #$02
        sta $6d
L911F:
        lda #$02
        sta $6c
        jsr $807e
        lda #$0c
        sta $24
L912A:
        jsr L9C53
        ldx #$03
        lda $9286
        bne L9141
        dex
        lda $9281
        bne L9141
        dex
        lda $927f
        bne L9141
        dex
L9141:
        lda $91b9,x
        ldx $00
        cpx $6c
        bne L915D
        ldy $01
        cpy $6d
        bne L915D
        sta $91b6
        ldx $24
        stx $91b7
        ldy $25
        sty $91b8
L915D:
        jsr emit_char
        inc $6c
        lda $6c
        cmp #$09
        bcc L912A
        inc $6d
        lda $6d
        cmp #$09
        bcc L911F
        lda $91b8
        sta $25
L9175:
        lda $91b7
        sta $24
        lda #$ff
        jsr delay
        jsr key_count
        bne L91A1
        lda #$20
        jsr emit_char
        lda $91b7
        sta $24
        lda #$ff
        jsr delay
        jsr key_count
        bne L91A1
        lda $91b6
        jsr emit_char
        jmp L9175

L91A1:
        jsr restore_window
        jsr L9A01
        jsr wait_key
        lda $00
        sta $6c
        lda $01
        sta $6d
        jsr L9C53
        rts

        ; +$0860  $91b6  (7 bytes)
        .byte $00, $00, $00, "<*]["

; +$0867  $91bd
do_noise_91d3:
        jsr toggle_sound
        jmp L8AB3

; +$086d  $91c3
do_stats_91d3:
        jsr inventory
        jsr L9A01
        jsr L9D89
        lda #$02
        sta $24
        jmp L8A53

        .word do_north_91d3
        .word do_south_91d3
        .word do_east_91d3
        .word do_west_91d3
        .word do_pass_91d3
        .word do_control_a_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_hyperjump_91d3
        .word do_inform_91d3
        .word do_pass_91d3
        .word do_noise_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_pass_91d3
        .word do_view_91d3
        .word do_pass_91d3
        .word do_stats_91d3

; +$08b1  $9207
do_pass_91d3:
        jsr invalid_command
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB3

; +$08bd  $9213
do_control_a_91d3:
        jsr toggle_speed
        jmp L8AB3

        ; +$08c3  $9219  (127 bytes)
        .byte "Thrus", $f4, "Retr", $ef, "Clock"
        .byte "wis", $e5, "Counter-Cloc"
        .byte "kwis", $e5, $03, $03, $00, $00, $00, "Q", $00, $11, $00, $00, $01
        .byte $01,$00,$00,$00,$00,$00,$45,$00,$00,$00,$00,$c0,$00,$80,$00,$00
        .res 48,0
        .byte $00, $00, $00, $00, $00, $00, $80, "p`P@0 ", $10, $00

; +$0942  $9298
do_view_91d3:
        lda $9240
        beq L92D5
        jsr invalid_command
        jsr print_inline
        .byte "~View can't be changed~whilst in space dock.|", $0e, $00
        jmp L8AB3

L92D5:
        lda $928a
        ora $928b
        bne L9318
        lda $7ee9
        ora $7eea
        bne L92F1
        jsr L97D8
        jsr print_inline
        .byte "|", $0e, $00
        jmp L8AB3

L92F1:
        ldx $923f
        clc
        lda $928a
        adc $8ff4,x
        jsr L8FFC
        sta $928a
        clc
        lda $928b
        adc $8ff8,x
        jsr L8FFC
        sta $928b
        lda #$00
        jsr sound_now
        lda #$05
        jsr LA154
L9318:
        lda $928b
        bpl L9323
        lda #$00
        sec
        sbc $928b
L9323:
        sta $a7
        lda $928a
        bpl L9330
        lda #$00
        sec
        sbc $928a
L9330:
        cmp $a7
        bcs L9336
        lda $a7
L9336:
        tax
        lda $928e,x
        sta $93f4
        sta $9297
        jsr save_window
        jsr L9A01
        jsr restore_window
        ldx #$02
        stx $93f1
        lda #$de
        sta $7e51
        lda #$93
        sta $7e52
        jsr L95CF
L935B:
        jsr print_inline
        .byte "|", $0e, $00
L9361:
        jsr L9486
        beq L9361
        jsr LA1BD
        tax
        sec
        sbc #$31
        bcc L93B5
        cmp #$08
        bcs L93B5
        pha
        jsr print_inline
        .byte "Speed ", $00
        pla
        pha
        clc
        adc #$01
        jsr print_nibble
        lda $7ee9
        ora $7eea
        tax
        pla
        cpx #$00
        bne L9398
        jsr L97D8
        jmp L935B

L9398:
        tax
        lda $928f,x
        tay
        sec
        sbc $93f4
        sty $93f4
        bcs L93AD
        sta $a7
        lda #$00
        sec
        sbc $a7
L93AD:
        lsr a
        lsr a
        jsr LA154
        jmp L935B

L93B5:
        txa
        ldy $1581
        sty $93fd
        ldy #$00
        sty $1581
        jsr command_index
        ldy $93fd
        sty $1581
        bcs L935B
        lda $9bcb,x
        sta $93d9
        lda $9bcc,x
        sta $93da
        jsr $841d
        jmp L935B

        ; +$0a88  $93de  (32 bytes)
        .byte "Clim", $e2, "Div", $e5, "Righ", $f4, "Le"
        .byte $66,$f4,$00,$02,$80,$40,$80,$00,$3f,$80,$40,$00,$00,$3b,$67,$ff
L93FE:
        ldx $93f7
        ldy $93f8
        cpx $ba
        bne L940C
        cpy $bb
        beq L9411
L940C:
        lda #$04
        jsr L941D
L9411:
        ldx $ba
        stx $93f7
        ldy $bb
        sty $93f8
        lda #$07
L941D:
        stx $06
        dey
        dey
        sty $07
        jsr $15d4
        jsr $15d7
        inc $07
        jsr $15d7
        inc $07
        jsr $15d7
        inc $07
        jsr $15d7
        inc $07
        jsr $15d7
        dec $07
        dec $07
        dec $06
        dec $06
        jsr $15d7
        clc
        lda $06
        adc #$04
        sta $06
        jmp $15d7

L9452:
        lda $93fb
        sta $4e
        lda $93fc
        sta $4f
        lda #$c8
        sta $bc
        rts

L9461:
        clc
        lda $4e
        adc #$09
        adc $4f
        ldx $4e
        sta $4e
        stx $4f
        lsr a
        bcc L9475
        lsr a
        sbc #$20
        rts

L9475:
        asl a
        rts

L9477:
        jsr $15c8
        jsr L9497
        jsr key_count
        bne L9483
        rts

L9483:
        jmp wait_key

L9486:
        lda #$32
        sta $9496
L948B:
        jsr L9477
        bne L9495
        dec $9496
        bne L948B
L9495:
        rts

        ; +$0b40  $9496  (1 byte)
        .byte $32
L9497:
        ldx #$00
        clc
        lda $93f9
        adc $ba
        cmp #$f7
        bcc L94AA
        lda #$f7
        stx $93f9
        bne L94B3
L94AA:
        cmp #$09
        bcs L94B3
        lda #$09
        stx $93f9
L94B3:
        sta $ba
        clc
        lda $93fa
        adc $bb
        cmp #$78
        bcc L94C6
        lda #$78
        stx $93fa
        bne L94CF
L94C6:
        cmp #$09
        bcs L94CF
        lda #$09
        stx $93fa
L94CF:
        sta $bb
        jsr L93FE
        jsr scan_key
        lda #$29
        sta $93f6
L94DC:
        ldy $93f6
        lda $9c29,y
        sta $07
        lda $9bff,y
        sta $06
        sec
        sbc $ba
        bcc L94FA
        lsr a
        lsr a
        lsr a
        sec
        adc $06
        sta $0c
        bcc L953F
        bcs L950B
L94FA:
        sec
        lda $ba
        sbc $06
        lsr a
        lsr a
        lsr a
        sta $0c
        clc
        lda $06
        sbc $0c
        bcs L953F
L950B:
        lda $1581
        beq L9513
        bit speaker
L9513:
        jsr L9461
        adc $ba
        sta $0c
        jsr L9461
        cmp #$80
        ror a
        adc $bb
        sta $0d
        lda $1581
        beq L9567
        lda #$80
        cmp $93f4
        bcc L9567
        cmp $ba
        bne L9567
        lsr a
        cmp $bb
        bne L9567
        bit speaker
        jmp L9567

L953F:
        sta $0c
        sec
        lda $07
        sbc $bb
        bmi L9553
        lsr a
        lsr a
        lsr a
        lsr a
        sec
        adc $07
        bpl L9565
        bmi L950B
L9553:
        sec
        lda $bb
        sbc $07
        lsr a
        lsr a
        lsr a
        lsr a
        sta $0d
        clc
        lda $07
        sbc $0d
        bmi L950B
L9565:
        sta $0d
L9567:
        ldx $93f4
        dex
        beq L957A
        lda #$04
        jsr $15d4
        jsr $15d7
        lda #$06
        jsr $15d4
L957A:
        ldy $93f6
        lda $0c
        sta $06
        sta $9bff,y
        lda $0d
        sta $07
        sta $9c29,y
        jsr $15d7
        dec $93f6
        bmi L95A5
        lda $1581
        beq L95A2
        lda $93f4
        cmp #$03
        bcc L95A2
        bit speaker
L95A2:
        jmp L94DC

L95A5:
        jsr L9A3D
        jsr L9411
        bit graphics
        lda $93f4
        beq L95B6
        jsr delay
L95B6:
        lda $7ee9
        ora $7eea
        beq L95CF
        rts

; +$0c69  $95bf
do_pass_9bcb:
        jsr indent
        jsr print_inline
        .byte "Center", $00
        jsr scroll
L95CF:
        lda #$80
        sta $bc
        sta $ba
        lsr a
        sta $bb
        lda #$00
        sta $93f9
        sta $93fa
        rts

; +$0c8b  $95e1
do_west_9bcb:
        lda $7ee9
        ora $7eea
        bne L95EC
        jmp L97D8

L95EC:
        lda #$02
        jsr LA154
        lda #$fc
        sta $93f9
        lda #$00
        sta $93fa
        rts

; +$0ca6  $95fc
do_east_9bcb:
        lda $7ee9
        ora $7eea
        bne L9607
        jmp L97D8

L9607:
        lda #$02
        jsr LA154
        lda #$04
        sta $93f9
        lda #$00
        sta $93fa
        rts

; +$0cc1  $9617
do_north_9bcb:
        lda $7ee9
        ora $7eea
        bne L9622
        jmp L97D8

L9622:
        lda #$02
        jsr LA154
        lda #$fc
        sta $93fa
        lda #$00
        sta $93f9
        rts

; +$0cdc  $9632
do_south_9bcb:
        lda $7ee9
        ora $7eea
        bne L963D
        jmp L97D8

L963D:
        lda #$02
        jsr LA154
        lda #$04
        sta $93fa
        lda #$00
        sta $93f9
        rts

; +$0cf7  $964d
do_fire_9bcb:
        lda $7eea
        cmp #$00
        bne L9659
        lda $7ee9
        cmp #$0a
L9659:
        bcs L965E
        jmp L97D8

L965E:
        lda #$0a
        jsr LA154
        lda #$00
        sta $93f9
        sta $93fa
        lda #$05
        jsr L97BB
        lda #$0c
        jsr sound_now
        lda $9286
        bne L967D
L967A:
        jmp L97B9

L967D:
        lda $93f1
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        tax
        inx
        lda $93f2
        sec
        sbc $a217,x
        cmp $ba
        bcs L967A
        lda $93f2
        clc
        adc $a217,x
        cmp $ba
        bcc L967A
        lda $93f3
        sec
        sbc $a23b,x
        cmp $bb
        bcs L967A
        lda $93f3
        clc
        adc $a23b,x
        cmp $bb
        bcc L967A
        lda #$02
        jsr sound_now
        lda #$f8
        sta $928c
L96BD:
        lda #$00
        jsr L9BAC
        jsr $15e6
        lda #$80
        jsr L9BAC
        jsr $15e6
        inc $928c
        bmi L96BD
        lda #$02
        sta $93f1
        lda #$90
        sta $93f2
        sta $93f3
        jsr print_inline
        .byte "~Hit!!!", $00
        lda $00
        sta $6c
        lda $01
        sta $6d
        jsr L9C53
        dec $9286
        bpl L9700
        inc $9286
        jmp L97B9

L9700:
        lda $b099,y
        sec
        sbc #$40
        sta $b099,y
        clc
        lda $7ee7
        adc #$64
        sta $7ee7
        lda $7ee8
        adc #$00
        sta $7ee8
        lda $7ee8
        cmp #$27
        bne L9726
        lda $7ee7
        cmp #$10
L9726:
        bcc L9732
        lda #$0f
        sta $7ee7
        lda #$27
        sta $7ee8
L9732:
        inc $7eb6
        bne L973A
        dec $7eb6
L973A:
        lda $7eb6
        cmp #$14
        bcc L9763
        beq L9766
        jsr print_inline
        .byte "~Thou art still a Space Ace!", $00
L9763:
        jmp L97B9

L9766:
        jsr message_window
        lda #$07
        sta $25
        lda #$06
        sta $24
        jsr print_inline
        .byte "Thou hast achieved~~", $00
        lda #$09
        sta $24
        jsr print_inline
        .byte "the rank of~~", $00
        lda #$0a
        sta $24
        jsr print_inline
        .byte "Space Ace!", $00
        jsr interruptible_pause
        jsr restore_window
        jsr L9A01
L97B9:
        lda #$04
L97BB:
        jsr $15d4
        ldx #$20
        jsr L97CB
        ldx #$e0
        jsr L97CB
        jmp L9411

L97CB:
        stx $06
        ldy #$7f
        sty $07
        ldx $ba
        ldy $bb
        jmp $15da

L97D8:
        jsr print_inline
        .byte "~Not enough fuel!", $00
        rts

; +$0e98  $97ee
do_attack_9bcb:
        jsr $83c8
        lda #$3f
        jsr draw_glyph
        jmp clear_input

; +$0ea3  $97f9
do_hyperjump_9bcb:
        lda $7eea
        cmp #$00
        bne L9805
        lda $7ee9
        cmp #$64
L9805:
        bcc L97D8
        lda $24
        pha
        jsr print_inline
        .byte "...", $00
        lda $93f4
        sta $98f1
        lda #$80
        sta $9bca
        lda #$00
        sta $93f9
        sta $93fa
L9824:
        jsr L9497
        dec $93f4
        lda $93f4
        cmp #$01
        bne L9824
        jsr print_inline
        .byte " light speed!", $00
        lda #$64
        jsr LA154
        pla
        sta $24
        lda $4e
        sta $93fb
        lda $4f
        sta $93fc
        ldx #$2a
L9856:
        lda $9bff,x
        sta $4000,x
        lda $9c29,x
        sta $402a,x
        dex
        bpl L9856
        jsr L9452
L9868:
        jsr L9497
        dec $bc
        bne L9868
        ldx #$2a
L9871:
        lda $4000,x
        sta $9bff,x
        lda $402a,x
        sta $9c29,x
        dex
        bpl L9871
        jsr L9452
        inc $93f4
L9886:
        jsr L9497
        dec $bc
        bne L9886
L988D:
        jsr L9497
        inc $93f4
        lda $93f4
        cmp $98f1
        bne L988D
        jsr print_inline
        .byte " complete.", $00
        jsr scroll
        lda #$00
        sta $9bca
        ldx $00
        ldy $01
        lda $928a
        beq L98CC
        bmi L98C5
        inx
        cpx #$09
        bcc L98CC
        ldx #$02
        bne L98CC
L98C5:
        dex
        cpx #$02
        bcs L98CC
        ldx #$08
L98CC:
        lda $928b
        beq L98E3
        bmi L98DC
        iny
        cpy #$09
        bcc L98E3
        ldy #$02
        bne L98E3
L98DC:
        dey
        cpy #$02
        bcs L98E3
        ldy #$08
L98E3:
        stx $00
        sty $01
        stx $6c
        sty $6d
        jsr L9C53
        jmp L9F7F

        ; +$0f9b  $98f1  (1 byte)
        .byte $00

; +$0f9c  $98f2
do_inform_9bcb:
        jmp L90DE

; +$0f9f  $98f5
do_ready_9bcb:
        jsr L9486
        jsr ready_item
        jmp L9A01

; +$0fa8  $98fe
do_view_9bcb:
        lda $9286
        beq L9906
        jmp L99CB

L9906:
        jsr L9A01
        jsr L9D89
        lda #$19
        sta $7e51
        lda #$92
        sta $7e52
        lda $928b
        bpl L9921
        lda #$00
        sec
        sbc $928b
L9921:
        sta $ac
        lda $928a
        bpl L992E
        lda #$00
        sec
        sbc $928a
L992E:
        sta $aa
        lda $aa
        sta $ae
        lda $9297
        jsr LA107
        sta $ab
        lda $b2
        sta $aa
        lda $aa
        sta $b2
        lda $ab
        sta $b3
        lda $93f4
        sta $b0
        lda $93f5
        jsr LA123
        lda $b3
        sta $ab
        lda $b2
        sta $aa
        lda $ac
        sta $ae
        lda $9297
        jsr LA107
        sta $ad
        lda $b2
        sta $ac
        lda $ac
        sta $b2
        lda $ad
        sta $b3
        lda $93f4
        sta $b0
        lda $93f5
        jsr LA123
        lda $b3
        sta $ad
        lda $b2
        sta $ac
        bit $928a
        bpl L9998
        sec
        lda #$00
        sbc $aa
        sta $aa
        lda #$00
        sbc $ab
        sta $ab
L9998:
        bit $928b
        bpl L99AA
        sec
        lda #$00
        sbc $ac
        sta $ac
        lda #$00
        sbc $ad
        sta $ad
L99AA:
        lda $aa
        jsr L8FFC
        tax
        bmi L99B4
        inx
        txa
L99B4:
        and #$fe
        sta $928a
        lda $ac
        jsr L8FFC
        sta $928b
        pla
        pla
        lda #$00
        sta $928e
        jmp L8A53

L99CB:
        jsr do_attack_9bcb
        jsr print_inline
        .byte "~Thou must eliminate all~enemy craft first.", $00
        rts

; +$10a8  $99fe
do_stats_9bcb:
        jsr inventory
L9A01:
        jsr save_window
        jsr $15a7
        lda #$1f
        ldx #$25
L9A0B:
        jsr L9A38
        dex
        bpl L9A0B
L9A11:
        ldy $25
        iny
        cpy $23
        bcs L9A27
        sty $25
        ldx #$00
        jsr L9A38
        ldx #$25
        jsr L9A38
        jmp L9A11

L9A27:
        ldx #$24
L9A29:
        jsr L9A38
        dex
        bne L9A29
        jsr $80a1
        jsr $159b
        jmp restore_window

L9A38:
        stx $24
        jmp draw_glyph

L9A3D:
        lda $9286
        beq L9A7D
        lda #$80
        jsr L9BAC
        inc $93f1
        inc $93f1
        beq L9A78
        lda $93f2
        cmp $ba
        bcc L9A5D
        inc $93f2
        bne L9A65
        beq L9A78
L9A5D:
        sec
        sbc #$01
        sta $93f2
        bcc L9A78
L9A65:
        lda $93f3
        cmp $bb
        bcc L9A73
        inc $93f3
        bpl L9AA4
        bmi L9A78
L9A73:
        dec $93f3
        bpl L9AA4
L9A78:
        bit $9bca
        bpl L9A8B
L9A7D:
        lda #$02
        sta $93f1
        lda #$90
        sta $93f2
        sta $93f3
        rts

L9A8B:
        jsr random
        and #$7f
        adc #$40
        sta $93f2
        jsr random
        and #$3f
        adc #$20
        sta $93f3
        lda #$02
        sta $93f1
L9AA4:
        lda #$00
        jsr L9BAC
        bit $9bca
        bmi L9ABD
        jsr random
        cmp $93f1
        bcs L9ABD
        jsr random
        cmp #$04
        bcc L9AC0
L9ABD:
        jmp L9B9B

L9AC0:
        jsr print_inline
        .byte "Alien fires!|", $0e, $00
        jsr random
        cmp #$40
        bcs L9B57
        lda #$05
        ldx #$80
        ldy #$7f
        jsr L9B9C
        lda #$0c
        jsr sound_now
        lda #$02
        jsr sound_now
        jsr print_inline
        .byte "You've been hit!", $00
        lda #$04
        ldx #$80
        ldy #$7f
        jsr L9B9C
        lda #$00
        jsr L9BAC
        sec
        lda $7eeb
        sbc #$41
        sta $7eeb
        lda $7eec
        sbc #$01
        sta $7eec
        php
        bcs L9B2A
        lda #$00
        sta $7eeb
        sta $7eec
L9B2A:
        jsr LA182
        plp
        bcs L9B4E
        jsr print_inline
        .byte "~Thy shield is drained!", $00
        jmp death_to_outside

L9B4E:
        jsr print_inline
        .byte "|", $0e, $00
        jmp L9B9B

L9B57:
        jsr random
        tax
        and #$01
        beq L9B70
        lda #$00
        sta $aa
        lda #$fb
        jsr L9CBE
        clc
        adc #$02
        sta $ab
        jmp L9B84

L9B70:
        txa
        and #$7f
        sta $aa
        jsr random
        and #$01
        beq L9B80
        lda #$02
        bne L9B82
L9B80:
        lda #$fd
L9B82:
        sta $ab
L9B84:
        lda #$05
        ldx $ab
        ldy $aa
        jsr L9B9C
        lda #$0c
        jsr sound_now
        lda #$04
        ldx $ab
        ldy $aa
        jsr L9B9C
L9B9B:
        rts

L9B9C:
        stx $06
        sty $07
        jsr $15d4
        ldx $93f2
        ldy $93f3
        jmp $15da

L9BAC:
        sta $93f0
        ldx $93f2
        ldy $93f3
        lda $93f1
        stx $6c
        sty $6d
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        clc
        adc #$01
        sta $9d9a
        jmp plot_space_sprite

        ; +$1274  $9bca  (1 byte)
        .byte $00
        .word do_north_9bcb
        .word do_south_9bcb
        .word do_east_9bcb
        .word do_west_9bcb
        .word do_pass_9bcb
        .word toggle_speed
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_fire_9bcb
        .word do_attack_9bcb
        .word do_hyperjump_9bcb
        .word do_inform_9bcb
        .word do_attack_9bcb
        .word toggle_sound
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_ready_9bcb
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_attack_9bcb
        .word do_view_9bcb
        .word do_attack_9bcb
        .word do_stats_9bcb
        ; +$12a9  $9bff  (84 bytes)
        .res 84, $00
L9C53:
        ldy $6d
        lda $9c87,y
        clc
        adc $6c
        tay
        lda $b020,y
        sta $9241
        ldx #$00
L9C64:
        pha
        and #$03
        sta $927f,x
        pla
        lsr a
        lsr a
        inx
        cpx #$04
        bcc L9C64
        lda $b099,y
        sta $9242
L9C78:
        pha
        and #$03
        sta $927f,x
        pla
        lsr a
        lsr a
        inx
        cpx #$08
        bcc L9C78
        rts

        ; +$1331  $9c87  (11 bytes)
        .byte $00, $0b, $16, "!,7BMXcn"
L9C92:
        lda #$3c
        jsr L9CBE
        clc
        adc #$22
        tay
        lda #$b8
        jsr L9CBE
        clc
        adc #$24
        and #$fe
        tax
        rts

L9CA7:
        lda #$72
        jsr L9CBE
        clc
        adc #$0c
        tay
        lda #$e4
        jsr L9CBE
        clc
        adc #$0e
        and #$fe
        tax
        rts

L9CBC:
        lda #$0a
L9CBE:
        sta $9287
        jsr L9CD4
L9CC4:
        cmp $9287
        bcc L9CCE
        sbc $9287
        bcs L9CC4
L9CCE:
        cmp #$00
        sta $9287
        rts

L9CD4:
        clc
        lda $4e
        adc #$09
        adc $4f
        ldx $4e
        sta $4e
        stx $4f
        rts

L9CE2:
        ldx $9d87
        ldy $9d88
        lda $926b,x
        cmp #$ff
        beq L9D58
        lda $926b,y
        cmp #$ff
        beq L9D58
        sec
        sbc $926b,x
        bcs L9D03
        sta $a9
        sec
        lda #$00
        sbc $a9
L9D03:
        ldy #$00
        sty $aa
        sty $ab
        tay
        tax
        inx
L9D0C:
        dex
        beq L9D1B
        tya
        clc
        adc $aa
        sta $aa
        bcc L9D0C
        inc $ab
        bcs L9D0C
L9D1B:
        ldx $9d87
        ldy $9d88
        lda $9275,y
        sec
        sbc $9275,x
        bcs L9D31
        sta $a9
        sec
        lda #$00
        sbc $a9
L9D31:
        ldy #$00
        sty $ac
        sty $ad
        tay
        tax
        inx
L9D3A:
        dex
        beq L9D49
        tya
        clc
        adc $ac
        sta $ac
        bcc L9D3A
        inc $ad
        bcs L9D3A
L9D49:
        clc
        lda $ac
        adc $aa
        sta $aa
        lda $ad
        adc $ab
        sta $ab
        bcc L9D5D
L9D58:
        lda #$ff
        sta $aa
        rts

L9D5D:
        ldy #$01
        sty $ac
        dey
        sty $ad
L9D64:
        sec
        lda $aa
        tax
        sbc $ac
        sta $aa
        lda $ab
        sbc $ad
        sta $ab
        bcc L9D81
        iny
        lda $ac
        adc #$01
        sta $ac
        bcc L9D64
        inc $ad
        bcs L9D64
L9D81:
        sty $aa
        tya
        stx $ab
        rts

        ; +$1431  $9d87  (2 bytes)
        .byte $00,$00
L9D89:
        lda #$08
        sta $a7
L9D8D:
        ldx $a7
        jsr L9DB9
        dec $a7
        bpl L9D8D
        jsr L9D9E
        rts

        ; +$1444  $9d9a  (4 bytes)
        .byte $00,$ff,$00,$00
L9D9E:
        ldy vehicle
        lda $a0fe,y
        clc
        adc $923f
        adc $928d
        sta $9d9a
        lda $6e
        sta $6c
        lda $6f
        sta $6d
        jmp L9DD0

L9DB9:
        lda $926b,x
        sta $6c
        lda $9275,x
        sta $6d
        clc
        lda $9257,x
        bne L9DCA
        rts

L9DCA:
        adc $9261,x
        sta $9d9a
L9DD0:
        lda $93f0
        pha
        lda #$40
        sta $93f0
        jsr plot_space_sprite
        pla
        sta $93f0
        rts

; +$148b  $9de1
; $9D9A selects parallel tables for origin, size and address. Cache
; a shifted copy at $B112 and use horizontal pixel phase to select it.
plot_space_sprite:
        ldx $9d9a
        sec
        lda $6c
        sbc $a217,x
        sta $6c
        sec
        lda $6d
        sbc $a23b,x
        sta $6d
        lda $a25f,x
        sta $9d9c
        lda $a283,x
        sta $9d9d
        cpx $9d9b
        beq L9E34
        lda $a1cf,x
        sta $72
        lda $a1f3,x
        sta $73
        ldy $a2a7,x
        dey
L9E13:
        lda ($72),y
        sta $b112,y
        dey
        cpy #$ff
        bne L9E13
        lda #$12
        sta $70
        lda #$b1
        sta $71
        ldx $9d9c
        lda $9d9d
        jsr shift_sprite
        ldx $9d9a
        stx $9d9b
L9E34:
        ldy $6c
        lda $1480,y
        ldy #$ff
L9E3B:
        iny
        lsr a
        bcc L9E3B
        lda #$12
        sta $72
        lda #$b1
        sta $73
L9E47:
        dey
        bmi L9E58
        clc
        lda $72
        adc $a2a7,x
        sta $72
        bcc L9E47
        inc $73
        bne L9E47
L9E58:
        lda #$00
        sta $b9
        bit $928c
        bpl L9E73
        jsr $15e6
        clc
        lda $6d
        adc $9d9d
        cmp #$7d
        bcs L9E73
        lda #$44
        jsr delay
L9E73:
        bit $93f0
        bvc L9ECE
        lda $72
        sta $9e9a
        lda $73
        sta $9e9b
L9E82:
        lda $9d9c
        sta $60
        ldx #$ff
        ldy $6d
        bmi L9E99
        lda $1210,y
        sta $26
        lda $12d0,y
        sta $27
        ldx $6c
L9E99:
        lda $ffff
        beq L9EB1
        ldy $1380,x
        beq L9EB1
        sta $b8
        and ($26),y
        ora $b9
        sta $b9
        lda $b8
        eor ($26),y
        sta ($26),y
L9EB1:
        inc $9e9a
        bne L9EB9
        inc $9e9b
L9EB9:
        clc
        txa
        adc #$07
        bcc L9EC1
        lda #$ff
L9EC1:
        tax
        dec $60
        bne L9E99
        inc $6d
        dec $9d9d
        bne L9E82
        rts

L9ECE:
        ldx #$ff
        lda #$31
        bit $93f0
        bmi L9EDA
        inx
        lda #$11
L9EDA:
        stx $9f0c
        sta $9f0d
        lda $72
        sta $9f02
        lda $73
        sta $9f03
L9EEA:
        lda $9d9c
        sta $60
        ldx #$ff
        ldy $6d
        bmi L9F01
        lda $1210,y
        sta $26
        lda $12d0,y
        sta $27
        ldx $6c
L9F01:
        lda $ffff
        beq L9F11
        ldy $1380,x
        beq L9F11
        eor #$00
        ora ($26),y
        sta ($26),y
L9F11:
        inc $9f02
        bne L9F19
        inc $9f03
L9F19:
        clc
        txa
        adc #$07
        bcc L9F21
        lda #$ff
L9F21:
        tax
        dec $60
        bne L9F01
        inc $6d
        dec $9d9d
        bne L9EEA
        rts

; +$15d8  $9f2e
shift_sprite:
        sta $9f7d
        stx $28
        lda $70
        sta $72
        lda $71
        sta $73
L9F3B:
        clc
        lda $72
        adc $9f7d
        sta $72
        bcc L9F47
        inc $73
L9F47:
        dex
        bne L9F3B
        lda #$06
        sta $9f7e
        ldy #$00
L9F51:
        lda $9f7d
        sta $2a
L9F56:
        clc
        ldx $28
L9F59:
        lda ($70),y
        rol a
        clc
        bpl L9F60
        sec
L9F60:
        and #$7f
        sta ($72),y
        inc $70
        bne L9F6A
        inc $71
L9F6A:
        inc $72
        bne L9F70
        inc $73
L9F70:
        dex
        bne L9F59
        dec $2a
        bne L9F56
        dec $9f7e
        bne L9F51
        rts

        ; +$1627  $9f7d  (2 bytes)
        .byte $00,$00
L9F7F:
        lda $00
        ldy $01
        sta $6c
        sty $6d
        jsr L9C53
        ldx #$00
        stx $4e
        stx $4f
        asl a
        asl a
        asl a
        asl a
L9F94:
        clc
        lda $4e
        adc $01
        sta $4e
        bcc L9F9F
        inc $4f
L9F9F:
        dey
        bne L9F94
        ldx #$08
L9FA4:
        lda #$00
        sta $9261,x
        sta $9257,x
        lda #$ff
        sta $9275,x
        sta $926b,x
        dex
        bpl L9FA4
        lda $927f
        beq L9FCA
        jsr L9CA7
        stx $926b
        sty $9275
        lda #$0b
        sta $9257
L9FCA:
        lda $9280
        beq LA00B
        sta $a7
L9FD1:
        jsr L9CA7
        txa
        ldx $a7
        sta $926b,x
        tya
        sta $9275,x
        lda #$03
        sta $a8
L9FE2:
        ldx $a8
        cpx $a7
        beq L9FFC
        lda $9257,x
        beq L9FFC
        stx $9d88
        lda $a7
        sta $9d87
        jsr L9CE2
        cmp #$2d
        bcc L9FD1
L9FFC:
        dec $a8
        bpl L9FE2
        ldx $a7
        lda #$09
        sta $9257,x
        dec $a7
        bne L9FD1
LA00B:
        lda $9281
        beq LA034
LA010:
        jsr L9C92
        stx $926f
        sty $9279
        lda #$04
        sta $9d87
        lda #$03
        sta $9d88
LA023:
        jsr L9CE2
        cmp #$1e
        bcc LA010
        dec $9d88
        bpl LA023
        lda #$0a
        sta $925b
LA034:
        lda #$05
        sta $6d
        lda #$03
        sta $6c
LA03C:
        ldx $6c
        lda $927f,x
        bne LA046
        jmp LA0D5

LA046:
        clc
        adc $6d
        sta $a8
        lda $6d
        sta $a7
LA04F:
        ldx $a7
        cpx #$08
        bcs LA0C6
        cpx #$05
        bne LA070
        lda #$00
        sta $9261,x
        clc
        lda $9279
        adc #$12
        sta $9275,x
        lda $926f
        sta $926b,x
        jmp LA0BE

LA070:
        cpx #$06
        bne LA08B
        lda #$01
        sta $9261,x
        sec
        lda $926f
        sbc #$14
        sta $926b,x
        lda $9279
        sta $9275,x
        jmp LA0BE

LA08B:
        cpx #$07
        bne LA0A6
        lda #$02
        sta $9261,x
        sec
        lda $9279
        sbc #$12
        sta $9275,x
        lda $926f
        sta $926b,x
        jmp LA0BE

LA0A6:
        cpx #$08
        bne LA0BE
        lda #$03
        sta $9261,x
        clc
        lda $926f
        adc #$14
        sta $926b,x
        lda $9279
        sta $9275,x
LA0BE:
        ldy $6c
        lda $a101,y
        sta $9257,x
LA0C6:
        inc $a7
        lda $a7
        cmp $a8
        bcs LA0D1
        jmp LA04F

LA0D1:
        lda $a7
        sta $6d
LA0D5:
        inc $6c
        lda $6c
        cmp #$06
        bcs LA0E0
        jmp LA03C

LA0E0:
        jsr L9CA7
        stx $6e
        sty $6f
        stx $9274
        sty $927e
        lda #$09
        sta $9d87
        lda #$08
        sta $9d88
LA0F7:
        jsr L9CE2
        cmp #$1e
        bcc LA0E0
        dec $9d88
        bpl LA0F7
        rts

        ; +$17ae  $a104  (3 bytes)
        .byte $0c,$14,$1c
LA107:
        php
        cld
        sta $b0
        lda #$08
        sta $b6
        lda #$00
        sta $b2
LA113:
        lsr $b0
        bcc LA11A
        clc
        adc $ae
LA11A:
        ror a
        ror $b2
        dec $b6
        bne LA113
        plp
        rts

LA123:
        sta $b1
        php
        cld
        lda #$10
        sta $b6
        lda #$00
        sta $b4
        sta $b5
LA131:
        asl $b2
        rol $b3
        rol $b4
        rol $b5
        lda $b4
        sec
        sbc $b0
        sta $b7
        lda $b5
        sbc $b1
        bcc LA14E
        inc $b2
        sta $b5
        lda $b7
        sta $b4
LA14E:
        dec $b6
        bne LA131
        plp
        rts

LA154:
        sta $a7
        sec
        lda $7ee9
        sbc $a7
        sta $7ee9
        bcs LA175
        dec $7eea
        lda $7eea
        cmp #$ff
        bne LA182
        lda #$00
        sta $7ee9
        sta $7eea
        beq LA17F
LA175:
        lda $7ee9
        ora $7eea
        bne LA182
        lda #$00
LA17F:
        sta $928e
LA182:
        jsr save_window
        jsr $15a1
        sta $8249
        lda #$24
        sta $20
        lda #$04
        sta $21
        lda $7eec
        ldx $7eeb
        jsr $8355
        lda $7eea
        ldx $7ee9
        jsr $8355
        lda $7ee8
        ldx $7ee7
        jsr $8355
        lda $7ed5
        ldx coins
        jsr print_number
        jsr scroll
        jmp restore_window

LA1BD:
        pha
        txa
        pha
        tya
        pha
        ldy #$00
        lda #$05
        jsr advance_time
        pla
        tay
        pla
        tax
        pla
        rts

        .incbin "build/space.bin"
