; U1.SYSTEM | ProDOS load $2000 | see docs/memory-map.md
.setcpu "6502"
.segment "CODE"

reset_vector           = $03f2
mute_errors            = $b73c
request_flags          = $b73d
operation              = $b73e
buffer_lo              = $b73f
buffer_hi              = $b740
size_lo                = $b741
size_hi                = $b742
status                 = $b743
failed_command         = $b744
mli_error              = $b745
saved_x                = $b746
saved_y                = $b747
pathname               = $ba79
destination            = $baf2
byte_count             = $baf4
transferred            = $baf6
close_ref              = $baf9
prodos                 = $bf00
last_device            = $bf30
speaker                = $c030
home                   = $fc58
rom_wait               = $fca8
cout                   = $fded
move                   = $fe2c

.macro high_text message, suffix
        .repeat .strlen(message), I
                .byte .strat(message,I) | $80
        .endrepeat
        .ifnblank suffix
                .byte suffix
        .endif
        .byte 0
.endmacro

.org $2000  ; stored +$0000

; +$0000  $2000
system_entry:
        jmp bootstrap

        ; +$0003  $2003  (3 bytes)
        .byte $ee,$ee,$40

; +$0006  $2006
path_length:
        ; +$0006  $2006  (1 byte)
        .byte $08

; +$0007  $2007
startup_path:
        .byte "U1.INTRO",0
        .res 120,0

; +$0088  $2088
; Cold entry. Reset S, normalize the console, then move the banner/launch
; stub to $0100 before installing the persistent disk service at $B700.
bootstrap:
        sei
        lda #$00
        sta $bffd
        lda #$01
        sta $bffc
        ldx #$ff
        txs
        lda #$15
        jsr cout
        jsr $fe89
        jsr $fe93
        jsr $fb39
        jsr home
        lda #$23
        sta $3c
        lda #$22
        sta $3d
        lda #$91
        sta $3e
        lda #$22
        sta $3f
        lda #$00
        sta $42
        lda #$01
        sta $43
        ldy #$00
        jsr move
        lda #$07
        jsr $fb5b
        lda #$10
        sta $24
        jsr banner
        high_text "________"
        lda #$09
        jsr $fb5b
        lda #$10
        sta $24
        jsr banner
        high_text "Ultima I"
        lda #$0a
        jsr $fb5b
        lda #$10
        sta $24
        jsr banner
        high_text "________"
        lda #$0d
        jsr $fb5b
        lda #$07
        sta $24
        jsr banner
        high_text "The First Age of Darkness"
        lda #$17
        jsr $fb5b
        lda #$01
        sta $24
        jsr banner
        high_text "Copyright 1986 by Origin Systems, Inc."
        lda #$92
        sta $3c
        lda #$22
        sta $3d
        lda #$91
        sta $3e
        lda #$26
        sta $3f
        lda #$00
        sta $42
        lda #$b7
        sta $43
        ldy #$00
        jsr move
        lda $bf6f
        ora #$c0
        sta $bf6f
        lda $bf6e
        ora #$01
        sta $bf6e
        lda $bf98
        and #$30
        cmp #$30
        bne L21A0
        lda #$ff
        sta $c009
        sta banner
        sta $0101
        sta $c008
L21A0:
        lda last_device
        sta $bafb
        ldy path_length
        bne L21D6
        lda #$0f
        jsr $fb5b
        lda #$06
        sta $24
        jsr banner
        high_text "Can't find a startup file.", $8d
        jmp reset

; Terminate the configured path. If the prefix is empty and the path
; is relative, derive the containing directory from $0280.
L21D6:
        lda #$00
        sta startup_path,y
        lda #$c7
        jsr mli_call
        lda pathname
        bne L2214
        lda startup_path
        and #$7f
        cmp #$2f
        beq L2214
        ldy $0280
L21F1:
        lda $0280,y
        and #$7f
        cmp #$2f
        beq L21FD
        dey
        bne L21F1
L21FD:
        cpy #$02
        bcc L2214
        lda #$00
        sta $2047,y
L2206:
        lda $0280,y
        sta $2046,y
        dey
        bne L2206
        jsr set_prefix
        .word $2047
L2214:
        ldy path_length
L2217:
        lda path_length,y
        sta $02c0,y
        dey
        bpl L2217
        jmp launch

.org $0100  ; stored +$0223

; +$0223  $0100
; Inline high-bit text terminated by zero. Pop the return PC into the
; operand at $0111, print via COUT, resume after zero. Clobbers A,X,P.
banner:
        pla
        sta $0111
        pla
        sta $0112
L0108:
        inc $0111
        bne L0110
        inc $0112
L0110:
        lda $ffff
        beq L012A
        ora #$80
        ldx $fbb3
        cpx #$06
        beq L0124
        cmp #$e0
        bcc L0124
        and #$df
L0124:
        jsr cout
        jmp L0108

L012A:
        lda $0112
        pha
        lda $0111
        pha
        rts

; +$0256  $0133
reset:
        jmp (reset_vector)

; +$0259  $0136
; The file may overwrite $2000. Stay on page one while it loads.
; A return from RUN_PATH displays A in hex and follows the reset vector.
launch:
        jsr run_path
        .word startup_path
        pha
        lda #$0f
        jsr $fb5b
        lda #$07
        sta $24
        jsr banner
        high_text "<< Startup Error #$   >>"
        lda #$1a
        sta $24
        pla
        jsr $fdda
        jsr $fd8e
        jmp reset

.org $b700  ; stored +$0292

; +$0292  $b700
; Public JMP vectors. Two banks of calls choose inline names or pointers.
; See get_args for stack layout. Carry set reports an error in A.
mli_call:
        jmp issue_mli

; +$0295  $b703
load_file:
        jmp LB74C

; +$0298  $b706
read_literal:
        jmp LB765

; +$029b  $b709
write_literal:
        jmp LB774

; +$029e  $b70c
run_file:
        jmp LB7D8

; +$02a1  $b70f
prefix_literal:
        jmp LB88B

; +$02a4  $b712
exit_to_reset:
        jmp LB8B7

; +$02a7  $b715
read_block:
        jmp LB8BD

; +$02aa  $b718
write_block:
        jmp LB8C6

; +$02ad  $b71b
select_unit:
        jmp LB8E2

; +$02b0  $b71e
load_path:
        jmp LB748

; +$02b3  $b721
read_into:
        jmp LB761

; +$02b6  $b724
write_file:
        jmp LB770

; +$02b9  $b727
run_path:
        jmp execute_path

; +$02bc  $b72a
set_prefix:
        jmp LB887

; +$02bf  $b72d
delete_literal:
        jmp LB8A7

; +$02c2  $b730
delete_file:
        jmp destroy_path

; +$02c5  $b733
cache_literal:
        jmp LB906

; +$02c8  $b736
cache_path:
        jmp LB90A

; +$02cb  $b739
beep:
        jmp signal_error

        ; Request flags, buffer, status, error and saved registers.
        .res 12, $00
LB748:
        lda #$82
        bne LB74E
LB74C:
        lda #$02
LB74E:
        jsr get_args
LB751:
        jsr copy_path
        jsr file_info
        bcs LB75E
        lda #$01
        jsr transfer
LB75E:
        jmp finish_request

LB761:
        lda #$83
        bne LB767
LB765:
        lda #$03
LB767:
        jsr get_args
        jsr LB965
        jmp LB751

LB770:
        lda #$84
        bne LB776
LB774:
        lda #$04
LB776:
        jsr get_args
        jsr LB965
        jsr LB96F
        jsr copy_path
        jsr file_info
        bcc LB7AE
        ldx buffer_lo
        stx $bac0
        ldy buffer_hi
        sty $bac1
        lda #$06
        sta $babf
        ldx #$c3
        ldy #$01
        stx $babe
        sty $bac2
        lda #$c0
        jsr issue_mli
        bcs finish_request
        jsr file_info
        bcs finish_request
LB7AE:
        lda #$02
        jsr transfer

; +$0345  $b7b3
; Preserve status in A and carry across restoration of X,Y and the
; updated return PC. Errors also close files and ring the speaker.
finish_request:
        sta status
        bcc LB7C2
        jsr signal_error
        jsr signal_error
        jsr LB9D0
        sec
LB7C2:
        lda $b94c
        pha
        lda $b94b
        pha
        lda status
        ldx saved_x
        ldy saved_y
        rts

; +$0366  $b7d4
execute_path:
        lda #$81
        bne LB7DA
LB7D8:
        lda #$01
LB7DA:
        jsr get_args
        jsr copy_path
        jsr file_info
        bcs finish_request
        lda #$01
        jsr transfer
        bcs finish_request
        lda $b94c
        pha
        lda $b94b
        pha
        ldx saved_x
        ldy saved_y
        jsr enter_file
        clc
        lda #$00
        rts

; +$0393  $b801
enter_file:
        jmp (destination)

; +$0396  $b804
; X = $06 BIN type. Open first. Operations 1/2 use the file aux
; address, 3/4 use the caller buffer. Writes update metadata and EOF.
transfer:
        ldx #$06
        jsr open_file
        bcs LB886
        lda operation
        ldx buffer_lo
        ldy buffer_hi
        cmp #$03
        bcs LB81E
        ldx $bad4
        ldy $bad5
LB81E:
        stx destination
        sty $baf3
        ldx size_lo
        ldy size_hi
        cmp #$04
        beq LB844
        lda #$d1
        jsr issue_mli
        bcs LB886
        ldx $bae3
        ldy $bae4
        lda $bae5
        beq LB844
        lda #$0e
        sec
        rts

LB844:
        stx byte_count
        sty $baf5
        ldx operation
        lda #$ca
        cpx #$04
        bne LB87E
        lda #$cb
        jsr issue_mli
        bcs LB886
        lda buffer_hi
        sta $bad5
        lda buffer_lo
        sta $bad4
        jsr LB996
        bcs LB886
        lda #$00
        sta $bae5
        lda $baf7
        sta $bae4
        lda transferred
        sta $bae3
        lda #$d0
LB87E:
        jsr issue_mli
        bcs LB886
        jsr close_file
LB886:
        rts

LB887:
        lda #$85
        bne LB88D
LB88B:
        lda #$05
LB88D:
        jsr get_args
        jsr copy_path
        lda #$c6
        jsr issue_mli
        bcs LB8A0
        ldx last_device
        stx $bafb
LB8A0:
        jmp finish_request

; +$0435  $b8a3
destroy_path:
        lda #$88
        bne LB8A9
LB8A7:
        lda #$08
LB8A9:
        jsr get_args
        jsr copy_path
        lda #$c1
        jsr issue_mli
        jmp finish_request

LB8B7:
        jsr LB9D0
        jmp (reset_vector)

LB8BD:
        lda #$86
        jsr get_args
        lda #$80
        bne LB8CD
LB8C6:
        lda #$87
        jsr get_args
        lda #$81
LB8CD:
        sta $b8dc
        jsr LB979
        stx $bafe
        sty $baff
        jsr prodos
        .byte $00, $fa, $ba
LB8DF:
        jmp finish_request

LB8E2:
        sta $bafb
        clc
        rts

; +$0479  $b8e7
; A = operation with bit 7 set for an indirect name. Retain caller X/Y.
; Pull both return addresses and replace only the inner one. The outer
; PC becomes the operand of fetch_arg, advanced before each argument.
get_args:
        sta request_flags
        and #$3f
        sta operation
        stx saved_x
        sty saved_y
        pla
        tay
        pla
        tax
        pla
        sta $b94b
        pla
        sta $b94c
        txa
        pha
        tya
        pha
        rts

LB906:
        lda #$00
        beq LB90C
LB90A:
        lda #$80
LB90C:
        jsr get_args
        jsr copy_path
        clc
        bcc LB8DF

; +$04a7  $b915
; Patch the JSR at $B934 to read inline or indirect bytes.
; Emit a counted ProDOS pathname at $BA79. Clobbers A,X,Y.
copy_path:
        ldx #$42
        ldy #$b9
        bit request_flags
        bpl LB92B
        jsr fetch_word
        stx $b94f
        sty $b950
        ldx #$4e
        ldy #$b9
LB92B:
        stx $b935
        sty $b936
        ldx #$ff
LB933:
        inx
        jsr fetch_arg
        beq LB93E
        sta $ba7a,x
        bne LB933
LB93E:
        stx pathname
        rts

; +$04d4  $b942
fetch_arg:
        inc $b94b
        bne LB94A
        inc $b94c
LB94A:
        lda $ffff
        rts

; +$04e0  $b94e
fetch_indirect:
        lda $ffff
        inc $b94f
        bne LB959
        inc $b950
LB959:
        cmp #$00
        rts

; +$04ee  $b95c
fetch_word:
        jsr fetch_arg
        tax
        jsr fetch_arg
        tay
        rts

LB965:
        jsr fetch_word
        stx buffer_lo
        sty buffer_hi
        rts

LB96F:
        jsr fetch_word
        stx size_lo
        sty size_hi
        rts

LB979:
        jsr fetch_word
        stx $b985
        sty $b986
        ldy #$01
LB984:
        lda $ffff,y
        pha
        dey
        bpl LB984
        pla
        tax
        pla
        tay
        rts

; +$0522  $b990
file_info:
        ldy #$0a
        lda #$c4
        bne LB9A4
LB996:
        lda #$00
        ldx #$03
LB99A:
        sta $bad9,x
        dex
        bpl LB99A
        ldy #$07
        lda #$c3
LB9A4:
        sty $bacf
        jmp issue_mli

; +$053c  $b9aa
open_file:
        cpx $bad3
        bne LB9C8
        and $bad2
        beq LB9CC
        lda #$c8
        jsr issue_mli
        bcs LB9C7
        lda $baeb
        sta $baf1
        sta close_ref
        sta $bae2
LB9C7:
        rts

LB9C8:
        lda #$0d
        sec
        rts

LB9CC:
        lda #$0a
        sec
        rts

LB9D0:
        lda #$00
        sta close_ref

; +$0567  $b9d5
close_file:
        lda #$cc
        jmp issue_mli

; +$056c  $b9da
; Negative mute_errors suppresses the paired $C030 clicks.
; ROM WAIT takes the delay in A. Preserve processor flags.
signal_error:
        bit mute_errors
        bmi LB9FC
        php
        sei
        lda #$20
        sta tone_count
LB9E6:
        lda #$02
        jsr rom_wait
        sta speaker
        lda #$24
        jsr rom_wait
        sta speaker
        dec tone_count
        bne LB9E6
        plp
LB9FC:
        rts

; +$058f  $b9fd
tone_count:
        ; +$058f  $b9fd  (1 byte)
        .byte $00

; +$0590  $b9fe
; A = ProDOS command. Replace the inline command and low parameter
; pointer byte at $BA0D/E. Clobbers X and on error Y. Save the original
; error and command before translating to the game status code.
issue_mli:
        sta $ba0d
        and #$1f
        tax
        lda parameter_offsets,x
        sta $ba0e
        jsr prodos
        .byte 0
        .word $ba7a
        bcs LBA13
        rts

LBA13:
        sta mli_error
        ldy $ba0d
        sty failed_command
        ldx #$12
LBA1E:
        cmp prodos_errors,x
        beq LBA28
        dex
        bpl LBA1E
        ldx #$13
LBA28:
        lda game_errors,x
        sec
        rts

parameter_offsets:
        .byte $bb,$c7,$ca,$cf,$cf,$e1,$c7,$c7,$e6,$ec,$f0,$f0,$f8,$f8,$e1,$e1
        .byte $e1,$e1,$e1,$e1
prodos_errors:
        .byte $28,$2b,$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4b,$4c,$4d,$4e,$50,$53,$56
game_errors:
        .byte 3,4,16,12,12,18,6,6,7,19,9,17,13,5,2,10,20,11,12,8
        .res 17,0
        .assert * = pathname, error, "path buffer moved"
        .res 66,0
create_params:
        .byte 7
        .word pathname
        .byte $c3
        .res 8,0
path_params:
        .byte 1
        .word pathname
rename_params:
        .byte 2
        .word pathname,$0200
info_params:
        .byte 0
        .word pathname
        .res 15,0
eof_params:
        .byte 2,0,0,0,0
open_params:
        .byte 3
        .word pathname,$bb00
        .byte 0,3,0,$7f,$0d
transfer_params:
        .byte 4,0
        .word 0,0,0
close_params:
        .byte 1,0
block_params:
        .byte 3,0
        .word $bb00,0
        .assert * = $bb00, error, "loader overlaps ProDOS I/O buffer"
