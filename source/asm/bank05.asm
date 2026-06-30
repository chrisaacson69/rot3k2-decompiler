VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 5
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 5: found 31 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A00B  61                         PUSH_qimm   ; inline operand = 1
  $A00C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A00F  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A013  CF                         RETURN

; ============================================================
; sub $A014   (frame_off=-2, body @ $A019)
; ============================================================
  $A019  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A01C  72                         ADD_qimm   ; inline operand = 2
  $A01D  D6 2D A0                   JUMP_abs               $A02D
 >$A020  0B                         LOADL_quick   ; inline operand = 11
  $A021  8F 10                      BYTE_ADD_imm1          +16
  $A023  D3                         BYTE_DEREF
  $A024  8B 64                      BYTE_LOADR_imm1        +100
  $A026  C1                         CMPNE
  $A027  D8 2C A0                   JUMPF_abs              $A02C
  $A02A  40                         LOADL_qimm   ; inline operand = 0
  $A02B  CF                         RETURN
 >$A02C  0B                         LOADL_quick   ; inline operand = 11
 >$A02D  B0                         DEREF
  $A02E  2B                         STORE_quick   ; inline operand = 11
  $A02F  0B                         LOADL_quick   ; inline operand = 11
  $A030  D7 20 A0                   JUMPT_abs              $A020
  $A033  41                         LOADL_qimm   ; inline operand = 1
  $A034  CF                         RETURN

; ============================================================
; sub $A035   (frame_off=-8, body @ $A03A)
; ============================================================
  $A03A  60                         PUSH_qimm   ; inline operand = 0
  $A03B  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A03F  D8 43 A0                   JUMPF_abs              $A043
  $A042  CF                         RETURN
 >$A043  61                         PUSH_qimm   ; inline operand = 1
  $A044  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A047  8E 75 BB                   PUSH_imm2              $BB75
  $A04A  8E E0 00                   PUSH_imm2              $00E0
  $A04D  62                         PUSH_qimm   ; inline operand = 2
  $A04E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A052  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A055  41                         LOADL_qimm   ; inline operand = 1
  $A056  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A059  8E FF 00                   PUSH_imm2              $00FF
  $A05C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A05F  B3                         PUSHL
  $A060  60                         PUSH_qimm   ; inline operand = 0
  $A061  62                         PUSH_qimm   ; inline operand = 2
  $A062  67                         PUSH_qimm   ; inline operand = 7
  $A063  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A066  B3                         PUSHL
  $A067  60                         PUSH_qimm   ; inline operand = 0
  $A068  8E B0 B3                   PUSH_imm2              $B3B0
  $A06B  8E E0 00                   PUSH_imm2              $00E0
  $A06E  62                         PUSH_qimm   ; inline operand = 2
  $A06F  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A073  2B                         STORE_quick   ; inline operand = 11
  $A074  0B                         LOADL_quick   ; inline operand = 11
  $A075  D7 79 A0                   JUMPT_abs              $A079
  $A078  CF                         RETURN
 >$A079  61                         PUSH_qimm   ; inline operand = 1
  $A07A  60                         PUSH_qimm   ; inline operand = 0
  $A07B  69                         PUSH_qimm   ; inline operand = 9
  $A07C  AC 14 A0                   CALL_abs               $A014 (all_officers_max_support) {bytecode}
  $A07F  D7 88 A0                   JUMPT_abs              $A088
  $A082  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A085  D7 8C A0                   JUMPT_abs              $A08C
 >$A088  41                         LOADL_qimm   ; inline operand = 1
  $A089  D6 8D A0                   JUMP_abs               $A08D
 >$A08C  40                         LOADL_qimm   ; inline operand = 0
 >$A08D  B3                         PUSHL
  $A08E  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A092  D7 96 A0                   JUMPT_abs              $A096
  $A095  CF                         RETURN
 >$A096  40                         LOADL_qimm   ; inline operand = 0
  $A097  2A                         STORE_quick   ; inline operand = 10
  $A098  40                         LOADL_qimm   ; inline operand = 0
  $A099  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A09C  D6 C4 A0                   JUMP_abs               $A0C4
 >$A09F  0A                         LOADL_quick   ; inline operand = 10
  $A0A0  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A0A3  BB                         ADD
  $A0A4  D3                         BYTE_DEREF
  $A0A5  D8 C1 A0                   JUMPF_abs              $A0C1
  $A0A8  0A                         LOADL_quick   ; inline operand = 10
  $A0A9  D2                         LSHIFT1
  $A0AA  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A0AD  BB                         ADD
  $A0AE  B0                         DEREF
  $A0AF  28                         STORE_quick   ; inline operand = 8
  $A0B0  38                         PUSH_quick   ; inline operand = 8
  $A0B1  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A0B5  38                         PUSH_quick   ; inline operand = 8
  $A0B6  E9 B7 95 02                CALL_abs_imm1          $95B7 (calc_conscript_amount) {native}, $02
  $A0BA  D8 C1 A0                   JUMPF_abs              $A0C1
  $A0BD  41                         LOADL_qimm   ; inline operand = 1
  $A0BE  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$A0C1  0A                         LOADL_quick   ; inline operand = 10
  $A0C2  D0                         INC
  $A0C3  2A                         STORE_quick   ; inline operand = 10
 >$A0C4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A0C7  B3                         PUSHL
  $A0C8  0A                         LOADL_quick   ; inline operand = 10
  $A0C9  B4                         POPR
  $A0CA  C6                         UCMPLT
  $A0CB  D7 9F A0                   JUMPT_abs              $A09F
  $A0CE  40                         LOADL_qimm   ; inline operand = 0
  $A0CF  2A                         STORE_quick   ; inline operand = 10
  $A0D0  40                         LOADL_qimm   ; inline operand = 0
  $A0D1  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A0D4  D6 FE A0                   JUMP_abs               $A0FE
 >$A0D7  0A                         LOADL_quick   ; inline operand = 10
  $A0D8  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A0DB  BB                         ADD
  $A0DC  D3                         BYTE_DEREF
  $A0DD  D8 FB A0                   JUMPF_abs              $A0FB
  $A0E0  0A                         LOADL_quick   ; inline operand = 10
  $A0E1  D2                         LSHIFT1
  $A0E2  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A0E5  BB                         ADD
  $A0E6  B0                         DEREF
  $A0E7  28                         STORE_quick   ; inline operand = 8
  $A0E8  38                         PUSH_quick   ; inline operand = 8
  $A0E9  8E 53 B5                   PUSH_imm2              $B553
  $A0EC  8E E3 00                   PUSH_imm2              $00E3
  $A0EF  62                         PUSH_qimm   ; inline operand = 2
  $A0F0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A0F4  D8 FB A0                   JUMPF_abs              $A0FB
  $A0F7  41                         LOADL_qimm   ; inline operand = 1
  $A0F8  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$A0FB  0A                         LOADL_quick   ; inline operand = 10
  $A0FC  D0                         INC
  $A0FD  2A                         STORE_quick   ; inline operand = 10
 >$A0FE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A101  B3                         PUSHL
  $A102  0A                         LOADL_quick   ; inline operand = 10
  $A103  B4                         POPR
  $A104  C6                         UCMPLT
  $A105  D7 D7 A0                   JUMPT_abs              $A0D7
  $A108  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A10B  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A10E  D8 1E A1                   JUMPF_abs              $A11E
  $A111  8E 14 B8                   PUSH_imm2              $B814 (msg_skill_has_improved)
  $A114  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A118  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A11B  D6 28 A1                   JUMP_abs               $A128
 >$A11E  8E 27 B8                   PUSH_imm2              $B827 (msg_skill_did_not_improve)
  $A121  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A125  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$A128  CF                         RETURN

; ============================================================
; sub $A129   (frame_off=+0, body @ $A12E)
; ============================================================
  $A12E  60                         PUSH_qimm   ; inline operand = 0
  $A12F  60                         PUSH_qimm   ; inline operand = 0
  $A130  62                         PUSH_qimm   ; inline operand = 2
  $A131  8D 1A                      BYTE_PUSH_imm1         +26
  $A133  8D 18                      BYTE_PUSH_imm1         +24
  $A135  63                         PUSH_qimm   ; inline operand = 3
  $A136  67                         PUSH_qimm   ; inline operand = 7
  $A137  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A13B  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $A13E  D8 52 A1                   JUMPF_abs              $A152
  $A141  8D 18                      BYTE_PUSH_imm1         +24
  $A143  63                         PUSH_qimm   ; inline operand = 3
  $A144  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A148  AA 02 7D                   PUSH_abs               $7D02 (input_amount)
  $A14B  8E 3D B8                   PUSH_imm2              $B83D (msg_send_home_soldiers)
  $A14E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$A152  8D 19                      BYTE_PUSH_imm1         +25
  $A154  63                         PUSH_qimm   ; inline operand = 3
  $A155  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A159  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $A15C  D8 7D A1                   JUMPF_abs              $A17D
  $A15F  8E 30 75                   PUSH_imm2              $7530
  $A162  AA 02 7D                   PUSH_abs               $7D02 (input_amount)
  $A165  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A168  7C                         ADD_qimm   ; inline operand = 12
  $A169  B3                         PUSHL
  $A16A  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $A16E  60                         PUSH_qimm   ; inline operand = 0
  $A16F  60                         PUSH_qimm   ; inline operand = 0
  $A170  62                         PUSH_qimm   ; inline operand = 2
  $A171  8D 1A                      BYTE_PUSH_imm1         +26
  $A173  8D 18                      BYTE_PUSH_imm1         +24
  $A175  63                         PUSH_qimm   ; inline operand = 3
  $A176  67                         PUSH_qimm   ; inline operand = 7
  $A177  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A17B  41                         LOADL_qimm   ; inline operand = 1
  $A17C  CF                         RETURN
 >$A17D  60                         PUSH_qimm   ; inline operand = 0
  $A17E  60                         PUSH_qimm   ; inline operand = 0
  $A17F  62                         PUSH_qimm   ; inline operand = 2
  $A180  8D 1A                      BYTE_PUSH_imm1         +26
  $A182  8D 18                      BYTE_PUSH_imm1         +24
  $A184  63                         PUSH_qimm   ; inline operand = 3
  $A185  67                         PUSH_qimm   ; inline operand = 7
  $A186  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A18A  40                         LOADL_qimm   ; inline operand = 0
  $A18B  CF                         RETURN

; ============================================================
; sub $A18C   (frame_off=-16, body @ $A191)
; ============================================================
  $A191  40                         LOADL_qimm   ; inline operand = 0
  $A192  24                         STORE_quick   ; inline operand = 4
  $A193  40                         LOADL_qimm   ; inline operand = 0
  $A194  A9 04 7D                   BYTE_STORE_abs         $7D04
  $A197  61                         PUSH_qimm   ; inline operand = 1
  $A198  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A19B  8E 75 BB                   PUSH_imm2              $BB75
  $A19E  8E E0 00                   PUSH_imm2              $00E0
  $A1A1  62                         PUSH_qimm   ; inline operand = 2
  $A1A2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A1A6  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A1A9  58                         LOADR_qimm   ; inline operand = 8
  $A1AA  C8                         UCMPGT
  $A1AB  D8 B2 A1                   JUMPF_abs              $A1B2
  $A1AE  40                         LOADL_qimm   ; inline operand = 0
  $A1AF  D6 B3 A1                   JUMP_abs               $A1B3
 >$A1B2  41                         LOADL_qimm   ; inline operand = 1
 >$A1B3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A1B6  8E CC AE                   PUSH_imm2              $AECC
  $A1B9  8E E0 00                   PUSH_imm2              $00E0
  $A1BC  62                         PUSH_qimm   ; inline operand = 2
  $A1BD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A1C1  40                         LOADL_qimm   ; inline operand = 0
  $A1C2  A9 22 79                   BYTE_STORE_abs         $7922 (roster_scroll)
  $A1C5  8E A1 AF                   PUSH_imm2              $AFA1
  $A1C8  8E E0 00                   PUSH_imm2              $00E0
  $A1CB  62                         PUSH_qimm   ; inline operand = 2
  $A1CC  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A1D0  8E E8 B0                   PUSH_imm2              $B0E8
  $A1D3  8E E0 00                   PUSH_imm2              $00E0
  $A1D6  62                         PUSH_qimm   ; inline operand = 2
  $A1D7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A1DB  8D 10                      BYTE_PUSH_imm1         +16
  $A1DD  60                         PUSH_qimm   ; inline operand = 0
  $A1DE  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $A1E2  60                         PUSH_qimm   ; inline operand = 0
  $A1E3  64                         PUSH_qimm   ; inline operand = 4
  $A1E4  61                         PUSH_qimm   ; inline operand = 1
  $A1E5  8E 56 AE                   PUSH_imm2              $AE56
  $A1E8  8E E0 00                   PUSH_imm2              $00E0
  $A1EB  62                         PUSH_qimm   ; inline operand = 2
  $A1EC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A1F0  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A1F3  AC BD 97                   CALL_abs               $97BD (cmd_conscript) {native}
  $A1F6  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $A1F9  D7 0A A2                   JUMPT_abs              $A20A
  $A1FC  60                         PUSH_qimm   ; inline operand = 0
  $A1FD  64                         PUSH_qimm   ; inline operand = 4
  $A1FE  61                         PUSH_qimm   ; inline operand = 1
  $A1FF  8E 56 AE                   PUSH_imm2              $AE56
  $A202  8E E0 00                   PUSH_imm2              $00E0
  $A205  62                         PUSH_qimm   ; inline operand = 2
  $A206  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$A20A  60                         PUSH_qimm   ; inline operand = 0
  $A20B  60                         PUSH_qimm   ; inline operand = 0
  $A20C  63                         PUSH_qimm   ; inline operand = 3
  $A20D  8D 1A                      BYTE_PUSH_imm1         +26
  $A20F  8D 17                      BYTE_PUSH_imm1         +23
  $A211  63                         PUSH_qimm   ; inline operand = 3
  $A212  67                         PUSH_qimm   ; inline operand = 7
  $A213  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A217  41                         LOADL_qimm   ; inline operand = 1
  $A218  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A21B  47                         LOADL_qimm   ; inline operand = 7
  $A21C  26                         STORE_quick   ; inline operand = 6
 >$A21D  40                         LOADL_qimm   ; inline operand = 0
  $A21E  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $A221  8D 17                      BYTE_PUSH_imm1         +23
  $A223  63                         PUSH_qimm   ; inline operand = 3
  $A224  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A228  AA 02 7D                   PUSH_abs               $7D02 (input_amount)
  $A22B  8E 55 B8                   PUSH_imm2              $B855 (msg_remaining_soldiers)
  $A22E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A232  8D 19                      BYTE_PUSH_imm1         +25
  $A234  63                         PUSH_qimm   ; inline operand = 3
  $A235  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A239  8E 6E B8                   PUSH_imm2              $B86E
  $A23C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A240  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A243  57                         LOADR_qimm   ; inline operand = 7
  $A244  DA                         AND
  $A245  28                         STORE_quick   ; inline operand = 8
  $A246  08                         LOADL_quick   ; inline operand = 8
  $A247  D8 4E A2                   JUMPF_abs              $A24E
  $A24A  08                         LOADL_quick   ; inline operand = 8
  $A24B  D6 4F A2                   JUMP_abs               $A24F
 >$A24E  48                         LOADL_qimm   ; inline operand = 8
 >$A24F  28                         STORE_quick   ; inline operand = 8
  $A250  62                         PUSH_qimm   ; inline operand = 2
  $A251  67                         PUSH_qimm   ; inline operand = 7
  $A252  63                         PUSH_qimm   ; inline operand = 3
  $A253  DE F4 FF                   LEAL_far               $FFF4
  $A256  B3                         PUSHL
  $A257  38                         PUSH_quick   ; inline operand = 8
  $A258  8E 3D B2                   PUSH_imm2              $B23D
  $A25B  8E E0 00                   PUSH_imm2              $00E0
  $A25E  62                         PUSH_qimm   ; inline operand = 2
  $A25F  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A263  27                         STORE_quick   ; inline operand = 7
  $A264  07                         LOADL_quick   ; inline operand = 7
  $A265  D9 03 00 FF FF 76 A2 00 40 8B A2 00 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 65535=>$A276 16384=>$A28B 32768=>$A2B4 default=>$A296
 >$A276  AC 29 A1                   CALL_abs               $A129 (prompt_distribute_gold) {bytecode}
  $A279  D8 1D A2                   JUMPF_abs              $A21D
  $A27C  8E C0 AF                   PUSH_imm2              $AFC0
  $A27F  8E E0 00                   PUSH_imm2              $00E0
  $A282  62                         PUSH_qimm   ; inline operand = 2
  $A283  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A287  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $A28A  CF                         RETURN
 >$A28B  06                         LOADL_quick   ; inline operand = 6
  $A28C  8F F9                      BYTE_ADD_imm1          -7
  $A28E  51                         LOADR_qimm   ; inline operand = 1
  $A28F  BE                         URSHIFT
  $A290  D0                         INC
  $A291  27                         STORE_quick   ; inline operand = 7
  $A292  41                         LOADL_qimm   ; inline operand = 1
  $A293  A2 F2 FF                   BYTE_STORE_far         $FFF2
 >$A296  40                         LOADL_qimm   ; inline operand = 0
  $A297  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $A29A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A29D  17                         LOADR_quick   ; inline operand = 7
  $A29E  BB                         ADD
  $A29F  8F FE                      BYTE_ADD_imm1          -2
  $A2A1  29                         STORE_quick   ; inline operand = 9
  $A2A2  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A2A5  B3                         PUSHL
  $A2A6  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $A2A9  8B 64                      BYTE_LOADR_imm1        +100
  $A2AB  C9                         UCMPGE
  $A2AC  D8 37 A3                   JUMPF_abs              $A337
  $A2AF  89 64                      BYTE_LOADL_imm1        +100
  $A2B1  D6 3A A3                   JUMP_abs               $A33A
 >$A2B4  DE F0 FF                   LEAL_far               $FFF0
  $A2B7  B3                         PUSHL
  $A2B8  8E 25 B1                   PUSH_imm2              $B125
  $A2BB  8E E0 00                   PUSH_imm2              $00E0
  $A2BE  62                         PUSH_qimm   ; inline operand = 2
  $A2BF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A2C3  D9 03 00 02 00 D4 A2 01 00 E9 A2 00 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 2=>$A2D4 1=>$A2E9 0=>$A317 default=>$A21D
 >$A2D4  AC 29 A1                   CALL_abs               $A129 (prompt_distribute_gold) {bytecode}
  $A2D7  D8 1D A2                   JUMPF_abs              $A21D
  $A2DA  8E C0 AF                   PUSH_imm2              $AFC0
  $A2DD  8E E0 00                   PUSH_imm2              $00E0
  $A2E0  62                         PUSH_qimm   ; inline operand = 2
  $A2E1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A2E5  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $A2E8  CF                         RETURN
 >$A2E9  41                         LOADL_qimm   ; inline operand = 1
  $A2EA  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A2ED  61                         PUSH_qimm   ; inline operand = 1
  $A2EE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A2F1  B3                         PUSHL
  $A2F2  04                         LOADL_quick   ; inline operand = 4
  $A2F3  D0                         INC
  $A2F4  B3                         PUSHL
  $A2F5  8E D6 B1                   PUSH_imm2              $B1D6
  $A2F8  8E E0 00                   PUSH_imm2              $00E0
  $A2FB  62                         PUSH_qimm   ; inline operand = 2
  $A2FC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$A300  60                         PUSH_qimm   ; inline operand = 0
  $A301  64                         PUSH_qimm   ; inline operand = 4
  $A302  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A305  B3                         PUSHL
  $A306  8E 56 AE                   PUSH_imm2              $AE56
  $A309  8E E0 00                   PUSH_imm2              $00E0
  $A30C  62                         PUSH_qimm   ; inline operand = 2
  $A30D  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A311  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A314  D6 1D A2                   JUMP_abs               $A21D
 >$A317  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A31A  D7 1D A2                   JUMPT_abs              $A21D
  $A31D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A320  D2                         LSHIFT1
  $A321  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A324  BB                         ADD
  $A325  B0                         DEREF
  $A326  D7 2D A3                   JUMPT_abs              $A32D
  $A329  41                         LOADL_qimm   ; inline operand = 1
  $A32A  D6 31 A3                   JUMP_abs               $A331
 >$A32D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A330  D0                         INC
 >$A331  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A334  D6 00 A3                   JUMP_abs               $A300
 >$A337  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
 >$A33A  B3                         PUSHL
  $A33B  09                         LOADL_quick   ; inline operand = 9
  $A33C  D2                         LSHIFT1
  $A33D  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A340  BB                         ADD
  $A341  B0                         DEREF
  $A342  B3                         PUSHL
  $A343  8E 68 B8                   PUSH_imm2              $B868
  $A346  8E E2 00                   PUSH_imm2              $00E2
  $A349  62                         PUSH_qimm   ; inline operand = 2
  $A34A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A34E  60                         PUSH_qimm   ; inline operand = 0
  $A34F  64                         PUSH_qimm   ; inline operand = 4
  $A350  39                         PUSH_quick   ; inline operand = 9
  $A351  8E 74 AD                   PUSH_imm2              $AD74
  $A354  8E E0 00                   PUSH_imm2              $00E0
  $A357  62                         PUSH_qimm   ; inline operand = 2
  $A358  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A35C  60                         PUSH_qimm   ; inline operand = 0
  $A35D  60                         PUSH_qimm   ; inline operand = 0
  $A35E  61                         PUSH_qimm   ; inline operand = 1
  $A35F  8D 1A                      BYTE_PUSH_imm1         +26
  $A361  8D 19                      BYTE_PUSH_imm1         +25
  $A363  63                         PUSH_qimm   ; inline operand = 3
  $A364  67                         PUSH_qimm   ; inline operand = 7
  $A365  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A369  D6 1D A2                   JUMP_abs               $A21D

; ============================================================
; sub $A36C   (frame_off=-2, body @ $A371)
; ============================================================
  $A371  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A374  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A378  D7 7C A3                   JUMPT_abs              $A37C
  $A37B  CF                         RETURN
 >$A37C  60                         PUSH_qimm   ; inline operand = 0
  $A37D  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A381  D8 85 A3                   JUMPF_abs              $A385
  $A384  CF                         RETURN
 >$A385  41                         LOADL_qimm   ; inline operand = 1
  $A386  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A389  41                         LOADL_qimm   ; inline operand = 1
  $A38A  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A38D  62                         PUSH_qimm   ; inline operand = 2
  $A38E  60                         PUSH_qimm   ; inline operand = 0
  $A38F  63                         PUSH_qimm   ; inline operand = 3
  $A390  61                         PUSH_qimm   ; inline operand = 1
  $A391  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A394  8E 75 BB                   PUSH_imm2              $BB75
  $A397  8E E0 00                   PUSH_imm2              $00E0
  $A39A  62                         PUSH_qimm   ; inline operand = 2
  $A39B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A39F  B3                         PUSHL
  $A3A0  60                         PUSH_qimm   ; inline operand = 0
  $A3A1  8E 56 B3                   PUSH_imm2              $B356
  $A3A4  8E E0 00                   PUSH_imm2              $00E0
  $A3A7  62                         PUSH_qimm   ; inline operand = 2
  $A3A8  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A3AC  2B                         STORE_quick   ; inline operand = 11
  $A3AD  0B                         LOADL_quick   ; inline operand = 11
  $A3AE  D8 CD A3                   JUMPF_abs              $A3CD
  $A3B1  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A3B4  40                         LOADL_qimm   ; inline operand = 0
  $A3B5  A8 02 7D                   STORE_abs              $7D02 (input_amount)
  $A3B8  41                         LOADL_qimm   ; inline operand = 1
  $A3B9  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A3BC  AC 8C A1                   CALL_abs               $A18C (reward_officers_screen) {bytecode}
  $A3BF  D7 C7 A3                   JUMPT_abs              $A3C7
  $A3C2  3B                         PUSH_quick   ; inline operand = 11
  $A3C3  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
 >$A3C7  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A3CA  D6 D8 A3                   JUMP_abs               $A3D8
 >$A3CD  8E C0 AF                   PUSH_imm2              $AFC0
  $A3D0  8E E0 00                   PUSH_imm2              $00E0
  $A3D3  62                         PUSH_qimm   ; inline operand = 2
  $A3D4  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$A3D8  61                         PUSH_qimm   ; inline operand = 1
  $A3D9  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A3DC  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A3E0  CF                         RETURN

; ============================================================
; sub $A3E1   (frame_off=-2, body @ $A3E6)
; ============================================================
  $A3E6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A3E9  72                         ADD_qimm   ; inline operand = 2
  $A3EA  D6 10 A4                   JUMP_abs               $A410
 >$A3ED  0B                         LOADL_quick   ; inline operand = 11
  $A3EE  8F 10                      BYTE_ADD_imm1          +16
  $A3F0  B3                         PUSHL
  $A3F1  0B                         LOADL_quick   ; inline operand = 11
  $A3F2  7C                         ADD_qimm   ; inline operand = 12
  $A3F3  B0                         DEREF
  $A3F4  B3                         PUSHL
  $A3F5  89 64                      BYTE_LOADL_imm1        +100
  $A3F7  B4                         POPR
  $A3F8  BC                         SUB
  $A3F9  B3                         PUSHL
  $A3FA  60                         PUSH_qimm   ; inline operand = 0
  $A3FB  0B                         LOADL_quick   ; inline operand = 11
  $A3FC  7C                         ADD_qimm   ; inline operand = 12
  $A3FD  B0                         DEREF
  $A3FE  B3                         PUSHL
  $A3FF  0B                         LOADL_quick   ; inline operand = 11
  $A400  8F 10                      BYTE_ADD_imm1          +16
  $A402  D3                         BYTE_DEREF
  $A403  B3                         PUSHL
  $A404  E9 0E E2 08                CALL_abs_imm1          $E20E (weighted_avg) {bytecode}, $08
  $A408  D4                         BYTE_POPSTORE
  $A409  0B                         LOADL_quick   ; inline operand = 11
  $A40A  7C                         ADD_qimm   ; inline operand = 12
  $A40B  B3                         PUSHL
  $A40C  89 64                      BYTE_LOADL_imm1        +100
  $A40E  B1                         POPSTORE
  $A40F  0B                         LOADL_quick   ; inline operand = 11
 >$A410  B0                         DEREF
  $A411  2B                         STORE_quick   ; inline operand = 11
  $A412  0B                         LOADL_quick   ; inline operand = 11
  $A413  D7 ED A3                   JUMPT_abs              $A3ED
  $A416  CF                         RETURN

; ============================================================
; sub $A417   (frame_off=-4, body @ $A41C)
; ============================================================
  $A41C  41                         LOADL_qimm   ; inline operand = 1
  $A41D  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A420  63                         PUSH_qimm   ; inline operand = 3
  $A421  60                         PUSH_qimm   ; inline operand = 0
  $A422  63                         PUSH_qimm   ; inline operand = 3
  $A423  61                         PUSH_qimm   ; inline operand = 1
  $A424  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A427  8E 75 BB                   PUSH_imm2              $BB75
  $A42A  8E E0 00                   PUSH_imm2              $00E0
  $A42D  62                         PUSH_qimm   ; inline operand = 2
  $A42E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A432  B3                         PUSHL
  $A433  60                         PUSH_qimm   ; inline operand = 0
  $A434  8E 56 B3                   PUSH_imm2              $B356
  $A437  8E E0 00                   PUSH_imm2              $00E0
  $A43A  62                         PUSH_qimm   ; inline operand = 2
  $A43B  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A43F  2A                         STORE_quick   ; inline operand = 10
  $A440  0A                         LOADL_quick   ; inline operand = 10
  $A441  D7 45 A4                   JUMPT_abs              $A445
  $A444  CF                         RETURN
 >$A445  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A448  3C                         PUSH_quick   ; inline operand = 12
  $A449  61                         PUSH_qimm   ; inline operand = 1
  $A44A  8E 7B B8                   PUSH_imm2              $B87B (msg_hire_how_many_100s_of)
  $A44D  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A451  2B                         STORE_quick   ; inline operand = 11
  $A452  0B                         LOADL_quick   ; inline operand = 11
  $A453  8B FF                      BYTE_LOADR_imm1        -1
  $A455  C0                         CMPEQ
  $A456  D8 5A A4                   JUMPF_abs              $A45A
  $A459  CF                         RETURN
 >$A45A  3A                         PUSH_quick   ; inline operand = 10
  $A45B  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A45F  3B                         PUSH_quick   ; inline operand = 11
  $A460  8E 9C B5                   PUSH_imm2              $B59C
  $A463  8E E3 00                   PUSH_imm2              $00E3
  $A466  62                         PUSH_qimm   ; inline operand = 2
  $A467  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A46B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A46E  72                         ADD_qimm   ; inline operand = 2
  $A46F  B0                         DEREF
  $A470  B3                         PUSHL
  $A471  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A475  51                         LOADR_qimm   ; inline operand = 1
  $A476  C0                         CMPEQ
  $A477  D8 9B A4                   JUMPF_abs              $A49B
  $A47A  0A                         LOADL_quick   ; inline operand = 10
  $A47B  8F 10                      BYTE_ADD_imm1          +16
  $A47D  B3                         PUSHL
  $A47E  3B                         PUSH_quick   ; inline operand = 11
  $A47F  60                         PUSH_qimm   ; inline operand = 0
  $A480  0A                         LOADL_quick   ; inline operand = 10
  $A481  7C                         ADD_qimm   ; inline operand = 12
  $A482  B0                         DEREF
  $A483  B3                         PUSHL
  $A484  0A                         LOADL_quick   ; inline operand = 10
  $A485  8F 10                      BYTE_ADD_imm1          +16
  $A487  D3                         BYTE_DEREF
  $A488  B3                         PUSHL
  $A489  E9 0E E2 08                CALL_abs_imm1          $E20E (weighted_avg) {bytecode}, $08
  $A48D  D4                         BYTE_POPSTORE
  $A48E  8D 64                      BYTE_PUSH_imm1         +100
  $A490  3B                         PUSH_quick   ; inline operand = 11
  $A491  0A                         LOADL_quick   ; inline operand = 10
  $A492  7C                         ADD_qimm   ; inline operand = 12
  $A493  B3                         PUSHL
  $A494  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $A498  D6 B0 A4                   JUMP_abs               $A4B0
 >$A49B  AC 8B 95                   CALL_abs               $958B (sum_troop_deficit) {native}
  $A49E  1B                         LOADR_quick   ; inline operand = 11
  $A49F  C7                         UCMPLE
  $A4A0  D8 A9 A4                   JUMPF_abs              $A4A9
  $A4A3  AC E1 A3                   CALL_abs               $A3E1 (restore_officers_loyalty) {bytecode}
  $A4A6  D6 B0 A4                   JUMP_abs               $A4B0
 >$A4A9  0B                         LOADL_quick   ; inline operand = 11
  $A4AA  A8 02 7D                   STORE_abs              $7D02 (input_amount)
  $A4AD  AC 8C A1                   CALL_abs               $A18C (reward_officers_screen) {bytecode}
 >$A4B0  CF                         RETURN

; ============================================================
; sub $A4B1   (frame_off=-2, body @ $A4B6)
; ============================================================
  $A4B6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4B9  78                         ADD_qimm   ; inline operand = 8
  $A4BA  B0                         DEREF
  $A4BB  5A                         LOADR_qimm   ; inline operand = 10
  $A4BC  C6                         UCMPLT
  $A4BD  D8 C6 A4                   JUMPF_abs              $A4C6
  $A4C0  62                         PUSH_qimm   ; inline operand = 2
  $A4C1  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A4C5  CF                         RETURN
 >$A4C6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4C9  7A                         ADD_qimm   ; inline operand = 10
  $A4CA  B0                         DEREF
  $A4CB  51                         LOADR_qimm   ; inline operand = 1
  $A4CC  C6                         UCMPLT
  $A4CD  D8 D6 A4                   JUMPF_abs              $A4D6
  $A4D0  69                         PUSH_qimm   ; inline operand = 9
  $A4D1  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A4D5  CF                         RETURN
 >$A4D6  8E DF B4                   PUSH_imm2              $B4DF
  $A4D9  8E E3 00                   PUSH_imm2              $00E3
  $A4DC  62                         PUSH_qimm   ; inline operand = 2
  $A4DD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A4E1  2B                         STORE_quick   ; inline operand = 11
  $A4E2  D7 EB A4                   JUMPT_abs              $A4EB
  $A4E5  6A                         PUSH_qimm   ; inline operand = 10
  $A4E6  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A4EA  CF                         RETURN
 >$A4EB  60                         PUSH_qimm   ; inline operand = 0
  $A4EC  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A4F0  D8 F4 A4                   JUMPF_abs              $A4F4
  $A4F3  CF                         RETURN
 >$A4F4  3B                         PUSH_quick   ; inline operand = 11
  $A4F5  E9 17 A4 02                CALL_abs_imm1          $A417 (execute_sell) {bytecode}, $02
  $A4F9  4F                         LOADL_qimm   ; inline operand = 15
  $A4FA  CD                         SWAP
  $A4FB  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A4FE  DB                         OR
  $A4FF  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A502  60                         PUSH_qimm   ; inline operand = 0
  $A503  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A506  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A50A  CF                         RETURN

; ============================================================
; sub $A50B   (frame_off=-6, body @ $A510)
; ============================================================
  $A510  8A 52 7D                   LOADL_imm2             $7D52 (march_group)
  $A513  2A                         STORE_quick   ; inline operand = 10
  $A514  60                         PUSH_qimm   ; inline operand = 0
  $A515  66                         PUSH_qimm   ; inline operand = 6
  $A516  66                         PUSH_qimm   ; inline operand = 6
  $A517  8E 6F AB                   PUSH_imm2              $AB6F
  $A51A  8E E0 00                   PUSH_imm2              $00E0
  $A51D  62                         PUSH_qimm   ; inline operand = 2
  $A51E  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A522  40                         LOADL_qimm   ; inline operand = 0
  $A523  A8 6C 7D                   STORE_abs              $7D6C (transfer_troops)
  $A526  40                         LOADL_qimm   ; inline operand = 0
  $A527  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A52A  40                         LOADL_qimm   ; inline operand = 0
  $A52B  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$A52E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A531  D2                         LSHIFT1
  $A532  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A535  BB                         ADD
  $A536  B0                         DEREF
  $A537  29                         STORE_quick   ; inline operand = 9
  $A538  D7 D1 A5                   JUMPT_abs              $A5D1
  $A53B  3A                         PUSH_quick   ; inline operand = 10
  $A53C  40                         LOADL_qimm   ; inline operand = 0
  $A53D  B1                         POPSTORE
  $A53E  60                         PUSH_qimm   ; inline operand = 0
  $A53F  6C                         PUSH_qimm   ; inline operand = 12
  $A540  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A544  8E AA B8                   PUSH_imm2              $B8AA (msg_attack)
  $A547  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A54B  61                         PUSH_qimm   ; inline operand = 1
  $A54C  6D                         PUSH_qimm   ; inline operand = 13
  $A54D  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A551  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A554  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $A558  D0                         INC
  $A559  B3                         PUSHL
  $A55A  8E B2 B8                   PUSH_imm2              $B8B2 (msg_prov)
  $A55D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A561  62                         PUSH_qimm   ; inline operand = 2
  $A562  6C                         PUSH_qimm   ; inline operand = 12
  $A563  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A567  8E BB B8                   PUSH_imm2              $B8BB (msg_ruler)
  $A56A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A56E  63                         PUSH_qimm   ; inline operand = 3
  $A56F  6D                         PUSH_qimm   ; inline operand = 13
  $A570  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A574  62                         PUSH_qimm   ; inline operand = 2
  $A575  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A578  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A57C  B0                         DEREF
  $A57D  B3                         PUSHL
  $A57E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A582  B3                         PUSHL
  $A583  8E C3 B8                   PUSH_imm2              $B8C3
  $A586  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A58A  64                         PUSH_qimm   ; inline operand = 4
  $A58B  6D                         PUSH_qimm   ; inline operand = 13
  $A58C  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A590  63                         PUSH_qimm   ; inline operand = 3
  $A591  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A594  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A598  B0                         DEREF
  $A599  B3                         PUSHL
  $A59A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A59E  B3                         PUSHL
  $A59F  8E C8 B8                   PUSH_imm2              $B8C8
  $A5A2  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A5A6  65                         PUSH_qimm   ; inline operand = 5
  $A5A7  6C                         PUSH_qimm   ; inline operand = 12
  $A5A8  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A5AC  8E CD B8                   PUSH_imm2              $B8CD (msg_our)
  $A5AF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A5B3  66                         PUSH_qimm   ; inline operand = 6
  $A5B4  6C                         PUSH_qimm   ; inline operand = 12
  $A5B5  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A5B9  8E D1 B8                   PUSH_imm2              $B8D1 (msg_soldiers)
  $A5BC  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A5C0  67                         PUSH_qimm   ; inline operand = 7
  $A5C1  6D                         PUSH_qimm   ; inline operand = 13
  $A5C2  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A5C6  AA 6C 7D                   PUSH_abs               $7D6C (transfer_troops)
  $A5C9  8E DA B8                   PUSH_imm2              $B8DA
  $A5CC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A5D0  CF                         RETURN
 >$A5D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5D4  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A5D7  BB                         ADD
  $A5D8  D3                         BYTE_DEREF
  $A5D9  D8 26 A6                   JUMPF_abs              $A626
  $A5DC  3A                         PUSH_quick   ; inline operand = 10
  $A5DD  09                         LOADL_quick   ; inline operand = 9
  $A5DE  B1                         POPSTORE
  $A5DF  09                         LOADL_quick   ; inline operand = 9
  $A5E0  7C                         ADD_qimm   ; inline operand = 12
  $A5E1  B0                         DEREF
  $A5E2  CD                         SWAP
  $A5E3  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $A5E6  BB                         ADD
  $A5E7  A8 6C 7D                   STORE_abs              $7D6C (transfer_troops)
  $A5EA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A5ED  D2                         LSHIFT1
  $A5EE  B3                         PUSHL
  $A5EF  63                         PUSH_qimm   ; inline operand = 3
  $A5F0  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A5F4  62                         PUSH_qimm   ; inline operand = 2
  $A5F5  39                         PUSH_quick   ; inline operand = 9
  $A5F6  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A5FA  B3                         PUSHL
  $A5FB  8E 9B B8                   PUSH_imm2              $B89B
  $A5FE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A602  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A605  D2                         LSHIFT1
  $A606  D0                         INC
  $A607  B3                         PUSHL
  $A608  61                         PUSH_qimm   ; inline operand = 1
  $A609  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A60D  63                         PUSH_qimm   ; inline operand = 3
  $A60E  39                         PUSH_quick   ; inline operand = 9
  $A60F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A613  B3                         PUSHL
  $A614  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A617  D0                         INC
  $A618  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A61B  B3                         PUSHL
  $A61C  8E A0 B8                   PUSH_imm2              $B8A0
  $A61F  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $A623  0A                         LOADL_quick   ; inline operand = 10
  $A624  72                         ADD_qimm   ; inline operand = 2
  $A625  2A                         STORE_quick   ; inline operand = 10
 >$A626  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A629  D0                         INC
  $A62A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A62D  D6 2E A5                   JUMP_abs               $A52E

; ============================================================
; sub $A630   (frame_off=-4, body @ $A635)
; ============================================================
  $A635  41                         LOADL_qimm   ; inline operand = 1
  $A636  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A639  41                         LOADL_qimm   ; inline operand = 1
  $A63A  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A63D  8E FF 00                   PUSH_imm2              $00FF
  $A640  A0 0B 00                   BYTE_LOADL_far         $000B
  $A643  B3                         PUSHL
  $A644  8E FF 00                   PUSH_imm2              $00FF
  $A647  64                         PUSH_qimm   ; inline operand = 4
  $A648  60                         PUSH_qimm   ; inline operand = 0
  $A649  61                         PUSH_qimm   ; inline operand = 1
  $A64A  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A64D  8E 75 BB                   PUSH_imm2              $BB75
  $A650  8E E0 00                   PUSH_imm2              $00E0
  $A653  62                         PUSH_qimm   ; inline operand = 2
  $A654  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A658  B3                         PUSHL
  $A659  60                         PUSH_qimm   ; inline operand = 0
  $A65A  8E B0 B3                   PUSH_imm2              $B3B0
  $A65D  8E E0 00                   PUSH_imm2              $00E0
  $A660  62                         PUSH_qimm   ; inline operand = 2
  $A661  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A665  A9 69 7D                   BYTE_STORE_abs         $7D69 (transfer_officer_count)
  $A668  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A66B  D7 7B A6                   JUMPT_abs              $A67B
  $A66E  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A671  61                         PUSH_qimm   ; inline operand = 1
  $A672  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A675  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A679  40                         LOADL_qimm   ; inline operand = 0
  $A67A  CF                         RETURN
 >$A67B  8E C0 AF                   PUSH_imm2              $AFC0
  $A67E  8E E0 00                   PUSH_imm2              $00E0
  $A681  62                         PUSH_qimm   ; inline operand = 2
  $A682  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A686  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A689  72                         ADD_qimm   ; inline operand = 2
  $A68A  B0                         DEREF
  $A68B  B3                         PUSHL
  $A68C  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A690  A9 6A 7D                   BYTE_STORE_abs         $7D6A
  $A693  AC 0B A5                   CALL_abs               $A50B (draw_march_group_panel) {bytecode}
  $A696  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A699  D7 AA A6                   JUMPT_abs              $A6AA
  $A69C  A5 26 79                   BYTE_LOADL_abs         $7926 (select_flags)
  $A69F  D7 AA A6                   JUMPT_abs              $A6AA
  $A6A2  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A6A5  51                         LOADR_qimm   ; inline operand = 1
  $A6A6  C0                         CMPEQ
  $A6A7  D8 AE A6                   JUMPF_abs              $A6AE
 >$A6AA  40                         LOADL_qimm   ; inline operand = 0
  $A6AB  D6 DB A6                   JUMP_abs               $A6DB
 >$A6AE  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A6B1  8E DF B8                   PUSH_imm2              $B8DF (msg_who_will_command)
  $A6B4  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A6B8  61                         PUSH_qimm   ; inline operand = 1
  $A6B9  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A6BC  B3                         PUSHL
  $A6BD  62                         PUSH_qimm   ; inline operand = 2
  $A6BE  60                         PUSH_qimm   ; inline operand = 0
  $A6BF  68                         PUSH_qimm   ; inline operand = 8
  $A6C0  67                         PUSH_qimm   ; inline operand = 7
  $A6C1  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A6C4  B3                         PUSHL
  $A6C5  8E F1 B8                   PUSH_imm2              $B8F1
  $A6C8  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A6CC  2A                         STORE_quick   ; inline operand = 10
  $A6CD  0A                         LOADL_quick   ; inline operand = 10
  $A6CE  8B FF                      BYTE_LOADR_imm1        -1
  $A6D0  C0                         CMPEQ
  $A6D1  D8 D9 A6                   JUMPF_abs              $A6D9
  $A6D4  AC 03 A0                   CALL_abs               $A003 (close_and_reenter) {bytecode}
  $A6D7  40                         LOADL_qimm   ; inline operand = 0
  $A6D8  CF                         RETURN
 >$A6D9  0A                         LOADL_quick   ; inline operand = 10
  $A6DA  D1                         DEC
 >$A6DB  A9 68 7D                   BYTE_STORE_abs         $7D68
  $A6DE  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A6E1  D7 F5 A6                   JUMPT_abs              $A6F5
  $A6E4  A5 68 7D                   BYTE_LOADL_abs         $7D68
  $A6E7  D2                         LSHIFT1
  $A6E8  B3                         PUSHL
  $A6E9  61                         PUSH_qimm   ; inline operand = 1
  $A6EA  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A6EE  8E F2 B8                   PUSH_imm2              $B8F2
  $A6F1  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A6F5  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A6F8  8E F4 B8                   PUSH_imm2              $B8F4 (msg_bring_how_much_gold)
  $A6FB  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A6FF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A702  78                         ADD_qimm   ; inline operand = 8
  $A703  B0                         DEREF
  $A704  B3                         PUSHL
  $A705  60                         PUSH_qimm   ; inline operand = 0
  $A706  8E 09 B9                   PUSH_imm2              $B909 (msg_gold)
  $A709  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A70D  A8 6E 7D                   STORE_abs              $7D6E (transfer_extra)
  $A710  A4 6E 7D                   LOADL_abs              $7D6E (transfer_extra)
  $A713  8B FF                      BYTE_LOADR_imm1        -1
  $A715  C0                         CMPEQ
  $A716  D8 1E A7                   JUMPF_abs              $A71E
  $A719  AC 03 A0                   CALL_abs               $A003 (close_and_reenter) {bytecode}
  $A71C  40                         LOADL_qimm   ; inline operand = 0
  $A71D  CF                         RETURN
 >$A71E  68                         PUSH_qimm   ; inline operand = 8
  $A71F  6C                         PUSH_qimm   ; inline operand = 12
  $A720  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A724  AA 6E 7D                   PUSH_abs               $7D6E (transfer_extra)
  $A727  8E 0E B9                   PUSH_imm2              $B90E
  $A72A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A72E  61                         PUSH_qimm   ; inline operand = 1
  $A72F  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $A732  8B 64                      BYTE_LOADR_imm1        +100
  $A734  B5                         MULT
  $A735  8B 1E                      BYTE_LOADR_imm1        +30
  $A737  B8                         UDIV
  $A738  B3                         PUSHL
  $A739  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A73D  8B 1E                      BYTE_LOADR_imm1        +30
  $A73F  B5                         MULT
  $A740  8F 63                      BYTE_ADD_imm1          +99
  $A742  8B 64                      BYTE_LOADR_imm1        +100
  $A744  B8                         UDIV
  $A745  2B                         STORE_quick   ; inline operand = 11
  $A746  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A749  3B                         PUSH_quick   ; inline operand = 11
  $A74A  8E 14 B9                   PUSH_imm2              $B914 (msg_bring_how_much_rice_need)
  $A74D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A751  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A754  7A                         ADD_qimm   ; inline operand = 10
  $A755  B0                         DEREF
  $A756  B3                         PUSHL
  $A757  60                         PUSH_qimm   ; inline operand = 0
  $A758  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $A75C  A8 70 7D                   STORE_abs              $7D70 (transfer_gold)
  $A75F  A4 70 7D                   LOADL_abs              $7D70 (transfer_gold)
  $A762  8B FF                      BYTE_LOADR_imm1        -1
  $A764  C0                         CMPEQ
  $A765  D8 6D A7                   JUMPF_abs              $A76D
  $A768  AC 03 A0                   CALL_abs               $A003 (close_and_reenter) {bytecode}
  $A76B  40                         LOADL_qimm   ; inline operand = 0
  $A76C  CF                         RETURN
 >$A76D  69                         PUSH_qimm   ; inline operand = 9
  $A76E  6C                         PUSH_qimm   ; inline operand = 12
  $A76F  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A773  AA 70 7D                   PUSH_abs               $7D70 (transfer_gold)
  $A776  8E 42 B9                   PUSH_imm2              $B942
  $A779  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A77D  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A780  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A783  D8 8C A7                   JUMPF_abs              $A78C
  $A786  8A 48 B9                   LOADL_imm2             $B948
  $A789  D6 8F A7                   JUMP_abs               $A78F
 >$A78C  8A 5D B9                   LOADL_imm2             $B95D
 >$A78F  B3                         PUSHL
  $A790  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A794  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A797  D7 9F A7                   JUMPT_abs              $A79F
  $A79A  AC 03 A0                   CALL_abs               $A003 (close_and_reenter) {bytecode}
  $A79D  40                         LOADL_qimm   ; inline operand = 0
  $A79E  CF                         RETURN
 >$A79F  AC 3A 8F                   CALL_abs               $8F3A (clear_stale_target) {native}
  $A7A2  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A7A5  D7 E7 A7                   JUMPT_abs              $A7E7
  $A7A8  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A7AB  8F 1E                      BYTE_ADD_imm1          +30
  $A7AD  D3                         BYTE_DEREF
  $A7AE  8C FF 00                   LOADR_imm2             $00FF
  $A7B1  C1                         CMPNE
  $A7B2  D8 E7 A7                   JUMPF_abs              $A7E7
  $A7B5  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A7B8  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $A7BC  B3                         PUSHL
  $A7BD  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A7C0  8F 1F                      BYTE_ADD_imm1          +31
  $A7C2  D3                         BYTE_DEREF
  $A7C3  B4                         POPR
  $A7C4  C0                         CMPEQ
  $A7C5  D8 E7 A7                   JUMPF_abs              $A7E7
  $A7C8  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A7CB  60                         PUSH_qimm   ; inline operand = 0
  $A7CC  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A7CF  8F 1E                      BYTE_ADD_imm1          +30
  $A7D1  D3                         BYTE_DEREF
  $A7D2  8B 22                      BYTE_LOADR_imm1        +34
  $A7D4  B5                         MULT
  $A7D5  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A7D8  BB                         ADD
  $A7D9  B0                         DEREF
  $A7DA  B3                         PUSHL
  $A7DB  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A7DF  B3                         PUSHL
  $A7E0  8E 64 B9                   PUSH_imm2              $B964 (msg_s_army_may_join_our)
  $A7E3  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
 >$A7E7  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A7EA  8E 3D A9                   PUSH_imm2              $A93D
  $A7ED  8E E2 00                   PUSH_imm2              $00E2
  $A7F0  62                         PUSH_qimm   ; inline operand = 2
  $A7F1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A7F5  8A F0 00                   LOADL_imm2             $00F0
  $A7F8  CD                         SWAP
  $A7F9  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A7FC  DA                         AND
  $A7FD  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $A800  41                         LOADL_qimm   ; inline operand = 1
  $A801  CF                         RETURN

; ============================================================
; sub $A802   (frame_off=-8, body @ $A807)
; ============================================================
  $A807  60                         PUSH_qimm   ; inline operand = 0
  $A808  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A80C  D8 10 A8                   JUMPF_abs              $A810
  $A80F  CF                         RETURN
 >$A810  40                         LOADL_qimm   ; inline operand = 0
  $A811  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A814  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A817  85 F9                      STORE_near             $F9
  $A819  40                         LOADL_qimm   ; inline operand = 0
  $A81A  2A                         STORE_quick   ; inline operand = 10
  $A81B  D6 BD A8                   JUMP_abs               $A8BD
 >$A81E  81 F9                      LOADL_near             $F9
  $A820  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A823  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A826  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A82A  D7 39 A8                   JUMPT_abs              $A839
  $A82D  0A                         LOADL_quick   ; inline operand = 10
  $A82E  B3                         PUSHL
  $A82F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A832  E9 6E 8E 04                CALL_abs_imm1          $8E6E (is_province_adjacent) {native}, $04
  $A836  D7 56 A8                   JUMPT_abs              $A856
 >$A839  8E BF 00                   PUSH_imm2              $00BF
  $A83C  81 F9                      LOADL_near             $F9
  $A83E  8F 11                      BYTE_ADD_imm1          +17
  $A840  B4                         POPR
  $A841  B3                         PUSHL
  $A842  D3                         BYTE_DEREF
  $A843  DA                         AND
  $A844  D4                         BYTE_POPSTORE
  $A845  D6 B1 A8                   JUMP_abs               $A8B1
 >$A848  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A84B  8E 84 B9                   PUSH_imm2              $B984 (msg_can_t_invade_w)
  $A84E  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A852  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A855  CF                         RETURN
 >$A856  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A859  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A85C  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A860  D8 70 A8                   JUMPF_abs              $A870
  $A863  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A866  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A86A  D7 8C A8                   JUMPT_abs              $A88C
  $A86D  D6 39 A8                   JUMP_abs               $A839
 >$A870  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A873  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A877  D8 8C A8                   JUMPF_abs              $A88C
  $A87A  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A87D  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A881  B3                         PUSHL
  $A882  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A885  7F                         ADD_qimm   ; inline operand = 15
  $A886  D3                         BYTE_DEREF
  $A887  B4                         POPR
  $A888  C1                         CMPNE
  $A889  D7 39 A8                   JUMPT_abs              $A839
 >$A88C  8E 96 BB                   PUSH_imm2              $BB96
  $A88F  8E E3 00                   PUSH_imm2              $00E3
  $A892  62                         PUSH_qimm   ; inline operand = 2
  $A893  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A897  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A89A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A89D  50                         LOADR_qimm   ; inline operand = 0
  $A89E  C8                         UCMPGT
  $A89F  D8 39 A8                   JUMPF_abs              $A839
  $A8A2  8D 40                      BYTE_PUSH_imm1         +64
  $A8A4  81 F9                      LOADL_near             $F9
  $A8A6  8F 11                      BYTE_ADD_imm1          +17
  $A8A8  B4                         POPR
  $A8A9  B3                         PUSHL
  $A8AA  D3                         BYTE_DEREF
  $A8AB  DB                         OR
  $A8AC  D4                         BYTE_POPSTORE
  $A8AD  41                         LOADL_qimm   ; inline operand = 1
  $A8AE  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$A8B1  0A                         LOADL_quick   ; inline operand = 10
  $A8B2  D0                         INC
  $A8B3  2A                         STORE_quick   ; inline operand = 10
  $A8B4  D1                         DEC
  $A8B5  81 F9                      LOADL_near             $F9
  $A8B7  8F 19                      BYTE_ADD_imm1          +25
  $A8B9  85 F9                      STORE_near             $F9
  $A8BB  8F E7                      BYTE_ADD_imm1          -25
 >$A8BD  0A                         LOADL_quick   ; inline operand = 10
  $A8BE  8B 29                      BYTE_LOADR_imm1        +41
  $A8C0  C6                         UCMPLT
  $A8C1  D7 1E A8                   JUMPT_abs              $A81E
  $A8C4  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A8C7  D8 48 A8                   JUMPF_abs              $A848
  $A8CA  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A8CD  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A8D0  8E 93 B9                   PUSH_imm2              $B993 (msg_invade_where)
  $A8D3  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A8D7  61                         PUSH_qimm   ; inline operand = 1
  $A8D8  8E A5 B8                   PUSH_imm2              $B8A5
  $A8DB  8E E0 00                   PUSH_imm2              $00E0
  $A8DE  62                         PUSH_qimm   ; inline operand = 2
  $A8DF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A8E3  2B                         STORE_quick   ; inline operand = 11
  $A8E4  0B                         LOADL_quick   ; inline operand = 11
  $A8E5  8B FF                      BYTE_LOADR_imm1        -1
  $A8E7  C0                         CMPEQ
  $A8E8  D8 F4 A8                   JUMPF_abs              $A8F4
  $A8EB  60                         PUSH_qimm   ; inline operand = 0
  $A8EC  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A8EF  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A8F3  CF                         RETURN
 >$A8F4  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A8F7  0B                         LOADL_quick   ; inline operand = 11
  $A8F8  D1                         DEC
  $A8F9  B3                         PUSHL
  $A8FA  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A8FE  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A901  8E 96 BB                   PUSH_imm2              $BB96
  $A904  8E E3 00                   PUSH_imm2              $00E3
  $A907  62                         PUSH_qimm   ; inline operand = 2
  $A908  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A90C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A90F  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A912  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A915  B3                         PUSHL
  $A916  E9 30 A6 02                CALL_abs_imm1          $A630 (setup_troop_transfer) {bytecode}, $02
  $A91A  D8 4B A9                   JUMPF_abs              $A94B
  $A91D  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A920  D8 42 A9                   JUMPF_abs              $A942
  $A923  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A926  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A92A  D7 4B A9                   JUMPT_abs              $A94B
  $A92D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A930  E9 54 D5 02                CALL_abs_imm1          $D554 (is_field16_bit7) {bytecode}, $02
  $A934  D7 4B A9                   JUMPT_abs              $A94B
  $A937  61                         PUSH_qimm   ; inline operand = 1
  $A938  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A93B  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A93F  D6 4B A9                   JUMP_abs               $A94B
 >$A942  41                         LOADL_qimm   ; inline operand = 1
  $A943  CD                         SWAP
  $A944  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $A947  DB                         OR
  $A948  A9 31 78                   BYTE_STORE_abs         $7831 (turn_phase_flags)
 >$A94B  CF                         RETURN

; ============================================================
; sub $A94C   (frame_off=-3, body @ $A951)
; ============================================================
  $A951  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A954  8C F0 00                   LOADR_imm2             $00F0
  $A957  DA                         AND
  $A958  54                         LOADR_qimm   ; inline operand = 4
  $A959  BE                         URSHIFT
  $A95A  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A95D  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A960  5F                         LOADR_qimm   ; inline operand = 15
  $A961  DA                         AND
  $A962  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A965  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A968  D9 02 00 01 00 75 A9 02 00 80 A9 7F ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$A975 2=>$A980 default=>$A97F
 >$A975  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A978  D2                         LSHIFT1
  $A979  8C A1 B9                   LOADR_imm2             $B9A1
 >$A97C  BB                         ADD
  $A97D  B0                         DEREF
  $A97E  DD                         CALLPTR
 >$A97F  CF                         RETURN
 >$A980  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A983  D2                         LSHIFT1
  $A984  8C AB B9                   LOADR_imm2             $B9AB
  $A987  D6 7C A9                   JUMP_abs               $A97C

; ============================================================
; sub $A98A   (frame_off=-1, body @ $A98F)
; ============================================================
  $A98F  61                         PUSH_qimm   ; inline operand = 1
  $A990  67                         PUSH_qimm   ; inline operand = 7
  $A991  69                         PUSH_qimm   ; inline operand = 9
  $A992  8E 6F AB                   PUSH_imm2              $AB6F
  $A995  8E E0 00                   PUSH_imm2              $00E0
  $A998  62                         PUSH_qimm   ; inline operand = 2
  $A999  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A99D  61                         PUSH_qimm   ; inline operand = 1
  $A99E  3C                         PUSH_quick   ; inline operand = 12
  $A99F  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $A9A3  B3                         PUSHL
  $A9A4  6B                         PUSH_qimm   ; inline operand = 11
  $A9A5  6A                         PUSH_qimm   ; inline operand = 10
  $A9A6  8E 4E A2                   PUSH_imm2              $A24E
  $A9A9  8E E0 00                   PUSH_imm2              $00E0
  $A9AC  62                         PUSH_qimm   ; inline operand = 2
  $A9AD  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A9B1  62                         PUSH_qimm   ; inline operand = 2
  $A9B2  3C                         PUSH_quick   ; inline operand = 12
  $A9B3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A9B7  B3                         PUSHL
  $A9B8  8E B6 B9                   PUSH_imm2              $B9B6
  $A9BB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A9BF  61                         PUSH_qimm   ; inline operand = 1
  $A9C0  61                         PUSH_qimm   ; inline operand = 1
  $A9C1  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A9C5  63                         PUSH_qimm   ; inline operand = 3
  $A9C6  3C                         PUSH_quick   ; inline operand = 12
  $A9C7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A9CB  B3                         PUSHL
  $A9CC  8E BB B9                   PUSH_imm2              $B9BB
  $A9CF  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A9D3  62                         PUSH_qimm   ; inline operand = 2
  $A9D4  65                         PUSH_qimm   ; inline operand = 5
  $A9D5  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A9D9  8E C0 B9                   PUSH_imm2              $B9C0 (msg_r_intel_war_charm)
  $A9DC  E9 9D C6 02                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $02
  $A9E0  40                         LOADL_qimm   ; inline operand = 0
  $A9E1  D6 02 AA                   JUMP_abs               $AA02
 >$A9E4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9E7  D2                         LSHIFT1
  $A9E8  74                         ADD_qimm   ; inline operand = 4
  $A9E9  B3                         PUSHL
  $A9EA  67                         PUSH_qimm   ; inline operand = 7
  $A9EB  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A9EF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9F2  1C                         LOADR_quick   ; inline operand = 12
  $A9F3  BB                         ADD
  $A9F4  74                         ADD_qimm   ; inline operand = 4
  $A9F5  D3                         BYTE_DEREF
  $A9F6  B3                         PUSHL
  $A9F7  8E D3 B9                   PUSH_imm2              $B9D3
  $A9FA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A9FE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA01  D0                         INC
 >$AA02  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA05  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA08  53                         LOADR_qimm   ; inline operand = 3
  $AA09  C6                         UCMPLT
  $AA0A  D7 E4 A9                   JUMPT_abs              $A9E4
  $AA0D  CF                         RETURN

; ============================================================
; sub $AA0E   (frame_off=-3, body @ $AA13)
; ============================================================
  $AA13  41                         LOADL_qimm   ; inline operand = 1
  $AA14  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AA17  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $AA1A  89 80                      BYTE_LOADL_imm1        -128
  $AA1C  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AA1F  64                         PUSH_qimm   ; inline operand = 4
  $AA20  60                         PUSH_qimm   ; inline operand = 0
  $AA21  60                         PUSH_qimm   ; inline operand = 0
  $AA22  65                         PUSH_qimm   ; inline operand = 5
  $AA23  3C                         PUSH_quick   ; inline operand = 12
  $AA24  8E 75 BB                   PUSH_imm2              $BB75
  $AA27  8E E0 00                   PUSH_imm2              $00E0
  $AA2A  62                         PUSH_qimm   ; inline operand = 2
  $AA2B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AA2F  B3                         PUSHL
  $AA30  65                         PUSH_qimm   ; inline operand = 5
  $AA31  8E 56 B3                   PUSH_imm2              $B356
  $AA34  8E E0 00                   PUSH_imm2              $00E0
  $AA37  62                         PUSH_qimm   ; inline operand = 2
  $AA38  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AA3C  2B                         STORE_quick   ; inline operand = 11
  $AA3D  3B                         PUSH_quick   ; inline operand = 11
  $AA3E  E9 3C 97 02                CALL_abs_imm1          $973C (toggle_fullscreen) {native}, $02
  $AA42  D8 46 AA                   JUMPF_abs              $AA46
  $AA45  CF                         RETURN
 >$AA46  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AA49  60                         PUSH_qimm   ; inline operand = 0
  $AA4A  3B                         PUSH_quick   ; inline operand = 11
  $AA4B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AA4F  B3                         PUSHL
  $AA50  8E D8 B9                   PUSH_imm2              $B9D8 (msg_dismiss)
  $AA53  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AA57  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $AA5A  D8 03 AB                   JUMPF_abs              $AB03
  $AA5D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AA60  74                         ADD_qimm   ; inline operand = 4
  $AA61  B0                         DEREF
  $AA62  1B                         LOADR_quick   ; inline operand = 11
  $AA63  C0                         CMPEQ
  $AA64  D8 6E AA                   JUMPF_abs              $AA6E
  $AA67  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AA6A  74                         ADD_qimm   ; inline operand = 4
  $AA6B  B3                         PUSHL
  $AA6C  40                         LOADL_qimm   ; inline operand = 0
  $AA6D  B1                         POPSTORE
 >$AA6E  3B                         PUSH_quick   ; inline operand = 11
  $AA6F  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $AA73  51                         LOADR_qimm   ; inline operand = 1
  $AA74  C0                         CMPEQ
  $AA75  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AA78  3B                         PUSH_quick   ; inline operand = 11
  $AA79  3C                         PUSH_quick   ; inline operand = 12
  $AA7A  8E C1 AA                   PUSH_imm2              $AAC1
  $AA7D  8E E0 00                   PUSH_imm2              $00E0
  $AA80  62                         PUSH_qimm   ; inline operand = 2
  $AA81  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AA85  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AA88  60                         PUSH_qimm   ; inline operand = 0
  $AA89  3B                         PUSH_quick   ; inline operand = 11
  $AA8A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AA8E  B3                         PUSHL
  $AA8F  8E E4 B9                   PUSH_imm2              $B9E4 (msg_has_been_dismissed)
  $AA92  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AA96  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $AA99  8E 30 75                   PUSH_imm2              $7530
  $AA9C  0B                         LOADL_quick   ; inline operand = 11
  $AA9D  7C                         ADD_qimm   ; inline operand = 12
  $AA9E  B0                         DEREF
  $AA9F  B3                         PUSHL
  $AAA0  0C                         LOADL_quick   ; inline operand = 12
  $AAA1  7C                         ADD_qimm   ; inline operand = 12
  $AAA2  B3                         PUSHL
  $AAA3  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $AAA7  3B                         PUSH_quick   ; inline operand = 11
  $AAA8  3C                         PUSH_quick   ; inline operand = 12
  $AAA9  8E 09 A9                   PUSH_imm2              $A909
  $AAAC  8E E0 00                   PUSH_imm2              $00E0
  $AAAF  62                         PUSH_qimm   ; inline operand = 2
  $AAB0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AAB4  B3                         PUSHL
  $AAB5  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $AAB9  D2                         LSHIFT1
  $AABA  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $AABD  BB                         ADD
  $AABE  B0                         DEREF
  $AABF  B3                         PUSHL
  $AAC0  8E 84 A7                   PUSH_imm2              $A784
  $AAC3  8E E0 00                   PUSH_imm2              $00E0
  $AAC6  62                         PUSH_qimm   ; inline operand = 2
  $AAC7  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AACB  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AACE  D8 E5 AA                   JUMPF_abs              $AAE5
  $AAD1  0C                         LOADL_quick   ; inline operand = 12
  $AAD2  72                         ADD_qimm   ; inline operand = 2
  $AAD3  B0                         DEREF
  $AAD4  1B                         LOADR_quick   ; inline operand = 11
  $AAD5  C1                         CMPNE
  $AAD6  D8 E5 AA                   JUMPF_abs              $AAE5
  $AAD9  3C                         PUSH_quick   ; inline operand = 12
  $AADA  8E 58 B7                   PUSH_imm2              $B758
  $AADD  8E E0 00                   PUSH_imm2              $00E0
  $AAE0  62                         PUSH_qimm   ; inline operand = 2
  $AAE1  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$AAE5  0C                         LOADL_quick   ; inline operand = 12
  $AAE6  72                         ADD_qimm   ; inline operand = 2
  $AAE7  B0                         DEREF
  $AAE8  D7 03 AB                   JUMPT_abs              $AB03
  $AAEB  3C                         PUSH_quick   ; inline operand = 12
  $AAEC  8E 9D A9                   PUSH_imm2              $A99D
  $AAEF  8E E0 00                   PUSH_imm2              $00E0
  $AAF2  62                         PUSH_qimm   ; inline operand = 2
  $AAF3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AAF7  3C                         PUSH_quick   ; inline operand = 12
  $AAF8  8E 2C A4                   PUSH_imm2              $A42C
  $AAFB  8E E0 00                   PUSH_imm2              $00E0
  $AAFE  62                         PUSH_qimm   ; inline operand = 2
  $AAFF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$AB03  CF                         RETURN

; ============================================================
; sub $AB04   (frame_off=-2, body @ $AB09)
; ============================================================
  $AB09  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AB0C  74                         ADD_qimm   ; inline operand = 4
  $AB0D  B0                         DEREF
  $AB0E  2B                         STORE_quick   ; inline operand = 11
  $AB0F  D7 18 AB                   JUMPT_abs              $AB18
  $AB12  6B                         PUSH_qimm   ; inline operand = 11
  $AB13  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AB17  CF                         RETURN
 >$AB18  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AB1B  60                         PUSH_qimm   ; inline operand = 0
  $AB1C  3B                         PUSH_quick   ; inline operand = 11
  $AB1D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB21  B3                         PUSHL
  $AB22  8E FA B9                   PUSH_imm2              $B9FA (msg_remove_from_advisor_position)
  $AB25  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AB29  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $AB2C  D8 4A AB                   JUMPF_abs              $AB4A
  $AB2F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AB32  74                         ADD_qimm   ; inline operand = 4
  $AB33  B3                         PUSHL
  $AB34  40                         LOADL_qimm   ; inline operand = 0
  $AB35  B1                         POPSTORE
  $AB36  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AB39  60                         PUSH_qimm   ; inline operand = 0
  $AB3A  3B                         PUSH_quick   ; inline operand = 11
  $AB3B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB3F  B3                         PUSHL
  $AB40  8E 1B BA                   PUSH_imm2              $BA1B (msg_is_no_longer_an_advisor)
  $AB43  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AB47  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$AB4A  CF                         RETURN

; ============================================================
; sub $AB4B   (frame_off=-6, body @ $AB50)
; ============================================================
  $AB50  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $AB53  29                         STORE_quick   ; inline operand = 9
  $AB54  40                         LOADL_qimm   ; inline operand = 0
  $AB55  2A                         STORE_quick   ; inline operand = 10
  $AB56  D6 AA AB                   JUMP_abs               $ABAA
 >$AB59  39                         PUSH_quick   ; inline operand = 9
  $AB5A  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $AB5E  D7 89 AB                   JUMPT_abs              $AB89
  $AB61  39                         PUSH_quick   ; inline operand = 9
  $AB62  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AB65  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $AB69  D8 89 AB                   JUMPF_abs              $AB89
  $AB6C  39                         PUSH_quick   ; inline operand = 9
  $AB6D  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $AB71  D7 89 AB                   JUMPT_abs              $AB89
  $AB74  09                         LOADL_quick   ; inline operand = 9
  $AB75  A6 2F 78                   LOADR_abs              $782F (active_record)
  $AB78  C0                         CMPEQ
  $AB79  D8 96 AB                   JUMPF_abs              $AB96
  $AB7C  09                         LOADL_quick   ; inline operand = 9
  $AB7D  72                         ADD_qimm   ; inline operand = 2
  $AB7E  B0                         DEREF
  $AB7F  B3                         PUSHL
  $AB80  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AB84  51                         LOADR_qimm   ; inline operand = 1
  $AB85  C0                         CMPEQ
  $AB86  D8 96 AB                   JUMPF_abs              $AB96
 >$AB89  8E BF 00                   PUSH_imm2              $00BF
  $AB8C  09                         LOADL_quick   ; inline operand = 9
  $AB8D  8F 11                      BYTE_ADD_imm1          +17
  $AB8F  B4                         POPR
  $AB90  B3                         PUSHL
  $AB91  D3                         BYTE_DEREF
  $AB92  DA                         AND
  $AB93  D6 9F AB                   JUMP_abs               $AB9F
 >$AB96  8D 40                      BYTE_PUSH_imm1         +64
  $AB98  09                         LOADL_quick   ; inline operand = 9
  $AB99  8F 11                      BYTE_ADD_imm1          +17
  $AB9B  B4                         POPR
  $AB9C  B3                         PUSHL
  $AB9D  D3                         BYTE_DEREF
  $AB9E  DB                         OR
 >$AB9F  D4                         BYTE_POPSTORE
  $ABA0  0A                         LOADL_quick   ; inline operand = 10
  $ABA1  D0                         INC
  $ABA2  2A                         STORE_quick   ; inline operand = 10
  $ABA3  D1                         DEC
  $ABA4  09                         LOADL_quick   ; inline operand = 9
  $ABA5  8F 19                      BYTE_ADD_imm1          +25
  $ABA7  29                         STORE_quick   ; inline operand = 9
  $ABA8  8F E7                      BYTE_ADD_imm1          -25
 >$ABAA  0A                         LOADL_quick   ; inline operand = 10
  $ABAB  8B 29                      BYTE_LOADR_imm1        +41
  $ABAD  C6                         UCMPLT
  $ABAE  D7 59 AB                   JUMPT_abs              $AB59
  $ABB1  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $ABB4  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ABB7  8E 36 BA                   PUSH_imm2              $BA36 (msg_which_province_s_general)
  $ABBA  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $ABBE  61                         PUSH_qimm   ; inline operand = 1
  $ABBF  8E A5 B8                   PUSH_imm2              $B8A5
  $ABC2  8E E0 00                   PUSH_imm2              $00E0
  $ABC5  62                         PUSH_qimm   ; inline operand = 2
  $ABC6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $ABCA  2B                         STORE_quick   ; inline operand = 11
  $ABCB  0B                         LOADL_quick   ; inline operand = 11
  $ABCC  8B FF                      BYTE_LOADR_imm1        -1
  $ABCE  C0                         CMPEQ
  $ABCF  D8 D3 AB                   JUMPF_abs              $ABD3
  $ABD2  CF                         RETURN
 >$ABD3  0B                         LOADL_quick   ; inline operand = 11
  $ABD4  D1                         DEC
  $ABD5  B3                         PUSHL
  $ABD6  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $ABDA  29                         STORE_quick   ; inline operand = 9
  $ABDB  39                         PUSH_quick   ; inline operand = 9
  $ABDC  E9 0E AA 02                CALL_abs_imm1          $AA0E (execute_dismiss) {bytecode}, $02
  $ABE0  CF                         RETURN

; ============================================================
; sub $ABE1   (frame_off=-4, body @ $ABE6)
; ============================================================
  $ABE6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $ABE9  72                         ADD_qimm   ; inline operand = 2
  $ABEA  B0                         DEREF
  $ABEB  2B                         STORE_quick   ; inline operand = 11
  $ABEC  B3                         PUSHL
  $ABED  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $ABF1  D7 FA AB                   JUMPT_abs              $ABFA
  $ABF4  60                         PUSH_qimm   ; inline operand = 0
  $ABF5  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $ABF9  CF                         RETURN
 >$ABFA  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ABFD  8E 54 BA                   PUSH_imm2              $BA54 (msg_dismiss_whom)
  $AC00  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AC04  8D 18                      BYTE_PUSH_imm1         +24
  $AC06  68                         PUSH_qimm   ; inline operand = 8
  $AC07  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AC0B  8E 62 BA                   PUSH_imm2              $BA62 (msg_1_general_2_advisor)
  $AC0E  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AC12  61                         PUSH_qimm   ; inline operand = 1
  $AC13  61                         PUSH_qimm   ; inline operand = 1
  $AC14  60                         PUSH_qimm   ; inline operand = 0
  $AC15  6B                         PUSH_qimm   ; inline operand = 11
  $AC16  8D 18                      BYTE_PUSH_imm1         +24
  $AC18  67                         PUSH_qimm   ; inline operand = 7
  $AC19  62                         PUSH_qimm   ; inline operand = 2
  $AC1A  8E 77 BA                   PUSH_imm2              $BA77
  $AC1D  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AC21  2A                         STORE_quick   ; inline operand = 10
  $AC22  0A                         LOADL_quick   ; inline operand = 10
  $AC23  8B FF                      BYTE_LOADR_imm1        -1
  $AC25  C0                         CMPEQ
  $AC26  D8 2A AC                   JUMPF_abs              $AC2A
  $AC29  CF                         RETURN
 >$AC2A  0A                         LOADL_quick   ; inline operand = 10
  $AC2B  D1                         DEC
  $AC2C  D2                         LSHIFT1
  $AC2D  8C 50 BA                   LOADR_imm2             $BA50
  $AC30  BB                         ADD
  $AC31  B0                         DEREF
  $AC32  DD                         CALLPTR
  $AC33  4F                         LOADL_qimm   ; inline operand = 15
  $AC34  CD                         SWAP
  $AC35  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $AC38  DB                         OR
  $AC39  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $AC3C  61                         PUSH_qimm   ; inline operand = 1
  $AC3D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AC40  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AC44  CF                         RETURN

; ============================================================
; sub $AC45   (frame_off=-2, body @ $AC4A)
; ============================================================
  $AC4A  41                         LOADL_qimm   ; inline operand = 1
  $AC4B  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AC4E  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $AC51  89 80                      BYTE_LOADL_imm1        -128
  $AC53  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AC56  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC59  D7 60 AC                   JUMPT_abs              $AC60
  $AC5C  45                         LOADL_qimm   ; inline operand = 5
  $AC5D  D6 61 AC                   JUMP_abs               $AC61
 >$AC60  46                         LOADL_qimm   ; inline operand = 6
 >$AC61  B3                         PUSHL
  $AC62  60                         PUSH_qimm   ; inline operand = 0
  $AC63  60                         PUSH_qimm   ; inline operand = 0
  $AC64  65                         PUSH_qimm   ; inline operand = 5
  $AC65  3C                         PUSH_quick   ; inline operand = 12
  $AC66  8E 75 BB                   PUSH_imm2              $BB75
  $AC69  8E E0 00                   PUSH_imm2              $00E0
  $AC6C  62                         PUSH_qimm   ; inline operand = 2
  $AC6D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AC71  B3                         PUSHL
  $AC72  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC75  D7 7C AC                   JUMPT_abs              $AC7C
  $AC78  45                         LOADL_qimm   ; inline operand = 5
  $AC79  D6 7D AC                   JUMP_abs               $AC7D
 >$AC7C  41                         LOADL_qimm   ; inline operand = 1
 >$AC7D  B3                         PUSHL
  $AC7E  8E 56 B3                   PUSH_imm2              $B356
  $AC81  8E E0 00                   PUSH_imm2              $00E0
  $AC84  62                         PUSH_qimm   ; inline operand = 2
  $AC85  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AC89  2B                         STORE_quick   ; inline operand = 11
  $AC8A  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AC8D  61                         PUSH_qimm   ; inline operand = 1
  $AC8E  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AC91  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AC95  0B                         LOADL_quick   ; inline operand = 11
  $AC96  D7 9A AC                   JUMPT_abs              $AC9A
  $AC99  CF                         RETURN
 >$AC9A  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC9D  51                         LOADR_qimm   ; inline operand = 1
  $AC9E  C0                         CMPEQ
  $AC9F  D8 C9 AC                   JUMPF_abs              $ACC9
  $ACA2  0B                         LOADL_quick   ; inline operand = 11
  $ACA3  74                         ADD_qimm   ; inline operand = 4
  $ACA4  D3                         BYTE_DEREF
  $ACA5  8B 50                      BYTE_LOADR_imm1        +80
  $ACA7  C6                         UCMPLT
  $ACA8  D8 B1 AC                   JUMPF_abs              $ACB1
  $ACAB  6C                         PUSH_qimm   ; inline operand = 12
  $ACAC  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $ACB0  CF                         RETURN
 >$ACB1  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $ACB4  74                         ADD_qimm   ; inline operand = 4
  $ACB5  B0                         DEREF
  $ACB6  1B                         LOADR_quick   ; inline operand = 11
  $ACB7  C0                         CMPEQ
  $ACB8  D8 C9 AC                   JUMPF_abs              $ACC9
  $ACBB  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ACBE  8E 78 BA                   PUSH_imm2              $BA78 (msg_that_general_is_already_an)
  $ACC1  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ACC5  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $ACC8  CF                         RETURN
 >$ACC9  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ACCC  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACCF  D7 D8 AC                   JUMPT_abs              $ACD8
  $ACD2  8A A9 BA                   LOADL_imm2             $BAA9
  $ACD5  D6 DB AC                   JUMP_abs               $ACDB
 >$ACD8  8A B2 BA                   LOADL_imm2             $BAB2
 >$ACDB  B3                         PUSHL
  $ACDC  60                         PUSH_qimm   ; inline operand = 0
  $ACDD  3B                         PUSH_quick   ; inline operand = 11
  $ACDE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACE2  B3                         PUSHL
  $ACE3  8E 9C BA                   PUSH_imm2              $BA9C (msg_is_now)
  $ACE6  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $ACEA  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $ACED  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACF0  D7 03 AD                   JUMPT_abs              $AD03
  $ACF3  3B                         PUSH_quick   ; inline operand = 11
  $ACF4  3C                         PUSH_quick   ; inline operand = 12
  $ACF5  8E 33 B7                   PUSH_imm2              $B733
  $ACF8  8E E0 00                   PUSH_imm2              $00E0
  $ACFB  62                         PUSH_qimm   ; inline operand = 2
  $ACFC  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AD00  D6 0A AD                   JUMP_abs               $AD0A
 >$AD03  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AD06  74                         ADD_qimm   ; inline operand = 4
  $AD07  B3                         PUSHL
  $AD08  0B                         LOADL_quick   ; inline operand = 11
  $AD09  B1                         POPSTORE
 >$AD0A  CF                         RETURN

; ============================================================
; sub $AD0B   (frame_off=-12, body @ $AD10)
; ============================================================
  $AD10  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AD13  72                         ADD_qimm   ; inline operand = 2
  $AD14  B0                         DEREF
  $AD15  2B                         STORE_quick   ; inline operand = 11
  $AD16  B3                         PUSHL
  $AD17  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AD1B  D7 24 AD                   JUMPT_abs              $AD24
  $AD1E  60                         PUSH_qimm   ; inline operand = 0
  $AD1F  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AD23  CF                         RETURN
 >$AD24  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AD27  B0                         DEREF
  $AD28  D7 40 AD                   JUMPT_abs              $AD40
  $AD2B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AD2E  72                         ADD_qimm   ; inline operand = 2
  $AD2F  B0                         DEREF
  $AD30  B3                         PUSHL
  $AD31  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AD35  51                         LOADR_qimm   ; inline operand = 1
  $AD36  C0                         CMPEQ
  $AD37  D8 40 AD                   JUMPF_abs              $AD40
  $AD3A  6D                         PUSH_qimm   ; inline operand = 13
  $AD3B  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AD3F  CF                         RETURN
 >$AD40  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AD43  8E BA BA                   PUSH_imm2              $BABA (msg_appoint_which)
  $AD46  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AD4A  8D 18                      BYTE_PUSH_imm1         +24
  $AD4C  68                         PUSH_qimm   ; inline operand = 8
  $AD4D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AD51  8E C9 BA                   PUSH_imm2              $BAC9 (msg_1_governor_2_advisor)
  $AD54  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AD58  61                         PUSH_qimm   ; inline operand = 1
  $AD59  61                         PUSH_qimm   ; inline operand = 1
  $AD5A  60                         PUSH_qimm   ; inline operand = 0
  $AD5B  6C                         PUSH_qimm   ; inline operand = 12
  $AD5C  8D 18                      BYTE_PUSH_imm1         +24
  $AD5E  67                         PUSH_qimm   ; inline operand = 7
  $AD5F  62                         PUSH_qimm   ; inline operand = 2
  $AD60  8E DF BA                   PUSH_imm2              $BADF
  $AD63  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AD67  29                         STORE_quick   ; inline operand = 9
  $AD68  09                         LOADL_quick   ; inline operand = 9
  $AD69  8B FF                      BYTE_LOADR_imm1        -1
  $AD6B  C0                         CMPEQ
  $AD6C  D8 70 AD                   JUMPF_abs              $AD70
  $AD6F  CF                         RETURN
 >$AD70  40                         LOADL_qimm   ; inline operand = 0
  $AD71  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $AD74  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $AD77  27                         STORE_quick   ; inline operand = 7
  $AD78  40                         LOADL_qimm   ; inline operand = 0
  $AD79  28                         STORE_quick   ; inline operand = 8
  $AD7A  D6 E5 AD                   JUMP_abs               $ADE5
 >$AD7D  37                         PUSH_quick   ; inline operand = 7
  $AD7E  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $AD82  D7 98 AD                   JUMPT_abs              $AD98
  $AD85  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AD88  37                         PUSH_quick   ; inline operand = 7
  $AD89  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $AD8D  D8 98 AD                   JUMPF_abs              $AD98
  $AD90  37                         PUSH_quick   ; inline operand = 7
  $AD91  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $AD95  D8 A5 AD                   JUMPF_abs              $ADA5
 >$AD98  8E BF 00                   PUSH_imm2              $00BF
  $AD9B  07                         LOADL_quick   ; inline operand = 7
  $AD9C  8F 11                      BYTE_ADD_imm1          +17
  $AD9E  B4                         POPR
  $AD9F  B3                         PUSHL
  $ADA0  D3                         BYTE_DEREF
  $ADA1  DA                         AND
  $ADA2  D6 DA AD                   JUMP_abs               $ADDA
 >$ADA5  07                         LOADL_quick   ; inline operand = 7
  $ADA6  72                         ADD_qimm   ; inline operand = 2
  $ADA7  B0                         DEREF
  $ADA8  B3                         PUSHL
  $ADA9  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $ADAD  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $ADB0  09                         LOADL_quick   ; inline operand = 9
  $ADB1  51                         LOADR_qimm   ; inline operand = 1
  $ADB2  C0                         CMPEQ
  $ADB3  D8 C9 AD                   JUMPF_abs              $ADC9
  $ADB6  07                         LOADL_quick   ; inline operand = 7
  $ADB7  A6 2F 78                   LOADR_abs              $782F (active_record)
  $ADBA  C0                         CMPEQ
  $ADBB  D7 98 AD                   JUMPT_abs              $AD98
 >$ADBE  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $ADC1  51                         LOADR_qimm   ; inline operand = 1
  $ADC2  C0                         CMPEQ
  $ADC3  D8 D1 AD                   JUMPF_abs              $ADD1
  $ADC6  D6 98 AD                   JUMP_abs               $AD98
 >$ADC9  07                         LOADL_quick   ; inline operand = 7
  $ADCA  A6 2F 78                   LOADR_abs              $782F (active_record)
  $ADCD  C0                         CMPEQ
  $ADCE  D7 BE AD                   JUMPT_abs              $ADBE
 >$ADD1  8D 40                      BYTE_PUSH_imm1         +64
  $ADD3  07                         LOADL_quick   ; inline operand = 7
  $ADD4  8F 11                      BYTE_ADD_imm1          +17
  $ADD6  B4                         POPR
  $ADD7  B3                         PUSHL
  $ADD8  D3                         BYTE_DEREF
  $ADD9  DB                         OR
 >$ADDA  D4                         BYTE_POPSTORE
  $ADDB  08                         LOADL_quick   ; inline operand = 8
  $ADDC  D0                         INC
  $ADDD  28                         STORE_quick   ; inline operand = 8
  $ADDE  D1                         DEC
  $ADDF  07                         LOADL_quick   ; inline operand = 7
  $ADE0  8F 19                      BYTE_ADD_imm1          +25
  $ADE2  27                         STORE_quick   ; inline operand = 7
  $ADE3  8F E7                      BYTE_ADD_imm1          -25
 >$ADE5  08                         LOADL_quick   ; inline operand = 8
  $ADE6  8B 29                      BYTE_LOADR_imm1        +41
  $ADE8  C6                         UCMPLT
  $ADE9  D7 7D AD                   JUMPT_abs              $AD7D
  $ADEC  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $ADEF  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ADF2  09                         LOADL_quick   ; inline operand = 9
  $ADF3  52                         LOADR_qimm   ; inline operand = 2
  $ADF4  C0                         CMPEQ
  $ADF5  D8 1D AE                   JUMPF_abs              $AE1D
  $ADF8  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $ADFB  74                         ADD_qimm   ; inline operand = 4
  $ADFC  B0                         DEREF
  $ADFD  D8 16 AE                   JUMPF_abs              $AE16
  $AE00  60                         PUSH_qimm   ; inline operand = 0
  $AE01  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AE04  74                         ADD_qimm   ; inline operand = 4
  $AE05  B0                         DEREF
  $AE06  B3                         PUSHL
  $AE07  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AE0B  B3                         PUSHL
  $AE0C  8E E0 BA                   PUSH_imm2              $BAE0 (msg_now_is_an_advisor)
  $AE0F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AE13  D6 1D AE                   JUMP_abs               $AE1D
 >$AE16  8E F8 BA                   PUSH_imm2              $BAF8 (msg_advisor_position_is_now_vacant)
  $AE19  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AE1D  8E 19 BB                   PUSH_imm2              $BB19
  $AE20  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AE24  61                         PUSH_qimm   ; inline operand = 1
  $AE25  8E A5 B8                   PUSH_imm2              $B8A5
  $AE28  8E E0 00                   PUSH_imm2              $00E0
  $AE2B  62                         PUSH_qimm   ; inline operand = 2
  $AE2C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AE30  2A                         STORE_quick   ; inline operand = 10
  $AE31  0A                         LOADL_quick   ; inline operand = 10
  $AE32  8B FF                      BYTE_LOADR_imm1        -1
  $AE34  C0                         CMPEQ
  $AE35  D8 41 AE                   JUMPF_abs              $AE41
  $AE38  60                         PUSH_qimm   ; inline operand = 0
  $AE39  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AE3C  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AE40  CF                         RETURN
 >$AE41  0A                         LOADL_quick   ; inline operand = 10
  $AE42  D1                         DEC
  $AE43  B3                         PUSHL
  $AE44  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $AE48  27                         STORE_quick   ; inline operand = 7
  $AE49  09                         LOADL_quick   ; inline operand = 9
  $AE4A  D1                         DEC
  $AE4B  B3                         PUSHL
  $AE4C  37                         PUSH_quick   ; inline operand = 7
  $AE4D  E9 45 AC 04                CALL_abs_imm1          $AC45 (execute_appoint_general) {bytecode}, $04
  $AE51  41                         LOADL_qimm   ; inline operand = 1
  $AE52  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $AE55  61                         PUSH_qimm   ; inline operand = 1
  $AE56  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AE59  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AE5D  CF                         RETURN

; ============================================================
; sub $AE5E   (frame_off=+0, body @ $AE63)
; ============================================================
  $AE63  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE66  D8 96 AE                   JUMPF_abs              $AE96
  $AE69  8E 34 BB                   PUSH_imm2              $BB34
  $AE6C  8E 7A 7D                   PUSH_imm2              $7D7A
  $AE6F  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AE73  60                         PUSH_qimm   ; inline operand = 0
  $AE74  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AE77  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AE7B  B3                         PUSHL
  $AE7C  8E 7A 7D                   PUSH_imm2              $7D7A
  $AE7F  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AE83  8E 3F BB                   PUSH_imm2              $BB3F
  $AE86  8E 7A 7D                   PUSH_imm2              $7D7A
  $AE89  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AE8D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AE90  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $AE93  D6 C0 AE                   JUMP_abs               $AEC0
 >$AE96  8E 5A BB                   PUSH_imm2              $BB5A
  $AE99  8E 7A 7D                   PUSH_imm2              $7D7A
  $AE9C  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AEA0  60                         PUSH_qimm   ; inline operand = 0
  $AEA1  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AEA4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AEA8  B3                         PUSHL
  $AEA9  8E 7A 7D                   PUSH_imm2              $7D7A
  $AEAC  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AEB0  8E 5C BB                   PUSH_imm2              $BB5C
  $AEB3  8E 7A 7D                   PUSH_imm2              $7D7A
  $AEB6  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AEBA  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AEBD  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$AEC0  CF                         RETURN

; ============================================================
; sub $AEC1   (frame_off=-7, body @ $AEC6)
; ============================================================
  $AEC6  41                         LOADL_qimm   ; inline operand = 1
  $AEC7  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AECA  67                         PUSH_qimm   ; inline operand = 7
  $AECB  60                         PUSH_qimm   ; inline operand = 0
  $AECC  63                         PUSH_qimm   ; inline operand = 3
  $AECD  61                         PUSH_qimm   ; inline operand = 1
  $AECE  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AED1  8E 75 BB                   PUSH_imm2              $BB75
  $AED4  8E E0 00                   PUSH_imm2              $00E0
  $AED7  62                         PUSH_qimm   ; inline operand = 2
  $AED8  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AEDC  B3                         PUSHL
  $AEDD  63                         PUSH_qimm   ; inline operand = 3
  $AEDE  8E 56 B3                   PUSH_imm2              $B356
  $AEE1  8E E0 00                   PUSH_imm2              $00E0
  $AEE4  62                         PUSH_qimm   ; inline operand = 2
  $AEE5  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AEE9  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AEEC  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AEEF  D7 F3 AE                   JUMPT_abs              $AEF3
  $AEF2  CF                         RETURN
 >$AEF3  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AEF6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AEF9  E9 20 87 04                CALL_abs_imm1          $8720 (score_market) {native}, $04
  $AEFD  B3                         PUSHL
  $AEFE  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AF02  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AF05  60                         PUSH_qimm   ; inline operand = 0
  $AF06  61                         PUSH_qimm   ; inline operand = 1
  $AF07  6B                         PUSH_qimm   ; inline operand = 11
  $AF08  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AF0B  B3                         PUSHL
  $AF0C  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $AF10  D7 14 AF                   JUMPT_abs              $AF14
  $AF13  CF                         RETURN
 >$AF14  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AF17  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AF1B  40                         LOADL_qimm   ; inline operand = 0
  $AF1C  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $AF1F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AF22  D8 9C AF                   JUMPF_abs              $AF9C
  $AF25  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AF28  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AF2B  8E B8 B4                   PUSH_imm2              $B4B8
  $AF2E  8E E3 00                   PUSH_imm2              $00E3
  $AF31  62                         PUSH_qimm   ; inline operand = 2
  $AF32  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF36  2B                         STORE_quick   ; inline operand = 11
  $AF37  0B                         LOADL_quick   ; inline operand = 11
  $AF38  B0                         DEREF
  $AF39  2A                         STORE_quick   ; inline operand = 10
  $AF3A  3B                         PUSH_quick   ; inline operand = 11
  $AF3B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AF3E  76                         ADD_qimm   ; inline operand = 6
  $AF3F  B0                         DEREF
  $AF40  B3                         PUSHL
  $AF41  8E C7 BA                   PUSH_imm2              $BAC7
  $AF44  8E E0 00                   PUSH_imm2              $00E0
  $AF47  62                         PUSH_qimm   ; inline operand = 2
  $AF48  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF4C  29                         STORE_quick   ; inline operand = 9
  $AF4D  09                         LOADL_quick   ; inline operand = 9
  $AF4E  D7 59 AF                   JUMPT_abs              $AF59
  $AF51  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AF54  76                         ADD_qimm   ; inline operand = 6
  $AF55  B3                         PUSHL
  $AF56  D6 5A AF                   JUMP_abs               $AF5A
 >$AF59  39                         PUSH_quick   ; inline operand = 9
 >$AF5A  0A                         LOADL_quick   ; inline operand = 10
  $AF5B  B1                         POPSTORE
  $AF5C  3B                         PUSH_quick   ; inline operand = 11
  $AF5D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AF60  8E 84 A7                   PUSH_imm2              $A784
  $AF63  8E E0 00                   PUSH_imm2              $00E0
  $AF66  62                         PUSH_qimm   ; inline operand = 2
  $AF67  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF6B  3B                         PUSH_quick   ; inline operand = 11
  $AF6C  E9 8A A9 02                CALL_abs_imm1          $A98A (draw_officer_stat_card) {bytecode}, $02
  $AF70  61                         PUSH_qimm   ; inline operand = 1
  $AF71  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $AF75  60                         PUSH_qimm   ; inline operand = 0
  $AF76  3B                         PUSH_quick   ; inline operand = 11
  $AF77  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF7B  B3                         PUSHL
  $AF7C  8E 7A 7D                   PUSH_imm2              $7D7A
  $AF7F  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AF83  8E 76 BB                   PUSH_imm2              $BB76
  $AF86  8E 7A 7D                   PUSH_imm2              $7D7A
  $AF89  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AF8D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AF90  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $AF93  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $AF96  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $AF99  D6 AC AF                   JUMP_abs               $AFAC
 >$AF9C  8E 82 BB                   PUSH_imm2              $BB82
  $AF9F  8E 7A 7D                   PUSH_imm2              $7D7A
  $AFA2  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AFA6  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AFA9  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$AFAC  CF                         RETURN

; ============================================================
; sub $AFAD   (frame_off=+0, body @ $AFB2)
; ============================================================
  $AFB2  60                         PUSH_qimm   ; inline operand = 0
  $AFB3  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $AFB7  D8 BB AF                   JUMPF_abs              $AFBB
  $AFBA  CF                         RETURN
 >$AFBB  AC C1 AE                   CALL_abs               $AEC1 (execute_search) {bytecode}
  $AFBE  4F                         LOADL_qimm   ; inline operand = 15
  $AFBF  CD                         SWAP
  $AFC0  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $AFC3  DB                         OR
  $AFC4  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $AFC7  60                         PUSH_qimm   ; inline operand = 0
  $AFC8  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AFCB  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AFCF  CF                         RETURN

; ============================================================
; sub $AFD0   (frame_off=-2, body @ $AFD5)
; ============================================================
 >$AFD5  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AFD8  8E 99 BB                   PUSH_imm2              $BB99 (msg_which_method)
  $AFDB  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AFDF  8E A8 BB                   PUSH_imm2              $BBA8 (msg_1_special_3_gold_attention)
  $AFE2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AFE6  8E CC BB                   PUSH_imm2              $BBCC (msg_2_horse_4_letter)
  $AFE9  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AFED  61                         PUSH_qimm   ; inline operand = 1
  $AFEE  62                         PUSH_qimm   ; inline operand = 2
  $AFEF  62                         PUSH_qimm   ; inline operand = 2
  $AFF0  6D                         PUSH_qimm   ; inline operand = 13
  $AFF1  8D 18                      BYTE_PUSH_imm1         +24
  $AFF3  67                         PUSH_qimm   ; inline operand = 7
  $AFF4  64                         PUSH_qimm   ; inline operand = 4
  $AFF5  8E E3 BB                   PUSH_imm2              $BBE3
  $AFF8  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AFFC  2B                         STORE_quick   ; inline operand = 11
  $AFFD  0B                         LOADL_quick   ; inline operand = 11
  $AFFE  D5 01 00 05 00 44 B0 0F B0 44 B0 13 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 65535=>$B00F 0=>$B044 1=>$B013 2=>$B03B 3=>$B028 default=>$B044
 >$B00F  8A FF 00                   LOADL_imm2             $00FF
  $B012  CF                         RETURN
 >$B013  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B016  72                         ADD_qimm   ; inline operand = 2
  $B017  B0                         DEREF
  $B018  B3                         PUSHL
  $B019  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $B01D  D7 44 B0                   JUMPT_abs              $B044
  $B020  61                         PUSH_qimm   ; inline operand = 1
  $B021  D6 34 B0                   JUMP_abs               $B034
 >$B024  6E                         PUSH_qimm   ; inline operand = 14
  $B025  D6 34 B0                   JUMP_abs               $B034
 >$B028  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B02B  78                         ADD_qimm   ; inline operand = 8
  $B02C  B0                         DEREF
  $B02D  8B 64                      BYTE_LOADR_imm1        +100
  $B02F  C6                         UCMPLT
  $B030  D8 44 B0                   JUMPF_abs              $B044
  $B033  62                         PUSH_qimm   ; inline operand = 2
 >$B034  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B038  D6 D5 AF                   JUMP_abs               $AFD5
 >$B03B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B03E  8F 17                      BYTE_ADD_imm1          +23
  $B040  D3                         BYTE_DEREF
  $B041  D8 24 B0                   JUMPF_abs              $B024
 >$B044  0B                         LOADL_quick   ; inline operand = 11
  $B045  D1                         DEC
  $B046  CF                         RETURN

; ============================================================
; sub $B047   (frame_off=-4, body @ $B04C)
; ============================================================
  $B04C  A5 88 7C                   BYTE_LOADL_abs         $7C88 (officer_select_keep)
  $B04F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B052  89 80                      BYTE_LOADL_imm1        -128
  $B054  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B057  68                         PUSH_qimm   ; inline operand = 8
  $B058  60                         PUSH_qimm   ; inline operand = 0
  $B059  60                         PUSH_qimm   ; inline operand = 0
  $B05A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B05D  1C                         LOADR_quick   ; inline operand = 12
  $B05E  C0                         CMPEQ
  $B05F  D8 66 B0                   JUMPF_abs              $B066
  $B062  42                         LOADL_qimm   ; inline operand = 2
  $B063  D6 67 B0                   JUMP_abs               $B067
 >$B066  45                         LOADL_qimm   ; inline operand = 5
 >$B067  B3                         PUSHL
  $B068  3C                         PUSH_quick   ; inline operand = 12
  $B069  8E 75 BB                   PUSH_imm2              $BB75
  $B06C  8E E0 00                   PUSH_imm2              $00E0
  $B06F  62                         PUSH_qimm   ; inline operand = 2
  $B070  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B074  B3                         PUSHL
  $B075  60                         PUSH_qimm   ; inline operand = 0
  $B076  8E 56 B3                   PUSH_imm2              $B356
  $B079  8E E0 00                   PUSH_imm2              $00E0
  $B07C  62                         PUSH_qimm   ; inline operand = 2
  $B07D  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B081  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $B084  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B087  D7 94 B0                   JUMPT_abs              $B094
  $B08A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B08D  D8 93 B0                   JUMPF_abs              $B093
  $B090  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
 >$B093  CF                         RETURN
 >$B094  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B097  1C                         LOADR_quick   ; inline operand = 12
  $B098  C0                         CMPEQ
  $B099  D8 BA B0                   JUMPF_abs              $B0BA
  $B09C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B09F  D8 B0 B0                   JUMPF_abs              $B0B0
  $B0A2  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $B0A5  61                         PUSH_qimm   ; inline operand = 1
  $B0A6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B0A9  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B0AD  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
 >$B0B0  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B0B3  E9 8A A9 02                CALL_abs_imm1          $A98A (draw_officer_stat_card) {bytecode}, $02
  $B0B7  D6 DF B0                   JUMP_abs               $B0DF
 >$B0BA  8E C0 AF                   PUSH_imm2              $AFC0
  $B0BD  8E E0 00                   PUSH_imm2              $00E0
  $B0C0  62                         PUSH_qimm   ; inline operand = 2
  $B0C1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B0C5  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $B0C8  61                         PUSH_qimm   ; inline operand = 1
  $B0C9  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B0CC  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B0D0  B3                         PUSHL
  $B0D1  8D 15                      BYTE_PUSH_imm1         +21
  $B0D3  62                         PUSH_qimm   ; inline operand = 2
  $B0D4  8E 4E A2                   PUSH_imm2              $A24E
  $B0D7  8E E0 00                   PUSH_imm2              $00E0
  $B0DA  62                         PUSH_qimm   ; inline operand = 2
  $B0DB  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$B0DF  60                         PUSH_qimm   ; inline operand = 0
  $B0E0  60                         PUSH_qimm   ; inline operand = 0
  $B0E1  66                         PUSH_qimm   ; inline operand = 6
  $B0E2  8D 19                      BYTE_PUSH_imm1         +25
  $B0E4  8D 15                      BYTE_PUSH_imm1         +21
  $B0E6  67                         PUSH_qimm   ; inline operand = 7
  $B0E7  67                         PUSH_qimm   ; inline operand = 7
  $B0E8  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0EC  A4 90 7C                   LOADL_abs              $7C90 (cursor_x)
  $B0EF  2A                         STORE_quick   ; inline operand = 10
  $B0F0  47                         LOADL_qimm   ; inline operand = 7
  $B0F1  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $B0F4  8D 15                      BYTE_PUSH_imm1         +21
  $B0F6  67                         PUSH_qimm   ; inline operand = 7
  $B0F7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B0FB  8E E4 BB                   PUSH_imm2              $BBE4
  $B0FE  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B102  60                         PUSH_qimm   ; inline operand = 0
  $B103  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B106  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B10A  B3                         PUSHL
  $B10B  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B10F  8E E8 BB                   PUSH_imm2              $BBE8
  $B112  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B116  0A                         LOADL_quick   ; inline operand = 10
  $B117  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $B11A  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $B11D  D7 24 B1                   JUMPT_abs              $B124
  $B120  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $B123  CF                         RETURN
 >$B124  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $B127  AC D0 AF                   CALL_abs               $AFD0 (prompt_reward_type) {bytecode}
  $B12A  A9 48 7D                   BYTE_STORE_abs         $7D48 (reward_type)
  $B12D  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B130  8C FF 00                   LOADR_imm2             $00FF
  $B133  C0                         CMPEQ
  $B134  D8 38 B1                   JUMPF_abs              $B138
  $B137  CF                         RETURN
 >$B138  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B13B  D7 54 B1                   JUMPT_abs              $B154
  $B13E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B141  72                         ADD_qimm   ; inline operand = 2
  $B142  B0                         DEREF
  $B143  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $B146  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B149  1C                         LOADR_quick   ; inline operand = 12
  $B14A  C1                         CMPNE
  $B14B  D8 89 B1                   JUMPF_abs              $B189
  $B14E  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $B151  D6 89 B1                   JUMP_abs               $B189
 >$B154  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B157  1C                         LOADR_quick   ; inline operand = 12
  $B158  C1                         CMPNE
  $B159  D8 63 B1                   JUMPF_abs              $B163
  $B15C  41                         LOADL_qimm   ; inline operand = 1
  $B15D  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $B160  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
 >$B163  41                         LOADL_qimm   ; inline operand = 1
  $B164  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B167  69                         PUSH_qimm   ; inline operand = 9
  $B168  60                         PUSH_qimm   ; inline operand = 0
  $B169  63                         PUSH_qimm   ; inline operand = 3
  $B16A  61                         PUSH_qimm   ; inline operand = 1
  $B16B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B16E  8E 75 BB                   PUSH_imm2              $BB75
  $B171  8E E0 00                   PUSH_imm2              $00E0
  $B174  62                         PUSH_qimm   ; inline operand = 2
  $B175  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B179  B3                         PUSHL
  $B17A  63                         PUSH_qimm   ; inline operand = 3
  $B17B  8E 56 B3                   PUSH_imm2              $B356
  $B17E  8E E0 00                   PUSH_imm2              $00E0
  $B181  62                         PUSH_qimm   ; inline operand = 2
  $B182  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B186  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
 >$B189  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B18C  D7 9B B1                   JUMPT_abs              $B19B
  $B18F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B192  1C                         LOADR_quick   ; inline operand = 12
  $B193  C1                         CMPNE
  $B194  D8 9A B1                   JUMPF_abs              $B19A
  $B197  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
 >$B19A  CF                         RETURN
 >$B19B  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B19E  D8 B4 B1                   JUMPF_abs              $B1B4
  $B1A1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B1A4  1C                         LOADR_quick   ; inline operand = 12
  $B1A5  C1                         CMPNE
  $B1A6  D8 B4 B1                   JUMPF_abs              $B1B4
  $B1A9  8E C0 AF                   PUSH_imm2              $AFC0
  $B1AC  8E E0 00                   PUSH_imm2              $00E0
  $B1AF  62                         PUSH_qimm   ; inline operand = 2
  $B1B0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$B1B4  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $B1B7  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B1BB  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B1BE  1C                         LOADR_quick   ; inline operand = 12
  $B1BF  C0                         CMPEQ
  $B1C0  D8 D4 B1                   JUMPF_abs              $B1D4
  $B1C3  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B1C6  B3                         PUSHL
  $B1C7  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $B1CA  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B1CD  E9 44 88 06                CALL_abs_imm1          $8844 (score_reward_officer) {native}, $06
  $B1D1  D6 E2 B1                   JUMP_abs               $B1E2
 >$B1D4  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B1D7  B3                         PUSHL
  $B1D8  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $B1DB  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B1DE  E9 C7 87 06                CALL_abs_imm1          $87C7 (score_officer_loyalty) {native}, $06
 >$B1E2  B3                         PUSHL
  $B1E3  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B1E7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B1EA  60                         PUSH_qimm   ; inline operand = 0
  $B1EB  62                         PUSH_qimm   ; inline operand = 2
  $B1EC  6D                         PUSH_qimm   ; inline operand = 13
  $B1ED  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B1F0  B3                         PUSHL
  $B1F1  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $B1F5  D7 F9 B1                   JUMPT_abs              $B1F9
  $B1F8  CF                         RETURN
 >$B1F9  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B1FC  D9 02 00 01 00 09 B2 02 00 19 B2 2D ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$B209 2=>$B219 default=>$B22D
 >$B209  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B20C  8F 17                      BYTE_ADD_imm1          +23
  $B20E  B3                         PUSHL
  $B20F  D3                         BYTE_DEREF
  $B210  D1                         DEC
  $B211  D4                         BYTE_POPSTORE
  $B212  D6 2D B2                   JUMP_abs               $B22D
 >$B215  40                         LOADL_qimm   ; inline operand = 0
  $B216  D6 44 B2                   JUMP_abs               $B244
 >$B219  8D 64                      BYTE_PUSH_imm1         +100
  $B21B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B21E  78                         ADD_qimm   ; inline operand = 8
  $B21F  B4                         POPR
  $B220  B3                         PUSHL
  $B221  B0                         DEREF
  $B222  BC                         SUB
  $B223  B1                         POPSTORE
  $B224  89 64                      BYTE_LOADL_imm1        +100
  $B226  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $B229  40                         LOADL_qimm   ; inline operand = 0
  $B22A  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
 >$B22D  0C                         LOADL_quick   ; inline operand = 12
  $B22E  A6 2F 78                   LOADR_abs              $782F (active_record)
  $B231  C1                         CMPNE
  $B232  D8 98 B2                   JUMPF_abs              $B298
  $B235  4A                         LOADL_qimm   ; inline operand = 10
  $B236  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $B239  0C                         LOADL_quick   ; inline operand = 12
  $B23A  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B23D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B240  D7 15 B2                   JUMPT_abs              $B215
  $B243  41                         LOADL_qimm   ; inline operand = 1
 >$B244  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $B247  8E 31 B2                   PUSH_imm2              $B231
  $B24A  8E E3 00                   PUSH_imm2              $00E3
  $B24D  62                         PUSH_qimm   ; inline operand = 2
  $B24E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B252  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B255  52                         LOADR_qimm   ; inline operand = 2
  $B256  C0                         CMPEQ
  $B257  D7 62 B2                   JUMPT_abs              $B262
  $B25A  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B25D  53                         LOADR_qimm   ; inline operand = 3
  $B25E  C0                         CMPEQ
  $B25F  D8 7B B2                   JUMPF_abs              $B27B
 >$B262  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B265  D9 02 00 01 00 72 B2 02 00 8A B2 7B ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$B272 2=>$B28A default=>$B27B
 >$B272  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B275  8F 17                      BYTE_ADD_imm1          +23
  $B277  B3                         PUSHL
  $B278  D3                         BYTE_DEREF
  $B279  D0                         INC
  $B27A  D4                         BYTE_POPSTORE
 >$B27B  8E 60 B3                   PUSH_imm2              $B360
  $B27E  8E E3 00                   PUSH_imm2              $00E3
  $B281  62                         PUSH_qimm   ; inline operand = 2
  $B282  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B286  D8 AD B2                   JUMPF_abs              $B2AD
  $B289  CF                         RETURN
 >$B28A  8D 64                      BYTE_PUSH_imm1         +100
  $B28C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B28F  78                         ADD_qimm   ; inline operand = 8
  $B290  B4                         POPR
  $B291  B3                         PUSHL
  $B292  B0                         DEREF
  $B293  BB                         ADD
  $B294  B1                         POPSTORE
  $B295  D6 7B B2                   JUMP_abs               $B27B
 >$B298  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B29B  D8 A9 B2                   JUMPF_abs              $B2A9
  $B29E  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $B2A1  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B2A4  3C                         PUSH_quick   ; inline operand = 12
  $B2A5  E9 A3 93 06                CALL_abs_imm1          $93A3 (apply_recruit_result) {native}, $06
 >$B2A9  40                         LOADL_qimm   ; inline operand = 0
  $B2AA  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
 >$B2AD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2B0  B3                         PUSHL
  $B2B1  E9 5E AE 02                CALL_abs_imm1          $AE5E (draw_recruit_outcome) {bytecode}, $02
  $B2B5  CF                         RETURN

; ============================================================
; sub $B2B6   (frame_off=-6, body @ $B2BB)
; ============================================================
  $B2BB  60                         PUSH_qimm   ; inline operand = 0
  $B2BC  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $B2C0  D8 C4 B2                   JUMPF_abs              $B2C4
  $B2C3  CF                         RETURN
 >$B2C4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B2C7  72                         ADD_qimm   ; inline operand = 2
  $B2C8  B0                         DEREF
  $B2C9  B3                         PUSHL
  $B2CA  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B2CE  D8 59 B3                   JUMPF_abs              $B359
  $B2D1  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B2D4  29                         STORE_quick   ; inline operand = 9
  $B2D5  40                         LOADL_qimm   ; inline operand = 0
  $B2D6  2A                         STORE_quick   ; inline operand = 10
  $B2D7  D6 1E B3                   JUMP_abs               $B31E
 >$B2DA  39                         PUSH_quick   ; inline operand = 9
  $B2DB  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B2DF  D7 FD B2                   JUMPT_abs              $B2FD
  $B2E2  39                         PUSH_quick   ; inline operand = 9
  $B2E3  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B2E7  D7 FD B2                   JUMPT_abs              $B2FD
  $B2EA  09                         LOADL_quick   ; inline operand = 9
  $B2EB  A6 2F 78                   LOADR_abs              $782F (active_record)
  $B2EE  C1                         CMPNE
  $B2EF  D8 0A B3                   JUMPF_abs              $B30A
  $B2F2  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B2F5  39                         PUSH_quick   ; inline operand = 9
  $B2F6  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B2FA  D8 0A B3                   JUMPF_abs              $B30A
 >$B2FD  8E BF 00                   PUSH_imm2              $00BF
  $B300  09                         LOADL_quick   ; inline operand = 9
  $B301  8F 11                      BYTE_ADD_imm1          +17
  $B303  B4                         POPR
  $B304  B3                         PUSHL
  $B305  D3                         BYTE_DEREF
  $B306  DA                         AND
  $B307  D6 13 B3                   JUMP_abs               $B313
 >$B30A  8D 40                      BYTE_PUSH_imm1         +64
  $B30C  09                         LOADL_quick   ; inline operand = 9
  $B30D  8F 11                      BYTE_ADD_imm1          +17
  $B30F  B4                         POPR
  $B310  B3                         PUSHL
  $B311  D3                         BYTE_DEREF
  $B312  DB                         OR
 >$B313  D4                         BYTE_POPSTORE
  $B314  0A                         LOADL_quick   ; inline operand = 10
  $B315  D0                         INC
  $B316  2A                         STORE_quick   ; inline operand = 10
  $B317  D1                         DEC
  $B318  09                         LOADL_quick   ; inline operand = 9
  $B319  8F 19                      BYTE_ADD_imm1          +25
  $B31B  29                         STORE_quick   ; inline operand = 9
  $B31C  8F E7                      BYTE_ADD_imm1          -25
 >$B31E  0A                         LOADL_quick   ; inline operand = 10
  $B31F  8B 29                      BYTE_LOADR_imm1        +41
  $B321  C6                         UCMPLT
  $B322  D7 DA B2                   JUMPT_abs              $B2DA
  $B325  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B328  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B32B  8E EA BB                   PUSH_imm2              $BBEA (msg_which_province_s_general_bbea)
  $B32E  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B332  61                         PUSH_qimm   ; inline operand = 1
  $B333  8E A5 B8                   PUSH_imm2              $B8A5
  $B336  8E E0 00                   PUSH_imm2              $00E0
  $B339  62                         PUSH_qimm   ; inline operand = 2
  $B33A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B33E  2B                         STORE_quick   ; inline operand = 11
  $B33F  0B                         LOADL_quick   ; inline operand = 11
  $B340  8B FF                      BYTE_LOADR_imm1        -1
  $B342  C0                         CMPEQ
  $B343  D8 4F B3                   JUMPF_abs              $B34F
  $B346  60                         PUSH_qimm   ; inline operand = 0
  $B347  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B34A  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B34E  CF                         RETURN
 >$B34F  0B                         LOADL_quick   ; inline operand = 11
  $B350  D1                         DEC
  $B351  B3                         PUSHL
  $B352  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B356  D6 5C B3                   JUMP_abs               $B35C
 >$B359  A4 2F 78                   LOADL_abs              $782F (active_record)
 >$B35C  29                         STORE_quick   ; inline operand = 9
  $B35D  09                         LOADL_quick   ; inline operand = 9
  $B35E  A6 2F 78                   LOADR_abs              $782F (active_record)
  $B361  C0                         CMPEQ
  $B362  D8 8C B3                   JUMPF_abs              $B38C
  $B365  09                         LOADL_quick   ; inline operand = 9
  $B366  74                         ADD_qimm   ; inline operand = 4
  $B367  B0                         DEREF
  $B368  B3                         PUSHL
  $B369  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B36D  D7 7E B3                   JUMPT_abs              $B37E
  $B370  6F                         PUSH_qimm   ; inline operand = 15
  $B371  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B375  60                         PUSH_qimm   ; inline operand = 0
  $B376  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B379  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B37D  CF                         RETURN
 >$B37E  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $B381  5F                         LOADR_qimm   ; inline operand = 15
  $B382  DA                         AND
  $B383  D7 C2 B3                   JUMPT_abs              $B3C2
  $B386  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B389  D6 BE B3                   JUMP_abs               $B3BE
 >$B38C  09                         LOADL_quick   ; inline operand = 9
  $B38D  72                         ADD_qimm   ; inline operand = 2
  $B38E  B0                         DEREF
  $B38F  B3                         PUSHL
  $B390  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B394  72                         ADD_qimm   ; inline operand = 2
  $B395  B0                         DEREF
  $B396  19                         LOADR_quick   ; inline operand = 9
  $B397  C0                         CMPEQ
  $B398  D8 B7 B3                   JUMPF_abs              $B3B7
  $B39B  09                         LOADL_quick   ; inline operand = 9
  $B39C  72                         ADD_qimm   ; inline operand = 2
  $B39D  B0                         DEREF
  $B39E  B3                         PUSHL
  $B39F  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B3A3  51                         LOADR_qimm   ; inline operand = 1
  $B3A4  C0                         CMPEQ
  $B3A5  D8 B7 B3                   JUMPF_abs              $B3B7
  $B3A8  8D 10                      BYTE_PUSH_imm1         +16
  $B3AA  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B3AE  61                         PUSH_qimm   ; inline operand = 1
  $B3AF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B3B2  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B3B6  CF                         RETURN
 >$B3B7  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B3BA  09                         LOADL_quick   ; inline operand = 9
  $B3BB  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
 >$B3BE  41                         LOADL_qimm   ; inline operand = 1
  $B3BF  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
 >$B3C2  39                         PUSH_quick   ; inline operand = 9
  $B3C3  E9 47 B0 02                CALL_abs_imm1          $B047 (run_reward_persuade) {bytecode}, $02
  $B3C7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B3CA  19                         LOADR_quick   ; inline operand = 9
  $B3CB  C1                         CMPNE
  $B3CC  D8 D2 B3                   JUMPF_abs              $B3D2
  $B3CF  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
 >$B3D2  40                         LOADL_qimm   ; inline operand = 0
  $B3D3  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $B3D6  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $B3D9  D8 E0 B3                   JUMPF_abs              $B3E0
  $B3DC  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B3DF  CF                         RETURN
 >$B3E0  4F                         LOADL_qimm   ; inline operand = 15
  $B3E1  CD                         SWAP
  $B3E2  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $B3E5  DB                         OR
  $B3E6  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $B3E9  61                         PUSH_qimm   ; inline operand = 1
  $B3EA  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B3ED  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B3F1  CF                         RETURN

; ============================================================
; sub $B3F2   (frame_off=+0, body @ $B3F7)
; ============================================================
  $B3F7  0C                         LOADL_quick   ; inline operand = 12
  $B3F8  8F 10                      BYTE_ADD_imm1          +16
  $B3FA  D3                         BYTE_DEREF
  $B3FB  54                         LOADR_qimm   ; inline operand = 4
  $B3FC  DA                         AND
  $B3FD  D8 0D B4                   JUMPF_abs              $B40D
  $B400  8E FB 00                   PUSH_imm2              $00FB
  $B403  0C                         LOADL_quick   ; inline operand = 12
  $B404  8F 10                      BYTE_ADD_imm1          +16
  $B406  B4                         POPR
  $B407  B3                         PUSHL
  $B408  D3                         BYTE_DEREF
  $B409  DA                         AND
  $B40A  D4                         BYTE_POPSTORE
  $B40B  41                         LOADL_qimm   ; inline operand = 1
  $B40C  CF                         RETURN
 >$B40D  40                         LOADL_qimm   ; inline operand = 0
  $B40E  CF                         RETURN

; ============================================================
; sub $B40F   (frame_off=-10, body @ $B414)
; ============================================================
  $B414  89 FF                      BYTE_LOADL_imm1        -1
  $B416  2B                         STORE_quick   ; inline operand = 11
  $B417  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B41A  8E 04 BC                   PUSH_imm2              $BC04 (msg_give_orders_to_invade)
  $B41D  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B421  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B424  D8 C2 B4                   JUMPF_abs              $B4C2
  $B427  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B42A  29                         STORE_quick   ; inline operand = 9
  $B42B  40                         LOADL_qimm   ; inline operand = 0
  $B42C  2A                         STORE_quick   ; inline operand = 10
  $B42D  D6 6B B4                   JUMP_abs               $B46B
 >$B430  39                         PUSH_quick   ; inline operand = 9
  $B431  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B435  D7 56 B4                   JUMPT_abs              $B456
  $B438  39                         PUSH_quick   ; inline operand = 9
  $B439  3C                         PUSH_quick   ; inline operand = 12
  $B43A  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B43E  D7 56 B4                   JUMPT_abs              $B456
  $B441  3A                         PUSH_quick   ; inline operand = 10
  $B442  3C                         PUSH_quick   ; inline operand = 12
  $B443  E9 6E 8E 04                CALL_abs_imm1          $8E6E (is_province_adjacent) {native}, $04
  $B447  D8 56 B4                   JUMPF_abs              $B456
  $B44A  8D 40                      BYTE_PUSH_imm1         +64
  $B44C  09                         LOADL_quick   ; inline operand = 9
  $B44D  8F 11                      BYTE_ADD_imm1          +17
  $B44F  B4                         POPR
  $B450  B3                         PUSHL
  $B451  D3                         BYTE_DEREF
  $B452  DB                         OR
  $B453  D6 60 B4                   JUMP_abs               $B460
 >$B456  8E BF 00                   PUSH_imm2              $00BF
  $B459  09                         LOADL_quick   ; inline operand = 9
  $B45A  8F 11                      BYTE_ADD_imm1          +17
  $B45C  B4                         POPR
  $B45D  B3                         PUSHL
  $B45E  D3                         BYTE_DEREF
  $B45F  DA                         AND
 >$B460  D4                         BYTE_POPSTORE
  $B461  0A                         LOADL_quick   ; inline operand = 10
  $B462  D0                         INC
  $B463  2A                         STORE_quick   ; inline operand = 10
  $B464  D1                         DEC
  $B465  09                         LOADL_quick   ; inline operand = 9
  $B466  8F 19                      BYTE_ADD_imm1          +25
  $B468  29                         STORE_quick   ; inline operand = 9
  $B469  8F E7                      BYTE_ADD_imm1          -25
 >$B46B  0A                         LOADL_quick   ; inline operand = 10
  $B46C  8B 29                      BYTE_LOADR_imm1        +41
  $B46E  C6                         UCMPLT
  $B46F  D7 30 B4                   JUMPT_abs              $B430
  $B472  A4 5B 78                   LOADL_abs              $785B
  $B475  28                         STORE_quick   ; inline operand = 8
  $B476  69                         PUSH_qimm   ; inline operand = 9
  $B477  6C                         PUSH_qimm   ; inline operand = 12
  $B478  3E                         PUSH_quick   ; inline operand = 14
  $B479  3D                         PUSH_quick   ; inline operand = 13
  $B47A  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $B47E  A4 5B 78                   LOADL_abs              $785B
  $B481  27                         STORE_quick   ; inline operand = 7
  $B482  08                         LOADL_quick   ; inline operand = 8
  $B483  A8 5B 78                   STORE_abs              $785B
  $B486  8E FD AB                   PUSH_imm2              $ABFD
  $B489  8E E0 00                   PUSH_imm2              $00E0
  $B48C  62                         PUSH_qimm   ; inline operand = 2
  $B48D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B491  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B494  8E 1B BC                   PUSH_imm2              $BC1B (msg_invade_where_bc1b)
  $B497  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B49B  61                         PUSH_qimm   ; inline operand = 1
  $B49C  8E A5 B8                   PUSH_imm2              $B8A5
  $B49F  8E E0 00                   PUSH_imm2              $00E0
  $B4A2  62                         PUSH_qimm   ; inline operand = 2
  $B4A3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B4A7  2B                         STORE_quick   ; inline operand = 11
  $B4A8  64                         PUSH_qimm   ; inline operand = 4
  $B4A9  3E                         PUSH_quick   ; inline operand = 14
  $B4AA  3D                         PUSH_quick   ; inline operand = 13
  $B4AB  8E 6F AB                   PUSH_imm2              $AB6F
  $B4AE  8E E0 00                   PUSH_imm2              $00E0
  $B4B1  62                         PUSH_qimm   ; inline operand = 2
  $B4B2  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B4B6  07                         LOADL_quick   ; inline operand = 7
  $B4B7  A8 5B 78                   STORE_abs              $785B
  $B4BA  69                         PUSH_qimm   ; inline operand = 9
  $B4BB  6C                         PUSH_qimm   ; inline operand = 12
  $B4BC  3E                         PUSH_quick   ; inline operand = 14
  $B4BD  3D                         PUSH_quick   ; inline operand = 13
  $B4BE  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
 >$B4C2  66                         PUSH_qimm   ; inline operand = 6
  $B4C3  66                         PUSH_qimm   ; inline operand = 6
  $B4C4  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B4C8  0B                         LOADL_quick   ; inline operand = 11
  $B4C9  8B FF                      BYTE_LOADR_imm1        -1
  $B4CB  C0                         CMPEQ
  $B4CC  D8 DA B4                   JUMPF_abs              $B4DA
  $B4CF  8E 29 BC                   PUSH_imm2              $BC29 (msg_none)
  $B4D2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B4D6  8A FF 00                   LOADL_imm2             $00FF
  $B4D9  CF                         RETURN
 >$B4DA  3B                         PUSH_quick   ; inline operand = 11
  $B4DB  8E 2E BC                   PUSH_imm2              $BC2E
  $B4DE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B4E2  0B                         LOADL_quick   ; inline operand = 11
  $B4E3  CF                         RETURN

; ============================================================
; sub $B4E4   (frame_off=-10, body @ $B4E9)
; ============================================================
  $B4E9  89 FF                      BYTE_LOADL_imm1        -1
  $B4EB  2B                         STORE_quick   ; inline operand = 11
  $B4EC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B4EF  8E 32 BC                   PUSH_imm2              $BC32 (msg_give_orders_to_send_goods)
  $B4F2  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B4F6  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B4F9  D8 A6 B5                   JUMPF_abs              $B5A6
  $B4FC  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B4FF  29                         STORE_quick   ; inline operand = 9
  $B500  40                         LOADL_qimm   ; inline operand = 0
  $B501  2A                         STORE_quick   ; inline operand = 10
  $B502  D6 3D B5                   JUMP_abs               $B53D
 >$B505  09                         LOADL_quick   ; inline operand = 9
  $B506  1C                         LOADR_quick   ; inline operand = 12
  $B507  C1                         CMPNE
  $B508  D8 28 B5                   JUMPF_abs              $B528
  $B50B  39                         PUSH_quick   ; inline operand = 9
  $B50C  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B510  D7 28 B5                   JUMPT_abs              $B528
  $B513  39                         PUSH_quick   ; inline operand = 9
  $B514  3C                         PUSH_quick   ; inline operand = 12
  $B515  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B519  D8 28 B5                   JUMPF_abs              $B528
  $B51C  8D 40                      BYTE_PUSH_imm1         +64
  $B51E  09                         LOADL_quick   ; inline operand = 9
  $B51F  8F 11                      BYTE_ADD_imm1          +17
  $B521  B4                         POPR
  $B522  B3                         PUSHL
  $B523  D3                         BYTE_DEREF
  $B524  DB                         OR
  $B525  D6 32 B5                   JUMP_abs               $B532
 >$B528  8E BF 00                   PUSH_imm2              $00BF
  $B52B  09                         LOADL_quick   ; inline operand = 9
  $B52C  8F 11                      BYTE_ADD_imm1          +17
  $B52E  B4                         POPR
  $B52F  B3                         PUSHL
  $B530  D3                         BYTE_DEREF
  $B531  DA                         AND
 >$B532  D4                         BYTE_POPSTORE
  $B533  0A                         LOADL_quick   ; inline operand = 10
  $B534  D0                         INC
  $B535  2A                         STORE_quick   ; inline operand = 10
  $B536  D1                         DEC
  $B537  09                         LOADL_quick   ; inline operand = 9
  $B538  8F 19                      BYTE_ADD_imm1          +25
  $B53A  29                         STORE_quick   ; inline operand = 9
  $B53B  8F E7                      BYTE_ADD_imm1          -25
 >$B53D  0A                         LOADL_quick   ; inline operand = 10
  $B53E  8B 29                      BYTE_LOADR_imm1        +41
  $B540  C6                         UCMPLT
  $B541  D7 05 B5                   JUMPT_abs              $B505
  $B544  A4 5B 78                   LOADL_abs              $785B
  $B547  28                         STORE_quick   ; inline operand = 8
  $B548  69                         PUSH_qimm   ; inline operand = 9
  $B549  6C                         PUSH_qimm   ; inline operand = 12
  $B54A  A0 0F 00                   BYTE_LOADL_far         $000F
  $B54D  B3                         PUSHL
  $B54E  A0 0D 00                   BYTE_LOADL_far         $000D
  $B551  B3                         PUSHL
  $B552  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $B556  A4 5B 78                   LOADL_abs              $785B
  $B559  27                         STORE_quick   ; inline operand = 7
  $B55A  08                         LOADL_quick   ; inline operand = 8
  $B55B  A8 5B 78                   STORE_abs              $785B
  $B55E  8E FD AB                   PUSH_imm2              $ABFD
  $B561  8E E0 00                   PUSH_imm2              $00E0
  $B564  62                         PUSH_qimm   ; inline operand = 2
  $B565  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B569  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B56C  8E 4C BC                   PUSH_imm2              $BC4C (msg_send_where)
  $B56F  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B573  61                         PUSH_qimm   ; inline operand = 1
  $B574  8E A5 B8                   PUSH_imm2              $B8A5
  $B577  8E E0 00                   PUSH_imm2              $00E0
  $B57A  62                         PUSH_qimm   ; inline operand = 2
  $B57B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B57F  2B                         STORE_quick   ; inline operand = 11
  $B580  64                         PUSH_qimm   ; inline operand = 4
  $B581  A0 0F 00                   BYTE_LOADL_far         $000F
  $B584  B3                         PUSHL
  $B585  A0 0D 00                   BYTE_LOADL_far         $000D
  $B588  B3                         PUSHL
  $B589  8E 6F AB                   PUSH_imm2              $AB6F
  $B58C  8E E0 00                   PUSH_imm2              $00E0
  $B58F  62                         PUSH_qimm   ; inline operand = 2
  $B590  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B594  07                         LOADL_quick   ; inline operand = 7
  $B595  A8 5B 78                   STORE_abs              $785B
  $B598  69                         PUSH_qimm   ; inline operand = 9
  $B599  6C                         PUSH_qimm   ; inline operand = 12
  $B59A  A0 0F 00                   BYTE_LOADL_far         $000F
  $B59D  B3                         PUSHL
  $B59E  A0 0D 00                   BYTE_LOADL_far         $000D
  $B5A1  B3                         PUSHL
  $B5A2  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
 >$B5A6  0B                         LOADL_quick   ; inline operand = 11
  $B5A7  8B FF                      BYTE_LOADR_imm1        -1
  $B5A9  C0                         CMPEQ
  $B5AA  D8 BE B5                   JUMPF_abs              $B5BE
  $B5AD  65                         PUSH_qimm   ; inline operand = 5
  $B5AE  66                         PUSH_qimm   ; inline operand = 6
  $B5AF  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B5B3  8E 58 BC                   PUSH_imm2              $BC58 (msg_none_bc58)
  $B5B6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B5BA  8A FF 00                   LOADL_imm2             $00FF
  $B5BD  CF                         RETURN
 >$B5BE  65                         PUSH_qimm   ; inline operand = 5
  $B5BF  66                         PUSH_qimm   ; inline operand = 6
  $B5C0  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B5C4  3B                         PUSH_quick   ; inline operand = 11
  $B5C5  8E 5D BC                   PUSH_imm2              $BC5D
  $B5C8  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B5CC  0B                         LOADL_quick   ; inline operand = 11
  $B5CD  CF                         RETURN

; ============================================================
; sub $B5CE   (frame_off=-8, body @ $B5D3)
; ============================================================
  $B5D3  DE FA FF                   LEAL_far               $FFFA
  $B5D6  B3                         PUSHL
  $B5D7  DE FB FF                   LEAL_far               $FFFB
  $B5DA  B3                         PUSHL
  $B5DB  8E BA B9                   PUSH_imm2              $B9BA
  $B5DE  8E E0 00                   PUSH_imm2              $00E0
  $B5E1  62                         PUSH_qimm   ; inline operand = 2
  $B5E2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B5E6  64                         PUSH_qimm   ; inline operand = 4
  $B5E7  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5EA  B3                         PUSHL
  $B5EB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5EE  B3                         PUSHL
  $B5EF  8E 6F AB                   PUSH_imm2              $AB6F
  $B5F2  8E E0 00                   PUSH_imm2              $00E0
  $B5F5  62                         PUSH_qimm   ; inline operand = 2
  $B5F6  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B5FA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5FD  D0                         INC
  $B5FE  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $B601  3C                         PUSH_quick   ; inline operand = 12
  $B602  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B606  D0                         INC
  $B607  B3                         PUSHL
  $B608  8E A4 BC                   PUSH_imm2              $BCA4 (msg_prov_bca4)
  $B60B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B60F  0C                         LOADL_quick   ; inline operand = 12
  $B610  72                         ADD_qimm   ; inline operand = 2
  $B611  B0                         DEREF
  $B612  28                         STORE_quick   ; inline operand = 8
  $B613  65                         PUSH_qimm   ; inline operand = 5
  $B614  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B617  72                         ADD_qimm   ; inline operand = 2
  $B618  B3                         PUSHL
  $B619  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B61C  D0                         INC
  $B61D  B3                         PUSHL
  $B61E  8E F0 AF                   PUSH_imm2              $AFF0
  $B621  8E E0 00                   PUSH_imm2              $00E0
  $B624  62                         PUSH_qimm   ; inline operand = 2
  $B625  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B629  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B62C  72                         ADD_qimm   ; inline operand = 2
  $B62D  B3                         PUSHL
  $B62E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B631  73                         ADD_qimm   ; inline operand = 3
  $B632  B3                         PUSHL
  $B633  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B637  62                         PUSH_qimm   ; inline operand = 2
  $B638  38                         PUSH_quick   ; inline operand = 8
  $B639  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B63D  B3                         PUSHL
  $B63E  8E AE BC                   PUSH_imm2              $BCAE
  $B641  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B645  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B648  73                         ADD_qimm   ; inline operand = 3
  $B649  B3                         PUSHL
  $B64A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B64D  73                         ADD_qimm   ; inline operand = 3
  $B64E  B3                         PUSHL
  $B64F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B653  63                         PUSH_qimm   ; inline operand = 3
  $B654  38                         PUSH_quick   ; inline operand = 8
  $B655  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B659  B3                         PUSHL
  $B65A  8E B4 BC                   PUSH_imm2              $BCB4
  $B65D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B661  65                         PUSH_qimm   ; inline operand = 5
  $B662  60                         PUSH_qimm   ; inline operand = 0
  $B663  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B667  8E BA BC                   PUSH_imm2              $BCBA (msg_send)
  $B66A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B66E  8E C1 BC                   PUSH_imm2              $BCC1 (msg_war)
  $B671  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$B675  60                         PUSH_qimm   ; inline operand = 0
  $B676  60                         PUSH_qimm   ; inline operand = 0
  $B677  62                         PUSH_qimm   ; inline operand = 2
  $B678  6A                         PUSH_qimm   ; inline operand = 10
  $B679  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B67C  74                         ADD_qimm   ; inline operand = 4
  $B67D  B3                         PUSHL
  $B67E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B681  D0                         INC
  $B682  B3                         PUSHL
  $B683  67                         PUSH_qimm   ; inline operand = 7
  $B684  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B688  60                         PUSH_qimm   ; inline operand = 0
  $B689  60                         PUSH_qimm   ; inline operand = 0
  $B68A  62                         PUSH_qimm   ; inline operand = 2
  $B68B  65                         PUSH_qimm   ; inline operand = 5
  $B68C  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B68F  76                         ADD_qimm   ; inline operand = 6
  $B690  B3                         PUSHL
  $B691  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B694  76                         ADD_qimm   ; inline operand = 6
  $B695  B3                         PUSHL
  $B696  67                         PUSH_qimm   ; inline operand = 7
  $B697  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B69B  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B69E  8E C8 BC                   PUSH_imm2              $BCC8 (msg_choose_which_policy)
  $B6A1  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B6A5  8E DE BC                   PUSH_imm2              $BCDE (msg_1_full_3_military_command)
  $B6A8  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B6AC  8E 0E BD                   PUSH_imm2              $BD0E (msg_2_internal_4_person_affairs)
  $B6AF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B6B3  61                         PUSH_qimm   ; inline operand = 1
  $B6B4  62                         PUSH_qimm   ; inline operand = 2
  $B6B5  62                         PUSH_qimm   ; inline operand = 2
  $B6B6  6C                         PUSH_qimm   ; inline operand = 12
  $B6B7  8D 17                      BYTE_PUSH_imm1         +23
  $B6B9  67                         PUSH_qimm   ; inline operand = 7
  $B6BA  64                         PUSH_qimm   ; inline operand = 4
  $B6BB  8E 38 BD                   PUSH_imm2              $BD38
  $B6BE  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $B6C2  2B                         STORE_quick   ; inline operand = 11
  $B6C3  0B                         LOADL_quick   ; inline operand = 11
  $B6C4  8B FF                      BYTE_LOADR_imm1        -1
  $B6C6  C0                         CMPEQ
  $B6C7  D7 47 B7                   JUMPT_abs              $B747
  $B6CA  63                         PUSH_qimm   ; inline operand = 3
  $B6CB  61                         PUSH_qimm   ; inline operand = 1
  $B6CC  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B6D0  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B6D3  72                         ADD_qimm   ; inline operand = 2
  $B6D4  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $B6D7  0B                         LOADL_quick   ; inline operand = 11
  $B6D8  D1                         DEC
  $B6D9  D2                         LSHIFT1
  $B6DA  8C 61 BC                   LOADR_imm2             $BC61
  $B6DD  BB                         ADD
  $B6DE  B0                         DEREF
  $B6DF  B3                         PUSHL
  $B6E0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B6E4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B6E7  B3                         PUSHL
  $B6E8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B6EB  B3                         PUSHL
  $B6EC  3C                         PUSH_quick   ; inline operand = 12
  $B6ED  E9 E4 B4 06                CALL_abs_imm1          $B4E4 (select_rally_province) {bytecode}, $06
  $B6F1  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B6F4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B6F7  B3                         PUSHL
  $B6F8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B6FB  B3                         PUSHL
  $B6FC  3C                         PUSH_quick   ; inline operand = 12
  $B6FD  E9 0F B4 06                CALL_abs_imm1          $B40F (select_retreat_province) {bytecode}, $06
  $B701  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B704  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B707  8E 39 BD                   PUSH_imm2              $BD39
  $B70A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B70E  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $B711  D8 75 B6                   JUMPF_abs              $B675
  $B714  64                         PUSH_qimm   ; inline operand = 4
  $B715  0C                         LOADL_quick   ; inline operand = 12
  $B716  8F 10                      BYTE_ADD_imm1          +16
  $B718  B4                         POPR
  $B719  B3                         PUSHL
  $B71A  D3                         BYTE_DEREF
  $B71B  DB                         OR
  $B71C  D4                         BYTE_POPSTORE
  $B71D  8E FC 00                   PUSH_imm2              $00FC
  $B720  0C                         LOADL_quick   ; inline operand = 12
  $B721  8F 10                      BYTE_ADD_imm1          +16
  $B723  B4                         POPR
  $B724  B3                         PUSHL
  $B725  D3                         BYTE_DEREF
  $B726  DA                         AND
  $B727  D4                         BYTE_POPSTORE
  $B728  0B                         LOADL_quick   ; inline operand = 11
  $B729  D1                         DEC
  $B72A  B3                         PUSHL
  $B72B  0C                         LOADL_quick   ; inline operand = 12
  $B72C  8F 10                      BYTE_ADD_imm1          +16
  $B72E  B4                         POPR
  $B72F  B3                         PUSHL
  $B730  D3                         BYTE_DEREF
  $B731  DB                         OR
  $B732  D4                         BYTE_POPSTORE
  $B733  0C                         LOADL_quick   ; inline operand = 12
  $B734  8F 12                      BYTE_ADD_imm1          +18
  $B736  B3                         PUSHL
  $B737  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B73A  D1                         DEC
  $B73B  D4                         BYTE_POPSTORE
  $B73C  0C                         LOADL_quick   ; inline operand = 12
  $B73D  8F 13                      BYTE_ADD_imm1          +19
  $B73F  B3                         PUSHL
  $B740  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B743  D1                         DEC
  $B744  D4                         BYTE_POPSTORE
  $B745  41                         LOADL_qimm   ; inline operand = 1
  $B746  CF                         RETURN
 >$B747  40                         LOADL_qimm   ; inline operand = 0
  $B748  CF                         RETURN

; ============================================================
; sub $B749   (frame_off=-8, body @ $B74E)
; ============================================================
  $B74E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B751  72                         ADD_qimm   ; inline operand = 2
  $B752  B0                         DEREF
  $B753  28                         STORE_quick   ; inline operand = 8
  $B754  B3                         PUSHL
  $B755  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B759  D7 62 B7                   JUMPT_abs              $B762
  $B75C  60                         PUSH_qimm   ; inline operand = 0
  $B75D  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B761  CF                         RETURN
 >$B762  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B765  B0                         DEREF
  $B766  D7 70 B7                   JUMPT_abs              $B770
  $B769  8D 11                      BYTE_PUSH_imm1         +17
  $B76B  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B76F  CF                         RETURN
 >$B770  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B773  8E 3F BD                   PUSH_imm2              $BD3F (msg_select_which)
  $B776  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B77A  8D 18                      BYTE_PUSH_imm1         +24
  $B77C  68                         PUSH_qimm   ; inline operand = 8
  $B77D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B781  8E 4D BD                   PUSH_imm2              $BD4D (msg_1_delegate_2_cancel)
  $B784  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B788  61                         PUSH_qimm   ; inline operand = 1
  $B789  61                         PUSH_qimm   ; inline operand = 1
  $B78A  60                         PUSH_qimm   ; inline operand = 0
  $B78B  6C                         PUSH_qimm   ; inline operand = 12
  $B78C  8D 18                      BYTE_PUSH_imm1         +24
  $B78E  67                         PUSH_qimm   ; inline operand = 7
  $B78F  62                         PUSH_qimm   ; inline operand = 2
  $B790  8E 62 BD                   PUSH_imm2              $BD62
  $B793  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $B797  2A                         STORE_quick   ; inline operand = 10
  $B798  0A                         LOADL_quick   ; inline operand = 10
  $B799  8B FF                      BYTE_LOADR_imm1        -1
  $B79B  C0                         CMPEQ
  $B79C  D8 A0 B7                   JUMPF_abs              $B7A0
  $B79F  CF                         RETURN
 >$B7A0  3A                         PUSH_quick   ; inline operand = 10
  $B7A1  8E 06 BB                   PUSH_imm2              $BB06
  $B7A4  8E E2 00                   PUSH_imm2              $00E2
  $B7A7  62                         PUSH_qimm   ; inline operand = 2
  $B7A8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B7AC  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B7AF  D6 ED B7                   JUMP_abs               $B7ED
 >$B7B2  0B                         LOADL_quick   ; inline operand = 11
  $B7B3  D1                         DEC
  $B7B4  B3                         PUSHL
  $B7B5  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B7B9  29                         STORE_quick   ; inline operand = 9
  $B7BA  09                         LOADL_quick   ; inline operand = 9
  $B7BB  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $B7BE  39                         PUSH_quick   ; inline operand = 9
  $B7BF  0A                         LOADL_quick   ; inline operand = 10
  $B7C0  D1                         DEC
  $B7C1  D2                         LSHIFT1
  $B7C2  8C 3B BD                   LOADR_imm2             $BD3B
  $B7C5  BB                         ADD
  $B7C6  B0                         DEREF
  $B7C7  EA 02                      CALLPTR_imm1           $02
  $B7C9  D8 DA B7                   JUMPF_abs              $B7DA
  $B7CC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B7CF  3B                         PUSH_quick   ; inline operand = 11
  $B7D0  8E 76 BD                   PUSH_imm2              $BD76 (msg_province_orders_executed)
  $B7D3  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B7D7  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$B7DA  40                         LOADL_qimm   ; inline operand = 0
  $B7DB  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $B7DE  3A                         PUSH_quick   ; inline operand = 10
  $B7DF  8E 06 BB                   PUSH_imm2              $BB06
  $B7E2  8E E2 00                   PUSH_imm2              $00E2
  $B7E5  62                         PUSH_qimm   ; inline operand = 2
  $B7E6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B7EA  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
 >$B7ED  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B7F0  8E 63 BD                   PUSH_imm2              $BD63 (msg_send_orders_where)
  $B7F3  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B7F7  61                         PUSH_qimm   ; inline operand = 1
  $B7F8  8E A5 B8                   PUSH_imm2              $B8A5
  $B7FB  8E E0 00                   PUSH_imm2              $00E0
  $B7FE  62                         PUSH_qimm   ; inline operand = 2
  $B7FF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B803  2B                         STORE_quick   ; inline operand = 11
  $B804  0B                         LOADL_quick   ; inline operand = 11
  $B805  8B FF                      BYTE_LOADR_imm1        -1
  $B807  C0                         CMPEQ
  $B808  D8 B2 B7                   JUMPF_abs              $B7B2
  $B80B  60                         PUSH_qimm   ; inline operand = 0
  $B80C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B80F  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B813  CF                         RETURN

