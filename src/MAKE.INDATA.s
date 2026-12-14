; MAKE.INDATA | ProDOS load $1E00 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

keyboard               = $c000
graphics               = $c050
full_screen            = $c052
page_two               = $c055
hires                  = $c057

.org $1e00  ; stored +$0000

; +$0000  $1e00
make_entry:
        jmp initialize

; +$0003  $1e03
; $00/01 = source. Read the two escape codes, then fill columns
; 39..0 from row 191 up. Map $02/03 to interleaved HGR lines.
unpack_columns:
        ldx #$00
        stx $1d
        stx $1f
        stx $f9
        lda ($00,x)
        sta $08
        inc $00
        lda ($00,x)
        sta $09
        inc $00
        ldy #$27
L1E19:
        ldx #$bf
        stx $1b
L1E1D:
        txa
        and #$c7
        sta $02
        ora #$08
        sta $03
        txa
        asl a
        asl a
        ror $02
        asl a
        rol $03
        ror $02
        asl a
        rol $03
        asl a
        ror $02
        jsr next_pixel_byte
        dec $1b
        ldx $1b
        cpx #$ff
        bne L1E1D
        dey
        cpy #$ff
        bne L1E19
        rts

; +$0047  $1e47
; X=0 for indirect addressing. $1d negative resumes a byte run.
; $1f negative resumes a block. $f9 counts encoded bytes in that block.
next_pixel_byte:
        ldx #$00
        bit $1d
        bmi L1EB1
        bit $1f
        bmi L1EC7
        lda ($00,x)
        sta $06
        cmp $08
        bne L1E78
L1E59:
        inc $00
        bne L1E5F
        inc $01
L1E5F:
        lda ($00,x)
        sta $1c
        inc $00
        bne L1E69
        inc $01
L1E69:
        lda ($00,x)
        sta $06
        inc $00
        bne L1E73
        inc $01
L1E73:
        sec
        ror $1d
        bne L1EB1
L1E78:
        cmp $09
        bne L1EA6
        inc $00
        bne L1E82
        inc $01
L1E82:
        lda ($00,x)
        sta $07
        sta $f9
        inc $00
        bne L1E8E
        inc $01
L1E8E:
        lda ($00,x)
        sta $1e
        inc $00
        bne L1E98
        inc $01
L1E98:
        lda $00
        sta $04
        lda $01
        sta $05
        lda #$80
        sta $1f
        bne L1EC7
L1EA6:
        lda $06
        sta ($02),y
        inc $00
        bne L1EB0
        inc $01
L1EB0:
        rts

L1EB1:
        lda $06
        sta ($02),y
        dec $1c
        bne L1EB0
        lda #$00
        sta $1d
        bit $1f
        bpl L1EB0
        dec $f9
        dec $f9
        bne L1EE3
L1EC7:
        lda ($00,x)
        cmp $08
        bne L1EDB
        lda $f9
L1ECF:
        bne L1E59
        lda $04
        sta $00
        lda $05
        sta $01
        bne L1ECF
L1EDB:
        sta ($02),y
        inc $00
        bne L1EE3
        inc $01
L1EE3:
        dec $f9
        bne L1EB0
        lda $07
        sta $f9
        dec $1e
        beq L1EF8
        lda $04
        sta $00
        lda $05
        sta $01
        rts

L1EF8:
        lda #$00
        sta $1f
        rts

; +$00fd  $1efd
; Source Y:X, target high A, page count $ff. Preserves X. Destroys A,Y.
copy_pages:
        stx $06
        sty $07
        sta $09
        ldy #$00
        sty $08
L1F07:
        lda ($06),y
        sta ($08),y
        iny
        bne L1F07
        inc $07
        inc $09
        dec $ff
        bne L1F07
        rts

; +$0117  $1f17
; Copy the logo decoder to $8700 and animation data to $6000.
; The second copy extends into the compressed title. Unpack the
; background at $2000, the logo at $9600 and reveal it on page two.
initialize:
        ldx #$00
        ldy #$20
        lda #$08
        sta $ff
        lda #$87
        jsr copy_pages
        ldx #$bd
        ldy #$27
        lda #$26
        sta $ff
        lda #$60
        jsr copy_pages
        lda #$ec
        sta $00
        lda #$49
        sta $01
        jsr unpack_columns
        jsr expand_logo
        jsr fade_in
        ldx #$0a
        lda #$00
L1F46:
        bit keyboard
        bmi L1F5B
        bit $c0e8
L1F4E:
        pha
L1F4F:
        sbc #$01
        bne L1F4F
        pla
        sbc #$01
        bne L1F4E
        dex
        bne L1F46
L1F5B:
        rts

; +$015c  $1f5c
fade_in:
        lda #$00
        tay
        sta $00
        ldx #$40
        stx $01
L1F65:
        sta ($00),y
        iny
        bne L1F65
        inc $01
        ldx $01
        cpx #$60
        bne L1F65
        bit hires
        bit full_screen
        bit page_two
        bit graphics
        ldx #$ff
        stx $00
        stx $01
        inx
        stx $07
        stx $08
L1F89:
        lsr $01
        ror $00
        bcc L1F95
        lda $01
        eor #$b4
        sta $01
L1F95:
        lda $00
        sta $02
        sta $05
        lda $01
        and #$1f
        clc
        adc #$40
        sta $03
        adc #$56
        sta $06
        lda $01
        and #$e0
        rol a
        rol a
        rol a
        rol a
        tay
        lda $1fd8,y
        tax
        ldy #$00
        and ($05),y
        sta $09
        txa
        eor #$ff
        and ($02),y
        ora $09
        sta ($02),y
        bit keyboard
        bmi L1FE0
        inc $07
        bne L1F89
        inc $08
        bne L1F89
        lda $9600
        sta $4000
        rts

        ; +$01d8  $1fd8  (8 bytes)
        .byte $80,$40,$20,$10,$08,$04,$02,$01
L1FE0:
        sty $02
        sty $05
        lda #$40
        sta $03
        lda #$96
        sta $06
        ldx #$20
L1FEE:
        lda ($05),y
        sta ($02),y
        iny
        bne L1FEE
        inc $06
        inc $03
        dex
        bne L1FEE
        rts

        ; +$01fd  $1ffd  (3 bytes)
        .byte $00,$00,$00

.org $8700  ; stored +$0200

; +$0200  $8700
; Decode at $876f. A high bit marks a run. The count following it
; is the number of extra copies. Set bit 7 on every output byte.
expand_logo:
        ldy #$00
        sty $06
        lda #$96
        sta $07
        sta $09
        tya
        ldx #$20
L870D:
        sta ($06),y
        iny
        bne L870D
        inc $07
        dex
        bne L870D
        stx $08
        lda #$6f
        sta $0a
        lda #$87
        sta $0b
        ldy #$00
L8723:
        lda ($0a),y
        bmi L8731
        jsr store_logo_byte
L872A:
        iny
        bne L8723
        inc $0b
        bne L8723
L8731:
        and #$7f
        jsr store_logo_byte
        iny
        bne L873B
        inc $0b
L873B:
        pha
        lda ($0a),y
        tax
        pla
L8740:
        jsr store_logo_byte
        dex
        bne L8740
        beq L872A

; +$0248  $8748
; Patch LDX below to preserve X. At $B700 discard the inner return
; address to end expansion before the disk service.
store_logo_byte:
        stx $875e
        ldx #$00
        ora #$80
        sta ($08,x)
        inc $08
        bne L875D
        inc $09
        ldx $09
        cpx #$b7
        beq L8760
L875D:
        ldx #$00
        rts

L8760:
        pla
        pla
        rts

        ; +$0263  $8763  (12 bytes)
        .byte $57,$c0,$2c,$52,$c0,$2c,$50,$c0,$2c,$55,$c0,$60
        .incbin "build/logo.bin"

.org $6000  ; stored +$09bd
        .incbin "build/intro_frames.bin"
        .incbin "build/intro_parts.bin"

.org $49ec  ; stored +$2bec
        .incbin "build/title.bin"
