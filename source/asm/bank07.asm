VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 7
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 7: found 41 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-4, body @ $A008)
; ============================================================
  $A008  40                         LOADL_qimm   ; inline operand = 0
  $A009  D6 24 A0                   JUMP_abs               $A024
 >$A00C  0B                         LOADL_quick   ; inline operand = 11
  $A00D  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A010  BB                         ADD
  $A011  D3                         BYTE_DEREF
  $A012  D8 22 A0                   JUMPF_abs              $A022
  $A015  0B                         LOADL_quick   ; inline operand = 11
  $A016  D2                         LSHIFT1
  $A017  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A01A  BB                         ADD
  $A01B  B0                         DEREF
  $A01C  2A                         STORE_quick   ; inline operand = 10
  $A01D  3A                         PUSH_quick   ; inline operand = 10
  $A01E  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
 >$A022  0B                         LOADL_quick   ; inline operand = 11
  $A023  D0                         INC
 >$A024  2B                         STORE_quick   ; inline operand = 11
  $A025  A0 0B 00                   BYTE_LOADL_far         $000B
  $A028  B3                         PUSHL
  $A029  0B                         LOADL_quick   ; inline operand = 11
  $A02A  B4                         POPR
  $A02B  C6                         UCMPLT
  $A02C  D7 0C A0                   JUMPT_abs              $A00C
  $A02F  CF                         RETURN

; ============================================================
; sub $A030   (frame_off=+0, body @ $A035)
; ============================================================
  $A035  3C                         PUSH_quick   ; inline operand = 12
  $A036  8E D4 B8                   PUSH_imm2              $B8D4 (msg_is_now)
  $A039  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A03D  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A040  CF                         RETURN

; ============================================================
; sub $A041   (frame_off=+0, body @ $A046)
; ============================================================
  $A046  8E DF B8                   PUSH_imm2              $B8DF (msg_our_efforts_failed)
  $A049  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A04D  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A050  CF                         RETURN

; ============================================================
; sub $A051   (frame_off=-15, body @ $A056)
; ============================================================
  $A056  61                         PUSH_qimm   ; inline operand = 1
  $A057  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A05A  8E 75 BB                   PUSH_imm2              $BB75
  $A05D  8E E0 00                   PUSH_imm2              $00E0
  $A060  62                         PUSH_qimm   ; inline operand = 2
  $A061  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A065  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $A068  41                         LOADL_qimm   ; inline operand = 1
  $A069  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A06C  8E FF 00                   PUSH_imm2              $00FF
  $A06F  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A072  B3                         PUSHL
  $A073  60                         PUSH_qimm   ; inline operand = 0
  $A074  61                         PUSH_qimm   ; inline operand = 1
  $A075  64                         PUSH_qimm   ; inline operand = 4
  $A076  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A079  B3                         PUSHL
  $A07A  60                         PUSH_qimm   ; inline operand = 0
  $A07B  8E B0 B3                   PUSH_imm2              $B3B0
  $A07E  8E E0 00                   PUSH_imm2              $00E0
  $A081  62                         PUSH_qimm   ; inline operand = 2
  $A082  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A086  29                         STORE_quick   ; inline operand = 9
  $A087  09                         LOADL_quick   ; inline operand = 9
  $A088  D7 8C A0                   JUMPT_abs              $A08C
  $A08B  CF                         RETURN
 >$A08C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A08F  78                         ADD_qimm   ; inline operand = 8
  $A090  B0                         DEREF
  $A091  B3                         PUSHL
  $A092  09                         LOADL_quick   ; inline operand = 9
  $A093  8B 64                      BYTE_LOADR_imm1        +100
  $A095  B5                         MULT
  $A096  B3                         PUSHL
  $A097  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A09B  2B                         STORE_quick   ; inline operand = 11
  $A09C  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A09F  3B                         PUSH_quick   ; inline operand = 11
  $A0A0  61                         PUSH_qimm   ; inline operand = 1
  $A0A1  AA BE B8                   PUSH_abs               $B8BE
  $A0A4  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A0A8  2A                         STORE_quick   ; inline operand = 10
  $A0A9  0A                         LOADL_quick   ; inline operand = 10
  $A0AA  8B FF                      BYTE_LOADR_imm1        -1
  $A0AC  C0                         CMPEQ
  $A0AD  D8 B1 A0                   JUMPF_abs              $A0B1
  $A0B0  CF                         RETURN
 >$A0B1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A0B4  8F 14                      BYTE_ADD_imm1          +20
  $A0B6  D3                         BYTE_DEREF
  $A0B7  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $A0BA  0A                         LOADL_quick   ; inline operand = 10
  $A0BB  2B                         STORE_quick   ; inline operand = 11
  $A0BC  27                         STORE_quick   ; inline operand = 7
  $A0BD  09                         LOADL_quick   ; inline operand = 9
  $A0BE  CD                         SWAP
  $A0BF  0A                         LOADL_quick   ; inline operand = 10
  $A0C0  B8                         UDIV
  $A0C1  2A                         STORE_quick   ; inline operand = 10
  $A0C2  40                         LOADL_qimm   ; inline operand = 0
  $A0C3  D6 08 A1                   JUMP_abs               $A108
 >$A0C6  08                         LOADL_quick   ; inline operand = 8
  $A0C7  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A0CA  BB                         ADD
  $A0CB  D3                         BYTE_DEREF
  $A0CC  D8 06 A1                   JUMPF_abs              $A106
  $A0CF  08                         LOADL_quick   ; inline operand = 8
  $A0D0  D2                         LSHIFT1
  $A0D1  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A0D4  BB                         ADD
  $A0D5  B0                         DEREF
  $A0D6  85 F3                      STORE_near             $F3
  $A0D8  0A                         LOADL_quick   ; inline operand = 10
  $A0D9  D2                         LSHIFT1
  $A0DA  B3                         PUSHL
  $A0DB  0B                         LOADL_quick   ; inline operand = 11
  $A0DC  B4                         POPR
  $A0DD  C6                         UCMPLT
  $A0DE  D8 E5 A0                   JUMPF_abs              $A0E5
  $A0E1  0B                         LOADL_quick   ; inline operand = 11
  $A0E2  D6 E6 A0                   JUMP_abs               $A0E6
 >$A0E5  0A                         LOADL_quick   ; inline operand = 10
 >$A0E6  2A                         STORE_quick   ; inline operand = 10
  $A0E7  3A                         PUSH_quick   ; inline operand = 10
  $A0E8  87 F3                      PUSH_near              $F3
  $A0EA  E9 B2 90 04                CALL_abs_imm1          $90B2 (calc_support_amount) {native}, $04
  $A0EE  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $A0F1  0A                         LOADL_quick   ; inline operand = 10
  $A0F2  CD                         SWAP
  $A0F3  0B                         LOADL_quick   ; inline operand = 11
  $A0F4  BC                         SUB
  $A0F5  2B                         STORE_quick   ; inline operand = 11
  $A0F6  8D 64                      BYTE_PUSH_imm1         +100
  $A0F8  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $A0FB  B3                         PUSHL
  $A0FC  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A0FF  8F 14                      BYTE_ADD_imm1          +20
  $A101  B3                         PUSHL
  $A102  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$A106  08                         LOADL_quick   ; inline operand = 8
  $A107  D0                         INC
 >$A108  28                         STORE_quick   ; inline operand = 8
  $A109  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A10C  B3                         PUSHL
  $A10D  08                         LOADL_quick   ; inline operand = 8
  $A10E  B4                         POPR
  $A10F  C6                         UCMPLT
  $A110  D7 C6 A0                   JUMPT_abs              $A0C6
  $A113  61                         PUSH_qimm   ; inline operand = 1
  $A114  63                         PUSH_qimm   ; inline operand = 3
  $A115  8D 1F                      BYTE_PUSH_imm1         +31
  $A117  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A11A  B3                         PUSHL
  $A11B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A11E  8F 14                      BYTE_ADD_imm1          +20
  $A120  D3                         BYTE_DEREF
  $A121  B4                         POPR
  $A122  C8                         UCMPGT
  $A123  D8 2A A1                   JUMPF_abs              $A12A
  $A126  40                         LOADL_qimm   ; inline operand = 0
  $A127  D6 2B A1                   JUMP_abs               $A12B
 >$A12A  41                         LOADL_qimm   ; inline operand = 1
 >$A12B  B3                         PUSHL
  $A12C  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A130  D7 3E A1                   JUMPT_abs              $A13E
  $A133  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A136  8F 14                      BYTE_ADD_imm1          +20
  $A138  B3                         PUSHL
  $A139  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A13C  D4                         BYTE_POPSTORE
  $A13D  CF                         RETURN
 >$A13E  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A141  B3                         PUSHL
  $A142  E9 03 A0 02                CALL_abs_imm1          $A003 (mark_selected_acted) {bytecode}, $02
  $A146  37                         PUSH_quick   ; inline operand = 7
  $A147  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A14A  78                         ADD_qimm   ; inline operand = 8
  $A14B  B4                         POPR
  $A14C  B3                         PUSHL
  $A14D  B0                         DEREF
  $A14E  BC                         SUB
  $A14F  B1                         POPSTORE
  $A150  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A153  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A156  B3                         PUSHL
  $A157  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A15A  8F 14                      BYTE_ADD_imm1          +20
  $A15C  D3                         BYTE_DEREF
  $A15D  B4                         POPR
  $A15E  C8                         UCMPGT
  $A15F  D8 77 A1                   JUMPF_abs              $A177
  $A162  8E F2 B8                   PUSH_imm2              $B8F2 (msg_the_value_of_land_is)
  $A165  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A169  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A16C  8F 14                      BYTE_ADD_imm1          +20
  $A16E  D3                         BYTE_DEREF
  $A16F  B3                         PUSHL
  $A170  E9 30 A0 02                CALL_abs_imm1          $A030 (draw_value_cancel) {bytecode}, $02
  $A174  D6 7A A1                   JUMP_abs               $A17A
 >$A177  AC 41 A0                   CALL_abs               $A041 (draw_success_msg) {bytecode}
 >$A17A  4F                         LOADL_qimm   ; inline operand = 15
  $A17B  CD                         SWAP
  $A17C  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A17F  DB                         OR
  $A180  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A183  CF                         RETURN

; ============================================================
; sub $A184   (frame_off=+0, body @ $A189)
; ============================================================
  $A189  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A18C  78                         ADD_qimm   ; inline operand = 8
  $A18D  B0                         DEREF
  $A18E  D7 98 A1                   JUMPT_abs              $A198
  $A191  8D 18                      BYTE_PUSH_imm1         +24
  $A193  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A197  CF                         RETURN
 >$A198  60                         PUSH_qimm   ; inline operand = 0
  $A199  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A19D  D8 A1 A1                   JUMPF_abs              $A1A1
  $A1A0  CF                         RETURN
 >$A1A1  AC 51 A0                   CALL_abs               $A051 (execute_improve_support) {bytecode}
  $A1A4  60                         PUSH_qimm   ; inline operand = 0
  $A1A5  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1A8  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A1AC  CF                         RETURN

; ============================================================
; sub $A1AD   (frame_off=-15, body @ $A1B2)
; ============================================================
  $A1B2  61                         PUSH_qimm   ; inline operand = 1
  $A1B3  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1B6  8E 75 BB                   PUSH_imm2              $BB75
  $A1B9  8E E0 00                   PUSH_imm2              $00E0
  $A1BC  62                         PUSH_qimm   ; inline operand = 2
  $A1BD  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A1C1  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $A1C4  41                         LOADL_qimm   ; inline operand = 1
  $A1C5  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A1C8  8E FF 00                   PUSH_imm2              $00FF
  $A1CB  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A1CE  B3                         PUSHL
  $A1CF  60                         PUSH_qimm   ; inline operand = 0
  $A1D0  61                         PUSH_qimm   ; inline operand = 1
  $A1D1  65                         PUSH_qimm   ; inline operand = 5
  $A1D2  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A1D5  B3                         PUSHL
  $A1D6  60                         PUSH_qimm   ; inline operand = 0
  $A1D7  8E B0 B3                   PUSH_imm2              $B3B0
  $A1DA  8E E0 00                   PUSH_imm2              $00E0
  $A1DD  62                         PUSH_qimm   ; inline operand = 2
  $A1DE  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A1E2  29                         STORE_quick   ; inline operand = 9
  $A1E3  09                         LOADL_quick   ; inline operand = 9
  $A1E4  D7 E8 A1                   JUMPT_abs              $A1E8
  $A1E7  CF                         RETURN
 >$A1E8  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A1EB  78                         ADD_qimm   ; inline operand = 8
  $A1EC  B0                         DEREF
  $A1ED  B3                         PUSHL
  $A1EE  09                         LOADL_quick   ; inline operand = 9
  $A1EF  8B 64                      BYTE_LOADR_imm1        +100
  $A1F1  B5                         MULT
  $A1F2  B3                         PUSHL
  $A1F3  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A1F7  2B                         STORE_quick   ; inline operand = 11
  $A1F8  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A1FB  3B                         PUSH_quick   ; inline operand = 11
  $A1FC  61                         PUSH_qimm   ; inline operand = 1
  $A1FD  AA BE B8                   PUSH_abs               $B8BE
  $A200  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A204  2A                         STORE_quick   ; inline operand = 10
  $A205  0A                         LOADL_quick   ; inline operand = 10
  $A206  8B FF                      BYTE_LOADR_imm1        -1
  $A208  C0                         CMPEQ
  $A209  D8 0D A2                   JUMPF_abs              $A20D
  $A20C  CF                         RETURN
 >$A20D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A210  8F 16                      BYTE_ADD_imm1          +22
  $A212  D3                         BYTE_DEREF
  $A213  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $A216  0A                         LOADL_quick   ; inline operand = 10
  $A217  2B                         STORE_quick   ; inline operand = 11
  $A218  27                         STORE_quick   ; inline operand = 7
  $A219  09                         LOADL_quick   ; inline operand = 9
  $A21A  CD                         SWAP
  $A21B  0A                         LOADL_quick   ; inline operand = 10
  $A21C  B8                         UDIV
  $A21D  2A                         STORE_quick   ; inline operand = 10
  $A21E  40                         LOADL_qimm   ; inline operand = 0
  $A21F  D6 64 A2                   JUMP_abs               $A264
 >$A222  08                         LOADL_quick   ; inline operand = 8
  $A223  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A226  BB                         ADD
  $A227  D3                         BYTE_DEREF
  $A228  D8 62 A2                   JUMPF_abs              $A262
  $A22B  08                         LOADL_quick   ; inline operand = 8
  $A22C  D2                         LSHIFT1
  $A22D  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A230  BB                         ADD
  $A231  B0                         DEREF
  $A232  85 F3                      STORE_near             $F3
  $A234  0A                         LOADL_quick   ; inline operand = 10
  $A235  D2                         LSHIFT1
  $A236  B3                         PUSHL
  $A237  0B                         LOADL_quick   ; inline operand = 11
  $A238  B4                         POPR
  $A239  C6                         UCMPLT
  $A23A  D8 41 A2                   JUMPF_abs              $A241
  $A23D  0B                         LOADL_quick   ; inline operand = 11
  $A23E  D6 42 A2                   JUMP_abs               $A242
 >$A241  0A                         LOADL_quick   ; inline operand = 10
 >$A242  2A                         STORE_quick   ; inline operand = 10
  $A243  3A                         PUSH_quick   ; inline operand = 10
  $A244  87 F3                      PUSH_near              $F3
  $A246  E9 91 90 04                CALL_abs_imm1          $9091 (calc_flood_amount) {native}, $04
  $A24A  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $A24D  0A                         LOADL_quick   ; inline operand = 10
  $A24E  CD                         SWAP
  $A24F  0B                         LOADL_quick   ; inline operand = 11
  $A250  BC                         SUB
  $A251  2B                         STORE_quick   ; inline operand = 11
  $A252  8D 64                      BYTE_PUSH_imm1         +100
  $A254  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $A257  B3                         PUSHL
  $A258  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A25B  8F 16                      BYTE_ADD_imm1          +22
  $A25D  B3                         PUSHL
  $A25E  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$A262  08                         LOADL_quick   ; inline operand = 8
  $A263  D0                         INC
 >$A264  28                         STORE_quick   ; inline operand = 8
  $A265  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A268  B3                         PUSHL
  $A269  08                         LOADL_quick   ; inline operand = 8
  $A26A  B4                         POPR
  $A26B  C6                         UCMPLT
  $A26C  D7 22 A2                   JUMPT_abs              $A222
  $A26F  61                         PUSH_qimm   ; inline operand = 1
  $A270  64                         PUSH_qimm   ; inline operand = 4
  $A271  8D 21                      BYTE_PUSH_imm1         +33
  $A273  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A276  B3                         PUSHL
  $A277  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A27A  8F 16                      BYTE_ADD_imm1          +22
  $A27C  D3                         BYTE_DEREF
  $A27D  B4                         POPR
  $A27E  C8                         UCMPGT
  $A27F  D8 86 A2                   JUMPF_abs              $A286
  $A282  40                         LOADL_qimm   ; inline operand = 0
  $A283  D6 87 A2                   JUMP_abs               $A287
 >$A286  41                         LOADL_qimm   ; inline operand = 1
 >$A287  B3                         PUSHL
  $A288  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A28C  D7 9A A2                   JUMPT_abs              $A29A
  $A28F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A292  8F 16                      BYTE_ADD_imm1          +22
  $A294  B3                         PUSHL
  $A295  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A298  D4                         BYTE_POPSTORE
  $A299  CF                         RETURN
 >$A29A  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A29D  B3                         PUSHL
  $A29E  E9 03 A0 02                CALL_abs_imm1          $A003 (mark_selected_acted) {bytecode}, $02
  $A2A2  37                         PUSH_quick   ; inline operand = 7
  $A2A3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A2A6  78                         ADD_qimm   ; inline operand = 8
  $A2A7  B4                         POPR
  $A2A8  B3                         PUSHL
  $A2A9  B0                         DEREF
  $A2AA  BC                         SUB
  $A2AB  B1                         POPSTORE
  $A2AC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A2AF  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A2B2  B3                         PUSHL
  $A2B3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A2B6  8F 16                      BYTE_ADD_imm1          +22
  $A2B8  D3                         BYTE_DEREF
  $A2B9  B4                         POPR
  $A2BA  C8                         UCMPGT
  $A2BB  D8 D3 A2                   JUMPF_abs              $A2D3
  $A2BE  8E 07 B9                   PUSH_imm2              $B907 (msg_flood_control)
  $A2C1  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A2C5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A2C8  8F 16                      BYTE_ADD_imm1          +22
  $A2CA  D3                         BYTE_DEREF
  $A2CB  B3                         PUSHL
  $A2CC  E9 30 A0 02                CALL_abs_imm1          $A030 (draw_value_cancel) {bytecode}, $02
  $A2D0  D6 D6 A2                   JUMP_abs               $A2D6
 >$A2D3  AC 41 A0                   CALL_abs               $A041 (draw_success_msg) {bytecode}
 >$A2D6  4F                         LOADL_qimm   ; inline operand = 15
  $A2D7  CD                         SWAP
  $A2D8  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A2DB  DB                         OR
  $A2DC  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A2DF  CF                         RETURN

; ============================================================
; sub $A2E0   (frame_off=+0, body @ $A2E5)
; ============================================================
  $A2E5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A2E8  78                         ADD_qimm   ; inline operand = 8
  $A2E9  B0                         DEREF
  $A2EA  D7 F4 A2                   JUMPT_abs              $A2F4
  $A2ED  8D 18                      BYTE_PUSH_imm1         +24
  $A2EF  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A2F3  CF                         RETURN
 >$A2F4  60                         PUSH_qimm   ; inline operand = 0
  $A2F5  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A2F9  D8 FD A2                   JUMPF_abs              $A2FD
  $A2FC  CF                         RETURN
 >$A2FD  AC AD A1                   CALL_abs               $A1AD (execute_flood_control) {bytecode}
  $A300  60                         PUSH_qimm   ; inline operand = 0
  $A301  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A304  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A308  CF                         RETURN

; ============================================================
; sub $A309   (frame_off=-3, body @ $A30E)
; ============================================================
  $A30E  89 80                      BYTE_LOADL_imm1        -128
  $A310  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A313  8D 16                      BYTE_PUSH_imm1         +22
  $A315  60                         PUSH_qimm   ; inline operand = 0
  $A316  60                         PUSH_qimm   ; inline operand = 0
  $A317  A0 0B 00                   BYTE_LOADL_far         $000B
  $A31A  B3                         PUSHL
  $A31B  61                         PUSH_qimm   ; inline operand = 1
  $A31C  8E 56 B3                   PUSH_imm2              $B356
  $A31F  8E E0 00                   PUSH_imm2              $00E0
  $A322  62                         PUSH_qimm   ; inline operand = 2
  $A323  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A327  85 FD                      STORE_near             $FD
  $A329  81 FD                      LOADL_near             $FD
  $A32B  D8 8A A3                   JUMPF_abs              $A38A
  $A32E  81 FD                      LOADL_near             $FD
  $A330  74                         ADD_qimm   ; inline operand = 4
  $A331  D3                         BYTE_DEREF
  $A332  D0                         INC
  $A333  B3                         PUSHL
  $A334  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A337  74                         ADD_qimm   ; inline operand = 4
  $A338  B0                         DEREF
  $A339  74                         ADD_qimm   ; inline operand = 4
  $A33A  D3                         BYTE_DEREF
  $A33B  B4                         POPR
  $A33C  C8                         UCMPGT
  $A33D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A340  60                         PUSH_qimm   ; inline operand = 0
  $A341  65                         PUSH_qimm   ; inline operand = 5
  $A342  8D 23                      BYTE_PUSH_imm1         +35
  $A344  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A347  D8 4E A3                   JUMPF_abs              $A34E
  $A34A  40                         LOADL_qimm   ; inline operand = 0
  $A34B  D6 4F A3                   JUMP_abs               $A34F
 >$A34E  41                         LOADL_qimm   ; inline operand = 1
 >$A34F  B3                         PUSHL
  $A350  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A354  D7 58 A3                   JUMPT_abs              $A358
  $A357  CF                         RETURN
 >$A358  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A35B  72                         ADD_qimm   ; inline operand = 2
  $A35C  B0                         DEREF
  $A35D  B3                         PUSHL
  $A35E  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A362  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A365  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A368  D8 87 A3                   JUMPF_abs              $A387
  $A36B  81 FD                      LOADL_near             $FD
  $A36D  74                         ADD_qimm   ; inline operand = 4
  $A36E  B3                         PUSHL
  $A36F  D3                         BYTE_DEREF
  $A370  D0                         INC
  $A371  D4                         BYTE_POPSTORE
  $A372  60                         PUSH_qimm   ; inline operand = 0
  $A373  87 FD                      PUSH_near              $FD
  $A375  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A379  B3                         PUSHL
  $A37A  8E 15 B9                   PUSH_imm2              $B915 (msg_s_intellect_has_risen)
  $A37D  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A381  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A384  D6 8A A3                   JUMP_abs               $A38A
 >$A387  AC 41 A0                   CALL_abs               $A041 (draw_success_msg) {bytecode}
 >$A38A  CF                         RETURN

; ============================================================
; sub $A38B   (frame_off=+0, body @ $A390)
; ============================================================
  $A390  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A393  8D 64                      BYTE_PUSH_imm1         +100
  $A395  A0 0D 00                   BYTE_LOADL_far         $000D
  $A398  B3                         PUSHL
  $A399  0C                         LOADL_quick   ; inline operand = 12
  $A39A  78                         ADD_qimm   ; inline operand = 8
  $A39B  B3                         PUSHL
  $A39C  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $A3A0  A0 0D 00                   BYTE_LOADL_far         $000D
  $A3A3  50                         LOADR_qimm   ; inline operand = 0
  $A3A4  C8                         UCMPGT
  $A3A5  D8 C1 A3                   JUMPF_abs              $A3C1
  $A3A8  60                         PUSH_qimm   ; inline operand = 0
  $A3A9  3C                         PUSH_quick   ; inline operand = 12
  $A3AA  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3AE  B3                         PUSHL
  $A3AF  8E 2E B9                   PUSH_imm2              $B92E (msg_s_loyalty)
  $A3B2  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A3B6  0C                         LOADL_quick   ; inline operand = 12
  $A3B7  78                         ADD_qimm   ; inline operand = 8
  $A3B8  D3                         BYTE_DEREF
  $A3B9  B3                         PUSHL
  $A3BA  E9 30 A0 02                CALL_abs_imm1          $A030 (draw_value_cancel) {bytecode}, $02
  $A3BE  D6 D2 A3                   JUMP_abs               $A3D2
 >$A3C1  60                         PUSH_qimm   ; inline operand = 0
  $A3C2  3C                         PUSH_quick   ; inline operand = 12
  $A3C3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3C7  B3                         PUSHL
  $A3C8  8E 3B B9                   PUSH_imm2              $B93B (msg_s_loyalty_did_not_change)
  $A3CB  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A3CF  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$A3D2  4F                         LOADL_qimm   ; inline operand = 15
  $A3D3  CD                         SWAP
  $A3D4  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A3D7  DB                         OR
  $A3D8  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A3DB  CF                         RETURN

; ============================================================
; sub $A3DC   (frame_off=-3, body @ $A3E1)
; ============================================================
  $A3E1  89 80                      BYTE_LOADL_imm1        -128
  $A3E3  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A3E6  8D 17                      BYTE_PUSH_imm1         +23
  $A3E8  60                         PUSH_qimm   ; inline operand = 0
  $A3E9  60                         PUSH_qimm   ; inline operand = 0
  $A3EA  A0 0B 00                   BYTE_LOADL_far         $000B
  $A3ED  B3                         PUSHL
  $A3EE  65                         PUSH_qimm   ; inline operand = 5
  $A3EF  8E 56 B3                   PUSH_imm2              $B356
  $A3F2  8E E0 00                   PUSH_imm2              $00E0
  $A3F5  62                         PUSH_qimm   ; inline operand = 2
  $A3F6  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A3FA  2B                         STORE_quick   ; inline operand = 11
  $A3FB  0B                         LOADL_quick   ; inline operand = 11
  $A3FC  D8 3E A4                   JUMPF_abs              $A43E
  $A3FF  60                         PUSH_qimm   ; inline operand = 0
  $A400  3B                         PUSH_quick   ; inline operand = 11
  $A401  E9 15 90 04                CALL_abs_imm1          $9015 (calc_develop_effect) {native}, $04
  $A405  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A408  61                         PUSH_qimm   ; inline operand = 1
  $A409  66                         PUSH_qimm   ; inline operand = 6
  $A40A  8D 25                      BYTE_PUSH_imm1         +37
  $A40C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A40F  50                         LOADR_qimm   ; inline operand = 0
  $A410  C8                         UCMPGT
  $A411  D8 18 A4                   JUMPF_abs              $A418
  $A414  40                         LOADL_qimm   ; inline operand = 0
  $A415  D6 19 A4                   JUMP_abs               $A419
 >$A418  41                         LOADL_qimm   ; inline operand = 1
 >$A419  B3                         PUSHL
  $A41A  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A41E  D7 22 A4                   JUMPT_abs              $A422
  $A421  CF                         RETURN
 >$A422  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A425  72                         ADD_qimm   ; inline operand = 2
  $A426  B0                         DEREF
  $A427  B3                         PUSHL
  $A428  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A42C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A42F  8F 17                      BYTE_ADD_imm1          +23
  $A431  B3                         PUSHL
  $A432  D3                         BYTE_DEREF
  $A433  D1                         DEC
  $A434  D4                         BYTE_POPSTORE
  $A435  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A438  B3                         PUSHL
  $A439  3B                         PUSH_quick   ; inline operand = 11
  $A43A  E9 8B A3 04                CALL_abs_imm1          $A38B (apply_train_result) {bytecode}, $04
 >$A43E  CF                         RETURN

; ============================================================
; sub $A43F   (frame_off=-5, body @ $A444)
; ============================================================
  $A444  89 80                      BYTE_LOADL_imm1        -128
  $A446  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A449  8D 18                      BYTE_PUSH_imm1         +24
  $A44B  60                         PUSH_qimm   ; inline operand = 0
  $A44C  60                         PUSH_qimm   ; inline operand = 0
  $A44D  A0 0B 00                   BYTE_LOADL_far         $000B
  $A450  B3                         PUSHL
  $A451  65                         PUSH_qimm   ; inline operand = 5
  $A452  8E 56 B3                   PUSH_imm2              $B356
  $A455  8E E0 00                   PUSH_imm2              $00E0
  $A458  62                         PUSH_qimm   ; inline operand = 2
  $A459  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A45D  2A                         STORE_quick   ; inline operand = 10
  $A45E  0A                         LOADL_quick   ; inline operand = 10
  $A45F  D8 C2 A4                   JUMPF_abs              $A4C2
  $A462  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A465  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A468  78                         ADD_qimm   ; inline operand = 8
  $A469  B0                         DEREF
  $A46A  B3                         PUSHL
  $A46B  8D 64                      BYTE_PUSH_imm1         +100
  $A46D  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A471  B3                         PUSHL
  $A472  61                         PUSH_qimm   ; inline operand = 1
  $A473  8E 57 B9                   PUSH_imm2              $B957 (msg_give_how_much_gold)
  $A476  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A47A  2B                         STORE_quick   ; inline operand = 11
  $A47B  0B                         LOADL_quick   ; inline operand = 11
  $A47C  8B FF                      BYTE_LOADR_imm1        -1
  $A47E  C1                         CMPNE
  $A47F  D8 C2 A4                   JUMPF_abs              $A4C2
  $A482  3B                         PUSH_quick   ; inline operand = 11
  $A483  3A                         PUSH_quick   ; inline operand = 10
  $A484  E9 15 90 04                CALL_abs_imm1          $9015 (calc_develop_effect) {native}, $04
  $A488  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A48B  61                         PUSH_qimm   ; inline operand = 1
  $A48C  67                         PUSH_qimm   ; inline operand = 7
  $A48D  8D 25                      BYTE_PUSH_imm1         +37
  $A48F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A492  50                         LOADR_qimm   ; inline operand = 0
  $A493  C8                         UCMPGT
  $A494  D8 9B A4                   JUMPF_abs              $A49B
  $A497  40                         LOADL_qimm   ; inline operand = 0
  $A498  D6 9C A4                   JUMP_abs               $A49C
 >$A49B  41                         LOADL_qimm   ; inline operand = 1
 >$A49C  B3                         PUSHL
  $A49D  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A4A1  D7 A5 A4                   JUMPT_abs              $A4A5
  $A4A4  CF                         RETURN
 >$A4A5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4A8  72                         ADD_qimm   ; inline operand = 2
  $A4A9  B0                         DEREF
  $A4AA  B3                         PUSHL
  $A4AB  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A4AF  3B                         PUSH_quick   ; inline operand = 11
  $A4B0  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4B3  78                         ADD_qimm   ; inline operand = 8
  $A4B4  B4                         POPR
  $A4B5  B3                         PUSHL
  $A4B6  B0                         DEREF
  $A4B7  BC                         SUB
  $A4B8  B1                         POPSTORE
  $A4B9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A4BC  B3                         PUSHL
  $A4BD  3A                         PUSH_quick   ; inline operand = 10
  $A4BE  E9 8B A3 04                CALL_abs_imm1          $A38B (apply_train_result) {bytecode}, $04
 >$A4C2  CF                         RETURN

; ============================================================
; sub $A4C3   (frame_off=-2, body @ $A4C8)
; ============================================================
 >$A4C8  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A4CB  61                         PUSH_qimm   ; inline operand = 1
  $A4CC  62                         PUSH_qimm   ; inline operand = 2
  $A4CD  61                         PUSH_qimm   ; inline operand = 1
  $A4CE  68                         PUSH_qimm   ; inline operand = 8
  $A4CF  8D 16                      BYTE_PUSH_imm1         +22
  $A4D1  67                         PUSH_qimm   ; inline operand = 7
  $A4D2  63                         PUSH_qimm   ; inline operand = 3
  $A4D3  8E 6C B9                   PUSH_imm2              $B96C (msg_1_gold_3_writings_2)
  $A4D6  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A4DA  2B                         STORE_quick   ; inline operand = 11
  $A4DB  0B                         LOADL_quick   ; inline operand = 11
  $A4DC  D5 01 00 05 00 2B A5 ED A4 2B A5 F1 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 65535=>$A4ED 0=>$A52B 1=>$A4F1 2=>$A522 3=>$A501 default=>$A52B
 >$A4ED  8A FF 00                   LOADL_imm2             $00FF
  $A4F0  CF                         RETURN
 >$A4F1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4F4  78                         ADD_qimm   ; inline operand = 8
  $A4F5  B0                         DEREF
  $A4F6  D7 2B A5                   JUMPT_abs              $A52B
  $A4F9  62                         PUSH_qimm   ; inline operand = 2
  $A4FA  D6 1B A5                   JUMP_abs               $A51B
 >$A4FD  6E                         PUSH_qimm   ; inline operand = 14
  $A4FE  D6 1B A5                   JUMP_abs               $A51B
 >$A501  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A504  74                         ADD_qimm   ; inline operand = 4
  $A505  B0                         DEREF
  $A506  D8 19 A5                   JUMPF_abs              $A519
  $A509  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A50C  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A50F  74                         ADD_qimm   ; inline operand = 4
  $A510  B0                         DEREF
  $A511  B3                         PUSHL
  $A512  E9 6A D5 04                CALL_abs_imm1          $D56A (list_contains) {bytecode}, $04
  $A516  D7 2B A5                   JUMPT_abs              $A52B
 >$A519  8D 19                      BYTE_PUSH_imm1         +25
 >$A51B  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A51F  D6 C8 A4                   JUMP_abs               $A4C8
 >$A522  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A525  8F 17                      BYTE_ADD_imm1          +23
  $A527  D3                         BYTE_DEREF
  $A528  D8 FD A4                   JUMPF_abs              $A4FD
 >$A52B  0B                         LOADL_quick   ; inline operand = 11
  $A52C  CF                         RETURN

; ============================================================
; sub $A52D   (frame_off=-3, body @ $A532)
; ============================================================
  $A532  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A535  72                         ADD_qimm   ; inline operand = 2
  $A536  B0                         DEREF
  $A537  B3                         PUSHL
  $A538  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $A53C  D7 45 A5                   JUMPT_abs              $A545
  $A53F  61                         PUSH_qimm   ; inline operand = 1
  $A540  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A544  CF                         RETURN
 >$A545  65                         PUSH_qimm   ; inline operand = 5
  $A546  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A549  8E 75 BB                   PUSH_imm2              $BB75
  $A54C  8E E0 00                   PUSH_imm2              $00E0
  $A54F  62                         PUSH_qimm   ; inline operand = 2
  $A550  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A554  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A557  D7 61 A5                   JUMPT_abs              $A561
  $A55A  8D 16                      BYTE_PUSH_imm1         +22
  $A55C  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A560  CF                         RETURN
 >$A561  AC C3 A4                   CALL_abs               $A4C3 (prompt_train_type) {bytecode}
  $A564  D9 04 00 01 00 79 A5 02 00 8A A5 03 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 1=>$A579 2=>$A58A 3=>$A595 255=>$A581 default=>$A581
 >$A579  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A57C  B3                         PUSHL
  $A57D  E9 3F A4 02                CALL_abs_imm1          $A43F (officer_train_skill_paid) {bytecode}, $02
 >$A581  60                         PUSH_qimm   ; inline operand = 0
  $A582  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A585  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A589  CF                         RETURN
 >$A58A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A58D  B3                         PUSHL
  $A58E  E9 DC A3 02                CALL_abs_imm1          $A3DC (officer_train_skill_free) {bytecode}, $02
  $A592  D6 81 A5                   JUMP_abs               $A581
 >$A595  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A598  B3                         PUSHL
  $A599  E9 09 A3 02                CALL_abs_imm1          $A309 (officer_train_weapons) {bytecode}, $02
  $A59D  D6 81 A5                   JUMP_abs               $A581

; ============================================================
; sub $A5A0   (frame_off=-15, body @ $A5A5)
; ============================================================
  $A5A5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A5A8  7A                         ADD_qimm   ; inline operand = 10
  $A5A9  B0                         DEREF
  $A5AA  D7 B4 A5                   JUMPT_abs              $A5B4
  $A5AD  8D 1A                      BYTE_PUSH_imm1         +26
  $A5AF  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A5B3  CF                         RETURN
 >$A5B4  60                         PUSH_qimm   ; inline operand = 0
  $A5B5  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A5B9  D8 BD A5                   JUMPF_abs              $A5BD
  $A5BC  CF                         RETURN
 >$A5BD  61                         PUSH_qimm   ; inline operand = 1
  $A5BE  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A5C1  8E 75 BB                   PUSH_imm2              $BB75
  $A5C4  8E E0 00                   PUSH_imm2              $00E0
  $A5C7  62                         PUSH_qimm   ; inline operand = 2
  $A5C8  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A5CC  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $A5CF  41                         LOADL_qimm   ; inline operand = 1
  $A5D0  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A5D3  8E FF 00                   PUSH_imm2              $00FF
  $A5D6  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A5D9  B3                         PUSHL
  $A5DA  60                         PUSH_qimm   ; inline operand = 0
  $A5DB  63                         PUSH_qimm   ; inline operand = 3
  $A5DC  66                         PUSH_qimm   ; inline operand = 6
  $A5DD  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A5E0  B3                         PUSHL
  $A5E1  60                         PUSH_qimm   ; inline operand = 0
  $A5E2  8E B0 B3                   PUSH_imm2              $B3B0
  $A5E5  8E E0 00                   PUSH_imm2              $00E0
  $A5E8  62                         PUSH_qimm   ; inline operand = 2
  $A5E9  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A5ED  28                         STORE_quick   ; inline operand = 8
  $A5EE  08                         LOADL_quick   ; inline operand = 8
  $A5EF  D7 F3 A5                   JUMPT_abs              $A5F3
  $A5F2  CF                         RETURN
 >$A5F3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A5F6  7A                         ADD_qimm   ; inline operand = 10
  $A5F7  B0                         DEREF
  $A5F8  B3                         PUSHL
  $A5F9  08                         LOADL_quick   ; inline operand = 8
  $A5FA  8B 64                      BYTE_LOADR_imm1        +100
  $A5FC  B5                         MULT
  $A5FD  B3                         PUSHL
  $A5FE  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A602  2A                         STORE_quick   ; inline operand = 10
  $A603  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A606  3A                         PUSH_quick   ; inline operand = 10
  $A607  61                         PUSH_qimm   ; inline operand = 1
  $A608  8E 96 B9                   PUSH_imm2              $B996 (msg_give_how_much_rice)
  $A60B  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A60F  29                         STORE_quick   ; inline operand = 9
  $A610  09                         LOADL_quick   ; inline operand = 9
  $A611  8B FF                      BYTE_LOADR_imm1        -1
  $A613  C0                         CMPEQ
  $A614  D8 18 A6                   JUMPF_abs              $A618
  $A617  CF                         RETURN
 >$A618  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A61B  8F 15                      BYTE_ADD_imm1          +21
  $A61D  D3                         BYTE_DEREF
  $A61E  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $A621  09                         LOADL_quick   ; inline operand = 9
  $A622  2A                         STORE_quick   ; inline operand = 10
  $A623  26                         STORE_quick   ; inline operand = 6
  $A624  08                         LOADL_quick   ; inline operand = 8
  $A625  CD                         SWAP
  $A626  09                         LOADL_quick   ; inline operand = 9
  $A627  B8                         UDIV
  $A628  29                         STORE_quick   ; inline operand = 9
  $A629  40                         LOADL_qimm   ; inline operand = 0
  $A62A  D6 74 A6                   JUMP_abs               $A674
 >$A62D  07                         LOADL_quick   ; inline operand = 7
  $A62E  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A631  BB                         ADD
  $A632  D3                         BYTE_DEREF
  $A633  D8 72 A6                   JUMPF_abs              $A672
  $A636  07                         LOADL_quick   ; inline operand = 7
  $A637  D2                         LSHIFT1
  $A638  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A63B  BB                         ADD
  $A63C  B0                         DEREF
  $A63D  2B                         STORE_quick   ; inline operand = 11
  $A63E  09                         LOADL_quick   ; inline operand = 9
  $A63F  D2                         LSHIFT1
  $A640  B3                         PUSHL
  $A641  0A                         LOADL_quick   ; inline operand = 10
  $A642  B4                         POPR
  $A643  C6                         UCMPLT
  $A644  D8 4B A6                   JUMPF_abs              $A64B
  $A647  0A                         LOADL_quick   ; inline operand = 10
  $A648  D6 4C A6                   JUMP_abs               $A64C
 >$A64B  09                         LOADL_quick   ; inline operand = 9
 >$A64C  29                         STORE_quick   ; inline operand = 9
  $A64D  39                         PUSH_quick   ; inline operand = 9
  $A64E  3B                         PUSH_quick   ; inline operand = 11
  $A64F  8E 6E B4                   PUSH_imm2              $B46E
  $A652  8E E3 00                   PUSH_imm2              $00E3
  $A655  62                         PUSH_qimm   ; inline operand = 2
  $A656  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A65A  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $A65D  09                         LOADL_quick   ; inline operand = 9
  $A65E  CD                         SWAP
  $A65F  0A                         LOADL_quick   ; inline operand = 10
  $A660  BC                         SUB
  $A661  2A                         STORE_quick   ; inline operand = 10
  $A662  8D 64                      BYTE_PUSH_imm1         +100
  $A664  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $A667  B3                         PUSHL
  $A668  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A66B  8F 15                      BYTE_ADD_imm1          +21
  $A66D  B3                         PUSHL
  $A66E  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$A672  07                         LOADL_quick   ; inline operand = 7
  $A673  D0                         INC
 >$A674  27                         STORE_quick   ; inline operand = 7
  $A675  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A678  B3                         PUSHL
  $A679  07                         LOADL_quick   ; inline operand = 7
  $A67A  B4                         POPR
  $A67B  C6                         UCMPLT
  $A67C  D7 2D A6                   JUMPT_abs              $A62D
  $A67F  61                         PUSH_qimm   ; inline operand = 1
  $A680  68                         PUSH_qimm   ; inline operand = 8
  $A681  8D 27                      BYTE_PUSH_imm1         +39
  $A683  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A686  B3                         PUSHL
  $A687  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A68A  8F 15                      BYTE_ADD_imm1          +21
  $A68C  D3                         BYTE_DEREF
  $A68D  B4                         POPR
  $A68E  C8                         UCMPGT
  $A68F  D8 96 A6                   JUMPF_abs              $A696
  $A692  40                         LOADL_qimm   ; inline operand = 0
  $A693  D6 97 A6                   JUMP_abs               $A697
 >$A696  41                         LOADL_qimm   ; inline operand = 1
 >$A697  B3                         PUSHL
  $A698  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A69C  D7 AA A6                   JUMPT_abs              $A6AA
  $A69F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6A2  8F 15                      BYTE_ADD_imm1          +21
  $A6A4  B3                         PUSHL
  $A6A5  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A6A8  D4                         BYTE_POPSTORE
  $A6A9  CF                         RETURN
 >$A6AA  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A6AD  B3                         PUSHL
  $A6AE  E9 03 A0 02                CALL_abs_imm1          $A003 (mark_selected_acted) {bytecode}, $02
  $A6B2  36                         PUSH_quick   ; inline operand = 6
  $A6B3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6B6  7A                         ADD_qimm   ; inline operand = 10
  $A6B7  B4                         POPR
  $A6B8  B3                         PUSHL
  $A6B9  B0                         DEREF
  $A6BA  BC                         SUB
  $A6BB  B1                         POPSTORE
  $A6BC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A6BF  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A6C2  B3                         PUSHL
  $A6C3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6C6  8F 15                      BYTE_ADD_imm1          +21
  $A6C8  D3                         BYTE_DEREF
  $A6C9  B4                         POPR
  $A6CA  C8                         UCMPGT
  $A6CB  D8 E3 A6                   JUMPF_abs              $A6E3
  $A6CE  8E AB B9                   PUSH_imm2              $B9AB (msg_people_s_loyalty)
  $A6D1  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A6D5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6D8  8F 15                      BYTE_ADD_imm1          +21
  $A6DA  D3                         BYTE_DEREF
  $A6DB  B3                         PUSHL
  $A6DC  E9 30 A0 02                CALL_abs_imm1          $A030 (draw_value_cancel) {bytecode}, $02
  $A6E0  D6 ED A6                   JUMP_abs               $A6ED
 >$A6E3  8E BC B9                   PUSH_imm2              $B9BC (msg_people_s_loyalty_did_not)
  $A6E6  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A6EA  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$A6ED  4F                         LOADL_qimm   ; inline operand = 15
  $A6EE  CD                         SWAP
  $A6EF  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A6F2  DB                         OR
  $A6F3  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A6F6  60                         PUSH_qimm   ; inline operand = 0
  $A6F7  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A6FA  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A6FE  CF                         RETURN

; ============================================================
; sub $A6FF   (frame_off=-5, body @ $A704)
; ============================================================
  $A704  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A707  8E DC B9                   PUSH_imm2              $B9DC (msg_impose_special_tax)
  $A70A  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A70E  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A711  D8 E2 A7                   JUMPF_abs              $A7E2
  $A714  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A717  72                         ADD_qimm   ; inline operand = 2
  $A718  B0                         DEREF
  $A719  B3                         PUSHL
  $A71A  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A71E  67                         PUSH_qimm   ; inline operand = 7
  $A71F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A722  7C                         ADD_qimm   ; inline operand = 12
  $A723  B0                         DEREF
  $A724  B3                         PUSHL
  $A725  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $A729  5A                         LOADR_qimm   ; inline operand = 10
  $A72A  B8                         UDIV
  $A72B  B3                         PUSHL
  $A72C  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A730  B3                         PUSHL
  $A731  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A734  8F 15                      BYTE_ADD_imm1          +21
  $A736  D3                         BYTE_DEREF
  $A737  B3                         PUSHL
  $A738  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A73B  76                         ADD_qimm   ; inline operand = 6
  $A73C  D3                         BYTE_DEREF
  $A73D  B4                         POPR
  $A73E  BB                         ADD
  $A73F  B4                         POPR
  $A740  BB                         ADD
  $A741  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A744  8E C8 00                   PUSH_imm2              $00C8
  $A747  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A74A  B3                         PUSHL
  $A74B  8E 85 03                   PUSH_imm2              $0385
  $A74E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A752  8F 64                      BYTE_ADD_imm1          +100
  $A754  B3                         PUSHL
  $A755  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $A759  85 FD                      STORE_near             $FD
  $A75B  8E 30 75                   PUSH_imm2              $7530
  $A75E  87 FD                      PUSH_near              $FD
  $A760  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A763  78                         ADD_qimm   ; inline operand = 8
  $A764  B3                         PUSHL
  $A765  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $A769  8E C8 00                   PUSH_imm2              $00C8
  $A76C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A76F  B3                         PUSHL
  $A770  8E C3 01                   PUSH_imm2              $01C3
  $A773  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A777  8F 32                      BYTE_ADD_imm1          +50
  $A779  B3                         PUSHL
  $A77A  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $A77E  85 FB                      STORE_near             $FB
  $A780  87 FB                      PUSH_near              $FB
  $A782  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A785  7A                         ADD_qimm   ; inline operand = 10
  $A786  B4                         POPR
  $A787  B3                         PUSHL
  $A788  B0                         DEREF
  $A789  BB                         ADD
  $A78A  B1                         POPSTORE
  $A78B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A78E  7A                         ADD_qimm   ; inline operand = 10
  $A78F  B0                         DEREF
  $A790  8C 30 75                   LOADR_imm2             $7530
  $A793  C8                         UCMPGT
  $A794  D8 A0 A7                   JUMPF_abs              $A7A0
  $A797  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A79A  7A                         ADD_qimm   ; inline operand = 10
  $A79B  B3                         PUSHL
  $A79C  8A 30 75                   LOADL_imm2             $7530
  $A79F  B1                         POPSTORE
 >$A7A0  6A                         PUSH_qimm   ; inline operand = 10
  $A7A1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A7A4  8F 15                      BYTE_ADD_imm1          +21
  $A7A6  B3                         PUSHL
  $A7A7  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $A7AB  65                         PUSH_qimm   ; inline operand = 5
  $A7AC  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A7AF  76                         ADD_qimm   ; inline operand = 6
  $A7B0  B3                         PUSHL
  $A7B1  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $A7B5  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A7B8  87 FB                      PUSH_near              $FB
  $A7BA  87 FD                      PUSH_near              $FD
  $A7BC  8E F0 B9                   PUSH_imm2              $B9F0 (msg_we_collected_gold_and_rice)
  $A7BF  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $A7C3  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A7C6  64                         PUSH_qimm   ; inline operand = 4
  $A7C7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A7CA  8F 11                      BYTE_ADD_imm1          +17
  $A7CC  B4                         POPR
  $A7CD  B3                         PUSHL
  $A7CE  D3                         BYTE_DEREF
  $A7CF  DB                         OR
  $A7D0  D4                         BYTE_POPSTORE
  $A7D1  4F                         LOADL_qimm   ; inline operand = 15
  $A7D2  CD                         SWAP
  $A7D3  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A7D6  DB                         OR
  $A7D7  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A7DA  60                         PUSH_qimm   ; inline operand = 0
  $A7DB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A7DE  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
 >$A7E2  CF                         RETURN

; ============================================================
; sub $A7E3   (frame_off=+0, body @ $A7E8)
; ============================================================
  $A7E8  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $A7EB  53                         LOADR_qimm   ; inline operand = 3
  $A7EC  B8                         UDIV
  $A7ED  52                         LOADR_qimm   ; inline operand = 2
  $A7EE  C0                         CMPEQ
  $A7EF  D8 F9 A7                   JUMPF_abs              $A7F9
  $A7F2  8D 1B                      BYTE_PUSH_imm1         +27
  $A7F4  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A7F8  CF                         RETURN
 >$A7F9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A7FC  8F 11                      BYTE_ADD_imm1          +17
  $A7FE  D3                         BYTE_DEREF
  $A7FF  54                         LOADR_qimm   ; inline operand = 4
  $A800  DA                         AND
  $A801  D8 0B A8                   JUMPF_abs              $A80B
  $A804  8D 1C                      BYTE_PUSH_imm1         +28
  $A806  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A80A  CF                         RETURN
 >$A80B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A80E  72                         ADD_qimm   ; inline operand = 2
  $A80F  B0                         DEREF
  $A810  B3                         PUSHL
  $A811  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $A815  D7 1E A8                   JUMPT_abs              $A81E
  $A818  61                         PUSH_qimm   ; inline operand = 1
  $A819  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A81D  CF                         RETURN
 >$A81E  AC FF A6                   CALL_abs               $A6FF (execute_build_levee) {bytecode}
  $A821  CF                         RETURN

; ============================================================
; sub $A822   (frame_off=-2, body @ $A827)
; ============================================================
  $A827  0C                         LOADL_quick   ; inline operand = 12
  $A828  7E                         ADD_qimm   ; inline operand = 14
  $A829  B0                         DEREF
  $A82A  8C 10 27                   LOADR_imm2             $2710
  $A82D  C0                         CMPEQ
  $A82E  D8 38 A8                   JUMPF_abs              $A838
  $A831  8D 1D                      BYTE_PUSH_imm1         +29
  $A833  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A837  CF                         RETURN
 >$A838  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A83B  78                         ADD_qimm   ; inline operand = 8
  $A83C  B0                         DEREF
  $A83D  D7 46 A8                   JUMPT_abs              $A846
  $A840  62                         PUSH_qimm   ; inline operand = 2
  $A841  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A845  CF                         RETURN
 >$A846  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A849  0C                         LOADL_quick   ; inline operand = 12
  $A84A  7E                         ADD_qimm   ; inline operand = 14
  $A84B  B0                         DEREF
  $A84C  8B 64                      BYTE_LOADR_imm1        +100
  $A84E  B8                         UDIV
  $A84F  B3                         PUSHL
  $A850  89 64                      BYTE_LOADL_imm1        +100
  $A852  B4                         POPR
  $A853  BC                         SUB
  $A854  B3                         PUSHL
  $A855  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A858  78                         ADD_qimm   ; inline operand = 8
  $A859  B0                         DEREF
  $A85A  B3                         PUSHL
  $A85B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A85F  B3                         PUSHL
  $A860  61                         PUSH_qimm   ; inline operand = 1
  $A861  8E 11 BA                   PUSH_imm2              $BA11 (msg_buy_how_many_100s_of)
  $A864  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A868  2B                         STORE_quick   ; inline operand = 11
  $A869  0B                         LOADL_quick   ; inline operand = 11
  $A86A  8B FF                      BYTE_LOADR_imm1        -1
  $A86C  C0                         CMPEQ
  $A86D  D8 71 A8                   JUMPF_abs              $A871
  $A870  CF                         RETURN
 >$A871  3C                         PUSH_quick   ; inline operand = 12
  $A872  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A876  3B                         PUSH_quick   ; inline operand = 11
  $A877  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A87A  78                         ADD_qimm   ; inline operand = 8
  $A87B  B4                         POPR
  $A87C  B3                         PUSHL
  $A87D  B0                         DEREF
  $A87E  BC                         SUB
  $A87F  B1                         POPSTORE
  $A880  8E 10 27                   PUSH_imm2              $2710
  $A883  0B                         LOADL_quick   ; inline operand = 11
  $A884  8B 64                      BYTE_LOADR_imm1        +100
  $A886  B5                         MULT
  $A887  B3                         PUSHL
  $A888  0C                         LOADL_quick   ; inline operand = 12
  $A889  7E                         ADD_qimm   ; inline operand = 14
  $A88A  B3                         PUSHL
  $A88B  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $A88F  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A892  3C                         PUSH_quick   ; inline operand = 12
  $A893  E9 71 C3 02                CALL_abs_imm1          $C371 (calc_loyalty_pct_div) {bytecode}, $02
  $A897  B3                         PUSHL
  $A898  0C                         LOADL_quick   ; inline operand = 12
  $A899  7E                         ADD_qimm   ; inline operand = 14
  $A89A  B0                         DEREF
  $A89B  8B 64                      BYTE_LOADR_imm1        +100
  $A89D  B8                         UDIV
  $A89E  B3                         PUSHL
  $A89F  60                         PUSH_qimm   ; inline operand = 0
  $A8A0  3C                         PUSH_quick   ; inline operand = 12
  $A8A1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A8A5  B3                         PUSHL
  $A8A6  8E 30 BA                   PUSH_imm2              $BA30 (msg_s_weapons_now_and_arms)
  $A8A9  E9 9D C6 08                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $08
  $A8AD  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A8B0  4F                         LOADL_qimm   ; inline operand = 15
  $A8B1  CD                         SWAP
  $A8B2  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A8B5  DB                         OR
  $A8B6  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A8B9  CF                         RETURN

; ============================================================
; sub $A8BA   (frame_off=-3, body @ $A8BF)
; ============================================================
  $A8BF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A8C2  78                         ADD_qimm   ; inline operand = 8
  $A8C3  B0                         DEREF
  $A8C4  8B 64                      BYTE_LOADR_imm1        +100
  $A8C6  B8                         UDIV
  $A8C7  B3                         PUSHL
  $A8C8  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A8CB  8F 17                      BYTE_ADD_imm1          +23
  $A8CD  D3                         BYTE_DEREF
  $A8CE  B3                         PUSHL
  $A8CF  89 64                      BYTE_LOADL_imm1        +100
  $A8D1  B4                         POPR
  $A8D2  BC                         SUB
  $A8D3  B3                         PUSHL
  $A8D4  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A8D8  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A8DB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8DE  D7 E8 A8                   JUMPT_abs              $A8E8
  $A8E1  8D 1E                      BYTE_PUSH_imm1         +30
  $A8E3  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A8E7  CF                         RETURN
 >$A8E8  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A8EB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8EE  B3                         PUSHL
  $A8EF  61                         PUSH_qimm   ; inline operand = 1
  $A8F0  8E 5A BA                   PUSH_imm2              $BA5A (msg_buy_how_many_horses)
  $A8F3  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A8F7  85 FD                      STORE_near             $FD
  $A8F9  81 FD                      LOADL_near             $FD
  $A8FB  8B FF                      BYTE_LOADR_imm1        -1
  $A8FD  C1                         CMPNE
  $A8FE  D8 3F A9                   JUMPF_abs              $A93F
  $A901  3C                         PUSH_quick   ; inline operand = 12
  $A902  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A906  81 FD                      LOADL_near             $FD
  $A908  B3                         PUSHL
  $A909  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A90C  8F 17                      BYTE_ADD_imm1          +23
  $A90E  B4                         POPR
  $A90F  B3                         PUSHL
  $A910  D3                         BYTE_DEREF
  $A911  BB                         ADD
  $A912  D4                         BYTE_POPSTORE
  $A913  81 FD                      LOADL_near             $FD
  $A915  8B 64                      BYTE_LOADR_imm1        +100
  $A917  B5                         MULT
  $A918  B3                         PUSHL
  $A919  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A91C  78                         ADD_qimm   ; inline operand = 8
  $A91D  B4                         POPR
  $A91E  B3                         PUSHL
  $A91F  B0                         DEREF
  $A920  BC                         SUB
  $A921  B1                         POPSTORE
  $A922  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A925  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A928  8F 17                      BYTE_ADD_imm1          +23
  $A92A  D3                         BYTE_DEREF
  $A92B  B3                         PUSHL
  $A92C  8E 70 BA                   PUSH_imm2              $BA70 (msg_your_horses_now_number)
  $A92F  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A933  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A936  4F                         LOADL_qimm   ; inline operand = 15
  $A937  CD                         SWAP
  $A938  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A93B  DB                         OR
  $A93C  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
 >$A93F  CF                         RETURN

; ============================================================
; sub $A940   (frame_off=+0, body @ $A945)
; ============================================================
  $A945  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A948  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A94B  7A                         ADD_qimm   ; inline operand = 10
  $A94C  B0                         DEREF
  $A94D  B3                         PUSHL
  $A94E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A951  78                         ADD_qimm   ; inline operand = 8
  $A952  B0                         DEREF
  $A953  B3                         PUSHL
  $A954  8E 8A BA                   PUSH_imm2              $BA8A (msg_gold_now_rice_now)
  $A957  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $A95B  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A95E  4F                         LOADL_qimm   ; inline operand = 15
  $A95F  CD                         SWAP
  $A960  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A963  DB                         OR
  $A964  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A967  CF                         RETURN

; ============================================================
; sub $A968   (frame_off=-7, body @ $A96D)
; ============================================================
  $A96D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A970  8F 18                      BYTE_ADD_imm1          +24
  $A972  D3                         BYTE_DEREF
  $A973  B3                         PUSHL
  $A974  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A977  78                         ADD_qimm   ; inline operand = 8
  $A978  B0                         DEREF
  $A979  B3                         PUSHL
  $A97A  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $A97E  85 FD                      STORE_near             $FD
  $A980  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A983  7A                         ADD_qimm   ; inline operand = 10
  $A984  B0                         DEREF
  $A985  B3                         PUSHL
  $A986  8A 30 75                   LOADL_imm2             $7530
  $A989  B4                         POPR
  $A98A  BC                         SUB
  $A98B  85 F9                      STORE_near             $F9
  $A98D  81 FD                      LOADL_near             $FD
  $A98F  83 F9                      LOADR_near             $F9
  $A991  C8                         UCMPGT
  $A992  D8 99 A9                   JUMPF_abs              $A999
  $A995  81 F9                      LOADL_near             $F9
  $A997  85 FD                      STORE_near             $FD
 >$A999  81 FD                      LOADL_near             $FD
  $A99B  D7 A5 A9                   JUMPT_abs              $A9A5
  $A99E  8D 1F                      BYTE_PUSH_imm1         +31
  $A9A0  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A9A4  CF                         RETURN
 >$A9A5  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A9A8  8E A4 BA                   PUSH_imm2              $BAA4 (msg_buy_how_much_rice)
  $A9AB  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A9AF  87 FD                      PUSH_near              $FD
  $A9B1  61                         PUSH_qimm   ; inline operand = 1
  $A9B2  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $A9B6  85 FB                      STORE_near             $FB
  $A9B8  81 FB                      LOADL_near             $FB
  $A9BA  8B FF                      BYTE_LOADR_imm1        -1
  $A9BC  C0                         CMPEQ
  $A9BD  D8 C1 A9                   JUMPF_abs              $A9C1
  $A9C0  CF                         RETURN
 >$A9C1  3C                         PUSH_quick   ; inline operand = 12
  $A9C2  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A9C6  87 FB                      PUSH_near              $FB
  $A9C8  E9 C9 8F 02                CALL_abs_imm1          $8FC9 (apply_develop_town) {native}, $02
  $A9CC  AC 40 A9                   CALL_abs               $A940 (draw_gold_food_result) {bytecode}
  $A9CF  CF                         RETURN

; ============================================================
; sub $A9D0   (frame_off=-4, body @ $A9D5)
; ============================================================
  $A9D5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A9D8  8F 18                      BYTE_ADD_imm1          +24
  $A9DA  D3                         BYTE_DEREF
  $A9DB  B3                         PUSHL
  $A9DC  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A9DF  78                         ADD_qimm   ; inline operand = 8
  $A9E0  B0                         DEREF
  $A9E1  B3                         PUSHL
  $A9E2  8A 30 75                   LOADL_imm2             $7530
  $A9E5  B4                         POPR
  $A9E6  BC                         SUB
  $A9E7  B3                         PUSHL
  $A9E8  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $A9EC  2B                         STORE_quick   ; inline operand = 11
  $A9ED  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A9F0  7A                         ADD_qimm   ; inline operand = 10
  $A9F1  B0                         DEREF
  $A9F2  B3                         PUSHL
  $A9F3  0B                         LOADL_quick   ; inline operand = 11
  $A9F4  B4                         POPR
  $A9F5  C8                         UCMPGT
  $A9F6  D8 FF A9                   JUMPF_abs              $A9FF
  $A9F9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A9FC  7A                         ADD_qimm   ; inline operand = 10
  $A9FD  B0                         DEREF
  $A9FE  2B                         STORE_quick   ; inline operand = 11
 >$A9FF  0B                         LOADL_quick   ; inline operand = 11
  $AA00  D7 0A AA                   JUMPT_abs              $AA0A
  $AA03  8D 20                      BYTE_PUSH_imm1         +32
  $AA05  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AA09  CF                         RETURN
 >$AA0A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AA0D  8E B7 BA                   PUSH_imm2              $BAB7 (msg_sell_how_much_rice)
  $AA10  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AA14  3B                         PUSH_quick   ; inline operand = 11
  $AA15  61                         PUSH_qimm   ; inline operand = 1
  $AA16  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $AA1A  2A                         STORE_quick   ; inline operand = 10
  $AA1B  0A                         LOADL_quick   ; inline operand = 10
  $AA1C  8B FF                      BYTE_LOADR_imm1        -1
  $AA1E  C0                         CMPEQ
  $AA1F  D8 23 AA                   JUMPF_abs              $AA23
  $AA22  CF                         RETURN
 >$AA23  3C                         PUSH_quick   ; inline operand = 12
  $AA24  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AA28  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AA2B  8F 18                      BYTE_ADD_imm1          +24
  $AA2D  D3                         BYTE_DEREF
  $AA2E  B3                         PUSHL
  $AA2F  8D 64                      BYTE_PUSH_imm1         +100
  $AA31  3A                         PUSH_quick   ; inline operand = 10
  $AA32  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $AA36  B3                         PUSHL
  $AA37  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AA3A  78                         ADD_qimm   ; inline operand = 8
  $AA3B  B4                         POPR
  $AA3C  B3                         PUSHL
  $AA3D  B0                         DEREF
  $AA3E  BB                         ADD
  $AA3F  B1                         POPSTORE
  $AA40  3A                         PUSH_quick   ; inline operand = 10
  $AA41  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AA44  7A                         ADD_qimm   ; inline operand = 10
  $AA45  B4                         POPR
  $AA46  B3                         PUSHL
  $AA47  B0                         DEREF
  $AA48  BC                         SUB
  $AA49  B1                         POPSTORE
  $AA4A  AC 40 A9                   CALL_abs               $A940 (draw_gold_food_result) {bytecode}
  $AA4D  CF                         RETURN

; ============================================================
; sub $AA4E   (frame_off=-5, body @ $AA53)
; ============================================================
  $AA53  8E 60 AF                   PUSH_imm2              $AF60
  $AA56  8E F0 00                   PUSH_imm2              $00F0
  $AA59  62                         PUSH_qimm   ; inline operand = 2
  $AA5A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AA5E  3C                         PUSH_quick   ; inline operand = 12
  $AA5F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AA63  2A                         STORE_quick   ; inline operand = 10
  $AA64  3D                         PUSH_quick   ; inline operand = 13
  $AA65  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $AA69  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AA6C  61                         PUSH_qimm   ; inline operand = 1
  $AA6D  3D                         PUSH_quick   ; inline operand = 13
  $AA6E  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AA72  B3                         PUSHL
  $AA73  6D                         PUSH_qimm   ; inline operand = 13
  $AA74  63                         PUSH_qimm   ; inline operand = 3
  $AA75  8E 4E A2                   PUSH_imm2              $A24E
  $AA78  8E E0 00                   PUSH_imm2              $00E0
  $AA7B  62                         PUSH_qimm   ; inline operand = 2
  $AA7C  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AA80  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AA83  53                         LOADR_qimm   ; inline operand = 3
  $AA84  C1                         CMPNE
  $AA85  D8 9E AA                   JUMPF_abs              $AA9E
  $AA88  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AA8B  8C CB BA                   LOADR_imm2             $BACB
  $AA8E  BB                         ADD
  $AA8F  D3                         BYTE_DEREF
  $AA90  B3                         PUSHL
  $AA91  6C                         PUSH_qimm   ; inline operand = 12
  $AA92  68                         PUSH_qimm   ; inline operand = 8
  $AA93  8E F0 AF                   PUSH_imm2              $AFF0
  $AA96  8E E0 00                   PUSH_imm2              $00E0
  $AA99  62                         PUSH_qimm   ; inline operand = 2
  $AA9A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$AA9E  6C                         PUSH_qimm   ; inline operand = 12
  $AA9F  6B                         PUSH_qimm   ; inline operand = 11
  $AAA0  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AAA4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AAA7  D2                         LSHIFT1
  $AAA8  8C D0 BA                   LOADR_imm2             $BAD0
  $AAAB  BB                         ADD
  $AAAC  B0                         DEREF
  $AAAD  B3                         PUSHL
  $AAAE  8E FF BA                   PUSH_imm2              $BAFF
  $AAB1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AAB5  6D                         PUSH_qimm   ; inline operand = 13
  $AAB6  6B                         PUSH_qimm   ; inline operand = 11
  $AAB7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AABB  60                         PUSH_qimm   ; inline operand = 0
  $AABC  3D                         PUSH_quick   ; inline operand = 13
  $AABD  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AAC1  B3                         PUSHL
  $AAC2  8E 02 BB                   PUSH_imm2              $BB02
  $AAC5  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AAC9  6E                         PUSH_qimm   ; inline operand = 14
  $AACA  68                         PUSH_qimm   ; inline operand = 8
  $AACB  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AACF  8E 05 BB                   PUSH_imm2              $BB05
  $AAD2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AAD6  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AAD9  D9 02 00 00 00 E6 AA 04 00 68 AB 75 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$AAE6 4=>$AB68 default=>$AB75
 >$AAE6  8E 07 BB                   PUSH_imm2              $BB07 (msg_marriage)
  $AAE9  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AAED  6F                         PUSH_qimm   ; inline operand = 15
  $AAEE  6A                         PUSH_qimm   ; inline operand = 10
  $AAEF  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AAF3  0A                         LOADL_quick   ; inline operand = 10
  $AAF4  8F 21                      BYTE_ADD_imm1          +33
  $AAF6  D3                         BYTE_DEREF
  $AAF7  8C FF 00                   LOADR_imm2             $00FF
  $AAFA  C0                         CMPEQ
  $AAFB  D8 04 AB                   JUMPF_abs              $AB04
  $AAFE  8A 14 BB                   LOADL_imm2             $BB14
  $AB01  D6 16 AB                   JUMP_abs               $AB16
 >$AB04  60                         PUSH_qimm   ; inline operand = 0
  $AB05  0A                         LOADL_quick   ; inline operand = 10
  $AB06  8F 21                      BYTE_ADD_imm1          +33
  $AB08  D3                         BYTE_DEREF
  $AB09  8B 22                      BYTE_LOADR_imm1        +34
  $AB0B  B5                         MULT
  $AB0C  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $AB0F  BB                         ADD
  $AB10  B0                         DEREF
  $AB11  B3                         PUSHL
  $AB12  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
 >$AB16  B3                         PUSHL
  $AB17  8E 11 BB                   PUSH_imm2              $BB11
  $AB1A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AB1E  8E 19 BB                   PUSH_imm2              $BB19
 >$AB21  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AB25  8E 43 BB                   PUSH_imm2              $BB43
  $AB28  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AB2C  8D 10                      BYTE_PUSH_imm1         +16
  $AB2E  69                         PUSH_qimm   ; inline operand = 9
  $AB2F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AB33  0D                         LOADL_quick   ; inline operand = 13
  $AB34  7C                         ADD_qimm   ; inline operand = 12
  $AB35  B0                         DEREF
  $AB36  B3                         PUSHL
  $AB37  0D                         LOADL_quick   ; inline operand = 13
  $AB38  8F 10                      BYTE_ADD_imm1          +16
  $AB3A  D3                         BYTE_DEREF
  $AB3B  B3                         PUSHL
  $AB3C  3D                         PUSH_quick   ; inline operand = 13
  $AB3D  E9 71 C3 02                CALL_abs_imm1          $C371 (calc_loyalty_pct_div) {bytecode}, $02
  $AB41  B3                         PUSHL
  $AB42  8E 47 BB                   PUSH_imm2              $BB47 (msg_lylty_arms_skill_soldr)
  $AB45  E9 8C C6 08                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $08
  $AB49  8D 10                      BYTE_PUSH_imm1         +16
  $AB4B  6F                         PUSH_qimm   ; inline operand = 15
  $AB4C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AB50  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AB53  D8 5E AB                   JUMPF_abs              $AB5E
  $AB56  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AB59  54                         LOADR_qimm   ; inline operand = 4
  $AB5A  C0                         CMPEQ
  $AB5B  D8 A8 AB                   JUMPF_abs              $ABA8
 >$AB5E  8E 6C BB                   PUSH_imm2              $BB6C
  $AB61  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AB65  D6 B3 AB                   JUMP_abs               $ABB3
 >$AB68  8E 1B BB                   PUSH_imm2              $BB1B (msg_free_general)
  $AB6B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AB6F  8E 28 BB                   PUSH_imm2              $BB28
  $AB72  D6 21 AB                   JUMP_abs               $AB21
 >$AB75  0A                         LOADL_quick   ; inline operand = 10
  $AB76  B0                         DEREF
  $AB77  2B                         STORE_quick   ; inline operand = 11
  $AB78  60                         PUSH_qimm   ; inline operand = 0
  $AB79  3B                         PUSH_quick   ; inline operand = 11
  $AB7A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB7E  B3                         PUSHL
  $AB7F  8E 2A BB                   PUSH_imm2              $BB2A
  $AB82  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AB86  6F                         PUSH_qimm   ; inline operand = 15
  $AB87  69                         PUSH_qimm   ; inline operand = 9
  $AB88  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AB8C  8E 2F BB                   PUSH_imm2              $BB2F (msg_follower)
  $AB8F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AB93  6F                         PUSH_qimm   ; inline operand = 15
  $AB94  8D 13                      BYTE_PUSH_imm1         +19
  $AB96  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AB9A  0D                         LOADL_quick   ; inline operand = 13
  $AB9B  79                         ADD_qimm   ; inline operand = 9
  $AB9C  D3                         BYTE_DEREF
  $AB9D  B3                         PUSHL
  $AB9E  8E 39 BB                   PUSH_imm2              $BB39 (msg_serv)
  $ABA1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ABA5  D6 25 AB                   JUMP_abs               $AB25
 >$ABA8  0D                         LOADL_quick   ; inline operand = 13
  $ABA9  78                         ADD_qimm   ; inline operand = 8
  $ABAA  D3                         BYTE_DEREF
  $ABAB  B3                         PUSHL
  $ABAC  8E 70 BB                   PUSH_imm2              $BB70
  $ABAF  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$ABB3  8E 74 BB                   PUSH_imm2              $BB74
  $ABB6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ABBA  8D 10                      BYTE_PUSH_imm1         +16
  $ABBC  8D 13                      BYTE_PUSH_imm1         +19
  $ABBE  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ABC2  61                         PUSH_qimm   ; inline operand = 1
  $ABC3  3D                         PUSH_quick   ; inline operand = 13
  $ABC4  E9 C1 C0 04                CALL_abs_imm1          $C0C1 (get_entity_namefield_b847) {bytecode}, $04
  $ABC8  B3                         PUSHL
  $ABC9  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $ABCC  B4                         POPR
  $ABCD  BC                         SUB
  $ABCE  D0                         INC
  $ABCF  B3                         PUSHL
  $ABD0  0D                         LOADL_quick   ; inline operand = 13
  $ABD1  76                         ADD_qimm   ; inline operand = 6
  $ABD2  D3                         BYTE_DEREF
  $ABD3  B3                         PUSHL
  $ABD4  0D                         LOADL_quick   ; inline operand = 13
  $ABD5  75                         ADD_qimm   ; inline operand = 5
  $ABD6  D3                         BYTE_DEREF
  $ABD7  B3                         PUSHL
  $ABD8  0D                         LOADL_quick   ; inline operand = 13
  $ABD9  74                         ADD_qimm   ; inline operand = 4
  $ABDA  D3                         BYTE_DEREF
  $ABDB  B3                         PUSHL
  $ABDC  8E 78 BB                   PUSH_imm2              $BB78 (msg_intel_war_charm_age)
  $ABDF  E9 8C C6 0A                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $0A
  $ABE3  8E A0 BB                   PUSH_imm2              $BBA0
  $ABE6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ABEA  CF                         RETURN

; ============================================================
; sub $ABEB   (frame_off=-3, body @ $ABF0)
; ============================================================
  $ABF0  63                         PUSH_qimm   ; inline operand = 3
  $ABF1  3C                         PUSH_quick   ; inline operand = 12
  $ABF2  8E 75 BB                   PUSH_imm2              $BB75
  $ABF5  8E E0 00                   PUSH_imm2              $00E0
  $ABF8  62                         PUSH_qimm   ; inline operand = 2
  $ABF9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $ABFD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC00  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC03  D7 07 AC                   JUMPT_abs              $AC07
  $AC06  CF                         RETURN
 >$AC07  6A                         PUSH_qimm   ; inline operand = 10
  $AC08  8D 1C                      BYTE_PUSH_imm1         +28
  $AC0A  6B                         PUSH_qimm   ; inline operand = 11
  $AC0B  62                         PUSH_qimm   ; inline operand = 2
  $AC0C  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
 >$AC10  41                         LOADL_qimm   ; inline operand = 1
  $AC11  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AC14  40                         LOADL_qimm   ; inline operand = 0
  $AC15  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AC18  8D 1F                      BYTE_PUSH_imm1         +31
  $AC1A  60                         PUSH_qimm   ; inline operand = 0
  $AC1B  60                         PUSH_qimm   ; inline operand = 0
  $AC1C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC1F  B3                         PUSHL
  $AC20  60                         PUSH_qimm   ; inline operand = 0
  $AC21  8E 56 B3                   PUSH_imm2              $B356
  $AC24  8E E0 00                   PUSH_imm2              $00E0
  $AC27  62                         PUSH_qimm   ; inline operand = 2
  $AC28  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AC2C  85 FD                      STORE_near             $FD
  $AC2E  8D 10                      BYTE_PUSH_imm1         +16
  $AC30  60                         PUSH_qimm   ; inline operand = 0
  $AC31  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $AC35  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $AC38  60                         PUSH_qimm   ; inline operand = 0
  $AC39  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $AC3D  8D 1E                      BYTE_PUSH_imm1         +30
  $AC3F  8D 20                      BYTE_PUSH_imm1         +32
  $AC41  60                         PUSH_qimm   ; inline operand = 0
  $AC42  60                         PUSH_qimm   ; inline operand = 0
  $AC43  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $AC47  81 FD                      LOADL_near             $FD
  $AC49  D7 5D AC                   JUMPT_abs              $AC5D
  $AC4C  6A                         PUSH_qimm   ; inline operand = 10
  $AC4D  8D 1C                      BYTE_PUSH_imm1         +28
  $AC4F  6B                         PUSH_qimm   ; inline operand = 11
  $AC50  62                         PUSH_qimm   ; inline operand = 2
  $AC51  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $AC55  8D 10                      BYTE_PUSH_imm1         +16
  $AC57  60                         PUSH_qimm   ; inline operand = 0
  $AC58  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $AC5C  CF                         RETURN
 >$AC5D  8A FF 00                   LOADL_imm2             $00FF
  $AC60  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $AC63  87 FD                      PUSH_near              $FD
  $AC65  3C                         PUSH_quick   ; inline operand = 12
  $AC66  E9 4E AA 04                CALL_abs_imm1          $AA4E (draw_officer_detail) {bytecode}, $04
  $AC6A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AC6D  8D 10                      BYTE_PUSH_imm1         +16
  $AC6F  60                         PUSH_qimm   ; inline operand = 0
  $AC70  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $AC74  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $AC77  D6 10 AC                   JUMP_abs               $AC10

; ============================================================
; sub $AC7A   (frame_off=-2, body @ $AC7F)
; ============================================================
  $AC7F  8E A1 AF                   PUSH_imm2              $AFA1
  $AC82  8E E0 00                   PUSH_imm2              $00E0
  $AC85  62                         PUSH_qimm   ; inline operand = 2
  $AC86  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AC8A  A0 0B 00                   BYTE_LOADL_far         $000B
  $AC8D  51                         LOADR_qimm   ; inline operand = 1
  $AC8E  BE                         URSHIFT
  $AC8F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC92  40                         LOADL_qimm   ; inline operand = 0
  $AC93  D6 CB AC                   JUMP_abs               $ACCB
 >$AC96  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC99  B3                         PUSHL
  $AC9A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC9D  56                         LOADR_qimm   ; inline operand = 6
  $AC9E  B5                         MULT
  $AC9F  B4                         POPR
  $ACA0  BB                         ADD
  $ACA1  8C C8 BB                   LOADR_imm2             $BBC8
  $ACA4  BB                         ADD
  $ACA5  D3                         BYTE_DEREF
  $ACA6  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $ACA9  63                         PUSH_qimm   ; inline operand = 3
  $ACAA  AA 90 7C                   PUSH_abs               $7C90 (cursor_x)
  $ACAD  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ACB1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACB4  D2                         LSHIFT1
  $ACB5  B3                         PUSHL
  $ACB6  A0 0B 00                   BYTE_LOADL_far         $000B
  $ACB9  5C                         LOADR_qimm   ; inline operand = 12
  $ACBA  B5                         MULT
  $ACBB  B4                         POPR
  $ACBC  BB                         ADD
  $ACBD  8C A4 BB                   LOADR_imm2             $BBA4
  $ACC0  BB                         ADD
  $ACC1  B0                         DEREF
  $ACC2  B3                         PUSHL
  $ACC3  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ACC7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACCA  D0                         INC
 >$ACCB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $ACCE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ACD1  B3                         PUSHL
  $ACD2  46                         LOADL_qimm   ; inline operand = 6
  $ACD3  B4                         POPR
  $ACD4  BC                         SUB
  $ACD5  B3                         PUSHL
  $ACD6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACD9  B4                         POPR
  $ACDA  C6                         UCMPLT
  $ACDB  D7 96 AC                   JUMPT_abs              $AC96
  $ACDE  42                         LOADL_qimm   ; inline operand = 2
  $ACDF  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $ACE2  CF                         RETURN

; ============================================================
; sub $ACE3   (frame_off=-2, body @ $ACE8)
; ============================================================
  $ACE8  8D 1A                      BYTE_PUSH_imm1         +26
  $ACEA  65                         PUSH_qimm   ; inline operand = 5
  $ACEB  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ACEF  8E 3B BC                   PUSH_imm2              $BC3B (msg_b_end_other_more)
  $ACF2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$ACF6  60                         PUSH_qimm   ; inline operand = 0
  $ACF7  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $ACFB  2B                         STORE_quick   ; inline operand = 11
  $ACFC  D8 F6 AC                   JUMPF_abs              $ACF6
  $ACFF  0B                         LOADL_quick   ; inline operand = 11
  $AD00  CF                         RETURN

; ============================================================
; sub $AD01   (frame_off=-7, body @ $AD06)
; ============================================================
  $AD06  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AD09  72                         ADD_qimm   ; inline operand = 2
  $AD0A  B0                         DEREF
  $AD0B  2A                         STORE_quick   ; inline operand = 10
  $AD0C  D7 10 AD                   JUMPT_abs              $AD10
  $AD0F  CF                         RETURN
 >$AD10  62                         PUSH_qimm   ; inline operand = 2
  $AD11  E9 7A AC 02                CALL_abs_imm1          $AC7A (draw_list_columns) {bytecode}, $02
  $AD15  8D 10                      BYTE_PUSH_imm1         +16
  $AD17  60                         PUSH_qimm   ; inline operand = 0
  $AD18  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $AD1C  40                         LOADL_qimm   ; inline operand = 0
  $AD1D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AD20  40                         LOADL_qimm   ; inline operand = 0
  $AD21  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$AD24  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD27  57                         LOADR_qimm   ; inline operand = 7
  $AD28  BA                         UMOD
  $AD29  53                         LOADR_qimm   ; inline operand = 3
  $AD2A  B5                         MULT
  $AD2B  76                         ADD_qimm   ; inline operand = 6
  $AD2C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AD2F  60                         PUSH_qimm   ; inline operand = 0
  $AD30  60                         PUSH_qimm   ; inline operand = 0
  $AD31  62                         PUSH_qimm   ; inline operand = 2
  $AD32  8D 1C                      BYTE_PUSH_imm1         +28
  $AD34  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD37  B3                         PUSHL
  $AD38  62                         PUSH_qimm   ; inline operand = 2
  $AD39  67                         PUSH_qimm   ; inline operand = 7
  $AD3A  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AD3E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD41  B3                         PUSHL
  $AD42  63                         PUSH_qimm   ; inline operand = 3
  $AD43  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AD47  0A                         LOADL_quick   ; inline operand = 10
  $AD48  8F 10                      BYTE_ADD_imm1          +16
  $AD4A  D3                         BYTE_DEREF
  $AD4B  54                         LOADR_qimm   ; inline operand = 4
  $AD4C  DA                         AND
  $AD4D  D8 55 AD                   JUMPF_abs              $AD55
  $AD50  89 2A                      BYTE_LOADL_imm1        +42
  $AD52  D6 57 AD                   JUMP_abs               $AD57
 >$AD55  89 20                      BYTE_LOADL_imm1        +32
 >$AD57  B3                         PUSHL
  $AD58  3A                         PUSH_quick   ; inline operand = 10
  $AD59  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AD5D  D0                         INC
  $AD5E  B3                         PUSHL
  $AD5F  8E 4F BC                   PUSH_imm2              $BC4F
  $AD62  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $AD66  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD69  B3                         PUSHL
  $AD6A  66                         PUSH_qimm   ; inline operand = 6
  $AD6B  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AD6F  3A                         PUSH_quick   ; inline operand = 10
  $AD70  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $AD74  D8 92 AD                   JUMPF_abs              $AD92
  $AD77  8E 55 BC                   PUSH_imm2              $BC55 (msg_now_in)
  $AD7A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AD7E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD81  D0                         INC
  $AD82  B3                         PUSHL
  $AD83  67                         PUSH_qimm   ; inline operand = 7
  $AD84  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AD88  8E 5C BC                   PUSH_imm2              $BC5C (msg_battle)
  $AD8B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AD8F  D6 FB AD                   JUMP_abs               $ADFB
 >$AD92  62                         PUSH_qimm   ; inline operand = 2
  $AD93  0A                         LOADL_quick   ; inline operand = 10
  $AD94  72                         ADD_qimm   ; inline operand = 2
  $AD95  B0                         DEREF
  $AD96  B3                         PUSHL
  $AD97  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AD9B  B3                         PUSHL
  $AD9C  8E 63 BC                   PUSH_imm2              $BC63
  $AD9F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ADA3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADA6  D0                         INC
  $ADA7  B3                         PUSHL
  $ADA8  67                         PUSH_qimm   ; inline operand = 7
  $ADA9  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADAD  63                         PUSH_qimm   ; inline operand = 3
  $ADAE  0A                         LOADL_quick   ; inline operand = 10
  $ADAF  72                         ADD_qimm   ; inline operand = 2
  $ADB0  B0                         DEREF
  $ADB1  B3                         PUSHL
  $ADB2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ADB6  B3                         PUSHL
  $ADB7  8E 68 BC                   PUSH_imm2              $BC68
  $ADBA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ADBE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADC1  B3                         PUSHL
  $ADC2  6F                         PUSH_qimm   ; inline operand = 15
  $ADC3  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADC7  0A                         LOADL_quick   ; inline operand = 10
  $ADC8  8F 15                      BYTE_ADD_imm1          +21
  $ADCA  D3                         BYTE_DEREF
  $ADCB  B3                         PUSHL
  $ADCC  0A                         LOADL_quick   ; inline operand = 10
  $ADCD  78                         ADD_qimm   ; inline operand = 8
  $ADCE  B0                         DEREF
  $ADCF  B3                         PUSHL
  $ADD0  8E 6D BC                   PUSH_imm2              $BC6D
  $ADD3  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $ADD7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADDA  D0                         INC
  $ADDB  B3                         PUSHL
  $ADDC  6F                         PUSH_qimm   ; inline operand = 15
  $ADDD  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADE1  0A                         LOADL_quick   ; inline operand = 10
  $ADE2  72                         ADD_qimm   ; inline operand = 2
  $ADE3  B0                         DEREF
  $ADE4  B3                         PUSHL
  $ADE5  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $ADE9  B3                         PUSHL
  $ADEA  3A                         PUSH_quick   ; inline operand = 10
  $ADEB  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $ADEF  B3                         PUSHL
  $ADF0  0A                         LOADL_quick   ; inline operand = 10
  $ADF1  7A                         ADD_qimm   ; inline operand = 10
  $ADF2  B0                         DEREF
  $ADF3  B3                         PUSHL
  $ADF4  8E 7B BC                   PUSH_imm2              $BC7B
  $ADF7  E9 8C C6 08                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $08
 >$ADFB  0A                         LOADL_quick   ; inline operand = 10
  $ADFC  B0                         DEREF
  $ADFD  2A                         STORE_quick   ; inline operand = 10
  $ADFE  D7 2B AE                   JUMPT_abs              $AE2B
  $AE01  41                         LOADL_qimm   ; inline operand = 1
  $AE02  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AE05  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE08  B3                         PUSHL
  $AE09  89 18                      BYTE_LOADL_imm1        +24
  $AE0B  B4                         POPR
  $AE0C  C8                         UCMPGT
  $AE0D  D8 37 AE                   JUMPF_abs              $AE37
  $AE10  60                         PUSH_qimm   ; inline operand = 0
  $AE11  60                         PUSH_qimm   ; inline operand = 0
  $AE12  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE15  B3                         PUSHL
  $AE16  89 18                      BYTE_LOADL_imm1        +24
  $AE18  B4                         POPR
  $AE19  BC                         SUB
  $AE1A  B3                         PUSHL
  $AE1B  8D 1C                      BYTE_PUSH_imm1         +28
  $AE1D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE20  73                         ADD_qimm   ; inline operand = 3
  $AE21  B3                         PUSHL
  $AE22  62                         PUSH_qimm   ; inline operand = 2
  $AE23  67                         PUSH_qimm   ; inline operand = 7
  $AE24  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AE28  D6 37 AE                   JUMP_abs               $AE37
 >$AE2B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE2E  D0                         INC
  $AE2F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE32  57                         LOADR_qimm   ; inline operand = 7
  $AE33  BA                         UMOD
  $AE34  D7 24 AD                   JUMPT_abs              $AD24
 >$AE37  AC E3 AC                   CALL_abs               $ACE3 (wait_list_input) {bytecode}
  $AE3A  85 F9                      STORE_near             $F9
  $AE3C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE3F  D7 49 AE                   JUMPT_abs              $AE49
  $AE42  81 F9                      LOADL_near             $F9
  $AE44  52                         LOADR_qimm   ; inline operand = 2
  $AE45  C0                         CMPEQ
  $AE46  D8 24 AD                   JUMPF_abs              $AD24
 >$AE49  8E C0 AF                   PUSH_imm2              $AFC0
  $AE4C  8E E0 00                   PUSH_imm2              $00E0
  $AE4F  62                         PUSH_qimm   ; inline operand = 2
  $AE50  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AE54  CF                         RETURN

; ============================================================
; sub $AE55   (frame_off=-15, body @ $AE5A)
; ============================================================
  $AE5A  63                         PUSH_qimm   ; inline operand = 3
  $AE5B  3C                         PUSH_quick   ; inline operand = 12
  $AE5C  8E 75 BB                   PUSH_imm2              $BB75
  $AE5F  8E E0 00                   PUSH_imm2              $00E0
  $AE62  62                         PUSH_qimm   ; inline operand = 2
  $AE63  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AE67  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AE6A  D7 6E AE                   JUMPT_abs              $AE6E
  $AE6D  CF                         RETURN
 >$AE6E  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE71  B3                         PUSHL
  $AE72  E9 7A AC 02                CALL_abs_imm1          $AC7A (draw_list_columns) {bytecode}, $02
  $AE76  8D 10                      BYTE_PUSH_imm1         +16
  $AE78  60                         PUSH_qimm   ; inline operand = 0
  $AE79  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $AE7D  3C                         PUSH_quick   ; inline operand = 12
  $AE7E  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AE82  25                         STORE_quick   ; inline operand = 5
  $AE83  05                         LOADL_quick   ; inline operand = 5
  $AE84  D7 8B AE                   JUMPT_abs              $AE8B
  $AE87  40                         LOADL_qimm   ; inline operand = 0
  $AE88  D6 8D AE                   JUMP_abs               $AE8D
 >$AE8B  05                         LOADL_quick   ; inline operand = 5
  $AE8C  B0                         DEREF
 >$AE8D  27                         STORE_quick   ; inline operand = 7
  $AE8E  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $AE91  26                         STORE_quick   ; inline operand = 6
  $AE92  06                         LOADL_quick   ; inline operand = 6
  $AE93  B0                         DEREF
  $AE94  28                         STORE_quick   ; inline operand = 8
  $AE95  40                         LOADL_qimm   ; inline operand = 0
  $AE96  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $AE99  40                         LOADL_qimm   ; inline operand = 0
  $AE9A  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$AE9D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEA0  5A                         LOADR_qimm   ; inline operand = 10
  $AEA1  BA                         UMOD
  $AEA2  D2                         LSHIFT1
  $AEA3  75                         ADD_qimm   ; inline operand = 5
  $AEA4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AEA7  38                         PUSH_quick   ; inline operand = 8
  $AEA8  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $AEAC  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AEAF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AEB2  53                         LOADR_qimm   ; inline operand = 3
  $AEB3  C1                         CMPNE
  $AEB4  D8 D3 AE                   JUMPF_abs              $AED3
  $AEB7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AEBA  8C CB BA                   LOADR_imm2             $BACB
  $AEBD  BB                         ADD
  $AEBE  D3                         BYTE_DEREF
  $AEBF  B3                         PUSHL
  $AEC0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AEC3  B3                         PUSHL
  $AEC4  63                         PUSH_qimm   ; inline operand = 3
  $AEC5  8E F0 AF                   PUSH_imm2              $AFF0
  $AEC8  8E E0 00                   PUSH_imm2              $00E0
  $AECB  62                         PUSH_qimm   ; inline operand = 2
  $AECC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AED0  D6 E1 AE                   JUMP_abs               $AEE1
 >$AED3  60                         PUSH_qimm   ; inline operand = 0
  $AED4  60                         PUSH_qimm   ; inline operand = 0
  $AED5  62                         PUSH_qimm   ; inline operand = 2
  $AED6  62                         PUSH_qimm   ; inline operand = 2
  $AED7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AEDA  B3                         PUSHL
  $AEDB  63                         PUSH_qimm   ; inline operand = 3
  $AEDC  67                         PUSH_qimm   ; inline operand = 7
  $AEDD  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$AEE1  38                         PUSH_quick   ; inline operand = 8
  $AEE2  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $AEE6  D8 ED AE                   JUMPF_abs              $AEED
  $AEE9  40                         LOADL_qimm   ; inline operand = 0
  $AEEA  D6 EE AE                   JUMP_abs               $AEEE
 >$AEED  41                         LOADL_qimm   ; inline operand = 1
 >$AEEE  B3                         PUSHL
  $AEEF  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $AEF3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AEF6  B3                         PUSHL
  $AEF7  67                         PUSH_qimm   ; inline operand = 7
  $AEF8  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AEFC  62                         PUSH_qimm   ; inline operand = 2
  $AEFD  38                         PUSH_quick   ; inline operand = 8
  $AEFE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF02  B3                         PUSHL
  $AF03  8E 87 BC                   PUSH_imm2              $BC87
  $AF06  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AF0A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF0D  D0                         INC
  $AF0E  B3                         PUSHL
  $AF0F  68                         PUSH_qimm   ; inline operand = 8
  $AF10  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AF14  63                         PUSH_qimm   ; inline operand = 3
  $AF15  38                         PUSH_quick   ; inline operand = 8
  $AF16  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF1A  B3                         PUSHL
  $AF1B  8E 8C BC                   PUSH_imm2              $BC8C
  $AF1E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AF22  60                         PUSH_qimm   ; inline operand = 0
  $AF23  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $AF27  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF2A  B3                         PUSHL
  $AF2B  6F                         PUSH_qimm   ; inline operand = 15
  $AF2C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AF30  08                         LOADL_quick   ; inline operand = 8
  $AF31  17                         LOADR_quick   ; inline operand = 7
  $AF32  C0                         CMPEQ
  $AF33  D7 40 AF                   JUMPT_abs              $AF40
  $AF36  38                         PUSH_quick   ; inline operand = 8
  $AF37  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $AF3B  54                         LOADR_qimm   ; inline operand = 4
  $AF3C  C0                         CMPEQ
  $AF3D  D8 4A AF                   JUMPF_abs              $AF4A
 >$AF40  8E 91 BC                   PUSH_imm2              $BC91
  $AF43  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AF47  D6 60 AF                   JUMP_abs               $AF60
 >$AF4A  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF4D  D7 55 AF                   JUMPT_abs              $AF55
  $AF50  08                         LOADL_quick   ; inline operand = 8
  $AF51  78                         ADD_qimm   ; inline operand = 8
  $AF52  D6 57 AF                   JUMP_abs               $AF57
 >$AF55  08                         LOADL_quick   ; inline operand = 8
  $AF56  79                         ADD_qimm   ; inline operand = 9
 >$AF57  D3                         BYTE_DEREF
  $AF58  B3                         PUSHL
  $AF59  8E 95 BC                   PUSH_imm2              $BC95
  $AF5C  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
 >$AF60  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF63  D7 78 AF                   JUMPT_abs              $AF78
  $AF66  08                         LOADL_quick   ; inline operand = 8
  $AF67  76                         ADD_qimm   ; inline operand = 6
  $AF68  D3                         BYTE_DEREF
  $AF69  B3                         PUSHL
  $AF6A  08                         LOADL_quick   ; inline operand = 8
  $AF6B  75                         ADD_qimm   ; inline operand = 5
  $AF6C  D3                         BYTE_DEREF
  $AF6D  B3                         PUSHL
  $AF6E  08                         LOADL_quick   ; inline operand = 8
  $AF6F  74                         ADD_qimm   ; inline operand = 4
  $AF70  D3                         BYTE_DEREF
  $AF71  B3                         PUSHL
  $AF72  8E 99 BC                   PUSH_imm2              $BC99
  $AF75  D6 8A AF                   JUMP_abs               $AF8A
 >$AF78  08                         LOADL_quick   ; inline operand = 8
  $AF79  7C                         ADD_qimm   ; inline operand = 12
  $AF7A  B0                         DEREF
  $AF7B  B3                         PUSHL
  $AF7C  38                         PUSH_quick   ; inline operand = 8
  $AF7D  E9 71 C3 02                CALL_abs_imm1          $C371 (calc_loyalty_pct_div) {bytecode}, $02
  $AF81  B3                         PUSHL
  $AF82  08                         LOADL_quick   ; inline operand = 8
  $AF83  8F 10                      BYTE_ADD_imm1          +16
  $AF85  D3                         BYTE_DEREF
  $AF86  B3                         PUSHL
  $AF87  8E A6 BC                   PUSH_imm2              $BCA6
 >$AF8A  E9 9D C6 08                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $08
  $AF8E  06                         LOADL_quick   ; inline operand = 6
  $AF8F  72                         ADD_qimm   ; inline operand = 2
  $AF90  26                         STORE_quick   ; inline operand = 6
  $AF91  B0                         DEREF
  $AF92  28                         STORE_quick   ; inline operand = 8
  $AF93  D7 C0 AF                   JUMPT_abs              $AFC0
  $AF96  41                         LOADL_qimm   ; inline operand = 1
  $AF97  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $AF9A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF9D  B3                         PUSHL
  $AF9E  89 17                      BYTE_LOADL_imm1        +23
  $AFA0  B4                         POPR
  $AFA1  C8                         UCMPGT
  $AFA2  D8 CC AF                   JUMPF_abs              $AFCC
  $AFA5  60                         PUSH_qimm   ; inline operand = 0
  $AFA6  60                         PUSH_qimm   ; inline operand = 0
  $AFA7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AFAA  B3                         PUSHL
  $AFAB  89 17                      BYTE_LOADL_imm1        +23
  $AFAD  B4                         POPR
  $AFAE  BC                         SUB
  $AFAF  B3                         PUSHL
  $AFB0  8D 1C                      BYTE_PUSH_imm1         +28
  $AFB2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AFB5  72                         ADD_qimm   ; inline operand = 2
  $AFB6  B3                         PUSHL
  $AFB7  63                         PUSH_qimm   ; inline operand = 3
  $AFB8  67                         PUSH_qimm   ; inline operand = 7
  $AFB9  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AFBD  D6 CC AF                   JUMP_abs               $AFCC
 >$AFC0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFC3  D0                         INC
  $AFC4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AFC7  5A                         LOADR_qimm   ; inline operand = 10
  $AFC8  BA                         UMOD
  $AFC9  D7 9D AE                   JUMPT_abs              $AE9D
 >$AFCC  AC E3 AC                   CALL_abs               $ACE3 (wait_list_input) {bytecode}
  $AFCF  29                         STORE_quick   ; inline operand = 9
  $AFD0  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $AFD3  D7 DC AF                   JUMPT_abs              $AFDC
  $AFD6  09                         LOADL_quick   ; inline operand = 9
  $AFD7  52                         LOADR_qimm   ; inline operand = 2
  $AFD8  C0                         CMPEQ
  $AFD9  D8 9D AE                   JUMPF_abs              $AE9D
 >$AFDC  8E C0 AF                   PUSH_imm2              $AFC0
  $AFDF  8E E0 00                   PUSH_imm2              $00E0
  $AFE2  62                         PUSH_qimm   ; inline operand = 2
  $AFE3  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AFE7  CF                         RETURN

; ============================================================
; sub $AFE8   (frame_off=-2, body @ $AFED)
; ============================================================
  $AFED  0D                         LOADL_quick   ; inline operand = 13
  $AFEE  72                         ADD_qimm   ; inline operand = 2
  $AFEF  B0                         DEREF
  $AFF0  72                         ADD_qimm   ; inline operand = 2
  $AFF1  D6 FD AF                   JUMP_abs               $AFFD
 >$AFF4  0C                         LOADL_quick   ; inline operand = 12
  $AFF5  1B                         LOADR_quick   ; inline operand = 11
  $AFF6  C0                         CMPEQ
  $AFF7  D8 FC AF                   JUMPF_abs              $AFFC
  $AFFA  41                         LOADL_qimm   ; inline operand = 1
  $AFFB  CF                         RETURN
 >$AFFC  0B                         LOADL_quick   ; inline operand = 11
 >$AFFD  B0                         DEREF
  $AFFE  2B                         STORE_quick   ; inline operand = 11
  $AFFF  0B                         LOADL_quick   ; inline operand = 11
  $B000  D7 F4 AF                   JUMPT_abs              $AFF4
  $B003  0D                         LOADL_quick   ; inline operand = 13
  $B004  74                         ADD_qimm   ; inline operand = 4
  $B005  D6 11 B0                   JUMP_abs               $B011
 >$B008  0C                         LOADL_quick   ; inline operand = 12
  $B009  1B                         LOADR_quick   ; inline operand = 11
  $B00A  C0                         CMPEQ
  $B00B  D8 10 B0                   JUMPF_abs              $B010
  $B00E  41                         LOADL_qimm   ; inline operand = 1
  $B00F  CF                         RETURN
 >$B010  0B                         LOADL_quick   ; inline operand = 11
 >$B011  B0                         DEREF
  $B012  2B                         STORE_quick   ; inline operand = 11
  $B013  0B                         LOADL_quick   ; inline operand = 11
  $B014  D7 08 B0                   JUMPT_abs              $B008
  $B017  CF                         RETURN

; ============================================================
; sub $B018   (frame_off=-6, body @ $B01D)
; ============================================================
  $B01D  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $B020  2A                         STORE_quick   ; inline operand = 10
  $B021  8A 19 7C                   LOADL_imm2             $7C19 (battle_troop_counts)
  $B024  29                         STORE_quick   ; inline operand = 9
  $B025  8E F5 B1                   PUSH_imm2              $B1F5
  $B028  8E F0 00                   PUSH_imm2              $00F0
  $B02B  62                         PUSH_qimm   ; inline operand = 2
  $B02C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B030  69                         PUSH_qimm   ; inline operand = 9
  $B031  62                         PUSH_qimm   ; inline operand = 2
  $B032  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B036  3C                         PUSH_quick   ; inline operand = 12
  $B037  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B03B  D0                         INC
  $B03C  B3                         PUSHL
  $B03D  60                         PUSH_qimm   ; inline operand = 0
  $B03E  3C                         PUSH_quick   ; inline operand = 12
  $B03F  E9 CC C2 04                CALL_abs_imm1          $C2CC (draw_record_icon) {bytecode}, $04
  $B043  B3                         PUSHL
  $B044  8E B3 BC                   PUSH_imm2              $BCB3 (msg_r_5s_zhou)
  $B047  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $B04B  61                         PUSH_qimm   ; inline operand = 1
  $B04C  0A                         LOADL_quick   ; inline operand = 10
  $B04D  74                         ADD_qimm   ; inline operand = 4
  $B04E  B0                         DEREF
  $B04F  B3                         PUSHL
  $B050  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B054  B3                         PUSHL
  $B055  65                         PUSH_qimm   ; inline operand = 5
  $B056  69                         PUSH_qimm   ; inline operand = 9
  $B057  8E 4E A2                   PUSH_imm2              $A24E
  $B05A  8E E0 00                   PUSH_imm2              $00E0
  $B05D  62                         PUSH_qimm   ; inline operand = 2
  $B05E  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B062  65                         PUSH_qimm   ; inline operand = 5
  $B063  6E                         PUSH_qimm   ; inline operand = 14
  $B064  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B068  8E C4 BC                   PUSH_imm2              $BCC4 (msg_ruler)
  $B06B  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $B06F  66                         PUSH_qimm   ; inline operand = 6
  $B070  6F                         PUSH_qimm   ; inline operand = 15
  $B071  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B075  62                         PUSH_qimm   ; inline operand = 2
  $B076  3C                         PUSH_quick   ; inline operand = 12
  $B077  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B07B  B0                         DEREF
  $B07C  2B                         STORE_quick   ; inline operand = 11
  $B07D  B3                         PUSHL
  $B07E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B082  B3                         PUSHL
  $B083  8E CA BC                   PUSH_imm2              $BCCA
  $B086  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B08A  67                         PUSH_qimm   ; inline operand = 7
  $B08B  6F                         PUSH_qimm   ; inline operand = 15
  $B08C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B090  63                         PUSH_qimm   ; inline operand = 3
  $B091  3C                         PUSH_quick   ; inline operand = 12
  $B092  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B096  B0                         DEREF
  $B097  2B                         STORE_quick   ; inline operand = 11
  $B098  B3                         PUSHL
  $B099  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B09D  B3                         PUSHL
  $B09E  8E CF BC                   PUSH_imm2              $BCCF
  $B0A1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B0A5  68                         PUSH_qimm   ; inline operand = 8
  $B0A6  6E                         PUSH_qimm   ; inline operand = 14
  $B0A7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B0AB  8E D4 BC                   PUSH_imm2              $BCD4 (msg_governor)
  $B0AE  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $B0B2  69                         PUSH_qimm   ; inline operand = 9
  $B0B3  6F                         PUSH_qimm   ; inline operand = 15
  $B0B4  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B0B8  62                         PUSH_qimm   ; inline operand = 2
  $B0B9  3C                         PUSH_quick   ; inline operand = 12
  $B0BA  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B0BE  B0                         DEREF
  $B0BF  2B                         STORE_quick   ; inline operand = 11
  $B0C0  B3                         PUSHL
  $B0C1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B0C5  B3                         PUSHL
  $B0C6  8E DD BC                   PUSH_imm2              $BCDD
  $B0C9  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B0CD  6A                         PUSH_qimm   ; inline operand = 10
  $B0CE  6F                         PUSH_qimm   ; inline operand = 15
  $B0CF  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B0D3  63                         PUSH_qimm   ; inline operand = 3
  $B0D4  3C                         PUSH_quick   ; inline operand = 12
  $B0D5  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B0D9  B0                         DEREF
  $B0DA  2B                         STORE_quick   ; inline operand = 11
  $B0DB  B3                         PUSHL
  $B0DC  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B0E0  B3                         PUSHL
  $B0E1  8E E2 BC                   PUSH_imm2              $BCE2
  $B0E4  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B0E8  3C                         PUSH_quick   ; inline operand = 12
  $B0E9  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B0ED  74                         ADD_qimm   ; inline operand = 4
  $B0EE  B0                         DEREF
  $B0EF  2B                         STORE_quick   ; inline operand = 11
  $B0F0  D8 34 B1                   JUMPF_abs              $B134
  $B0F3  3A                         PUSH_quick   ; inline operand = 10
  $B0F4  3B                         PUSH_quick   ; inline operand = 11
  $B0F5  E9 E8 AF 04                CALL_abs_imm1          $AFE8 (officer_in_province) {bytecode}, $04
  $B0F9  D8 34 B1                   JUMPF_abs              $B134
  $B0FC  65                         PUSH_qimm   ; inline operand = 5
  $B0FD  8D 16                      BYTE_PUSH_imm1         +22
  $B0FF  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B103  8E E7 BC                   PUSH_imm2              $BCE7 (msg_advisor)
  $B106  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $B10A  66                         PUSH_qimm   ; inline operand = 6
  $B10B  8D 17                      BYTE_PUSH_imm1         +23
  $B10D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B111  62                         PUSH_qimm   ; inline operand = 2
  $B112  3B                         PUSH_quick   ; inline operand = 11
  $B113  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B117  B3                         PUSHL
  $B118  8E EF BC                   PUSH_imm2              $BCEF
  $B11B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B11F  67                         PUSH_qimm   ; inline operand = 7
  $B120  8D 17                      BYTE_PUSH_imm1         +23
  $B122  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B126  63                         PUSH_qimm   ; inline operand = 3
  $B127  3B                         PUSH_quick   ; inline operand = 11
  $B128  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B12C  B3                         PUSHL
  $B12D  8E F4 BC                   PUSH_imm2              $BCF4
  $B130  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$B134  CF                         RETURN

; ============================================================
; sub $B135   (frame_off=+0, body @ $B13A)
; ============================================================
  $B13A  3C                         PUSH_quick   ; inline operand = 12
  $B13B  8E 90 A6                   PUSH_imm2              $A690
  $B13E  8E E0 00                   PUSH_imm2              $00E0
  $B141  62                         PUSH_qimm   ; inline operand = 2
  $B142  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B146  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $B149  3C                         PUSH_quick   ; inline operand = 12
  $B14A  E9 18 B0 02                CALL_abs_imm1          $B018 (draw_province_info_panel) {bytecode}, $02
  $B14E  8E E2 AF                   PUSH_imm2              $AFE2
  $B151  8E F0 00                   PUSH_imm2              $00F0
  $B154  62                         PUSH_qimm   ; inline operand = 2
  $B155  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B159  CF                         RETURN

; ============================================================
; sub $B15A   (frame_off=-2, body @ $B15F)
; ============================================================
  $B15F  60                         PUSH_qimm   ; inline operand = 0
  $B160  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $B164  D8 69 B1                   JUMPF_abs              $B169
  $B167  40                         LOADL_qimm   ; inline operand = 0
  $B168  CF                         RETURN
 >$B169  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B16C  41                         LOADL_qimm   ; inline operand = 1
  $B16D  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $B170  41                         LOADL_qimm   ; inline operand = 1
  $B171  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B174  8D 20                      BYTE_PUSH_imm1         +32
  $B176  60                         PUSH_qimm   ; inline operand = 0
  $B177  63                         PUSH_qimm   ; inline operand = 3
  $B178  61                         PUSH_qimm   ; inline operand = 1
  $B179  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B17C  8E 75 BB                   PUSH_imm2              $BB75
  $B17F  8E E0 00                   PUSH_imm2              $00E0
  $B182  62                         PUSH_qimm   ; inline operand = 2
  $B183  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B187  B3                         PUSHL
  $B188  60                         PUSH_qimm   ; inline operand = 0
  $B189  8E 56 B3                   PUSH_imm2              $B356
  $B18C  8E E0 00                   PUSH_imm2              $00E0
  $B18F  62                         PUSH_qimm   ; inline operand = 2
  $B190  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B194  2B                         STORE_quick   ; inline operand = 11
  $B195  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $B198  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $B19B  0B                         LOADL_quick   ; inline operand = 11
  $B19C  D7 A1 B1                   JUMPT_abs              $B1A1
  $B19F  40                         LOADL_qimm   ; inline operand = 0
  $B1A0  CF                         RETURN
 >$B1A1  3B                         PUSH_quick   ; inline operand = 11
  $B1A2  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B1A6  41                         LOADL_qimm   ; inline operand = 1
  $B1A7  CF                         RETURN

; ============================================================
; sub $B1A8   (frame_off=+0, body @ $B1AD)
; ============================================================
  $B1AD  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1B0  D8 BE B1                   JUMPF_abs              $B1BE
  $B1B3  A0 0F 00                   BYTE_LOADL_far         $000F
  $B1B6  B3                         PUSHL
  $B1B7  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {native}, $02
  $B1BB  D6 DA B1                   JUMP_abs               $B1DA
 >$B1BE  A0 0F 00                   BYTE_LOADL_far         $000F
  $B1C1  B3                         PUSHL
  $B1C2  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1C5  77                         ADD_qimm   ; inline operand = 7
  $B1C6  B3                         PUSHL
  $B1C7  63                         PUSH_qimm   ; inline operand = 3
  $B1C8  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1CB  57                         LOADR_qimm   ; inline operand = 7
  $B1CC  B5                         MULT
  $B1CD  72                         ADD_qimm   ; inline operand = 2
  $B1CE  B3                         PUSHL
  $B1CF  8E 15 B0                   PUSH_imm2              $B015
  $B1D2  8E E0 00                   PUSH_imm2              $00E0
  $B1D5  62                         PUSH_qimm   ; inline operand = 2
  $B1D6  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
 >$B1DA  CF                         RETURN

; ============================================================
; sub $B1DB   (frame_off=-10, body @ $B1E0)
; ============================================================
 >$B1E0  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B1E3  2A                         STORE_quick   ; inline operand = 10
  $B1E4  40                         LOADL_qimm   ; inline operand = 0
  $B1E5  28                         STORE_quick   ; inline operand = 8
  $B1E6  D6 FD B1                   JUMP_abs               $B1FD
 >$B1E9  8D 40                      BYTE_PUSH_imm1         +64
  $B1EB  0A                         LOADL_quick   ; inline operand = 10
  $B1EC  8F 11                      BYTE_ADD_imm1          +17
  $B1EE  B4                         POPR
  $B1EF  B3                         PUSHL
  $B1F0  D3                         BYTE_DEREF
  $B1F1  DB                         OR
  $B1F2  D4                         BYTE_POPSTORE
  $B1F3  08                         LOADL_quick   ; inline operand = 8
  $B1F4  D0                         INC
  $B1F5  28                         STORE_quick   ; inline operand = 8
  $B1F6  D1                         DEC
  $B1F7  0A                         LOADL_quick   ; inline operand = 10
  $B1F8  8F 19                      BYTE_ADD_imm1          +25
  $B1FA  2A                         STORE_quick   ; inline operand = 10
  $B1FB  8F E7                      BYTE_ADD_imm1          -25
 >$B1FD  08                         LOADL_quick   ; inline operand = 8
  $B1FE  8B 29                      BYTE_LOADR_imm1        +41
  $B200  C6                         UCMPLT
  $B201  D7 E9 B1                   JUMPT_abs              $B1E9
  $B204  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B207  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B20A  8E 4E BD                   PUSH_imm2              $BD4E (msg_which_province)
  $B20D  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B211  61                         PUSH_qimm   ; inline operand = 1
  $B212  8E A5 B8                   PUSH_imm2              $B8A5
  $B215  8E E0 00                   PUSH_imm2              $00E0
  $B218  62                         PUSH_qimm   ; inline operand = 2
  $B219  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B21D  2B                         STORE_quick   ; inline operand = 11
  $B21E  0B                         LOADL_quick   ; inline operand = 11
  $B21F  8B FF                      BYTE_LOADR_imm1        -1
  $B221  C0                         CMPEQ
  $B222  D8 26 B2                   JUMPF_abs              $B226
  $B225  CF                         RETURN
 >$B226  0B                         LOADL_quick   ; inline operand = 11
  $B227  D1                         DEC
  $B228  2B                         STORE_quick   ; inline operand = 11
  $B229  B3                         PUSHL
  $B22A  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B22E  2A                         STORE_quick   ; inline operand = 10
  $B22F  0B                         LOADL_quick   ; inline operand = 11
  $B230  8C 05 7D                   LOADR_imm2             $7D05
  $B233  BB                         ADD
  $B234  D3                         BYTE_DEREF
  $B235  D7 4C B2                   JUMPT_abs              $B24C
  $B238  3A                         PUSH_quick   ; inline operand = 10
  $B239  E9 5A B1 02                CALL_abs_imm1          $B15A (select_inspect_officer) {bytecode}, $02
  $B23D  D7 41 B2                   JUMPT_abs              $B241
  $B240  CF                         RETURN
 >$B241  0B                         LOADL_quick   ; inline operand = 11
  $B242  8C 05 7D                   LOADR_imm2             $7D05
  $B245  BB                         ADD
  $B246  B3                         PUSHL
  $B247  41                         LOADL_qimm   ; inline operand = 1
  $B248  D4                         BYTE_POPSTORE
  $B249  D6 53 B2                   JUMP_abs               $B253
 >$B24C  8D 10                      BYTE_PUSH_imm1         +16
  $B24E  60                         PUSH_qimm   ; inline operand = 0
  $B24F  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
 >$B253  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B256  3A                         PUSH_quick   ; inline operand = 10
  $B257  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B25B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B25E  D8 69 B2                   JUMPF_abs              $B269
  $B261  3A                         PUSH_quick   ; inline operand = 10
  $B262  E9 35 B1 02                CALL_abs_imm1          $B135 (show_province_info) {bytecode}, $02
  $B266  D6 DF B2                   JUMP_abs               $B2DF
 >$B269  8A F1 00                   LOADL_imm2             $00F1
  $B26C  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $B26F  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $B272  8E 3B B2                   PUSH_imm2              $B23B
  $B275  8E F0 00                   PUSH_imm2              $00F0
  $B278  62                         PUSH_qimm   ; inline operand = 2
  $B279  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B27D  61                         PUSH_qimm   ; inline operand = 1
  $B27E  3A                         PUSH_quick   ; inline operand = 10
  $B27F  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B283  3A                         PUSH_quick   ; inline operand = 10
  $B284  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B288  D7 DF B2                   JUMPT_abs              $B2DF
  $B28B  3A                         PUSH_quick   ; inline operand = 10
  $B28C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B290  B3                         PUSHL
  $B291  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B295  D8 DF B2                   JUMPF_abs              $B2DF
  $B298  3A                         PUSH_quick   ; inline operand = 10
  $B299  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B29C  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B2A0  D8 DF B2                   JUMPF_abs              $B2DF
  $B2A3  3A                         PUSH_quick   ; inline operand = 10
  $B2A4  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $B2A8  D8 DF B2                   JUMPF_abs              $B2DF
  $B2AB  67                         PUSH_qimm   ; inline operand = 7
  $B2AC  62                         PUSH_qimm   ; inline operand = 2
  $B2AD  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B2B1  0A                         LOADL_quick   ; inline operand = 10
  $B2B2  8F 10                      BYTE_ADD_imm1          +16
  $B2B4  D3                         BYTE_DEREF
  $B2B5  53                         LOADR_qimm   ; inline operand = 3
  $B2B6  DA                         AND
  $B2B7  D2                         LSHIFT1
  $B2B8  8C F9 BC                   LOADR_imm2             $BCF9
  $B2BB  BB                         ADD
  $B2BC  B0                         DEREF
  $B2BD  B3                         PUSHL
  $B2BE  8E 5E BD                   PUSH_imm2              $BD5E
  $B2C1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B2C5  68                         PUSH_qimm   ; inline operand = 8
  $B2C6  62                         PUSH_qimm   ; inline operand = 2
  $B2C7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B2CB  0A                         LOADL_quick   ; inline operand = 10
  $B2CC  8F 10                      BYTE_ADD_imm1          +16
  $B2CE  D3                         BYTE_DEREF
  $B2CF  53                         LOADR_qimm   ; inline operand = 3
  $B2D0  DA                         AND
  $B2D1  D2                         LSHIFT1
  $B2D2  8C 01 BD                   LOADR_imm2             $BD01
  $B2D5  BB                         ADD
  $B2D6  B0                         DEREF
  $B2D7  B3                         PUSHL
  $B2D8  8E 66 BD                   PUSH_imm2              $BD66
  $B2DB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$B2DF  61                         PUSH_qimm   ; inline operand = 1
  $B2E0  8E FF 00                   PUSH_imm2              $00FF
  $B2E3  61                         PUSH_qimm   ; inline operand = 1
  $B2E4  E9 A8 B1 06                CALL_abs_imm1          $B1A8 (draw_info_box) {bytecode}, $06
  $B2E8  40                         LOADL_qimm   ; inline operand = 0
  $B2E9  28                         STORE_quick   ; inline operand = 8
 >$B2EA  61                         PUSH_qimm   ; inline operand = 1
  $B2EB  38                         PUSH_quick   ; inline operand = 8
  $B2EC  60                         PUSH_qimm   ; inline operand = 0
  $B2ED  E9 A8 B1 06                CALL_abs_imm1          $B1A8 (draw_info_box) {bytecode}, $06
  $B2F1  08                         LOADL_quick   ; inline operand = 8
  $B2F2  D0                         INC
  $B2F3  28                         STORE_quick   ; inline operand = 8
  $B2F4  08                         LOADL_quick   ; inline operand = 8
  $B2F5  54                         LOADR_qimm   ; inline operand = 4
  $B2F6  C6                         UCMPLT
  $B2F7  D7 EA B2                   JUMPT_abs              $B2EA
  $B2FA  8D 10                      BYTE_PUSH_imm1         +16
  $B2FC  60                         PUSH_qimm   ; inline operand = 0
  $B2FD  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $B301  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B304  D8 18 B3                   JUMPF_abs              $B318
  $B307  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B30A  8E 6E BD                   PUSH_imm2              $BD6E (msg_view_another_province)
  $B30D  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B311  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B314  D7 E0 B1                   JUMPT_abs              $B1E0
  $B317  CF                         RETURN
 >$B318  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B31B  40                         LOADL_qimm   ; inline operand = 0
  $B31C  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B31F  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B322  41                         LOADL_qimm   ; inline operand = 1
 >$B323  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$B326  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B329  D8 E0 B1                   JUMPF_abs              $B1E0
  $B32C  60                         PUSH_qimm   ; inline operand = 0
  $B32D  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B330  B3                         PUSHL
  $B331  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B334  B3                         PUSHL
  $B335  E9 A8 B1 06                CALL_abs_imm1          $B1A8 (draw_info_box) {bytecode}, $06
  $B339  8D 15                      BYTE_PUSH_imm1         +21
  $B33B  67                         PUSH_qimm   ; inline operand = 7
  $B33C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B340  8E 85 BD                   PUSH_imm2              $BD85 (msg_view_what)
  $B343  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
 >$B347  60                         PUSH_qimm   ; inline operand = 0
  $B348  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B34C  28                         STORE_quick   ; inline operand = 8
  $B34D  D8 47 B3                   JUMPF_abs              $B347
 >$B350  60                         PUSH_qimm   ; inline operand = 0
  $B351  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B355  D7 50 B3                   JUMPT_abs              $B350
  $B358  61                         PUSH_qimm   ; inline operand = 1
  $B359  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B35C  B3                         PUSHL
  $B35D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B360  B3                         PUSHL
  $B361  E9 A8 B1 06                CALL_abs_imm1          $B1A8 (draw_info_box) {bytecode}, $06
  $B365  08                         LOADL_quick   ; inline operand = 8
  $B366  D9 06 00 01 00 83 B3 02 00 BA B3 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$B383 2=>$B3BA 16=>$B3D9 32=>$B3E0 64=>$B3E4 128=>$B3FF default=>$B326
 >$B383  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B386  D8 8A B3                   JUMPF_abs              $B38A
  $B389  CF                         RETURN
 >$B38A  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B38D  D9 03 00 01 00 9E B3 02 00 A9 B3 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$B39E 2=>$B3A9 3=>$B3B2 default=>$B3B6
 >$B39E  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B3A1  3A                         PUSH_quick   ; inline operand = 10
  $B3A2  E9 EB AB 02                CALL_abs_imm1          $ABEB (cmd_view_officer) {bytecode}, $02
  $B3A6  D6 26 B3                   JUMP_abs               $B326
 >$B3A9  60                         PUSH_qimm   ; inline operand = 0
 >$B3AA  3A                         PUSH_quick   ; inline operand = 10
  $B3AB  E9 55 AE 04                CALL_abs_imm1          $AE55 (list_province_officers) {bytecode}, $04
  $B3AF  D6 26 B3                   JUMP_abs               $B326
 >$B3B2  61                         PUSH_qimm   ; inline operand = 1
  $B3B3  D6 AA B3                   JUMP_abs               $B3AA
 >$B3B6  40                         LOADL_qimm   ; inline operand = 0
  $B3B7  D6 23 B3                   JUMP_abs               $B323
 >$B3BA  8A F1 00                   LOADL_imm2             $00F1
  $B3BD  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $B3C0  40                         LOADL_qimm   ; inline operand = 0
  $B3C1  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $B3C4  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B3C7  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B3CA  AC F7 96                   CALL_abs               $96F7 (blink_wait_selection) {native}
  $B3CD  60                         PUSH_qimm   ; inline operand = 0
  $B3CE  3A                         PUSH_quick   ; inline operand = 10
  $B3CF  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B3D3  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B3D6  D6 26 B3                   JUMP_abs               $B326
 >$B3D9  40                         LOADL_qimm   ; inline operand = 0
 >$B3DA  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B3DD  D6 26 B3                   JUMP_abs               $B326
 >$B3E0  41                         LOADL_qimm   ; inline operand = 1
  $B3E1  D6 DA B3                   JUMP_abs               $B3DA
 >$B3E4  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B3E7  D8 F1 B3                   JUMPF_abs              $B3F1
  $B3EA  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B3ED  D1                         DEC
  $B3EE  D6 F9 B3                   JUMP_abs               $B3F9
 >$B3F1  40                         LOADL_qimm   ; inline operand = 0
  $B3F2  D6 F9 B3                   JUMP_abs               $B3F9
 >$B3F5  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B3F8  D0                         INC
 >$B3F9  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B3FC  D6 26 B3                   JUMP_abs               $B326
 >$B3FF  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B402  53                         LOADR_qimm   ; inline operand = 3
  $B403  C6                         UCMPLT
  $B404  D7 F5 B3                   JUMPT_abs              $B3F5
  $B407  43                         LOADL_qimm   ; inline operand = 3
  $B408  D6 F9 B3                   JUMP_abs               $B3F9

; ============================================================
; sub $B40B   (frame_off=+0, body @ $B410)
; ============================================================
  $B410  A0 0B 00                   BYTE_LOADL_far         $000B
  $B413  D5 00 00 05 00 50 B4 24 B4 33 B4 3B ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$B424 1=>$B433 2=>$B43B 3=>$B444 4=>$B44D default=>$B450
 >$B424  AC DB B1                   CALL_abs               $B1DB (browse_provinces_loop) {bytecode}
  $B427  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B42A  61                         PUSH_qimm   ; inline operand = 1
  $B42B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B42E  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B432  CF                         RETURN
 >$B433  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B436  E9 EB AB 02                CALL_abs_imm1          $ABEB (cmd_view_officer) {bytecode}, $02
  $B43A  CF                         RETURN
 >$B43B  60                         PUSH_qimm   ; inline operand = 0
  $B43C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B43F  E9 55 AE 04                CALL_abs_imm1          $AE55 (list_province_officers) {bytecode}, $04
  $B443  CF                         RETURN
 >$B444  61                         PUSH_qimm   ; inline operand = 1
  $B445  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B448  E9 55 AE 04                CALL_abs_imm1          $AE55 (list_province_officers) {bytecode}, $04
  $B44C  CF                         RETURN
 >$B44D  AC 01 AD                   CALL_abs               $AD01 (list_ruler_provinces) {bytecode}
 >$B450  CF                         RETURN

; ============================================================
; sub $B451   (frame_off=-6, body @ $B456)
; ============================================================
  $B456  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B459  8C F0 00                   LOADR_imm2             $00F0
  $B45C  DA                         AND
  $B45D  54                         LOADR_qimm   ; inline operand = 4
  $B45E  BE                         URSHIFT
  $B45F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B462  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B465  5F                         LOADR_qimm   ; inline operand = 15
  $B466  DA                         AND
  $B467  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B46A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B46D  D9 05 00 00 00 8A B4 02 00 86 B4 03 ... SWITCH_noncontig       count=5   ; .table 5 (key,target) + default (noncontiguous); SWITCH 0=>$B48A 2=>$B486 3=>$B4C6 4=>$B4BB 14=>$B527 default=>$B52B
 >$B486  AC 2D A5                   CALL_abs               $A52D (cmd_train_martial) {bytecode}
  $B489  CF                         RETURN
 >$B48A  40                         LOADL_qimm   ; inline operand = 0
  $B48B  2A                         STORE_quick   ; inline operand = 10
 >$B48C  0A                         LOADL_quick   ; inline operand = 10
  $B48D  8C 05 7D                   LOADR_imm2             $7D05
  $B490  BB                         ADD
  $B491  B3                         PUSHL
  $B492  3A                         PUSH_quick   ; inline operand = 10
  $B493  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B497  B3                         PUSHL
  $B498  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B49B  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B49F  D8 A6 B4                   JUMPF_abs              $B4A6
  $B4A2  41                         LOADL_qimm   ; inline operand = 1
  $B4A3  D6 A7 B4                   JUMP_abs               $B4A7
 >$B4A6  40                         LOADL_qimm   ; inline operand = 0
 >$B4A7  D4                         BYTE_POPSTORE
  $B4A8  0A                         LOADL_quick   ; inline operand = 10
  $B4A9  D0                         INC
  $B4AA  2A                         STORE_quick   ; inline operand = 10
  $B4AB  0A                         LOADL_quick   ; inline operand = 10
  $B4AC  8B 29                      BYTE_LOADR_imm1        +41
  $B4AE  C6                         UCMPLT
  $B4AF  D7 8C B4                   JUMPT_abs              $B48C
  $B4B2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4B5  B3                         PUSHL
  $B4B6  E9 0B B4 02                CALL_abs_imm1          $B40B (dispatch_info_command) {bytecode}, $02
  $B4BA  CF                         RETURN
 >$B4BB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4BE  D2                         LSHIFT1
  $B4BF  8C 90 BD                   LOADR_imm2             $BD90
  $B4C2  BB                         ADD
  $B4C3  B0                         DEREF
  $B4C4  DD                         CALLPTR
  $B4C5  CF                         RETURN
 >$B4C6  60                         PUSH_qimm   ; inline operand = 0
  $B4C7  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $B4CB  D8 CF B4                   JUMPF_abs              $B4CF
  $B4CE  CF                         RETURN
 >$B4CF  AC 01 8F                   CALL_abs               $8F01 (is_officer_captive) {native}
  $B4D2  D7 DC B4                   JUMPT_abs              $B4DC
  $B4D5  8D 21                      BYTE_PUSH_imm1         +33
  $B4D7  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B4DB  CF                         RETURN
 >$B4DC  41                         LOADL_qimm   ; inline operand = 1
  $B4DD  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B4E0  8D 1A                      BYTE_PUSH_imm1         +26
  $B4E2  60                         PUSH_qimm   ; inline operand = 0
  $B4E3  63                         PUSH_qimm   ; inline operand = 3
  $B4E4  61                         PUSH_qimm   ; inline operand = 1
  $B4E5  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B4E8  8E 75 BB                   PUSH_imm2              $BB75
  $B4EB  8E E0 00                   PUSH_imm2              $00E0
  $B4EE  62                         PUSH_qimm   ; inline operand = 2
  $B4EF  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B4F3  B3                         PUSHL
  $B4F4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4F7  53                         LOADR_qimm   ; inline operand = 3
  $B4F8  C0                         CMPEQ
  $B4F9  D8 00 B5                   JUMPF_abs              $B500
  $B4FC  46                         LOADL_qimm   ; inline operand = 6
  $B4FD  D6 01 B5                   JUMP_abs               $B501
 >$B500  40                         LOADL_qimm   ; inline operand = 0
 >$B501  B3                         PUSHL
  $B502  8E 56 B3                   PUSH_imm2              $B356
  $B505  8E E0 00                   PUSH_imm2              $00E0
  $B508  62                         PUSH_qimm   ; inline operand = 2
  $B509  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B50D  29                         STORE_quick   ; inline operand = 9
  $B50E  09                         LOADL_quick   ; inline operand = 9
  $B50F  D8 1E B5                   JUMPF_abs              $B51E
  $B512  39                         PUSH_quick   ; inline operand = 9
  $B513  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B516  D2                         LSHIFT1
  $B517  8C 98 BD                   LOADR_imm2             $BD98
  $B51A  BB                         ADD
  $B51B  B0                         DEREF
  $B51C  EA 02                      CALLPTR_imm1           $02
 >$B51E  60                         PUSH_qimm   ; inline operand = 0
  $B51F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B522  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B526  CF                         RETURN
 >$B527  AC 73 B8                   CALL_abs               $B873 (ai_run_subject_province) {bytecode}
  $B52A  CF                         RETURN
 >$B52B  CF                         RETURN

; ============================================================
; sub $B52C   (frame_off=-6, body @ $B531)
; ============================================================
  $B531  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B534  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B538  2B                         STORE_quick   ; inline operand = 11
  $B539  3B                         PUSH_quick   ; inline operand = 11
  $B53A  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B53E  D8 FD B5                   JUMPF_abs              $B5FD
  $B541  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B544  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $B548  D7 FD B5                   JUMPT_abs              $B5FD
  $B54B  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B54E  60                         PUSH_qimm   ; inline operand = 0
  $B54F  0B                         LOADL_quick   ; inline operand = 11
  $B550  B0                         DEREF
  $B551  B3                         PUSHL
  $B552  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B556  B3                         PUSHL
  $B557  8E A0 BD                   PUSH_imm2              $BDA0 (msg_master)
  $B55A  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B55E  60                         PUSH_qimm   ; inline operand = 0
  $B55F  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B562  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B566  B3                         PUSHL
  $B567  8E AC BD                   PUSH_imm2              $BDAC (msg_s_army)
  $B56A  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B56E  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B571  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B574  BC                         SUB
  $B575  8B 19                      BYTE_LOADR_imm1        +25
  $B577  B8                         UDIV
  $B578  D0                         INC
  $B579  B3                         PUSHL
  $B57A  8E B7 BD                   PUSH_imm2              $BDB7
  $B57D  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B581  8D 5A                      BYTE_PUSH_imm1         +90
  $B583  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $B587  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B58A  8D 16                      BYTE_PUSH_imm1         +22
  $B58C  67                         PUSH_qimm   ; inline operand = 7
  $B58D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B591  60                         PUSH_qimm   ; inline operand = 0
  $B592  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B595  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B599  B3                         PUSHL
  $B59A  8E D0 BD                   PUSH_imm2              $BDD0 (msg_we_estimate_that_s_army)
  $B59D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B5A1  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $B5A4  B3                         PUSHL
  $B5A5  8E EC BD                   PUSH_imm2              $BDEC (msg_has_brought_generals)
  $B5A8  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B5AC  AA 70 7D                   PUSH_abs               $7D70 (transfer_gold)
  $B5AF  AA 6C 7D                   PUSH_abs               $7D6C (transfer_troops)
  $B5B2  8E 06 BE                   PUSH_imm2              $BE06 (msg_soldiers_and_rice)
  $B5B5  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $B5B9  DE FA FF                   LEAL_far               $FFFA
  $B5BC  B3                         PUSHL
  $B5BD  DE FB FF                   LEAL_far               $FFFB
  $B5C0  B3                         PUSHL
  $B5C1  8E BA B9                   PUSH_imm2              $B9BA
  $B5C4  8E E0 00                   PUSH_imm2              $00E0
  $B5C7  62                         PUSH_qimm   ; inline operand = 2
  $B5C8  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B5CC  64                         PUSH_qimm   ; inline operand = 4
  $B5CD  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5D0  B3                         PUSHL
  $B5D1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5D4  B3                         PUSHL
  $B5D5  8E 6F AB                   PUSH_imm2              $AB6F
  $B5D8  8E E0 00                   PUSH_imm2              $00E0
  $B5DB  62                         PUSH_qimm   ; inline operand = 2
  $B5DC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B5E0  60                         PUSH_qimm   ; inline operand = 0
  $B5E1  60                         PUSH_qimm   ; inline operand = 0
  $B5E2  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B5E6  8E 1F BE                   PUSH_imm2              $BE1F (msg_request_reinforce_ments)
  $B5E9  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B5ED  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B5F0  D8 F8 B5                   JUMPF_abs              $B5F8
  $B5F3  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $B5F6  41                         LOADL_qimm   ; inline operand = 1
  $B5F7  CF                         RETURN
 >$B5F8  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
 >$B5FB  40                         LOADL_qimm   ; inline operand = 0
  $B5FC  CF                         RETURN
 >$B5FD  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B600  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B604  2A                         STORE_quick   ; inline operand = 10
  $B605  0A                         LOADL_quick   ; inline operand = 10
  $B606  52                         LOADR_qimm   ; inline operand = 2
  $B607  BE                         URSHIFT
  $B608  B3                         PUSHL
  $B609  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $B60C  55                         LOADR_qimm   ; inline operand = 5
  $B60D  B8                         UDIV
  $B60E  B4                         POPR
  $B60F  C8                         UCMPGT
  $B610  D8 FB B5                   JUMPF_abs              $B5FB
  $B613  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B616  7A                         ADD_qimm   ; inline operand = 10
  $B617  B0                         DEREF
  $B618  51                         LOADR_qimm   ; inline operand = 1
  $B619  BE                         URSHIFT
  $B61A  B3                         PUSHL
  $B61B  0A                         LOADL_quick   ; inline operand = 10
  $B61C  B4                         POPR
  $B61D  C6                         UCMPLT
  $B61E  D8 FB B5                   JUMPF_abs              $B5FB
  $B621  41                         LOADL_qimm   ; inline operand = 1
  $B622  CF                         RETURN

; ============================================================
; sub $B623   (frame_off=-4, body @ $B628)
; ============================================================
  $B628  60                         PUSH_qimm   ; inline operand = 0
  $B629  8E F6 BA                   PUSH_imm2              $BAF6
  $B62C  8E E0 00                   PUSH_imm2              $00E0
  $B62F  62                         PUSH_qimm   ; inline operand = 2
  $B630  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B634  8A BF 7B                   LOADL_imm2             $7BBF (ruler_work_list)
  $B637  D6 ED B6                   JUMP_abs               $B6ED
 >$B63A  3A                         PUSH_quick   ; inline operand = 10
  $B63B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B63E  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $B642  D8 EB B6                   JUMPF_abs              $B6EB
  $B645  0A                         LOADL_quick   ; inline operand = 10
  $B646  1C                         LOADR_quick   ; inline operand = 12
  $B647  C0                         CMPEQ
  $B648  D7 EB B6                   JUMPT_abs              $B6EB
  $B64B  3A                         PUSH_quick   ; inline operand = 10
  $B64C  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $B650  D8 EB B6                   JUMPF_abs              $B6EB
  $B653  3A                         PUSH_quick   ; inline operand = 10
  $B654  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B658  D8 5F B6                   JUMPF_abs              $B65F
  $B65B  40                         LOADL_qimm   ; inline operand = 0
  $B65C  D6 60 B6                   JUMP_abs               $B660
 >$B65F  41                         LOADL_qimm   ; inline operand = 1
 >$B660  B3                         PUSHL
  $B661  3A                         PUSH_quick   ; inline operand = 10
  $B662  E9 A1 96 04                CALL_abs_imm1          $96A1 (build_target_province_list) {native}, $04
  $B666  D8 EB B6                   JUMPF_abs              $B6EB
  $B669  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B66C  3A                         PUSH_quick   ; inline operand = 10
  $B66D  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B671  D7 A2 B6                   JUMPT_abs              $B6A2
  $B674  60                         PUSH_qimm   ; inline operand = 0
  $B675  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B678  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B67C  B3                         PUSHL
  $B67D  8E 3B BE                   PUSH_imm2              $BE3B
  $B680  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B684  60                         PUSH_qimm   ; inline operand = 0
  $B685  3D                         PUSH_quick   ; inline operand = 13
  $B686  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B68A  B3                         PUSHL
  $B68B  8E 3F BE                   PUSH_imm2              $BE3F (msg_has_sent)
  $B68E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B692  60                         PUSH_qimm   ; inline operand = 0
  $B693  0A                         LOADL_quick   ; inline operand = 10
  $B694  B0                         DEREF
  $B695  B3                         PUSHL
  $B696  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B69A  B3                         PUSHL
  $B69B  8E 4C BE                   PUSH_imm2              $BE4C (msg_to_for_reinforcements_w)
  $B69E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$B6A2  45                         LOADL_qimm   ; inline operand = 5
  $B6A3  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $B6A6  0D                         LOADL_quick   ; inline operand = 13
  $B6A7  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $B6AA  0A                         LOADL_quick   ; inline operand = 10
  $B6AB  72                         ADD_qimm   ; inline operand = 2
  $B6AC  B0                         DEREF
  $B6AD  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B6B0  3D                         PUSH_quick   ; inline operand = 13
  $B6B1  3A                         PUSH_quick   ; inline operand = 10
  $B6B2  E9 71 86 04                CALL_abs_imm1          $8671 (score_develop_arms) {native}, $04
  $B6B6  B3                         PUSHL
  $B6B7  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B6BB  D8 C2 B6                   JUMPF_abs              $B6C2
  $B6BE  40                         LOADL_qimm   ; inline operand = 0
  $B6BF  D6 C3 B6                   JUMP_abs               $B6C3
 >$B6C2  41                         LOADL_qimm   ; inline operand = 1
 >$B6C3  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $B6C6  3D                         PUSH_quick   ; inline operand = 13
  $B6C7  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B6CA  8E C1 AA                   PUSH_imm2              $AAC1
  $B6CD  8E E0 00                   PUSH_imm2              $00E0
  $B6D0  62                         PUSH_qimm   ; inline operand = 2
  $B6D1  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B6D5  8D 64                      BYTE_PUSH_imm1         +100
  $B6D7  0D                         LOADL_quick   ; inline operand = 13
  $B6D8  7C                         ADD_qimm   ; inline operand = 12
  $B6D9  B4                         POPR
  $B6DA  B3                         PUSHL
  $B6DB  B0                         DEREF
  $B6DC  B5                         MULT
  $B6DD  B1                         POPSTORE
  $B6DE  3D                         PUSH_quick   ; inline operand = 13
  $B6DF  40                         LOADL_qimm   ; inline operand = 0
  $B6E0  B1                         POPSTORE
  $B6E1  0D                         LOADL_quick   ; inline operand = 13
  $B6E2  A8 5D 7C                   STORE_abs              $7C5D (captured_commander)
  $B6E5  42                         LOADL_qimm   ; inline operand = 2
  $B6E6  A9 2B 7C                   BYTE_STORE_abs         $7C2B
  $B6E9  41                         LOADL_qimm   ; inline operand = 1
  $B6EA  CF                         RETURN
 >$B6EB  0B                         LOADL_quick   ; inline operand = 11
  $B6EC  72                         ADD_qimm   ; inline operand = 2
 >$B6ED  2B                         STORE_quick   ; inline operand = 11
  $B6EE  0B                         LOADL_quick   ; inline operand = 11
  $B6EF  B0                         DEREF
  $B6F0  2A                         STORE_quick   ; inline operand = 10
  $B6F1  D7 3A B6                   JUMPT_abs              $B63A
  $B6F4  40                         LOADL_qimm   ; inline operand = 0
  $B6F5  CF                         RETURN

; ============================================================
; sub $B6F6   (frame_off=-8, body @ $B6FB)
; ============================================================
  $B6FB  A4 07 7C                   LOADL_abs              $7C07 (conquest_target_prov)
  $B6FE  2B                         STORE_quick   ; inline operand = 11
  $B6FF  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B702  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B706  D7 0E B7                   JUMPT_abs              $B70E
  $B709  63                         PUSH_qimm   ; inline operand = 3
  $B70A  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
 >$B70E  8A 11 27                   LOADL_imm2             $2711
  $B711  28                         STORE_quick   ; inline operand = 8
  $B712  40                         LOADL_qimm   ; inline operand = 0
  $B713  29                         STORE_quick   ; inline operand = 9
  $B714  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B717  72                         ADD_qimm   ; inline operand = 2
  $B718  B0                         DEREF
  $B719  D6 33 B7                   JUMP_abs               $B733
 >$B71C  3A                         PUSH_quick   ; inline operand = 10
  $B71D  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $B721  D8 32 B7                   JUMPF_abs              $B732
  $B724  0A                         LOADL_quick   ; inline operand = 10
  $B725  7C                         ADD_qimm   ; inline operand = 12
  $B726  B0                         DEREF
  $B727  18                         LOADR_quick   ; inline operand = 8
  $B728  C6                         UCMPLT
  $B729  D8 32 B7                   JUMPF_abs              $B732
  $B72C  0A                         LOADL_quick   ; inline operand = 10
  $B72D  29                         STORE_quick   ; inline operand = 9
  $B72E  0A                         LOADL_quick   ; inline operand = 10
  $B72F  7C                         ADD_qimm   ; inline operand = 12
  $B730  B0                         DEREF
  $B731  28                         STORE_quick   ; inline operand = 8
 >$B732  0A                         LOADL_quick   ; inline operand = 10
 >$B733  B0                         DEREF
  $B734  2A                         STORE_quick   ; inline operand = 10
  $B735  0A                         LOADL_quick   ; inline operand = 10
  $B736  D7 1C B7                   JUMPT_abs              $B71C
  $B739  09                         LOADL_quick   ; inline operand = 9
  $B73A  D7 4A B7                   JUMPT_abs              $B74A
  $B73D  A5 FD 7B                   BYTE_LOADL_abs         $7BFD (ai_recruit_flag)
  $B740  D7 48 B7                   JUMPT_abs              $B748
  $B743  67                         PUSH_qimm   ; inline operand = 7
  $B744  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
 >$B748  40                         LOADL_qimm   ; inline operand = 0
  $B749  CF                         RETURN
 >$B74A  A5 FD 7B                   BYTE_LOADL_abs         $7BFD (ai_recruit_flag)
  $B74D  D7 5D B7                   JUMPT_abs              $B75D
  $B750  3B                         PUSH_quick   ; inline operand = 11
  $B751  8E 0C AE                   PUSH_imm2              $AE0C
  $B754  8E E2 00                   PUSH_imm2              $00E2
  $B757  62                         PUSH_qimm   ; inline operand = 2
  $B758  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B75C  CF                         RETURN
 >$B75D  39                         PUSH_quick   ; inline operand = 9
  $B75E  3B                         PUSH_quick   ; inline operand = 11
  $B75F  E9 23 B6 04                CALL_abs_imm1          $B623 (ai_offer_officer_to_lord) {bytecode}, $04
  $B763  CF                         RETURN

; ============================================================
; sub $B764   (frame_off=-3, body @ $B769)
; ============================================================
  $B769  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B76C  8F 1E                      BYTE_ADD_imm1          +30
  $B76E  D3                         BYTE_DEREF
  $B76F  8B 22                      BYTE_LOADR_imm1        +34
  $B771  B5                         MULT
  $B772  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B775  BB                         ADD
  $B776  2B                         STORE_quick   ; inline operand = 11
  $B777  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B77A  8F 1E                      BYTE_ADD_imm1          +30
  $B77C  B3                         PUSHL
  $B77D  8A FF 00                   LOADL_imm2             $00FF
  $B780  D4                         BYTE_POPSTORE
  $B781  8E F7 00                   PUSH_imm2              $00F7
  $B784  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B787  77                         ADD_qimm   ; inline operand = 7
  $B788  B4                         POPR
  $B789  B3                         PUSHL
  $B78A  D3                         BYTE_DEREF
  $B78B  DA                         AND
  $B78C  D4                         BYTE_POPSTORE
  $B78D  3B                         PUSH_quick   ; inline operand = 11
  $B78E  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B792  D8 C8 B7                   JUMPF_abs              $B7C8
  $B795  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B798  60                         PUSH_qimm   ; inline operand = 0
  $B799  0B                         LOADL_quick   ; inline operand = 11
  $B79A  B0                         DEREF
  $B79B  B3                         PUSHL
  $B79C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B7A0  B3                         PUSHL
  $B7A1  8E 68 BE                   PUSH_imm2              $BE68 (msg_master_be68)
  $B7A4  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B7A8  60                         PUSH_qimm   ; inline operand = 0
  $B7A9  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B7AC  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B7B0  B3                         PUSHL
  $B7B1  8E 74 BE                   PUSH_imm2              $BE74 (msg_our_ally)
  $B7B4  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B7B8  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B7BB  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B7BF  D0                         INC
  $B7C0  B3                         PUSHL
  $B7C1  8E 81 BE                   PUSH_imm2              $BE81 (msg_has_attacked_province_w)
  $B7C4  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
 >$B7C8  40                         LOADL_qimm   ; inline operand = 0
  $B7C9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B7CC  60                         PUSH_qimm   ; inline operand = 0
  $B7CD  3B                         PUSH_quick   ; inline operand = 11
  $B7CE  E9 A1 96 04                CALL_abs_imm1          $96A1 (build_target_province_list) {native}, $04
  $B7D2  D7 E5 B7                   JUMPT_abs              $B7E5
  $B7D5  3B                         PUSH_quick   ; inline operand = 11
  $B7D6  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B7DA  D8 13 B8                   JUMPF_abs              $B813
  $B7DD  65                         PUSH_qimm   ; inline operand = 5
  $B7DE  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B7E2  D6 13 B8                   JUMP_abs               $B813
 >$B7E5  3B                         PUSH_quick   ; inline operand = 11
  $B7E6  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B7EA  D8 04 B8                   JUMPF_abs              $B804
  $B7ED  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B7F0  8E 9C BE                   PUSH_imm2              $BE9C (msg_send_troops_as_promised)
  $B7F3  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B7F7  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B7FA  D8 13 B8                   JUMPF_abs              $B813
  $B7FD  3B                         PUSH_quick   ; inline operand = 11
  $B7FE  8E BC AD                   PUSH_imm2              $ADBC
  $B801  D6 08 B8                   JUMP_abs               $B808
 >$B804  3B                         PUSH_quick   ; inline operand = 11
  $B805  8E EE AC                   PUSH_imm2              $ACEE
 >$B808  8E E2 00                   PUSH_imm2              $00E2
  $B80B  62                         PUSH_qimm   ; inline operand = 2
  $B80C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B810  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B813  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B816  D7 29 B8                   JUMPT_abs              $B829
  $B819  8D FB                      BYTE_PUSH_imm1         -5
  $B81B  3B                         PUSH_quick   ; inline operand = 11
  $B81C  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $B820  65                         PUSH_qimm   ; inline operand = 5
  $B821  3B                         PUSH_quick   ; inline operand = 11
  $B822  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B825  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
 >$B829  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B82C  CF                         RETURN

; ============================================================
; sub $B82D   (frame_off=-8, body @ $B832)
; ============================================================
  $B832  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B835  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B839  2A                         STORE_quick   ; inline operand = 10
  $B83A  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B83D  2B                         STORE_quick   ; inline operand = 11
  $B83E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B841  29                         STORE_quick   ; inline operand = 9
  $B842  A4 2C 78                   LOADL_abs              $782C (active_lord)
  $B845  28                         STORE_quick   ; inline operand = 8
  $B846  0A                         LOADL_quick   ; inline operand = 10
  $B847  A8 2A 78                   STORE_abs              $782A (active_ruler)
  $B84A  0A                         LOADL_quick   ; inline operand = 10
  $B84B  B0                         DEREF
  $B84C  A8 2C 78                   STORE_abs              $782C (active_lord)
  $B84F  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B852  A8 2F 78                   STORE_abs              $782F (active_record)
  $B855  AC F6 B6                   CALL_abs               $B6F6 (ai_choose_transport_officer) {bytecode}
  $B858  D8 66 B8                   JUMPF_abs              $B866
  $B85B  8E 31 B2                   PUSH_imm2              $B231
  $B85E  8E E3 00                   PUSH_imm2              $00E3
  $B861  62                         PUSH_qimm   ; inline operand = 2
  $B862  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$B866  0B                         LOADL_quick   ; inline operand = 11
  $B867  A8 2A 78                   STORE_abs              $782A (active_ruler)
  $B86A  08                         LOADL_quick   ; inline operand = 8
  $B86B  A8 2C 78                   STORE_abs              $782C (active_lord)
  $B86E  09                         LOADL_quick   ; inline operand = 9
  $B86F  A8 2F 78                   STORE_abs              $782F (active_record)
  $B872  CF                         RETURN

; ============================================================
; sub $B873   (frame_off=-1, body @ $B878)
; ============================================================
  $B878  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B87B  8F 1E                      BYTE_ADD_imm1          +30
  $B87D  D3                         BYTE_DEREF
  $B87E  8C FF 00                   LOADR_imm2             $00FF
  $B881  C1                         CMPNE
  $B882  D8 9B B8                   JUMPF_abs              $B89B
  $B885  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B888  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B88C  B3                         PUSHL
  $B88D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B890  8F 1F                      BYTE_ADD_imm1          +31
  $B892  D3                         BYTE_DEREF
  $B893  B4                         POPR
  $B894  C0                         CMPEQ
  $B895  D8 9B B8                   JUMPF_abs              $B89B
  $B898  AC 64 B7                   CALL_abs               $B764 (ai_execute_strategy_target) {bytecode}
 >$B89B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B89E  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $B8A1  AC 2C B5                   CALL_abs               $B52C (confirm_surrender_offer) {bytecode}
  $B8A4  D8 AA B8                   JUMPF_abs              $B8AA
  $B8A7  AC 2D B8                   CALL_abs               $B82D (ai_run_governor_turn) {bytecode}
 >$B8AA  40                         LOADL_qimm   ; inline operand = 0
  $B8AB  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $B8AE  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B8B1  78                         ADD_qimm   ; inline operand = 8
  $B8B2  B3                         PUSHL
  $B8B3  40                         LOADL_qimm   ; inline operand = 0
  $B8B4  B1                         POPSTORE
  $B8B5  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B8B8  7A                         ADD_qimm   ; inline operand = 10
  $B8B9  B3                         PUSHL
  $B8BA  40                         LOADL_qimm   ; inline operand = 0
  $B8BB  B1                         POPSTORE
  $B8BC  CF                         RETURN

