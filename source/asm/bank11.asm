VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 11
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 11: found 51 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-2, body @ $A008)
; ============================================================
  $A008  A0 0B 00                   BYTE_LOADL_far         $000B
  $A00B  59                         LOADR_qimm   ; inline operand = 9
  $A00C  B5                         MULT
  $A00D  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $A010  BB                         ADD
  $A011  B0                         DEREF
  $A012  B0                         DEREF
  $A013  2B                         STORE_quick   ; inline operand = 11
  $A014  8E AA A5                   PUSH_imm2              $A5AA
  $A017  8E F4 00                   PUSH_imm2              $00F4
  $A01A  62                         PUSH_qimm   ; inline operand = 2
  $A01B  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A01F  61                         PUSH_qimm   ; inline operand = 1
  $A020  3B                         PUSH_quick   ; inline operand = 11
  $A021  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A025  B3                         PUSHL
  $A026  8E 6E BB                   PUSH_imm2              $BB6E (msg_master)
  $A029  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A02D  CF                         RETURN

; ============================================================
; sub $A02E   (frame_off=+0, body @ $A033)
; ============================================================
  $A033  CF                         RETURN

; ============================================================
; sub $A034   (frame_off=+0, body @ $A039)
; ============================================================
  $A039  CF                         RETURN

; ============================================================
; sub $A03A   (frame_off=-1, body @ $A03F)
; ============================================================
  $A03F  A0 0F 00                   BYTE_LOADL_far         $000F
  $A042  D8 50 A0                   JUMPF_abs              $A050
  $A045  3C                         PUSH_quick   ; inline operand = 12
  $A046  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A04A  D8 50 A0                   JUMPF_abs              $A050
  $A04D  0C                         LOADL_quick   ; inline operand = 12
  $A04E  B0                         DEREF
  $A04F  2C                         STORE_quick   ; inline operand = 12
 >$A050  41                         LOADL_qimm   ; inline operand = 1
  $A051  D6 5B A0                   JUMP_abs               $A05B
 >$A054  0C                         LOADL_quick   ; inline operand = 12
  $A055  B0                         DEREF
  $A056  2C                         STORE_quick   ; inline operand = 12
  $A057  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A05A  D0                         INC
 >$A05B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A05E  A0 0D 00                   BYTE_LOADL_far         $000D
  $A061  B3                         PUSHL
  $A062  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A065  B4                         POPR
  $A066  C6                         UCMPLT
  $A067  D7 54 A0                   JUMPT_abs              $A054
  $A06A  0C                         LOADL_quick   ; inline operand = 12
  $A06B  CF                         RETURN

; ============================================================
; sub $A06C   (frame_off=-6, body @ $A071)
; ============================================================
  $A071  40                         LOADL_qimm   ; inline operand = 0
  $A072  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A075  41                         LOADL_qimm   ; inline operand = 1
  $A076  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A079  D6 C1 A0                   JUMP_abs               $A0C1
 >$A07C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A07F  D2                         LSHIFT1
  $A080  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A083  BB                         ADD
  $A084  B0                         DEREF
  $A085  2A                         STORE_quick   ; inline operand = 10
  $A086  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A089  D2                         LSHIFT1
  $A08A  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A08D  BB                         ADD
  $A08E  B0                         DEREF
  $A08F  29                         STORE_quick   ; inline operand = 9
  $A090  39                         PUSH_quick   ; inline operand = 9
  $A091  3A                         PUSH_quick   ; inline operand = 10
  $A092  8E D2 AF                   PUSH_imm2              $AFD2
  $A095  8E E9 00                   PUSH_imm2              $00E9
  $A098  62                         PUSH_qimm   ; inline operand = 2
  $A099  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A09D  D7 AF A0                   JUMPT_abs              $A0AF
  $A0A0  3A                         PUSH_quick   ; inline operand = 10
  $A0A1  8E E9 A7                   PUSH_imm2              $A7E9
  $A0A4  8E EA 00                   PUSH_imm2              $00EA
  $A0A7  62                         PUSH_qimm   ; inline operand = 2
  $A0A8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A0AC  D8 B1 A0                   JUMPF_abs              $A0B1
 >$A0AF  41                         LOADL_qimm   ; inline operand = 1
  $A0B0  CF                         RETURN
 >$A0B1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A0B4  D0                         INC
  $A0B5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A0B8  D1                         DEC
  $A0B9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A0BC  D1                         DEC
  $A0BD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A0C0  D0                         INC
 >$A0C1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A0C4  52                         LOADR_qimm   ; inline operand = 2
  $A0C5  C6                         UCMPLT
  $A0C6  D7 7C A0                   JUMPT_abs              $A07C
  $A0C9  40                         LOADL_qimm   ; inline operand = 0
  $A0CA  CF                         RETURN

; ============================================================
; sub $A0CB   (frame_off=-8, body @ $A0D0)
; ============================================================
  $A0D0  A0 0B 00                   BYTE_LOADL_far         $000B
  $A0D3  D7 DA A0                   JUMPT_abs              $A0DA
  $A0D6  41                         LOADL_qimm   ; inline operand = 1
  $A0D7  D6 DB A0                   JUMP_abs               $A0DB
 >$A0DA  40                         LOADL_qimm   ; inline operand = 0
 >$A0DB  D2                         LSHIFT1
  $A0DC  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A0DF  BB                         ADD
  $A0E0  B0                         DEREF
  $A0E1  2A                         STORE_quick   ; inline operand = 10
  $A0E2  A0 0B 00                   BYTE_LOADL_far         $000B
  $A0E5  59                         LOADR_qimm   ; inline operand = 9
  $A0E6  B5                         MULT
  $A0E7  8C F9 7B                   LOADR_imm2             $7BF9
  $A0EA  BB                         ADD
  $A0EB  B0                         DEREF
  $A0EC  29                         STORE_quick   ; inline operand = 9
  $A0ED  A0 0D 00                   BYTE_LOADL_far         $000D
  $A0F0  D8 05 A1                   JUMPF_abs              $A105
  $A0F3  09                         LOADL_quick   ; inline operand = 9
  $A0F4  75                         ADD_qimm   ; inline operand = 5
  $A0F5  D3                         BYTE_DEREF
  $A0F6  B3                         PUSHL
  $A0F7  0A                         LOADL_quick   ; inline operand = 10
  $A0F8  75                         ADD_qimm   ; inline operand = 5
  $A0F9  D3                         BYTE_DEREF
  $A0FA  8F 13                      BYTE_ADD_imm1          +19
  $A0FC  B4                         POPR
  $A0FD  C6                         UCMPLT
  $A0FE  D8 05 A1                   JUMPF_abs              $A105
  $A101  09                         LOADL_quick   ; inline operand = 9
  $A102  D6 07 A1                   JUMP_abs               $A107
 >$A105  09                         LOADL_quick   ; inline operand = 9
  $A106  B0                         DEREF
 >$A107  2B                         STORE_quick   ; inline operand = 11
  $A108  A0 0D 00                   BYTE_LOADL_far         $000D
  $A10B  D8 1D A1                   JUMPF_abs              $A11D
  $A10E  8D 4A                      BYTE_PUSH_imm1         +74
  $A110  0A                         LOADL_quick   ; inline operand = 10
  $A111  75                         ADD_qimm   ; inline operand = 5
  $A112  D3                         BYTE_DEREF
  $A113  8F 14                      BYTE_ADD_imm1          +20
  $A115  B3                         PUSHL
  $A116  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A11A  D6 1F A1                   JUMP_abs               $A11F
 >$A11D  89 59                      BYTE_LOADL_imm1        +89
 >$A11F  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A122  40                         LOADL_qimm   ; inline operand = 0
  $A123  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A126  D6 5F A1                   JUMP_abs               $A15F
 >$A129  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A12C  B3                         PUSHL
  $A12D  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A130  B3                         PUSHL
  $A131  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A135  B3                         PUSHL
  $A136  0B                         LOADL_quick   ; inline operand = 11
  $A137  75                         ADD_qimm   ; inline operand = 5
  $A138  D3                         BYTE_DEREF
  $A139  B4                         POPR
  $A13A  C8                         UCMPGT
  $A13B  D8 5C A1                   JUMPF_abs              $A15C
  $A13E  A0 0B 00                   BYTE_LOADL_far         $000B
  $A141  51                         LOADR_qimm   ; inline operand = 1
  $A142  BE                         URSHIFT
  $A143  D2                         LSHIFT1
  $A144  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A147  BB                         ADD
  $A148  B3                         PUSHL
  $A149  0B                         LOADL_quick   ; inline operand = 11
  $A14A  B1                         POPSTORE
  $A14B  A0 0B 00                   BYTE_LOADL_far         $000B
  $A14E  51                         LOADR_qimm   ; inline operand = 1
  $A14F  BE                         URSHIFT
  $A150  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A153  BB                         ADD
  $A154  B3                         PUSHL
  $A155  0B                         LOADL_quick   ; inline operand = 11
  $A156  75                         ADD_qimm   ; inline operand = 5
  $A157  D3                         BYTE_DEREF
  $A158  D4                         BYTE_POPSTORE
  $A159  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$A15C  0B                         LOADL_quick   ; inline operand = 11
  $A15D  B0                         DEREF
  $A15E  2B                         STORE_quick   ; inline operand = 11
 >$A15F  0B                         LOADL_quick   ; inline operand = 11
  $A160  D7 29 A1                   JUMPT_abs              $A129
  $A163  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A166  50                         LOADR_qimm   ; inline operand = 0
  $A167  C1                         CMPNE
  $A168  CF                         RETURN

; ============================================================
; sub $A169   (frame_off=+0, body @ $A16E)
; ============================================================
  $A16E  CF                         RETURN

; ============================================================
; sub $A16F   (frame_off=-3, body @ $A174)
; ============================================================
  $A174  8E AA A5                   PUSH_imm2              $A5AA
  $A177  8E F4 00                   PUSH_imm2              $00F4
  $A17A  62                         PUSH_qimm   ; inline operand = 2
  $A17B  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A17F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A182  51                         LOADR_qimm   ; inline operand = 1
  $A183  C8                         UCMPGT
  $A184  D8 96 A1                   JUMPF_abs              $A196
  $A187  8E 8F BB                   PUSH_imm2              $BB8F (msg_it_s_a_tie)
  $A18A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A18E  61                         PUSH_qimm   ; inline operand = 1
  $A18F  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A193  D6 1E A2                   JUMP_abs               $A21E
 >$A196  40                         LOADL_qimm   ; inline operand = 0
  $A197  D6 05 A2                   JUMP_abs               $A205
 >$A19A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A19D  D7 AE A1                   JUMPT_abs              $A1AE
  $A1A0  A0 0B 00                   BYTE_LOADL_far         $000B
  $A1A3  D8 AA A1                   JUMPF_abs              $A1AA
  $A1A6  40                         LOADL_qimm   ; inline operand = 0
  $A1A7  D6 B1 A1                   JUMP_abs               $A1B1
 >$A1AA  41                         LOADL_qimm   ; inline operand = 1
  $A1AB  D6 B1 A1                   JUMP_abs               $A1B1
 >$A1AE  A0 0B 00                   BYTE_LOADL_far         $000B
 >$A1B1  D2                         LSHIFT1
  $A1B2  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A1B5  BB                         ADD
  $A1B6  B0                         DEREF
  $A1B7  85 FD                      STORE_near             $FD
  $A1B9  61                         PUSH_qimm   ; inline operand = 1
  $A1BA  87 FD                      PUSH_near              $FD
  $A1BC  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A1C0  B3                         PUSHL
  $A1C1  8E 9B BB                   PUSH_imm2              $BB9B
  $A1C4  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A1C8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1CB  D2                         LSHIFT1
  $A1CC  8C 7A BB                   LOADR_imm2             $BB7A
  $A1CF  BB                         ADD
  $A1D0  B0                         DEREF
  $A1D1  B3                         PUSHL
  $A1D2  8E 9F BB                   PUSH_imm2              $BB9F
  $A1D5  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A1D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1DC  D7 01 A2                   JUMPT_abs              $A201
  $A1DF  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A1E2  51                         LOADR_qimm   ; inline operand = 1
  $A1E3  DA                         AND
  $A1E4  D8 F5 A1                   JUMPF_abs              $A1F5
  $A1E7  8E D7 A3                   PUSH_imm2              $A3D7
  $A1EA  8E F4 00                   PUSH_imm2              $00F4
  $A1ED  62                         PUSH_qimm   ; inline operand = 2
  $A1EE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A1F2  D6 FA A1                   JUMP_abs               $A1FA
 >$A1F5  61                         PUSH_qimm   ; inline operand = 1
  $A1F6  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A1FA  8E A3 BB                   PUSH_imm2              $BBA3
  $A1FD  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A201  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A204  D0                         INC
 >$A205  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A208  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A20B  52                         LOADR_qimm   ; inline operand = 2
  $A20C  C6                         UCMPLT
  $A20D  D7 9A A1                   JUMPT_abs              $A19A
  $A210  AC BE 8A                   CALL_abs               $8ABE (battle_wait_blink) {native}
  $A213  8E FD AB                   PUSH_imm2              $ABFD
  $A216  8E E0 00                   PUSH_imm2              $00E0
  $A219  62                         PUSH_qimm   ; inline operand = 2
  $A21A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$A21E  CF                         RETURN

; ============================================================
; sub $A21F   (frame_off=-1, body @ $A224)
; ============================================================
  $A224  64                         PUSH_qimm   ; inline operand = 4
  $A225  8D 13                      BYTE_PUSH_imm1         +19
  $A227  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A22B  8E A5 BB                   PUSH_imm2              $BBA5 (msg_name_war)
  $A22E  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A232  40                         LOADL_qimm   ; inline operand = 0
  $A233  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A236  D6 89 A2                   JUMP_abs               $A289
 >$A239  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A23C  D2                         LSHIFT1
  $A23D  75                         ADD_qimm   ; inline operand = 5
  $A23E  B3                         PUSHL
  $A23F  8D 12                      BYTE_PUSH_imm1         +18
  $A241  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A245  62                         PUSH_qimm   ; inline operand = 2
  $A246  3C                         PUSH_quick   ; inline operand = 12
  $A247  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A24B  B3                         PUSHL
  $A24C  8E B0 BB                   PUSH_imm2              $BBB0
  $A24F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A253  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A256  D2                         LSHIFT1
  $A257  76                         ADD_qimm   ; inline operand = 6
  $A258  B3                         PUSHL
  $A259  8D 13                      BYTE_PUSH_imm1         +19
  $A25B  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A25F  63                         PUSH_qimm   ; inline operand = 3
  $A260  3C                         PUSH_quick   ; inline operand = 12
  $A261  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A265  B3                         PUSHL
  $A266  8E B3 BB                   PUSH_imm2              $BBB3
  $A269  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A26D  8D 1A                      BYTE_PUSH_imm1         +26
  $A26F  E9 F3 C3 02                CALL_abs_imm1          $C3F3 (set_cursor_col_clamped) {bytecode}, $02
  $A273  0C                         LOADL_quick   ; inline operand = 12
  $A274  75                         ADD_qimm   ; inline operand = 5
  $A275  D3                         BYTE_DEREF
  $A276  B3                         PUSHL
  $A277  8E B6 BB                   PUSH_imm2              $BBB6
  $A27A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A27E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A281  D0                         INC
  $A282  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A285  D1                         DEC
  $A286  0C                         LOADL_quick   ; inline operand = 12
  $A287  B0                         DEREF
  $A288  2C                         STORE_quick   ; inline operand = 12
 >$A289  0C                         LOADL_quick   ; inline operand = 12
  $A28A  D7 39 A2                   JUMPT_abs              $A239
  $A28D  41                         LOADL_qimm   ; inline operand = 1
  $A28E  A9 2C 7F                   BYTE_STORE_abs         $7F2C
  $A291  8D 1A                      BYTE_PUSH_imm1         +26
  $A293  8D 12                      BYTE_PUSH_imm1         +18
  $A295  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A299  8E BA BB                   PUSH_imm2              $BBBA (msg_select_whom)
  $A29C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A2A0  61                         PUSH_qimm   ; inline operand = 1
  $A2A1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2A4  B3                         PUSHL
  $A2A5  62                         PUSH_qimm   ; inline operand = 2
  $A2A6  60                         PUSH_qimm   ; inline operand = 0
  $A2A7  66                         PUSH_qimm   ; inline operand = 6
  $A2A8  8D 11                      BYTE_PUSH_imm1         +17
  $A2AA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2AD  B3                         PUSHL
  $A2AE  8E C6 BB                   PUSH_imm2              $BBC6
  $A2B1  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A2B5  CF                         RETURN

; ============================================================
; sub $A2B6   (frame_off=+0, body @ $A2BB)
; ============================================================
  $A2BB  A0 0B 00                   BYTE_LOADL_far         $000B
  $A2BE  59                         LOADR_qimm   ; inline operand = 9
  $A2BF  B5                         MULT
  $A2C0  8C F9 7B                   LOADR_imm2             $7BF9
  $A2C3  BB                         ADD
  $A2C4  B0                         DEREF
  $A2C5  B3                         PUSHL
  $A2C6  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $A2CA  D8 E1 A2                   JUMPF_abs              $A2E1
  $A2CD  A0 0B 00                   BYTE_LOADL_far         $000B
  $A2D0  B3                         PUSHL
  $A2D1  E9 03 A0 02                CALL_abs_imm1          $A003 (draw_general_header) {bytecode}, $02
  $A2D5  8E C7 BB                   PUSH_imm2              $BBC7 (msg_the_enemy_refused_to_fight)
  $A2D8  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A2DC  61                         PUSH_qimm   ; inline operand = 1
  $A2DD  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A2E1  8E FD AB                   PUSH_imm2              $ABFD
  $A2E4  8E E0 00                   PUSH_imm2              $00E0
  $A2E7  62                         PUSH_qimm   ; inline operand = 2
  $A2E8  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A2EC  CF                         RETURN

; ============================================================
; sub $A2ED   (frame_off=-4, body @ $A2F2)
; ============================================================
  $A2F2  8D 19                      BYTE_PUSH_imm1         +25
  $A2F4  6D                         PUSH_qimm   ; inline operand = 13
  $A2F5  63                         PUSH_qimm   ; inline operand = 3
  $A2F6  8D 11                      BYTE_PUSH_imm1         +17
  $A2F8  8E 95 BE                   PUSH_imm2              $BE95
  $A2FB  8E F4 00                   PUSH_imm2              $00F4
  $A2FE  62                         PUSH_qimm   ; inline operand = 2
  $A2FF  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $A303  A4 5B 78                   LOADL_abs              $785B
  $A306  2B                         STORE_quick   ; inline operand = 11
  $A307  A4 5B 78                   LOADL_abs              $785B
  $A30A  90 45 01                   ADD_imm2               $0145
  $A30D  2A                         STORE_quick   ; inline operand = 10
  $A30E  63                         PUSH_qimm   ; inline operand = 3
  $A30F  60                         PUSH_qimm   ; inline operand = 0
  $A310  63                         PUSH_qimm   ; inline operand = 3
  $A311  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A315  8E 82 00                   PUSH_imm2              $0082
  $A318  3B                         PUSH_quick   ; inline operand = 11
  $A319  8E 42 B7                   PUSH_imm2              $B742
  $A31C  8E FA 00                   PUSH_imm2              $00FA
  $A31F  62                         PUSH_qimm   ; inline operand = 2
  $A320  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A324  8D 41                      BYTE_PUSH_imm1         +65
  $A326  0B                         LOADL_quick   ; inline operand = 11
  $A327  90 82 00                   ADD_imm2               $0082
  $A32A  B3                         PUSHL
  $A32B  8E 4F B7                   PUSH_imm2              $B74F
  $A32E  8E FA 00                   PUSH_imm2              $00FA
  $A331  62                         PUSH_qimm   ; inline operand = 2
  $A332  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A336  8E 82 00                   PUSH_imm2              $0082
  $A339  0B                         LOADL_quick   ; inline operand = 11
  $A33A  90 C3 00                   ADD_imm2               $00C3
  $A33D  B3                         PUSHL
  $A33E  8E 4F B7                   PUSH_imm2              $B74F
  $A341  8E FA 00                   PUSH_imm2              $00FA
  $A344  62                         PUSH_qimm   ; inline operand = 2
  $A345  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A349  8D 2C                      BYTE_PUSH_imm1         +44
  $A34B  8E 45 01                   PUSH_imm2              $0145
  $A34E  3A                         PUSH_quick   ; inline operand = 10
  $A34F  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $A353  8E EB 00                   PUSH_imm2              $00EB
  $A356  3A                         PUSH_quick   ; inline operand = 10
  $A357  3B                         PUSH_quick   ; inline operand = 11
  $A358  8D 19                      BYTE_PUSH_imm1         +25
  $A35A  6D                         PUSH_qimm   ; inline operand = 13
  $A35B  63                         PUSH_qimm   ; inline operand = 3
  $A35C  8D 11                      BYTE_PUSH_imm1         +17
  $A35E  68                         PUSH_qimm   ; inline operand = 8
  $A35F  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A363  61                         PUSH_qimm   ; inline operand = 1
  $A364  60                         PUSH_qimm   ; inline operand = 0
  $A365  63                         PUSH_qimm   ; inline operand = 3
  $A366  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A36A  CF                         RETURN

; ============================================================
; sub $A36B   (frame_off=-7, body @ $A370)
; ============================================================
  $A370  A0 0B 00                   BYTE_LOADL_far         $000B
  $A373  59                         LOADR_qimm   ; inline operand = 9
  $A374  B5                         MULT
  $A375  8C F9 7B                   LOADR_imm2             $7BF9
  $A378  BB                         ADD
  $A379  B0                         DEREF
  $A37A  85 FB                      STORE_near             $FB
  $A37C  B3                         PUSHL
  $A37D  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $A381  D7 85 A3                   JUMPT_abs              $A385
  $A384  CF                         RETURN
 >$A385  8E FD AB                   PUSH_imm2              $ABFD
  $A388  8E E0 00                   PUSH_imm2              $00E0
  $A38B  62                         PUSH_qimm   ; inline operand = 2
  $A38C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A390  AC ED A2                   CALL_abs               $A2ED (draw_duel_arena) {bytecode}
 >$A393  87 FB                      PUSH_near              $FB
  $A395  E9 1F A2 02                CALL_abs_imm1          $A21F (select_duel_challenger) {bytecode}, $02
  $A399  85 FD                      STORE_near             $FD
  $A39B  81 FD                      LOADL_near             $FD
  $A39D  8B FF                      BYTE_LOADR_imm1        -1
  $A39F  C0                         CMPEQ
  $A3A0  D8 B6 A3                   JUMPF_abs              $A3B6
  $A3A3  8D 19                      BYTE_PUSH_imm1         +25
  $A3A5  6D                         PUSH_qimm   ; inline operand = 13
  $A3A6  63                         PUSH_qimm   ; inline operand = 3
  $A3A7  8D 11                      BYTE_PUSH_imm1         +17
  $A3A9  8E E8 BE                   PUSH_imm2              $BEE8
  $A3AC  8E F4 00                   PUSH_imm2              $00F4
  $A3AF  62                         PUSH_qimm   ; inline operand = 2
  $A3B0  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $A3B4  40                         LOADL_qimm   ; inline operand = 0
  $A3B5  CF                         RETURN
 >$A3B6  60                         PUSH_qimm   ; inline operand = 0
  $A3B7  81 FD                      LOADL_near             $FD
  $A3B9  B3                         PUSHL
  $A3BA  87 FB                      PUSH_near              $FB
  $A3BC  E9 3A A0 06                CALL_abs_imm1          $A03A (list_advance_n) {bytecode}, $06
  $A3C0  85 F9                      STORE_near             $F9
  $A3C2  64                         PUSH_qimm   ; inline operand = 4
  $A3C3  8D 11                      BYTE_PUSH_imm1         +17
  $A3C5  62                         PUSH_qimm   ; inline operand = 2
  $A3C6  8E 6F AB                   PUSH_imm2              $AB6F
  $A3C9  8E E0 00                   PUSH_imm2              $00E0
  $A3CC  62                         PUSH_qimm   ; inline operand = 2
  $A3CD  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A3D1  8E E2 BB                   PUSH_imm2              $BBE2
  $A3D4  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A3D8  61                         PUSH_qimm   ; inline operand = 1
  $A3D9  87 F9                      PUSH_near              $F9
  $A3DB  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3DF  B3                         PUSHL
  $A3E0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A3E4  8E E6 BB                   PUSH_imm2              $BBE6
  $A3E7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A3EB  8E 2C B0                   PUSH_imm2              $B02C
  $A3EE  8E EE 00                   PUSH_imm2              $00EE
  $A3F1  62                         PUSH_qimm   ; inline operand = 2
  $A3F2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A3F6  D8 93 A3                   JUMPF_abs              $A393
  $A3F9  A0 0B 00                   BYTE_LOADL_far         $000B
  $A3FC  51                         LOADR_qimm   ; inline operand = 1
  $A3FD  BE                         URSHIFT
  $A3FE  D2                         LSHIFT1
  $A3FF  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A402  BB                         ADD
  $A403  B3                         PUSHL
  $A404  81 F9                      LOADL_near             $F9
  $A406  B1                         POPSTORE
  $A407  A0 0B 00                   BYTE_LOADL_far         $000B
  $A40A  51                         LOADR_qimm   ; inline operand = 1
  $A40B  BE                         URSHIFT
  $A40C  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A40F  BB                         ADD
  $A410  B3                         PUSHL
  $A411  81 F9                      LOADL_near             $F9
  $A413  75                         ADD_qimm   ; inline operand = 5
  $A414  D3                         BYTE_DEREF
  $A415  D4                         BYTE_POPSTORE
  $A416  8D 19                      BYTE_PUSH_imm1         +25
  $A418  6D                         PUSH_qimm   ; inline operand = 13
  $A419  63                         PUSH_qimm   ; inline operand = 3
  $A41A  8D 11                      BYTE_PUSH_imm1         +17
  $A41C  8E E8 BE                   PUSH_imm2              $BEE8
  $A41F  8E F4 00                   PUSH_imm2              $00F4
  $A422  62                         PUSH_qimm   ; inline operand = 2
  $A423  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $A427  41                         LOADL_qimm   ; inline operand = 1
  $A428  CF                         RETURN

; ============================================================
; sub $A429   (frame_off=-3, body @ $A42E)
; ============================================================
  $A42E  40                         LOADL_qimm   ; inline operand = 0
  $A42F  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A432  A0 0B 00                   BYTE_LOADL_far         $000B
  $A435  59                         LOADR_qimm   ; inline operand = 9
  $A436  B5                         MULT
  $A437  8C F9 7B                   LOADR_imm2             $7BF9
  $A43A  BB                         ADD
  $A43B  B0                         DEREF
  $A43C  D6 9C A4                   JUMP_abs               $A49C
 >$A43F  62                         PUSH_qimm   ; inline operand = 2
  $A440  3B                         PUSH_quick   ; inline operand = 11
  $A441  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A445  8B 4F                      BYTE_LOADR_imm1        +79
  $A447  C8                         UCMPGT
  $A448  D8 9B A4                   JUMPF_abs              $A49B
  $A44B  0B                         LOADL_quick   ; inline operand = 11
  $A44C  75                         ADD_qimm   ; inline operand = 5
  $A44D  D3                         BYTE_DEREF
  $A44E  8B 4A                      BYTE_LOADR_imm1        +74
  $A450  C8                         UCMPGT
  $A451  D8 9B A4                   JUMPF_abs              $A49B
  $A454  8D 64                      BYTE_PUSH_imm1         +100
  $A456  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A45A  8B 32                      BYTE_LOADR_imm1        +50
  $A45C  C6                         UCMPLT
  $A45D  D8 64 A4                   JUMPF_abs              $A464
  $A460  41                         LOADL_qimm   ; inline operand = 1
  $A461  D6 65 A4                   JUMP_abs               $A465
 >$A464  40                         LOADL_qimm   ; inline operand = 0
 >$A465  D8 9B A4                   JUMPF_abs              $A49B
  $A468  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A46B  B3                         PUSHL
  $A46C  62                         PUSH_qimm   ; inline operand = 2
  $A46D  3B                         PUSH_quick   ; inline operand = 11
  $A46E  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A472  B4                         POPR
  $A473  C8                         UCMPGT
  $A474  D8 9B A4                   JUMPF_abs              $A49B
  $A477  A0 0B 00                   BYTE_LOADL_far         $000B
  $A47A  51                         LOADR_qimm   ; inline operand = 1
  $A47B  BE                         URSHIFT
  $A47C  D2                         LSHIFT1
  $A47D  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A480  BB                         ADD
  $A481  B3                         PUSHL
  $A482  0B                         LOADL_quick   ; inline operand = 11
  $A483  B1                         POPSTORE
  $A484  A0 0B 00                   BYTE_LOADL_far         $000B
  $A487  51                         LOADR_qimm   ; inline operand = 1
  $A488  BE                         URSHIFT
  $A489  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A48C  BB                         ADD
  $A48D  B3                         PUSHL
  $A48E  0B                         LOADL_quick   ; inline operand = 11
  $A48F  75                         ADD_qimm   ; inline operand = 5
  $A490  D3                         BYTE_DEREF
  $A491  D4                         BYTE_POPSTORE
  $A492  62                         PUSH_qimm   ; inline operand = 2
  $A493  3B                         PUSH_quick   ; inline operand = 11
  $A494  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A498  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$A49B  0B                         LOADL_quick   ; inline operand = 11
 >$A49C  B0                         DEREF
  $A49D  2B                         STORE_quick   ; inline operand = 11
  $A49E  0B                         LOADL_quick   ; inline operand = 11
  $A49F  D7 3F A4                   JUMPT_abs              $A43F
  $A4A2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4A5  50                         LOADR_qimm   ; inline operand = 0
  $A4A6  C1                         CMPNE
  $A4A7  CF                         RETURN

; ============================================================
; sub $A4A8   (frame_off=-1, body @ $A4AD)
; ============================================================
  $A4AD  40                         LOADL_qimm   ; inline operand = 0
  $A4AE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A4B1  A0 0D 00                   BYTE_LOADL_far         $000D
  $A4B4  D8 BB A4                   JUMPF_abs              $A4BB
  $A4B7  41                         LOADL_qimm   ; inline operand = 1
  $A4B8  D6 BC A4                   JUMP_abs               $A4BC
 >$A4BB  40                         LOADL_qimm   ; inline operand = 0
 >$A4BC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A4BF  A0 0B 00                   BYTE_LOADL_far         $000B
  $A4C2  B3                         PUSHL
  $A4C3  E9 03 A0 02                CALL_abs_imm1          $A003 (draw_general_header) {bytecode}, $02
  $A4C7  61                         PUSH_qimm   ; inline operand = 1
  $A4C8  A0 0B 00                   BYTE_LOADL_far         $000B
  $A4CB  51                         LOADR_qimm   ; inline operand = 1
  $A4CC  BE                         URSHIFT
  $A4CD  D2                         LSHIFT1
  $A4CE  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A4D1  BB                         ADD
  $A4D2  B0                         DEREF
  $A4D3  B3                         PUSHL
  $A4D4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A4D8  B3                         PUSHL
  $A4D9  8E 25 BC                   PUSH_imm2              $BC25
  $A4DC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A4E0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4E3  D2                         LSHIFT1
  $A4E4  8C E8 BB                   LOADR_imm2             $BBE8
  $A4E7  BB                         ADD
  $A4E8  B0                         DEREF
  $A4E9  B3                         PUSHL
  $A4EA  8E 29 BC                   PUSH_imm2              $BC29
  $A4ED  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A4F1  61                         PUSH_qimm   ; inline operand = 1
  $A4F2  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A4F6  CF                         RETURN

; ============================================================
; sub $A4F7   (frame_off=-3, body @ $A4FC)
; ============================================================
  $A4FC  A0 0D 00                   BYTE_LOADL_far         $000D
  $A4FF  D8 06 A5                   JUMPF_abs              $A506
  $A502  41                         LOADL_qimm   ; inline operand = 1
  $A503  D6 07 A5                   JUMP_abs               $A507
 >$A506  40                         LOADL_qimm   ; inline operand = 0
 >$A507  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A50A  A0 0B 00                   BYTE_LOADL_far         $000B
  $A50D  59                         LOADR_qimm   ; inline operand = 9
  $A50E  B5                         MULT
  $A50F  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $A512  BB                         ADD
  $A513  85 FD                      STORE_near             $FD
  $A515  74                         ADD_qimm   ; inline operand = 4
  $A516  B0                         DEREF
  $A517  B3                         PUSHL
  $A518  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $A51C  D8 A8 A5                   JUMPF_abs              $A5A8
  $A51F  81 FD                      LOADL_near             $FD
  $A521  78                         ADD_qimm   ; inline operand = 8
  $A522  D3                         BYTE_DEREF
  $A523  D7 A8 A5                   JUMPT_abs              $A5A8
  $A526  A0 0D 00                   BYTE_LOADL_far         $000D
  $A529  D8 5F A5                   JUMPF_abs              $A55F
  $A52C  8E AA A5                   PUSH_imm2              $A5AA
  $A52F  8E F4 00                   PUSH_imm2              $00F4
  $A532  62                         PUSH_qimm   ; inline operand = 2
  $A533  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A537  61                         PUSH_qimm   ; inline operand = 1
  $A538  A0 0B 00                   BYTE_LOADL_far         $000B
  $A53B  D7 42 A5                   JUMPT_abs              $A542
  $A53E  41                         LOADL_qimm   ; inline operand = 1
  $A53F  D6 43 A5                   JUMP_abs               $A543
 >$A542  40                         LOADL_qimm   ; inline operand = 0
 >$A543  D2                         LSHIFT1
  $A544  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A547  BB                         ADD
  $A548  B0                         DEREF
  $A549  B3                         PUSHL
  $A54A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A54E  B3                         PUSHL
  $A54F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A553  8E 5D BC                   PUSH_imm2              $BC5D (msg_challenges_us_to_personal_combat)
  $A556  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A55A  61                         PUSH_qimm   ; inline operand = 1
  $A55B  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A55F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A562  B3                         PUSHL
  $A563  E9 29 A4 02                CALL_abs_imm1          $A429 (ai_pick_duel_champion) {bytecode}, $02
  $A567  D8 7C A5                   JUMPF_abs              $A57C
  $A56A  A0 0D 00                   BYTE_LOADL_far         $000D
  $A56D  B3                         PUSHL
  $A56E  A0 0B 00                   BYTE_LOADL_far         $000B
  $A571  B3                         PUSHL
  $A572  E9 A8 A4 04                CALL_abs_imm1          $A4A8 (draw_duel_matchup) {bytecode}, $04
  $A576  41                         LOADL_qimm   ; inline operand = 1
 >$A577  CF                         RETURN
 >$A578  40                         LOADL_qimm   ; inline operand = 0
  $A579  D6 77 A5                   JUMP_abs               $A577
 >$A57C  A0 0B 00                   BYTE_LOADL_far         $000B
  $A57F  B3                         PUSHL
  $A580  E9 03 A0 02                CALL_abs_imm1          $A003 (draw_general_header) {bytecode}, $02
  $A584  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A587  D2                         LSHIFT1
  $A588  8C 2C BC                   LOADR_imm2             $BC2C
  $A58B  BB                         ADD
  $A58C  B0                         DEREF
  $A58D  B3                         PUSHL
  $A58E  8E 7F BC                   PUSH_imm2              $BC7F
  $A591  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A595  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $A598  D8 78 A5                   JUMPF_abs              $A578
  $A59B  A0 0B 00                   BYTE_LOADL_far         $000B
  $A59E  B3                         PUSHL
  $A59F  E9 6B A3 02                CALL_abs_imm1          $A36B (choose_duel_opponent) {bytecode}, $02
  $A5A3  D8 7C A5                   JUMPF_abs              $A57C
  $A5A6  41                         LOADL_qimm   ; inline operand = 1
  $A5A7  CF                         RETURN
 >$A5A8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A5AB  B3                         PUSHL
  $A5AC  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5AF  B3                         PUSHL
  $A5B0  E9 CB A0 04                CALL_abs_imm1          $A0CB (pick_duel_champion) {bytecode}, $04
  $A5B4  D8 34 A6                   JUMPF_abs              $A634
  $A5B7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5BA  B3                         PUSHL
  $A5BB  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5BE  B3                         PUSHL
  $A5BF  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5C2  51                         LOADR_qimm   ; inline operand = 1
  $A5C3  BE                         URSHIFT
  $A5C4  D2                         LSHIFT1
  $A5C5  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A5C8  BB                         ADD
  $A5C9  B0                         DEREF
  $A5CA  B3                         PUSHL
  $A5CB  E9 34 A0 06                CALL_abs_imm1          $A034 (battle_stub_a034) {bytecode}, $06
  $A5CF  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5D2  D7 D9 A5                   JUMPT_abs              $A5D9
  $A5D5  42                         LOADL_qimm   ; inline operand = 2
  $A5D6  D6 DA A5                   JUMP_abs               $A5DA
 >$A5D9  40                         LOADL_qimm   ; inline operand = 0
 >$A5DA  59                         LOADR_qimm   ; inline operand = 9
  $A5DB  B5                         MULT
  $A5DC  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $A5DF  BB                         ADD
  $A5E0  B3                         PUSHL
  $A5E1  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $A5E5  D8 EE A5                   JUMPF_abs              $A5EE
  $A5E8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A5EB  D8 32 A6                   JUMPF_abs              $A632
 >$A5EE  8E AA A5                   PUSH_imm2              $A5AA
  $A5F1  8E F4 00                   PUSH_imm2              $00F4
  $A5F4  62                         PUSH_qimm   ; inline operand = 2
  $A5F5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A5F9  61                         PUSH_qimm   ; inline operand = 1
  $A5FA  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5FD  51                         LOADR_qimm   ; inline operand = 1
  $A5FE  BE                         URSHIFT
  $A5FF  D2                         LSHIFT1
  $A600  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A603  BB                         ADD
  $A604  B0                         DEREF
  $A605  B3                         PUSHL
  $A606  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A60A  B3                         PUSHL
  $A60B  8E 83 BC                   PUSH_imm2              $BC83
  $A60E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A612  A0 0D 00                   BYTE_LOADL_far         $000D
  $A615  D8 1E A6                   JUMPF_abs              $A61E
  $A618  8A 87 BC                   LOADL_imm2             $BC87
  $A61B  D6 21 A6                   JUMP_abs               $A621
 >$A61E  8A 96 BC                   LOADL_imm2             $BC96
 >$A621  B3                         PUSHL
  $A622  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A626  8E A1 BC                   PUSH_imm2              $BCA1 (msg_personal_combat)
  $A629  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A62D  61                         PUSH_qimm   ; inline operand = 1
  $A62E  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A632  41                         LOADL_qimm   ; inline operand = 1
  $A633  CF                         RETURN
 >$A634  A0 0D 00                   BYTE_LOADL_far         $000D
  $A637  D8 8E A6                   JUMPF_abs              $A68E
  $A63A  A0 0B 00                   BYTE_LOADL_far         $000B
  $A63D  D7 44 A6                   JUMPT_abs              $A644
  $A640  42                         LOADL_qimm   ; inline operand = 2
  $A641  D6 45 A6                   JUMP_abs               $A645
 >$A644  40                         LOADL_qimm   ; inline operand = 0
 >$A645  59                         LOADR_qimm   ; inline operand = 9
  $A646  B5                         MULT
  $A647  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $A64A  BB                         ADD
  $A64B  B3                         PUSHL
  $A64C  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $A650  D7 8E A6                   JUMPT_abs              $A68E
  $A653  8E AA A5                   PUSH_imm2              $A5AA
  $A656  8E F4 00                   PUSH_imm2              $00F4
  $A659  62                         PUSH_qimm   ; inline operand = 2
  $A65A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A65E  61                         PUSH_qimm   ; inline operand = 1
  $A65F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A662  59                         LOADR_qimm   ; inline operand = 9
  $A663  B5                         MULT
  $A664  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $A667  BB                         ADD
  $A668  B0                         DEREF
  $A669  B0                         DEREF
  $A66A  B3                         PUSHL
  $A66B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A66F  B3                         PUSHL
  $A670  8E B2 BC                   PUSH_imm2              $BCB2
  $A673  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A677  8E B8 BC                   PUSH_imm2              $BCB8 (msg_army_has_refused_personal_combat)
  $A67A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A67E  61                         PUSH_qimm   ; inline operand = 1
  $A67F  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A683  8E FD AB                   PUSH_imm2              $ABFD
  $A686  8E E0 00                   PUSH_imm2              $00E0
  $A689  62                         PUSH_qimm   ; inline operand = 2
  $A68A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$A68E  40                         LOADL_qimm   ; inline operand = 0
  $A68F  CF                         RETURN

; ============================================================
; sub $A690   (frame_off=-4, body @ $A695)
; ============================================================
  $A695  8E EB 00                   PUSH_imm2              $00EB
  $A698  8E FD BC                   PUSH_imm2              $BCFD
  $A69B  8E D9 BC                   PUSH_imm2              $BCD9
  $A69E  66                         PUSH_qimm   ; inline operand = 6
  $A69F  66                         PUSH_qimm   ; inline operand = 6
  $A6A0  6D                         PUSH_qimm   ; inline operand = 13
  $A6A1  6D                         PUSH_qimm   ; inline operand = 13
  $A6A2  68                         PUSH_qimm   ; inline operand = 8
  $A6A3  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A6A7  40                         LOADL_qimm   ; inline operand = 0
  $A6A8  D6 3E A7                   JUMP_abs               $A73E
 >$A6AB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6AE  D2                         LSHIFT1
  $A6AF  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A6B2  BB                         ADD
  $A6B3  B0                         DEREF
  $A6B4  2A                         STORE_quick   ; inline operand = 10
  $A6B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6B8  5F                         LOADR_qimm   ; inline operand = 15
  $A6B9  B5                         MULT
  $A6BA  76                         ADD_qimm   ; inline operand = 6
  $A6BB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A6BE  61                         PUSH_qimm   ; inline operand = 1
  $A6BF  3A                         PUSH_quick   ; inline operand = 10
  $A6C0  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $A6C4  B3                         PUSHL
  $A6C5  69                         PUSH_qimm   ; inline operand = 9
  $A6C6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6C9  B3                         PUSHL
  $A6CA  8E 4E A2                   PUSH_imm2              $A24E
  $A6CD  8E E0 00                   PUSH_imm2              $00E0
  $A6D0  62                         PUSH_qimm   ; inline operand = 2
  $A6D1  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A6D5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6D8  5D                         LOADR_qimm   ; inline operand = 13
  $A6D9  B5                         MULT
  $A6DA  76                         ADD_qimm   ; inline operand = 6
  $A6DB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A6DE  8D 10                      BYTE_PUSH_imm1         +16
  $A6E0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6E3  B3                         PUSHL
  $A6E4  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A6E8  62                         PUSH_qimm   ; inline operand = 2
  $A6E9  3A                         PUSH_quick   ; inline operand = 10
  $A6EA  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A6EE  B3                         PUSHL
  $A6EF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A6F3  8D 11                      BYTE_PUSH_imm1         +17
  $A6F5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6F8  B3                         PUSHL
  $A6F9  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A6FD  63                         PUSH_qimm   ; inline operand = 3
  $A6FE  3A                         PUSH_quick   ; inline operand = 10
  $A6FF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A703  B3                         PUSHL
  $A704  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A708  6B                         PUSH_qimm   ; inline operand = 11
  $A709  6E                         PUSH_qimm   ; inline operand = 14
  $A70A  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A70E  8E 30 BD                   PUSH_imm2              $BD30 (msg_power)
  $A711  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A715  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A718  55                         LOADR_qimm   ; inline operand = 5
  $A719  B5                         MULT
  $A71A  7C                         ADD_qimm   ; inline operand = 12
  $A71B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A71E  6C                         PUSH_qimm   ; inline operand = 12
  $A71F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A722  B3                         PUSHL
  $A723  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A727  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A72A  D2                         LSHIFT1
  $A72B  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A72E  BB                         ADD
  $A72F  B0                         DEREF
  $A730  75                         ADD_qimm   ; inline operand = 5
  $A731  D3                         BYTE_DEREF
  $A732  B3                         PUSHL
  $A733  8E 36 BD                   PUSH_imm2              $BD36
  $A736  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A73A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A73D  D0                         INC
 >$A73E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A741  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A744  52                         LOADR_qimm   ; inline operand = 2
  $A745  C6                         UCMPLT
  $A746  D7 AB A6                   JUMPT_abs              $A6AB
  $A749  CF                         RETURN

; ============================================================
; sub $A74A   (frame_off=-3, body @ $A74F)
; ============================================================
  $A74F  8A FF 00                   LOADL_imm2             $00FF
  $A752  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A755  40                         LOADL_qimm   ; inline operand = 0
  $A756  D6 E1 A7                   JUMP_abs               $A7E1
 >$A759  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A75C  D7 65 A7                   JUMPT_abs              $A765
  $A75F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A762  D6 68 A7                   JUMP_abs               $A768
 >$A765  A0 0D 00                   BYTE_LOADL_far         $000D
 >$A768  B3                         PUSHL
  $A769  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A76D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A770  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A773  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A776  BB                         ADD
  $A777  D3                         BYTE_DEREF
  $A778  B3                         PUSHL
  $A779  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A77C  B4                         POPR
  $A77D  C9                         UCMPGE
  $A77E  D8 95 A7                   JUMPF_abs              $A795
  $A781  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A784  8C FF 00                   LOADR_imm2             $00FF
  $A787  C0                         CMPEQ
  $A788  D8 91 A7                   JUMPF_abs              $A791
  $A78B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A78E  D6 92 A7                   JUMP_abs               $A792
 >$A791  42                         LOADL_qimm   ; inline operand = 2
 >$A792  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$A795  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A798  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A79B  BB                         ADD
  $A79C  D3                         BYTE_DEREF
  $A79D  B3                         PUSHL
  $A79E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A7A1  B4                         POPR
  $A7A2  C9                         UCMPGE
  $A7A3  D8 B1 A7                   JUMPF_abs              $A7B1
  $A7A6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7A9  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A7AC  BB                         ADD
  $A7AD  D3                         BYTE_DEREF
  $A7AE  D6 B4 A7                   JUMP_abs               $A7B4
 >$A7B1  A0 FE FF                   BYTE_LOADL_far         $FFFE
 >$A7B4  B3                         PUSHL
  $A7B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7B8  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A7BB  BB                         ADD
  $A7BC  B4                         POPR
  $A7BD  B3                         PUSHL
  $A7BE  D3                         BYTE_DEREF
  $A7BF  BC                         SUB
  $A7C0  D4                         BYTE_POPSTORE
  $A7C1  6C                         PUSH_qimm   ; inline operand = 12
  $A7C2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7C5  55                         LOADR_qimm   ; inline operand = 5
  $A7C6  B5                         MULT
  $A7C7  7C                         ADD_qimm   ; inline operand = 12
  $A7C8  B3                         PUSHL
  $A7C9  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A7CD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7D0  8C 02 7D                   LOADR_imm2             $7D02 (input_amount)
  $A7D3  BB                         ADD
  $A7D4  D3                         BYTE_DEREF
  $A7D5  B3                         PUSHL
  $A7D6  8E 3A BD                   PUSH_imm2              $BD3A
  $A7D9  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7DD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7E0  D0                         INC
 >$A7E1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A7E4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7E7  52                         LOADR_qimm   ; inline operand = 2
  $A7E8  C6                         UCMPLT
  $A7E9  D7 59 A7                   JUMPT_abs              $A759
  $A7EC  8D 14                      BYTE_PUSH_imm1         +20
  $A7EE  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $A7F2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A7F5  CF                         RETURN

; ============================================================
; sub $A7F6   (frame_off=-8, body @ $A7FB)
; ============================================================
  $A7FB  60                         PUSH_qimm   ; inline operand = 0
  $A7FC  E9 AD CF 02                CALL_abs_imm1          $CFAD (redraw_full_screen) {bytecode}, $02
  $A800  60                         PUSH_qimm   ; inline operand = 0
  $A801  68                         PUSH_qimm   ; inline operand = 8
  $A802  65                         PUSH_qimm   ; inline operand = 5
  $A803  8E 6F AB                   PUSH_imm2              $AB6F
  $A806  8E E0 00                   PUSH_imm2              $00E0
  $A809  62                         PUSH_qimm   ; inline operand = 2
  $A80A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A80E  AC 90 A6                   CALL_abs               $A690 (draw_duelists) {bytecode}
  $A811  A4 3E 7D                   LOADL_abs              $7D3E (duel_champions)
  $A814  8F 12                      BYTE_ADD_imm1          +18
  $A816  D3                         BYTE_DEREF
  $A817  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A81A  A4 40 7D                   LOADL_abs              $7D40 (diplo_target_ruler)
  $A81D  8F 12                      BYTE_ADD_imm1          +18
  $A81F  D3                         BYTE_DEREF
  $A820  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A823  A5 03 7D                   BYTE_LOADL_abs         $7D03
  $A826  B3                         PUSHL
  $A827  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $A82A  B3                         PUSHL
  $A82B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A82F  B3                         PUSHL
  $A830  A5 03 7D                   BYTE_LOADL_abs         $7D03
  $A833  B3                         PUSHL
  $A834  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $A837  B3                         PUSHL
  $A838  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A83C  B4                         POPR
  $A83D  BC                         SUB
  $A83E  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A841  61                         PUSH_qimm   ; inline operand = 1
  $A842  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A845  55                         LOADR_qimm   ; inline operand = 5
  $A846  B8                         UDIV
  $A847  B3                         PUSHL
  $A848  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A84C  B3                         PUSHL
  $A84D  89 14                      BYTE_LOADL_imm1        +20
  $A84F  B4                         POPR
  $A850  BC                         SUB
  $A851  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A854  AC 6C A0                   CALL_abs               $A06C (check_duel_eligible) {bytecode}
  $A857  D8 62 A8                   JUMPF_abs              $A862
  $A85A  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $A85D  5A                         LOADR_qimm   ; inline operand = 10
  $A85E  B8                         UDIV
  $A85F  D6 76 A8                   JUMP_abs               $A876
 >$A862  A5 03 7D                   BYTE_LOADL_abs         $7D03
  $A865  B3                         PUSHL
  $A866  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $A869  B4                         POPR
  $A86A  C6                         UCMPLT
  $A86B  D8 73 A8                   JUMPF_abs              $A873
  $A86E  89 14                      BYTE_LOADL_imm1        +20
  $A870  D6 76 A8                   JUMP_abs               $A876
 >$A873  A0 F8 FF                   BYTE_LOADL_far         $FFF8
 >$A876  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A879  AC 6C A0                   CALL_abs               $A06C (check_duel_eligible) {bytecode}
  $A87C  D8 87 A8                   JUMPF_abs              $A887
  $A87F  A5 03 7D                   BYTE_LOADL_abs         $7D03
  $A882  5A                         LOADR_qimm   ; inline operand = 10
  $A883  B8                         UDIV
  $A884  D6 9B A8                   JUMP_abs               $A89B
 >$A887  A5 03 7D                   BYTE_LOADL_abs         $7D03
  $A88A  B3                         PUSHL
  $A88B  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $A88E  B4                         POPR
  $A88F  C8                         UCMPGT
  $A890  D8 98 A8                   JUMPF_abs              $A898
  $A893  89 14                      BYTE_LOADL_imm1        +20
  $A895  D6 9B A8                   JUMP_abs               $A89B
 >$A898  A0 F8 FF                   BYTE_LOADL_far         $FFF8
 >$A89B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A89E  40                         LOADL_qimm   ; inline operand = 0
  $A89F  D6 EB A8                   JUMP_abs               $A8EB
 >$A8A2  69                         PUSH_qimm   ; inline operand = 9
  $A8A3  6D                         PUSH_qimm   ; inline operand = 13
  $A8A4  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A8A8  8E 3E BD                   PUSH_imm2              $BD3E
  $A8AB  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A8AF  6A                         PUSH_qimm   ; inline operand = 10
  $A8B0  6F                         PUSH_qimm   ; inline operand = 15
  $A8B1  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A8B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8B8  D0                         INC
  $A8B9  B3                         PUSHL
  $A8BA  8E 45 BD                   PUSH_imm2              $BD45
  $A8BD  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A8C1  6E                         PUSH_qimm   ; inline operand = 14
  $A8C2  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $A8C6  61                         PUSH_qimm   ; inline operand = 1
  $A8C7  68                         PUSH_qimm   ; inline operand = 8
  $A8C8  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $A8CC  64                         PUSH_qimm   ; inline operand = 4
  $A8CD  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $A8D1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A8D4  B3                         PUSHL
  $A8D5  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A8D8  B3                         PUSHL
  $A8D9  E9 4A A7 04                CALL_abs_imm1          $A74A (run_duel_round) {bytecode}, $04
  $A8DD  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A8E0  8C FF 00                   LOADR_imm2             $00FF
  $A8E3  C1                         CMPNE
  $A8E4  D7 F6 A8                   JUMPT_abs              $A8F6
  $A8E7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8EA  D0                         INC
 >$A8EB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A8EE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8F1  5A                         LOADR_qimm   ; inline operand = 10
  $A8F2  C6                         UCMPLT
  $A8F3  D7 A2 A8                   JUMPT_abs              $A8A2
 >$A8F6  61                         PUSH_qimm   ; inline operand = 1
  $A8F7  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A8FB  8E FD AB                   PUSH_imm2              $ABFD
  $A8FE  8E E0 00                   PUSH_imm2              $00E0
  $A901  62                         PUSH_qimm   ; inline operand = 2
  $A902  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A906  AC E3 CF                   CALL_abs               $CFE3 (clear_screen_and_wait) {bytecode}
  $A909  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A90C  CF                         RETURN

; ============================================================
; sub $A90D   (frame_off=-4, body @ $A912)
; ============================================================
  $A912  A0 0D 00                   BYTE_LOADL_far         $000D
  $A915  D8 1C A9                   JUMPF_abs              $A91C
  $A918  40                         LOADL_qimm   ; inline operand = 0
  $A919  D6 1D A9                   JUMP_abs               $A91D
 >$A91C  41                         LOADL_qimm   ; inline operand = 1
 >$A91D  D2                         LSHIFT1
  $A91E  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A921  BB                         ADD
  $A922  B0                         DEREF
  $A923  2B                         STORE_quick   ; inline operand = 11
  $A924  0C                         LOADL_quick   ; inline operand = 12
  $A925  75                         ADD_qimm   ; inline operand = 5
  $A926  D3                         BYTE_DEREF
  $A927  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A92A  0B                         LOADL_quick   ; inline operand = 11
  $A92B  75                         ADD_qimm   ; inline operand = 5
  $A92C  D3                         BYTE_DEREF
  $A92D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A930  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A933  B3                         PUSHL
  $A934  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A937  B4                         POPR
  $A938  C8                         UCMPGT
  $A939  D8 79 A9                   JUMPF_abs              $A979
  $A93C  0C                         LOADL_quick   ; inline operand = 12
  $A93D  75                         ADD_qimm   ; inline operand = 5
  $A93E  B3                         PUSHL
  $A93F  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A942  B3                         PUSHL
  $A943  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A946  B4                         POPR
  $A947  BB                         ADD
  $A948  D0                         INC
  $A949  51                         LOADR_qimm   ; inline operand = 1
  $A94A  BE                         URSHIFT
  $A94B  D4                         BYTE_POPSTORE
  $A94C  8E AA A5                   PUSH_imm2              $A5AA
  $A94F  8E F4 00                   PUSH_imm2              $00F4
  $A952  62                         PUSH_qimm   ; inline operand = 2
  $A953  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A957  61                         PUSH_qimm   ; inline operand = 1
  $A958  3C                         PUSH_quick   ; inline operand = 12
  $A959  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A95D  B3                         PUSHL
  $A95E  8E 4A BD                   PUSH_imm2              $BD4A
  $A961  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A965  0C                         LOADL_quick   ; inline operand = 12
  $A966  75                         ADD_qimm   ; inline operand = 5
  $A967  D3                         BYTE_DEREF
  $A968  B3                         PUSHL
  $A969  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A96C  B3                         PUSHL
  $A96D  8E 50 BD                   PUSH_imm2              $BD50 (msg_war_ability_increased_from_to)
  $A970  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $A974  61                         PUSH_qimm   ; inline operand = 1
  $A975  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A979  CF                         RETURN

; ============================================================
; sub $A97A   (frame_off=-4, body @ $A97F)
; ============================================================
  $A97F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A982  D2                         LSHIFT1
  $A983  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A986  BB                         ADD
  $A987  B0                         DEREF
  $A988  2A                         STORE_quick   ; inline operand = 10
  $A989  A0 0B 00                   BYTE_LOADL_far         $000B
  $A98C  D2                         LSHIFT1
  $A98D  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A990  BB                         ADD
  $A991  B3                         PUSHL
  $A992  40                         LOADL_qimm   ; inline operand = 0
  $A993  B1                         POPSTORE
  $A994  A0 0D 00                   BYTE_LOADL_far         $000D
  $A997  D8 A3 A9                   JUMPF_abs              $A9A3
  $A99A  A0 0B 00                   BYTE_LOADL_far         $000B
  $A99D  B3                         PUSHL
  $A99E  3A                         PUSH_quick   ; inline operand = 10
  $A99F  E9 0D A9 04                CALL_abs_imm1          $A90D (apply_duel_stat_gain) {bytecode}, $04
 >$A9A3  CF                         RETURN

; ============================================================
; sub $A9A4   (frame_off=-4, body @ $A9A9)
; ============================================================
  $A9A9  8E FD AB                   PUSH_imm2              $ABFD
  $A9AC  8E E0 00                   PUSH_imm2              $00E0
  $A9AF  62                         PUSH_qimm   ; inline operand = 2
  $A9B0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A9B4  A0 0B 00                   BYTE_LOADL_far         $000B
  $A9B7  D2                         LSHIFT1
  $A9B8  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $A9BB  BB                         ADD
  $A9BC  B0                         DEREF
  $A9BD  2A                         STORE_quick   ; inline operand = 10
  $A9BE  0A                         LOADL_quick   ; inline operand = 10
  $A9BF  8F 12                      BYTE_ADD_imm1          +18
  $A9C1  D3                         BYTE_DEREF
  $A9C2  54                         LOADR_qimm   ; inline operand = 4
  $A9C3  BE                         URSHIFT
  $A9C4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9C7  0A                         LOADL_quick   ; inline operand = 10
  $A9C8  8F 12                      BYTE_ADD_imm1          +18
  $A9CA  D3                         BYTE_DEREF
  $A9CB  5F                         LOADR_qimm   ; inline operand = 15
  $A9CC  DA                         AND
  $A9CD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A9D0  0A                         LOADL_quick   ; inline operand = 10
  $A9D1  8F 12                      BYTE_ADD_imm1          +18
  $A9D3  B3                         PUSHL
  $A9D4  8A FF 00                   LOADL_imm2             $00FF
  $A9D7  D4                         BYTE_POPSTORE
  $A9D8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9DB  B3                         PUSHL
  $A9DC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9DF  5D                         LOADR_qimm   ; inline operand = 13
  $A9E0  B5                         MULT
  $A9E1  B4                         POPR
  $A9E2  BB                         ADD
  $A9E3  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A9E6  BB                         ADD
  $A9E7  B3                         PUSHL
  $A9E8  40                         LOADL_qimm   ; inline operand = 0
  $A9E9  D4                         BYTE_POPSTORE
  $A9EA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9ED  B3                         PUSHL
  $A9EE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9F1  B3                         PUSHL
  $A9F2  8E D5 AE                   PUSH_imm2              $AED5
  $A9F5  8E EE 00                   PUSH_imm2              $00EE
  $A9F8  62                         PUSH_qimm   ; inline operand = 2
  $A9F9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A9FD  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA00  D8 07 AA                   JUMPF_abs              $AA07
  $AA03  44                         LOADL_qimm   ; inline operand = 4
  $AA04  D6 08 AA                   JUMP_abs               $AA08
 >$AA07  41                         LOADL_qimm   ; inline operand = 1
 >$AA08  B3                         PUSHL
  $AA09  3A                         PUSH_quick   ; inline operand = 10
  $AA0A  E9 F4 8B 04                CALL_abs_imm1          $8BF4 (remove_unit_from_battle) {native}, $04
  $AA0E  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA11  D8 18 AA                   JUMPF_abs              $AA18
  $AA14  40                         LOADL_qimm   ; inline operand = 0
  $AA15  D6 19 AA                   JUMP_abs               $AA19
 >$AA18  42                         LOADL_qimm   ; inline operand = 2
 >$AA19  B3                         PUSHL
  $AA1A  3A                         PUSH_quick   ; inline operand = 10
  $AA1B  8E A5 B4                   PUSH_imm2              $B4A5
  $AA1E  8E EE 00                   PUSH_imm2              $00EE
  $AA21  62                         PUSH_qimm   ; inline operand = 2
  $AA22  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AA26  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA29  D2                         LSHIFT1
  $AA2A  8C 3E 7D                   LOADR_imm2             $7D3E (duel_champions)
  $AA2D  BB                         ADD
  $AA2E  B3                         PUSHL
  $AA2F  40                         LOADL_qimm   ; inline operand = 0
  $AA30  B1                         POPSTORE
  $AA31  CF                         RETURN

; ============================================================
; sub $AA32   (frame_off=-1, body @ $AA37)
; ============================================================
  $AA37  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA3A  B3                         PUSHL
  $AA3B  E9 6F A1 02                CALL_abs_imm1          $A16F (draw_duel_screen) {bytecode}, $02
  $AA3F  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA42  51                         LOADR_qimm   ; inline operand = 1
  $AA43  C8                         UCMPGT
  $AA44  D8 66 AA                   JUMPF_abs              $AA66
  $AA47  40                         LOADL_qimm   ; inline operand = 0
  $AA48  D6 58 AA                   JUMP_abs               $AA58
 >$AA4B  60                         PUSH_qimm   ; inline operand = 0
  $AA4C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA4F  B3                         PUSHL
  $AA50  E9 7A A9 04                CALL_abs_imm1          $A97A (clear_duel_slot) {bytecode}, $04
  $AA54  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA57  D0                         INC
 >$AA58  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA5B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA5E  52                         LOADR_qimm   ; inline operand = 2
  $AA5F  C6                         UCMPLT
  $AA60  D7 4B AA                   JUMPT_abs              $AA4B
  $AA63  D6 7F AA                   JUMP_abs               $AA7F
 >$AA66  61                         PUSH_qimm   ; inline operand = 1
  $AA67  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA6A  D8 71 AA                   JUMPF_abs              $AA71
  $AA6D  40                         LOADL_qimm   ; inline operand = 0
  $AA6E  D6 72 AA                   JUMP_abs               $AA72
 >$AA71  41                         LOADL_qimm   ; inline operand = 1
 >$AA72  B3                         PUSHL
  $AA73  E9 7A A9 04                CALL_abs_imm1          $A97A (clear_duel_slot) {bytecode}, $04
  $AA77  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA7A  B3                         PUSHL
  $AA7B  E9 A4 A9 02                CALL_abs_imm1          $A9A4 (remove_duel_loser) {bytecode}, $02
 >$AA7F  CF                         RETURN

; ============================================================
; sub $AA80   (frame_off=-3, body @ $AA85)
; ============================================================
  $AA85  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA88  59                         LOADR_qimm   ; inline operand = 9
  $AA89  B5                         MULT
  $AA8A  8C F9 7B                   LOADR_imm2             $7BF9
  $AA8D  BB                         ADD
  $AA8E  D6 D1 AA                   JUMP_abs               $AAD1
 >$AA91  65                         PUSH_qimm   ; inline operand = 5
  $AA92  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AA96  75                         ADD_qimm   ; inline operand = 5
  $AA97  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AA9A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AA9D  B3                         PUSHL
  $AA9E  3B                         PUSH_quick   ; inline operand = 11
  $AA9F  E9 37 90 04                CALL_abs_imm1          $9037 (apply_morale_troop_loss) {native}, $04
  $AAA3  0B                         LOADL_quick   ; inline operand = 11
  $AAA4  7C                         ADD_qimm   ; inline operand = 12
  $AAA5  B3                         PUSHL
  $AAA6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AAA9  B3                         PUSHL
  $AAAA  0B                         LOADL_quick   ; inline operand = 11
  $AAAB  7C                         ADD_qimm   ; inline operand = 12
  $AAAC  B0                         DEREF
  $AAAD  B7 26                      LONG                   $26
  $AAAF  B7 14                      LONG                   $14
  $AAB1  8E D6 B6                   PUSH_imm2              $B6D6
  $AAB4  8E EE 00                   PUSH_imm2              $00EE
  $AAB7  62                         PUSH_qimm   ; inline operand = 2
  $AAB8  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AABC  B7 27                      LONG                   $27
  $AABE  B1                         POPSTORE
  $AABF  3B                         PUSH_quick   ; inline operand = 11
  $AAC0  8E B2 AD                   PUSH_imm2              $ADB2
  $AAC3  8E EE 00                   PUSH_imm2              $00EE
  $AAC6  62                         PUSH_qimm   ; inline operand = 2
  $AAC7  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AACB  6A                         PUSH_qimm   ; inline operand = 10
  $AACC  E9 26 D1 02                CALL_abs_imm1          $D126 (wait_for_button) {bytecode}, $02
  $AAD0  0B                         LOADL_quick   ; inline operand = 11
 >$AAD1  B0                         DEREF
  $AAD2  2B                         STORE_quick   ; inline operand = 11
  $AAD3  0B                         LOADL_quick   ; inline operand = 11
  $AAD4  D7 91 AA                   JUMPT_abs              $AA91
  $AAD7  8E AA A5                   PUSH_imm2              $A5AA
  $AADA  8E F4 00                   PUSH_imm2              $00F4
  $AADD  62                         PUSH_qimm   ; inline operand = 2
  $AADE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AAE2  61                         PUSH_qimm   ; inline operand = 1
  $AAE3  A0 0B 00                   BYTE_LOADL_far         $000B
  $AAE6  59                         LOADR_qimm   ; inline operand = 9
  $AAE7  B5                         MULT
  $AAE8  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $AAEB  BB                         ADD
  $AAEC  B0                         DEREF
  $AAED  B0                         DEREF
  $AAEE  B3                         PUSHL
  $AAEF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AAF3  B3                         PUSHL
  $AAF4  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AAF8  8E 74 BD                   PUSH_imm2              $BD74 (msg_s_soldiers_are_deserting_w)
  $AAFB  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AAFF  CF                         RETURN

; ============================================================
; sub $AB00   (frame_off=-3, body @ $AB05)
; ============================================================
  $AB05  41                         LOADL_qimm   ; inline operand = 1
  $AB06  A9 2C 7F                   BYTE_STORE_abs         $7F2C
  $AB09  40                         LOADL_qimm   ; inline operand = 0
  $AB0A  D6 61 AB                   JUMP_abs               $AB61
 >$AB0D  60                         PUSH_qimm   ; inline operand = 0
  $AB0E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB11  B3                         PUSHL
  $AB12  E9 F7 A4 04                CALL_abs_imm1          $A4F7 (setup_side_duel) {bytecode}, $04
  $AB16  D8 5B AB                   JUMPF_abs              $AB5B
  $AB19  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB1C  D7 23 AB                   JUMPT_abs              $AB23
  $AB1F  42                         LOADL_qimm   ; inline operand = 2
  $AB20  D6 24 AB                   JUMP_abs               $AB24
 >$AB23  40                         LOADL_qimm   ; inline operand = 0
 >$AB24  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AB27  61                         PUSH_qimm   ; inline operand = 1
  $AB28  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AB2B  B3                         PUSHL
  $AB2C  E9 F7 A4 04                CALL_abs_imm1          $A4F7 (setup_side_duel) {bytecode}, $04
  $AB30  D8 44 AB                   JUMPF_abs              $AB44
  $AB33  AC F6 A7                   CALL_abs               $A7F6 (run_duel) {bytecode}
  $AB36  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AB39  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB3C  B3                         PUSHL
  $AB3D  E9 32 AA 02                CALL_abs_imm1          $AA32 (resolve_duel_aftermath) {bytecode}, $02
  $AB41  D6 6C AB                   JUMP_abs               $AB6C
 >$AB44  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB47  B3                         PUSHL
  $AB48  E9 B6 A2 02                CALL_abs_imm1          $A2B6 (show_duel_target) {bytecode}, $02
  $AB4C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB4F  B3                         PUSHL
  $AB50  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AB53  B3                         PUSHL
  $AB54  E9 80 AA 04                CALL_abs_imm1          $AA80 (apply_postduel_losses) {bytecode}, $04
  $AB58  D6 6C AB                   JUMP_abs               $AB6C
 >$AB5B  42                         LOADL_qimm   ; inline operand = 2
  $AB5C  CD                         SWAP
  $AB5D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB60  BB                         ADD
 >$AB61  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB64  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB67  53                         LOADR_qimm   ; inline operand = 3
  $AB68  C6                         UCMPLT
  $AB69  D7 0D AB                   JUMPT_abs              $AB0D
 >$AB6C  CF                         RETURN

; ============================================================
; sub $AB6D   (frame_off=+0, body @ $AB72)
; ============================================================
  $AB72  AC 00 AB                   CALL_abs               $AB00 (run_duel_phase) {bytecode}
  $AB75  CF                         RETURN

; ============================================================
; sub $AB76   (frame_off=-1, body @ $AB7B)
; ============================================================
  $AB7B  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $AB7E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB81  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB84  52                         LOADR_qimm   ; inline operand = 2
  $AB85  DA                         AND
  $AB86  D8 95 AB                   JUMPF_abs              $AB95
  $AB89  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB8C  58                         LOADR_qimm   ; inline operand = 8
  $AB8D  DA                         AND
  $AB8E  D8 95 AB                   JUMPF_abs              $AB95
  $AB91  43                         LOADL_qimm   ; inline operand = 3
  $AB92  D6 AE AB                   JUMP_abs               $ABAE
 >$AB95  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB98  52                         LOADR_qimm   ; inline operand = 2
  $AB99  DA                         AND
  $AB9A  D8 A1 AB                   JUMPF_abs              $ABA1
  $AB9D  41                         LOADL_qimm   ; inline operand = 1
  $AB9E  D6 AE AB                   JUMP_abs               $ABAE
 >$ABA1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABA4  58                         LOADR_qimm   ; inline operand = 8
  $ABA5  DA                         AND
  $ABA6  D8 AD AB                   JUMPF_abs              $ABAD
  $ABA9  42                         LOADL_qimm   ; inline operand = 2
  $ABAA  D6 AE AB                   JUMP_abs               $ABAE
 >$ABAD  40                         LOADL_qimm   ; inline operand = 0
 >$ABAE  CF                         RETURN

; ============================================================
; sub $ABAF   (frame_off=-2, body @ $ABB4)
; ============================================================
  $ABB4  A0 0D 00                   BYTE_LOADL_far         $000D
  $ABB7  D8 F1 AB                   JUMPF_abs              $ABF1
  $ABBA  A0 0B 00                   BYTE_LOADL_far         $000B
  $ABBD  51                         LOADR_qimm   ; inline operand = 1
  $ABBE  C0                         CMPEQ
  $ABBF  D8 C6 AB                   JUMPF_abs              $ABC6
  $ABC2  42                         LOADL_qimm   ; inline operand = 2
  $ABC3  D6 C7 AB                   JUMP_abs               $ABC7
 >$ABC6  48                         LOADL_qimm   ; inline operand = 8
 >$ABC7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $ABCA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABCD  CD                         SWAP
  $ABCE  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $ABD1  DB                         OR
  $ABD2  A9 5F 7C                   BYTE_STORE_abs         $7C5F
  $ABD5  AC 76 AB                   CALL_abs               $AB76 (get_coop_ploy_state) {bytecode}
  $ABD8  A9 5E 7F                   BYTE_STORE_abs         $7F5E
  $ABDB  6C                         PUSH_qimm   ; inline operand = 12
  $ABDC  8E 1E 7D                   PUSH_imm2              $7D1E (coop_formation)
  $ABDF  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $ABE2  5C                         LOADR_qimm   ; inline operand = 12
  $ABE3  B5                         MULT
  $ABE4  8C C0 B9                   LOADR_imm2             $B9C0
  $ABE7  BB                         ADD
  $ABE8  B3                         PUSHL
  $ABE9  8E F4 00                   PUSH_imm2              $00F4
  $ABEC  62                         PUSH_qimm   ; inline operand = 2
  $ABED  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
 >$ABF1  CF                         RETURN

; ============================================================
; sub $ABF2   (frame_off=+0, body @ $ABF7)
; ============================================================
  $ABF7  61                         PUSH_qimm   ; inline operand = 1
  $ABF8  60                         PUSH_qimm   ; inline operand = 0
  $ABF9  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $ABFD  62                         PUSH_qimm   ; inline operand = 2
  $ABFE  3D                         PUSH_quick   ; inline operand = 13
  $ABFF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AC03  B3                         PUSHL
  $AC04  8E 90 BD                   PUSH_imm2              $BD90
  $AC07  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AC0B  0D                         LOADL_quick   ; inline operand = 13
  $AC0C  7C                         ADD_qimm   ; inline operand = 12
  $AC0D  B0                         DEREF
  $AC0E  8B 64                      BYTE_LOADR_imm1        +100
  $AC10  B8                         UDIV
  $AC11  B3                         PUSHL
  $AC12  63                         PUSH_qimm   ; inline operand = 3
  $AC13  3D                         PUSH_quick   ; inline operand = 13
  $AC14  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AC18  B3                         PUSHL
  $AC19  8E 96 BD                   PUSH_imm2              $BD96
  $AC1C  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $AC20  62                         PUSH_qimm   ; inline operand = 2
  $AC21  3C                         PUSH_quick   ; inline operand = 12
  $AC22  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AC26  B3                         PUSHL
  $AC27  8E A0 BD                   PUSH_imm2              $BDA0
  $AC2A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AC2E  0C                         LOADL_quick   ; inline operand = 12
  $AC2F  7C                         ADD_qimm   ; inline operand = 12
  $AC30  B0                         DEREF
  $AC31  8B 64                      BYTE_LOADR_imm1        +100
  $AC33  B8                         UDIV
  $AC34  B3                         PUSHL
  $AC35  63                         PUSH_qimm   ; inline operand = 3
  $AC36  3C                         PUSH_quick   ; inline operand = 12
  $AC37  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AC3B  B3                         PUSHL
  $AC3C  8E A6 BD                   PUSH_imm2              $BDA6
  $AC3F  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $AC43  63                         PUSH_qimm   ; inline operand = 3
  $AC44  E9 26 D1 02                CALL_abs_imm1          $D126 (wait_for_button) {bytecode}, $02
  $AC48  CF                         RETURN

; ============================================================
; sub $AC49   (frame_off=-15, body @ $AC4E)
; ============================================================
  $AC4E  8E FD AB                   PUSH_imm2              $ABFD
  $AC51  8E E0 00                   PUSH_imm2              $00E0
  $AC54  62                         PUSH_qimm   ; inline operand = 2
  $AC55  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AC59  41                         LOADL_qimm   ; inline operand = 1
  $AC5A  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $AC5D  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC60  B3                         PUSHL
  $AC61  A0 0F 00                   BYTE_LOADL_far         $000F
  $AC64  5D                         LOADR_qimm   ; inline operand = 13
  $AC65  B5                         MULT
  $AC66  B4                         POPR
  $AC67  BB                         ADD
  $AC68  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $AC6B  BB                         ADD
  $AC6C  D3                         BYTE_DEREF
  $AC6D  A9 14 7D                   BYTE_STORE_abs         $7D14 (attack_result_b)
  $AC70  40                         LOADL_qimm   ; inline operand = 0
  $AC71  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC74  40                         LOADL_qimm   ; inline operand = 0
  $AC75  85 F1                      STORE_near             $F1
  $AC77  D6 B2 AC                   JUMP_abs               $ACB2
 >$AC7A  DE F8 FF                   LEAL_far               $FFF8
  $AC7D  B3                         PUSHL
  $AC7E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC81  B4                         POPR
  $AC82  BB                         ADD
  $AC83  B3                         PUSHL
  $AC84  40                         LOADL_qimm   ; inline operand = 0
  $AC85  D4                         BYTE_POPSTORE
  $AC86  60                         PUSH_qimm   ; inline operand = 0
  $AC87  A0 0F 00                   BYTE_LOADL_far         $000F
  $AC8A  B3                         PUSHL
  $AC8B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC8E  B3                         PUSHL
  $AC8F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC92  B3                         PUSHL
  $AC93  E9 82 96 08                CALL_abs_imm1          $9682 {native}, $08
  $AC97  D8 AB AC                   JUMPF_abs              $ACAB
  $AC9A  DE F8 FF                   LEAL_far               $FFF8
  $AC9D  B3                         PUSHL
  $AC9E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACA1  B4                         POPR
  $ACA2  BB                         ADD
  $ACA3  B3                         PUSHL
  $ACA4  41                         LOADL_qimm   ; inline operand = 1
  $ACA5  D4                         BYTE_POPSTORE
  $ACA6  81 F1                      LOADL_near             $F1
  $ACA8  D0                         INC
  $ACA9  85 F1                      STORE_near             $F1
 >$ACAB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACAE  D0                         INC
  $ACAF  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$ACB2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACB5  56                         LOADR_qimm   ; inline operand = 6
  $ACB6  C6                         UCMPLT
  $ACB7  D7 7A AC                   JUMPT_abs              $AC7A
  $ACBA  40                         LOADL_qimm   ; inline operand = 0
  $ACBB  D6 A6 AD                   JUMP_abs               $ADA6
 >$ACBE  40                         LOADL_qimm   ; inline operand = 0
  $ACBF  D6 97 AD                   JUMP_abs               $AD97
 >$ACC2  DE F8 FF                   LEAL_far               $FFF8
  $ACC5  B3                         PUSHL
  $ACC6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACC9  B4                         POPR
  $ACCA  BB                         ADD
  $ACCB  D3                         BYTE_DEREF
  $ACCC  D8 93 AD                   JUMPF_abs              $AD93
  $ACCF  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACD2  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $ACD5  A0 0F 00                   BYTE_LOADL_far         $000F
  $ACD8  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $ACDB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACDE  B3                         PUSHL
  $ACDF  DE F6 FF                   LEAL_far               $FFF6
  $ACE2  B3                         PUSHL
  $ACE3  DE F7 FF                   LEAL_far               $FFF7
  $ACE6  B3                         PUSHL
  $ACE7  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $ACEB  D8 93 AD                   JUMPF_abs              $AD93
  $ACEE  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $ACF1  B3                         PUSHL
  $ACF2  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $ACF5  B3                         PUSHL
  $ACF6  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $ACFA  85 F3                      STORE_near             $F3
  $ACFC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ACFF  D7 0B AD                   JUMPT_abs              $AD0B
  $AD02  81 F3                      LOADL_near             $F3
  $AD04  A6 2C 7D                   LOADR_abs              $7D2C (battle_active_unit)
  $AD07  C1                         CMPNE
  $AD08  D7 93 AD                   JUMPT_abs              $AD93
 >$AD0B  DE F8 FF                   LEAL_far               $FFF8
  $AD0E  B3                         PUSHL
  $AD0F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD12  B4                         POPR
  $AD13  BB                         ADD
  $AD14  B3                         PUSHL
  $AD15  40                         LOADL_qimm   ; inline operand = 0
  $AD16  D4                         BYTE_POPSTORE
  $AD17  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AD1A  B3                         PUSHL
  $AD1B  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AD1E  5D                         LOADR_qimm   ; inline operand = 13
  $AD1F  B5                         MULT
  $AD20  B4                         POPR
  $AD21  BB                         ADD
  $AD22  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $AD25  BB                         ADD
  $AD26  D3                         BYTE_DEREF
  $AD27  A9 13 7D                   BYTE_STORE_abs         $7D13 (attack_result_a)
  $AD2A  A0 0F 00                   BYTE_LOADL_far         $000F
  $AD2D  B3                         PUSHL
  $AD2E  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD31  B3                         PUSHL
  $AD32  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AD35  B3                         PUSHL
  $AD36  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AD39  B3                         PUSHL
  $AD3A  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $AD3E  60                         PUSH_qimm   ; inline operand = 0
  $AD3F  87 F1                      PUSH_near              $F1
  $AD41  3C                         PUSH_quick   ; inline operand = 12
  $AD42  87 F3                      PUSH_near              $F3
  $AD44  8E 8B B7                   PUSH_imm2              $B78B
  $AD47  8E E9 00                   PUSH_imm2              $00E9
  $AD4A  62                         PUSH_qimm   ; inline operand = 2
  $AD4B  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AD4F  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AD52  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AD55  B3                         PUSHL
  $AD56  3C                         PUSH_quick   ; inline operand = 12
  $AD57  87 F3                      PUSH_near              $F3
  $AD59  8E 9F B6                   PUSH_imm2              $B69F
  $AD5C  8E E9 00                   PUSH_imm2              $00E9
  $AD5F  62                         PUSH_qimm   ; inline operand = 2
  $AD60  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AD64  8D 7F                      BYTE_PUSH_imm1         +127
  $AD66  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AD69  B3                         PUSHL
  $AD6A  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AD6D  5D                         LOADR_qimm   ; inline operand = 13
  $AD6E  B5                         MULT
  $AD6F  B4                         POPR
  $AD70  BB                         ADD
  $AD71  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AD74  BB                         ADD
  $AD75  B4                         POPR
  $AD76  B3                         PUSHL
  $AD77  D3                         BYTE_DEREF
  $AD78  DA                         AND
  $AD79  D4                         BYTE_POPSTORE
  $AD7A  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AD7D  D8 92 AD                   JUMPF_abs              $AD92
  $AD80  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AD83  52                         LOADR_qimm   ; inline operand = 2
  $AD84  C0                         CMPEQ
  $AD85  D7 92 AD                   JUMPT_abs              $AD92
  $AD88  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $AD8B  8C FF 00                   LOADR_imm2             $00FF
  $AD8E  C1                         CMPNE
  $AD8F  D8 93 AD                   JUMPF_abs              $AD93
 >$AD92  CF                         RETURN
 >$AD93  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD96  D0                         INC
 >$AD97  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AD9A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD9D  56                         LOADR_qimm   ; inline operand = 6
  $AD9E  C6                         UCMPLT
  $AD9F  D7 C2 AC                   JUMPT_abs              $ACC2
  $ADA2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADA5  D0                         INC
 >$ADA6  A2 FE FF                   BYTE_STORE_far         $FFFE
  $ADA9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADAC  52                         LOADR_qimm   ; inline operand = 2
  $ADAD  C6                         UCMPLT
  $ADAE  D7 BE AC                   JUMPT_abs              $ACBE
  $ADB1  8D 7F                      BYTE_PUSH_imm1         +127
  $ADB3  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADB6  B3                         PUSHL
  $ADB7  A0 0F 00                   BYTE_LOADL_far         $000F
  $ADBA  5D                         LOADR_qimm   ; inline operand = 13
  $ADBB  B5                         MULT
  $ADBC  B4                         POPR
  $ADBD  BB                         ADD
  $ADBE  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $ADC1  BB                         ADD
  $ADC2  B4                         POPR
  $ADC3  B3                         PUSHL
  $ADC4  D3                         BYTE_DEREF
  $ADC5  DA                         AND
  $ADC6  D4                         BYTE_POPSTORE
  $ADC7  CF                         RETURN

; ============================================================
; sub $ADC8   (frame_off=-3, body @ $ADCD)
; ============================================================
  $ADCD  41                         LOADL_qimm   ; inline operand = 1
  $ADCE  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $ADD1  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $ADD4  2B                         STORE_quick   ; inline operand = 11
  $ADD5  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $ADD8  B3                         PUSHL
  $ADD9  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $ADDC  5D                         LOADR_qimm   ; inline operand = 13
  $ADDD  B5                         MULT
  $ADDE  B4                         POPR
  $ADDF  BB                         ADD
  $ADE0  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $ADE3  BB                         ADD
  $ADE4  D3                         BYTE_DEREF
  $ADE5  A9 13 7D                   BYTE_STORE_abs         $7D13 (attack_result_a)
  $ADE8  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADEB  B3                         PUSHL
  $ADEC  A0 0F 00                   BYTE_LOADL_far         $000F
  $ADEF  5D                         LOADR_qimm   ; inline operand = 13
  $ADF0  B5                         MULT
  $ADF1  B4                         POPR
  $ADF2  BB                         ADD
  $ADF3  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $ADF6  BB                         ADD
  $ADF7  D3                         BYTE_DEREF
  $ADF8  A9 14 7D                   BYTE_STORE_abs         $7D14 (attack_result_b)
  $ADFB  A0 0F 00                   BYTE_LOADL_far         $000F
  $ADFE  B3                         PUSHL
  $ADFF  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE02  B3                         PUSHL
  $AE03  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AE06  B3                         PUSHL
  $AE07  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AE0A  B3                         PUSHL
  $AE0B  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $AE0F  60                         PUSH_qimm   ; inline operand = 0
  $AE10  61                         PUSH_qimm   ; inline operand = 1
  $AE11  3C                         PUSH_quick   ; inline operand = 12
  $AE12  3B                         PUSH_quick   ; inline operand = 11
  $AE13  8E 8B B7                   PUSH_imm2              $B78B
  $AE16  8E E9 00                   PUSH_imm2              $00E9
  $AE19  62                         PUSH_qimm   ; inline operand = 2
  $AE1A  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AE1E  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AE21  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE24  B3                         PUSHL
  $AE25  3C                         PUSH_quick   ; inline operand = 12
  $AE26  3B                         PUSH_quick   ; inline operand = 11
  $AE27  8E 9F B6                   PUSH_imm2              $B69F
  $AE2A  8E E9 00                   PUSH_imm2              $00E9
  $AE2D  62                         PUSH_qimm   ; inline operand = 2
  $AE2E  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AE32  8D 7F                      BYTE_PUSH_imm1         +127
  $AE34  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AE37  B3                         PUSHL
  $AE38  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AE3B  5D                         LOADR_qimm   ; inline operand = 13
  $AE3C  B5                         MULT
  $AE3D  B4                         POPR
  $AE3E  BB                         ADD
  $AE3F  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AE42  BB                         ADD
  $AE43  B4                         POPR
  $AE44  B3                         PUSHL
  $AE45  D3                         BYTE_DEREF
  $AE46  DA                         AND
  $AE47  D4                         BYTE_POPSTORE
  $AE48  CF                         RETURN

; ============================================================
; sub $AE49   (frame_off=+0, body @ $AE4E)
; ============================================================
  $AE4E  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE51  54                         LOADR_qimm   ; inline operand = 4
  $AE52  C0                         CMPEQ
  $AE53  D8 8E AE                   JUMPF_abs              $AE8E
  $AE56  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AE59  B3                         PUSHL
  $AE5A  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AE5D  B3                         PUSHL
  $AE5E  8E D5 AE                   PUSH_imm2              $AED5
  $AE61  8E EE 00                   PUSH_imm2              $00EE
  $AE64  62                         PUSH_qimm   ; inline operand = 2
  $AE65  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AE69  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE6C  B3                         PUSHL
  $AE6D  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE70  B3                         PUSHL
  $AE71  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE74  B3                         PUSHL
  $AE75  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE78  B3                         PUSHL
  $AE79  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $AE7D  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AE80  8E B2 AD                   PUSH_imm2              $ADB2
  $AE83  8E EE 00                   PUSH_imm2              $00EE
  $AE86  62                         PUSH_qimm   ; inline operand = 2
  $AE87  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AE8B  D6 A2 AE                   JUMP_abs               $AEA2
 >$AE8E  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE91  B3                         PUSHL
  $AE92  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE95  B3                         PUSHL
  $AE96  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AE99  B3                         PUSHL
  $AE9A  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AE9D  B3                         PUSHL
  $AE9E  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
 >$AEA2  41                         LOADL_qimm   ; inline operand = 1
  $AEA3  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $AEA6  CF                         RETURN

; ============================================================
; sub $AEA7   (frame_off=-10, body @ $AEAC)
; ============================================================
  $AEAC  40                         LOADL_qimm   ; inline operand = 0
  $AEAD  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $AEB0  41                         LOADL_qimm   ; inline operand = 1
  $AEB1  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $AEB4  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $AEB7  27                         STORE_quick   ; inline operand = 7
  $AEB8  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AEBB  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AEBE  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AEC1  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AEC4  A0 0D 00                   BYTE_LOADL_far         $000D
  $AEC7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AECA  A0 0F 00                   BYTE_LOADL_far         $000F
  $AECD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AED0  A0 11 00                   BYTE_LOADL_far         $0011
  $AED3  D1                         DEC
  $AED4  B3                         PUSHL
  $AED5  DE FE FF                   LEAL_far               $FFFE
  $AED8  B3                         PUSHL
  $AED9  DE FF FF                   LEAL_far               $FFFF
  $AEDC  B3                         PUSHL
  $AEDD  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AEE1  A0 0D 00                   BYTE_LOADL_far         $000D
  $AEE4  B3                         PUSHL
  $AEE5  A0 0F 00                   BYTE_LOADL_far         $000F
  $AEE8  5D                         LOADR_qimm   ; inline operand = 13
  $AEE9  B5                         MULT
  $AEEA  B4                         POPR
  $AEEB  BB                         ADD
  $AEEC  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $AEEF  BB                         ADD
  $AEF0  D3                         BYTE_DEREF
  $AEF1  A9 14 7D                   BYTE_STORE_abs         $7D14 (attack_result_b)
  $AEF4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AEF7  B3                         PUSHL
  $AEF8  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AEFB  5D                         LOADR_qimm   ; inline operand = 13
  $AEFC  B5                         MULT
  $AEFD  B4                         POPR
  $AEFE  BB                         ADD
  $AEFF  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $AF02  BB                         ADD
  $AF03  D3                         BYTE_DEREF
  $AF04  A9 13 7D                   BYTE_STORE_abs         $7D13 (attack_result_a)
  $AF07  6A                         PUSH_qimm   ; inline operand = 10
  $AF08  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AF0C  D0                         INC
  $AF0D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AF10  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $AF13  B3                         PUSHL
  $AF14  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $AF17  B3                         PUSHL
  $AF18  8E D5 AE                   PUSH_imm2              $AED5
  $AF1B  8E EE 00                   PUSH_imm2              $00EE
  $AF1E  62                         PUSH_qimm   ; inline operand = 2
  $AF1F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF23  8E AA A5                   PUSH_imm2              $A5AA
  $AF26  8E F4 00                   PUSH_imm2              $00F4
  $AF29  62                         PUSH_qimm   ; inline operand = 2
  $AF2A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AF2E  3C                         PUSH_quick   ; inline operand = 12
  $AF2F  37                         PUSH_quick   ; inline operand = 7
  $AF30  E9 F2 AB 04                CALL_abs_imm1          $ABF2 (draw_combat_matchup) {bytecode}, $04
  $AF34  40                         LOADL_qimm   ; inline operand = 0
  $AF35  D6 0E B0                   JUMP_abs               $B00E
 >$AF38  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF3B  B3                         PUSHL
  $AF3C  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF3F  B3                         PUSHL
  $AF40  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF43  B3                         PUSHL
  $AF44  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF47  B3                         PUSHL
  $AF48  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $AF4C  60                         PUSH_qimm   ; inline operand = 0
  $AF4D  61                         PUSH_qimm   ; inline operand = 1
  $AF4E  3C                         PUSH_quick   ; inline operand = 12
  $AF4F  37                         PUSH_quick   ; inline operand = 7
  $AF50  8E 8B B7                   PUSH_imm2              $B78B
  $AF53  8E E9 00                   PUSH_imm2              $00E9
  $AF56  62                         PUSH_qimm   ; inline operand = 2
  $AF57  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AF5B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AF5E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AF61  8C FF 00                   LOADR_imm2             $00FF
  $AF64  C1                         CMPNE
  $AF65  D8 E2 AF                   JUMPF_abs              $AFE2
  $AF68  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AF6B  51                         LOADR_qimm   ; inline operand = 1
  $AF6C  C0                         CMPEQ
  $AF6D  D8 7F AF                   JUMPF_abs              $AF7F
  $AF70  3C                         PUSH_quick   ; inline operand = 12
  $AF71  8E B2 AD                   PUSH_imm2              $ADB2
  $AF74  8E EE 00                   PUSH_imm2              $00EE
  $AF77  62                         PUSH_qimm   ; inline operand = 2
  $AF78  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AF7C  D6 CB AF                   JUMP_abs               $AFCB
 >$AF7F  07                         LOADL_quick   ; inline operand = 7
  $AF80  8F 12                      BYTE_ADD_imm1          +18
  $AF82  B3                         PUSHL
  $AF83  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF86  B3                         PUSHL
  $AF87  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF8A  54                         LOADR_qimm   ; inline operand = 4
  $AF8B  BD                         LSHIFT
  $AF8C  B4                         POPR
  $AF8D  DB                         OR
  $AF8E  D4                         BYTE_POPSTORE
  $AF8F  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF92  B3                         PUSHL
  $AF93  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF96  B3                         PUSHL
  $AF97  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AF9A  B3                         PUSHL
  $AF9B  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF9E  B3                         PUSHL
  $AF9F  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $AFA3  37                         PUSH_quick   ; inline operand = 7
  $AFA4  8E B2 AD                   PUSH_imm2              $ADB2
  $AFA7  8E EE 00                   PUSH_imm2              $00EE
  $AFAA  62                         PUSH_qimm   ; inline operand = 2
  $AFAB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AFAF  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $AFB2  8C FF 00                   LOADR_imm2             $00FF
  $AFB5  C0                         CMPEQ
  $AFB6  D8 CB AF                   JUMPF_abs              $AFCB
  $AFB9  37                         PUSH_quick   ; inline operand = 7
  $AFBA  A0 0F 00                   BYTE_LOADL_far         $000F
  $AFBD  B3                         PUSHL
  $AFBE  A0 0D 00                   BYTE_LOADL_far         $000D
  $AFC1  B3                         PUSHL
  $AFC2  A0 11 00                   BYTE_LOADL_far         $0011
  $AFC5  D1                         DEC
  $AFC6  B3                         PUSHL
  $AFC7  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
 >$AFCB  8D 7F                      BYTE_PUSH_imm1         +127
  $AFCD  A0 0D 00                   BYTE_LOADL_far         $000D
  $AFD0  B3                         PUSHL
  $AFD1  A0 0F 00                   BYTE_LOADL_far         $000F
  $AFD4  5D                         LOADR_qimm   ; inline operand = 13
  $AFD5  B5                         MULT
  $AFD6  B4                         POPR
  $AFD7  BB                         ADD
  $AFD8  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AFDB  BB                         ADD
  $AFDC  B4                         POPR
  $AFDD  B3                         PUSHL
  $AFDE  D3                         BYTE_DEREF
  $AFDF  DA                         AND
  $AFE0  D4                         BYTE_POPSTORE
  $AFE1  CF                         RETURN
 >$AFE2  3C                         PUSH_quick   ; inline operand = 12
  $AFE3  37                         PUSH_quick   ; inline operand = 7
  $AFE4  E9 F2 AB 04                CALL_abs_imm1          $ABF2 (draw_combat_matchup) {bytecode}, $04
  $AFE8  3C                         PUSH_quick   ; inline operand = 12
  $AFE9  8E B2 AD                   PUSH_imm2              $ADB2
  $AFEC  8E EE 00                   PUSH_imm2              $00EE
  $AFEF  62                         PUSH_qimm   ; inline operand = 2
  $AFF0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AFF4  8D 7F                      BYTE_PUSH_imm1         +127
  $AFF6  A0 0D 00                   BYTE_LOADL_far         $000D
  $AFF9  B3                         PUSHL
  $AFFA  A0 0F 00                   BYTE_LOADL_far         $000F
  $AFFD  5D                         LOADR_qimm   ; inline operand = 13
  $AFFE  B5                         MULT
  $AFFF  B4                         POPR
  $B000  BB                         ADD
  $B001  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B004  BB                         ADD
  $B005  B4                         POPR
  $B006  B3                         PUSHL
  $B007  D3                         BYTE_DEREF
  $B008  DA                         AND
  $B009  D4                         BYTE_POPSTORE
  $B00A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B00D  D0                         INC
 >$B00E  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B011  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B014  B3                         PUSHL
  $B015  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B018  B4                         POPR
  $B019  C6                         UCMPLT
  $B01A  D7 38 AF                   JUMPT_abs              $AF38
  $B01D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B020  B3                         PUSHL
  $B021  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B024  5D                         LOADR_qimm   ; inline operand = 13
  $B025  B5                         MULT
  $B026  B4                         POPR
  $B027  BB                         ADD
  $B028  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B02B  BB                         ADD
  $B02C  D3                         BYTE_DEREF
  $B02D  53                         LOADR_qimm   ; inline operand = 3
  $B02E  C0                         CMPEQ
  $B02F  D7 9C B0                   JUMPT_abs              $B09C
  $B032  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B035  B3                         PUSHL
  $B036  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B039  5D                         LOADR_qimm   ; inline operand = 13
  $B03A  B5                         MULT
  $B03B  B4                         POPR
  $B03C  BB                         ADD
  $B03D  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B040  BB                         ADD
  $B041  D3                         BYTE_DEREF
  $B042  8B 20                      BYTE_LOADR_imm1        +32
  $B044  DA                         AND
  $B045  D7 9C B0                   JUMPT_abs              $B09C
  $B048  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B04B  B3                         PUSHL
  $B04C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B04F  5D                         LOADR_qimm   ; inline operand = 13
  $B050  B5                         MULT
  $B051  B4                         POPR
  $B052  BB                         ADD
  $B053  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B056  BB                         ADD
  $B057  D3                         BYTE_DEREF
  $B058  5F                         LOADR_qimm   ; inline operand = 15
  $B059  DA                         AND
  $B05A  D7 9C B0                   JUMPT_abs              $B09C
  $B05D  07                         LOADL_quick   ; inline operand = 7
  $B05E  75                         ADD_qimm   ; inline operand = 5
  $B05F  D3                         BYTE_DEREF
  $B060  B3                         PUSHL
  $B061  8D 64                      BYTE_PUSH_imm1         +100
  $B063  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B067  B4                         POPR
  $B068  C6                         UCMPLT
  $B069  D8 70 B0                   JUMPF_abs              $B070
  $B06C  41                         LOADL_qimm   ; inline operand = 1
  $B06D  D6 71 B0                   JUMP_abs               $B071
 >$B070  40                         LOADL_qimm   ; inline operand = 0
 >$B071  D8 9C B0                   JUMPF_abs              $B09C
  $B074  07                         LOADL_quick   ; inline operand = 7
  $B075  8F 12                      BYTE_ADD_imm1          +18
  $B077  B3                         PUSHL
  $B078  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B07B  B3                         PUSHL
  $B07C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B07F  54                         LOADR_qimm   ; inline operand = 4
  $B080  BD                         LSHIFT
  $B081  B4                         POPR
  $B082  DB                         OR
  $B083  D4                         BYTE_POPSTORE
  $B084  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B087  B3                         PUSHL
  $B088  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B08B  B3                         PUSHL
  $B08C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B08F  B3                         PUSHL
  $B090  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B093  B3                         PUSHL
  $B094  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $B098  41                         LOADL_qimm   ; inline operand = 1
  $B099  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$B09C  8E FD AB                   PUSH_imm2              $ABFD
  $B09F  8E E0 00                   PUSH_imm2              $00E0
  $B0A2  62                         PUSH_qimm   ; inline operand = 2
  $B0A3  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B0A7  37                         PUSH_quick   ; inline operand = 7
  $B0A8  8E B2 AD                   PUSH_imm2              $ADB2
  $B0AB  8E EE 00                   PUSH_imm2              $00EE
  $B0AE  62                         PUSH_qimm   ; inline operand = 2
  $B0AF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B0B3  8D 7F                      BYTE_PUSH_imm1         +127
  $B0B5  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B0B8  B3                         PUSHL
  $B0B9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0BC  5D                         LOADR_qimm   ; inline operand = 13
  $B0BD  B5                         MULT
  $B0BE  B4                         POPR
  $B0BF  BB                         ADD
  $B0C0  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B0C3  BB                         ADD
  $B0C4  B4                         POPR
  $B0C5  B3                         PUSHL
  $B0C6  D3                         BYTE_DEREF
  $B0C7  DA                         AND
  $B0C8  D4                         BYTE_POPSTORE
  $B0C9  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B0CC  D8 F7 B0                   JUMPF_abs              $B0F7
  $B0CF  8D 7F                      BYTE_PUSH_imm1         +127
  $B0D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B0D4  B3                         PUSHL
  $B0D5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B0D8  5D                         LOADR_qimm   ; inline operand = 13
  $B0D9  B5                         MULT
  $B0DA  B4                         POPR
  $B0DB  BB                         ADD
  $B0DC  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B0DF  BB                         ADD
  $B0E0  B4                         POPR
  $B0E1  B3                         PUSHL
  $B0E2  D3                         BYTE_DEREF
  $B0E3  DA                         AND
  $B0E4  D4                         BYTE_POPSTORE
  $B0E5  37                         PUSH_quick   ; inline operand = 7
  $B0E6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B0E9  B3                         PUSHL
  $B0EA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B0ED  B3                         PUSHL
  $B0EE  A0 11 00                   BYTE_LOADL_far         $0011
  $B0F1  D1                         DEC
  $B0F2  B3                         PUSHL
  $B0F3  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
 >$B0F7  CF                         RETURN

; ============================================================
; sub $B0F8   (frame_off=-5, body @ $B0FD)
; ============================================================
  $B0FD  A0 0B 00                   BYTE_LOADL_far         $000B
  $B100  B3                         PUSHL
  $B101  A0 0D 00                   BYTE_LOADL_far         $000D
  $B104  5D                         LOADR_qimm   ; inline operand = 13
  $B105  B5                         MULT
  $B106  B4                         POPR
  $B107  BB                         ADD
  $B108  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B10B  BB                         ADD
  $B10C  D3                         BYTE_DEREF
  $B10D  5F                         LOADR_qimm   ; inline operand = 15
  $B10E  DA                         AND
  $B10F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B112  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B115  D7 36 B1                   JUMPT_abs              $B136
  $B118  A5 0C 7D                   BYTE_LOADL_abs         $7D0C (battle_action_type)
  $B11B  B3                         PUSHL
  $B11C  A0 0D 00                   BYTE_LOADL_far         $000D
  $B11F  B3                         PUSHL
  $B120  A0 0B 00                   BYTE_LOADL_far         $000B
  $B123  B3                         PUSHL
  $B124  E9 49 AE 06                CALL_abs_imm1          $AE49 (animate_attack_step) {bytecode}, $06
  $B128  8E AE BD                   PUSH_imm2              $BDAE
  $B12B  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $B12F  61                         PUSH_qimm   ; inline operand = 1
  $B130  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $B134  41                         LOADL_qimm   ; inline operand = 1
  $B135  CF                         RETURN
 >$B136  A0 0D 00                   BYTE_LOADL_far         $000D
  $B139  B3                         PUSHL
  $B13A  A0 0B 00                   BYTE_LOADL_far         $000B
  $B13D  B3                         PUSHL
  $B13E  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B142  85 FB                      STORE_near             $FB
  $B144  87 FB                      PUSH_near              $FB
  $B146  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B149  E9 9B 92 04                CALL_abs_imm1          $929B (can_attack) {native}, $04
  $B14D  D7 52 B1                   JUMPT_abs              $B152
  $B150  40                         LOADL_qimm   ; inline operand = 0
  $B151  CF                         RETURN
 >$B152  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B155  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B159  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B15C  87 FB                      PUSH_near              $FB
  $B15E  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B162  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B165  A5 0C 7D                   BYTE_LOADL_abs         $7D0C (battle_action_type)
  $B168  D9 03 00 01 00 79 B1 02 00 99 B1 04 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$B179 2=>$B199 4=>$B1AA default=>$B187
 >$B179  A0 0D 00                   BYTE_LOADL_far         $000D
  $B17C  B3                         PUSHL
  $B17D  A0 0B 00                   BYTE_LOADL_far         $000B
  $B180  B3                         PUSHL
  $B181  87 FB                      PUSH_near              $FB
  $B183  E9 C8 AD 06                CALL_abs_imm1          $ADC8 (resolve_single_attack) {bytecode}, $06
 >$B187  A0 11 00                   BYTE_LOADL_far         $0011
  $B18A  B3                         PUSHL
  $B18B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B18E  B3                         PUSHL
  $B18F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B192  B3                         PUSHL
  $B193  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B197  41                         LOADL_qimm   ; inline operand = 1
  $B198  CF                         RETURN
 >$B199  A0 0D 00                   BYTE_LOADL_far         $000D
  $B19C  B3                         PUSHL
  $B19D  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1A0  B3                         PUSHL
  $B1A1  87 FB                      PUSH_near              $FB
  $B1A3  E9 49 AC 06                CALL_abs_imm1          $AC49 (attack_all_adjacent) {bytecode}, $06
  $B1A7  D6 87 B1                   JUMP_abs               $B187
 >$B1AA  A0 0F 00                   BYTE_LOADL_far         $000F
  $B1AD  B3                         PUSHL
  $B1AE  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1B1  B3                         PUSHL
  $B1B2  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1B5  B3                         PUSHL
  $B1B6  87 FB                      PUSH_near              $FB
  $B1B8  E9 A7 AE 08                CALL_abs_imm1          $AEA7 (resolve_charge_attack) {bytecode}, $08
  $B1BC  D6 87 B1                   JUMP_abs               $B187

; ============================================================
; sub $B1BF   (frame_off=-5, body @ $B1C4)
; ============================================================
  $B1C4  40                         LOADL_qimm   ; inline operand = 0
  $B1C5  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B1C8  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1CB  B3                         PUSHL
  $B1CC  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1CF  B3                         PUSHL
  $B1D0  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B1D4  2B                         STORE_quick   ; inline operand = 11
  $B1D5  3B                         PUSH_quick   ; inline operand = 11
  $B1D6  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B1DA  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B1DD  8D 20                      BYTE_PUSH_imm1         +32
  $B1DF  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1E2  B3                         PUSHL
  $B1E3  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1E6  5D                         LOADR_qimm   ; inline operand = 13
  $B1E7  B5                         MULT
  $B1E8  B4                         POPR
  $B1E9  BB                         ADD
  $B1EA  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B1ED  BB                         ADD
  $B1EE  B4                         POPR
  $B1EF  B3                         PUSHL
  $B1F0  D3                         BYTE_DEREF
  $B1F1  DB                         OR
  $B1F2  D4                         BYTE_POPSTORE
  $B1F3  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1F6  B3                         PUSHL
  $B1F7  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1FA  B3                         PUSHL
  $B1FB  8E D5 AE                   PUSH_imm2              $AED5
  $B1FE  8E EE 00                   PUSH_imm2              $00EE
  $B201  62                         PUSH_qimm   ; inline operand = 2
  $B202  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B206  0B                         LOADL_quick   ; inline operand = 11
  $B207  D8 29 B2                   JUMPF_abs              $B229
  $B20A  61                         PUSH_qimm   ; inline operand = 1
  $B20B  3B                         PUSH_quick   ; inline operand = 11
  $B20C  E9 14 83 04                CALL_abs_imm1          $8314 (unit_take_casualty) {native}, $04
  $B210  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B213  8D 7F                      BYTE_PUSH_imm1         +127
  $B215  A0 0B 00                   BYTE_LOADL_far         $000B
  $B218  B3                         PUSHL
  $B219  A0 0D 00                   BYTE_LOADL_far         $000D
  $B21C  5D                         LOADR_qimm   ; inline operand = 13
  $B21D  B5                         MULT
  $B21E  B4                         POPR
  $B21F  BB                         ADD
  $B220  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B223  BB                         ADD
  $B224  B4                         POPR
  $B225  B3                         PUSHL
  $B226  D3                         BYTE_DEREF
  $B227  DA                         AND
  $B228  D4                         BYTE_POPSTORE
 >$B229  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B22C  CF                         RETURN

; ============================================================
; sub $B22D   (frame_off=-3, body @ $B232)
; ============================================================
  $B232  A0 0D 00                   BYTE_LOADL_far         $000D
  $B235  B3                         PUSHL
  $B236  A0 0B 00                   BYTE_LOADL_far         $000B
  $B239  B3                         PUSHL
  $B23A  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B23E  2B                         STORE_quick   ; inline operand = 11
  $B23F  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B242  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B246  D8 57 B2                   JUMPF_abs              $B257
  $B249  A0 0F 00                   BYTE_LOADL_far         $000F
  $B24C  D8 53 B2                   JUMPF_abs              $B253
  $B24F  40                         LOADL_qimm   ; inline operand = 0
  $B250  D6 70 B2                   JUMP_abs               $B270
 >$B253  41                         LOADL_qimm   ; inline operand = 1
  $B254  D6 70 B2                   JUMP_abs               $B270
 >$B257  3B                         PUSH_quick   ; inline operand = 11
  $B258  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B25C  D8 6D B2                   JUMPF_abs              $B26D
  $B25F  A0 0F 00                   BYTE_LOADL_far         $000F
  $B262  D8 69 B2                   JUMPF_abs              $B269
  $B265  42                         LOADL_qimm   ; inline operand = 2
  $B266  D6 70 B2                   JUMP_abs               $B270
 >$B269  43                         LOADL_qimm   ; inline operand = 3
  $B26A  D6 70 B2                   JUMP_abs               $B270
 >$B26D  8A FF 00                   LOADL_imm2             $00FF
 >$B270  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B273  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B276  B3                         PUSHL
  $B277  8E 04 A4                   PUSH_imm2              $A404
  $B27A  8E F4 00                   PUSH_imm2              $00F4
  $B27D  62                         PUSH_qimm   ; inline operand = 2
  $B27E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B282  CF                         RETURN

; ============================================================
; sub $B283   (frame_off=-2, body @ $B288)
; ============================================================
  $B288  3C                         PUSH_quick   ; inline operand = 12
  $B289  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B28D  59                         LOADR_qimm   ; inline operand = 9
  $B28E  B5                         MULT
  $B28F  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B292  BB                         ADD
  $B293  B0                         DEREF
  $B294  B0                         DEREF
  $B295  2B                         STORE_quick   ; inline operand = 11
  $B296  8E AA A5                   PUSH_imm2              $A5AA
  $B299  8E F4 00                   PUSH_imm2              $00F4
  $B29C  62                         PUSH_qimm   ; inline operand = 2
  $B29D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B2A1  61                         PUSH_qimm   ; inline operand = 1
  $B2A2  3B                         PUSH_quick   ; inline operand = 11
  $B2A3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B2A7  B3                         PUSHL
  $B2A8  8E B6 BD                   PUSH_imm2              $BDB6 (msg_betray_the_s_army)
  $B2AB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B2AF  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $B2B2  CF                         RETURN

; ============================================================
; sub $B2B3   (frame_off=-9, body @ $B2B8)
; ============================================================
  $B2B8  40                         LOADL_qimm   ; inline operand = 0
  $B2B9  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B2BC  40                         LOADL_qimm   ; inline operand = 0
  $B2BD  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$B2C0  41                         LOADL_qimm   ; inline operand = 1
  $B2C1  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B2C4  40                         LOADL_qimm   ; inline operand = 0
  $B2C5  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B2C8  60                         PUSH_qimm   ; inline operand = 0
  $B2C9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B2CC  B3                         PUSHL
  $B2CD  60                         PUSH_qimm   ; inline operand = 0
  $B2CE  61                         PUSH_qimm   ; inline operand = 1
  $B2CF  8E 28 A0                   PUSH_imm2              $A028
  $B2D2  8E EA 00                   PUSH_imm2              $00EA
  $B2D5  62                         PUSH_qimm   ; inline operand = 2
  $B2D6  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $B2DA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B2DD  40                         LOADL_qimm   ; inline operand = 0
  $B2DE  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B2E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2E4  8B 31                      BYTE_LOADR_imm1        +49
  $B2E6  C0                         CMPEQ
  $B2E7  D8 EB B2                   JUMPF_abs              $B2EB
  $B2EA  CF                         RETURN
 >$B2EB  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B2EE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B2F1  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B2F4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B2F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2FA  D1                         DEC
  $B2FB  B3                         PUSHL
  $B2FC  DE FD FF                   LEAL_far               $FFFD
  $B2FF  B3                         PUSHL
  $B300  DE FE FF                   LEAL_far               $FFFE
  $B303  B3                         PUSHL
  $B304  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B308  D8 C4 B2                   JUMPF_abs              $B2C4
  $B30B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B30E  B3                         PUSHL
  $B30F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B312  B3                         PUSHL
  $B313  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B317  85 F7                      STORE_near             $F7
  $B319  81 F7                      LOADL_near             $F7
  $B31B  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B31E  81 F7                      LOADL_near             $F7
  $B320  D8 5C B3                   JUMPF_abs              $B35C
  $B323  87 F7                      PUSH_near              $F7
  $B325  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B328  E9 FB 92 04                CALL_abs_imm1          $92FB (are_units_allied) {native}, $04
  $B32C  D8 5C B3                   JUMPF_abs              $B35C
  $B32F  87 F7                      PUSH_near              $F7
  $B331  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B334  E9 8F 89 04                CALL_abs_imm1          $898F (can_units_cooperate) {native}, $04
  $B338  D8 C4 B2                   JUMPF_abs              $B2C4
  $B33B  87 F7                      PUSH_near              $F7
  $B33D  E9 83 B2 02                CALL_abs_imm1          $B283 (confirm_coop_attack) {bytecode}, $02
  $B341  D8 C0 B2                   JUMPF_abs              $B2C0
  $B344  41                         LOADL_qimm   ; inline operand = 1
  $B345  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B348  61                         PUSH_qimm   ; inline operand = 1
  $B349  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B34C  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B350  B3                         PUSHL
  $B351  8E AF AB                   PUSH_imm2              $ABAF (set_coop_formation)
  $B354  8E EB 00                   PUSH_imm2              $00EB
  $B357  62                         PUSH_qimm   ; inline operand = 2
  $B358  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$B35C  A5 0C 7D                   BYTE_LOADL_abs         $7D0C (battle_action_type)
  $B35F  53                         LOADR_qimm   ; inline operand = 3
  $B360  C0                         CMPEQ
  $B361  D8 E2 B3                   JUMPF_abs              $B3E2
  $B364  41                         LOADL_qimm   ; inline operand = 1
  $B365  A9 63 7F                   BYTE_STORE_abs         $7F63
  $B368  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B36B  B3                         PUSHL
  $B36C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B36F  B3                         PUSHL
  $B370  8E B3 B8                   PUSH_imm2              $B8B3
  $B373  8E E9 00                   PUSH_imm2              $00E9
  $B376  62                         PUSH_qimm   ; inline operand = 2
  $B377  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B37B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B37E  D8 90 B3                   JUMPF_abs              $B390
  $B381  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B384  B3                         PUSHL
  $B385  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B388  B3                         PUSHL
  $B389  E9 BF B1 04                CALL_abs_imm1          $B1BF (apply_cell_fire_damage) {bytecode}, $04
  $B38D  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B390  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B393  D7 AC B3                   JUMPT_abs              $B3AC
  $B396  A5 62 7F                   BYTE_LOADL_abs         $7F62
  $B399  D7 AC B3                   JUMPT_abs              $B3AC
  $B39C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B39F  B3                         PUSHL
  $B3A0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B3A3  B3                         PUSHL
  $B3A4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B3A7  B3                         PUSHL
  $B3A8  E9 2D B2 06                CALL_abs_imm1          $B22D (defender_response) {bytecode}, $06
 >$B3AC  40                         LOADL_qimm   ; inline operand = 0
  $B3AD  A9 62 7F                   BYTE_STORE_abs         $7F62
  $B3B0  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B3B3  B3                         PUSHL
  $B3B4  87 F7                      PUSH_near              $F7
  $B3B6  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B3BA  B3                         PUSHL
  $B3BB  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B3BE  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B3C2  B3                         PUSHL
  $B3C3  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B3C7  8D 7F                      BYTE_PUSH_imm1         +127
  $B3C9  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B3CC  B3                         PUSHL
  $B3CD  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B3D0  5D                         LOADR_qimm   ; inline operand = 13
  $B3D1  B5                         MULT
  $B3D2  B4                         POPR
  $B3D3  BB                         ADD
  $B3D4  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B3D7  BB                         ADD
  $B3D8  B4                         POPR
  $B3D9  B3                         PUSHL
  $B3DA  D3                         BYTE_DEREF
  $B3DB  DA                         AND
  $B3DC  D4                         BYTE_POPSTORE
  $B3DD  41                         LOADL_qimm   ; inline operand = 1
  $B3DE  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B3E1  CF                         RETURN
 >$B3E2  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B3E5  B3                         PUSHL
  $B3E6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B3E9  B3                         PUSHL
  $B3EA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B3ED  B3                         PUSHL
  $B3EE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B3F1  B3                         PUSHL
  $B3F2  E9 F8 B0 08                CALL_abs_imm1          $B0F8 (resolve_attack_by_type) {bytecode}, $08
  $B3F6  D8 C4 B2                   JUMPF_abs              $B2C4
  $B3F9  CF                         RETURN

; ============================================================
; sub $B3FA   (frame_off=-1, body @ $B3FF)
; ============================================================
  $B3FF  8E AA A5                   PUSH_imm2              $A5AA
  $B402  8E F4 00                   PUSH_imm2              $00F4
  $B405  62                         PUSH_qimm   ; inline operand = 2
  $B406  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B40A  61                         PUSH_qimm   ; inline operand = 1
  $B40B  61                         PUSH_qimm   ; inline operand = 1
  $B40C  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B410  8E CC BD                   PUSH_imm2              $BDCC (msg_1_simult_2_normal_3)
  $B413  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B417  61                         PUSH_qimm   ; inline operand = 1
  $B418  64                         PUSH_qimm   ; inline operand = 4
  $B419  61                         PUSH_qimm   ; inline operand = 1
  $B41A  60                         PUSH_qimm   ; inline operand = 0
  $B41B  61                         PUSH_qimm   ; inline operand = 1
  $B41C  60                         PUSH_qimm   ; inline operand = 0
  $B41D  64                         PUSH_qimm   ; inline operand = 4
  $B41E  8E 03 BE                   PUSH_imm2              $BE03
  $B421  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $B425  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B428  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B42B  D5 01 00 06 00 64 B4 3E B4 64 B4 3F ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 65535=>$B43E 0=>$B464 1=>$B43F 2=>$B43F 3=>$B43F 4=>$B43F default=>$B464
 >$B43E  CF                         RETURN
 >$B43F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B442  51                         LOADR_qimm   ; inline operand = 1
  $B443  C0                         CMPEQ
  $B444  D8 4B B4                   JUMPF_abs              $B44B
  $B447  42                         LOADL_qimm   ; inline operand = 2
  $B448  D6 54 B4                   JUMP_abs               $B454
 >$B44B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B44E  52                         LOADR_qimm   ; inline operand = 2
  $B44F  C0                         CMPEQ
  $B450  D8 57 B4                   JUMPF_abs              $B457
  $B453  41                         LOADL_qimm   ; inline operand = 1
 >$B454  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B457  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B45A  A9 0C 7D                   BYTE_STORE_abs         $7D0C (battle_action_type)
  $B45D  AC B3 B2                   CALL_abs               $B2B3 (cmd_attack) {bytecode}
  $B460  40                         LOADL_qimm   ; inline operand = 0
  $B461  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
 >$B464  CF                         RETURN

; ============================================================
; sub $B465   (frame_off=+0, body @ $B46A)
; ============================================================
  $B46A  AC 21 BA                   CALL_abs               $BA21 (run_post_battle_resolution) {bytecode}
  $B46D  CF                         RETURN

; ============================================================
; sub $B46E   (frame_off=+0, body @ $B473)
; ============================================================
  $B473  A5 09 7D                   BYTE_LOADL_abs         $7D09 (battle_phase)
  $B476  D2                         LSHIFT1
  $B477  8C 04 BE                   LOADR_imm2             $BE04 (duel_phase_handlers)
  $B47A  BB                         ADD
  $B47B  B0                         DEREF
  $B47C  DD                         CALLPTR
  $B47D  CF                         RETURN

; ============================================================
; sub $B47E   (frame_off=-5, body @ $B483)
; ============================================================
  $B483  0C                         LOADL_quick   ; inline operand = 12
  $B484  8F 12                      BYTE_ADD_imm1          +18
  $B486  D3                         BYTE_DEREF
  $B487  54                         LOADR_qimm   ; inline operand = 4
  $B488  BE                         URSHIFT
  $B489  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B48C  0C                         LOADL_quick   ; inline operand = 12
  $B48D  8F 12                      BYTE_ADD_imm1          +18
  $B48F  D3                         BYTE_DEREF
  $B490  5F                         LOADR_qimm   ; inline operand = 15
  $B491  DA                         AND
  $B492  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B495  0C                         LOADL_quick   ; inline operand = 12
  $B496  72                         ADD_qimm   ; inline operand = 2
  $B497  D3                         BYTE_DEREF
  $B498  8B 40                      BYTE_LOADR_imm1        +64
  $B49A  DA                         AND
  $B49B  D8 A0 B4                   JUMPF_abs              $B4A0
  $B49E  41                         LOADL_qimm   ; inline operand = 1
  $B49F  CF                         RETURN
 >$B4A0  3C                         PUSH_quick   ; inline operand = 12
  $B4A1  E9 AF 99 02                CALL_abs_imm1          $99AF {native}, $02
  $B4A5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B4A8  B3                         PUSHL
  $B4A9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4AC  B3                         PUSHL
  $B4AD  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B4B0  B3                         PUSHL
  $B4B1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4B4  B3                         PUSHL
  $B4B5  E9 AE 8F 08                CALL_abs_imm1          $8FAE (count_attackable_adjacent) {native}, $08
  $B4B9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B4BC  6A                         PUSH_qimm   ; inline operand = 10
  $B4BD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B4C1  B3                         PUSHL
  $B4C2  3C                         PUSH_quick   ; inline operand = 12
  $B4C3  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B4C7  D8 CF B4                   JUMPF_abs              $B4CF
  $B4CA  89 14                      BYTE_LOADL_imm1        +20
  $B4CC  D6 D0 B4                   JUMP_abs               $B4D0
 >$B4CF  40                         LOADL_qimm   ; inline operand = 0
 >$B4D0  B3                         PUSHL
  $B4D1  61                         PUSH_qimm   ; inline operand = 1
  $B4D2  3C                         PUSH_quick   ; inline operand = 12
  $B4D3  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B4D7  8C A3 00                   LOADR_imm2             $00A3
  $B4DA  C0                         CMPEQ
  $B4DB  D8 E3 B4                   JUMPF_abs              $B4E3
  $B4DE  89 14                      BYTE_LOADL_imm1        +20
  $B4E0  D6 E4 B4                   JUMP_abs               $B4E4
 >$B4E3  40                         LOADL_qimm   ; inline operand = 0
 >$B4E4  B3                         PUSHL
  $B4E5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4E8  72                         ADD_qimm   ; inline operand = 2
  $B4E9  B3                         PUSHL
  $B4EA  0C                         LOADL_quick   ; inline operand = 12
  $B4EB  7C                         ADD_qimm   ; inline operand = 12
  $B4EC  B0                         DEREF
  $B4ED  8B 64                      BYTE_LOADR_imm1        +100
  $B4EF  B8                         UDIV
  $B4F0  B3                         PUSHL
  $B4F1  0C                         LOADL_quick   ; inline operand = 12
  $B4F2  8F 10                      BYTE_ADD_imm1          +16
  $B4F4  D3                         BYTE_DEREF
  $B4F5  B3                         PUSHL
  $B4F6  0C                         LOADL_quick   ; inline operand = 12
  $B4F7  75                         ADD_qimm   ; inline operand = 5
  $B4F8  D3                         BYTE_DEREF
  $B4F9  B3                         PUSHL
  $B4FA  0C                         LOADL_quick   ; inline operand = 12
  $B4FB  8F 11                      BYTE_ADD_imm1          +17
  $B4FD  D3                         BYTE_DEREF
  $B4FE  5A                         LOADR_qimm   ; inline operand = 10
  $B4FF  B5                         MULT
  $B500  B4                         POPR
  $B501  BB                         ADD
  $B502  B4                         POPR
  $B503  BB                         ADD
  $B504  B4                         POPR
  $B505  BB                         ADD
  $B506  B4                         POPR
  $B507  B8                         UDIV
  $B508  B4                         POPR
  $B509  BB                         ADD
  $B50A  B4                         POPR
  $B50B  BB                         ADD
  $B50C  B4                         POPR
  $B50D  BB                         ADD
  $B50E  85 FB                      STORE_near             $FB
  $B510  8D 64                      BYTE_PUSH_imm1         +100
  $B512  87 FB                      PUSH_near              $FB
  $B514  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B518  B3                         PUSHL
  $B519  8D 64                      BYTE_PUSH_imm1         +100
  $B51B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B51F  B4                         POPR
  $B520  C6                         UCMPLT
  $B521  D8 28 B5                   JUMPF_abs              $B528
  $B524  41                         LOADL_qimm   ; inline operand = 1
  $B525  D6 29 B5                   JUMP_abs               $B529
 >$B528  40                         LOADL_qimm   ; inline operand = 0
 >$B529  CF                         RETURN

; ============================================================
; sub $B52A   (frame_off=-2, body @ $B52F)
; ============================================================
  $B52F  3C                         PUSH_quick   ; inline operand = 12
  $B530  40                         LOADL_qimm   ; inline operand = 0
  $B531  B1                         POPSTORE
  $B532  3D                         PUSH_quick   ; inline operand = 13
  $B533  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B537  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B53A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B53D  B3                         PUSHL
  $B53E  3C                         PUSH_quick   ; inline operand = 12
  $B53F  8E A5 B4                   PUSH_imm2              $B4A5
  $B542  8E EE 00                   PUSH_imm2              $00EE
  $B545  62                         PUSH_qimm   ; inline operand = 2
  $B546  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B54A  CF                         RETURN

; ============================================================
; sub $B54B   (frame_off=-5, body @ $B550)
; ============================================================
  $B550  60                         PUSH_qimm   ; inline operand = 0
  $B551  8E 14 B0                   PUSH_imm2              $B014
  $B554  8E EE 00                   PUSH_imm2              $00EE
  $B557  62                         PUSH_qimm   ; inline operand = 2
  $B558  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B55C  A0 0F 00                   BYTE_LOADL_far         $000F
  $B55F  8C FF 00                   LOADR_imm2             $00FF
  $B562  C1                         CMPNE
  $B563  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B566  3C                         PUSH_quick   ; inline operand = 12
  $B567  E9 7E B4 02                CALL_abs_imm1          $B47E (roll_unit_escape) {bytecode}, $02
  $B56B  D8 C4 B5                   JUMPF_abs              $B5C4
  $B56E  0D                         LOADL_quick   ; inline operand = 13
  $B56F  D1                         DEC
  $B570  8B 19                      BYTE_LOADR_imm1        +25
  $B572  B5                         MULT
  $B573  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B576  BB                         ADD
  $B577  2B                         STORE_quick   ; inline operand = 11
  $B578  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B57B  D8 96 B5                   JUMPF_abs              $B596
  $B57E  A0 0F 00                   BYTE_LOADL_far         $000F
  $B581  B3                         PUSHL
  $B582  3C                         PUSH_quick   ; inline operand = 12
  $B583  E9 F4 8B 04                CALL_abs_imm1          $8BF4 (remove_unit_from_battle) {native}, $04
  $B587  3C                         PUSH_quick   ; inline operand = 12
  $B588  8E 4A B5                   PUSH_imm2              $B54A
  $B58B  8E EE 00                   PUSH_imm2              $00EE
  $B58E  62                         PUSH_qimm   ; inline operand = 2
  $B58F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B593  D6 99 B5                   JUMP_abs               $B599
 >$B596  3C                         PUSH_quick   ; inline operand = 12
  $B597  40                         LOADL_qimm   ; inline operand = 0
  $B598  B1                         POPSTORE
 >$B599  0B                         LOADL_quick   ; inline operand = 11
  $B59A  7F                         ADD_qimm   ; inline operand = 15
  $B59B  D3                         BYTE_DEREF
  $B59C  8C FF 00                   LOADR_imm2             $00FF
  $B59F  C1                         CMPNE
  $B5A0  D8 A7 B5                   JUMPF_abs              $B5A7
  $B5A3  41                         LOADL_qimm   ; inline operand = 1
  $B5A4  D6 A8 B5                   JUMP_abs               $B5A8
 >$B5A7  40                         LOADL_qimm   ; inline operand = 0
 >$B5A8  D7 B4 B5                   JUMPT_abs              $B5B4
  $B5AB  8D 64                      BYTE_PUSH_imm1         +100
  $B5AD  0C                         LOADL_quick   ; inline operand = 12
  $B5AE  7C                         ADD_qimm   ; inline operand = 12
  $B5AF  B4                         POPR
  $B5B0  B3                         PUSHL
  $B5B1  B0                         DEREF
  $B5B2  B8                         UDIV
  $B5B3  B1                         POPSTORE
 >$B5B4  3C                         PUSH_quick   ; inline operand = 12
  $B5B5  3B                         PUSH_quick   ; inline operand = 11
  $B5B6  8E 33 AA                   PUSH_imm2              $AA33
  $B5B9  8E E0 00                   PUSH_imm2              $00E0
  $B5BC  62                         PUSH_qimm   ; inline operand = 2
  $B5BD  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B5C1  D6 04 B6                   JUMP_abs               $B604
 >$B5C4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5C7  D8 E7 B5                   JUMPF_abs              $B5E7
  $B5CA  A0 0F 00                   BYTE_LOADL_far         $000F
  $B5CD  53                         LOADR_qimm   ; inline operand = 3
  $B5CE  DA                         AND
  $B5CF  D8 D8 B5                   JUMPF_abs              $B5D8
  $B5D2  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $B5D5  D6 DB B5                   JUMP_abs               $B5DB
 >$B5D8  A4 F9 7B                   LOADL_abs              $7BF9
 >$B5DB  2A                         STORE_quick   ; inline operand = 10
  $B5DC  60                         PUSH_qimm   ; inline operand = 0
  $B5DD  60                         PUSH_qimm   ; inline operand = 0
  $B5DE  3A                         PUSH_quick   ; inline operand = 10
  $B5DF  3C                         PUSH_quick   ; inline operand = 12
  $B5E0  E9 B8 8C 08                CALL_abs_imm1          $8CB8 (eliminate_unit) {native}, $08
  $B5E4  D6 FD B5                   JUMP_abs               $B5FD
 >$B5E7  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $B5EA  D7 F3 B5                   JUMPT_abs              $B5F3
  $B5ED  A4 F9 7B                   LOADL_abs              $7BF9
  $B5F0  D6 F6 B5                   JUMP_abs               $B5F6
 >$B5F3  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
 >$B5F6  2A                         STORE_quick   ; inline operand = 10
  $B5F7  3A                         PUSH_quick   ; inline operand = 10
  $B5F8  3C                         PUSH_quick   ; inline operand = 12
  $B5F9  E9 2A B5 04                CALL_abs_imm1          $B52A (disband_unit_to_province) {bytecode}, $04
 >$B5FD  60                         PUSH_qimm   ; inline operand = 0
  $B5FE  3A                         PUSH_quick   ; inline operand = 10
  $B5FF  3C                         PUSH_quick   ; inline operand = 12
  $B600  E9 5B 8D 06                CALL_abs_imm1          $8D5B (announce_unit_result) {native}, $06
 >$B604  CF                         RETURN

; ============================================================
; sub $B605   (frame_off=-7, body @ $B60A)
; ============================================================
  $B60A  3C                         PUSH_quick   ; inline operand = 12
  $B60B  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B60F  59                         LOADR_qimm   ; inline operand = 9
  $B610  B5                         MULT
  $B611  8C F7 7B                   LOADR_imm2             $7BF7 (retreat_prov)
  $B614  BB                         ADD
  $B615  B0                         DEREF
  $B616  85 FB                      STORE_near             $FB
  $B618  40                         LOADL_qimm   ; inline operand = 0
  $B619  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B61C  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B61F  85 F9                      STORE_near             $F9
  $B621  D6 5D B6                   JUMP_abs               $B65D
 >$B624  81 F9                      LOADL_near             $F9
  $B626  B0                         DEREF
  $B627  83 FB                      LOADR_near             $FB
  $B629  C0                         CMPEQ
  $B62A  D7 42 B6                   JUMPT_abs              $B642
  $B62D  81 F9                      LOADL_near             $F9
  $B62F  B0                         DEREF
  $B630  72                         ADD_qimm   ; inline operand = 2
  $B631  B0                         DEREF
  $B632  B3                         PUSHL
  $B633  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B637  B3                         PUSHL
  $B638  3C                         PUSH_quick   ; inline operand = 12
  $B639  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B63D  B4                         POPR
  $B63E  C0                         CMPEQ
  $B63F  D8 4E B6                   JUMPF_abs              $B64E
 >$B642  81 F9                      LOADL_near             $F9
  $B644  B0                         DEREF
  $B645  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B648  BC                         SUB
  $B649  8B 19                      BYTE_LOADR_imm1        +25
  $B64B  B8                         UDIV
  $B64C  D0                         INC
  $B64D  CF                         RETURN
 >$B64E  81 F9                      LOADL_near             $F9
  $B650  72                         ADD_qimm   ; inline operand = 2
  $B651  85 F9                      STORE_near             $F9
  $B653  8F FE                      BYTE_ADD_imm1          -2
  $B655  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B658  D0                         INC
  $B659  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B65C  D1                         DEC
 >$B65D  81 F9                      LOADL_near             $F9
  $B65F  B0                         DEREF
  $B660  D7 24 B6                   JUMPT_abs              $B624
  $B663  40                         LOADL_qimm   ; inline operand = 0
  $B664  D6 94 B6                   JUMP_abs               $B694
 >$B667  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B66A  B3                         PUSHL
  $B66B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B66F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B672  87 F9                      PUSH_near              $F9
  $B674  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B677  D2                         LSHIFT1
  $B678  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $B67B  BB                         ADD
  $B67C  B0                         DEREF
  $B67D  B1                         POPSTORE
  $B67E  81 F9                      LOADL_near             $F9
  $B680  B0                         DEREF
  $B681  D8 90 B6                   JUMPF_abs              $B690
  $B684  81 F9                      LOADL_near             $F9
  $B686  B0                         DEREF
  $B687  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B68A  BC                         SUB
  $B68B  8B 19                      BYTE_LOADR_imm1        +25
  $B68D  B8                         UDIV
  $B68E  D0                         INC
  $B68F  CF                         RETURN
 >$B690  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B693  D0                         INC
 >$B694  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B697  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B69A  B3                         PUSHL
  $B69B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B69E  B4                         POPR
  $B69F  C6                         UCMPLT
  $B6A0  D7 67 B6                   JUMPT_abs              $B667
  $B6A3  CF                         RETURN

; ============================================================
; sub $B6A4   (frame_off=+0, body @ $B6A9)
; ============================================================
  $B6A9  CF                         RETURN

; ============================================================
; sub $B6AA   (frame_off=-10, body @ $B6AF)
; ============================================================
  $B6AF  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $B6B2  D7 40 B7                   JUMPT_abs              $B740
  $B6B5  60                         PUSH_qimm   ; inline operand = 0
  $B6B6  68                         PUSH_qimm   ; inline operand = 8
  $B6B7  66                         PUSH_qimm   ; inline operand = 6
  $B6B8  8E 6F AB                   PUSH_imm2              $AB6F
  $B6BB  8E E0 00                   PUSH_imm2              $00E0
  $B6BE  62                         PUSH_qimm   ; inline operand = 2
  $B6BF  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B6C3  A0 0B 00                   BYTE_LOADL_far         $000B
  $B6C6  59                         LOADR_qimm   ; inline operand = 9
  $B6C7  B5                         MULT
  $B6C8  8C F7 7B                   LOADR_imm2             $7BF7 (retreat_prov)
  $B6CB  BB                         ADD
  $B6CC  B0                         DEREF
  $B6CD  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B6D0  BC                         SUB
  $B6D1  8B 19                      BYTE_LOADR_imm1        +25
  $B6D3  B8                         UDIV
  $B6D4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B6D7  60                         PUSH_qimm   ; inline operand = 0
  $B6D8  3D                         PUSH_quick   ; inline operand = 13
  $B6D9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B6DD  B3                         PUSHL
  $B6DE  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B6E2  8E 0C BE                   PUSH_imm2              $BE0C (msg_withdraw_where)
  $B6E5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B6E9  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B6EC  D6 3A B7                   JUMP_abs               $B73A
 >$B6EF  0B                         LOADL_quick   ; inline operand = 11
  $B6F0  B0                         DEREF
  $B6F1  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B6F4  BC                         SUB
  $B6F5  8B 19                      BYTE_LOADR_imm1        +25
  $B6F7  B8                         UDIV
  $B6F8  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B6FB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6FE  D0                         INC
  $B6FF  B3                         PUSHL
  $B700  8E 1F BE                   PUSH_imm2              $BE1F
  $B703  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B707  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B70A  B3                         PUSHL
  $B70B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B70E  B4                         POPR
  $B70F  C0                         CMPEQ
  $B710  D8 19 B7                   JUMPF_abs              $B719
  $B713  8E 27 BE                   PUSH_imm2              $BE27
  $B716  D6 34 B7                   JUMP_abs               $B734
 >$B719  0B                         LOADL_quick   ; inline operand = 11
  $B71A  B0                         DEREF
  $B71B  B3                         PUSHL
  $B71C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B720  D7 27 B7                   JUMPT_abs              $B727
  $B723  41                         LOADL_qimm   ; inline operand = 1
  $B724  D6 28 B7                   JUMP_abs               $B728
 >$B727  40                         LOADL_qimm   ; inline operand = 0
 >$B728  D8 31 B7                   JUMPF_abs              $B731
  $B72B  8E 35 BE                   PUSH_imm2              $BE35
  $B72E  D6 34 B7                   JUMP_abs               $B734
 >$B731  8E 44 BE                   PUSH_imm2              $BE44
 >$B734  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B738  0B                         LOADL_quick   ; inline operand = 11
  $B739  72                         ADD_qimm   ; inline operand = 2
 >$B73A  2B                         STORE_quick   ; inline operand = 11
  $B73B  0B                         LOADL_quick   ; inline operand = 11
  $B73C  B0                         DEREF
  $B73D  D7 EF B6                   JUMPT_abs              $B6EF
 >$B740  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B743  2B                         STORE_quick   ; inline operand = 11
  $B744  40                         LOADL_qimm   ; inline operand = 0
  $B745  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B748  D6 58 B7                   JUMP_abs               $B758
 >$B74B  0B                         LOADL_quick   ; inline operand = 11
  $B74C  72                         ADD_qimm   ; inline operand = 2
  $B74D  2B                         STORE_quick   ; inline operand = 11
  $B74E  8F FE                      BYTE_ADD_imm1          -2
  $B750  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B753  D0                         INC
  $B754  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B757  D1                         DEC
 >$B758  0B                         LOADL_quick   ; inline operand = 11
  $B759  B0                         DEREF
  $B75A  D7 4B B7                   JUMPT_abs              $B74B
  $B75D  A0 0F 00                   BYTE_LOADL_far         $000F
  $B760  B3                         PUSHL
  $B761  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B764  B3                         PUSHL
  $B765  61                         PUSH_qimm   ; inline operand = 1
  $B766  60                         PUSH_qimm   ; inline operand = 0
  $B767  64                         PUSH_qimm   ; inline operand = 4
  $B768  61                         PUSH_qimm   ; inline operand = 1
  $B769  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B76C  B3                         PUSHL
  $B76D  8E 54 BE                   PUSH_imm2              $BE54
  $B770  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $B774  27                         STORE_quick   ; inline operand = 7
  $B775  07                         LOADL_quick   ; inline operand = 7
  $B776  8B FF                      BYTE_LOADR_imm1        -1
  $B778  C0                         CMPEQ
  $B779  D8 7F B7                   JUMPF_abs              $B77F
  $B77C  89 FF                      BYTE_LOADL_imm1        -1
  $B77E  CF                         RETURN
 >$B77F  07                         LOADL_quick   ; inline operand = 7
  $B780  D1                         DEC
  $B781  D2                         LSHIFT1
  $B782  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $B785  BB                         ADD
  $B786  B0                         DEREF
  $B787  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B78A  BC                         SUB
  $B78B  8B 19                      BYTE_LOADR_imm1        +25
  $B78D  B8                         UDIV
  $B78E  D0                         INC
  $B78F  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B792  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B795  CF                         RETURN

; ============================================================
; sub $B796   (frame_off=-2, body @ $B79B)
; ============================================================
  $B79B  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B79E  D6 B4 B7                   JUMP_abs               $B7B4
 >$B7A1  0B                         LOADL_quick   ; inline operand = 11
  $B7A2  B0                         DEREF
  $B7A3  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B7A6  BC                         SUB
  $B7A7  8B 19                      BYTE_LOADR_imm1        +25
  $B7A9  B8                         UDIV
  $B7AA  D0                         INC
  $B7AB  1C                         LOADR_quick   ; inline operand = 12
  $B7AC  C0                         CMPEQ
  $B7AD  D8 B2 B7                   JUMPF_abs              $B7B2
  $B7B0  40                         LOADL_qimm   ; inline operand = 0
  $B7B1  CF                         RETURN
 >$B7B2  0B                         LOADL_quick   ; inline operand = 11
  $B7B3  72                         ADD_qimm   ; inline operand = 2
 >$B7B4  2B                         STORE_quick   ; inline operand = 11
  $B7B5  0B                         LOADL_quick   ; inline operand = 11
  $B7B6  B0                         DEREF
  $B7B7  D7 A1 B7                   JUMPT_abs              $B7A1
  $B7BA  41                         LOADL_qimm   ; inline operand = 1
  $B7BB  CF                         RETURN

; ============================================================
; sub $B7BC   (frame_off=-4, body @ $B7C1)
; ============================================================
  $B7C1  0C                         LOADL_quick   ; inline operand = 12
  $B7C2  D6 46 B8                   JUMP_abs               $B846
 >$B7C5  0C                         LOADL_quick   ; inline operand = 12
  $B7C6  8F 12                      BYTE_ADD_imm1          +18
  $B7C8  D3                         BYTE_DEREF
  $B7C9  54                         LOADR_qimm   ; inline operand = 4
  $B7CA  BE                         URSHIFT
  $B7CB  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $B7CE  0C                         LOADL_quick   ; inline operand = 12
  $B7CF  8F 12                      BYTE_ADD_imm1          +18
  $B7D1  D3                         BYTE_DEREF
  $B7D2  5F                         LOADR_qimm   ; inline operand = 15
  $B7D3  DA                         AND
  $B7D4  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $B7D7  8E FD AB                   PUSH_imm2              $ABFD
  $B7DA  8E E0 00                   PUSH_imm2              $00E0
  $B7DD  62                         PUSH_qimm   ; inline operand = 2
  $B7DE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B7E2  60                         PUSH_qimm   ; inline operand = 0
  $B7E3  8E 14 B0                   PUSH_imm2              $B014
  $B7E6  8E EE 00                   PUSH_imm2              $00EE
  $B7E9  62                         PUSH_qimm   ; inline operand = 2
  $B7EA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B7EE  61                         PUSH_qimm   ; inline operand = 1
  $B7EF  3C                         PUSH_quick   ; inline operand = 12
  $B7F0  A0 0D 00                   BYTE_LOADL_far         $000D
  $B7F3  B3                         PUSHL
  $B7F4  E9 AA B6 06                CALL_abs_imm1          $B6AA (select_retreat_province) {bytecode}, $06
  $B7F8  2A                         STORE_quick   ; inline operand = 10
  $B7F9  0C                         LOADL_quick   ; inline operand = 12
  $B7FA  A6 2C 7D                   LOADR_abs              $7D2C (battle_active_unit)
  $B7FD  C0                         CMPEQ
  $B7FE  D8 16 B8                   JUMPF_abs              $B816
  $B801  0A                         LOADL_quick   ; inline operand = 10
  $B802  8B FF                      BYTE_LOADR_imm1        -1
  $B804  C0                         CMPEQ
  $B805  D8 16 B8                   JUMPF_abs              $B816
  $B808  61                         PUSH_qimm   ; inline operand = 1
  $B809  8E 14 B0                   PUSH_imm2              $B014
  $B80C  8E EE 00                   PUSH_imm2              $00EE
  $B80F  62                         PUSH_qimm   ; inline operand = 2
  $B810  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B814  40                         LOADL_qimm   ; inline operand = 0
  $B815  CF                         RETURN
 >$B816  3A                         PUSH_quick   ; inline operand = 10
  $B817  E9 96 B7 02                CALL_abs_imm1          $B796 (is_province_not_in_retreatlist) {bytecode}, $02
  $B81B  D7 EE B7                   JUMPT_abs              $B7EE
  $B81E  8E FD AB                   PUSH_imm2              $ABFD
  $B821  8E E0 00                   PUSH_imm2              $00E0
  $B824  62                         PUSH_qimm   ; inline operand = 2
  $B825  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B829  61                         PUSH_qimm   ; inline operand = 1
  $B82A  8E 14 B0                   PUSH_imm2              $B014
  $B82D  8E EE 00                   PUSH_imm2              $00EE
  $B830  62                         PUSH_qimm   ; inline operand = 2
  $B831  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B835  A0 0F 00                   BYTE_LOADL_far         $000F
  $B838  B3                         PUSHL
  $B839  3A                         PUSH_quick   ; inline operand = 10
  $B83A  3C                         PUSH_quick   ; inline operand = 12
  $B83B  E9 4B B5 06                CALL_abs_imm1          $B54B (resolve_unit_fate) {bytecode}, $06
  $B83F  0B                         LOADL_quick   ; inline operand = 11
  $B840  2C                         STORE_quick   ; inline operand = 12
  $B841  0B                         LOADL_quick   ; inline operand = 11
  $B842  D8 48 B8                   JUMPF_abs              $B848
  $B845  0B                         LOADL_quick   ; inline operand = 11
 >$B846  B0                         DEREF
  $B847  2B                         STORE_quick   ; inline operand = 11
 >$B848  0C                         LOADL_quick   ; inline operand = 12
  $B849  D7 C5 B7                   JUMPT_abs              $B7C5
  $B84C  41                         LOADL_qimm   ; inline operand = 1
  $B84D  CF                         RETURN

; ============================================================
; sub $B84E   (frame_off=-6, body @ $B853)
; ============================================================
  $B853  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B856  2A                         STORE_quick   ; inline operand = 10
  $B857  3A                         PUSH_quick   ; inline operand = 10
  $B858  8E 2B A8                   PUSH_imm2              $A82B
  $B85B  8E F4 00                   PUSH_imm2              $00F4
  $B85E  62                         PUSH_qimm   ; inline operand = 2
  $B85F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B863  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B866  3A                         PUSH_quick   ; inline operand = 10
  $B867  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B86B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B86E  3A                         PUSH_quick   ; inline operand = 10
  $B86F  E9 AC 8E 02                CALL_abs_imm1          $8EAC (build_retreat_targets) {native}, $02
  $B873  D8 7E B8                   JUMPF_abs              $B87E
  $B876  8E 55 BE                   PUSH_imm2              $BE55
  $B879  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $B87D  CF                         RETURN
 >$B87E  3A                         PUSH_quick   ; inline operand = 10
  $B87F  8E 12 AD                   PUSH_imm2              $AD12
  $B882  8E EE 00                   PUSH_imm2              $00EE
  $B885  62                         PUSH_qimm   ; inline operand = 2
  $B886  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B88A  D8 DA B8                   JUMPF_abs              $B8DA
  $B88D  8E AA A5                   PUSH_imm2              $A5AA
  $B890  8E F4 00                   PUSH_imm2              $00F4
  $B893  62                         PUSH_qimm   ; inline operand = 2
  $B894  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B898  8E 61 BE                   PUSH_imm2              $BE61
  $B89B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B89F  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $B8A2  D8 D9 B8                   JUMPF_abs              $B8D9
  $B8A5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8A8  B3                         PUSHL
  $B8A9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B8AC  B3                         PUSHL
  $B8AD  3A                         PUSH_quick   ; inline operand = 10
  $B8AE  E9 BC B7 06                CALL_abs_imm1          $B7BC (retreat_side_units) {bytecode}, $06
  $B8B2  D8 D9 B8                   JUMPF_abs              $B8D9
  $B8B5  41                         LOADL_qimm   ; inline operand = 1
  $B8B6  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B8B9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8BC  51                         LOADR_qimm   ; inline operand = 1
  $B8BD  DA                         AND
  $B8BE  D8 C5 B8                   JUMPF_abs              $B8C5
  $B8C1  42                         LOADL_qimm   ; inline operand = 2
  $B8C2  D6 C6 B8                   JUMP_abs               $B8C6
 >$B8C5  46                         LOADL_qimm   ; inline operand = 6
 >$B8C6  B3                         PUSHL
  $B8C7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8CA  51                         LOADR_qimm   ; inline operand = 1
  $B8CB  DA                         AND
  $B8CC  D8 D3 B8                   JUMPF_abs              $B8D3
  $B8CF  41                         LOADL_qimm   ; inline operand = 1
  $B8D0  D6 D4 B8                   JUMP_abs               $B8D4
 >$B8D3  40                         LOADL_qimm   ; inline operand = 0
 >$B8D4  B3                         PUSHL
  $B8D5  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {native}, $04
 >$B8D9  CF                         RETURN
 >$B8DA  8E FD AB                   PUSH_imm2              $ABFD
  $B8DD  8E E0 00                   PUSH_imm2              $00E0
  $B8E0  62                         PUSH_qimm   ; inline operand = 2
  $B8E1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B8E5  60                         PUSH_qimm   ; inline operand = 0
  $B8E6  8E 14 B0                   PUSH_imm2              $B014
  $B8E9  8E EE 00                   PUSH_imm2              $00EE
  $B8EC  62                         PUSH_qimm   ; inline operand = 2
  $B8ED  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B8F1  61                         PUSH_qimm   ; inline operand = 1
  $B8F2  3A                         PUSH_quick   ; inline operand = 10
  $B8F3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B8F6  B3                         PUSHL
  $B8F7  E9 AA B6 06                CALL_abs_imm1          $B6AA (select_retreat_province) {bytecode}, $06
  $B8FB  29                         STORE_quick   ; inline operand = 9
  $B8FC  09                         LOADL_quick   ; inline operand = 9
  $B8FD  8B FF                      BYTE_LOADR_imm1        -1
  $B8FF  C1                         CMPNE
  $B900  D8 27 B9                   JUMPF_abs              $B927
  $B903  39                         PUSH_quick   ; inline operand = 9
  $B904  E9 96 B7 02                CALL_abs_imm1          $B796 (is_province_not_in_retreatlist) {bytecode}, $02
  $B908  D7 F1 B8                   JUMPT_abs              $B8F1
  $B90B  41                         LOADL_qimm   ; inline operand = 1
  $B90C  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B90F  8E FD AB                   PUSH_imm2              $ABFD
  $B912  8E E0 00                   PUSH_imm2              $00E0
  $B915  62                         PUSH_qimm   ; inline operand = 2
  $B916  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B91A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B91D  B3                         PUSHL
  $B91E  39                         PUSH_quick   ; inline operand = 9
  $B91F  3A                         PUSH_quick   ; inline operand = 10
  $B920  E9 4B B5 06                CALL_abs_imm1          $B54B (resolve_unit_fate) {bytecode}, $06
  $B924  D6 32 B9                   JUMP_abs               $B932
 >$B927  8E FD AB                   PUSH_imm2              $ABFD
  $B92A  8E E0 00                   PUSH_imm2              $00E0
  $B92D  62                         PUSH_qimm   ; inline operand = 2
  $B92E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$B932  61                         PUSH_qimm   ; inline operand = 1
  $B933  8E 14 B0                   PUSH_imm2              $B014
  $B936  8E EE 00                   PUSH_imm2              $00EE
  $B939  62                         PUSH_qimm   ; inline operand = 2
  $B93A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B93E  CF                         RETURN

; ============================================================
; sub $B93F   (frame_off=-5, body @ $B944)
; ============================================================
  $B944  0C                         LOADL_quick   ; inline operand = 12
  $B945  D7 49 B9                   JUMPT_abs              $B949
  $B948  CF                         RETURN
 >$B949  A0 0F 00                   BYTE_LOADL_far         $000F
  $B94C  8C 80 00                   LOADR_imm2             $0080
  $B94F  DA                         AND
  $B950  D8 59 B9                   JUMPF_abs              $B959
  $B953  8A FF 00                   LOADL_imm2             $00FF
  $B956  D6 65 B9                   JUMP_abs               $B965
 >$B959  3C                         PUSH_quick   ; inline operand = 12
  $B95A  8E 2B A8                   PUSH_imm2              $A82B
  $B95D  8E F4 00                   PUSH_imm2              $00F4
  $B960  62                         PUSH_qimm   ; inline operand = 2
  $B961  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B965  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B968  89 7F                      BYTE_LOADL_imm1        +127
  $B96A  CD                         SWAP
  $B96B  A0 0F 00                   BYTE_LOADL_far         $000F
  $B96E  DA                         AND
  $B96F  A2 0F 00                   BYTE_STORE_far         $000F
  $B972  D6 1C BA                   JUMP_abs               $BA1C
 >$B975  0C                         LOADL_quick   ; inline operand = 12
  $B976  B0                         DEREF
  $B977  2B                         STORE_quick   ; inline operand = 11
  $B978  3C                         PUSH_quick   ; inline operand = 12
  $B979  E9 AC 8E 02                CALL_abs_imm1          $8EAC (build_retreat_targets) {native}, $02
  $B97D  D7 0A BA                   JUMPT_abs              $BA0A
  $B980  3C                         PUSH_quick   ; inline operand = 12
  $B981  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B985  D8 F5 B9                   JUMPF_abs              $B9F5
  $B988  A0 0F 00                   BYTE_LOADL_far         $000F
  $B98B  59                         LOADR_qimm   ; inline operand = 9
  $B98C  B5                         MULT
  $B98D  8C FD 7B                   LOADR_imm2             $7BFD (ai_recruit_flag)
  $B990  BB                         ADD
  $B991  D3                         BYTE_DEREF
  $B992  D7 F5 B9                   JUMPT_abs              $B9F5
  $B995  8E FD AB                   PUSH_imm2              $ABFD
  $B998  8E E0 00                   PUSH_imm2              $00E0
  $B99B  62                         PUSH_qimm   ; inline operand = 2
  $B99C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B9A0  60                         PUSH_qimm   ; inline operand = 0
  $B9A1  8E 14 B0                   PUSH_imm2              $B014
  $B9A4  8E EE 00                   PUSH_imm2              $00EE
  $B9A7  62                         PUSH_qimm   ; inline operand = 2
  $B9A8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B9AC  0C                         LOADL_quick   ; inline operand = 12
  $B9AD  8F 12                      BYTE_ADD_imm1          +18
  $B9AF  D3                         BYTE_DEREF
  $B9B0  54                         LOADR_qimm   ; inline operand = 4
  $B9B1  BE                         URSHIFT
  $B9B2  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $B9B5  0C                         LOADL_quick   ; inline operand = 12
  $B9B6  8F 12                      BYTE_ADD_imm1          +18
  $B9B8  D3                         BYTE_DEREF
  $B9B9  5F                         LOADR_qimm   ; inline operand = 15
  $B9BA  DA                         AND
  $B9BB  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $B9BE  60                         PUSH_qimm   ; inline operand = 0
  $B9BF  3C                         PUSH_quick   ; inline operand = 12
  $B9C0  A0 0F 00                   BYTE_LOADL_far         $000F
  $B9C3  B3                         PUSHL
  $B9C4  E9 AA B6 06                CALL_abs_imm1          $B6AA (select_retreat_province) {bytecode}, $06
  $B9C8  85 FB                      STORE_near             $FB
  $B9CA  81 FB                      LOADL_near             $FB
  $B9CC  8B FF                      BYTE_LOADR_imm1        -1
  $B9CE  C1                         CMPNE
  $B9CF  D8 AC B9                   JUMPF_abs              $B9AC
  $B9D2  87 FB                      PUSH_near              $FB
  $B9D4  E9 96 B7 02                CALL_abs_imm1          $B796 (is_province_not_in_retreatlist) {bytecode}, $02
  $B9D8  D7 AC B9                   JUMPT_abs              $B9AC
  $B9DB  8E FD AB                   PUSH_imm2              $ABFD
  $B9DE  8E E0 00                   PUSH_imm2              $00E0
  $B9E1  62                         PUSH_qimm   ; inline operand = 2
  $B9E2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B9E6  61                         PUSH_qimm   ; inline operand = 1
  $B9E7  8E 14 B0                   PUSH_imm2              $B014
  $B9EA  8E EE 00                   PUSH_imm2              $00EE
  $B9ED  62                         PUSH_qimm   ; inline operand = 2
  $B9EE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B9F2  D6 FC B9                   JUMP_abs               $B9FC
 >$B9F5  3C                         PUSH_quick   ; inline operand = 12
  $B9F6  E9 05 B6 02                CALL_abs_imm1          $B605 (pick_retreat_province) {bytecode}, $02
  $B9FA  85 FB                      STORE_near             $FB
 >$B9FC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B9FF  B3                         PUSHL
  $BA00  87 FB                      PUSH_near              $FB
  $BA02  3C                         PUSH_quick   ; inline operand = 12
  $BA03  E9 4B B5 06                CALL_abs_imm1          $B54B (resolve_unit_fate) {bytecode}, $06
  $BA07  D6 1A BA                   JUMP_abs               $BA1A
 >$BA0A  A0 0D 00                   BYTE_LOADL_far         $000D
  $BA0D  B3                         PUSHL
  $BA0E  3C                         PUSH_quick   ; inline operand = 12
  $BA0F  8E A5 B4                   PUSH_imm2              $B4A5
  $BA12  8E EE 00                   PUSH_imm2              $00EE
  $BA15  62                         PUSH_qimm   ; inline operand = 2
  $BA16  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$BA1A  0B                         LOADL_quick   ; inline operand = 11
  $BA1B  2C                         STORE_quick   ; inline operand = 12
 >$BA1C  0C                         LOADL_quick   ; inline operand = 12
  $BA1D  D7 75 B9                   JUMPT_abs              $B975
  $BA20  CF                         RETURN

; ============================================================
; sub $BA21   (frame_off=-15, body @ $BA26)
; ============================================================
  $BA26  8A 19 7C                   LOADL_imm2             $7C19 (battle_troop_counts)
  $BA29  85 F1                      STORE_near             $F1
  $BA2B  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $BA2E  51                         LOADR_qimm   ; inline operand = 1
  $BA2F  C0                         CMPEQ
  $BA30  D8 37 BA                   JUMPF_abs              $BA37
  $BA33  40                         LOADL_qimm   ; inline operand = 0
  $BA34  D6 38 BA                   JUMP_abs               $BA38
 >$BA37  42                         LOADL_qimm   ; inline operand = 2
 >$BA38  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $BA3B  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $BA3E  51                         LOADR_qimm   ; inline operand = 1
  $BA3F  C0                         CMPEQ
  $BA40  D8 47 BA                   JUMPF_abs              $BA47
  $BA43  42                         LOADL_qimm   ; inline operand = 2
  $BA44  D6 48 BA                   JUMP_abs               $BA48
 >$BA47  40                         LOADL_qimm   ; inline operand = 0
 >$BA48  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $BA4B  40                         LOADL_qimm   ; inline operand = 0
  $BA4C  D6 61 BB                   JUMP_abs               $BB61
 >$BA4F  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $BA52  B3                         PUSHL
  $BA53  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $BA56  51                         LOADR_qimm   ; inline operand = 1
  $BA57  BE                         URSHIFT
  $BA58  D2                         LSHIFT1
  $BA59  53                         LOADR_qimm   ; inline operand = 3
  $BA5A  B5                         MULT
  $BA5B  B4                         POPR
  $BA5C  BB                         ADD
  $BA5D  8C 1E 7D                   LOADR_imm2             $7D1E (coop_formation)
  $BA60  BB                         ADD
  $BA61  D3                         BYTE_DEREF
  $BA62  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $BA65  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BA68  54                         LOADR_qimm   ; inline operand = 4
  $BA69  C6                         UCMPLT
  $BA6A  D8 5D BB                   JUMPF_abs              $BB5D
  $BA6D  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BA70  59                         LOADR_qimm   ; inline operand = 9
  $BA71  B5                         MULT
  $BA72  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $BA75  BB                         ADD
  $BA76  2B                         STORE_quick   ; inline operand = 11
  $BA77  0B                         LOADL_quick   ; inline operand = 11
  $BA78  74                         ADD_qimm   ; inline operand = 4
  $BA79  B0                         DEREF
  $BA7A  D8 92 BA                   JUMPF_abs              $BA92
  $BA7D  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BA80  B3                         PUSHL
  $BA81  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $BA84  B3                         PUSHL
  $BA85  0B                         LOADL_quick   ; inline operand = 11
  $BA86  74                         ADD_qimm   ; inline operand = 4
  $BA87  B0                         DEREF
  $BA88  B3                         PUSHL
  $BA89  E9 3F B9 06                CALL_abs_imm1          $B93F (resolve_unit_list_fate) {bytecode}, $06
  $BA8D  0B                         LOADL_quick   ; inline operand = 11
  $BA8E  74                         ADD_qimm   ; inline operand = 4
  $BA8F  B3                         PUSHL
  $BA90  40                         LOADL_qimm   ; inline operand = 0
  $BA91  B1                         POPSTORE
 >$BA92  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BA95  51                         LOADR_qimm   ; inline operand = 1
  $BA96  DA                         AND
  $BA97  51                         LOADR_qimm   ; inline operand = 1
  $BA98  C0                         CMPEQ
  $BA99  D8 DB BA                   JUMPF_abs              $BADB
  $BA9C  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BA9F  51                         LOADR_qimm   ; inline operand = 1
  $BAA0  BE                         URSHIFT
  $BAA1  83 F1                      LOADR_near             $F1
  $BAA3  BB                         ADD
  $BAA4  8F 12                      BYTE_ADD_imm1          +18
  $BAA6  D3                         BYTE_DEREF
  $BAA7  B3                         PUSHL
  $BAA8  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $BAAB  B4                         POPR
  $BAAC  C9                         UCMPGE
  $BAAD  D8 DB BA                   JUMPF_abs              $BADB
  $BAB0  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BAB3  90 80 00                   ADD_imm2               $0080
  $BAB6  B3                         PUSHL
  $BAB7  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $BABA  B3                         PUSHL
  $BABB  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BABE  51                         LOADR_qimm   ; inline operand = 1
  $BABF  BE                         URSHIFT
  $BAC0  D2                         LSHIFT1
  $BAC1  83 F1                      LOADR_near             $F1
  $BAC3  BB                         ADD
  $BAC4  7E                         ADD_qimm   ; inline operand = 14
  $BAC5  B0                         DEREF
  $BAC6  B3                         PUSHL
  $BAC7  E9 3F B9 06                CALL_abs_imm1          $B93F (resolve_unit_list_fate) {bytecode}, $06
  $BACB  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BACE  51                         LOADR_qimm   ; inline operand = 1
  $BACF  BE                         URSHIFT
  $BAD0  D2                         LSHIFT1
  $BAD1  83 F1                      LOADR_near             $F1
  $BAD3  BB                         ADD
  $BAD4  7E                         ADD_qimm   ; inline operand = 14
  $BAD5  B3                         PUSHL
  $BAD6  40                         LOADL_qimm   ; inline operand = 0
  $BAD7  B1                         POPSTORE
  $BAD8  D6 5D BB                   JUMP_abs               $BB5D
 >$BADB  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BADE  51                         LOADR_qimm   ; inline operand = 1
  $BADF  DA                         AND
  $BAE0  D7 5D BB                   JUMPT_abs              $BB5D
  $BAE3  40                         LOADL_qimm   ; inline operand = 0
  $BAE4  D6 52 BB                   JUMP_abs               $BB52
 >$BAE7  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BAEA  D2                         LSHIFT1
  $BAEB  B3                         PUSHL
  $BAEC  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BAEF  51                         LOADR_qimm   ; inline operand = 1
  $BAF0  BE                         URSHIFT
  $BAF1  5C                         LOADR_qimm   ; inline operand = 12
  $BAF2  B5                         MULT
  $BAF3  B4                         POPR
  $BAF4  BB                         ADD
  $BAF5  83 F1                      LOADR_near             $F1
  $BAF7  BB                         ADD
  $BAF8  8F 2C                      BYTE_ADD_imm1          +44
  $BAFA  B0                         DEREF
  $BAFB  D8 4E BB                   JUMPF_abs              $BB4E
  $BAFE  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BB01  90 80 00                   ADD_imm2               $0080
  $BB04  B3                         PUSHL
  $BB05  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $BB08  B3                         PUSHL
  $BB09  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BB0C  D2                         LSHIFT1
  $BB0D  B3                         PUSHL
  $BB0E  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BB11  51                         LOADR_qimm   ; inline operand = 1
  $BB12  BE                         URSHIFT
  $BB13  5C                         LOADR_qimm   ; inline operand = 12
  $BB14  B5                         MULT
  $BB15  B4                         POPR
  $BB16  BB                         ADD
  $BB17  83 F1                      LOADR_near             $F1
  $BB19  BB                         ADD
  $BB1A  8F 2C                      BYTE_ADD_imm1          +44
  $BB1C  B0                         DEREF
  $BB1D  B3                         PUSHL
  $BB1E  E9 3F B9 06                CALL_abs_imm1          $B93F (resolve_unit_list_fate) {bytecode}, $06
  $BB22  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BB25  D2                         LSHIFT1
  $BB26  B3                         PUSHL
  $BB27  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BB2A  51                         LOADR_qimm   ; inline operand = 1
  $BB2B  BE                         URSHIFT
  $BB2C  5C                         LOADR_qimm   ; inline operand = 12
  $BB2D  B5                         MULT
  $BB2E  B4                         POPR
  $BB2F  BB                         ADD
  $BB30  83 F1                      LOADR_near             $F1
  $BB32  BB                         ADD
  $BB33  8F 14                      BYTE_ADD_imm1          +20
  $BB35  B3                         PUSHL
  $BB36  40                         LOADL_qimm   ; inline operand = 0
  $BB37  B1                         POPSTORE
  $BB38  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BB3B  D2                         LSHIFT1
  $BB3C  B3                         PUSHL
  $BB3D  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $BB40  51                         LOADR_qimm   ; inline operand = 1
  $BB41  BE                         URSHIFT
  $BB42  5C                         LOADR_qimm   ; inline operand = 12
  $BB43  B5                         MULT
  $BB44  B4                         POPR
  $BB45  BB                         ADD
  $BB46  83 F1                      LOADR_near             $F1
  $BB48  BB                         ADD
  $BB49  8F 2C                      BYTE_ADD_imm1          +44
  $BB4B  B3                         PUSHL
  $BB4C  40                         LOADL_qimm   ; inline operand = 0
  $BB4D  B1                         POPSTORE
 >$BB4E  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BB51  D0                         INC
 >$BB52  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $BB55  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BB58  56                         LOADR_qimm   ; inline operand = 6
  $BB59  C6                         UCMPLT
  $BB5A  D7 E7 BA                   JUMPT_abs              $BAE7
 >$BB5D  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $BB60  D0                         INC
 >$BB61  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $BB64  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $BB67  53                         LOADR_qimm   ; inline operand = 3
  $BB68  C6                         UCMPLT
  $BB69  D7 4F BA                   JUMPT_abs              $BA4F
  $BB6C  CF                         RETURN

