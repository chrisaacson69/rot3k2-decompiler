VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 10
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 10: found 56 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  64                         PUSH_qimm   ; inline operand = 4
  $A009  60                         PUSH_qimm   ; inline operand = 0
  $A00A  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A00E  8E DC BC                   PUSH_imm2              $BCDC (msg_mobility)
  $A011  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A015  65                         PUSH_qimm   ; inline operand = 5
  $A016  60                         PUSH_qimm   ; inline operand = 0
  $A017  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A01B  0C                         LOADL_quick   ; inline operand = 12
  $A01C  8F 11                      BYTE_ADD_imm1          +17
  $A01E  D3                         BYTE_DEREF
  $A01F  B3                         PUSHL
  $A020  8E E6 BC                   PUSH_imm2              $BCE6
  $A023  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A027  CF                         RETURN

; ============================================================
; sub $A028   (frame_off=-1, body @ $A02D)
; ============================================================
  $A02D  60                         PUSH_qimm   ; inline operand = 0
  $A02E  8E 14 B0                   PUSH_imm2              $B014
  $A031  8E EE 00                   PUSH_imm2              $00EE
  $A034  62                         PUSH_qimm   ; inline operand = 2
  $A035  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A039  A0 0F 00                   BYTE_LOADL_far         $000F
  $A03C  D8 5E A0                   JUMPF_abs              $A05E
  $A03F  8E AA A5                   PUSH_imm2              $A5AA
  $A042  8E F4 00                   PUSH_imm2              $00F4
  $A045  62                         PUSH_qimm   ; inline operand = 2
  $A046  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A04A  61                         PUSH_qimm   ; inline operand = 1
  $A04B  60                         PUSH_qimm   ; inline operand = 0
  $A04C  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A050  A0 0B 00                   BYTE_LOADL_far         $000B
  $A053  D2                         LSHIFT1
  $A054  8C E9 BC                   LOADR_imm2             $BCE9
  $A057  BB                         ADD
  $A058  B0                         DEREF
  $A059  B3                         PUSHL
  $A05A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A05E  A0 11 00                   BYTE_LOADL_far         $0011
  $A061  D8 6B A0                   JUMPF_abs              $A06B
  $A064  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $A067  E9 03 A0 02                CALL_abs_imm1          $A003 (draw_unit_move_points) {bytecode}, $02
 >$A06B  A0 0D 00                   BYTE_LOADL_far         $000D
  $A06E  D8 71 A0                   JUMPF_abs              $A071
 >$A071  8E BB A2                   PUSH_imm2              $A2BB
  $A074  8E F4 00                   PUSH_imm2              $00F4
  $A077  62                         PUSH_qimm   ; inline operand = 2
  $A078  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A07C  D0                         INC
  $A07D  CF                         RETURN

; ============================================================
; sub $A07E   (frame_off=+0, body @ $A083)
; ============================================================
  $A083  0C                         LOADL_quick   ; inline operand = 12
  $A084  74                         ADD_qimm   ; inline operand = 4
  $A085  D3                         BYTE_DEREF
  $A086  B3                         PUSHL
  $A087  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $A08A  74                         ADD_qimm   ; inline operand = 4
  $A08B  D3                         BYTE_DEREF
  $A08C  B4                         POPR
  $A08D  C6                         UCMPLT
  $A08E  D7 A6 A0                   JUMPT_abs              $A0A6
  $A091  A0 0D 00                   BYTE_LOADL_far         $000D
  $A094  B3                         PUSHL
  $A095  A0 0F 00                   BYTE_LOADL_far         $000F
  $A098  5D                         LOADR_qimm   ; inline operand = 13
  $A099  B5                         MULT
  $A09A  B4                         POPR
  $A09B  BB                         ADD
  $A09C  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A09F  BB                         ADD
  $A0A0  D3                         BYTE_DEREF
  $A0A1  56                         LOADR_qimm   ; inline operand = 6
  $A0A2  C0                         CMPEQ
  $A0A3  D8 A8 A0                   JUMPF_abs              $A0A8
 >$A0A6  40                         LOADL_qimm   ; inline operand = 0
  $A0A7  CF                         RETURN
 >$A0A8  8D 64                      BYTE_PUSH_imm1         +100
  $A0AA  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A0AE  8B 32                      BYTE_LOADR_imm1        +50
  $A0B0  C6                         UCMPLT
  $A0B1  D8 B8 A0                   JUMPF_abs              $A0B8
  $A0B4  41                         LOADL_qimm   ; inline operand = 1
  $A0B5  D6 B9 A0                   JUMP_abs               $A0B9
 >$A0B8  40                         LOADL_qimm   ; inline operand = 0
 >$A0B9  CF                         RETURN

; ============================================================
; sub $A0BA   (frame_off=-4, body @ $A0BF)
; ============================================================
  $A0BF  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A0C2  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A0C5  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A0C8  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A0CB  A0 0B 00                   BYTE_LOADL_far         $000B
  $A0CE  D1                         DEC
  $A0CF  B3                         PUSHL
  $A0D0  DE FC FF                   LEAL_far               $FFFC
  $A0D3  B3                         PUSHL
  $A0D4  DE FD FF                   LEAL_far               $FFFD
  $A0D7  B3                         PUSHL
  $A0D8  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A0DC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A0DF  B3                         PUSHL
  $A0E0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0E3  B3                         PUSHL
  $A0E4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A0E7  B3                         PUSHL
  $A0E8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0EB  B3                         PUSHL
  $A0EC  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $A0F0  2B                         STORE_quick   ; inline operand = 11
  $A0F1  B3                         PUSHL
  $A0F2  E9 7E A0 06                CALL_abs_imm1          $A07E (should_counterattack) {bytecode}, $06
  $A0F6  D8 8A A1                   JUMPF_abs              $A18A
  $A0F9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A0FC  B3                         PUSHL
  $A0FD  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A100  B3                         PUSHL
  $A101  8E D5 AE                   PUSH_imm2              $AED5
  $A104  8E EE 00                   PUSH_imm2              $00EE
  $A107  62                         PUSH_qimm   ; inline operand = 2
  $A108  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A10C  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A10F  B3                         PUSHL
  $A110  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A113  B3                         PUSHL
  $A114  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A117  B3                         PUSHL
  $A118  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A11B  B3                         PUSHL
  $A11C  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $A120  0B                         LOADL_quick   ; inline operand = 11
  $A121  8F 12                      BYTE_ADD_imm1          +18
  $A123  B3                         PUSHL
  $A124  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A127  B3                         PUSHL
  $A128  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A12B  54                         LOADR_qimm   ; inline operand = 4
  $A12C  BD                         LSHIFT
  $A12D  B4                         POPR
  $A12E  DB                         OR
  $A12F  D4                         BYTE_POPSTORE
  $A130  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A133  B3                         PUSHL
  $A134  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A137  5D                         LOADR_qimm   ; inline operand = 13
  $A138  B5                         MULT
  $A139  B4                         POPR
  $A13A  BB                         ADD
  $A13B  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A13E  BB                         ADD
  $A13F  D3                         BYTE_DEREF
  $A140  8B 20                      BYTE_LOADR_imm1        +32
  $A142  DA                         AND
  $A143  D8 51 A1                   JUMPF_abs              $A151
  $A146  61                         PUSH_qimm   ; inline operand = 1
  $A147  3B                         PUSH_quick   ; inline operand = 11
  $A148  E9 14 83 04                CALL_abs_imm1          $8314 (unit_take_casualty) {native}, $04
  $A14C  D8 5D A1                   JUMPF_abs              $A15D
  $A14F  41                         LOADL_qimm   ; inline operand = 1
  $A150  CF                         RETURN
 >$A151  3B                         PUSH_quick   ; inline operand = 11
  $A152  8E B2 AD                   PUSH_imm2              $ADB2
  $A155  8E EE 00                   PUSH_imm2              $00EE
  $A158  62                         PUSH_qimm   ; inline operand = 2
  $A159  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$A15D  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $A160  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A163  B3                         PUSHL
  $A164  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A167  B3                         PUSHL
  $A168  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A16B  B3                         PUSHL
  $A16C  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A16F  B3                         PUSHL
  $A170  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A173  B3                         PUSHL
  $A174  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A177  B3                         PUSHL
  $A178  8E 82 B3                   PUSH_imm2              $B382
  $A17B  8E EE 00                   PUSH_imm2              $00EE
  $A17E  62                         PUSH_qimm   ; inline operand = 2
  $A17F  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $A183  B3                         PUSHL
  $A184  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
  $A188  41                         LOADL_qimm   ; inline operand = 1
  $A189  CF                         RETURN
 >$A18A  40                         LOADL_qimm   ; inline operand = 0
  $A18B  CF                         RETURN

; ============================================================
; sub $A18C   (frame_off=+0, body @ $A191)
; ============================================================
  $A191  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $A194  8F 11                      BYTE_ADD_imm1          +17
  $A196  D3                         BYTE_DEREF
  $A197  B3                         PUSHL
  $A198  A0 0B 00                   BYTE_LOADL_far         $000B
  $A19B  8C 0B BD                   LOADR_imm2             $BD0B
  $A19E  BB                         ADD
  $A19F  D3                         BYTE_DEREF
  $A1A0  B4                         POPR
  $A1A1  C8                         UCMPGT
  $A1A2  D8 A7 A1                   JUMPF_abs              $A1A7
  $A1A5  41                         LOADL_qimm   ; inline operand = 1
  $A1A6  CF                         RETURN
 >$A1A7  A0 0B 00                   BYTE_LOADL_far         $000B
  $A1AA  8C 0B BD                   LOADR_imm2             $BD0B
  $A1AD  BB                         ADD
  $A1AE  D3                         BYTE_DEREF
  $A1AF  B3                         PUSHL
  $A1B0  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $A1B3  8F 11                      BYTE_ADD_imm1          +17
  $A1B5  B4                         POPR
  $A1B6  B3                         PUSHL
  $A1B7  D3                         BYTE_DEREF
  $A1B8  BC                         SUB
  $A1B9  D4                         BYTE_POPSTORE
  $A1BA  40                         LOADL_qimm   ; inline operand = 0
  $A1BB  CF                         RETURN

; ============================================================
; sub $A1BC   (frame_off=-2, body @ $A1C1)
; ============================================================
  $A1C1  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A1C4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A1C7  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A1CA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A1CD  A0 0B 00                   BYTE_LOADL_far         $000B
  $A1D0  D1                         DEC
  $A1D1  B3                         PUSHL
  $A1D2  DE FE FF                   LEAL_far               $FFFE
  $A1D5  B3                         PUSHL
  $A1D6  DE FF FF                   LEAL_far               $FFFF
  $A1D9  B3                         PUSHL
  $A1DA  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A1DE  D8 66 A2                   JUMPF_abs              $A266
  $A1E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1E4  B3                         PUSHL
  $A1E5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A1E8  5D                         LOADR_qimm   ; inline operand = 13
  $A1E9  B5                         MULT
  $A1EA  B4                         POPR
  $A1EB  BB                         ADD
  $A1EC  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A1EF  BB                         ADD
  $A1F0  D3                         BYTE_DEREF
  $A1F1  53                         LOADR_qimm   ; inline operand = 3
  $A1F2  C0                         CMPEQ
  $A1F3  D7 21 A2                   JUMPT_abs              $A221
  $A1F6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1F9  B3                         PUSHL
  $A1FA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A1FD  5D                         LOADR_qimm   ; inline operand = 13
  $A1FE  B5                         MULT
  $A1FF  B4                         POPR
  $A200  BB                         ADD
  $A201  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A204  BB                         ADD
  $A205  D3                         BYTE_DEREF
  $A206  5F                         LOADR_qimm   ; inline operand = 15
  $A207  DA                         AND
  $A208  D7 21 A2                   JUMPT_abs              $A221
  $A20B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A20E  B3                         PUSHL
  $A20F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A212  5D                         LOADR_qimm   ; inline operand = 13
  $A213  B5                         MULT
  $A214  B4                         POPR
  $A215  BB                         ADD
  $A216  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A219  BB                         ADD
  $A21A  D3                         BYTE_DEREF
  $A21B  8B 20                      BYTE_LOADR_imm1        +32
  $A21D  DA                         AND
  $A21E  D8 43 A2                   JUMPF_abs              $A243
 >$A221  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A224  B3                         PUSHL
  $A225  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A228  B3                         PUSHL
  $A229  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A22C  B3                         PUSHL
  $A22D  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A230  B3                         PUSHL
  $A231  E9 4F 92 08                CALL_abs_imm1          $924F (is_valid_move_cell) {native}, $08
  $A235  D8 3A A2                   JUMPF_abs              $A23A
  $A238  40                         LOADL_qimm   ; inline operand = 0
  $A239  CF                         RETURN
 >$A23A  8E 12 BD                   PUSH_imm2              $BD12
  $A23D  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $A241  41                         LOADL_qimm   ; inline operand = 1
  $A242  CF                         RETURN
 >$A243  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A246  B3                         PUSHL
  $A247  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A24A  5D                         LOADR_qimm   ; inline operand = 13
  $A24B  B5                         MULT
  $A24C  B4                         POPR
  $A24D  BB                         ADD
  $A24E  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A251  BB                         ADD
  $A252  D3                         BYTE_DEREF
  $A253  B3                         PUSHL
  $A254  E9 8C A1 02                CALL_abs_imm1          $A18C (spend_move_cost) {bytecode}, $02
  $A258  D8 64 A2                   JUMPF_abs              $A264
  $A25B  8E 23 BD                   PUSH_imm2              $BD23
  $A25E  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $A262  41                         LOADL_qimm   ; inline operand = 1
  $A263  CF                         RETURN
 >$A264  40                         LOADL_qimm   ; inline operand = 0
  $A265  CF                         RETURN
 >$A266  41                         LOADL_qimm   ; inline operand = 1
  $A267  CF                         RETURN

; ============================================================
; sub $A268   (frame_off=-7, body @ $A26D)
; ============================================================
  $A26D  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $A270  85 F9                      STORE_near             $F9
  $A272  89 FF                      BYTE_LOADL_imm1        -1
  $A274  A9 35 7F                   BYTE_STORE_abs         $7F35
  $A277  41                         LOADL_qimm   ; inline operand = 1
  $A278  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A27B  40                         LOADL_qimm   ; inline operand = 0
  $A27C  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$A27F  81 F9                      LOADL_near             $F9
  $A281  8F 11                      BYTE_ADD_imm1          +17
  $A283  D3                         BYTE_DEREF
  $A284  51                         LOADR_qimm   ; inline operand = 1
  $A285  C8                         UCMPGT
  $A286  D7 8A A2                   JUMPT_abs              $A28A
  $A289  CF                         RETURN
 >$A28A  61                         PUSH_qimm   ; inline operand = 1
  $A28B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A28E  B3                         PUSHL
  $A28F  61                         PUSH_qimm   ; inline operand = 1
  $A290  61                         PUSH_qimm   ; inline operand = 1
  $A291  E9 28 A0 08                CALL_abs_imm1          $A028 (battle_action_prompt) {bytecode}, $08
  $A295  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A298  40                         LOADL_qimm   ; inline operand = 0
  $A299  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A29C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A29F  8B 31                      BYTE_LOADR_imm1        +49
  $A2A1  C0                         CMPEQ
  $A2A2  D8 A6 A2                   JUMPF_abs              $A2A6
  $A2A5  CF                         RETURN
 >$A2A6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2A9  B3                         PUSHL
  $A2AA  E9 BC A1 02                CALL_abs_imm1          $A1BC (validate_move_dir) {bytecode}, $02
  $A2AE  D7 7F A2                   JUMPT_abs              $A27F
  $A2B1  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A2B4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A2B7  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A2BA  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A2BD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2C0  D1                         DEC
  $A2C1  B3                         PUSHL
  $A2C2  DE FD FF                   LEAL_far               $FFFD
  $A2C5  B3                         PUSHL
  $A2C6  DE FE FF                   LEAL_far               $FFFE
  $A2C9  B3                         PUSHL
  $A2CA  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A2CE  41                         LOADL_qimm   ; inline operand = 1
  $A2CF  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $A2D2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2D5  B3                         PUSHL
  $A2D6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A2D9  B3                         PUSHL
  $A2DA  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A2DD  B3                         PUSHL
  $A2DE  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A2E1  B3                         PUSHL
  $A2E2  E9 4F 92 08                CALL_abs_imm1          $924F (is_valid_move_cell) {native}, $08
  $A2E6  D8 FE A2                   JUMPF_abs              $A2FE
  $A2E9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2EC  B3                         PUSHL
  $A2ED  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A2F0  B3                         PUSHL
  $A2F1  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A2F4  B3                         PUSHL
  $A2F5  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A2F8  B3                         PUSHL
  $A2F9  E9 82 83 08                CALL_abs_imm1          $8382 (resolve_melee_attack) {native}, $08
  $A2FD  CF                         RETURN
 >$A2FE  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A301  B3                         PUSHL
  $A302  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A305  B3                         PUSHL
  $A306  8E D5 AE                   PUSH_imm2              $AED5
  $A309  8E EE 00                   PUSH_imm2              $00EE
  $A30C  62                         PUSH_qimm   ; inline operand = 2
  $A30D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A311  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A314  B3                         PUSHL
  $A315  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A318  B3                         PUSHL
  $A319  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A31C  B3                         PUSHL
  $A31D  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A320  B3                         PUSHL
  $A321  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $A325  81 F9                      LOADL_near             $F9
  $A327  8F 12                      BYTE_ADD_imm1          +18
  $A329  B3                         PUSHL
  $A32A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A32D  B3                         PUSHL
  $A32E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A331  54                         LOADR_qimm   ; inline operand = 4
  $A332  BD                         LSHIFT
  $A333  B4                         POPR
  $A334  DB                         OR
  $A335  D4                         BYTE_POPSTORE
  $A336  A0 0B 00                   BYTE_LOADL_far         $000B
  $A339  D8 51 A3                   JUMPF_abs              $A351
  $A33C  A0 0B 00                   BYTE_LOADL_far         $000B
  $A33F  B3                         PUSHL
  $A340  E9 BA A0 02                CALL_abs_imm1          $A0BA (do_charge_move) {bytecode}, $02
  $A344  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A347  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A34A  D7 51 A3                   JUMPT_abs              $A351
  $A34D  40                         LOADL_qimm   ; inline operand = 0
  $A34E  A2 0B 00                   BYTE_STORE_far         $000B
 >$A351  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A354  D1                         DEC
  $A355  B3                         PUSHL
  $A356  8E 1B 7D                   PUSH_imm2              $7D1B (battle_cursor_row)
  $A359  8E 1A 7D                   PUSH_imm2              $7D1A (battle_cursor_col)
  $A35C  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A360  81 F9                      LOADL_near             $F9
  $A362  8F 11                      BYTE_ADD_imm1          +17
  $A364  D3                         BYTE_DEREF
  $A365  51                         LOADR_qimm   ; inline operand = 1
  $A366  C8                         UCMPGT
  $A367  D8 8E A3                   JUMPF_abs              $A38E
  $A36A  60                         PUSH_qimm   ; inline operand = 0
  $A36B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A36E  B3                         PUSHL
  $A36F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A372  B3                         PUSHL
  $A373  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A377  D7 8E A3                   JUMPT_abs              $A38E
  $A37A  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A37D  D7 8E A3                   JUMPT_abs              $A38E
  $A380  8E 0A BB                   PUSH_imm2              $BB0A
  $A383  8E E9 00                   PUSH_imm2              $00E9
  $A386  62                         PUSH_qimm   ; inline operand = 2
  $A387  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A38B  AC 03 A0                   CALL_abs               $A003 (draw_unit_move_points) {bytecode}
 >$A38E  87 F9                      PUSH_near              $F9
  $A390  8E B2 AD                   PUSH_imm2              $ADB2
  $A393  8E EE 00                   PUSH_imm2              $00EE
  $A396  62                         PUSH_qimm   ; inline operand = 2
  $A397  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A39B  60                         PUSH_qimm   ; inline operand = 0
  $A39C  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A39F  B3                         PUSHL
  $A3A0  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A3A3  B3                         PUSHL
  $A3A4  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A3A8  D7 B1 A3                   JUMPT_abs              $A3B1
  $A3AB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A3AE  D8 7F A2                   JUMPF_abs              $A27F
 >$A3B1  87 F9                      PUSH_near              $F9
  $A3B3  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A3B6  B3                         PUSHL
  $A3B7  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A3BA  B3                         PUSHL
  $A3BB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3BE  D1                         DEC
  $A3BF  B3                         PUSHL
  $A3C0  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
  $A3C4  CF                         RETURN

; ============================================================
; sub $A3C5   (frame_off=-4, body @ $A3CA)
; ============================================================
  $A3CA  40                         LOADL_qimm   ; inline operand = 0
  $A3CB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A3CE  8E AA A5                   PUSH_imm2              $A5AA
  $A3D1  8E F4 00                   PUSH_imm2              $00F4
  $A3D4  62                         PUSH_qimm   ; inline operand = 2
  $A3D5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A3D9  61                         PUSH_qimm   ; inline operand = 1
  $A3DA  61                         PUSH_qimm   ; inline operand = 1
  $A3DB  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A3DF  8E 34 BD                   PUSH_imm2              $BD34 (msg_1_normal_2_move_enemy)
  $A3E2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A3E6  66                         PUSH_qimm   ; inline operand = 6
  $A3E7  62                         PUSH_qimm   ; inline operand = 2
  $A3E8  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A3EC  8E 4F BD                   PUSH_imm2              $BD4F (msg_choose_which)
  $A3EF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A3F3  61                         PUSH_qimm   ; inline operand = 1
  $A3F4  62                         PUSH_qimm   ; inline operand = 2
  $A3F5  62                         PUSH_qimm   ; inline operand = 2
  $A3F6  60                         PUSH_qimm   ; inline operand = 0
  $A3F7  61                         PUSH_qimm   ; inline operand = 1
  $A3F8  60                         PUSH_qimm   ; inline operand = 0
  $A3F9  62                         PUSH_qimm   ; inline operand = 2
  $A3FA  8E 5F BD                   PUSH_imm2              $BD5F
  $A3FD  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $A401  2B                         STORE_quick   ; inline operand = 11
  $A402  0B                         LOADL_quick   ; inline operand = 11
  $A403  D9 03 00 FF FF 14 A4 02 00 15 A4 01 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 65535=>$A414 2=>$A415 1=>$A467 default=>$A3F3
 >$A414  CF                         RETURN
 >$A415  60                         PUSH_qimm   ; inline operand = 0
  $A416  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A419  B3                         PUSHL
  $A41A  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A41D  B3                         PUSHL
  $A41E  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A422  D7 32 A4                   JUMPT_abs              $A432
  $A425  8E 60 BD                   PUSH_imm2              $BD60
  $A428  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $A42C  61                         PUSH_qimm   ; inline operand = 1
  $A42D  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A431  CF                         RETURN
 >$A432  41                         LOADL_qimm   ; inline operand = 1
  $A433  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$A436  60                         PUSH_qimm   ; inline operand = 0
  $A437  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A43A  B3                         PUSHL
  $A43B  60                         PUSH_qimm   ; inline operand = 0
  $A43C  60                         PUSH_qimm   ; inline operand = 0
  $A43D  E9 28 A0 08                CALL_abs_imm1          $A028 (battle_action_prompt) {bytecode}, $08
  $A441  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A444  40                         LOADL_qimm   ; inline operand = 0
  $A445  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A448  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A44B  8B 31                      BYTE_LOADR_imm1        +49
  $A44D  C0                         CMPEQ
  $A44E  D8 52 A4                   JUMPF_abs              $A452
  $A451  CF                         RETURN
 >$A452  60                         PUSH_qimm   ; inline operand = 0
  $A453  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A456  B3                         PUSHL
  $A457  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A45A  B3                         PUSHL
  $A45B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A45E  D1                         DEC
  $A45F  B3                         PUSHL
  $A460  E9 82 96 08                CALL_abs_imm1          $9682 {native}, $08
  $A464  D8 36 A4                   JUMPF_abs              $A436
 >$A467  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A46A  B3                         PUSHL
  $A46B  E9 68 A2 02                CALL_abs_imm1          $A268 (player_move_loop) {bytecode}, $02
  $A46F  CF                         RETURN

; ============================================================
; sub $A470   (frame_off=-6, body @ $A475)
; ============================================================
  $A475  40                         LOADL_qimm   ; inline operand = 0
  $A476  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A479  8A F4 7D                   LOADL_imm2             $7DF4 (battle_grid_flags)
  $A47C  29                         STORE_quick   ; inline operand = 9
  $A47D  40                         LOADL_qimm   ; inline operand = 0
  $A47E  D6 1D A5                   JUMP_abs               $A51D
 >$A481  40                         LOADL_qimm   ; inline operand = 0
  $A482  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A485  D6 11 A5                   JUMP_abs               $A511
 >$A488  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A48B  B3                         PUSHL
  $A48C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A48F  5D                         LOADR_qimm   ; inline operand = 13
  $A490  B5                         MULT
  $A491  B4                         POPR
  $A492  BB                         ADD
  $A493  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A496  BB                         ADD
  $A497  D3                         BYTE_DEREF
  $A498  5F                         LOADR_qimm   ; inline operand = 15
  $A499  DA                         AND
  $A49A  D5 FF FF 08 00 F6 A4 B1 A4 EA A4 F6 ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 1=>$A4B1 2=>$A4EA 3=>$A4F6 4=>$A4EE 5=>$A4F6 6=>$A4F6 7=>$A4F6 8=>$A4F2 default=>$A4F6
 >$A4B1  41                         LOADL_qimm   ; inline operand = 1
 >$A4B2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A4B5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4B8  B3                         PUSHL
  $A4B9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A4BC  5D                         LOADR_qimm   ; inline operand = 13
  $A4BD  B5                         MULT
  $A4BE  B4                         POPR
  $A4BF  BB                         ADD
  $A4C0  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A4C3  BB                         ADD
  $A4C4  D3                         BYTE_DEREF
  $A4C5  8B 20                      BYTE_LOADR_imm1        +32
  $A4C7  DA                         AND
  $A4C8  D8 D4 A4                   JUMPF_abs              $A4D4
  $A4CB  48                         LOADL_qimm   ; inline operand = 8
  $A4CC  CD                         SWAP
  $A4CD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4D0  DB                         OR
  $A4D1  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A4D4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4D7  51                         LOADR_qimm   ; inline operand = 1
  $A4D8  DA                         AND
  $A4D9  D8 FA A4                   JUMPF_abs              $A4FA
  $A4DC  A3 FF FF                   BYTE_PUSH_far          $FFFF
  $A4DF  09                         LOADL_quick   ; inline operand = 9
  $A4E0  D0                         INC
  $A4E1  29                         STORE_quick   ; inline operand = 9
  $A4E2  D1                         DEC
  $A4E3  B4                         POPR
  $A4E4  B3                         PUSHL
  $A4E5  D3                         BYTE_DEREF
  $A4E6  DB                         OR
  $A4E7  D6 00 A5                   JUMP_abs               $A500
 >$A4EA  42                         LOADL_qimm   ; inline operand = 2
  $A4EB  D6 B2 A4                   JUMP_abs               $A4B2
 >$A4EE  43                         LOADL_qimm   ; inline operand = 3
  $A4EF  D6 B2 A4                   JUMP_abs               $A4B2
 >$A4F2  44                         LOADL_qimm   ; inline operand = 4
  $A4F3  D6 B2 A4                   JUMP_abs               $A4B2
 >$A4F6  40                         LOADL_qimm   ; inline operand = 0
  $A4F7  D6 B2 A4                   JUMP_abs               $A4B2
 >$A4FA  39                         PUSH_quick   ; inline operand = 9
  $A4FB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4FE  54                         LOADR_qimm   ; inline operand = 4
  $A4FF  BD                         LSHIFT
 >$A500  D4                         BYTE_POPSTORE
  $A501  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A504  D0                         INC
  $A505  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A508  D1                         DEC
  $A509  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A50C  D0                         INC
  $A50D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A510  D1                         DEC
 >$A511  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A514  5D                         LOADR_qimm   ; inline operand = 13
  $A515  C6                         UCMPLT
  $A516  D7 88 A4                   JUMPT_abs              $A488
  $A519  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A51C  D0                         INC
 >$A51D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A520  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A523  5C                         LOADR_qimm   ; inline operand = 12
  $A524  C6                         UCMPLT
  $A525  D7 81 A4                   JUMPT_abs              $A481
  $A528  CF                         RETURN

; ============================================================
; sub $A529   (frame_off=-3, body @ $A52E)
; ============================================================
  $A52E  AC 70 A4                   CALL_abs               $A470 (compute_move_range) {bytecode}
  $A531  61                         PUSH_qimm   ; inline operand = 1
  $A532  64                         PUSH_qimm   ; inline operand = 4
  $A533  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $A537  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A53A  60                         PUSH_qimm   ; inline operand = 0
  $A53B  61                         PUSH_qimm   ; inline operand = 1
  $A53C  63                         PUSH_qimm   ; inline operand = 3
  $A53D  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A541  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A544  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A547  BC                         SUB
  $A548  8B 19                      BYTE_LOADR_imm1        +25
  $A54A  B8                         UDIV
  $A54B  8C B9 00                   LOADR_imm2             $00B9
  $A54E  B5                         MULT
  $A54F  8C 04 80                   LOADR_imm2             $8004
  $A552  BB                         ADD
  $A553  85 FD                      STORE_near             $FD
  $A555  8D 24                      BYTE_PUSH_imm1         +36
  $A557  87 FD                      PUSH_near              $FD
  $A559  8E F5 7B                   PUSH_imm2              $7BF5 (battle_side_records)
  $A55C  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A560  8D 47                      BYTE_PUSH_imm1         +71
  $A562  81 FD                      LOADL_near             $FD
  $A564  8F 24                      BYTE_ADD_imm1          +36
  $A566  B3                         PUSHL
  $A567  8E 19 7C                   PUSH_imm2              $7C19 (battle_troop_counts)
  $A56A  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A56E  8D 4E                      BYTE_PUSH_imm1         +78
  $A570  81 FD                      LOADL_near             $FD
  $A572  8F 6B                      BYTE_ADD_imm1          +107
  $A574  B3                         PUSHL
  $A575  8E F4 7D                   PUSH_imm2              $7DF4 (battle_grid_flags)
  $A578  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A57C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A57F  B3                         PUSHL
  $A580  61                         PUSH_qimm   ; inline operand = 1
  $A581  63                         PUSH_qimm   ; inline operand = 3
  $A582  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A586  CF                         RETURN

; ============================================================
; sub $A587   (frame_off=+0, body @ $A58C)
; ============================================================
  $A58C  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $A58F  60                         PUSH_qimm   ; inline operand = 0
  $A590  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $A594  60                         PUSH_qimm   ; inline operand = 0
  $A595  8E 7D AF                   PUSH_imm2              $AF7D (deploy_units)
  $A598  8E EE 00                   PUSH_imm2              $00EE
  $A59B  62                         PUSH_qimm   ; inline operand = 2
  $A59C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A5A0  6E                         PUSH_qimm   ; inline operand = 14
  $A5A1  69                         PUSH_qimm   ; inline operand = 9
  $A5A2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A5A6  8E 71 BD                   PUSH_imm2              $BD71 (msg_r_to_be_continued_next)
  $A5A9  E9 9D C6 02                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $02
  $A5AD  CF                         RETURN

; ============================================================
; sub $A5AE   (frame_off=-12, body @ $A5B3)
; ============================================================
  $A5B3  60                         PUSH_qimm   ; inline operand = 0
  $A5B4  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5B7  B3                         PUSHL
  $A5B8  8E 1A A3                   PUSH_imm2              $A31A
  $A5BB  8E F4 00                   PUSH_imm2              $00F4
  $A5BE  62                         PUSH_qimm   ; inline operand = 2
  $A5BF  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A5C3  B7 0E                      LONG                   $0E
  $A5C5  FC                         UNK
  $A5C6  FF                         UNK
  $A5C7  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5CA  51                         LOADR_qimm   ; inline operand = 1
  $A5CB  BE                         URSHIFT
  $A5CC  D2                         LSHIFT1
  $A5CD  D2                         LSHIFT1
  $A5CE  8C 1D 7C                   LOADR_imm2             $7C1D
  $A5D1  BB                         ADD
  $A5D2  B7 16                      LONG                   $16
  $A5D4  B7 0E                      LONG                   $0E
  $A5D6  F8                         UNK
  $A5D7  FF                         UNK
  $A5D8  61                         PUSH_qimm   ; inline operand = 1
  $A5D9  B7 0C                      LONG                   $0C
  $A5DB  FC                         UNK
  $A5DC  FF                         UNK
  $A5DD  B7 19 1E 00 00 00          LONG                   $19 $1E $00 $00 $00
  $A5E3  B7 02                      LONG                   $02
  $A5E5  B7 27                      LONG                   $27
  $A5E7  B3                         PUSHL
  $A5E8  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A5EC  B7 26                      LONG                   $26
  $A5EE  B7 0E                      LONG                   $0E
  $A5F0  F4                         UNK
  $A5F1  FF                         UNK
  $A5F2  B7 0C                      LONG                   $0C
  $A5F4  F8                         UNK
  $A5F5  FF                         UNK
  $A5F6  B7 0D                      LONG                   $0D
  $A5F8  F4                         UNK
  $A5F9  FF                         UNK
  $A5FA  B7 02                      LONG                   $02
  $A5FC  B7 19 01 00 00 00          LONG                   $19 $01 $00 $00 $00
  $A602  B7 03                      LONG                   $03
  $A604  CF                         RETURN

; ============================================================
; sub $A605   (frame_off=-11, body @ $A60A)
; ============================================================
  $A60A  40                         LOADL_qimm   ; inline operand = 0
  $A60B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A60E  42                         LOADL_qimm   ; inline operand = 2
  $A60F  D6 DF A6                   JUMP_abs               $A6DF
 >$A612  60                         PUSH_qimm   ; inline operand = 0
  $A613  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A616  59                         LOADR_qimm   ; inline operand = 9
  $A617  B5                         MULT
  $A618  8C F9 7B                   LOADR_imm2             $7BF9
  $A61B  BB                         ADD
  $A61C  B0                         DEREF
  $A61D  B3                         PUSHL
  $A61E  8E 67 A8                   PUSH_imm2              $A867
  $A621  8E F4 00                   PUSH_imm2              $00F4
  $A624  62                         PUSH_qimm   ; inline operand = 2
  $A625  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A629  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $A62F  B7 02                      LONG                   $02
  $A631  B7 27                      LONG                   $27
  $A633  85 FB                      STORE_near             $FB
  $A635  60                         PUSH_qimm   ; inline operand = 0
  $A636  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A639  B3                         PUSHL
  $A63A  8E 1A A3                   PUSH_imm2              $A31A
  $A63D  8E F4 00                   PUSH_imm2              $00F4
  $A640  62                         PUSH_qimm   ; inline operand = 2
  $A641  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A645  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $A64B  B7 02                      LONG                   $02
  $A64D  B7 27                      LONG                   $27
  $A64F  85 F9                      STORE_near             $F9
  $A651  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A654  D7 5C A6                   JUMPT_abs              $A65C
  $A657  89 20                      BYTE_LOADL_imm1        +32
  $A659  D6 5E A6                   JUMP_abs               $A65E
 >$A65C  89 40                      BYTE_LOADL_imm1        +64
 >$A65E  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A661  81 F9                      LOADL_near             $F9
  $A663  53                         LOADR_qimm   ; inline operand = 3
  $A664  B5                         MULT
  $A665  51                         LOADR_qimm   ; inline operand = 1
  $A666  BE                         URSHIFT
  $A667  B3                         PUSHL
  $A668  8E 96 00                   PUSH_imm2              $0096
  $A66B  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A66F  B3                         PUSHL
  $A670  81 FB                      LOADL_near             $FB
  $A672  B4                         POPR
  $A673  C6                         UCMPLT
  $A674  D8 86 A6                   JUMPF_abs              $A686
  $A677  A3 FD FF                   BYTE_PUSH_far          $FFFD
  $A67A  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A67D  8F 10                      BYTE_ADD_imm1          +16
  $A67F  B4                         POPR
  $A680  B3                         PUSHL
  $A681  D3                         BYTE_DEREF
  $A682  DB                         OR
  $A683  D6 94 A6                   JUMP_abs               $A694
 >$A686  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A689  CC                         COMPL
  $A68A  B3                         PUSHL
  $A68B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A68E  8F 10                      BYTE_ADD_imm1          +16
  $A690  B4                         POPR
  $A691  B3                         PUSHL
  $A692  D3                         BYTE_DEREF
  $A693  DA                         AND
 >$A694  D4                         BYTE_POPSTORE
  $A695  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A698  D7 D0 A6                   JUMPT_abs              $A6D0
  $A69B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A69E  B3                         PUSHL
  $A69F  E9 AE A5 02                CALL_abs_imm1          $A5AE (calc_battle_stat_a5ae) {bytecode}, $02
  $A6A3  B7 0E                      LONG                   $0E
  $A6A5  F5                         UNK
  $A6A6  FF                         UNK
  $A6A7  B7 0C                      LONG                   $0C
  $A6A9  F5                         UNK
  $A6AA  FF                         UNK
  $A6AB  B7 19 3C 00 00 00          LONG                   $19 $3C $00 $00 $00
  $A6B1  B7 08                      LONG                   $08
  $A6B3  D8 C3 A6                   JUMPF_abs              $A6C3
  $A6B6  68                         PUSH_qimm   ; inline operand = 8
  $A6B7  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A6BA  8F 11                      BYTE_ADD_imm1          +17
  $A6BC  B4                         POPR
  $A6BD  B3                         PUSHL
  $A6BE  D3                         BYTE_DEREF
  $A6BF  DB                         OR
  $A6C0  D6 CF A6                   JUMP_abs               $A6CF
 >$A6C3  8E F7 00                   PUSH_imm2              $00F7
  $A6C6  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A6C9  8F 11                      BYTE_ADD_imm1          +17
  $A6CB  B4                         POPR
  $A6CC  B3                         PUSHL
  $A6CD  D3                         BYTE_DEREF
  $A6CE  DA                         AND
 >$A6CF  D4                         BYTE_POPSTORE
 >$A6D0  42                         LOADL_qimm   ; inline operand = 2
  $A6D1  CD                         SWAP
  $A6D2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6D5  BB                         ADD
  $A6D6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A6D9  42                         LOADL_qimm   ; inline operand = 2
  $A6DA  CD                         SWAP
  $A6DB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6DE  BC                         SUB
 >$A6DF  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A6E2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6E5  53                         LOADR_qimm   ; inline operand = 3
  $A6E6  C6                         UCMPLT
  $A6E7  D7 12 A6                   JUMPT_abs              $A612
  $A6EA  CF                         RETURN

; ============================================================
; sub $A6EB   (frame_off=+0, body @ $A6F0)
; ============================================================
  $A6F0  8A FF 00                   LOADL_imm2             $00FF
  $A6F3  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $A6F6  AC 87 A5                   CALL_abs               $A587 (draw_battle_intro) {bytecode}
  $A6F9  AC 05 A6                   CALL_abs               $A605 (setup_battle_sides) {bytecode}
  $A6FC  41                         LOADL_qimm   ; inline operand = 1
  $A6FD  A9 2B 7C                   BYTE_STORE_abs         $7C2B
  $A700  41                         LOADL_qimm   ; inline operand = 1
  $A701  A9 2C 7C                   BYTE_STORE_abs         $7C2C
  $A704  AC 29 A5                   CALL_abs               $A529 (load_battle_state) {bytecode}
  $A707  CF                         RETURN

; ============================================================
; sub $A708   (frame_off=+0, body @ $A70D)
; ============================================================
  $A70D  AC E5 B0                   CALL_abs               $B0E5 (battle_command_menu) {bytecode}
  $A710  CF                         RETURN

; ============================================================
; sub $A711   (frame_off=+0, body @ $A716)
; ============================================================
  $A716  A5 09 7D                   BYTE_LOADL_abs         $7D09 (battle_phase)
  $A719  D2                         LSHIFT1
  $A71A  8C 94 BD                   LOADR_imm2             $BD94 (battle_phase_handlers)
  $A71D  BB                         ADD
  $A71E  B0                         DEREF
  $A71F  DD                         CALLPTR
  $A720  CF                         RETURN

; ============================================================
; sub $A721   (frame_off=-4, body @ $A726)
; ============================================================
  $A726  8D 19                      BYTE_PUSH_imm1         +25
  $A728  6D                         PUSH_qimm   ; inline operand = 13
  $A729  63                         PUSH_qimm   ; inline operand = 3
  $A72A  8D 11                      BYTE_PUSH_imm1         +17
  $A72C  8E 95 BE                   PUSH_imm2              $BE95
  $A72F  8E F4 00                   PUSH_imm2              $00F4
  $A732  62                         PUSH_qimm   ; inline operand = 2
  $A733  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $A737  A4 5B 78                   LOADL_abs              $785B
  $A73A  2B                         STORE_quick   ; inline operand = 11
  $A73B  A4 5B 78                   LOADL_abs              $785B
  $A73E  90 45 01                   ADD_imm2               $0145
  $A741  2A                         STORE_quick   ; inline operand = 10
  $A742  63                         PUSH_qimm   ; inline operand = 3
  $A743  60                         PUSH_qimm   ; inline operand = 0
  $A744  63                         PUSH_qimm   ; inline operand = 3
  $A745  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A749  8E 82 00                   PUSH_imm2              $0082
  $A74C  3B                         PUSH_quick   ; inline operand = 11
  $A74D  8E 42 B7                   PUSH_imm2              $B742
  $A750  8E FA 00                   PUSH_imm2              $00FA
  $A753  62                         PUSH_qimm   ; inline operand = 2
  $A754  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A758  8D 41                      BYTE_PUSH_imm1         +65
  $A75A  0B                         LOADL_quick   ; inline operand = 11
  $A75B  90 82 00                   ADD_imm2               $0082
  $A75E  B3                         PUSHL
  $A75F  8E 4F B7                   PUSH_imm2              $B74F
  $A762  8E FA 00                   PUSH_imm2              $00FA
  $A765  62                         PUSH_qimm   ; inline operand = 2
  $A766  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A76A  8E 82 00                   PUSH_imm2              $0082
  $A76D  0B                         LOADL_quick   ; inline operand = 11
  $A76E  90 C3 00                   ADD_imm2               $00C3
  $A771  B3                         PUSHL
  $A772  8E 4F B7                   PUSH_imm2              $B74F
  $A775  8E FA 00                   PUSH_imm2              $00FA
  $A778  62                         PUSH_qimm   ; inline operand = 2
  $A779  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A77D  8D 2C                      BYTE_PUSH_imm1         +44
  $A77F  8E 45 01                   PUSH_imm2              $0145
  $A782  3A                         PUSH_quick   ; inline operand = 10
  $A783  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $A787  8E EB 00                   PUSH_imm2              $00EB
  $A78A  3A                         PUSH_quick   ; inline operand = 10
  $A78B  3B                         PUSH_quick   ; inline operand = 11
  $A78C  8D 19                      BYTE_PUSH_imm1         +25
  $A78E  6D                         PUSH_qimm   ; inline operand = 13
  $A78F  63                         PUSH_qimm   ; inline operand = 3
  $A790  8D 11                      BYTE_PUSH_imm1         +17
  $A792  68                         PUSH_qimm   ; inline operand = 8
  $A793  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A797  61                         PUSH_qimm   ; inline operand = 1
  $A798  60                         PUSH_qimm   ; inline operand = 0
  $A799  63                         PUSH_qimm   ; inline operand = 3
  $A79A  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A79E  CF                         RETURN

; ============================================================
; sub $A79F   (frame_off=+0, body @ $A7A4)
; ============================================================
  $A7A4  8E AA A5                   PUSH_imm2              $A5AA
  $A7A7  8E F4 00                   PUSH_imm2              $00F4
  $A7AA  62                         PUSH_qimm   ; inline operand = 2
  $A7AB  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A7AF  61                         PUSH_qimm   ; inline operand = 1
  $A7B0  3C                         PUSH_quick   ; inline operand = 12
  $A7B1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A7B5  B3                         PUSHL
  $A7B6  8E A2 BD                   PUSH_imm2              $BDA2 (msg_position_where)
  $A7B9  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7BD  CF                         RETURN

; ============================================================
; sub $A7BE   (frame_off=-2, body @ $A7C3)
; ============================================================
  $A7C3  3C                         PUSH_quick   ; inline operand = 12
  $A7C4  8E 89 BA                   PUSH_imm2              $BA89
  $A7C7  8E E0 00                   PUSH_imm2              $00E0
  $A7CA  62                         PUSH_qimm   ; inline operand = 2
  $A7CB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A7CF  2B                         STORE_quick   ; inline operand = 11
  $A7D0  3D                         PUSH_quick   ; inline operand = 13
  $A7D1  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A7D5  D8 E2 A7                   JUMPF_abs              $A7E2
  $A7D8  3D                         PUSH_quick   ; inline operand = 13
  $A7D9  0C                         LOADL_quick   ; inline operand = 12
  $A7DA  B1                         POPSTORE
  $A7DB  0D                         LOADL_quick   ; inline operand = 13
  $A7DC  A8 F9 7B                   STORE_abs              $7BF9
  $A7DF  D6 E8 A7                   JUMP_abs               $A7E8
 >$A7E2  3B                         PUSH_quick   ; inline operand = 11
  $A7E3  0D                         LOADL_quick   ; inline operand = 13
  $A7E4  B1                         POPSTORE
  $A7E5  3D                         PUSH_quick   ; inline operand = 13
  $A7E6  40                         LOADL_qimm   ; inline operand = 0
  $A7E7  B1                         POPSTORE
 >$A7E8  CF                         RETURN

; ============================================================
; sub $A7E9   (frame_off=+0, body @ $A7EE)
; ============================================================
  $A7EE  0C                         LOADL_quick   ; inline operand = 12
  $A7EF  73                         ADD_qimm   ; inline operand = 3
  $A7F0  D3                         BYTE_DEREF
  $A7F1  8C F0 00                   LOADR_imm2             $00F0
  $A7F4  DA                         AND
  $A7F5  CF                         RETURN

; ============================================================
; sub $A7F6   (frame_off=-4, body @ $A7FB)
; ============================================================
  $A7FB  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $A7FE  2A                         STORE_quick   ; inline operand = 10
  $A7FF  40                         LOADL_qimm   ; inline operand = 0
  $A800  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A803  40                         LOADL_qimm   ; inline operand = 0
  $A804  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A807  D6 56 A8                   JUMP_abs               $A856
 >$A80A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A80D  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A810  BB                         ADD
  $A811  D3                         BYTE_DEREF
  $A812  D8 49 A8                   JUMPF_abs              $A849
  $A815  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A818  56                         LOADR_qimm   ; inline operand = 6
  $A819  BA                         UMOD
  $A81A  54                         LOADR_qimm   ; inline operand = 4
  $A81B  BD                         LSHIFT
  $A81C  8F 18                      BYTE_ADD_imm1          +24
  $A81E  B3                         PUSHL
  $A81F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A822  56                         LOADR_qimm   ; inline operand = 6
  $A823  B8                         UDIV
  $A824  5D                         LOADR_qimm   ; inline operand = 13
  $A825  B5                         MULT
  $A826  8F 36                      BYTE_ADD_imm1          +54
  $A828  B3                         PUSHL
  $A829  E9 D6 C3 04                CALL_abs_imm1          $C3D6 (set_cursor_xy_signed) {bytecode}, $04
  $A82D  0A                         LOADL_quick   ; inline operand = 10
  $A82E  B0                         DEREF
  $A82F  7C                         ADD_qimm   ; inline operand = 12
  $A830  B0                         DEREF
  $A831  B3                         PUSHL
  $A832  61                         PUSH_qimm   ; inline operand = 1
  $A833  0A                         LOADL_quick   ; inline operand = 10
  $A834  B0                         DEREF
  $A835  B3                         PUSHL
  $A836  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A83A  B3                         PUSHL
  $A83B  8E B7 BD                   PUSH_imm2              $BDB7
  $A83E  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $A842  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A845  D0                         INC
  $A846  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$A849  0A                         LOADL_quick   ; inline operand = 10
  $A84A  72                         ADD_qimm   ; inline operand = 2
  $A84B  2A                         STORE_quick   ; inline operand = 10
  $A84C  8F FE                      BYTE_ADD_imm1          -2
  $A84E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A851  D0                         INC
  $A852  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A855  D1                         DEC
 >$A856  0A                         LOADL_quick   ; inline operand = 10
  $A857  B0                         DEREF
  $A858  D7 0A A8                   JUMPT_abs              $A80A
  $A85B  CF                         RETURN

; ============================================================
; sub $A85C   (frame_off=-1, body @ $A861)
; ============================================================
  $A861  40                         LOADL_qimm   ; inline operand = 0
  $A862  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A865  D6 85 A8                   JUMP_abs               $A885
 >$A868  3C                         PUSH_quick   ; inline operand = 12
  $A869  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A86D  D7 82 A8                   JUMPT_abs              $A882
  $A870  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A873  D2                         LSHIFT1
  $A874  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A877  BB                         ADD
  $A878  B3                         PUSHL
  $A879  0C                         LOADL_quick   ; inline operand = 12
  $A87A  B1                         POPSTORE
  $A87B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A87E  D0                         INC
  $A87F  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A882  0C                         LOADL_quick   ; inline operand = 12
  $A883  B0                         DEREF
  $A884  2C                         STORE_quick   ; inline operand = 12
 >$A885  0C                         LOADL_quick   ; inline operand = 12
  $A886  D7 68 A8                   JUMPT_abs              $A868
  $A889  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A88C  CF                         RETURN

; ============================================================
; sub $A88D   (frame_off=+0, body @ $A892)
; ============================================================
  $A892  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $A895  3C                         PUSH_quick   ; inline operand = 12
  $A896  8E D2 AF                   PUSH_imm2              $AFD2
  $A899  8E E9 00                   PUSH_imm2              $00E9
  $A89C  62                         PUSH_qimm   ; inline operand = 2
  $A89D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A8A1  D7 AC A8                   JUMPT_abs              $A8AC
  $A8A4  3C                         PUSH_quick   ; inline operand = 12
  $A8A5  E9 E9 A7 02                CALL_abs_imm1          $A7E9 (get_field3_hinib) {bytecode}, $02
  $A8A9  D8 AE A8                   JUMPF_abs              $A8AE
 >$A8AC  40                         LOADL_qimm   ; inline operand = 0
  $A8AD  CF                         RETURN
 >$A8AE  3C                         PUSH_quick   ; inline operand = 12
  $A8AF  8E F1 AF                   PUSH_imm2              $AFF1
  $A8B2  8E E9 00                   PUSH_imm2              $00E9
  $A8B5  62                         PUSH_qimm   ; inline operand = 2
  $A8B6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A8BA  B3                         PUSHL
  $A8BB  0D                         LOADL_quick   ; inline operand = 13
  $A8BC  B3                         PUSHL
  $A8BD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A8C1  B4                         POPR
  $A8C2  C8                         UCMPGT
  $A8C3  D8 C8 A8                   JUMPF_abs              $A8C8
  $A8C6  41                         LOADL_qimm   ; inline operand = 1
  $A8C7  CF                         RETURN
 >$A8C8  42                         LOADL_qimm   ; inline operand = 2
  $A8C9  CF                         RETURN

; ============================================================
; sub $A8CA   (frame_off=+0, body @ $A8CF)
; ============================================================
  $A8CF  8E AA A5                   PUSH_imm2              $A5AA
  $A8D2  8E F4 00                   PUSH_imm2              $00F4
  $A8D5  62                         PUSH_qimm   ; inline operand = 2
  $A8D6  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A8DA  60                         PUSH_qimm   ; inline operand = 0
  $A8DB  60                         PUSH_qimm   ; inline operand = 0
  $A8DC  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A8E0  A0 0B 00                   BYTE_LOADL_far         $000B
  $A8E3  D7 ED A8                   JUMPT_abs              $A8ED
  $A8E6  8E C8 BD                   PUSH_imm2              $BDC8 (msg_a_secret_pact_existed_so)
  $A8E9  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A8ED  CF                         RETURN

; ============================================================
; sub $A8EE   (frame_off=+0, body @ $A8F3)
; ============================================================
  $A8F3  3C                         PUSH_quick   ; inline operand = 12
  $A8F4  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A8F8  D8 FD A8                   JUMPF_abs              $A8FD
  $A8FB  40                         LOADL_qimm   ; inline operand = 0
  $A8FC  CF                         RETURN
 >$A8FD  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $A900  77                         ADD_qimm   ; inline operand = 7
  $A901  D3                         BYTE_DEREF
  $A902  B3                         PUSHL
  $A903  0C                         LOADL_quick   ; inline operand = 12
  $A904  77                         ADD_qimm   ; inline operand = 7
  $A905  D3                         BYTE_DEREF
  $A906  B4                         POPR
  $A907  C1                         CMPNE
  $A908  D8 33 A9                   JUMPF_abs              $A933
  $A90B  A4 F5 7B                   LOADL_abs              $7BF5 (battle_side_records)
  $A90E  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A911  BC                         SUB
  $A912  8B 22                      BYTE_LOADR_imm1        +34
  $A914  B8                         UDIV
  $A915  B3                         PUSHL
  $A916  0C                         LOADL_quick   ; inline operand = 12
  $A917  77                         ADD_qimm   ; inline operand = 7
  $A918  D3                         BYTE_DEREF
  $A919  B4                         POPR
  $A91A  C0                         CMPEQ
  $A91B  D7 31 A9                   JUMPT_abs              $A931
  $A91E  A4 07 7C                   LOADL_abs              $7C07 (conquest_target_prov)
  $A921  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A924  BC                         SUB
  $A925  8B 22                      BYTE_LOADR_imm1        +34
  $A927  B8                         UDIV
  $A928  B3                         PUSHL
  $A929  0C                         LOADL_quick   ; inline operand = 12
  $A92A  77                         ADD_qimm   ; inline operand = 7
  $A92B  D3                         BYTE_DEREF
  $A92C  B4                         POPR
  $A92D  C0                         CMPEQ
  $A92E  D8 33 A9                   JUMPF_abs              $A933
 >$A931  41                         LOADL_qimm   ; inline operand = 1
  $A932  CF                         RETURN
 >$A933  40                         LOADL_qimm   ; inline operand = 0
  $A934  CF                         RETURN

; ============================================================
; sub $A935   (frame_off=-4, body @ $A93A)
; ============================================================
  $A93A  60                         PUSH_qimm   ; inline operand = 0
  $A93B  60                         PUSH_qimm   ; inline operand = 0
  $A93C  8D 17                      BYTE_PUSH_imm1         +23
  $A93E  6B                         PUSH_qimm   ; inline operand = 11
  $A93F  64                         PUSH_qimm   ; inline operand = 4
  $A940  8D 12                      BYTE_PUSH_imm1         +18
  $A942  67                         PUSH_qimm   ; inline operand = 7
  $A943  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A947  40                         LOADL_qimm   ; inline operand = 0
  $A948  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A94B  40                         LOADL_qimm   ; inline operand = 0
  $A94C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A94F  0C                         LOADL_quick   ; inline operand = 12
  $A950  D2                         LSHIFT1
  $A951  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A954  BB                         ADD
  $A955  B0                         DEREF
  $A956  2A                         STORE_quick   ; inline operand = 10
  $A957  D6 A0 A9                   JUMP_abs               $A9A0
 >$A95A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A95D  D2                         LSHIFT1
  $A95E  76                         ADD_qimm   ; inline operand = 6
  $A95F  B3                         PUSHL
  $A960  8D 14                      BYTE_PUSH_imm1         +20
  $A962  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A966  62                         PUSH_qimm   ; inline operand = 2
  $A967  3A                         PUSH_quick   ; inline operand = 10
  $A968  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A96C  B3                         PUSHL
  $A96D  8E E3 BD                   PUSH_imm2              $BDE3
  $A970  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A974  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A977  D2                         LSHIFT1
  $A978  77                         ADD_qimm   ; inline operand = 7
  $A979  B3                         PUSHL
  $A97A  8D 15                      BYTE_PUSH_imm1         +21
  $A97C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A980  63                         PUSH_qimm   ; inline operand = 3
  $A981  3A                         PUSH_quick   ; inline operand = 10
  $A982  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A986  B3                         PUSHL
  $A987  8E E8 BD                   PUSH_imm2              $BDE8
  $A98A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A98E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A991  D0                         INC
  $A992  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A995  0A                         LOADL_quick   ; inline operand = 10
  $A996  B0                         DEREF
  $A997  2A                         STORE_quick   ; inline operand = 10
  $A998  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A99B  D0                         INC
  $A99C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A99F  D1                         DEC
 >$A9A0  0A                         LOADL_quick   ; inline operand = 10
  $A9A1  D8 AC A9                   JUMPF_abs              $A9AC
  $A9A4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9A7  5A                         LOADR_qimm   ; inline operand = 10
  $A9A8  C6                         UCMPLT
  $A9A9  D7 5A A9                   JUMPT_abs              $A95A
 >$A9AC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9AF  CF                         RETURN

; ============================================================
; sub $A9B0   (frame_off=-4, body @ $A9B5)
; ============================================================
  $A9B5  40                         LOADL_qimm   ; inline operand = 0
  $A9B6  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$A9B9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9BC  B3                         PUSHL
  $A9BD  E9 35 A9 02                CALL_abs_imm1          $A935 (draw_officer_select_page) {bytecode}, $02
  $A9C1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9C4  8D 19                      BYTE_PUSH_imm1         +25
  $A9C6  8D 12                      BYTE_PUSH_imm1         +18
  $A9C8  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A9CC  8E ED BD                   PUSH_imm2              $BDED (msg_select_whom)
  $A9CF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A9D3  61                         PUSH_qimm   ; inline operand = 1
  $A9D4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9D7  B3                         PUSHL
  $A9D8  62                         PUSH_qimm   ; inline operand = 2
  $A9D9  60                         PUSH_qimm   ; inline operand = 0
  $A9DA  66                         PUSH_qimm   ; inline operand = 6
  $A9DB  8D 12                      BYTE_PUSH_imm1         +18
  $A9DD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9E0  B3                         PUSHL
  $A9E1  8E F9 BD                   PUSH_imm2              $BDF9
  $A9E4  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A9E8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A9EB  8B FF                      BYTE_LOADR_imm1        -1
  $A9ED  C0                         CMPEQ
  $A9EE  D8 6D AA                   JUMPF_abs              $AA6D
  $A9F1  A0 0B 00                   BYTE_LOADL_far         $000B
  $A9F4  5A                         LOADR_qimm   ; inline operand = 10
  $A9F5  C7                         UCMPLE
  $A9F6  D8 FB A9                   JUMPF_abs              $A9FB
  $A9F9  40                         LOADL_qimm   ; inline operand = 0
  $A9FA  CF                         RETURN
 >$A9FB  60                         PUSH_qimm   ; inline operand = 0
  $A9FC  60                         PUSH_qimm   ; inline operand = 0
  $A9FD  62                         PUSH_qimm   ; inline operand = 2
  $A9FE  6B                         PUSH_qimm   ; inline operand = 11
  $A9FF  8D 19                      BYTE_PUSH_imm1         +25
  $AA01  8D 12                      BYTE_PUSH_imm1         +18
  $AA03  67                         PUSH_qimm   ; inline operand = 7
  $AA04  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AA08  8D 18                      BYTE_PUSH_imm1         +24
  $AA0A  8D 14                      BYTE_PUSH_imm1         +20
  $AA0C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AA10  8E FA BD                   PUSH_imm2              $BDFA (msg_next)
  $AA13  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AA17  8D 19                      BYTE_PUSH_imm1         +25
  $AA19  8D 14                      BYTE_PUSH_imm1         +20
  $AA1B  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AA1F  8E FF BD                   PUSH_imm2              $BDFF
  $AA22  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AA26  60                         PUSH_qimm   ; inline operand = 0
  $AA27  62                         PUSH_qimm   ; inline operand = 2
  $AA28  61                         PUSH_qimm   ; inline operand = 1
  $AA29  60                         PUSH_qimm   ; inline operand = 0
  $AA2A  8D 19                      BYTE_PUSH_imm1         +25
  $AA2C  8D 13                      BYTE_PUSH_imm1         +19
  $AA2E  62                         PUSH_qimm   ; inline operand = 2
  $AA2F  8E 08 BE                   PUSH_imm2              $BE08
  $AA32  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AA36  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AA39  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AA3C  51                         LOADR_qimm   ; inline operand = 1
  $AA3D  C0                         CMPEQ
  $AA3E  D8 6B AA                   JUMPF_abs              $AA6B
  $AA41  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA44  B3                         PUSHL
  $AA45  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AA48  7A                         ADD_qimm   ; inline operand = 10
  $AA49  B4                         POPR
  $AA4A  C6                         UCMPLT
  $AA4B  D8 57 AA                   JUMPF_abs              $AA57
  $AA4E  4A                         LOADL_qimm   ; inline operand = 10
  $AA4F  CD                         SWAP
  $AA50  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AA53  BB                         ADD
  $AA54  D6 58 AA                   JUMP_abs               $AA58
 >$AA57  40                         LOADL_qimm   ; inline operand = 0
 >$AA58  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AA5B  60                         PUSH_qimm   ; inline operand = 0
  $AA5C  60                         PUSH_qimm   ; inline operand = 0
  $AA5D  62                         PUSH_qimm   ; inline operand = 2
  $AA5E  6B                         PUSH_qimm   ; inline operand = 11
  $AA5F  8D 19                      BYTE_PUSH_imm1         +25
  $AA61  8D 12                      BYTE_PUSH_imm1         +18
  $AA63  67                         PUSH_qimm   ; inline operand = 7
  $AA64  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AA68  D6 B9 A9                   JUMP_abs               $A9B9
 >$AA6B  40                         LOADL_qimm   ; inline operand = 0
  $AA6C  CF                         RETURN
 >$AA6D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AA70  B3                         PUSHL
  $AA71  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AA74  B4                         POPR
  $AA75  BB                         ADD
  $AA76  D1                         DEC
  $AA77  D2                         LSHIFT1
  $AA78  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AA7B  BB                         ADD
  $AA7C  B0                         DEREF
  $AA7D  CF                         RETURN

; ============================================================
; sub $AA7E   (frame_off=-16, body @ $AA83)
; ============================================================
  $AA83  41                         LOADL_qimm   ; inline operand = 1
  $AA84  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $AA87  3C                         PUSH_quick   ; inline operand = 12
  $AA88  E9 5C A8 02                CALL_abs_imm1          $A85C (build_deploy_list) {bytecode}, $02
  $AA8C  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $AA8F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AA92  8B 12                      BYTE_LOADR_imm1        +18
  $AA94  C8                         UCMPGT
  $AA95  D8 9C AA                   JUMPF_abs              $AA9C
  $AA98  40                         LOADL_qimm   ; inline operand = 0
  $AA99  D6 9D AA                   JUMP_abs               $AA9D
 >$AA9C  41                         LOADL_qimm   ; inline operand = 1
 >$AA9D  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $AAA0  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AAA3  8B 12                      BYTE_LOADR_imm1        +18
  $AAA5  B8                         UDIV
  $AAA6  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $AAA9  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AAAC  D7 B7 AA                   JUMPT_abs              $AAB7
  $AAAF  8E 09 BE                   PUSH_imm2              $BE09
  $AAB2  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $AAB6  CF                         RETURN
 >$AAB7  A0 0D 00                   BYTE_LOADL_far         $000D
  $AABA  51                         LOADR_qimm   ; inline operand = 1
  $AABB  DA                         AND
  $AABC  D8 C3 AA                   JUMPF_abs              $AAC3
  $AABF  40                         LOADL_qimm   ; inline operand = 0
  $AAC0  D6 C4 AA                   JUMP_abs               $AAC4
 >$AAC3  41                         LOADL_qimm   ; inline operand = 1
 >$AAC4  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AAC7  40                         LOADL_qimm   ; inline operand = 0
  $AAC8  A2 F4 FF                   BYTE_STORE_far         $FFF4
 >$AACB  8E FD AB                   PUSH_imm2              $ABFD
  $AACE  8E E0 00                   PUSH_imm2              $00E0
  $AAD1  62                         PUSH_qimm   ; inline operand = 2
  $AAD2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AAD6  60                         PUSH_qimm   ; inline operand = 0
  $AAD7  8E 14 B0                   PUSH_imm2              $B014
  $AADA  8E EE 00                   PUSH_imm2              $00EE
  $AADD  62                         PUSH_qimm   ; inline operand = 2
  $AADE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AAE2  AC 21 A7                   CALL_abs               $A721 (draw_battle_cmd_window) {bytecode}
  $AAE5  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AAE8  B3                         PUSHL
  $AAE9  E9 B0 A9 02                CALL_abs_imm1          $A9B0 (select_officer_menu) {bytecode}, $02
  $AAED  2B                         STORE_quick   ; inline operand = 11
  $AAEE  8D 19                      BYTE_PUSH_imm1         +25
  $AAF0  6D                         PUSH_qimm   ; inline operand = 13
  $AAF1  63                         PUSH_qimm   ; inline operand = 3
  $AAF2  8D 11                      BYTE_PUSH_imm1         +17
  $AAF4  8E E8 BE                   PUSH_imm2              $BEE8
  $AAF7  8E F4 00                   PUSH_imm2              $00F4
  $AAFA  62                         PUSH_qimm   ; inline operand = 2
  $AAFB  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AAFF  61                         PUSH_qimm   ; inline operand = 1
  $AB00  8E 14 B0                   PUSH_imm2              $B014
  $AB03  8E EE 00                   PUSH_imm2              $00EE
  $AB06  62                         PUSH_qimm   ; inline operand = 2
  $AB07  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AB0B  0B                         LOADL_quick   ; inline operand = 11
  $AB0C  D7 10 AB                   JUMPT_abs              $AB10
  $AB0F  CF                         RETURN
 >$AB10  3B                         PUSH_quick   ; inline operand = 11
  $AB11  E9 EE A8 02                CALL_abs_imm1          $A8EE (is_recruitable) {bytecode}, $02
  $AB15  D7 1F AB                   JUMPT_abs              $AB1F
  $AB18  40                         LOADL_qimm   ; inline operand = 0
  $AB19  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $AB1C  D6 CB AA                   JUMP_abs               $AACB
 >$AB1F  8D 63                      BYTE_PUSH_imm1         +99
  $AB21  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AB24  D2                         LSHIFT1
  $AB25  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $AB28  BB                         ADD
  $AB29  B0                         DEREF
  $AB2A  B3                         PUSHL
  $AB2B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AB2F  28                         STORE_quick   ; inline operand = 8
  $AB30  8E AA A5                   PUSH_imm2              $A5AA
  $AB33  8E F4 00                   PUSH_imm2              $00F4
  $AB36  62                         PUSH_qimm   ; inline operand = 2
  $AB37  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB3B  38                         PUSH_quick   ; inline operand = 8
  $AB3C  60                         PUSH_qimm   ; inline operand = 0
  $AB3D  8E 1B BE                   PUSH_imm2              $BE1B (msg_offer_how_much_gold)
  $AB40  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $AB44  29                         STORE_quick   ; inline operand = 9
  $AB45  09                         LOADL_quick   ; inline operand = 9
  $AB46  8B FF                      BYTE_LOADR_imm1        -1
  $AB48  C0                         CMPEQ
  $AB49  D7 CB AA                   JUMPT_abs              $AACB
  $AB4C  8E 31 BE                   PUSH_imm2              $BE31
  $AB4F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AB53  8E 2C B0                   PUSH_imm2              $B02C
  $AB56  8E EE 00                   PUSH_imm2              $00EE
  $AB59  62                         PUSH_qimm   ; inline operand = 2
  $AB5A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB5E  D8 CB AA                   JUMPF_abs              $AACB
  $AB61  41                         LOADL_qimm   ; inline operand = 1
  $AB62  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $AB65  39                         PUSH_quick   ; inline operand = 9
  $AB66  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AB69  D2                         LSHIFT1
  $AB6A  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $AB6D  BB                         ADD
  $AB6E  B4                         POPR
  $AB6F  B3                         PUSHL
  $AB70  B0                         DEREF
  $AB71  BC                         SUB
  $AB72  B1                         POPSTORE
  $AB73  39                         PUSH_quick   ; inline operand = 9
  $AB74  3B                         PUSH_quick   ; inline operand = 11
  $AB75  E9 8D A8 04                CALL_abs_imm1          $A88D (recruit_attempt_result) {bytecode}, $04
  $AB79  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $AB7C  52                         LOADR_qimm   ; inline operand = 2
  $AB7D  C6                         UCMPLT
  $AB7E  D8 C0 AB                   JUMPF_abs              $ABC0
  $AB81  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $AB84  B3                         PUSHL
  $AB85  E9 CA A8 02                CALL_abs_imm1          $A8CA (draw_prompt_a8ca) {bytecode}, $02
  $AB89  3B                         PUSH_quick   ; inline operand = 11
  $AB8A  E9 E5 8D 02                CALL_abs_imm1          $8DE5 (unit_defect) {native}, $02
  $AB8E  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AB91  3B                         PUSH_quick   ; inline operand = 11
  $AB92  8E D2 AF                   PUSH_imm2              $AFD2
  $AB95  8E E9 00                   PUSH_imm2              $00E9
  $AB98  62                         PUSH_qimm   ; inline operand = 2
  $AB99  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AB9D  D8 A5 AB                   JUMPF_abs              $ABA5
  $ABA0  89 64                      BYTE_LOADL_imm1        +100
  $ABA2  D6 AD AB                   JUMP_abs               $ABAD
 >$ABA5  8D 14                      BYTE_PUSH_imm1         +20
  $ABA7  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $ABAB  8F 50                      BYTE_ADD_imm1          +80
 >$ABAD  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $ABB0  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $ABB3  B3                         PUSHL
  $ABB4  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $ABB7  77                         ADD_qimm   ; inline operand = 7
  $ABB8  D3                         BYTE_DEREF
  $ABB9  B3                         PUSHL
  $ABBA  3B                         PUSH_quick   ; inline operand = 11
  $ABBB  E9 85 8D 06                CALL_abs_imm1          $8D85 (set_unit_target_province) {native}, $06
  $ABBF  CF                         RETURN
 >$ABC0  8E AA A5                   PUSH_imm2              $A5AA
  $ABC3  8E F4 00                   PUSH_imm2              $00F4
  $ABC6  62                         PUSH_qimm   ; inline operand = 2
  $ABC7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ABCB  8E 33 BE                   PUSH_imm2              $BE33 (msg_failure)
  $ABCE  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ABD2  61                         PUSH_qimm   ; inline operand = 1
  $ABD3  3B                         PUSH_quick   ; inline operand = 11
  $ABD4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ABD8  B3                         PUSHL
  $ABD9  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ABDD  8E 3D BE                   PUSH_imm2              $BE3D (msg_remains_loyal)
  $ABE0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ABE4  61                         PUSH_qimm   ; inline operand = 1
  $ABE5  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $ABE9  CF                         RETURN

; ============================================================
; sub $ABEA   (frame_off=-3, body @ $ABEF)
; ============================================================
  $ABEF  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $ABF2  8E 2B A8                   PUSH_imm2              $A82B
  $ABF5  8E F4 00                   PUSH_imm2              $00F4
  $ABF8  62                         PUSH_qimm   ; inline operand = 2
  $ABF9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $ABFD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC00  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AC03  8E 12 AD                   PUSH_imm2              $AD12
  $AC06  8E EE 00                   PUSH_imm2              $00EE
  $AC09  62                         PUSH_qimm   ; inline operand = 2
  $AC0A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AC0E  D7 19 AC                   JUMPT_abs              $AC19
  $AC11  8E 4C BE                   PUSH_imm2              $BE4C
  $AC14  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $AC18  CF                         RETURN
 >$AC19  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC1C  51                         LOADR_qimm   ; inline operand = 1
  $AC1D  DA                         AND
  $AC1E  D8 27 AC                   JUMPF_abs              $AC27
  $AC21  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $AC24  D6 2A AC                   JUMP_abs               $AC2A
 >$AC27  A4 F9 7B                   LOADL_abs              $7BF9
 >$AC2A  85 FD                      STORE_near             $FD
  $AC2C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC2F  B3                         PUSHL
  $AC30  87 FD                      PUSH_near              $FD
  $AC32  E9 7E AA 04                CALL_abs_imm1          $AA7E (do_recruit_officer) {bytecode}, $04
  $AC36  CF                         RETURN

; ============================================================
; sub $AC37   (frame_off=-2, body @ $AC3C)
; ============================================================
  $AC3C  0C                         LOADL_quick   ; inline operand = 12
  $AC3D  72                         ADD_qimm   ; inline operand = 2
  $AC3E  D6 54 AC                   JUMP_abs               $AC54
 >$AC41  0B                         LOADL_quick   ; inline operand = 11
  $AC42  73                         ADD_qimm   ; inline operand = 3
  $AC43  D3                         BYTE_DEREF
  $AC44  5F                         LOADR_qimm   ; inline operand = 15
  $AC45  DA                         AND
  $AC46  D8 4D AC                   JUMPF_abs              $AC4D
  $AC49  40                         LOADL_qimm   ; inline operand = 0
  $AC4A  D6 4E AC                   JUMP_abs               $AC4E
 >$AC4D  41                         LOADL_qimm   ; inline operand = 1
 >$AC4E  D8 53 AC                   JUMPF_abs              $AC53
  $AC51  41                         LOADL_qimm   ; inline operand = 1
  $AC52  CF                         RETURN
 >$AC53  0B                         LOADL_quick   ; inline operand = 11
 >$AC54  B0                         DEREF
  $AC55  2B                         STORE_quick   ; inline operand = 11
  $AC56  0B                         LOADL_quick   ; inline operand = 11
  $AC57  D7 41 AC                   JUMPT_abs              $AC41
  $AC5A  40                         LOADL_qimm   ; inline operand = 0
  $AC5B  CF                         RETURN

; ============================================================
; sub $AC5C   (frame_off=-5, body @ $AC61)
; ============================================================
  $AC61  A0 0B 00                   BYTE_LOADL_far         $000B
  $AC64  D2                         LSHIFT1
  $AC65  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AC68  BB                         ADD
  $AC69  B0                         DEREF
  $AC6A  2B                         STORE_quick   ; inline operand = 11
  $AC6B  89 12                      BYTE_LOADL_imm1        +18
  $AC6D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AC70  A0 0B 00                   BYTE_LOADL_far         $000B
  $AC73  57                         LOADR_qimm   ; inline operand = 7
  $AC74  DA                         AND
  $AC75  D2                         LSHIFT1
  $AC76  76                         ADD_qimm   ; inline operand = 6
  $AC77  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AC7A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AC7D  B3                         PUSHL
  $AC7E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AC81  B3                         PUSHL
  $AC82  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AC86  8E 5A BE                   PUSH_imm2              $BE5A
  $AC89  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AC8D  0B                         LOADL_quick   ; inline operand = 11
  $AC8E  73                         ADD_qimm   ; inline operand = 3
  $AC8F  D3                         BYTE_DEREF
  $AC90  5F                         LOADR_qimm   ; inline operand = 15
  $AC91  DA                         AND
  $AC92  D8 99 AC                   JUMPF_abs              $AC99
  $AC95  40                         LOADL_qimm   ; inline operand = 0
  $AC96  D6 9A AC                   JUMP_abs               $AC9A
 >$AC99  41                         LOADL_qimm   ; inline operand = 1
 >$AC9A  D7 A4 AC                   JUMPT_abs              $ACA4
  $AC9D  8E 5E BE                   PUSH_imm2              $BE5E
  $ACA0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$ACA4  62                         PUSH_qimm   ; inline operand = 2
  $ACA5  3B                         PUSH_quick   ; inline operand = 11
  $ACA6  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACAA  B3                         PUSHL
  $ACAB  8E 62 BE                   PUSH_imm2              $BE62
  $ACAE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ACB2  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ACB5  D0                         INC
  $ACB6  B3                         PUSHL
  $ACB7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ACBA  D0                         INC
  $ACBB  B3                         PUSHL
  $ACBC  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ACC0  63                         PUSH_qimm   ; inline operand = 3
  $ACC1  3B                         PUSH_quick   ; inline operand = 11
  $ACC2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACC6  B3                         PUSHL
  $ACC7  8E 67 BE                   PUSH_imm2              $BE67
  $ACCA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ACCE  8D 1A                      BYTE_PUSH_imm1         +26
  $ACD0  E9 F3 C3 02                CALL_abs_imm1          $C3F3 (set_cursor_col_clamped) {bytecode}, $02
  $ACD4  0B                         LOADL_quick   ; inline operand = 11
  $ACD5  7C                         ADD_qimm   ; inline operand = 12
  $ACD6  B0                         DEREF
  $ACD7  8B 64                      BYTE_LOADR_imm1        +100
  $ACD9  B8                         UDIV
  $ACDA  B3                         PUSHL
  $ACDB  8E 6C BE                   PUSH_imm2              $BE6C
  $ACDE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ACE2  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACE5  D8 13 AD                   JUMPF_abs              $AD13
  $ACE8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ACEB  D0                         INC
  $ACEC  B3                         PUSHL
  $ACED  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ACF0  B3                         PUSHL
  $ACF1  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ACF5  64                         PUSH_qimm   ; inline operand = 4
  $ACF6  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $ACFA  A0 0B 00                   BYTE_LOADL_far         $000B
  $ACFD  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $AD00  BB                         ADD
  $AD01  D3                         BYTE_DEREF
  $AD02  D8 0B AD                   JUMPF_abs              $AD0B
  $AD05  8A 73 BE                   LOADL_imm2             $BE73
  $AD08  D6 0E AD                   JUMP_abs               $AD0E
 >$AD0B  8A 75 BE                   LOADL_imm2             $BE75
 >$AD0E  B3                         PUSHL
  $AD0F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AD13  8E 77 BE                   PUSH_imm2              $BE77
  $AD16  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AD1A  CF                         RETURN

; ============================================================
; sub $AD1B   (frame_off=-1, body @ $AD20)
; ============================================================
  $AD20  64                         PUSH_qimm   ; inline operand = 4
  $AD21  8D 12                      BYTE_PUSH_imm1         +18
  $AD23  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AD27  8E 7B BE                   PUSH_imm2              $BE7B (msg_name_soldr)
  $AD2A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AD2E  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD31  D1                         DEC
  $AD32  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$AD35  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD38  B3                         PUSHL
  $AD39  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD3C  B3                         PUSHL
  $AD3D  E9 5C AC 04                CALL_abs_imm1          $AC5C (draw_battle_officer_row) {bytecode}, $04
  $AD41  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD44  D0                         INC
  $AD45  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AD48  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD4B  D2                         LSHIFT1
  $AD4C  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AD4F  BB                         ADD
  $AD50  B0                         DEREF
  $AD51  D8 5C AD                   JUMPF_abs              $AD5C
  $AD54  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD57  57                         LOADR_qimm   ; inline operand = 7
  $AD58  DA                         AND
  $AD59  D7 35 AD                   JUMPT_abs              $AD35
 >$AD5C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD5F  CF                         RETURN

; ============================================================
; sub $AD60   (frame_off=-13, body @ $AD65)
; ============================================================
  $AD65  60                         PUSH_qimm   ; inline operand = 0
  $AD66  8E 14 B0                   PUSH_imm2              $B014
  $AD69  8E EE 00                   PUSH_imm2              $00EE
  $AD6C  62                         PUSH_qimm   ; inline operand = 2
  $AD6D  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AD71  AC 21 A7                   CALL_abs               $A721 (draw_battle_cmd_window) {bytecode}
  $AD74  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD77  58                         LOADR_qimm   ; inline operand = 8
  $AD78  C8                         UCMPGT
  $AD79  D8 80 AD                   JUMPF_abs              $AD80
  $AD7C  40                         LOADL_qimm   ; inline operand = 0
  $AD7D  D6 81 AD                   JUMP_abs               $AD81
 >$AD80  41                         LOADL_qimm   ; inline operand = 1
 >$AD81  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AD84  60                         PUSH_qimm   ; inline operand = 0
  $AD85  8E E9 00                   PUSH_imm2              $00E9
  $AD88  8E 26 79                   PUSH_imm2              $7926 (select_flags)
  $AD8B  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $AD8F  46                         LOADL_qimm   ; inline operand = 6
  $AD90  85 F3                      STORE_near             $F3
  $AD92  40                         LOADL_qimm   ; inline operand = 0
  $AD93  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AD96  61                         PUSH_qimm   ; inline operand = 1
  $AD97  61                         PUSH_qimm   ; inline operand = 1
  $AD98  E9 1B AD 04                CALL_abs_imm1          $AD1B (draw_battle_officer_page) {bytecode}, $04
  $AD9C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AD9F  41                         LOADL_qimm   ; inline operand = 1
  $ADA0  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$ADA3  60                         PUSH_qimm   ; inline operand = 0
  $ADA4  60                         PUSH_qimm   ; inline operand = 0
  $ADA5  62                         PUSH_qimm   ; inline operand = 2
  $ADA6  6A                         PUSH_qimm   ; inline operand = 10
  $ADA7  8D 17                      BYTE_PUSH_imm1         +23
  $ADA9  8D 13                      BYTE_PUSH_imm1         +19
  $ADAB  67                         PUSH_qimm   ; inline operand = 7
  $ADAC  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $ADB0  8D 17                      BYTE_PUSH_imm1         +23
  $ADB2  8D 13                      BYTE_PUSH_imm1         +19
  $ADB4  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADB8  8E 87 BE                   PUSH_imm2              $BE87
  $ADBB  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ADBF  3E                         PUSH_quick   ; inline operand = 14
  $ADC0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $ADC4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ADC7  57                         LOADR_qimm   ; inline operand = 7
  $ADC8  DA                         AND
  $ADC9  D7 D0 AD                   JUMPT_abs              $ADD0
  $ADCC  48                         LOADL_qimm   ; inline operand = 8
  $ADCD  D6 D5 AD                   JUMP_abs               $ADD5
 >$ADD0  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ADD3  57                         LOADR_qimm   ; inline operand = 7
  $ADD4  DA                         AND
 >$ADD5  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $ADD8  62                         PUSH_qimm   ; inline operand = 2
  $ADD9  66                         PUSH_qimm   ; inline operand = 6
  $ADDA  8D 11                      BYTE_PUSH_imm1         +17
  $ADDC  DE F3 FF                   LEAL_far               $FFF3
  $ADDF  B3                         PUSHL
  $ADE0  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $ADE3  B3                         PUSHL
  $ADE4  8E 3D B2                   PUSH_imm2              $B23D
  $ADE7  8E E0 00                   PUSH_imm2              $00E0
  $ADEA  62                         PUSH_qimm   ; inline operand = 2
  $ADEB  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $ADEF  85 F7                      STORE_near             $F7
  $ADF1  81 F7                      LOADL_near             $F7
  $ADF3  D9 01 00 FF FF FC AD DC AE SWITCH_noncontig       count=1   ; .table 1 (key,target) + default (noncontiguous); SWITCH 65535=>$ADFC default=>$AEDC
 >$ADFC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ADFF  51                         LOADR_qimm   ; inline operand = 1
  $AE00  C0                         CMPEQ
  $AE01  D8 08 AE                   JUMPF_abs              $AE08
  $AE04  43                         LOADL_qimm   ; inline operand = 3
  $AE05  D6 73 AE                   JUMP_abs               $AE73
 >$AE08  60                         PUSH_qimm   ; inline operand = 0
  $AE09  60                         PUSH_qimm   ; inline operand = 0
  $AE0A  62                         PUSH_qimm   ; inline operand = 2
  $AE0B  6A                         PUSH_qimm   ; inline operand = 10
  $AE0C  8D 17                      BYTE_PUSH_imm1         +23
  $AE0E  8D 13                      BYTE_PUSH_imm1         +19
  $AE10  67                         PUSH_qimm   ; inline operand = 7
  $AE11  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AE15  8D 18                      BYTE_PUSH_imm1         +24
  $AE17  8D 13                      BYTE_PUSH_imm1         +19
  $AE19  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AE1D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE20  58                         LOADR_qimm   ; inline operand = 8
  $AE21  C7                         UCMPLE
  $AE22  D8 43 AE                   JUMPF_abs              $AE43
  $AE25  61                         PUSH_qimm   ; inline operand = 1
  $AE26  61                         PUSH_qimm   ; inline operand = 1
  $AE27  60                         PUSH_qimm   ; inline operand = 0
  $AE28  66                         PUSH_qimm   ; inline operand = 6
  $AE29  8D 18                      BYTE_PUSH_imm1         +24
  $AE2B  8D 12                      BYTE_PUSH_imm1         +18
  $AE2D  62                         PUSH_qimm   ; inline operand = 2
  $AE2E  8E 8B BE                   PUSH_imm2              $BE8B (msg_next_end)
  $AE31  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AE35  D0                         INC
  $AE36  85 F5                      STORE_near             $F5
  $AE38  81 F5                      LOADL_near             $F5
  $AE3A  52                         LOADR_qimm   ; inline operand = 2
  $AE3B  C0                         CMPEQ
  $AE3C  D8 75 AE                   JUMPF_abs              $AE75
  $AE3F  41                         LOADL_qimm   ; inline operand = 1
  $AE40  D6 73 AE                   JUMP_abs               $AE73
 >$AE43  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE46  B3                         PUSHL
  $AE47  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE4A  B4                         POPR
  $AE4B  C0                         CMPEQ
  $AE4C  D8 63 AE                   JUMPF_abs              $AE63
  $AE4F  61                         PUSH_qimm   ; inline operand = 1
  $AE50  61                         PUSH_qimm   ; inline operand = 1
  $AE51  60                         PUSH_qimm   ; inline operand = 0
  $AE52  66                         PUSH_qimm   ; inline operand = 6
  $AE53  8D 18                      BYTE_PUSH_imm1         +24
  $AE55  8D 12                      BYTE_PUSH_imm1         +18
  $AE57  62                         PUSH_qimm   ; inline operand = 2
  $AE58  8E 95 BE                   PUSH_imm2              $BE95
  $AE5B  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $AE5F  D0                         INC
  $AE60  D6 73 AE                   JUMP_abs               $AE73
 >$AE63  61                         PUSH_qimm   ; inline operand = 1
  $AE64  61                         PUSH_qimm   ; inline operand = 1
  $AE65  60                         PUSH_qimm   ; inline operand = 0
  $AE66  64                         PUSH_qimm   ; inline operand = 4
  $AE67  8D 18                      BYTE_PUSH_imm1         +24
  $AE69  8D 12                      BYTE_PUSH_imm1         +18
  $AE6B  63                         PUSH_qimm   ; inline operand = 3
  $AE6C  8E 9F BE                   PUSH_imm2              $BE9F (msg_nxt_lst_ed)
  $AE6F  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
 >$AE73  85 F5                      STORE_near             $F5
 >$AE75  81 F5                      LOADL_near             $F5
  $AE77  D9 03 00 01 00 88 AE 02 00 AB AE 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$AE88 2=>$AEAB 3=>$AEC7 default=>$ADA3
 >$AE88  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE8B  D0                         INC
 >$AE8C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AE8F  60                         PUSH_qimm   ; inline operand = 0
  $AE90  60                         PUSH_qimm   ; inline operand = 0
  $AE91  8D 10                      BYTE_PUSH_imm1         +16
  $AE93  6B                         PUSH_qimm   ; inline operand = 11
  $AE94  66                         PUSH_qimm   ; inline operand = 6
  $AE95  8D 12                      BYTE_PUSH_imm1         +18
  $AE97  67                         PUSH_qimm   ; inline operand = 7
  $AE98  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AE9C  61                         PUSH_qimm   ; inline operand = 1
  $AE9D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AEA0  B3                         PUSHL
  $AEA1  E9 1B AD 04                CALL_abs_imm1          $AD1B (draw_battle_officer_page) {bytecode}, $04
  $AEA5  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AEA8  D6 A3 AD                   JUMP_abs               $ADA3
 >$AEAB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEAE  57                         LOADR_qimm   ; inline operand = 7
  $AEAF  DA                         AND
  $AEB0  D7 B7 AE                   JUMPT_abs              $AEB7
  $AEB3  48                         LOADL_qimm   ; inline operand = 8
  $AEB4  D6 BC AE                   JUMP_abs               $AEBC
 >$AEB7  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEBA  57                         LOADR_qimm   ; inline operand = 7
  $AEBB  DA                         AND
 >$AEBC  B3                         PUSHL
  $AEBD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEC0  B4                         POPR
  $AEC1  BC                         SUB
  $AEC2  8F F9                      BYTE_ADD_imm1          -7
  $AEC4  D6 8C AE                   JUMP_abs               $AE8C
 >$AEC7  8D 19                      BYTE_PUSH_imm1         +25
  $AEC9  6D                         PUSH_qimm   ; inline operand = 13
  $AECA  63                         PUSH_qimm   ; inline operand = 3
  $AECB  8D 11                      BYTE_PUSH_imm1         +17
  $AECD  8E E8 BE                   PUSH_imm2              $BEE8
  $AED0  8E F4 00                   PUSH_imm2              $00F4
  $AED3  62                         PUSH_qimm   ; inline operand = 2
  $AED4  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AED8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AEDB  CF                         RETURN
 >$AEDC  81 F7                      LOADL_near             $F7
  $AEDE  D1                         DEC
  $AEDF  85 F7                      STORE_near             $F7
  $AEE1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AEE4  83 F7                      LOADR_near             $F7
  $AEE6  BB                         ADD
  $AEE7  D1                         DEC
  $AEE8  D2                         LSHIFT1
  $AEE9  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AEEC  BB                         ADD
  $AEED  B0                         DEREF
  $AEEE  2B                         STORE_quick   ; inline operand = 11
  $AEEF  0B                         LOADL_quick   ; inline operand = 11
  $AEF0  73                         ADD_qimm   ; inline operand = 3
  $AEF1  D3                         BYTE_DEREF
  $AEF2  5F                         LOADR_qimm   ; inline operand = 15
  $AEF3  DA                         AND
  $AEF4  D8 FB AE                   JUMPF_abs              $AEFB
  $AEF7  40                         LOADL_qimm   ; inline operand = 0
  $AEF8  D6 FC AE                   JUMP_abs               $AEFC
 >$AEFB  41                         LOADL_qimm   ; inline operand = 1
 >$AEFC  D8 A3 AD                   JUMPF_abs              $ADA3
  $AEFF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF02  83 F7                      LOADR_near             $F7
  $AF04  BB                         ADD
  $AF05  8C 25 79                   LOADR_imm2             $7925 (roster_cursor)
  $AF08  BB                         ADD
  $AF09  D3                         BYTE_DEREF
  $AF0A  D8 23 AF                   JUMPF_abs              $AF23
  $AF0D  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF10  D1                         DEC
  $AF11  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AF14  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF17  83 F7                      LOADR_near             $F7
  $AF19  BB                         ADD
  $AF1A  8C 25 79                   LOADR_imm2             $7925 (roster_cursor)
  $AF1D  BB                         ADD
  $AF1E  B3                         PUSHL
  $AF1F  40                         LOADL_qimm   ; inline operand = 0
  $AF20  D6 42 AF                   JUMP_abs               $AF42
 >$AF23  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF26  B3                         PUSHL
  $AF27  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF2A  B4                         POPR
  $AF2B  C0                         CMPEQ
  $AF2C  D7 A3 AD                   JUMPT_abs              $ADA3
  $AF2F  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF32  D0                         INC
  $AF33  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AF36  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF39  83 F7                      LOADR_near             $F7
  $AF3B  BB                         ADD
  $AF3C  8C 25 79                   LOADR_imm2             $7925 (roster_cursor)
  $AF3F  BB                         ADD
  $AF40  B3                         PUSHL
  $AF41  41                         LOADL_qimm   ; inline operand = 1
 >$AF42  D4                         BYTE_POPSTORE
  $AF43  61                         PUSH_qimm   ; inline operand = 1
  $AF44  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AF47  83 F7                      LOADR_near             $F7
  $AF49  BB                         ADD
  $AF4A  D1                         DEC
  $AF4B  B3                         PUSHL
  $AF4C  E9 5C AC 04                CALL_abs_imm1          $AC5C (draw_battle_officer_row) {bytecode}, $04
  $AF50  D6 A3 AD                   JUMP_abs               $ADA3

; ============================================================
; sub $AF53   (frame_off=+0, body @ $AF58)
; ============================================================
  $AF58  A0 0B 00                   BYTE_LOADL_far         $000B
  $AF5B  D7 64 AF                   JUMPT_abs              $AF64
  $AF5E  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $AF61  D6 67 AF                   JUMP_abs               $AF67
 >$AF64  A5 0F 7D                   BYTE_LOADL_abs         $7D0F (deploy_cursor)
 >$AF67  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $AF6A  A0 0B 00                   BYTE_LOADL_far         $000B
  $AF6D  D7 76 AF                   JUMPT_abs              $AF76
  $AF70  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $AF73  D6 79 AF                   JUMP_abs               $AF79
 >$AF76  A5 10 7D                   BYTE_LOADL_abs         $7D10 (deploy_state)
 >$AF79  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $AF7C  CF                         RETURN

; ============================================================
; sub $AF7D   (frame_off=-11, body @ $AF82)
; ============================================================
  $AF82  40                         LOADL_qimm   ; inline operand = 0
  $AF83  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AF86  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $AF89  29                         STORE_quick   ; inline operand = 9
  $AF8A  60                         PUSH_qimm   ; inline operand = 0
  $AF8B  09                         LOADL_quick   ; inline operand = 9
  $AF8C  74                         ADD_qimm   ; inline operand = 4
  $AF8D  B0                         DEREF
  $AF8E  B3                         PUSHL
  $AF8F  8E F5 A7                   PUSH_imm2              $A7F5
  $AF92  8E F4 00                   PUSH_imm2              $00F4
  $AF95  62                         PUSH_qimm   ; inline operand = 2
  $AF96  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF9A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF9D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFA0  5A                         LOADR_qimm   ; inline operand = 10
  $AFA1  C6                         UCMPLT
  $AFA2  D8 E4 B0                   JUMPF_abs              $B0E4
  $AFA5  09                         LOADL_quick   ; inline operand = 9
  $AFA6  72                         ADD_qimm   ; inline operand = 2
  $AFA7  B0                         DEREF
  $AFA8  B3                         PUSHL
  $AFA9  E9 89 8F 02                CALL_abs_imm1          $8F89 (list_has_undeployed) {native}, $02
  $AFAD  D8 E4 B0                   JUMPF_abs              $B0E4
  $AFB0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFB3  B3                         PUSHL
  $AFB4  4A                         LOADL_qimm   ; inline operand = 10
  $AFB5  B4                         POPR
  $AFB6  BC                         SUB
  $AFB7  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$AFBA  8E AA BE                   PUSH_imm2              $BEAA
  $AFBD  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AFC0  B3                         PUSHL
  $AFC1  61                         PUSH_qimm   ; inline operand = 1
  $AFC2  09                         LOADL_quick   ; inline operand = 9
  $AFC3  72                         ADD_qimm   ; inline operand = 2
  $AFC4  B0                         DEREF
  $AFC5  B3                         PUSHL
  $AFC6  8E 75 BB                   PUSH_imm2              $BB75
  $AFC9  8E E0 00                   PUSH_imm2              $00E0
  $AFCC  62                         PUSH_qimm   ; inline operand = 2
  $AFCD  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AFD1  B3                         PUSHL
  $AFD2  E9 60 AD 06                CALL_abs_imm1          $AD60 (select_deploy_officers) {bytecode}, $06
  $AFD6  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AFD9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AFDC  D7 E0 AF                   JUMPT_abs              $AFE0
  $AFDF  CF                         RETURN
 >$AFE0  8E AA A5                   PUSH_imm2              $A5AA
  $AFE3  8E F4 00                   PUSH_imm2              $00F4
  $AFE6  62                         PUSH_qimm   ; inline operand = 2
  $AFE7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AFEB  8E 2C B0                   PUSH_imm2              $B02C
  $AFEE  8E EE 00                   PUSH_imm2              $00EE
  $AFF1  62                         PUSH_qimm   ; inline operand = 2
  $AFF2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AFF6  D8 BA AF                   JUMPF_abs              $AFBA
  $AFF9  60                         PUSH_qimm   ; inline operand = 0
  $AFFA  09                         LOADL_quick   ; inline operand = 9
  $AFFB  72                         ADD_qimm   ; inline operand = 2
  $AFFC  B0                         DEREF
  $AFFD  B3                         PUSHL
  $AFFE  8E 5D BE                   PUSH_imm2              $BE5D
  $B001  8E F4 00                   PUSH_imm2              $00F4
  $B004  62                         PUSH_qimm   ; inline operand = 2
  $B005  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B009  60                         PUSH_qimm   ; inline operand = 0
  $B00A  E9 53 AF 02                CALL_abs_imm1          $AF53 (set_deploy_cursor) {bytecode}, $02
  $B00E  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $B011  28                         STORE_quick   ; inline operand = 8
  $B012  40                         LOADL_qimm   ; inline operand = 0
  $B013  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B016  40                         LOADL_qimm   ; inline operand = 0
  $B017  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B01A  D6 C5 B0                   JUMP_abs               $B0C5
 >$B01D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B020  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B023  BB                         ADD
  $B024  D3                         BYTE_DEREF
  $B025  D8 BB B0                   JUMPF_abs              $B0BB
  $B028  08                         LOADL_quick   ; inline operand = 8
  $B029  B0                         DEREF
  $B02A  B3                         PUSHL
  $B02B  E9 9F A7 02                CALL_abs_imm1          $A79F (draw_officer_prompt) {bytecode}, $02
  $B02F  09                         LOADL_quick   ; inline operand = 9
  $B030  72                         ADD_qimm   ; inline operand = 2
  $B031  B0                         DEREF
  $B032  B3                         PUSHL
  $B033  08                         LOADL_quick   ; inline operand = 8
  $B034  B0                         DEREF
  $B035  B3                         PUSHL
  $B036  8E BF BB                   PUSH_imm2              $BBBF
  $B039  8E E9 00                   PUSH_imm2              $00E9
  $B03C  62                         PUSH_qimm   ; inline operand = 2
  $B03D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B041  D8 C5 B0                   JUMPF_abs              $B0C5
  $B044  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B047  B0                         DEREF
  $B048  D7 5A B0                   JUMPT_abs              $B05A
  $B04B  08                         LOADL_quick   ; inline operand = 8
  $B04C  B0                         DEREF
  $B04D  B3                         PUSHL
  $B04E  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B052  D7 5A B0                   JUMPT_abs              $B05A
  $B055  08                         LOADL_quick   ; inline operand = 8
  $B056  B0                         DEREF
  $B057  A8 2E 7D                   STORE_abs              $7D2E (menu_state)
 >$B05A  08                         LOADL_quick   ; inline operand = 8
  $B05B  B0                         DEREF
  $B05C  B3                         PUSHL
  $B05D  09                         LOADL_quick   ; inline operand = 9
  $B05E  72                         ADD_qimm   ; inline operand = 2
  $B05F  B0                         DEREF
  $B060  B3                         PUSHL
  $B061  8E 1D B9                   PUSH_imm2              $B91D
  $B064  8E E9 00                   PUSH_imm2              $00E9
  $B067  62                         PUSH_qimm   ; inline operand = 2
  $B068  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B06C  08                         LOADL_quick   ; inline operand = 8
  $B06D  B0                         DEREF
  $B06E  B3                         PUSHL
  $B06F  09                         LOADL_quick   ; inline operand = 9
  $B070  74                         ADD_qimm   ; inline operand = 4
  $B071  B0                         DEREF
  $B072  B3                         PUSHL
  $B073  E9 BE A7 04                CALL_abs_imm1          $A7BE (link_unit_to_battle) {bytecode}, $04
  $B077  60                         PUSH_qimm   ; inline operand = 0
  $B078  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B07B  B3                         PUSHL
  $B07C  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B07F  B3                         PUSHL
  $B080  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $B084  08                         LOADL_quick   ; inline operand = 8
  $B085  B0                         DEREF
  $B086  B3                         PUSHL
  $B087  8E B2 AD                   PUSH_imm2              $ADB2
  $B08A  8E EE 00                   PUSH_imm2              $00EE
  $B08D  62                         PUSH_qimm   ; inline operand = 2
  $B08E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B092  61                         PUSH_qimm   ; inline operand = 1
  $B093  08                         LOADL_quick   ; inline operand = 8
  $B094  B0                         DEREF
  $B095  72                         ADD_qimm   ; inline operand = 2
  $B096  B4                         POPR
  $B097  B3                         PUSHL
  $B098  D3                         BYTE_DEREF
  $B099  DB                         OR
  $B09A  D4                         BYTE_POPSTORE
  $B09B  08                         LOADL_quick   ; inline operand = 8
  $B09C  B0                         DEREF
  $B09D  B3                         PUSHL
  $B09E  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B0A2  D8 B4 B0                   JUMPF_abs              $B0B4
  $B0A5  08                         LOADL_quick   ; inline operand = 8
  $B0A6  B0                         DEREF
  $B0A7  B0                         DEREF
  $B0A8  B3                         PUSHL
  $B0A9  8E B2 AD                   PUSH_imm2              $ADB2
  $B0AC  8E EE 00                   PUSH_imm2              $00EE
  $B0AF  62                         PUSH_qimm   ; inline operand = 2
  $B0B0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B0B4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B0B7  D0                         INC
  $B0B8  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B0BB  08                         LOADL_quick   ; inline operand = 8
  $B0BC  72                         ADD_qimm   ; inline operand = 2
  $B0BD  28                         STORE_quick   ; inline operand = 8
  $B0BE  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B0C1  D0                         INC
  $B0C2  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$B0C5  08                         LOADL_quick   ; inline operand = 8
  $B0C6  B0                         DEREF
  $B0C7  D7 1D B0                   JUMPT_abs              $B01D
  $B0CA  8E FD AB                   PUSH_imm2              $ABFD
  $B0CD  8E E0 00                   PUSH_imm2              $00E0
  $B0D0  62                         PUSH_qimm   ; inline operand = 2
  $B0D1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B0D5  09                         LOADL_quick   ; inline operand = 9
  $B0D6  72                         ADD_qimm   ; inline operand = 2
  $B0D7  B0                         DEREF
  $B0D8  B3                         PUSHL
  $B0D9  8E F5 BD                   PUSH_imm2              $BDF5
  $B0DC  8E F4 00                   PUSH_imm2              $00F4
  $B0DF  62                         PUSH_qimm   ; inline operand = 2
  $B0E0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B0E4  CF                         RETURN

; ============================================================
; sub $B0E5   (frame_off=-2, body @ $B0EA)
; ============================================================
  $B0EA  8E AA A5                   PUSH_imm2              $A5AA
  $B0ED  8E F4 00                   PUSH_imm2              $00F4
  $B0F0  62                         PUSH_qimm   ; inline operand = 2
  $B0F1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B0F5  60                         PUSH_qimm   ; inline operand = 0
  $B0F6  61                         PUSH_qimm   ; inline operand = 1
  $B0F7  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B0FB  8E B7 BE                   PUSH_imm2              $BEB7 (msg_1_re_inforce_2_switch)
  $B0FE  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$B102  61                         PUSH_qimm   ; inline operand = 1
  $B103  62                         PUSH_qimm   ; inline operand = 2
  $B104  62                         PUSH_qimm   ; inline operand = 2
  $B105  60                         PUSH_qimm   ; inline operand = 0
  $B106  60                         PUSH_qimm   ; inline operand = 0
  $B107  60                         PUSH_qimm   ; inline operand = 0
  $B108  62                         PUSH_qimm   ; inline operand = 2
  $B109  8E EA BE                   PUSH_imm2              $BEEA
  $B10C  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $B110  2B                         STORE_quick   ; inline operand = 11
  $B111  0B                         LOADL_quick   ; inline operand = 11
  $B112  D9 03 00 FF FF 23 B1 01 00 24 B1 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 65535=>$B123 1=>$B124 2=>$B146 default=>$B102
 >$B123  CF                         RETURN
 >$B124  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B127  8E 2B A8                   PUSH_imm2              $A82B
  $B12A  8E F4 00                   PUSH_imm2              $00F4
  $B12D  62                         PUSH_qimm   ; inline operand = 2
  $B12E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B132  51                         LOADR_qimm   ; inline operand = 1
  $B133  C0                         CMPEQ
  $B134  D8 45 B1                   JUMPF_abs              $B145
  $B137  8E FD AB                   PUSH_imm2              $ABFD
  $B13A  8E E0 00                   PUSH_imm2              $00E0
  $B13D  62                         PUSH_qimm   ; inline operand = 2
  $B13E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B142  AC 7D AF                   CALL_abs               $AF7D (deploy_units) {bytecode}
 >$B145  CF                         RETURN
 >$B146  AC EA AB                   CALL_abs               $ABEA (cmd_recruit) {bytecode}
  $B149  D6 45 B1                   JUMP_abs               $B145

; ============================================================
; sub $B14C   (frame_off=+0, body @ $B151)
; ============================================================
  $B151  CF                         RETURN

; ============================================================
; sub $B152   (frame_off=-6, body @ $B157)
; ============================================================
  $B157  A0 11 00                   BYTE_LOADL_far         $0011
  $B15A  D8 44 B2                   JUMPF_abs              $B244
  $B15D  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B160  B3                         PUSHL
  $B161  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B164  5D                         LOADR_qimm   ; inline operand = 13
  $B165  B5                         MULT
  $B166  B4                         POPR
  $B167  BB                         ADD
  $B168  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B16B  BB                         ADD
  $B16C  D3                         BYTE_DEREF
  $B16D  5F                         LOADR_qimm   ; inline operand = 15
  $B16E  DA                         AND
  $B16F  D7 A9 B1                   JUMPT_abs              $B1A9
  $B172  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B175  B3                         PUSHL
  $B176  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B179  5D                         LOADR_qimm   ; inline operand = 13
  $B17A  B5                         MULT
  $B17B  B4                         POPR
  $B17C  BB                         ADD
  $B17D  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B180  BB                         ADD
  $B181  D3                         BYTE_DEREF
  $B182  8B 20                      BYTE_LOADR_imm1        +32
  $B184  DA                         AND
  $B185  D7 A9 B1                   JUMPT_abs              $B1A9
  $B188  A0 0B 00                   BYTE_LOADL_far         $000B
  $B18B  B3                         PUSHL
  $B18C  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B18F  B3                         PUSHL
  $B190  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B193  B3                         PUSHL
  $B194  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $B198  0D                         LOADL_quick   ; inline operand = 13
  $B199  8F 12                      BYTE_ADD_imm1          +18
  $B19B  B3                         PUSHL
  $B19C  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B19F  B3                         PUSHL
  $B1A0  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B1A3  54                         LOADR_qimm   ; inline operand = 4
  $B1A4  BD                         LSHIFT
  $B1A5  B4                         POPR
  $B1A6  DB                         OR
  $B1A7  D4                         BYTE_POPSTORE
  $B1A8  CF                         RETURN
 >$B1A9  40                         LOADL_qimm   ; inline operand = 0
  $B1AA  D6 39 B2                   JUMP_abs               $B239
 >$B1AD  66                         PUSH_qimm   ; inline operand = 6
  $B1AE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B1B2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B1B5  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B1B8  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B1BB  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B1BE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B1C1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B1C4  B3                         PUSHL
  $B1C5  DE FA FF                   LEAL_far               $FFFA
  $B1C8  B3                         PUSHL
  $B1C9  DE FB FF                   LEAL_far               $FFFB
  $B1CC  B3                         PUSHL
  $B1CD  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B1D1  D8 35 B2                   JUMPF_abs              $B235
  $B1D4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B1D7  B3                         PUSHL
  $B1D8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B1DB  5D                         LOADR_qimm   ; inline operand = 13
  $B1DC  B5                         MULT
  $B1DD  B4                         POPR
  $B1DE  BB                         ADD
  $B1DF  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B1E2  BB                         ADD
  $B1E3  D3                         BYTE_DEREF
  $B1E4  5F                         LOADR_qimm   ; inline operand = 15
  $B1E5  DA                         AND
  $B1E6  D7 35 B2                   JUMPT_abs              $B235
  $B1E9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B1EC  B3                         PUSHL
  $B1ED  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B1F0  5D                         LOADR_qimm   ; inline operand = 13
  $B1F1  B5                         MULT
  $B1F2  B4                         POPR
  $B1F3  BB                         ADD
  $B1F4  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B1F7  BB                         ADD
  $B1F8  D3                         BYTE_DEREF
  $B1F9  53                         LOADR_qimm   ; inline operand = 3
  $B1FA  C0                         CMPEQ
  $B1FB  D7 35 B2                   JUMPT_abs              $B235
  $B1FE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B201  B3                         PUSHL
  $B202  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B205  5D                         LOADR_qimm   ; inline operand = 13
  $B206  B5                         MULT
  $B207  B4                         POPR
  $B208  BB                         ADD
  $B209  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B20C  BB                         ADD
  $B20D  D3                         BYTE_DEREF
  $B20E  8B 20                      BYTE_LOADR_imm1        +32
  $B210  DA                         AND
  $B211  D7 35 B2                   JUMPT_abs              $B235
  $B214  A0 0B 00                   BYTE_LOADL_far         $000B
  $B217  B3                         PUSHL
  $B218  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B21B  B3                         PUSHL
  $B21C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B21F  B3                         PUSHL
  $B220  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $B224  0D                         LOADL_quick   ; inline operand = 13
  $B225  8F 12                      BYTE_ADD_imm1          +18
  $B227  B3                         PUSHL
  $B228  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B22B  B3                         PUSHL
  $B22C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B22F  54                         LOADR_qimm   ; inline operand = 4
  $B230  BD                         LSHIFT
  $B231  B4                         POPR
  $B232  DB                         OR
  $B233  D4                         BYTE_POPSTORE
  $B234  CF                         RETURN
 >$B235  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B238  D0                         INC
 >$B239  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B23C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B23F  56                         LOADR_qimm   ; inline operand = 6
  $B240  C6                         UCMPLT
  $B241  D7 AD B1                   JUMPT_abs              $B1AD
 >$B244  A0 0F 00                   BYTE_LOADL_far         $000F
  $B247  B3                         PUSHL
  $B248  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B24C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B24F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B252  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $B255  BB                         ADD
  $B256  D3                         BYTE_DEREF
  $B257  8C FF 00                   LOADR_imm2             $00FF
  $B25A  C1                         CMPNE
  $B25B  D8 44 B2                   JUMPF_abs              $B244
  $B25E  A0 0B 00                   BYTE_LOADL_far         $000B
  $B261  B3                         PUSHL
  $B262  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B265  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $B268  BB                         ADD
  $B269  D3                         BYTE_DEREF
  $B26A  5F                         LOADR_qimm   ; inline operand = 15
  $B26B  DA                         AND
  $B26C  B3                         PUSHL
  $B26D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B270  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $B273  BB                         ADD
  $B274  D3                         BYTE_DEREF
  $B275  54                         LOADR_qimm   ; inline operand = 4
  $B276  BE                         URSHIFT
  $B277  B3                         PUSHL
  $B278  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $B27C  0D                         LOADL_quick   ; inline operand = 13
  $B27D  8F 12                      BYTE_ADD_imm1          +18
  $B27F  B3                         PUSHL
  $B280  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B283  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $B286  BB                         ADD
  $B287  D3                         BYTE_DEREF
  $B288  D4                         BYTE_POPSTORE
  $B289  8D 64                      BYTE_PUSH_imm1         +100
  $B28B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B28F  8B 32                      BYTE_LOADR_imm1        +50
  $B291  C6                         UCMPLT
  $B292  D8 99 B2                   JUMPF_abs              $B299
  $B295  41                         LOADL_qimm   ; inline operand = 1
  $B296  D6 9A B2                   JUMP_abs               $B29A
 >$B299  40                         LOADL_qimm   ; inline operand = 0
 >$B29A  D8 A7 B2                   JUMPF_abs              $B2A7
  $B29D  8E 80 00                   PUSH_imm2              $0080
  $B2A0  0D                         LOADL_quick   ; inline operand = 13
  $B2A1  72                         ADD_qimm   ; inline operand = 2
  $B2A2  B4                         POPR
  $B2A3  B3                         PUSHL
  $B2A4  D3                         BYTE_DEREF
  $B2A5  DB                         OR
  $B2A6  D4                         BYTE_POPSTORE
 >$B2A7  CF                         RETURN

; ============================================================
; sub $B2AC   (frame_off=+0, body @ $B2B1)
; ============================================================
  $B2B1  8D 7F                      BYTE_PUSH_imm1         +127
  $B2B3  0D                         LOADL_quick   ; inline operand = 13
  $B2B4  72                         ADD_qimm   ; inline operand = 2
  $B2B5  B4                         POPR
  $B2B6  B3                         PUSHL
  $B2B7  D3                         BYTE_DEREF
  $B2B8  DA                         AND
  $B2B9  D4                         BYTE_POPSTORE
  $B2BA  60                         PUSH_qimm   ; inline operand = 0
  $B2BB  A0 0F 00                   BYTE_LOADL_far         $000F
  $B2BE  B3                         PUSHL
  $B2BF  3D                         PUSH_quick   ; inline operand = 13
  $B2C0  A0 0B 00                   BYTE_LOADL_far         $000B
  $B2C3  B3                         PUSHL
  $B2C4  E9 52 B1 08                CALL_abs_imm1          $B152 (place_unit_on_grid) {bytecode}, $08
  $B2C8  3D                         PUSH_quick   ; inline operand = 13
  $B2C9  8E B2 AD                   PUSH_imm2              $ADB2
  $B2CC  8E EE 00                   PUSH_imm2              $00EE
  $B2CF  62                         PUSH_qimm   ; inline operand = 2
  $B2D0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B2D4  61                         PUSH_qimm   ; inline operand = 1
  $B2D5  0D                         LOADL_quick   ; inline operand = 13
  $B2D6  72                         ADD_qimm   ; inline operand = 2
  $B2D7  B4                         POPR
  $B2D8  B3                         PUSHL
  $B2D9  D3                         BYTE_DEREF
  $B2DA  DB                         OR
  $B2DB  D4                         BYTE_POPSTORE
  $B2DC  CF                         RETURN

; ============================================================
; sub $B2DD   (frame_off=-4, body @ $B2E2)
; ============================================================
  $B2E2  A5 0F 7D                   BYTE_LOADL_abs         $7D0F (deploy_cursor)
  $B2E5  A9 11 7D                   BYTE_STORE_abs         $7D11 (melee_target_col)
  $B2E8  A5 10 7D                   BYTE_LOADL_abs         $7D10 (deploy_state)
  $B2EB  A9 12 7D                   BYTE_STORE_abs         $7D12 (melee_target_row)
  $B2EE  60                         PUSH_qimm   ; inline operand = 0
  $B2EF  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B2F2  B3                         PUSHL
  $B2F3  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B2F6  B3                         PUSHL
  $B2F7  8E C3 AB                   PUSH_imm2              $ABC3
  $B2FA  8E F3 00                   PUSH_imm2              $00F3
  $B2FD  62                         PUSH_qimm   ; inline operand = 2
  $B2FE  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B302  D6 2E B3                   JUMP_abs               $B32E
 >$B305  0D                         LOADL_quick   ; inline operand = 13
  $B306  8F 12                      BYTE_ADD_imm1          +18
  $B308  B3                         PUSHL
  $B309  8A FF 00                   LOADL_imm2             $00FF
  $B30C  D4                         BYTE_POPSTORE
  $B30D  0D                         LOADL_quick   ; inline operand = 13
  $B30E  8F 11                      BYTE_ADD_imm1          +17
  $B310  B3                         PUSHL
  $B311  40                         LOADL_qimm   ; inline operand = 0
  $B312  D4                         BYTE_POPSTORE
  $B313  3E                         PUSH_quick   ; inline operand = 14
  $B314  E9 EB 98 02                CALL_abs_imm1          $98EB {native}, $02
  $B318  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B31B  D8 32 B3                   JUMPF_abs              $B332
  $B31E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B321  B3                         PUSHL
  $B322  3D                         PUSH_quick   ; inline operand = 13
  $B323  A0 0B 00                   BYTE_LOADL_far         $000B
  $B326  B3                         PUSHL
  $B327  E9 AC B2 06                CALL_abs_imm1          $B2AC (place_and_mark_unit) {bytecode}, $06
  $B32B  0D                         LOADL_quick   ; inline operand = 13
  $B32C  B0                         DEREF
  $B32D  2D                         STORE_quick   ; inline operand = 13
 >$B32E  0D                         LOADL_quick   ; inline operand = 13
  $B32F  D7 05 B3                   JUMPT_abs              $B305
 >$B332  CF                         RETURN

; ============================================================
; sub $B333   (frame_off=+0, body @ $B338)
; ============================================================
  $B338  8E AA A5                   PUSH_imm2              $A5AA
  $B33B  8E F4 00                   PUSH_imm2              $00F4
  $B33E  62                         PUSH_qimm   ; inline operand = 2
  $B33F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B343  61                         PUSH_qimm   ; inline operand = 1
  $B344  3C                         PUSH_quick   ; inline operand = 12
  $B345  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B349  B3                         PUSHL
  $B34A  8E EC BE                   PUSH_imm2              $BEEC
  $B34D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B351  8E F1 BE                   PUSH_imm2              $BEF1 (msg_position_where_bef1)
  $B354  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B358  CF                         RETURN

; ============================================================
; sub $B359   (frame_off=-3, body @ $B35E)
; ============================================================
  $B35E  0C                         LOADL_quick   ; inline operand = 12
  $B35F  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B362  BC                         SUB
  $B363  8B 19                      BYTE_LOADR_imm1        +25
  $B365  B8                         UDIV
  $B366  D0                         INC
  $B367  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B36A  40                         LOADL_qimm   ; inline operand = 0
  $B36B  D6 AB B3                   JUMP_abs               $B3AB
 >$B36E  40                         LOADL_qimm   ; inline operand = 0
  $B36F  D6 9C B3                   JUMP_abs               $B39C
 >$B372  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B375  B3                         PUSHL
  $B376  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B379  B3                         PUSHL
  $B37A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B37D  5D                         LOADR_qimm   ; inline operand = 13
  $B37E  B5                         MULT
  $B37F  B4                         POPR
  $B380  BB                         ADD
  $B381  8C 90 7E                   LOADR_imm2             $7E90
  $B384  BB                         ADD
  $B385  D3                         BYTE_DEREF
  $B386  B4                         POPR
  $B387  C0                         CMPEQ
  $B388  D8 98 B3                   JUMPF_abs              $B398
  $B38B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B38E  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $B391  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B394  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $B397  CF                         RETURN
 >$B398  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B39B  D0                         INC
 >$B39C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B39F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B3A2  5D                         LOADR_qimm   ; inline operand = 13
  $B3A3  C6                         UCMPLT
  $B3A4  D7 72 B3                   JUMPT_abs              $B372
  $B3A7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B3AA  D0                         INC
 >$B3AB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B3AE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B3B1  5C                         LOADR_qimm   ; inline operand = 12
  $B3B2  C6                         UCMPLT
  $B3B3  D7 6E B3                   JUMPT_abs              $B36E
  $B3B6  CF                         RETURN

; ============================================================
; sub $B3B7   (frame_off=-4, body @ $B3BC)
; ============================================================
  $B3BC  3F                         PUSH_quick   ; inline operand = 15
  $B3BD  E9 59 B3 02                CALL_abs_imm1          $B359 (find_province_home_cell) {bytecode}, $02
  $B3C1  0C                         LOADL_quick   ; inline operand = 12
  $B3C2  2B                         STORE_quick   ; inline operand = 11
  $B3C3  A0 0F 00                   BYTE_LOADL_far         $000F
  $B3C6  D8 CE B3                   JUMPF_abs              $B3CE
  $B3C9  3B                         PUSH_quick   ; inline operand = 11
  $B3CA  E9 33 B3 02                CALL_abs_imm1          $B333 (draw_deploy_msg) {bytecode}, $02
 >$B3CE  40                         LOADL_qimm   ; inline operand = 0
  $B3CF  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B3D2  D6 4E B4                   JUMP_abs               $B44E
 >$B3D5  0B                         LOADL_quick   ; inline operand = 11
  $B3D6  8F 11                      BYTE_ADD_imm1          +17
  $B3D8  B3                         PUSHL
  $B3D9  40                         LOADL_qimm   ; inline operand = 0
  $B3DA  D4                         BYTE_POPSTORE
  $B3DB  0B                         LOADL_quick   ; inline operand = 11
  $B3DC  8F 12                      BYTE_ADD_imm1          +18
  $B3DE  B3                         PUSHL
  $B3DF  8A FF 00                   LOADL_imm2             $00FF
  $B3E2  D4                         BYTE_POPSTORE
  $B3E3  A0 0F 00                   BYTE_LOADL_far         $000F
  $B3E6  B3                         PUSHL
  $B3E7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B3EA  B4                         POPR
  $B3EB  C0                         CMPEQ
  $B3EC  D8 F0 B3                   JUMPF_abs              $B3F0
  $B3EF  CF                         RETURN
 >$B3F0  3F                         PUSH_quick   ; inline operand = 15
  $B3F1  3B                         PUSH_quick   ; inline operand = 11
  $B3F2  8E BF BB                   PUSH_imm2              $BBBF
  $B3F5  8E E9 00                   PUSH_imm2              $00E9
  $B3F8  62                         PUSH_qimm   ; inline operand = 2
  $B3F9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B3FD  D8 4E B4                   JUMPF_abs              $B44E
  $B400  8E FD AB                   PUSH_imm2              $ABFD
  $B403  8E E0 00                   PUSH_imm2              $00E0
  $B406  62                         PUSH_qimm   ; inline operand = 2
  $B407  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B40B  A0 0D 00                   BYTE_LOADL_far         $000D
  $B40E  B3                         PUSHL
  $B40F  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B412  B3                         PUSHL
  $B413  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B416  B3                         PUSHL
  $B417  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $B41B  3B                         PUSH_quick   ; inline operand = 11
  $B41C  8E B2 AD                   PUSH_imm2              $ADB2
  $B41F  8E EE 00                   PUSH_imm2              $00EE
  $B422  62                         PUSH_qimm   ; inline operand = 2
  $B423  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B427  61                         PUSH_qimm   ; inline operand = 1
  $B428  0B                         LOADL_quick   ; inline operand = 11
  $B429  72                         ADD_qimm   ; inline operand = 2
  $B42A  B4                         POPR
  $B42B  B3                         PUSHL
  $B42C  D3                         BYTE_DEREF
  $B42D  DB                         OR
  $B42E  D4                         BYTE_POPSTORE
  $B42F  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B432  D0                         INC
  $B433  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B436  0B                         LOADL_quick   ; inline operand = 11
  $B437  B0                         DEREF
  $B438  2B                         STORE_quick   ; inline operand = 11
  $B439  0B                         LOADL_quick   ; inline operand = 11
  $B43A  D8 4E B4                   JUMPF_abs              $B44E
  $B43D  A0 0F 00                   BYTE_LOADL_far         $000F
  $B440  B3                         PUSHL
  $B441  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B444  B4                         POPR
  $B445  C1                         CMPNE
  $B446  D8 4E B4                   JUMPF_abs              $B44E
  $B449  3B                         PUSH_quick   ; inline operand = 11
  $B44A  E9 33 B3 02                CALL_abs_imm1          $B333 (draw_deploy_msg) {bytecode}, $02
 >$B44E  0B                         LOADL_quick   ; inline operand = 11
  $B44F  D7 D5 B3                   JUMPT_abs              $B3D5
  $B452  CF                         RETURN

; ============================================================
; sub $B453   (frame_off=+0, body @ $B458)
; ============================================================
  $B458  A0 0D 00                   BYTE_LOADL_far         $000D
  $B45B  51                         LOADR_qimm   ; inline operand = 1
  $B45C  DA                         AND
  $B45D  D7 AA B4                   JUMPT_abs              $B4AA
  $B460  3C                         PUSH_quick   ; inline operand = 12
  $B461  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B465  D8 AA B4                   JUMPF_abs              $B4AA
  $B468  A0 0D 00                   BYTE_LOADL_far         $000D
  $B46B  59                         LOADR_qimm   ; inline operand = 9
  $B46C  B5                         MULT
  $B46D  8C FD 7B                   LOADR_imm2             $7BFD (ai_recruit_flag)
  $B470  BB                         ADD
  $B471  D3                         BYTE_DEREF
  $B472  D7 AA B4                   JUMPT_abs              $B4AA
  $B475  0C                         LOADL_quick   ; inline operand = 12
  $B476  A6 5D 7C                   LOADR_abs              $7C5D (captured_commander)
  $B479  C1                         CMPNE
  $B47A  D8 AA B4                   JUMPF_abs              $B4AA
  $B47D  A0 13 00                   BYTE_LOADL_far         $0013
  $B480  B3                         PUSHL
  $B481  3F                         PUSH_quick   ; inline operand = 15
  $B482  8E 5D BE                   PUSH_imm2              $BE5D
  $B485  8E F4 00                   PUSH_imm2              $00F4
  $B488  62                         PUSH_qimm   ; inline operand = 2
  $B489  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B48D  3F                         PUSH_quick   ; inline operand = 15
  $B48E  A0 0F 00                   BYTE_LOADL_far         $000F
  $B491  B3                         PUSHL
  $B492  A0 0D 00                   BYTE_LOADL_far         $000D
  $B495  B3                         PUSHL
  $B496  3C                         PUSH_quick   ; inline operand = 12
  $B497  E9 B7 B3 08                CALL_abs_imm1          $B3B7 (deploy_unit_group) {bytecode}, $08
  $B49B  3F                         PUSH_quick   ; inline operand = 15
  $B49C  8E F5 BD                   PUSH_imm2              $BDF5
  $B49F  8E F4 00                   PUSH_imm2              $00F4
  $B4A2  62                         PUSH_qimm   ; inline operand = 2
  $B4A3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B4A7  D6 B4 B4                   JUMP_abs               $B4B4
 >$B4AA  3F                         PUSH_quick   ; inline operand = 15
  $B4AB  3C                         PUSH_quick   ; inline operand = 12
  $B4AC  A0 0D 00                   BYTE_LOADL_far         $000D
  $B4AF  B3                         PUSHL
  $B4B0  E9 DD B2 06                CALL_abs_imm1          $B2DD (place_units_loop) {bytecode}, $06
 >$B4B4  CF                         RETURN

; ============================================================
; sub $B4B5   (frame_off=-4, body @ $B4BA)
; ============================================================
  $B4BA  0D                         LOADL_quick   ; inline operand = 13
  $B4BB  D8 C9 B4                   JUMPF_abs              $B4C9
  $B4BE  0D                         LOADL_quick   ; inline operand = 13
  $B4BF  8F 12                      BYTE_ADD_imm1          +18
  $B4C1  D3                         BYTE_DEREF
  $B4C2  8C FF 00                   LOADR_imm2             $00FF
  $B4C5  C0                         CMPEQ
  $B4C6  D8 CA B4                   JUMPF_abs              $B4CA
 >$B4C9  CF                         RETURN
 >$B4CA  0C                         LOADL_quick   ; inline operand = 12
  $B4CB  74                         ADD_qimm   ; inline operand = 4
  $B4CC  B0                         DEREF
  $B4CD  D7 DD B4                   JUMPT_abs              $B4DD
  $B4D0  0C                         LOADL_quick   ; inline operand = 12
  $B4D1  74                         ADD_qimm   ; inline operand = 4
  $B4D2  B3                         PUSHL
  $B4D3  0D                         LOADL_quick   ; inline operand = 13
  $B4D4  B1                         POPSTORE
  $B4D5  0D                         LOADL_quick   ; inline operand = 13
  $B4D6  B0                         DEREF
  $B4D7  2A                         STORE_quick   ; inline operand = 10
  $B4D8  3D                         PUSH_quick   ; inline operand = 13
  $B4D9  40                         LOADL_qimm   ; inline operand = 0
  $B4DA  D6 F1 B4                   JUMP_abs               $B4F1
 >$B4DD  3D                         PUSH_quick   ; inline operand = 13
  $B4DE  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B4E2  D8 00 B5                   JUMPF_abs              $B500
  $B4E5  0D                         LOADL_quick   ; inline operand = 13
  $B4E6  B0                         DEREF
  $B4E7  2A                         STORE_quick   ; inline operand = 10
  $B4E8  3D                         PUSH_quick   ; inline operand = 13
  $B4E9  0C                         LOADL_quick   ; inline operand = 12
  $B4EA  74                         ADD_qimm   ; inline operand = 4
  $B4EB  B0                         DEREF
  $B4EC  B1                         POPSTORE
  $B4ED  0C                         LOADL_quick   ; inline operand = 12
  $B4EE  74                         ADD_qimm   ; inline operand = 4
  $B4EF  B3                         PUSHL
  $B4F0  0D                         LOADL_quick   ; inline operand = 13
 >$B4F1  B1                         POPSTORE
  $B4F2  A0 0F 00                   BYTE_LOADL_far         $000F
  $B4F5  51                         LOADR_qimm   ; inline operand = 1
  $B4F6  BE                         URSHIFT
  $B4F7  D2                         LSHIFT1
  $B4F8  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B4FB  BB                         ADD
  $B4FC  B3                         PUSHL
  $B4FD  0A                         LOADL_quick   ; inline operand = 10
  $B4FE  2D                         STORE_quick   ; inline operand = 13
  $B4FF  B1                         POPSTORE
 >$B500  0C                         LOADL_quick   ; inline operand = 12
  $B501  74                         ADD_qimm   ; inline operand = 4
  $B502  B0                         DEREF
  $B503  B3                         PUSHL
  $B504  8E 89 BA                   PUSH_imm2              $BA89
  $B507  8E E0 00                   PUSH_imm2              $00E0
  $B50A  62                         PUSH_qimm   ; inline operand = 2
  $B50B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B50F  2B                         STORE_quick   ; inline operand = 11
  $B510  D6 39 B5                   JUMP_abs               $B539
 >$B513  0D                         LOADL_quick   ; inline operand = 13
  $B514  8F 12                      BYTE_ADD_imm1          +18
  $B516  D3                         BYTE_DEREF
  $B517  8C FF 00                   LOADR_imm2             $00FF
  $B51A  C0                         CMPEQ
  $B51B  D8 1F B5                   JUMPF_abs              $B51F
  $B51E  CF                         RETURN
 >$B51F  0D                         LOADL_quick   ; inline operand = 13
  $B520  B0                         DEREF
  $B521  2A                         STORE_quick   ; inline operand = 10
  $B522  A0 0F 00                   BYTE_LOADL_far         $000F
  $B525  51                         LOADR_qimm   ; inline operand = 1
  $B526  BE                         URSHIFT
  $B527  D2                         LSHIFT1
  $B528  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B52B  BB                         ADD
  $B52C  B3                         PUSHL
  $B52D  0A                         LOADL_quick   ; inline operand = 10
  $B52E  B1                         POPSTORE
  $B52F  3B                         PUSH_quick   ; inline operand = 11
  $B530  0D                         LOADL_quick   ; inline operand = 13
  $B531  B1                         POPSTORE
  $B532  3D                         PUSH_quick   ; inline operand = 13
  $B533  40                         LOADL_qimm   ; inline operand = 0
  $B534  B1                         POPSTORE
  $B535  0D                         LOADL_quick   ; inline operand = 13
  $B536  2B                         STORE_quick   ; inline operand = 11
  $B537  0A                         LOADL_quick   ; inline operand = 10
  $B538  2D                         STORE_quick   ; inline operand = 13
 >$B539  0D                         LOADL_quick   ; inline operand = 13
  $B53A  D7 13 B5                   JUMPT_abs              $B513
  $B53D  CF                         RETURN

; ============================================================
; sub $B53E   (frame_off=-4, body @ $B543)
; ============================================================
  $B543  0D                         LOADL_quick   ; inline operand = 13
  $B544  8F 12                      BYTE_ADD_imm1          +18
  $B546  D3                         BYTE_DEREF
  $B547  8C FF 00                   LOADR_imm2             $00FF
  $B54A  C0                         CMPEQ
  $B54B  D8 4F B5                   JUMPF_abs              $B54F
  $B54E  CF                         RETURN
 >$B54F  0C                         LOADL_quick   ; inline operand = 12
  $B550  74                         ADD_qimm   ; inline operand = 4
  $B551  B0                         DEREF
  $B552  D7 62 B5                   JUMPT_abs              $B562
  $B555  0C                         LOADL_quick   ; inline operand = 12
  $B556  74                         ADD_qimm   ; inline operand = 4
  $B557  B3                         PUSHL
  $B558  0D                         LOADL_quick   ; inline operand = 13
  $B559  B1                         POPSTORE
  $B55A  0D                         LOADL_quick   ; inline operand = 13
  $B55B  B0                         DEREF
  $B55C  2A                         STORE_quick   ; inline operand = 10
  $B55D  3D                         PUSH_quick   ; inline operand = 13
  $B55E  40                         LOADL_qimm   ; inline operand = 0
  $B55F  D6 76 B5                   JUMP_abs               $B576
 >$B562  3D                         PUSH_quick   ; inline operand = 13
  $B563  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B567  D8 8D B5                   JUMPF_abs              $B58D
  $B56A  0D                         LOADL_quick   ; inline operand = 13
  $B56B  B0                         DEREF
  $B56C  2A                         STORE_quick   ; inline operand = 10
  $B56D  3D                         PUSH_quick   ; inline operand = 13
  $B56E  0C                         LOADL_quick   ; inline operand = 12
  $B56F  74                         ADD_qimm   ; inline operand = 4
  $B570  B0                         DEREF
  $B571  B1                         POPSTORE
  $B572  0C                         LOADL_quick   ; inline operand = 12
  $B573  74                         ADD_qimm   ; inline operand = 4
  $B574  B3                         PUSHL
  $B575  0D                         LOADL_quick   ; inline operand = 13
 >$B576  B1                         POPSTORE
  $B577  A0 11 00                   BYTE_LOADL_far         $0011
  $B57A  D2                         LSHIFT1
  $B57B  B3                         PUSHL
  $B57C  A0 0F 00                   BYTE_LOADL_far         $000F
  $B57F  51                         LOADR_qimm   ; inline operand = 1
  $B580  BE                         URSHIFT
  $B581  5C                         LOADR_qimm   ; inline operand = 12
  $B582  B5                         MULT
  $B583  B4                         POPR
  $B584  BB                         ADD
  $B585  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $B588  BB                         ADD
  $B589  B3                         PUSHL
  $B58A  0A                         LOADL_quick   ; inline operand = 10
  $B58B  2D                         STORE_quick   ; inline operand = 13
  $B58C  B1                         POPSTORE
 >$B58D  0C                         LOADL_quick   ; inline operand = 12
  $B58E  74                         ADD_qimm   ; inline operand = 4
  $B58F  B0                         DEREF
  $B590  B3                         PUSHL
  $B591  8E 89 BA                   PUSH_imm2              $BA89
  $B594  8E E0 00                   PUSH_imm2              $00E0
  $B597  62                         PUSH_qimm   ; inline operand = 2
  $B598  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B59C  2B                         STORE_quick   ; inline operand = 11
  $B59D  D6 CE B5                   JUMP_abs               $B5CE
 >$B5A0  0D                         LOADL_quick   ; inline operand = 13
  $B5A1  8F 12                      BYTE_ADD_imm1          +18
  $B5A3  D3                         BYTE_DEREF
  $B5A4  8C FF 00                   LOADR_imm2             $00FF
  $B5A7  C0                         CMPEQ
  $B5A8  D8 AC B5                   JUMPF_abs              $B5AC
  $B5AB  CF                         RETURN
 >$B5AC  0D                         LOADL_quick   ; inline operand = 13
  $B5AD  B0                         DEREF
  $B5AE  2A                         STORE_quick   ; inline operand = 10
  $B5AF  A0 11 00                   BYTE_LOADL_far         $0011
  $B5B2  D2                         LSHIFT1
  $B5B3  B3                         PUSHL
  $B5B4  A0 0F 00                   BYTE_LOADL_far         $000F
  $B5B7  51                         LOADR_qimm   ; inline operand = 1
  $B5B8  BE                         URSHIFT
  $B5B9  5C                         LOADR_qimm   ; inline operand = 12
  $B5BA  B5                         MULT
  $B5BB  B4                         POPR
  $B5BC  BB                         ADD
  $B5BD  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $B5C0  BB                         ADD
  $B5C1  B3                         PUSHL
  $B5C2  0A                         LOADL_quick   ; inline operand = 10
  $B5C3  B1                         POPSTORE
  $B5C4  3B                         PUSH_quick   ; inline operand = 11
  $B5C5  0D                         LOADL_quick   ; inline operand = 13
  $B5C6  B1                         POPSTORE
  $B5C7  3D                         PUSH_quick   ; inline operand = 13
  $B5C8  40                         LOADL_qimm   ; inline operand = 0
  $B5C9  B1                         POPSTORE
  $B5CA  0D                         LOADL_quick   ; inline operand = 13
  $B5CB  2B                         STORE_quick   ; inline operand = 11
  $B5CC  0A                         LOADL_quick   ; inline operand = 10
  $B5CD  2D                         STORE_quick   ; inline operand = 13
 >$B5CE  0D                         LOADL_quick   ; inline operand = 13
  $B5CF  D7 A0 B5                   JUMPT_abs              $B5A0
  $B5D2  A0 11 00                   BYTE_LOADL_far         $0011
  $B5D5  D2                         LSHIFT1
  $B5D6  B3                         PUSHL
  $B5D7  A0 0F 00                   BYTE_LOADL_far         $000F
  $B5DA  51                         LOADR_qimm   ; inline operand = 1
  $B5DB  BE                         URSHIFT
  $B5DC  5C                         LOADR_qimm   ; inline operand = 12
  $B5DD  B5                         MULT
  $B5DE  B4                         POPR
  $B5DF  BB                         ADD
  $B5E0  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $B5E3  BB                         ADD
  $B5E4  B0                         DEREF
  $B5E5  D7 FD B5                   JUMPT_abs              $B5FD
  $B5E8  A0 11 00                   BYTE_LOADL_far         $0011
  $B5EB  D2                         LSHIFT1
  $B5EC  B3                         PUSHL
  $B5ED  A0 0F 00                   BYTE_LOADL_far         $000F
  $B5F0  51                         LOADR_qimm   ; inline operand = 1
  $B5F1  BE                         URSHIFT
  $B5F2  5C                         LOADR_qimm   ; inline operand = 12
  $B5F3  B5                         MULT
  $B5F4  B4                         POPR
  $B5F5  BB                         ADD
  $B5F6  8C 2D 7C                   LOADR_imm2             $7C2D (grid_cell_array)
  $B5F9  BB                         ADD
  $B5FA  B3                         PUSHL
  $B5FB  40                         LOADL_qimm   ; inline operand = 0
  $B5FC  B1                         POPSTORE
 >$B5FD  CF                         RETURN

; ============================================================
; sub $B5FE   (frame_off=+0, body @ $B603)
; ============================================================
  $B603  8E D7 A3                   PUSH_imm2              $A3D7
  $B606  8E F4 00                   PUSH_imm2              $00F4
  $B609  62                         PUSH_qimm   ; inline operand = 2
  $B60A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B60E  CF                         RETURN

; ============================================================
; sub $B60F   (frame_off=-12, body @ $B614)
; ============================================================
  $B614  40                         LOADL_qimm   ; inline operand = 0
  $B615  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B618  A0 0B 00                   BYTE_LOADL_far         $000B
  $B61B  59                         LOADR_qimm   ; inline operand = 9
  $B61C  B5                         MULT
  $B61D  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B620  BB                         ADD
  $B621  2A                         STORE_quick   ; inline operand = 10
  $B622  8A 19 7C                   LOADL_imm2             $7C19 (battle_troop_counts)
  $B625  85 F5                      STORE_near             $F5
  $B627  8E 2A B3                   PUSH_imm2              $B32A
  $B62A  8E F0 00                   PUSH_imm2              $00F0
  $B62D  62                         PUSH_qimm   ; inline operand = 2
  $B62E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B632  40                         LOADL_qimm   ; inline operand = 0
  $B633  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B636  40                         LOADL_qimm   ; inline operand = 0
  $B637  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B63A  D6 1A B7                   JUMP_abs               $B71A
 >$B63D  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B640  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $B643  BB                         ADD
  $B644  D3                         BYTE_DEREF
  $B645  D2                         LSHIFT1
  $B646  B3                         PUSHL
  $B647  A0 0B 00                   BYTE_LOADL_far         $000B
  $B64A  51                         LOADR_qimm   ; inline operand = 1
  $B64B  BE                         URSHIFT
  $B64C  5C                         LOADR_qimm   ; inline operand = 12
  $B64D  B5                         MULT
  $B64E  B4                         POPR
  $B64F  BB                         ADD
  $B650  83 F5                      LOADR_near             $F5
  $B652  BB                         ADD
  $B653  8F 14                      BYTE_ADD_imm1          +20
  $B655  B0                         DEREF
  $B656  85 F7                      STORE_near             $F7
  $B658  81 F7                      LOADL_near             $F7
  $B65A  D8 13 B7                   JUMPF_abs              $B713
  $B65D  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B660  D7 92 B6                   JUMPT_abs              $B692
  $B663  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $B666  51                         LOADR_qimm   ; inline operand = 1
  $B667  C0                         CMPEQ
  $B668  D8 92 B6                   JUMPF_abs              $B692
  $B66B  8E AA A5                   PUSH_imm2              $A5AA
  $B66E  8E F4 00                   PUSH_imm2              $00F4
  $B671  62                         PUSH_qimm   ; inline operand = 2
  $B672  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B676  8E 01 BF                   PUSH_imm2              $BF01 (msg_reinforce_ments_have_arrived_w)
  $B679  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B67D  AC FE B5                   CALL_abs               $B5FE (close_battle_subwindow) {bytecode}
  $B680  8E FD AB                   PUSH_imm2              $ABFD
  $B683  8E E0 00                   PUSH_imm2              $00E0
  $B686  62                         PUSH_qimm   ; inline operand = 2
  $B687  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B68B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B68E  D0                         INC
  $B68F  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B692  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B695  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $B698  BB                         ADD
  $B699  D3                         BYTE_DEREF
  $B69A  D2                         LSHIFT1
  $B69B  B3                         PUSHL
  $B69C  A0 0B 00                   BYTE_LOADL_far         $000B
  $B69F  51                         LOADR_qimm   ; inline operand = 1
  $B6A0  BE                         URSHIFT
  $B6A1  5C                         LOADR_qimm   ; inline operand = 12
  $B6A2  B5                         MULT
  $B6A3  B4                         POPR
  $B6A4  BB                         ADD
  $B6A5  83 F5                      LOADR_near             $F5
  $B6A7  BB                         ADD
  $B6A8  8F 2C                      BYTE_ADD_imm1          +44
  $B6AA  B0                         DEREF
  $B6AB  2B                         STORE_quick   ; inline operand = 11
  $B6AC  87 F7                      PUSH_near              $F7
  $B6AE  E9 EB 98 02                CALL_abs_imm1          $98EB {native}, $02
  $B6B2  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B6B5  A0 0B 00                   BYTE_LOADL_far         $000B
  $B6B8  D7 BF B6                   JUMPT_abs              $B6BF
  $B6BB  40                         LOADL_qimm   ; inline operand = 0
  $B6BC  D6 C0 B6                   JUMP_abs               $B6C0
 >$B6BF  41                         LOADL_qimm   ; inline operand = 1
 >$B6C0  B3                         PUSHL
  $B6C1  87 F7                      PUSH_near              $F7
  $B6C3  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B6C6  B3                         PUSHL
  $B6C7  A0 0B 00                   BYTE_LOADL_far         $000B
  $B6CA  B3                         PUSHL
  $B6CB  3B                         PUSH_quick   ; inline operand = 11
  $B6CC  E9 53 B4 0A                CALL_abs_imm1          $B453 (deploy_or_place_unit) {bytecode}, $0A
  $B6D0  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B6D3  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $B6D6  BB                         ADD
  $B6D7  D3                         BYTE_DEREF
  $B6D8  B3                         PUSHL
  $B6D9  A0 0B 00                   BYTE_LOADL_far         $000B
  $B6DC  B3                         PUSHL
  $B6DD  3B                         PUSH_quick   ; inline operand = 11
  $B6DE  3A                         PUSH_quick   ; inline operand = 10
  $B6DF  E9 3E B5 08                CALL_abs_imm1          $B53E (relink_cell_unit) {bytecode}, $08
  $B6E3  3B                         PUSH_quick   ; inline operand = 11
  $B6E4  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B6E8  D8 0F B7                   JUMPF_abs              $B70F
  $B6EB  0B                         LOADL_quick   ; inline operand = 11
  $B6EC  8F 12                      BYTE_ADD_imm1          +18
  $B6EE  D3                         BYTE_DEREF
  $B6EF  8C FF 00                   LOADR_imm2             $00FF
  $B6F2  C1                         CMPNE
  $B6F3  D8 0F B7                   JUMPF_abs              $B70F
  $B6F6  8E FD AB                   PUSH_imm2              $ABFD
  $B6F9  8E E0 00                   PUSH_imm2              $00E0
  $B6FC  62                         PUSH_qimm   ; inline operand = 2
  $B6FD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B701  0B                         LOADL_quick   ; inline operand = 11
  $B702  B0                         DEREF
  $B703  B3                         PUSHL
  $B704  8E B2 AD                   PUSH_imm2              $ADB2
  $B707  8E EE 00                   PUSH_imm2              $00EE
  $B70A  62                         PUSH_qimm   ; inline operand = 2
  $B70B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B70F  41                         LOADL_qimm   ; inline operand = 1
  $B710  A2 F4 FF                   BYTE_STORE_far         $FFF4
 >$B713  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B716  D0                         INC
  $B717  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$B71A  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B71D  56                         LOADR_qimm   ; inline operand = 6
  $B71E  C6                         UCMPLT
  $B71F  D7 3D B6                   JUMPT_abs              $B63D
  $B722  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B725  CF                         RETURN

; ============================================================
; sub $B726   (frame_off=-9, body @ $B72B)
; ============================================================
  $B72B  A0 0B 00                   BYTE_LOADL_far         $000B
  $B72E  59                         LOADR_qimm   ; inline operand = 9
  $B72F  B5                         MULT
  $B730  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B733  BB                         ADD
  $B734  2B                         STORE_quick   ; inline operand = 11
  $B735  0B                         LOADL_quick   ; inline operand = 11
  $B736  72                         ADD_qimm   ; inline operand = 2
  $B737  B0                         DEREF
  $B738  B3                         PUSHL
  $B739  E9 EB 98 02                CALL_abs_imm1          $98EB {native}, $02
  $B73D  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B740  A4 5D 7C                   LOADL_abs              $7C5D (captured_commander)
  $B743  28                         STORE_quick   ; inline operand = 8
  $B744  A0 0D 00                   BYTE_LOADL_far         $000D
  $B747  B3                         PUSHL
  $B748  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $B74B  B4                         POPR
  $B74C  C9                         UCMPGE
  $B74D  D8 2D B8                   JUMPF_abs              $B82D
  $B750  A0 0B 00                   BYTE_LOADL_far         $000B
  $B753  51                         LOADR_qimm   ; inline operand = 1
  $B754  C0                         CMPEQ
  $B755  D8 D0 B7                   JUMPF_abs              $B7D0
  $B758  08                         LOADL_quick   ; inline operand = 8
  $B759  D8 D0 B7                   JUMPF_abs              $B7D0
  $B75C  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B75F  D8 D0 B7                   JUMPF_abs              $B7D0
  $B762  8E AA A5                   PUSH_imm2              $A5AA
  $B765  8E F4 00                   PUSH_imm2              $00F4
  $B768  62                         PUSH_qimm   ; inline operand = 2
  $B769  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B76D  0E                         LOADL_quick   ; inline operand = 14
  $B76E  D7 85 B7                   JUMPT_abs              $B785
  $B771  61                         PUSH_qimm   ; inline operand = 1
  $B772  38                         PUSH_quick   ; inline operand = 8
  $B773  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B777  B3                         PUSHL
  $B778  8E 21 BF                   PUSH_imm2              $BF21
  $B77B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B77F  8E 25 BF                   PUSH_imm2              $BF25
  $B782  D6 96 B7                   JUMP_abs               $B796
 >$B785  61                         PUSH_qimm   ; inline operand = 1
  $B786  38                         PUSH_quick   ; inline operand = 8
  $B787  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B78B  B3                         PUSHL
  $B78C  8E 46 BF                   PUSH_imm2              $BF46
  $B78F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B793  8E 4A BF                   PUSH_imm2              $BF4A
 >$B796  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B79A  AC FE B5                   CALL_abs               $B5FE (close_battle_subwindow) {bytecode}
  $B79D  8E FD AB                   PUSH_imm2              $ABFD
  $B7A0  8E E0 00                   PUSH_imm2              $00E0
  $B7A3  62                         PUSH_qimm   ; inline operand = 2
  $B7A4  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B7A8  60                         PUSH_qimm   ; inline operand = 0
  $B7A9  0B                         LOADL_quick   ; inline operand = 11
  $B7AA  72                         ADD_qimm   ; inline operand = 2
  $B7AB  B0                         DEREF
  $B7AC  B3                         PUSHL
  $B7AD  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B7B0  B3                         PUSHL
  $B7B1  60                         PUSH_qimm   ; inline operand = 0
  $B7B2  38                         PUSH_quick   ; inline operand = 8
  $B7B3  E9 53 B4 0A                CALL_abs_imm1          $B453 (deploy_or_place_unit) {bytecode}, $0A
  $B7B7  AA F9 7B                   PUSH_abs               $7BF9
  $B7BA  8E 89 BA                   PUSH_imm2              $BA89
  $B7BD  8E E0 00                   PUSH_imm2              $00E0
  $B7C0  62                         PUSH_qimm   ; inline operand = 2
  $B7C1  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B7C5  2A                         STORE_quick   ; inline operand = 10
  $B7C6  3A                         PUSH_quick   ; inline operand = 10
  $B7C7  08                         LOADL_quick   ; inline operand = 8
  $B7C8  B1                         POPSTORE
  $B7C9  38                         PUSH_quick   ; inline operand = 8
  $B7CA  40                         LOADL_qimm   ; inline operand = 0
  $B7CB  B1                         POPSTORE
  $B7CC  40                         LOADL_qimm   ; inline operand = 0
  $B7CD  A8 5D 7C                   STORE_abs              $7C5D (captured_commander)
 >$B7D0  A0 0B 00                   BYTE_LOADL_far         $000B
  $B7D3  53                         LOADR_qimm   ; inline operand = 3
  $B7D4  C0                         CMPEQ
  $B7D5  D8 0F B8                   JUMPF_abs              $B80F
  $B7D8  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B7DB  D8 0F B8                   JUMPF_abs              $B80F
  $B7DE  8E AA A5                   PUSH_imm2              $A5AA
  $B7E1  8E F4 00                   PUSH_imm2              $00F4
  $B7E4  62                         PUSH_qimm   ; inline operand = 2
  $B7E5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B7E9  61                         PUSH_qimm   ; inline operand = 1
  $B7EA  0B                         LOADL_quick   ; inline operand = 11
  $B7EB  B0                         DEREF
  $B7EC  B0                         DEREF
  $B7ED  B3                         PUSHL
  $B7EE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B7F2  B3                         PUSHL
  $B7F3  8E 6F BF                   PUSH_imm2              $BF6F
  $B7F6  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B7FA  8E 75 BF                   PUSH_imm2              $BF75 (msg_army_has_arrived_w)
  $B7FD  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B801  AC FE B5                   CALL_abs               $B5FE (close_battle_subwindow) {bytecode}
  $B804  8E FD AB                   PUSH_imm2              $ABFD
  $B807  8E E0 00                   PUSH_imm2              $00E0
  $B80A  62                         PUSH_qimm   ; inline operand = 2
  $B80B  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$B80F  61                         PUSH_qimm   ; inline operand = 1
  $B810  0B                         LOADL_quick   ; inline operand = 11
  $B811  72                         ADD_qimm   ; inline operand = 2
  $B812  B0                         DEREF
  $B813  B3                         PUSHL
  $B814  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B817  B3                         PUSHL
  $B818  A0 0B 00                   BYTE_LOADL_far         $000B
  $B81B  B3                         PUSHL
  $B81C  3E                         PUSH_quick   ; inline operand = 14
  $B81D  E9 53 B4 0A                CALL_abs_imm1          $B453 (deploy_or_place_unit) {bytecode}, $0A
  $B821  A0 0B 00                   BYTE_LOADL_far         $000B
  $B824  B3                         PUSHL
  $B825  3E                         PUSH_quick   ; inline operand = 14
  $B826  3B                         PUSH_quick   ; inline operand = 11
  $B827  E9 B5 B4 06                CALL_abs_imm1          $B4B5 (relink_deployed_unit) {bytecode}, $06
  $B82B  41                         LOADL_qimm   ; inline operand = 1
  $B82C  CF                         RETURN
 >$B82D  40                         LOADL_qimm   ; inline operand = 0
  $B82E  CF                         RETURN

; ============================================================
; sub $B82F   (frame_off=-7, body @ $B834)
; ============================================================
  $B834  40                         LOADL_qimm   ; inline operand = 0
  $B835  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B838  8A 19 7C                   LOADL_imm2             $7C19 (battle_troop_counts)
  $B83B  85 F9                      STORE_near             $F9
  $B83D  40                         LOADL_qimm   ; inline operand = 0
  $B83E  D6 88 B8                   JUMP_abs               $B888
 >$B841  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B844  B3                         PUSHL
  $B845  8E 7A B9                   PUSH_imm2              $B97A
  $B848  8E EE 00                   PUSH_imm2              $00EE
  $B84B  62                         PUSH_qimm   ; inline operand = 2
  $B84C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B850  85 FB                      STORE_near             $FB
  $B852  81 FB                      LOADL_near             $FB
  $B854  D7 67 B8                   JUMPT_abs              $B867
  $B857  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B85A  51                         LOADR_qimm   ; inline operand = 1
  $B85B  C1                         CMPNE
  $B85C  D7 84 B8                   JUMPT_abs              $B884
  $B85F  81 F9                      LOADL_near             $F9
  $B861  8F 44                      BYTE_ADD_imm1          +68
  $B863  B0                         DEREF
  $B864  D8 84 B8                   JUMPF_abs              $B884
 >$B867  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B86A  D5 00 00 04 00 84 B8 79 B8 94 B8 79 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$B879 1=>$B894 2=>$B879 3=>$B894 default=>$B884
 >$B879  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B87C  B3                         PUSHL
  $B87D  E9 0F B6 02                CALL_abs_imm1          $B60F (deploy_side_units) {bytecode}, $02
 >$B881  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B884  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B887  D0                         INC
 >$B888  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B88B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B88E  54                         LOADR_qimm   ; inline operand = 4
  $B88F  C6                         UCMPLT
  $B890  D7 41 B8                   JUMPT_abs              $B841
  $B893  CF                         RETURN
 >$B894  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B897  51                         LOADR_qimm   ; inline operand = 1
  $B898  BE                         URSHIFT
  $B899  83 F9                      LOADR_near             $F9
  $B89B  BB                         ADD
  $B89C  8F 12                      BYTE_ADD_imm1          +18
  $B89E  D3                         BYTE_DEREF
  $B89F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B8A2  87 FB                      PUSH_near              $FB
  $B8A4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B8A7  B3                         PUSHL
  $B8A8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8AB  B3                         PUSHL
  $B8AC  E9 26 B7 06                CALL_abs_imm1          $B726 (deploy_reinforcement) {bytecode}, $06
  $B8B0  D6 81 B8                   JUMP_abs               $B881

; ============================================================
; sub $B8B3   (frame_off=-4, body @ $B8B8)
; ============================================================
  $B8B8  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B8BB  8F 12                      BYTE_ADD_imm1          +18
  $B8BD  D3                         BYTE_DEREF
  $B8BE  54                         LOADR_qimm   ; inline operand = 4
  $B8BF  BE                         URSHIFT
  $B8C0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B8C3  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B8C6  8F 12                      BYTE_ADD_imm1          +18
  $B8C8  D3                         BYTE_DEREF
  $B8C9  5F                         LOADR_qimm   ; inline operand = 15
  $B8CA  DA                         AND
  $B8CB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B8CE  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8D1  53                         LOADR_qimm   ; inline operand = 3
  $B8D2  DA                         AND
  $B8D3  D8 DA B8                   JUMPF_abs              $B8DA
  $B8D6  40                         LOADL_qimm   ; inline operand = 0
  $B8D7  D6 DB B8                   JUMP_abs               $B8DB
 >$B8DA  41                         LOADL_qimm   ; inline operand = 1
 >$B8DB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B8DE  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B8E1  B3                         PUSHL
  $B8E2  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B8E5  B3                         PUSHL
  $B8E6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B8E9  B3                         PUSHL
  $B8EA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8ED  B3                         PUSHL
  $B8EE  E9 4F 92 08                CALL_abs_imm1          $924F (is_valid_move_cell) {native}, $08
  $B8F2  D8 F7 B8                   JUMPF_abs              $B8F7
  $B8F5  40                         LOADL_qimm   ; inline operand = 0
  $B8F6  CF                         RETURN
 >$B8F7  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B8FA  B3                         PUSHL
  $B8FB  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B8FE  B3                         PUSHL
  $B8FF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B902  B3                         PUSHL
  $B903  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B906  B3                         PUSHL
  $B907  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $B90B  D7 33 B9                   JUMPT_abs              $B933
  $B90E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B911  D2                         LSHIFT1
  $B912  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $B915  BB                         ADD
  $B916  B0                         DEREF
  $B917  5A                         LOADR_qimm   ; inline operand = 10
  $B918  C6                         UCMPLT
  $B919  D8 25 B9                   JUMPF_abs              $B925
  $B91C  8E 88 BF                   PUSH_imm2              $BF88
  $B91F  E9 4C 8F 02                CALL_abs_imm1          $8F4C (show_battle_number) {native}, $02
  $B923  40                         LOADL_qimm   ; inline operand = 0
  $B924  CF                         RETURN
 >$B925  6A                         PUSH_qimm   ; inline operand = 10
  $B926  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B929  D2                         LSHIFT1
  $B92A  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $B92D  BB                         ADD
  $B92E  B4                         POPR
  $B92F  B3                         PUSHL
  $B930  B0                         DEREF
  $B931  BC                         SUB
  $B932  B1                         POPSTORE
 >$B933  41                         LOADL_qimm   ; inline operand = 1
  $B934  CF                         RETURN

; ============================================================
; sub $B935   (frame_off=-7, body @ $B93A)
; ============================================================
  $B93A  8E 03 AC                   PUSH_imm2              $AC03
  $B93D  8E EE 00                   PUSH_imm2              $00EE
  $B940  62                         PUSH_qimm   ; inline operand = 2
  $B941  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B945  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B948  B3                         PUSHL
  $B949  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B94C  5D                         LOADR_qimm   ; inline operand = 13
  $B94D  B5                         MULT
  $B94E  B4                         POPR
  $B94F  BB                         ADD
  $B950  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B953  BB                         ADD
  $B954  D3                         BYTE_DEREF
  $B955  51                         LOADR_qimm   ; inline operand = 1
  $B956  C0                         CMPEQ
  $B957  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B95A  D8 71 B9                   JUMPF_abs              $B971
  $B95D  41                         LOADL_qimm   ; inline operand = 1
  $B95E  A9 60 7F                   BYTE_STORE_abs         $7F60
  $B961  3C                         PUSH_quick   ; inline operand = 12
  $B962  8E B2 AD                   PUSH_imm2              $ADB2
  $B965  8E EE 00                   PUSH_imm2              $00EE
  $B968  62                         PUSH_qimm   ; inline operand = 2
  $B969  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B96D  40                         LOADL_qimm   ; inline operand = 0
  $B96E  A9 60 7F                   BYTE_STORE_abs         $7F60
 >$B971  0C                         LOADL_quick   ; inline operand = 12
  $B972  8F 10                      BYTE_ADD_imm1          +16
  $B974  D3                         BYTE_DEREF
  $B975  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B978  3C                         PUSH_quick   ; inline operand = 12
  $B979  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $B97D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B980  60                         PUSH_qimm   ; inline operand = 0
  $B981  60                         PUSH_qimm   ; inline operand = 0
  $B982  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B986  3C                         PUSH_quick   ; inline operand = 12
  $B987  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B98B  D8 98 B9                   JUMPF_abs              $B998
  $B98E  8E 98 BF                   PUSH_imm2              $BF98 (msg_ruler)
  $B991  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B995  D6 F6 B9                   JUMP_abs               $B9F6
 >$B998  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $B99B  D1                         DEC
  $B99C  D2                         LSHIFT1
  $B99D  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $B9A0  BB                         ADD
  $B9A1  D3                         BYTE_DEREF
  $B9A2  D0                         INC
  $B9A3  85 FB                      STORE_near             $FB
  $B9A5  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $B9A8  D1                         DEC
  $B9A9  D2                         LSHIFT1
  $B9AA  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $B9AD  BB                         ADD
  $B9AE  D3                         BYTE_DEREF
  $B9AF  D0                         INC
  $B9B0  85 F9                      STORE_near             $F9
  $B9B2  63                         PUSH_qimm   ; inline operand = 3
  $B9B3  87 F9                      PUSH_near              $F9
  $B9B5  87 FB                      PUSH_near              $FB
  $B9B7  8E F0 AF                   PUSH_imm2              $AFF0
  $B9BA  8E E0 00                   PUSH_imm2              $00E0
  $B9BD  62                         PUSH_qimm   ; inline operand = 2
  $B9BE  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B9C2  60                         PUSH_qimm   ; inline operand = 0
  $B9C3  62                         PUSH_qimm   ; inline operand = 2
  $B9C4  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B9C8  62                         PUSH_qimm   ; inline operand = 2
  $B9C9  3C                         PUSH_quick   ; inline operand = 12
  $B9CA  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B9CE  B0                         DEREF
  $B9CF  B3                         PUSHL
  $B9D0  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B9D4  B3                         PUSHL
  $B9D5  8E 9F BF                   PUSH_imm2              $BF9F
  $B9D8  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B9DC  61                         PUSH_qimm   ; inline operand = 1
  $B9DD  62                         PUSH_qimm   ; inline operand = 2
  $B9DE  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B9E2  63                         PUSH_qimm   ; inline operand = 3
  $B9E3  3C                         PUSH_quick   ; inline operand = 12
  $B9E4  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B9E8  B0                         DEREF
  $B9E9  B3                         PUSHL
  $B9EA  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B9EE  B3                         PUSHL
  $B9EF  8E A2 BF                   PUSH_imm2              $BFA2
  $B9F2  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$B9F6  62                         PUSH_qimm   ; inline operand = 2
  $B9F7  60                         PUSH_qimm   ; inline operand = 0
  $B9F8  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $B9FC  62                         PUSH_qimm   ; inline operand = 2
  $B9FD  3C                         PUSH_quick   ; inline operand = 12
  $B9FE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $BA02  B3                         PUSHL
  $BA03  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $BA07  63                         PUSH_qimm   ; inline operand = 3
  $BA08  60                         PUSH_qimm   ; inline operand = 0
  $BA09  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA0D  63                         PUSH_qimm   ; inline operand = 3
  $BA0E  3C                         PUSH_quick   ; inline operand = 12
  $BA0F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $BA13  B3                         PUSHL
  $BA14  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $BA18  64                         PUSH_qimm   ; inline operand = 4
  $BA19  68                         PUSH_qimm   ; inline operand = 8
  $BA1A  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA1E  3C                         PUSH_quick   ; inline operand = 12
  $BA1F  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $BA23  D8 30 BA                   JUMPF_abs              $BA30
  $BA26  8E A5 BF                   PUSH_imm2              $BFA5
  $BA29  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $BA2D  D6 3B BA                   JUMP_abs               $BA3B
 >$BA30  0C                         LOADL_quick   ; inline operand = 12
  $BA31  78                         ADD_qimm   ; inline operand = 8
  $BA32  D3                         BYTE_DEREF
  $BA33  B3                         PUSHL
  $BA34  8E AA BF                   PUSH_imm2              $BFAA
  $BA37  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$BA3B  65                         PUSH_qimm   ; inline operand = 5
  $BA3C  68                         PUSH_qimm   ; inline operand = 8
  $BA3D  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA41  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA44  B3                         PUSHL
  $BA45  8E AF BF                   PUSH_imm2              $BFAF
  $BA48  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $BA4C  66                         PUSH_qimm   ; inline operand = 6
  $BA4D  68                         PUSH_qimm   ; inline operand = 8
  $BA4E  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA52  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA55  B3                         PUSHL
  $BA56  8E B3 BF                   PUSH_imm2              $BFB3
  $BA59  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $BA5D  67                         PUSH_qimm   ; inline operand = 7
  $BA5E  68                         PUSH_qimm   ; inline operand = 8
  $BA5F  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA63  0C                         LOADL_quick   ; inline operand = 12
  $BA64  74                         ADD_qimm   ; inline operand = 4
  $BA65  D3                         BYTE_DEREF
  $BA66  B3                         PUSHL
  $BA67  8E B7 BF                   PUSH_imm2              $BFB7
  $BA6A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $BA6E  68                         PUSH_qimm   ; inline operand = 8
  $BA6F  68                         PUSH_qimm   ; inline operand = 8
  $BA70  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $BA74  0C                         LOADL_quick   ; inline operand = 12
  $BA75  75                         ADD_qimm   ; inline operand = 5
  $BA76  D3                         BYTE_DEREF
  $BA77  B3                         PUSHL
  $BA78  8E BB BF                   PUSH_imm2              $BFBB
  $BA7B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $BA7F  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $BA82  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BA85  D8 9B BA                   JUMPF_abs              $BA9B
  $BA88  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $BA8B  B3                         PUSHL
  $BA8C  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $BA8F  B3                         PUSHL
  $BA90  8E D5 AE                   PUSH_imm2              $AED5
  $BA93  8E EE 00                   PUSH_imm2              $00EE
  $BA96  62                         PUSH_qimm   ; inline operand = 2
  $BA97  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$BA9B  8E FD AB                   PUSH_imm2              $ABFD
  $BA9E  8E E0 00                   PUSH_imm2              $00E0
  $BAA1  62                         PUSH_qimm   ; inline operand = 2
  $BAA2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $BAA6  CF                         RETURN

; ============================================================
; sub $BAA7   (frame_off=+0, body @ $BAAC)
; ============================================================
  $BAAC  8E AA A5                   PUSH_imm2              $A5AA
  $BAAF  8E F4 00                   PUSH_imm2              $00F4
  $BAB2  62                         PUSH_qimm   ; inline operand = 2
  $BAB3  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $BAB7  8E BF BF                   PUSH_imm2              $BFBF (msg_view_whom_a_view_b)
  $BABA  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $BABE  CF                         RETURN

; ============================================================
; sub $BABF   (frame_off=-5, body @ $BAC4)
; ============================================================
  $BAC4  40                         LOADL_qimm   ; inline operand = 0
 >$BAC5  A2 FE FF                   BYTE_STORE_far         $FFFE
  $BAC8  AC A7 BA                   CALL_abs               $BAA7 (draw_prompt_baa7) {bytecode}
 >$BACB  8E 03 BD                   PUSH_imm2              $BD03
  $BACE  8E F4 00                   PUSH_imm2              $00F4
  $BAD1  62                         PUSH_qimm   ; inline operand = 2
  $BAD2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $BAD6  85 FB                      STORE_near             $FB
  $BAD8  61                         PUSH_qimm   ; inline operand = 1
  $BAD9  8E 14 B0                   PUSH_imm2              $B014
  $BADC  8E EE 00                   PUSH_imm2              $00EE
  $BADF  62                         PUSH_qimm   ; inline operand = 2
  $BAE0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BAE4  81 FB                      LOADL_near             $FB
  $BAE6  D7 ED BA                   JUMPT_abs              $BAED
  $BAE9  40                         LOADL_qimm   ; inline operand = 0
  $BAEA  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$BAED  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BAF0  D9 01 00 00 00 F9 BA FA BA SWITCH_noncontig       count=1   ; .table 1 (key,target) + default (noncontiguous); SWITCH 0=>$BAF9 default=>$BAFA
 >$BAF9  CF                         RETURN
 >$BAFA  87 FB                      PUSH_near              $FB
  $BAFC  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $BAFF  8E 2B A8                   PUSH_imm2              $A82B
  $BB02  8E F4 00                   PUSH_imm2              $00F4
  $BB05  62                         PUSH_qimm   ; inline operand = 2
  $BB06  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BB0A  B3                         PUSHL
  $BB0B  E9 B3 B8 04                CALL_abs_imm1          $B8B3 (spend_battle_gold) {bytecode}, $04
  $BB0F  D8 CB BA                   JUMPF_abs              $BACB
  $BB12  87 FB                      PUSH_near              $FB
  $BB14  E9 35 B9 02                CALL_abs_imm1          $B935 (draw_unit_detail) {bytecode}, $02
  $BB18  41                         LOADL_qimm   ; inline operand = 1
  $BB19  D6 C5 BA                   JUMP_abs               $BAC5

; ============================================================
; sub $BB1C   (frame_off=-6, body @ $BB21)
; ============================================================
  $BB21  41                         LOADL_qimm   ; inline operand = 1
  $BB22  A2 FA FF                   BYTE_STORE_far         $FFFA
  $BB25  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $BB28  85 FB                      STORE_near             $FB
  $BB2A  81 FB                      LOADL_near             $FB
  $BB2C  72                         ADD_qimm   ; inline operand = 2
  $BB2D  B0                         DEREF
  $BB2E  72                         ADD_qimm   ; inline operand = 2
  $BB2F  D6 01 BC                   JUMP_abs               $BC01
 >$BB32  87 FD                      PUSH_near              $FD
  $BB34  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $BB38  D8 46 BB                   JUMPF_abs              $BB46
  $BB3B  81 FD                      LOADL_near             $FD
  $BB3D  7C                         ADD_qimm   ; inline operand = 12
  $BB3E  B0                         DEREF
  $BB3F  8C D0 07                   LOADR_imm2             $07D0
  $BB42  C6                         UCMPLT
  $BB43  D7 FF BB                   JUMPT_abs              $BBFF
 >$BB46  81 FB                      LOADL_near             $FB
  $BB48  72                         ADD_qimm   ; inline operand = 2
  $BB49  B0                         DEREF
  $BB4A  B3                         PUSHL
  $BB4B  E9 EB 98 02                CALL_abs_imm1          $98EB {native}, $02
  $BB4F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BB52  81 FD                      LOADL_near             $FD
  $BB54  73                         ADD_qimm   ; inline operand = 3
  $BB55  D3                         BYTE_DEREF
  $BB56  5F                         LOADR_qimm   ; inline operand = 15
  $BB57  DA                         AND
  $BB58  D8 5F BB                   JUMPF_abs              $BB5F
  $BB5B  40                         LOADL_qimm   ; inline operand = 0
  $BB5C  D6 60 BB                   JUMP_abs               $BB60
 >$BB5F  41                         LOADL_qimm   ; inline operand = 1
 >$BB60  D8 F9 BB                   JUMPF_abs              $BBF9
  $BB63  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BB66  D8 F9 BB                   JUMPF_abs              $BBF9
  $BB69  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $BB6C  D8 84 BB                   JUMPF_abs              $BB84
  $BB6F  40                         LOADL_qimm   ; inline operand = 0
  $BB70  A2 FA FF                   BYTE_STORE_far         $FFFA
  $BB73  41                         LOADL_qimm   ; inline operand = 1
  $BB74  A9 61 7F                   BYTE_STORE_abs         $7F61
  $BB77  61                         PUSH_qimm   ; inline operand = 1
  $BB78  67                         PUSH_qimm   ; inline operand = 7
  $BB79  8E 29 B2                   PUSH_imm2              $B229
  $BB7C  8E EE 00                   PUSH_imm2              $00EE
  $BB7F  62                         PUSH_qimm   ; inline operand = 2
  $BB80  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$BB84  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $BB87  B0                         DEREF
  $BB88  D7 99 BB                   JUMPT_abs              $BB99
  $BB8B  87 FD                      PUSH_near              $FD
  $BB8D  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $BB91  D7 99 BB                   JUMPT_abs              $BB99
  $BB94  81 FD                      LOADL_near             $FD
  $BB96  A8 2E 7D                   STORE_abs              $7D2E (menu_state)
 >$BB99  87 FD                      PUSH_near              $FD
  $BB9B  81 FB                      LOADL_near             $FB
  $BB9D  72                         ADD_qimm   ; inline operand = 2
  $BB9E  B0                         DEREF
  $BB9F  B3                         PUSHL
  $BBA0  8E 1D B9                   PUSH_imm2              $B91D
  $BBA3  8E E9 00                   PUSH_imm2              $00E9
  $BBA6  62                         PUSH_qimm   ; inline operand = 2
  $BBA7  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BBAB  89 80                      BYTE_LOADL_imm1        -128
  $BBAD  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $BBB0  87 FD                      PUSH_near              $FD
  $BBB2  81 FB                      LOADL_near             $FB
  $BBB4  74                         ADD_qimm   ; inline operand = 4
  $BBB5  B0                         DEREF
  $BBB6  B3                         PUSHL
  $BBB7  E9 BE A7 04                CALL_abs_imm1          $A7BE (link_unit_to_battle) {bytecode}, $04
  $BBBB  8D 7F                      BYTE_PUSH_imm1         +127
  $BBBD  81 FD                      LOADL_near             $FD
  $BBBF  72                         ADD_qimm   ; inline operand = 2
  $BBC0  B4                         POPR
  $BBC1  B3                         PUSHL
  $BBC2  D3                         BYTE_DEREF
  $BBC3  DA                         AND
  $BBC4  D4                         BYTE_POPSTORE
  $BBC5  61                         PUSH_qimm   ; inline operand = 1
  $BBC6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBC9  B3                         PUSHL
  $BBCA  87 FD                      PUSH_near              $FD
  $BBCC  60                         PUSH_qimm   ; inline operand = 0
  $BBCD  E9 52 B1 08                CALL_abs_imm1          $B152 (place_unit_on_grid) {bytecode}, $08
  $BBD1  87 FD                      PUSH_near              $FD
  $BBD3  8E B2 AD                   PUSH_imm2              $ADB2
  $BBD6  8E EE 00                   PUSH_imm2              $00EE
  $BBD9  62                         PUSH_qimm   ; inline operand = 2
  $BBDA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BBDE  87 FD                      PUSH_near              $FD
  $BBE0  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $BBE4  D8 09 BC                   JUMPF_abs              $BC09
  $BBE7  81 FD                      LOADL_near             $FD
  $BBE9  B0                         DEREF
  $BBEA  B3                         PUSHL
  $BBEB  8E B2 AD                   PUSH_imm2              $ADB2
  $BBEE  8E EE 00                   PUSH_imm2              $00EE
  $BBF1  62                         PUSH_qimm   ; inline operand = 2
  $BBF2  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BBF6  D6 09 BC                   JUMP_abs               $BC09
 >$BBF9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBFC  D8 09 BC                   JUMPF_abs              $BC09
 >$BBFF  81 FD                      LOADL_near             $FD
 >$BC01  B0                         DEREF
  $BC02  85 FD                      STORE_near             $FD
  $BC04  81 FD                      LOADL_near             $FD
  $BC06  D7 32 BB                   JUMPT_abs              $BB32
 >$BC09  CF                         RETURN

; ============================================================
; sub $BC0A   (frame_off=-7, body @ $BC0F)
; ============================================================
  $BC0F  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $BC12  8E 2B A8                   PUSH_imm2              $A82B
  $BC15  8E F4 00                   PUSH_imm2              $00F4
  $BC18  62                         PUSH_qimm   ; inline operand = 2
  $BC19  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BC1D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BC20  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BC23  51                         LOADR_qimm   ; inline operand = 1
  $BC24  DA                         AND
  $BC25  D8 2C BC                   JUMPF_abs              $BC2C
  $BC28  40                         LOADL_qimm   ; inline operand = 0
  $BC29  D6 2D BC                   JUMP_abs               $BC2D
 >$BC2C  41                         LOADL_qimm   ; inline operand = 1
 >$BC2D  D2                         LSHIFT1
  $BC2E  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $BC31  BB                         ADD
  $BC32  B0                         DEREF
  $BC33  85 F9                      STORE_near             $F9
  $BC35  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $BC38  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BC3B  8E D2 AF                   PUSH_imm2              $AFD2
  $BC3E  8E E9 00                   PUSH_imm2              $00E9
  $BC41  62                         PUSH_qimm   ; inline operand = 2
  $BC42  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BC46  D7 53 BC                   JUMPT_abs              $BC53
  $BC49  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BC4C  E9 E9 A7 02                CALL_abs_imm1          $A7E9 (get_field3_hinib) {bytecode}, $02
  $BC50  D8 57 BC                   JUMPF_abs              $BC57
 >$BC53  40                         LOADL_qimm   ; inline operand = 0
  $BC54  D6 6A BC                   JUMP_abs               $BC6A
 >$BC57  81 F9                      LOADL_near             $F9
  $BC59  8B 63                      BYTE_LOADR_imm1        +99
  $BC5B  C8                         UCMPGT
  $BC5C  D8 64 BC                   JUMPF_abs              $BC64
  $BC5F  89 63                      BYTE_LOADL_imm1        +99
  $BC61  D6 6A BC                   JUMP_abs               $BC6A
 >$BC64  87 F9                      PUSH_near              $F9
  $BC66  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
 >$BC6A  85 FB                      STORE_near             $FB
  $BC6C  87 FB                      PUSH_near              $FB
  $BC6E  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BC71  E9 8D A8 04                CALL_abs_imm1          $A88D (recruit_attempt_result) {bytecode}, $04
  $BC75  A2 FE FF                   BYTE_STORE_far         $FFFE
  $BC78  52                         LOADR_qimm   ; inline operand = 2
  $BC79  C6                         UCMPLT
  $BC7A  D8 C1 BC                   JUMPF_abs              $BCC1
  $BC7D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BC80  B3                         PUSHL
  $BC81  E9 CA A8 02                CALL_abs_imm1          $A8CA (draw_prompt_a8ca) {bytecode}, $02
  $BC85  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BC88  E9 E5 8D 02                CALL_abs_imm1          $8DE5 (unit_defect) {native}, $02
  $BC8C  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $BC8F  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BC92  8E D2 AF                   PUSH_imm2              $AFD2
  $BC95  8E E9 00                   PUSH_imm2              $00E9
  $BC98  62                         PUSH_qimm   ; inline operand = 2
  $BC99  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BC9D  D8 A5 BC                   JUMPF_abs              $BCA5
  $BCA0  89 64                      BYTE_LOADL_imm1        +100
  $BCA2  D6 AD BC                   JUMP_abs               $BCAD
 >$BCA5  8D 14                      BYTE_PUSH_imm1         +20
  $BCA7  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BCAB  8F 50                      BYTE_ADD_imm1          +80
 >$BCAD  A2 FD FF                   BYTE_STORE_far         $FFFD
  $BCB0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BCB3  B3                         PUSHL
  $BCB4  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $BCB7  77                         ADD_qimm   ; inline operand = 7
  $BCB8  D3                         BYTE_DEREF
  $BCB9  B3                         PUSHL
  $BCBA  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $BCBD  E9 85 8D 06                CALL_abs_imm1          $8D85 (set_unit_target_province) {native}, $06
 >$BCC1  87 FB                      PUSH_near              $FB
  $BCC3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BCC6  51                         LOADR_qimm   ; inline operand = 1
  $BCC7  DA                         AND
  $BCC8  D8 CF BC                   JUMPF_abs              $BCCF
  $BCCB  40                         LOADL_qimm   ; inline operand = 0
  $BCCC  D6 D0 BC                   JUMP_abs               $BCD0
 >$BCCF  41                         LOADL_qimm   ; inline operand = 1
 >$BCD0  D2                         LSHIFT1
  $BCD1  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $BCD4  BB                         ADD
  $BCD5  B4                         POPR
  $BCD6  B3                         PUSHL
  $BCD7  B0                         DEREF
  $BCD8  BC                         SUB
  $BCD9  B1                         POPSTORE
  $BCDA  CF                         RETURN

