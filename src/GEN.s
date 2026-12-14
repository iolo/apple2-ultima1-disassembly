; GEN | ProDOS load $8956 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

scroll                 = $1598
flip_page              = $15ad
draw_glyph             = $15b0
random                 = $15b9
scan_key               = $15bc
wait_key               = $15bf
player_record          = $7e6d
player_name            = $7eb8
hit_points             = $7ec6
strength               = $7ec8
agility                = $7eca
wisdom                 = $7ed0
intelligence           = $7ed2
race                   = $7ed6
profession             = $7ed8
print_hex              = $804f
print_nibble           = $8058
emit_char              = $8062
indent                 = $8081
left_margin            = $809c
print_capitalized      = $80b1
print_at               = $8115
print_inline           = $8119
repeat_char            = $8144
restore_window         = $83a9
save_window            = $83b4
print_player           = $8837
read_into              = $b721
write_file             = $b724
beep                   = $b739
mute_errors            = $b73c
prodos                 = $bf00
last_device            = $bf30

.org $8956  ; stored +$0000

; +$0000  $8956
; A starts generation. B reads a single record into $6000 and checks
; the little-endian length $01ca before touching live state.
main_menu:
        lda #$ff
        sta mute_errors
L895B:
        jsr $159e
        sta $80
        sta $7f
        jsr L93F7
        jsr L93CC
        ldy #$06
        ldx #$0c
        jsr print_at
        .byte $1b, $1b, $1b, " Ultima I ", $1b, $1b, $1b, "||", $7f, $0e, "from darkest|", $7f, $0e, "dungeons, to|", $7f, $0d, "deepest sp"
        .byte "ace!|||", $7f, $07, "a) Generate new character|", $7f, $07, "b) Continue previous ga"
        .byte "me||", $7f, $0d, "Thy choice: ", $00
        jsr flip_page
L89FD:
        jsr wait_key
        pha
        jsr L93CC
        pla
        cmp #$41
        bne continue_game
        jmp new_character

; +$00b6  $8a0c
continue_game:
        cmp #$42
        bne L89FD
        lda #$62
        jsr draw_glyph
        jsr read_into
        .word $6000, $7e38
        bcs L8A2C
        lda $6000
        cmp #$ca
        bne L8A2C
        lda $6001
        cmp #$01
        beq copy_player
L8A2C:
        jsr save_window
        ldx #$02
        ldy #$15
        jsr print_at
        .byte "Please put in the Player disk.", $00
        jsr restore_window
        jmp L89FD

; +$0105  $8a5b
; Self-modify both operands. Stop just before next_inline at $8037.
copy_player:
        lda $6000
        sta player_record
        inc $8a5c
        bne L8A69
        inc $8a5d
L8A69:
        inc $8a5f
        bne L8A71
        inc $8a60
L8A71:
        lda $8a5f
        eor #$37
        bne copy_player
        lda $8a60
        eor #$80
        bne copy_player
        tay
        ldx #$0d

; +$012c  $8a82
; Stage 13 pages for OUT. The map stream ends at $A108. The copy
; also takes 55 bytes of following disk-initialization data/code.
stage_world:
        lda $9440,y
        sta $6000,y
        iny
        bne stage_world
        inc $8a84
        inc $8a87
        dex
        bne stage_world
        stx $6d00
        lda $7e71
        sta $1580
        jsr $15e0
        lda $7e72
        sta $1581
        lda #$60
        sta $7f
        jsr $814b
        jsr $15a4
        jsr $1592
        jsr $8331
        lda #$60
        sta $80
        jsr flip_page
        jsr $158f
        jmp $88fb

; +$016d  $8ac3
; Allocate the 30-point pool before race, sex, class and name.
; The Y confirmation passes player_record and length $01ca to write_file.
new_character:
        jsr $159e
        jsr L93F7
        ldy #$00
        ldx #$08
        jsr print_at
        .byte $0e, " Character Generation ", $18, "~", $00
        jsr L93CC
        lda #$6f
        sta $8b05
        lda #$7e
        sta $8b06
        lda #$4f
        sta $8b02
        lda #$90
        sta $8b03
L8B01:
        lda $ffff
        sta $ffff
        inc $8b02
        bne L8B0F
        inc $8b03
L8B0F:
        inc $8b05
        bne L8B17
        inc $8b06
L8B17:
        lda $8b02
        cmp #$d7
        bne L8B01
        lda $8b03
        cmp #$90
        bne L8B01
        jsr L8FB1
        lda #$1e
        sta $903f
        ldx #$01
        stx $9041
        ldy #$0f
        jsr print_at
        .byte " Move cursor with up and down arrows~ (or return and slash k"
        .byte "eys), increase~ and decrease attributes with left~ and right"
        .byte " arrows.  Press space bar~ when finished, or escape key to~ "
        .byte "return to main menu.", $00
L8C00:
        jsr L8FB1
        lda #$63
        sta $24
        jsr wait_key
        tay
        lda $9041
        asl a
        tax
        cpy #$1b
        bne L8C17
        jmp L895B

L8C17:
        cpy #$08
        bne L8C2A
        lda hit_points,x
        cmp #$0a
        beq L8C00
        dec hit_points,x
        inc $903f
        bne L8C00
L8C2A:
        cpy #$15
        bne L8C42
        lda $903f
        beq L8C00
        lda hit_points,x
        cmp #$19
        bcs L8C00
        inc hit_points,x
        dec $903f
        bpl L8C00
L8C42:
        cpy #$2f
        beq L8C4A
        cpy #$0a
        bne L8C5B
L8C4A:
        inc $9041
        lda $9041
        cmp #$07
        bcc L8C00
        lda #$01
        sta $9041
        beq L8C00
L8C5B:
        cpy #$0d
        beq L8C63
        cpy #$0b
        bne L8C6F
L8C63:
        dec $9041
        bne L8C00
        lda #$06
        sta $9041
        bne L8C00
L8C6F:
        cpy #$20
        bne L8C00
        ldy $903f
        beq L8C7E
        jsr $840f
        jmp L8C00

L8C7E:
        sty $9041
        jsr L8FB1
        jsr L93CC
        ldy #$12
        ldx #$0b
        jsr print_at
        .byte "a) Human|", $7f, $0b, "b) Elf|", $7f, $0b, "c) Dwarf|", $7f, $0b, "d) Bobbit", $00
        ldy #$10
        ldx #$02
        jsr print_at
        .byte "Select thy race: ", $00
L8CD0:
        jsr wait_key
        cmp #$41
        bcc L8CD0
        cmp #$45
        bcs L8CD0
        sec
        sbc #$40
        sta race
        ldy #$0c
        ldx #$0d
        jsr print_at
        .byte "Race  ", $00
        ldx race
        jsr print_capitalized
        .word $73af
        jsr L93CC
        lda race
        cmp #$01
        bne L8D0C
        lda intelligence
        clc
        adc #$05
        sta intelligence
        bne L8D3C
L8D0C:
        cmp #$02
        bne L8D1B
        lda agility
        clc
        adc #$05
        sta agility
        bne L8D3C
L8D1B:
        cmp #$03
        bne L8D2A
        lda strength
        clc
        adc #$05
        sta strength
        bne L8D3C
L8D2A:
        lda wisdom
        clc
        adc #$0a
        sta wisdom
        lda strength
        sec
        sbc #$05
        sta strength
L8D3C:
        jsr L8FB1
        ldy #$12
        ldx #$0b
        jsr print_at
        .byte "a) Male|", $7f, $0b, "b) Female", $00
        ldy #$10
        ldx #$02
        jsr print_at
        .byte "Select thy sex: ", $00
L8D72:
        jsr wait_key
        cmp #$41
        bcc L8D72
        cmp #$43
        bcs L8D72
        sec
        sbc #$41
        sta $7eb7
        ldy #$0d
        ldx #$0e
        jsr print_at
        .byte "Sex  ", $00
        ldx $7eb7
        jsr print_capitalized
        .word $9043
        jsr L93CC
        ldy #$12
        ldx #$0b
        jsr print_at
        .byte "a) Fighter|", $7f, $0b, "b) Cleric|", $7f, $0b, "c) Wizard|", $7f, $0b, "d) Thief", $00
        ldy #$10
        ldx #$02
        jsr print_at
        .byte "Select thy class: ", $00
L8DEA:
        jsr wait_key
        cmp #$41
        bcc L8DEA
        cmp #$45
        bcs L8DEA
        sec
        sbc #$40
        sta profession
        ldy #$0e
        ldx #$0c
        jsr print_at
        .byte "Class  ", $00
        ldx profession
        jsr print_capitalized
        .word $755d
        lda profession
        cmp #$01
        bne L8E2D
        lda strength
        clc
        adc #$0a
        sta strength
        lda agility
        clc
        adc #$0a
        sta agility
        bne L8E54
L8E2D:
        cmp #$02
        bne L8E3C
        lda wisdom
        clc
        adc #$0a
        sta wisdom
        bne L8E54
L8E3C:
        cmp #$03
        bne L8E4B
        lda intelligence
        clc
        adc #$0a
        sta intelligence
        bne L8E54
L8E4B:
        lda agility
        clc
        adc #$0a
        sta agility
L8E54:
        jsr L8FB1
        jsr random
        sta $7eef
        jsr random
        sta $7ef0
        ldy #$10
        ldx #$02
        jsr print_at
        .byte "Enter thy name: ", $00
        jsr L93CC
        lda #$00
        sta $9042
L8E83:
        jsr wait_key
        ldx $9042
        cmp #$0d
        bne L8EA3
        txa
        beq L8E83
        dec $25
        jsr L93CC
        lda #$0b
        sta $24
        lda #$03
        sta $25
        jsr print_player
        jmp L8EEE

L8EA3:
        cmp #$08
        beq L8EAB
        cmp #$7f
        bne L8EBB
L8EAB:
        dex
        bmi L8E83
        stx $9042
        lda #$00
        sta player_name,x
        dec $24
        jmp L8E83

L8EBB:
        cpx #$00
        bne L8ED3
        cmp #$41
        bcc L8E83
        cmp #$5b
        bcs L8E83
L8EC7:
        sta player_name,x
        inc $9042
        jsr emit_char
        jmp L8E83

L8ED3:
        cpx #$0d
        bcs L8E83
        cmp #$20
        bcc L8E83
        cmp #$41
        bcc L8EC7
        cmp #$5b
        bcs L8EC7
        ldy $7eb7,x
        cpy #$20
        beq L8EC7
        ora #$20
        bne L8EC7
L8EEE:
        jsr L9388
        .byte "~ Save this character? (Y-N) ", $00
        jsr L93CC
        jsr wait_key
        jsr draw_glyph
        cmp #$59
        beq L8F23
        cmp #$4e
        bne L8EEE
        jmp new_character

L8F23:
        jsr write_file
        .word player_record, $01ca, $7e38
        bcs L8F31
        jmp L895B

L8F31:
        cmp #$04
        beq L8F39
        cmp #$0a
        bne L8F5F
L8F39:
        jsr L9388
        .byte "The disk is write protected.", $00
        jsr L9396
        jmp L8EEE

L8F5F:
        jsr L9388
        .byte "No player disk found.~ Format a new player disk? (Y-N) ", $00
L8F9A:
        jsr wait_key
        cmp #$59
        beq L8FA8
        cmp #$4e
        bne L8F9A
        jmp L8EEE

L8FA8:
        jsr player_disk_prompt
        jsr L93C6
        jmp L8F23

L8FB1:
        lda #$00
        sta $8249
        sta $7e4e
        ldx #$05
        stx $24
        ldy #$03
        sty $25
        lda $9041
        beq L8FEB
        jsr print_inline
        .byte "Points left to distribute: ", $00
        lda $903f
        jsr $820d
L8FEB:
        dec $21
        jsr scroll
        inc $21
        jsr $807e
L8FF5:
        inc $7e4e
        inc $25
        ldx #$0a
        stx $24
        lda #$20
        ldx $7e4e
        cpx $9041
        bne L900A
        lda #$0e
L900A:
        jsr emit_char
        jsr print_capitalized
        .word $748e
        lda #$2e
        sta $8249
L9017:
        jsr emit_char
        ldx $24
        cpx #$1a
        bcc L9017
        lda $7e4e
        asl a
        tax
        lda hit_points,x
        jsr $820d
        lda #$20
        ldx $7e4e
        cpx $9041
        bne L9037
        lda #$18
L9037:
        jsr emit_char
        cpx #$06
        bcc L8FF5
        rts

        ; +$06e9  $903f  (152 bytes)
        .byte $00, $00, $00, $00, "mal", $e5, "femal", $e5, $ca, $01
        .byte $00,$00,$ff,$ff,$27,$21,$00,$00,$00,$00,$00,$01,$01,$00,$01,$01
        .byte $00,$00,$00,$00,$01,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
        .res 16,0
        .byte $00,$00,$ff,$ff,$ff,$ff,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$96,$00,$0a,$00,$0a,$00,$0a,$00,$0a
        .byte $00,$0a,$00,$0a,$00,$64,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$95,$c8,$00,$00,$00,$e8,$03,$e8,$03,$00,$ff
        .byte $ef,$be,$00,$00,$00,$00,$00,$00

; +$0781  $90d7
player_disk_prompt:
        lda last_device
        tax
        and #$80
        asl a
        rol a
        adc #$01
        sta $aa
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        and #$07
        sta $ab
L90EC:
        jsr L93C6
        jsr L9388
        .byte "Enter the Slot & Drive numbers~ for the new player disk.", $00
        ldx #$09
        ldy #$09
        jsr print_at
        .byte "Slot: ( )", $00
        ldx #$08
        ldy #$0b
        jsr print_at
        .byte "Drive: ( )", $00
        lda #$10
        sta $24
        lda #$09
        sta $25
        lda $ab
        jsr print_nibble
        lda #$10
        sta $24
        lda #$0b
        sta $25
        lda $aa
        jsr print_nibble
        lda #$13
        sta $24
        lda #$09
        sta $25
L9170:
        jsr wait_key
        cmp #$0d
        beq L9182
        sec
        sbc #$30
        beq L9192
        cmp #$08
        bcs L9192
        sta $ab
L9182:
        lda #$13
        sta $24
        lda #$09
        sta $25
        lda $ab
        jsr print_nibble
        jmp L9197

L9192:
        jsr beep
        beq L9170
L9197:
        lda #$13
        sta $24
        lda #$0b
        sta $25
L919F:
        jsr wait_key
        cmp #$1b
        bne L91A7
        rts

L91A7:
        cmp #$0d
        beq L91B6
        sec
        sbc #$30
        beq L91C6
        cmp #$03
        bcs L91C6
        sta $aa
L91B6:
        lda #$13
        sta $24
        lda #$0b
        sta $25
        lda $aa
        jsr print_nibble
        jmp L91CB

L91C6:
        jsr beep
        beq L919F
L91CB:
        jsr L93BD
        lda #$00
        sta $a7
        lda $ab
        ora #$c0
        sta $a8
        ldy #$01
        lda ($a7),y
        cmp #$20
        bne L9211
        ldy #$03
        lda ($a7),y
        bne L9211
        ldy #$05
        lda ($a7),y
        cmp #$03
        bne L9211
        ldy #$ff
        lda ($a7),y
        bne L9211
        lda $ab
        asl a
        ldx $aa
        cpx #$02
        bne L9200
        clc
        adc #$10
L9200:
        tax
        lda $bf10,x
        cmp $bf10
        bne L9230
        lda $bf11,x
        cmp $bf11
        bne L9230
L9211:
        jsr L9388
        .byte "No Disk II connected.", $00
        jsr L9396
        jmp L90EC

L9230:
        ldx $aa
        dex
        txa
        asl a
        asl a
        asl a
        ora $ab
        asl a
        asl a
        asl a
        asl a
        sta $93e4
        jsr prodos
        .byte $80, $e3, $93
        beq L9252
        cmp #$28
        bne L924F
        jmp L9211

L924F:
        jmp L92BA

L9252:
        jsr beep
        jsr L9388
        .byte "Erase ", $00
        lda $bb04
        and #$0f
        bne L927C
L9266:
        jsr print_inline
        .byte "Non-ProDOS disk", $00
        jmp L92A0

L927C:
        sta $a9
        ldx #$00
        txa
L9281:
        ora $bb05,x
        inx
        cpx $a9
        bcc L9281
        and #$80
        bne L9266
        ldx #$00
L928F:
        lda $bb05,x
        and #$7f
        cmp #$2e
        bcc L929B
        jsr emit_char
L929B:
        inx
        cpx $a9
        bcc L928F
L92A0:
        jsr print_inline
        .byte "? (Y-N) ", $00
L92AC:
        jsr wait_key
        cmp #$59
        beq L92BA
        cmp #$4e
        bne L92AC
        jmp L90EC

L92BA:
        ldx #$0d
L92BC:
        lda $d0,x
        sta $93e9,x
        dex
        bpl L92BC
        lda $93e4
        jsr format_disk
        php
        pha
        ldx #$0d
L92CE:
        lda $93e9,x
        sta $d0,x
        dex
        bpl L92CE
        pla
        plp
        bcc L933F
        cmp #$27
        bne L92FB
        jsr L9388
        .byte "Unable to format disk.", $00
        jmp L9339

L92FB:
        cmp #$2b
        bne L931E
        jsr L9388
        .byte "Disk is write protected.", $00
        jmp L9339

L931E:
        jsr L9388
        .byte "Disk drive speed error.", $00
L9339:
        jsr L9396
        jmp L90EC

L933F:
        lda $93e4
        ldx #$00
        ldy #$bb
        jsr initialize_volume
        pha
        lda #$01
        sta $24
        lda #$0f
        sta $25
        jsr L93CC
        pla
        bne L9359
        rts

L9359:
        pha
        jsr L9388
        .byte "Format failed.  MLI error #", $00
        pla
        jsr print_hex
        lda #$2e
        jsr emit_char
        jsr L9396
        jmp L90EC

L9388:
        ldx #$02
        stx $24
        ldy #$14
        sty $25
        jsr L93CC
        jmp print_inline

L9396:
        ldx #$02
        ldy #$15
        jsr print_at
        .byte "Press Space to continue: ", $00
        jsr beep
        jsr wait_key
L93BD:
        jsr indent
        lda #$14
        sta $25
        bne L93CC
L93C6:
        jsr $159e
        jsr L9439
L93CC:
        jsr save_window
        dec $21
L93D1:
        jsr scroll
        jsr indent
        inc $25
        ldy $25
        iny
        cpy $23
        bcc L93D1
        jmp restore_window

        ; +$0a8d  $93e3  (20 bytes)
        .byte $03,$00,$00,$bb,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00
L93F7:
        lda #$10
        jsr emit_char
        ldx #$26
        lda #$04
        jsr repeat_char
        lda #$12
        jsr draw_glyph
L9408:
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
        eor #$16
        bne L9408
        sta $24
        inc $25
        lda #$14
        jsr emit_char
        ldx #$26
        lda #$02
        jsr repeat_char
        lda #$16
        jsr draw_glyph
L9439:
        ldx #$01
        stx $24
        stx $25
        rts

        .incbin "build/world.bin"
        ; +$17b3  $a109  (16 bytes)
        .byte $09, "U1.PLAYER      "

; +$17c3  $a119
; Player media setup, separate from the ordinary save. Uses ProDOS
; block I/O to write the embedded boot pair and volume structures.
initialize_volume:
        sta $a18d
        sta $a193
        sta $a291
        and #$f0
        sta $a282
        lda $02
        sta $a189
        lda $03
        sta $a18a
        stx $02
        sty $03
        stx $a292
        sty $a293
        ldx $bf31
LA13E:
        lda $bf32,x
        and #$f0
        cmp $a282
        beq LA150
        dex
        bpl LA13E
        lda #$28
        sec
        bcs LA17E
LA150:
        lda $bf32,x
        and #$0f
        cmp #$0f
        bne LA15E
        lda #$00
        clc
        bcc LA17E
LA15E:
        sta $a18b
        jsr prodos
        .byte $81, $8c, $a1
        bne LA17E
        jsr prodos
        .byte $81, $92, $a1
        bne LA17E
        jsr LA198
        bcs LA17E
        jsr write_directories
        bcs LA17E
        jsr LA2D8
LA17E:
        ldx $a189
        stx $02
        ldx $a18a
        stx $03
        rts

        ; +$1833  $a189  (15 bytes)
        .byte $00,$00,$00,$03,$00,$c5,$a3,$00,$00,$03,$00,$c5,$a5,$01,$00
LA198:
        jsr prodos
        .byte $82, $00, $00
        jsr clear_block
        ldy #$02
        lda #$03
        sta ($02),y
        ldy #$04
        lda $a109
        ora #$f0
        sta ($02),y
        ldx #$00
LA1B2:
        iny
        lda $a10a,x
        and #$7f
        sta ($02),y
        inx
        cpx $a109
        bne LA1B2
        ldx #$00
        ldy #$1c
LA1C4:
        lda $bf90,x
        sta ($02),y
        inx
        iny
        cpx #$04
        bne LA1C4
        lda $bfff
        sta ($02),y
        iny
        lda $bffe
        sta ($02),y
        iny
        lda #$c3
        sta ($02),y
        iny
        lda #$27
        sta ($02),y
        iny
        lda #$0d
        sta ($02),y
        ldy #$27
        lda #$06
        sta ($02),y
        jsr LA20D
        bcs LA20A
        ldy #$29
        sta ($02),y
        sta $a20b
        iny
        txa
        sta ($02),y
        sta $a20c
        lda #$01
        sta $a294
        jsr write_metadata
LA20A:
        rts

        ; +$18b5  $a20b  (2 bytes)
        .byte $00,$00
LA20D:
        lda $a18b
        cmp #$00
        bne LA21A
        lda #$18
        ldx #$01
        bne LA247
LA21A:
        lda $a282
        lsr a
        lsr a
        lsr a
        sta $a283
        jsr LA277
        sty $03
        lda #$fc
        sta $02
        ldy #$00
        lda ($02),y
        pha
        iny
        lda ($02),y
        tax
        bne LA246
        pla
        bne LA247
        jsr LA253
        bcs LA248
        txa
        pha
        tya
        tax
        pla
        bcc LA248
LA246:
        pla
LA247:
        clc
LA248:
        ldy $a292
        sty $02
        ldy $a293
        sty $03
        rts

LA253:
        lda #$00
        sta $42
        sta $46
        sta $47
        lda $a283
        jsr LA277
        sta $a284
        sty $a285
        lda $a18d
        sta $43
        sta $cfff
        jsr LA273
        rts

LA273:
        jmp ($a284)

        ; +$1920  $a276  (1 byte)
        .byte $00
LA277:
        tay
        lda $bf10,y
        pha
        lda $bf11,y
        tay
        pla
        rts

        ; +$192c  $a282  (4 bytes)
        .res 4, $00

; +$1930  $a286
write_metadata:
        inc $a294
        jsr prodos
        .byte $81, $90, $a2
        rts

        ; +$193a  $a290  (6 bytes)
        .byte $03,$00,$00,$00,$00,$00

; +$1940  $a296
write_directories:
        jsr clear_block
        lda #$02
        ldx #$04
        jsr LA2AF
        bcs LA2BB
        lda #$03
        ldx #$05
        jsr LA2AF
        bcs LA2BB
        lda #$04
        ldx #$00
LA2AF:
        ldy #$00
        sta ($02),y
        ldy #$02
        txa
        sta ($02),y
        jsr write_metadata
LA2BB:
        rts

LA2BC:
        lda $a20b
        and #$07
        sta $a2d7
        lda $a20b
        and #$f8
        clc
        ldx #$03
LA2CC:
        ror $a20c
        ror a
        dex
        bne LA2CC
        sta $a20b
        rts

        ; +$1981  $a2d7  (1 byte)
        .byte $00
LA2D8:
        jsr LA2BC
        lda $a2d7
        beq LA2E8
        inc $a20b
        bne LA2E8
        inc $a20c
LA2E8:
        lda $a20c
        clc
        ror a
        bcs LA2F5
        ldx $a20b
        beq LA2F5
        sec
LA2F5:
        adc #$06
        pha
        lda $a2d7
        beq LA30A
        dec $a20b
        lda $a20b
        cmp #$ff
        bne LA30A
        dec $a20c
LA30A:
        jsr clear_block
        lda $a20c
        cmp #$02
        bcc LA32A
        sbc #$02
        sta $a20c
        jsr LA394
        pla
        jsr LA357
        jsr write_metadata
        bcs LA377
        lda #$00
        pha
        beq LA30A
LA32A:
        jsr clear_block
        lda $a20c
        beq LA339
        lda #$ff
        jsr LA3A1
        inc $03
LA339:
        ldy $a20b
        beq LA341
        jsr LA37C
LA341:
        ldy $a20b
        iny
        jsr LA384
        lda $a20c
        beq LA34F
        dec $03
LA34F:
        pla
        jsr LA357
        jsr write_metadata
        rts

LA357:
        ldy #$00
LA359:
        tax
        beq LA376
        cpx #$08
        bcc LA36B
        lda #$00
        sta ($02),y
        iny
        txa
        sec
        sbc #$08
        bpl LA359
LA36B:
        lda #$7f
LA36D:
        dex
        beq LA374
        clc
        ror a
        bcs LA36D
LA374:
        sta ($02),y
LA376:
        rts

LA377:
        tax
        pla
        txa
        sec
        rts

LA37C:
        lda #$ff
LA37E:
        dey
        sta ($02),y
        bne LA37E
        rts

LA384:
        lda $a2d7
        beq LA38F
        jsr LA3A9
        dey
        sta ($02),y
LA38F:
        rts

; +$1a3a  $a390
clear_block:
        lda #$00
        beq LA396
LA394:
        lda #$ff
LA396:
        jsr LA3A1
        inc $03
        jsr LA3A1
        dec $03
        rts

LA3A1:
        ldy #$00
LA3A3:
        sta ($02),y
        iny
        bne LA3A3
        rts

LA3A9:
        sec
        lda #$08
        sbc $a2d7
        beq LA3BE
        tax
        cpx #$08
        beq LA3C1
        lda #$ff
LA3B8:
        asl a
        dex
        bne LA3B8
        beq LA3C0
LA3BE:
        lda #$ff
LA3C0:
        rts

LA3C1:
        lda #$00
        beq LA3C0
        .incbin "disk/player-boot.bin"
        ; +$1e6f  $a7c5  (59 bytes)
        .byte $00,$00,$03,$00,$f6,$50,$52,$4f,$00,$00,$00,$00,$00,$00,$00,$00
        .res 32,0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

; +$1eaa  $a800
; Disk II format wrapper. Preserve interrupt state and translate errors.
format_disk:
        php
        sei
        jsr LA83A
        plp
        cmp #$00
        bne LA80C
        clc
        rts

LA80C:
        cmp #$02
        bne LA815
        lda #$2b
        jmp LA821

LA815:
        cmp #$01
        bne LA81E
        lda #$27
        jmp LA821

LA81E:
        clc
        adc #$30
LA821:
        sec
        rts

LA823:
        asl a
        asl $ac24
        sta $ac36
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        tay
        lda $ac36
        jsr LA9C6
        lsr $ac24
        rts

LA83A:
        tax
        and #$70
        sta $ac23
        txa
        ldx $ac23
        rol a
        lda #$00
        rol a
        bne LA850
        lda $c08a,x
        jmp LA853

LA850:
        lda $c08b,x
LA853:
        lda $c089,x
        lda #$d7
        sta $da
        lda #$50
        sta $ac24
        lda #$00
        jsr LA823
LA864:
        lda $da
        beq LA86E
        jsr LAB3A
        jmp LA864

LA86E:
        lda #$01
        sta $d3
        lda #$aa
        sta $d0
        lda $ac20
        clc
        adc #$02
        sta $d4
        lda #$00
        sta $d1
LA882:
        lda $d1
        ldx $ac23
        jsr LA823
        ldx $ac23
        lda $c08d,x
        lda $c08e,x
        tay
        lda $c08e,x
        lda $c08c,x
        tya
        bpl LA8A2
        lda #$02
        jmp LA8F9

LA8A2:
        jsr LAB63
        bcc LA8B5
        lda #$01
        ldy $d4
        cpy $ac1f
        bcs LA8B2
        lda #$04
LA8B2:
        jmp LA8F9

LA8B5:
        ldy $d4
        cpy $ac1f
        bcs LA8C1
        lda #$04
        jmp LA8F9

LA8C1:
        cpy $ac20
        bcc LA8CB
        lda #$03
        jmp LA8F9

LA8CB:
        lda $ac22
        sta $ac25
LA8D1:
        dec $ac25
        bne LA8DB
        lda #$01
        jmp LA8F9

LA8DB:
        ldx $ac23
        jsr LA96A
        bcs LA8D1
        lda $d8
        bne LA8D1
        ldx $ac23
        jsr read_address
        bcs LA8D1
        inc $d1
        lda $d1
        cmp #$23
        bcc LA882
        lda #$00
LA8F9:
        pha
        ldx $ac23
        lda $c088,x
        lda #$00
        jsr LA823
        pla
        rts

; +$1fb1  $a907
read_address:
        ldy #$20
LA909:
        dey
        beq LA968
LA90C:
        lda $c08c,x
        bpl LA90C
LA911:
        eor #$d5
        bne LA909
        nop
LA916:
        lda $c08c,x
        bpl LA916
        cmp #$aa
        bne LA911
        ldy #$56
LA921:
        lda $c08c,x
        bpl LA921
        cmp #$ad
        bne LA911
        lda #$00
LA92C:
        dey
        sty $d5
LA92F:
        lda $c08c,x
        bpl LA92F
        cmp #$96
        bne LA968
        ldy $d5
        bne LA92C
LA93C:
        sty $d5
LA93E:
        lda $c08c,x
        bpl LA93E
        cmp #$96
        bne LA968
        ldy $d5
        iny
        bne LA93C
LA94C:
        lda $c08c,x
        bpl LA94C
        cmp #$96
        bne LA968
LA955:
        lda $c08c,x
        bpl LA955
        cmp #$de
        bne LA968
        nop
LA95F:
        lda $c08c,x
        bpl LA95F
        cmp #$aa
        beq LA9C4
LA968:
        sec
        rts

LA96A:
        ldy #$fc
        sty $dc
LA96E:
        iny
        bne LA975
        inc $dc
        beq LA968
LA975:
        lda $c08c,x
        bpl LA975
LA97A:
        cmp #$d5
        bne LA96E
        nop
LA97F:
        lda $c08c,x
        bpl LA97F
        cmp #$aa
        bne LA97A
        ldy #$03
LA98A:
        lda $c08c,x
        bpl LA98A
        cmp #$96
        bne LA97A
        lda #$00
LA995:
        sta $db
LA997:
        lda $c08c,x
        bpl LA997
        rol a
        sta $dd
LA99F:
        lda $c08c,x
        bpl LA99F
        and $dd
        sta a:$00d7,y
        eor $db
        dey
        bpl LA995
        tay
        bne LA968
LA9B1:
        lda $c08c,x
        bpl LA9B1
        cmp #$de
        bne LA968
        nop
LA9BB:
        lda $c08c,x
        bpl LA9BB
        cmp #$aa
        bne LA968
LA9C4:
        clc
        rts

LA9C6:
        stx $ac37
        sta $ac36
        cmp $ac24
        beq LAA2D
        lda #$00
        sta $ac38
LA9D6:
        lda $ac24
        sta $ac39
        sec
        sbc $ac36
        beq LAA19
        bcs LA9EB
        eor #$ff
        inc $ac24
        bcc LA9F0
LA9EB:
        adc #$fe
        dec $ac24
LA9F0:
        cmp $ac38
        bcc LA9F8
        lda $ac38
LA9F8:
        cmp #$0c
        bcs LA9FD
        tay
LA9FD:
        sec
        jsr LAA1D
        lda $ab4b,y
        jsr LAB3A
        lda $ac39
        clc
        jsr LAA20
        lda $ab57,y
        jsr LAB3A
        inc $ac38
        bne LA9D6
LAA19:
        jsr LAB3A
        clc
LAA1D:
        lda $ac24
LAA20:
        and #$03
        rol a
        ora $ac37
        tax
        lda $c080,x
        ldx $ac37
LAA2D:
        rts

LAA2E:
        jsr LAC0E
        lda $c08d,x
        lda $c08e,x
        lda #$ff
        sta $c08f,x
        cmp $c08c,x
        pha
        pla
        nop
        ldy #$04
LAA44:
        pha
        pla
        jsr LAAA5
        dey
        bne LAA44
        lda #$d5
        jsr LAAA4
        lda #$aa
        jsr LAAA4
        lda #$ad
        jsr LAAA4
        ldy #$56
        nop
        nop
        nop
        bne LAA65
LAA62:
        jsr LAC0E
LAA65:
        nop
        nop
        lda #$96
        sta $c08d,x
        cmp $c08c,x
        dey
        bne LAA62
        bit $00
        nop
LAA75:
        jsr LAC0E
        lda #$96
        sta $c08d,x
        cmp $c08c,x
        lda #$96
        nop
        iny
        bne LAA75
        jsr LAAA4
        lda #$de
        jsr LAAA4
        lda #$aa
        jsr LAAA4
        lda #$eb
        jsr LAAA4
        lda #$ff
        jsr LAAA4
        lda $c08e,x
        lda $c08c,x
        rts

LAAA4:
        nop
LAAA5:
        pha
        pla
        sta $c08d,x
        cmp $c08c,x
        rts

; +$2158  $aaae
write_address:
        sec
        lda $c08d,x
        lda $c08e,x
        bmi LAB15
        lda #$ff
        sta $c08f,x
        cmp $c08c,x
        pha
        pla
LAAC1:
        jsr LAB1B
        jsr LAB1B
        sta $c08d,x
        cmp $c08c,x
        nop
        dey
        bne LAAC1
        lda #$d5
        jsr LAB2D
        lda #$aa
        jsr LAB2D
        lda #$96
        jsr LAB2D
        lda $d3
        jsr LAB1C
        lda $d1
        jsr LAB1C
        lda $d2
        jsr LAB1C
        lda $d3
        eor $d1
        eor $d2
        pha
        lsr a
        ora $d0
        sta $c08d,x
        lda $c08c,x
        pla
        ora #$aa
        jsr LAB2C
        lda #$de
        jsr LAB2D
        lda #$aa
        jsr LAB2D
        lda #$eb
        jsr LAB2D
        clc
LAB15:
        lda $c08e,x
        lda $c08c,x
LAB1B:
        rts

LAB1C:
        pha
        lsr a
        ora $d0
        sta $c08d,x
        cmp $c08c,x
        pla
        nop
        nop
        nop
        ora #$aa
LAB2C:
        nop
LAB2D:
        nop
        pha
        pla
        sta $c08d,x
        cmp $c08c,x
        rts

        ; +$21e1  $ab37  (3 bytes)
        .byte $00,$00,$00
LAB3A:
        ldx #$11
LAB3C:
        dex
        bne LAB3C
        inc $d9
        bne LAB45
        inc $da
LAB45:
        sec
        sbc #$01
        bne LAB3A
        rts

        ; +$21f5  $ab4b  (24 bytes)
        .byte $01, "0($ ", $1e, $1d, $1c, $1c, $1c, $1c, $1c, "p,&", $22
        .byte $1f,$1e,$1d,$1c,$1c,$1c,$1c,$1c
LAB63:
        lda $ac21
        sta $d6
LAB68:
        ldy #$80
        lda #$00
        sta $d2
        jmp LAB73

LAB71:
        ldy $d4
LAB73:
        ldx $ac23
        jsr write_address
        bcc LAB7E
        jmp LAC0E

LAB7E:
        ldx $ac23
        jsr LAA2E
        inc $d2
        lda $d2
        cmp #$10
        bcc LAB71
        ldy #$0f
        sty $d2
        lda $ac22
        sta $ac25
LAB96:
        sta $ac26,y
        dey
        bpl LAB96
        lda $d4
        sec
        sbc #$05
        tay
LABA2:
        jsr LAC0E
        jsr LAC0E
        pha
        pla
        nop
        nop
        dey
        bne LABA2
        ldx $ac23
        jsr LA96A
        bcs LABF3
        lda $d8
        beq LABCE
        dec $d4
        lda $d4
        cmp $ac1f
        bcs LABF3
        sec
        rts

LABC6:
        ldx $ac23
        jsr LA96A
        bcs LABE8
LABCE:
        ldx $ac23
        jsr read_address
        bcs LABE8
        ldy $d8
        lda $ac26,y
        bmi LABE8
        lda #$ff
        sta $ac26,y
        dec $d2
        bpl LABC6
        clc
        rts

LABE8:
        dec $ac25
        bne LABC6
        dec $d6
        bne LABF3
        sec
        rts

LABF3:
        lda $ac22
        asl a
        sta $ac25
LABFA:
        ldx $ac23
        jsr LA96A
        bcs LAC08
        lda $d8
        cmp #$0f
        beq LAC0F
LAC08:
        dec $ac25
        bne LABFA
        sec
LAC0E:
        rts

LAC0F:
        ldx #$d6
LAC11:
        jsr LAC0E
        jsr LAC0E
        bit $00
        dex
        bne LAC11
        jmp LAB68

        ; +$22c9  $ac1f  (27 bytes)
        .byte $0e,$1b,$03,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
