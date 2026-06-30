VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 9
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 9: found 59 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-2, body @ $A008)
; ============================================================
  $A008  40                         LOADL_qimm   ; inline operand = 0
  $A009  D6 66 A0                   JUMP_abs               $A066
 >$A00C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A00F  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $A012  BB                         ADD
  $A013  D3                         BYTE_DEREF
  $A014  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A017  A0 0D 00                   BYTE_LOADL_far         $000D
  $A01A  B3                         PUSHL
  $A01B  A0 0B 00                   BYTE_LOADL_far         $000B
  $A01E  B3                         PUSHL
  $A01F  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A023  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A026  B3                         PUSHL
  $A027  8E 12 7D                   PUSH_imm2              $7D12 (melee_target_row)
  $A02A  8E 11 7D                   PUSH_imm2              $7D11 (melee_target_col)
  $A02D  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A031  D8 62 A0                   JUMPF_abs              $A062
  $A034  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $A037  B3                         PUSHL
  $A038  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $A03B  5D                         LOADR_qimm   ; inline operand = 13
  $A03C  B5                         MULT
  $A03D  B4                         POPR
  $A03E  BB                         ADD
  $A03F  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A042  BB                         ADD
  $A043  D3                         BYTE_DEREF
  $A044  5F                         LOADR_qimm   ; inline operand = 15
  $A045  DA                         AND
  $A046  D8 62 A0                   JUMPF_abs              $A062
  $A049  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $A04C  B3                         PUSHL
  $A04D  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $A050  B3                         PUSHL
  $A051  A0 0D 00                   BYTE_LOADL_far         $000D
  $A054  B3                         PUSHL
  $A055  A0 0B 00                   BYTE_LOADL_far         $000B
  $A058  B3                         PUSHL
  $A059  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $A05D  D7 62 A0                   JUMPT_abs              $A062
  $A060  41                         LOADL_qimm   ; inline operand = 1
  $A061  CF                         RETURN
 >$A062  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A065  D0                         INC
 >$A066  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A069  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A06C  56                         LOADR_qimm   ; inline operand = 6
  $A06D  C6                         UCMPLT
  $A06E  D7 0C A0                   JUMPT_abs              $A00C
  $A071  40                         LOADL_qimm   ; inline operand = 0
  $A072  CF                         RETURN

; ============================================================
; sub $A073   (frame_off=-7, body @ $A078)
; ============================================================
  $A078  40                         LOADL_qimm   ; inline operand = 0
  $A079  D6 36 A1                   JUMP_abs               $A136
 >$A07C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A07F  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $A082  BB                         ADD
  $A083  D3                         BYTE_DEREF
  $A084  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A087  A0 0B 00                   BYTE_LOADL_far         $000B
  $A08A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A08D  A0 0D 00                   BYTE_LOADL_far         $000D
  $A090  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A093  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A096  B3                         PUSHL
  $A097  DE FC FF                   LEAL_far               $FFFC
  $A09A  B3                         PUSHL
  $A09B  DE FD FF                   LEAL_far               $FFFD
  $A09E  B3                         PUSHL
  $A09F  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A0A3  D8 32 A1                   JUMPF_abs              $A132
  $A0A6  40                         LOADL_qimm   ; inline operand = 0
  $A0A7  D6 27 A1                   JUMP_abs               $A127
 >$A0AA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A0AD  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $A0B0  BB                         ADD
  $A0B1  D3                         BYTE_DEREF
  $A0B2  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A0B5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0B8  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A0BB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A0BE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A0C1  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A0C4  B3                         PUSHL
  $A0C5  DE FA FF                   LEAL_far               $FFFA
  $A0C8  B3                         PUSHL
  $A0C9  DE FB FF                   LEAL_far               $FFFB
  $A0CC  B3                         PUSHL
  $A0CD  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A0D1  D8 23 A1                   JUMPF_abs              $A123
  $A0D4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A0D7  B3                         PUSHL
  $A0D8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A0DB  5D                         LOADR_qimm   ; inline operand = 13
  $A0DC  B5                         MULT
  $A0DD  B4                         POPR
  $A0DE  BB                         ADD
  $A0DF  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A0E2  BB                         ADD
  $A0E3  D3                         BYTE_DEREF
  $A0E4  5F                         LOADR_qimm   ; inline operand = 15
  $A0E5  DA                         AND
  $A0E6  D8 23 A1                   JUMPF_abs              $A123
  $A0E9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A0EC  B3                         PUSHL
  $A0ED  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A0F0  5D                         LOADR_qimm   ; inline operand = 13
  $A0F1  B5                         MULT
  $A0F2  B4                         POPR
  $A0F3  BB                         ADD
  $A0F4  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A0F7  BB                         ADD
  $A0F8  D3                         BYTE_DEREF
  $A0F9  51                         LOADR_qimm   ; inline operand = 1
  $A0FA  C0                         CMPEQ
  $A0FB  D7 23 A1                   JUMPT_abs              $A123
  $A0FE  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A101  B3                         PUSHL
  $A102  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A105  B3                         PUSHL
  $A106  A0 0D 00                   BYTE_LOADL_far         $000D
  $A109  B3                         PUSHL
  $A10A  A0 0B 00                   BYTE_LOADL_far         $000B
  $A10D  B3                         PUSHL
  $A10E  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $A112  D7 23 A1                   JUMPT_abs              $A123
  $A115  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A118  B3                         PUSHL
  $A119  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A11C  B3                         PUSHL
  $A11D  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A121  41                         LOADL_qimm   ; inline operand = 1
  $A122  CF                         RETURN
 >$A123  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A126  D0                         INC
 >$A127  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A12A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A12D  56                         LOADR_qimm   ; inline operand = 6
  $A12E  C6                         UCMPLT
  $A12F  D7 AA A0                   JUMPT_abs              $A0AA
 >$A132  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A135  D0                         INC
 >$A136  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A139  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A13C  56                         LOADR_qimm   ; inline operand = 6
  $A13D  C6                         UCMPLT
  $A13E  D7 7C A0                   JUMPT_abs              $A07C
  $A141  40                         LOADL_qimm   ; inline operand = 0
  $A142  CF                         RETURN

; ============================================================
; sub $A143   (frame_off=-7, body @ $A148)
; ============================================================
  $A148  A0 0B 00                   BYTE_LOADL_far         $000B
  $A14B  59                         LOADR_qimm   ; inline operand = 9
  $A14C  B5                         MULT
  $A14D  8C F9 7B                   LOADR_imm2             $7BF9
  $A150  BB                         ADD
  $A151  B0                         DEREF
  $A152  85 F9                      STORE_near             $F9
  $A154  8F 12                      BYTE_ADD_imm1          +18
  $A156  D3                         BYTE_DEREF
  $A157  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A15A  81 F9                      LOADL_near             $F9
  $A15C  7C                         ADD_qimm   ; inline operand = 12
  $A15D  B0                         DEREF
  $A15E  8B 32                      BYTE_LOADR_imm1        +50
  $A160  B8                         UDIV
  $A161  B3                         PUSHL
  $A162  87 F9                      PUSH_near              $F9
  $A164  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $A168  B4                         POPR
  $A169  BB                         ADD
  $A16A  2B                         STORE_quick   ; inline operand = 11
  $A16B  0D                         LOADL_quick   ; inline operand = 13
  $A16C  D8 80 A1                   JUMPF_abs              $A180
  $A16F  0D                         LOADL_quick   ; inline operand = 13
  $A170  7C                         ADD_qimm   ; inline operand = 12
  $A171  B0                         DEREF
  $A172  8B 32                      BYTE_LOADR_imm1        +50
  $A174  B8                         UDIV
  $A175  B3                         PUSHL
  $A176  3D                         PUSH_quick   ; inline operand = 13
  $A177  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $A17B  B4                         POPR
  $A17C  BB                         ADD
  $A17D  D6 82 A1                   JUMP_abs               $A182
 >$A180  0B                         LOADL_quick   ; inline operand = 11
  $A181  D0                         INC
 >$A182  2A                         STORE_quick   ; inline operand = 10
  $A183  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A186  54                         LOADR_qimm   ; inline operand = 4
  $A187  BE                         URSHIFT
  $A188  B3                         PUSHL
  $A189  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A18C  5F                         LOADR_qimm   ; inline operand = 15
  $A18D  DA                         AND
  $A18E  5D                         LOADR_qimm   ; inline operand = 13
  $A18F  B5                         MULT
  $A190  B4                         POPR
  $A191  BB                         ADD
  $A192  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A195  BB                         ADD
  $A196  D3                         BYTE_DEREF
  $A197  56                         LOADR_qimm   ; inline operand = 6
  $A198  C0                         CMPEQ
  $A199  D7 A2 A1                   JUMPT_abs              $A1A2
  $A19C  0B                         LOADL_quick   ; inline operand = 11
  $A19D  1A                         LOADR_quick   ; inline operand = 10
  $A19E  C2                         SCMPLT
  $A19F  D7 A6 A1                   JUMPT_abs              $A1A6
 >$A1A2  40                         LOADL_qimm   ; inline operand = 0
  $A1A3  D6 A7 A1                   JUMP_abs               $A1A7
 >$A1A6  41                         LOADL_qimm   ; inline operand = 1
 >$A1A7  CF                         RETURN

; ============================================================
; sub $A1A8   (frame_off=-3, body @ $A1AD)
; ============================================================
  $A1AD  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A1B0  B3                         PUSHL
  $A1B1  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A1B4  5D                         LOADR_qimm   ; inline operand = 13
  $A1B5  B5                         MULT
  $A1B6  B4                         POPR
  $A1B7  BB                         ADD
  $A1B8  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A1BB  BB                         ADD
  $A1BC  D3                         BYTE_DEREF
  $A1BD  8B 20                      BYTE_LOADR_imm1        +32
  $A1BF  DA                         AND
  $A1C0  D7 E8 A1                   JUMPT_abs              $A1E8
  $A1C3  66                         PUSH_qimm   ; inline operand = 6
  $A1C4  A0 0F 00                   BYTE_LOADL_far         $000F
  $A1C7  B3                         PUSHL
  $A1C8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A1CB  B3                         PUSHL
  $A1CC  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $A1D0  D8 E8 A1                   JUMPF_abs              $A1E8
  $A1D3  0C                         LOADL_quick   ; inline operand = 12
  $A1D4  8F 11                      BYTE_ADD_imm1          +17
  $A1D6  D3                         BYTE_DEREF
  $A1D7  52                         LOADR_qimm   ; inline operand = 2
  $A1D8  C8                         UCMPGT
  $A1D9  D7 E6 A1                   JUMPT_abs              $A1E6
  $A1DC  0C                         LOADL_quick   ; inline operand = 12
  $A1DD  8F 10                      BYTE_ADD_imm1          +16
  $A1DF  D3                         BYTE_DEREF
  $A1E0  8B 14                      BYTE_LOADR_imm1        +20
  $A1E2  C8                         UCMPGT
  $A1E3  D8 E8 A1                   JUMPF_abs              $A1E8
 >$A1E6  41                         LOADL_qimm   ; inline operand = 1
  $A1E7  CF                         RETURN
 >$A1E8  40                         LOADL_qimm   ; inline operand = 0
  $A1E9  CF                         RETURN

; ============================================================
; sub $A1EA   (frame_off=-2, body @ $A1EF)
; ============================================================
  $A1EF  D6 23 A2                   JUMP_abs               $A223
 >$A1F2  0C                         LOADL_quick   ; inline operand = 12
  $A1F3  8F 12                      BYTE_ADD_imm1          +18
  $A1F5  D3                         BYTE_DEREF
  $A1F6  54                         LOADR_qimm   ; inline operand = 4
  $A1F7  BE                         URSHIFT
  $A1F8  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A1FB  0C                         LOADL_quick   ; inline operand = 12
  $A1FC  8F 12                      BYTE_ADD_imm1          +18
  $A1FE  D3                         BYTE_DEREF
  $A1FF  5F                         LOADR_qimm   ; inline operand = 15
  $A200  DA                         AND
  $A201  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A204  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A207  B3                         PUSHL
  $A208  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A20B  B3                         PUSHL
  $A20C  3C                         PUSH_quick   ; inline operand = 12
  $A20D  E9 A8 A1 06                CALL_abs_imm1          $A1A8 (ai_should_flee_cell) {bytecode}, $06
  $A211  D8 20 A2                   JUMPF_abs              $A220
  $A214  0C                         LOADL_quick   ; inline operand = 12
  $A215  7C                         ADD_qimm   ; inline operand = 12
  $A216  B0                         DEREF
  $A217  8C 88 13                   LOADR_imm2             $1388
  $A21A  C8                         UCMPGT
  $A21B  D8 20 A2                   JUMPF_abs              $A220
  $A21E  41                         LOADL_qimm   ; inline operand = 1
  $A21F  CF                         RETURN
 >$A220  0C                         LOADL_quick   ; inline operand = 12
  $A221  B0                         DEREF
  $A222  2C                         STORE_quick   ; inline operand = 12
 >$A223  0C                         LOADL_quick   ; inline operand = 12
  $A224  D7 F2 A1                   JUMPT_abs              $A1F2
  $A227  40                         LOADL_qimm   ; inline operand = 0
  $A228  CF                         RETURN

; ============================================================
; sub $A229   (frame_off=-3, body @ $A22E)
; ============================================================
  $A22E  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A231  B3                         PUSHL
  $A232  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A235  B3                         PUSHL
  $A236  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A23A  A5 07 7D                   BYTE_LOADL_abs         $7D07
  $A23D  51                         LOADR_qimm   ; inline operand = 1
  $A23E  C0                         CMPEQ
  $A23F  D8 9E A2                   JUMPF_abs              $A29E
  $A242  A0 0F 00                   BYTE_LOADL_far         $000F
  $A245  B3                         PUSHL
  $A246  A0 0D 00                   BYTE_LOADL_far         $000D
  $A249  B3                         PUSHL
  $A24A  3C                         PUSH_quick   ; inline operand = 12
  $A24B  E9 A8 A1 06                CALL_abs_imm1          $A1A8 (ai_should_flee_cell) {bytecode}, $06
  $A24F  D8 68 A2                   JUMPF_abs              $A268
  $A252  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A255  B3                         PUSHL
  $A256  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A259  5D                         LOADR_qimm   ; inline operand = 13
  $A25A  B5                         MULT
  $A25B  B4                         POPR
  $A25C  BB                         ADD
  $A25D  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A260  BB                         ADD
  $A261  D3                         BYTE_DEREF
  $A262  5F                         LOADR_qimm   ; inline operand = 15
  $A263  DA                         AND
  $A264  D7 68 A2                   JUMPT_abs              $A268
  $A267  CF                         RETURN
 >$A268  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $A26B  8F 12                      BYTE_ADD_imm1          +18
  $A26D  D3                         BYTE_DEREF
  $A26E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A271  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A274  5F                         LOADR_qimm   ; inline operand = 15
  $A275  DA                         AND
  $A276  B3                         PUSHL
  $A277  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A27A  54                         LOADR_qimm   ; inline operand = 4
  $A27B  BE                         URSHIFT
  $A27C  B3                         PUSHL
  $A27D  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A281  61                         PUSH_qimm   ; inline operand = 1
  $A282  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $A285  B3                         PUSHL
  $A286  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $A289  B3                         PUSHL
  $A28A  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A28E  D8 9D A2                   JUMPF_abs              $A29D
  $A291  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $A294  B3                         PUSHL
  $A295  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $A298  B3                         PUSHL
  $A299  E9 03 A0 04                CALL_abs_imm1          $A003 (has_adjacent_enemy) {bytecode}, $04
 >$A29D  CF                         RETURN
 >$A29E  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A2A1  B3                         PUSHL
  $A2A2  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A2A5  B3                         PUSHL
  $A2A6  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $A2AA  85 FD                      STORE_near             $FD
  $A2AC  B3                         PUSHL
  $A2AD  60                         PUSH_qimm   ; inline operand = 0
  $A2AE  E9 43 A1 04                CALL_abs_imm1          $A143 (ai_attack_worthwhile) {bytecode}, $04
  $A2B2  D8 DF A2                   JUMPF_abs              $A2DF
  $A2B5  A0 0F 00                   BYTE_LOADL_far         $000F
  $A2B8  B3                         PUSHL
  $A2B9  A0 0D 00                   BYTE_LOADL_far         $000D
  $A2BC  B3                         PUSHL
  $A2BD  3C                         PUSH_quick   ; inline operand = 12
  $A2BE  E9 A8 A1 06                CALL_abs_imm1          $A1A8 (ai_should_flee_cell) {bytecode}, $06
  $A2C2  D7 DF A2                   JUMPT_abs              $A2DF
  $A2C5  A4 F9 7B                   LOADL_abs              $7BF9
  $A2C8  8F 12                      BYTE_ADD_imm1          +18
  $A2CA  D3                         BYTE_DEREF
  $A2CB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A2CE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2D1  5F                         LOADR_qimm   ; inline operand = 15
  $A2D2  DA                         AND
  $A2D3  B3                         PUSHL
  $A2D4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2D7  54                         LOADR_qimm   ; inline operand = 4
  $A2D8  BE                         URSHIFT
  $A2D9  B3                         PUSHL
  $A2DA  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A2DE  CF                         RETURN
 >$A2DF  66                         PUSH_qimm   ; inline operand = 6
  $A2E0  A0 0F 00                   BYTE_LOADL_far         $000F
  $A2E3  B3                         PUSHL
  $A2E4  A0 0D 00                   BYTE_LOADL_far         $000D
  $A2E7  B3                         PUSHL
  $A2E8  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $A2EC  D8 1D A3                   JUMPF_abs              $A31D
  $A2EF  AC FC B0                   CALL_abs               $B0FC (has_nearby_ally_general) {bytecode}
  $A2F2  D8 1D A3                   JUMPF_abs              $A31D
  $A2F5  A0 0F 00                   BYTE_LOADL_far         $000F
  $A2F8  B3                         PUSHL
  $A2F9  A0 0D 00                   BYTE_LOADL_far         $000D
  $A2FC  B3                         PUSHL
  $A2FD  E9 75 B3 04                CALL_abs_imm1          $B375 (has_free_adjacent) {bytecode}, $04
  $A301  D8 1D A3                   JUMPF_abs              $A31D
  $A304  8D 64                      BYTE_PUSH_imm1         +100
  $A306  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A30A  8B 28                      BYTE_LOADR_imm1        +40
  $A30C  C6                         UCMPLT
  $A30D  D8 14 A3                   JUMPF_abs              $A314
  $A310  41                         LOADL_qimm   ; inline operand = 1
  $A311  D6 15 A3                   JUMP_abs               $A315
 >$A314  40                         LOADL_qimm   ; inline operand = 0
 >$A315  D8 1D A3                   JUMPF_abs              $A31D
  $A318  3C                         PUSH_quick   ; inline operand = 12
  $A319  E9 54 B1 02                CALL_abs_imm1          $B154 (ai_move_toward_target) {bytecode}, $02
 >$A31D  CF                         RETURN

; ============================================================
; sub $A31E   (frame_off=-6, body @ $A323)
; ============================================================
  $A323  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A326  B3                         PUSHL
  $A327  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A32A  B3                         PUSHL
  $A32B  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A32F  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $A332  85 FD                      STORE_near             $FD
  $A334  8F 12                      BYTE_ADD_imm1          +18
  $A336  D3                         BYTE_DEREF
  $A337  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A33A  3C                         PUSH_quick   ; inline operand = 12
  $A33B  8E 12 AD                   PUSH_imm2              $AD12
  $A33E  8E EE 00                   PUSH_imm2              $00EE
  $A341  62                         PUSH_qimm   ; inline operand = 2
  $A342  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A346  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A349  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A34C  D8 81 A3                   JUMPF_abs              $A381
  $A34F  0C                         LOADL_quick   ; inline operand = 12
  $A350  7C                         ADD_qimm   ; inline operand = 12
  $A351  B0                         DEREF
  $A352  8C D0 07                   LOADR_imm2             $07D0
  $A355  C6                         UCMPLT
  $A356  D8 81 A3                   JUMPF_abs              $A381
  $A359  60                         PUSH_qimm   ; inline operand = 0
  $A35A  A0 0F 00                   BYTE_LOADL_far         $000F
  $A35D  B3                         PUSHL
  $A35E  A0 0D 00                   BYTE_LOADL_far         $000D
  $A361  B3                         PUSHL
  $A362  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A366  D8 81 A3                   JUMPF_abs              $A381
  $A369  0C                         LOADL_quick   ; inline operand = 12
  $A36A  B0                         DEREF
  $A36B  B3                         PUSHL
  $A36C  E9 EA A1 02                CALL_abs_imm1          $A1EA (ai_any_unit_should_flee) {bytecode}, $02
  $A370  D8 81 A3                   JUMPF_abs              $A381
  $A373  A0 0F 00                   BYTE_LOADL_far         $000F
  $A376  B3                         PUSHL
  $A377  A0 0D 00                   BYTE_LOADL_far         $000D
  $A37A  B3                         PUSHL
  $A37B  3C                         PUSH_quick   ; inline operand = 12
  $A37C  E9 3C AE 06                CALL_abs_imm1          $AE3C (ai_move_to_safest_cell) {bytecode}, $06
  $A380  CF                         RETURN
 >$A381  A0 0D 00                   BYTE_LOADL_far         $000D
  $A384  B3                         PUSHL
  $A385  A0 0F 00                   BYTE_LOADL_far         $000F
  $A388  5D                         LOADR_qimm   ; inline operand = 13
  $A389  B5                         MULT
  $A38A  B4                         POPR
  $A38B  BB                         ADD
  $A38C  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A38F  BB                         ADD
  $A390  D3                         BYTE_DEREF
  $A391  56                         LOADR_qimm   ; inline operand = 6
  $A392  C0                         CMPEQ
  $A393  D8 97 A3                   JUMPF_abs              $A397
  $A396  CF                         RETURN
 >$A397  66                         PUSH_qimm   ; inline operand = 6
  $A398  A0 0F 00                   BYTE_LOADL_far         $000F
  $A39B  B3                         PUSHL
  $A39C  A0 0D 00                   BYTE_LOADL_far         $000D
  $A39F  B3                         PUSHL
  $A3A0  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $A3A4  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A3A7  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A3AA  B3                         PUSHL
  $A3AB  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A3AE  5D                         LOADR_qimm   ; inline operand = 13
  $A3AF  B5                         MULT
  $A3B0  B4                         POPR
  $A3B1  BB                         ADD
  $A3B2  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A3B5  BB                         ADD
  $A3B6  D3                         BYTE_DEREF
  $A3B7  5F                         LOADR_qimm   ; inline operand = 15
  $A3B8  DA                         AND
  $A3B9  D7 C3 A3                   JUMPT_abs              $A3C3
  $A3BC  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A3BF  D8 C3 A3                   JUMPF_abs              $A3C3
  $A3C2  CF                         RETURN
 >$A3C3  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A3C6  D7 EB A3                   JUMPT_abs              $A3EB
  $A3C9  81 FD                      LOADL_near             $FD
  $A3CB  7C                         ADD_qimm   ; inline operand = 12
  $A3CC  B0                         DEREF
  $A3CD  8C D0 07                   LOADR_imm2             $07D0
  $A3D0  C6                         UCMPLT
  $A3D1  D8 EB A3                   JUMPF_abs              $A3EB
  $A3D4  81 FD                      LOADL_near             $FD
  $A3D6  7C                         ADD_qimm   ; inline operand = 12
  $A3D7  B0                         DEREF
  $A3D8  B3                         PUSHL
  $A3D9  0C                         LOADL_quick   ; inline operand = 12
  $A3DA  7C                         ADD_qimm   ; inline operand = 12
  $A3DB  B0                         DEREF
  $A3DC  B4                         POPR
  $A3DD  C8                         UCMPGT
  $A3DE  D8 EB A3                   JUMPF_abs              $A3EB
  $A3E1  0C                         LOADL_quick   ; inline operand = 12
  $A3E2  72                         ADD_qimm   ; inline operand = 2
  $A3E3  D3                         BYTE_DEREF
  $A3E4  8C 80 00                   LOADR_imm2             $0080
  $A3E7  DA                         AND
  $A3E8  D7 03 A4                   JUMPT_abs              $A403
 >$A3EB  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A3EE  D7 14 A4                   JUMPT_abs              $A414
  $A3F1  0C                         LOADL_quick   ; inline operand = 12
  $A3F2  72                         ADD_qimm   ; inline operand = 2
  $A3F3  D3                         BYTE_DEREF
  $A3F4  8C 80 00                   LOADR_imm2             $0080
  $A3F7  DA                         AND
  $A3F8  D7 03 A4                   JUMPT_abs              $A403
  $A3FB  A5 07 7D                   BYTE_LOADL_abs         $7D07
  $A3FE  51                         LOADR_qimm   ; inline operand = 1
  $A3FF  C0                         CMPEQ
  $A400  D8 14 A4                   JUMPF_abs              $A414
 >$A403  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A406  5F                         LOADR_qimm   ; inline operand = 15
  $A407  DA                         AND
  $A408  B3                         PUSHL
  $A409  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A40C  54                         LOADR_qimm   ; inline operand = 4
  $A40D  BE                         URSHIFT
  $A40E  B3                         PUSHL
  $A40F  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A413  CF                         RETURN
 >$A414  61                         PUSH_qimm   ; inline operand = 1
  $A415  A0 0F 00                   BYTE_LOADL_far         $000F
  $A418  B3                         PUSHL
  $A419  A0 0D 00                   BYTE_LOADL_far         $000D
  $A41C  B3                         PUSHL
  $A41D  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A421  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A424  60                         PUSH_qimm   ; inline operand = 0
  $A425  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A428  B3                         PUSHL
  $A429  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A42C  B3                         PUSHL
  $A42D  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $A431  D8 60 A4                   JUMPF_abs              $A460
  $A434  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A437  D8 40 A4                   JUMPF_abs              $A440
  $A43A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A43D  D7 60 A4                   JUMPT_abs              $A460
 >$A440  62                         PUSH_qimm   ; inline operand = 2
  $A441  A0 0F 00                   BYTE_LOADL_far         $000F
  $A444  B3                         PUSHL
  $A445  A0 0D 00                   BYTE_LOADL_far         $000D
  $A448  B3                         PUSHL
  $A449  E9 D0 AD 06                CALL_abs_imm1          $ADD0 (has_adjacent_ally) {bytecode}, $06
  $A44D  D7 60 A4                   JUMPT_abs              $A460
  $A450  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A453  B3                         PUSHL
  $A454  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A457  B3                         PUSHL
  $A458  E9 03 A0 04                CALL_abs_imm1          $A003 (has_adjacent_enemy) {bytecode}, $04
  $A45C  D8 60 A4                   JUMPF_abs              $A460
  $A45F  CF                         RETURN
 >$A460  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A463  D7 76 A4                   JUMPT_abs              $A476
  $A466  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A469  B3                         PUSHL
  $A46A  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A46D  B3                         PUSHL
  $A46E  E9 73 A0 04                CALL_abs_imm1          $A073 (find_two_step_attack) {bytecode}, $04
  $A472  D8 76 A4                   JUMPF_abs              $A476
  $A475  CF                         RETURN
 >$A476  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A479  D7 91 A4                   JUMPT_abs              $A491
  $A47C  A0 0D 00                   BYTE_LOADL_far         $000D
  $A47F  B3                         PUSHL
  $A480  A0 0F 00                   BYTE_LOADL_far         $000F
  $A483  5D                         LOADR_qimm   ; inline operand = 13
  $A484  B5                         MULT
  $A485  B4                         POPR
  $A486  BB                         ADD
  $A487  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A48A  BB                         ADD
  $A48B  D3                         BYTE_DEREF
  $A48C  51                         LOADR_qimm   ; inline operand = 1
  $A48D  C0                         CMPEQ
  $A48E  D8 9E A4                   JUMPF_abs              $A49E
 >$A491  A0 0F 00                   BYTE_LOADL_far         $000F
  $A494  B3                         PUSHL
  $A495  A0 0D 00                   BYTE_LOADL_far         $000D
  $A498  B3                         PUSHL
  $A499  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A49D  CF                         RETURN
 >$A49E  CF                         RETURN

; ============================================================
; sub $A49F   (frame_off=-12, body @ $A4A4)
; ============================================================
  $A4A4  0C                         LOADL_quick   ; inline operand = 12
  $A4A5  8F 12                      BYTE_ADD_imm1          +18
  $A4A7  D3                         BYTE_DEREF
  $A4A8  54                         LOADR_qimm   ; inline operand = 4
  $A4A9  BE                         URSHIFT
  $A4AA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A4AD  0C                         LOADL_quick   ; inline operand = 12
  $A4AE  8F 12                      BYTE_ADD_imm1          +18
  $A4B0  D3                         BYTE_DEREF
  $A4B1  5F                         LOADR_qimm   ; inline operand = 15
  $A4B2  DA                         AND
  $A4B3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A4B6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4B9  B3                         PUSHL
  $A4BA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4BD  B3                         PUSHL
  $A4BE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4C1  B3                         PUSHL
  $A4C2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4C5  B3                         PUSHL
  $A4C6  E9 AE 8F 08                CALL_abs_imm1          $8FAE (count_attackable_adjacent) {native}, $08
  $A4CA  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A4CD  0C                         LOADL_quick   ; inline operand = 12
  $A4CE  7C                         ADD_qimm   ; inline operand = 12
  $A4CF  B0                         DEREF
  $A4D0  27                         STORE_quick   ; inline operand = 7
  $A4D1  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A4D4  B3                         PUSHL
  $A4D5  3C                         PUSH_quick   ; inline operand = 12
  $A4D6  8E 12 AD                   PUSH_imm2              $AD12
  $A4D9  8E EE 00                   PUSH_imm2              $00EE
  $A4DC  62                         PUSH_qimm   ; inline operand = 2
  $A4DD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A4E1  D8 EA A4                   JUMPF_abs              $A4EA
  $A4E4  8A 20 03                   LOADL_imm2             $0320
  $A4E7  D6 ED A4                   JUMP_abs               $A4ED
 >$A4EA  8A F4 01                   LOADL_imm2             $01F4
 >$A4ED  B4                         POPR
  $A4EE  B5                         MULT
  $A4EF  26                         STORE_quick   ; inline operand = 6
  $A4F0  07                         LOADL_quick   ; inline operand = 7
  $A4F1  8B 64                      BYTE_LOADR_imm1        +100
  $A4F3  C6                         UCMPLT
  $A4F4  D8 1E A5                   JUMPF_abs              $A51E
  $A4F7  3C                         PUSH_quick   ; inline operand = 12
  $A4F8  8E 2B A8                   PUSH_imm2              $A82B
  $A4FB  8E F4 00                   PUSH_imm2              $00F4
  $A4FE  62                         PUSH_qimm   ; inline operand = 2
  $A4FF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A503  5C                         LOADR_qimm   ; inline operand = 12
  $A504  DA                         AND
  $A505  D7 1C A5                   JUMPT_abs              $A51C
  $A508  8D 64                      BYTE_PUSH_imm1         +100
  $A50A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A50E  8B 32                      BYTE_LOADR_imm1        +50
  $A510  C6                         UCMPLT
  $A511  D8 18 A5                   JUMPF_abs              $A518
  $A514  41                         LOADL_qimm   ; inline operand = 1
  $A515  D6 19 A5                   JUMP_abs               $A519
 >$A518  40                         LOADL_qimm   ; inline operand = 0
 >$A519  D8 1E A5                   JUMPF_abs              $A51E
 >$A51C  41                         LOADL_qimm   ; inline operand = 1
  $A51D  CF                         RETURN
 >$A51E  07                         LOADL_quick   ; inline operand = 7
  $A51F  16                         LOADR_quick   ; inline operand = 6
  $A520  C6                         UCMPLT
  $A521  D8 85 A5                   JUMPF_abs              $A585
  $A524  40                         LOADL_qimm   ; inline operand = 0
  $A525  D6 7A A5                   JUMP_abs               $A57A
 >$A528  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A52B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A52E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A531  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A534  60                         PUSH_qimm   ; inline operand = 0
  $A535  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A538  B3                         PUSHL
  $A539  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A53C  B3                         PUSHL
  $A53D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A540  B3                         PUSHL
  $A541  E9 82 96 08                CALL_abs_imm1          $9682 {native}, $08
  $A545  D8 76 A5                   JUMPF_abs              $A576
  $A548  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A54B  B3                         PUSHL
  $A54C  DE FB FF                   LEAL_far               $FFFB
  $A54F  B3                         PUSHL
  $A550  DE FC FF                   LEAL_far               $FFFC
  $A553  B3                         PUSHL
  $A554  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A558  D8 76 A5                   JUMPF_abs              $A576
  $A55B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A55E  B3                         PUSHL
  $A55F  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A562  B3                         PUSHL
  $A563  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $A567  28                         STORE_quick   ; inline operand = 8
  $A568  07                         LOADL_quick   ; inline operand = 7
  $A569  53                         LOADR_qimm   ; inline operand = 3
  $A56A  B5                         MULT
  $A56B  B3                         PUSHL
  $A56C  08                         LOADL_quick   ; inline operand = 8
  $A56D  7C                         ADD_qimm   ; inline operand = 12
  $A56E  B0                         DEREF
  $A56F  B4                         POPR
  $A570  C8                         UCMPGT
  $A571  D8 76 A5                   JUMPF_abs              $A576
  $A574  41                         LOADL_qimm   ; inline operand = 1
  $A575  CF                         RETURN
 >$A576  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A579  D0                         INC
 >$A57A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A57D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A580  56                         LOADR_qimm   ; inline operand = 6
  $A581  C6                         UCMPLT
  $A582  D7 28 A5                   JUMPT_abs              $A528
 >$A585  40                         LOADL_qimm   ; inline operand = 0
  $A586  CF                         RETURN

; ============================================================
; sub $A587   (frame_off=-8, body @ $A58C)
; ============================================================
  $A58C  0D                         LOADL_quick   ; inline operand = 13
  $A58D  8F 12                      BYTE_ADD_imm1          +18
  $A58F  D3                         BYTE_DEREF
  $A590  54                         LOADR_qimm   ; inline operand = 4
  $A591  BE                         URSHIFT
  $A592  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A595  0D                         LOADL_quick   ; inline operand = 13
  $A596  8F 12                      BYTE_ADD_imm1          +18
  $A598  D3                         BYTE_DEREF
  $A599  5F                         LOADR_qimm   ; inline operand = 15
  $A59A  DA                         AND
  $A59B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A59E  3D                         PUSH_quick   ; inline operand = 13
  $A59F  8E 2B A8                   PUSH_imm2              $A82B
  $A5A2  8E F4 00                   PUSH_imm2              $00F4
  $A5A5  62                         PUSH_qimm   ; inline operand = 2
  $A5A6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A5AA  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A5AD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A5B0  53                         LOADR_qimm   ; inline operand = 3
  $A5B1  DA                         AND
  $A5B2  D8 B9 A5                   JUMPF_abs              $A5B9
  $A5B5  42                         LOADL_qimm   ; inline operand = 2
  $A5B6  D6 BA A5                   JUMP_abs               $A5BA
 >$A5B9  40                         LOADL_qimm   ; inline operand = 0
 >$A5BA  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A5BD  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5C0  51                         LOADR_qimm   ; inline operand = 1
  $A5C1  C0                         CMPEQ
  $A5C2  D8 C9 A5                   JUMPF_abs              $A5C9
  $A5C5  44                         LOADL_qimm   ; inline operand = 4
  $A5C6  D6 CB A5                   JUMP_abs               $A5CB
 >$A5C9  89 10                      BYTE_LOADL_imm1        +16
 >$A5CB  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A5CE  60                         PUSH_qimm   ; inline operand = 0
  $A5CF  3D                         PUSH_quick   ; inline operand = 13
  $A5D0  8E F5 A7                   PUSH_imm2              $A7F5
  $A5D3  8E F4 00                   PUSH_imm2              $00F4
  $A5D6  62                         PUSH_qimm   ; inline operand = 2
  $A5D7  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A5DB  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A5DE  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5E1  51                         LOADR_qimm   ; inline operand = 1
  $A5E2  DA                         AND
  $A5E3  D7 F5 A5                   JUMPT_abs              $A5F5
  $A5E6  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5E9  51                         LOADR_qimm   ; inline operand = 1
  $A5EA  BE                         URSHIFT
  $A5EB  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $A5EE  BB                         ADD
  $A5EF  D3                         BYTE_DEREF
  $A5F0  53                         LOADR_qimm   ; inline operand = 3
  $A5F1  C0                         CMPEQ
  $A5F2  D7 0B A6                   JUMPT_abs              $A60B
 >$A5F5  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5F8  51                         LOADR_qimm   ; inline operand = 1
  $A5F9  DA                         AND
  $A5FA  51                         LOADR_qimm   ; inline operand = 1
  $A5FB  C0                         CMPEQ
  $A5FC  D8 18 A6                   JUMPF_abs              $A618
  $A5FF  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A602  B3                         PUSHL
  $A603  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $A606  B4                         POPR
  $A607  DA                         AND
  $A608  D8 18 A6                   JUMPF_abs              $A618
 >$A60B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A60E  B3                         PUSHL
  $A60F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A612  B3                         PUSHL
  $A613  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A617  CF                         RETURN
 >$A618  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A61B  B3                         PUSHL
  $A61C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A61F  5D                         LOADR_qimm   ; inline operand = 13
  $A620  B5                         MULT
  $A621  B4                         POPR
  $A622  BB                         ADD
  $A623  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A626  BB                         ADD
  $A627  D3                         BYTE_DEREF
  $A628  8B 20                      BYTE_LOADR_imm1        +32
  $A62A  DA                         AND
  $A62B  D8 DC A6                   JUMPF_abs              $A6DC
  $A62E  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A631  B3                         PUSHL
  $A632  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A635  B3                         PUSHL
  $A636  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A639  B3                         PUSHL
  $A63A  E9 D0 AD 06                CALL_abs_imm1          $ADD0 (has_adjacent_ally) {bytecode}, $06
  $A63E  D8 78 A6                   JUMPF_abs              $A678
  $A641  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A644  59                         LOADR_qimm   ; inline operand = 9
  $A645  B5                         MULT
  $A646  8C F9 7B                   LOADR_imm2             $7BF9
  $A649  BB                         ADD
  $A64A  B0                         DEREF
  $A64B  7C                         ADD_qimm   ; inline operand = 12
  $A64C  B0                         DEREF
  $A64D  8C E8 03                   LOADR_imm2             $03E8
  $A650  C6                         UCMPLT
  $A651  D8 78 A6                   JUMPF_abs              $A678
  $A654  0D                         LOADL_quick   ; inline operand = 13
  $A655  7C                         ADD_qimm   ; inline operand = 12
  $A656  B0                         DEREF
  $A657  8C B8 0B                   LOADR_imm2             $0BB8
  $A65A  C8                         UCMPGT
  $A65B  D8 78 A6                   JUMPF_abs              $A678
  $A65E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A661  B3                         PUSHL
  $A662  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A665  B3                         PUSHL
  $A666  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A66A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A66D  59                         LOADR_qimm   ; inline operand = 9
  $A66E  B5                         MULT
  $A66F  8C F9 7B                   LOADR_imm2             $7BF9
  $A672  BB                         ADD
  $A673  B0                         DEREF
  $A674  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $A677  CF                         RETURN
 >$A678  3D                         PUSH_quick   ; inline operand = 13
  $A679  E9 54 B1 02                CALL_abs_imm1          $B154 (ai_move_toward_target) {bytecode}, $02
  $A67D  D8 81 A6                   JUMPF_abs              $A681
  $A680  CF                         RETURN
 >$A681  40                         LOADL_qimm   ; inline operand = 0
  $A682  D6 D1 A6                   JUMP_abs               $A6D1
 >$A685  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A688  B3                         PUSHL
  $A689  A5 26 7C                   BYTE_LOADL_abs         $7C26 (hazard_param_b)
  $A68C  B3                         PUSHL
  $A68D  E9 78 B6 04                CALL_abs_imm1          $B678 (remap_dir_by_wind) {bytecode}, $04
  $A691  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A694  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A697  B3                         PUSHL
  $A698  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A69B  B3                         PUSHL
  $A69C  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A6A0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A6A3  B3                         PUSHL
  $A6A4  8E 12 7D                   PUSH_imm2              $7D12 (melee_target_row)
  $A6A7  8E 11 7D                   PUSH_imm2              $7D11 (melee_target_col)
  $A6AA  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A6AE  D8 CD A6                   JUMPF_abs              $A6CD
  $A6B1  0D                         LOADL_quick   ; inline operand = 13
  $A6B2  8F 11                      BYTE_ADD_imm1          +17
  $A6B4  D3                         BYTE_DEREF
  $A6B5  B3                         PUSHL
  $A6B6  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $A6B9  B3                         PUSHL
  $A6BA  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $A6BD  B3                         PUSHL
  $A6BE  8E BC A8                   PUSH_imm2              $A8BC
  $A6C1  8E F4 00                   PUSH_imm2              $00F4
  $A6C4  62                         PUSH_qimm   ; inline operand = 2
  $A6C5  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A6C9  D7 CD A6                   JUMPT_abs              $A6CD
  $A6CC  CF                         RETURN
 >$A6CD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A6D0  D0                         INC
 >$A6D1  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A6D4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A6D7  56                         LOADR_qimm   ; inline operand = 6
  $A6D8  C6                         UCMPLT
  $A6D9  D7 85 A6                   JUMPT_abs              $A685
 >$A6DC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6DF  B3                         PUSHL
  $A6E0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A6E3  5D                         LOADR_qimm   ; inline operand = 13
  $A6E4  B5                         MULT
  $A6E5  B4                         POPR
  $A6E6  BB                         ADD
  $A6E7  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A6EA  BB                         ADD
  $A6EB  D3                         BYTE_DEREF
  $A6EC  56                         LOADR_qimm   ; inline operand = 6
  $A6ED  C0                         CMPEQ
  $A6EE  D7 17 A7                   JUMPT_abs              $A717
  $A6F1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A6F4  B3                         PUSHL
  $A6F5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6F8  B3                         PUSHL
  $A6F9  3D                         PUSH_quick   ; inline operand = 13
  $A6FA  E9 10 AF 06                CALL_abs_imm1          $AF10 (ai_evaluate_attack) {bytecode}, $06
  $A6FE  D8 17 A7                   JUMPF_abs              $A717
  $A701  3D                         PUSH_quick   ; inline operand = 13
  $A702  E9 9F A4 02                CALL_abs_imm1          $A49F (ai_should_retreat) {bytecode}, $02
  $A706  D7 17 A7                   JUMPT_abs              $A717
  $A709  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A70C  B3                         PUSHL
  $A70D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A710  B3                         PUSHL
  $A711  3D                         PUSH_quick   ; inline operand = 13
  $A712  E9 3C AE 06                CALL_abs_imm1          $AE3C (ai_move_to_safest_cell) {bytecode}, $06
  $A716  CF                         RETURN
 >$A717  3D                         PUSH_quick   ; inline operand = 13
  $A718  8E 12 AD                   PUSH_imm2              $AD12
  $A71B  8E EE 00                   PUSH_imm2              $00EE
  $A71E  62                         PUSH_qimm   ; inline operand = 2
  $A71F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A723  D8 4B A7                   JUMPF_abs              $A74B
  $A726  0D                         LOADL_quick   ; inline operand = 13
  $A727  B0                         DEREF
  $A728  D8 4B A7                   JUMPF_abs              $A74B
  $A72B  0D                         LOADL_quick   ; inline operand = 13
  $A72C  7C                         ADD_qimm   ; inline operand = 12
  $A72D  B0                         DEREF
  $A72E  8C B8 0B                   LOADR_imm2             $0BB8
  $A731  C6                         UCMPLT
  $A732  D7 54 A7                   JUMPT_abs              $A754
  $A735  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A738  B3                         PUSHL
  $A739  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $A73C  B4                         POPR
  $A73D  C6                         UCMPLT
  $A73E  D8 4B A7                   JUMPF_abs              $A74B
  $A741  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A744  E9 F5 81 02                CALL_abs_imm1          $81F5 (is_field16_bit4) {native}, $02
  $A748  D8 54 A7                   JUMPF_abs              $A754
 >$A74B  0D                         LOADL_quick   ; inline operand = 13
  $A74C  7C                         ADD_qimm   ; inline operand = 12
  $A74D  B0                         DEREF
  $A74E  8B 64                      BYTE_LOADR_imm1        +100
  $A750  C6                         UCMPLT
  $A751  D8 61 A7                   JUMPF_abs              $A761
 >$A754  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A757  B3                         PUSHL
  $A758  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A75B  B3                         PUSHL
  $A75C  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $A760  CF                         RETURN
 >$A761  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A764  D5 FF FF 08 00 88 A7 7B A7 7B A7 88 ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 1=>$A77B 2=>$A77B 3=>$A788 4=>$A789 5=>$A788 6=>$A788 7=>$A788 8=>$A789 default=>$A788
 >$A77B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A77E  B3                         PUSHL
  $A77F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A782  B3                         PUSHL
  $A783  3D                         PUSH_quick   ; inline operand = 13
  $A784  E9 1E A3 06                CALL_abs_imm1          $A31E (ai_decide_movement) {bytecode}, $06
 >$A788  CF                         RETURN
 >$A789  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A78C  B3                         PUSHL
  $A78D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A790  B3                         PUSHL
  $A791  3D                         PUSH_quick   ; inline operand = 13
  $A792  E9 29 A2 06                CALL_abs_imm1          $A229 (ai_handle_duel_or_move) {bytecode}, $06
  $A796  D6 88 A7                   JUMP_abs               $A788

; ============================================================
; sub $A799   (frame_off=+0, body @ $A79E)
; ============================================================
  $A79E  8E AA A5                   PUSH_imm2              $A5AA
  $A7A1  8E F4 00                   PUSH_imm2              $00F4
  $A7A4  62                         PUSH_qimm   ; inline operand = 2
  $A7A5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A7A9  61                         PUSH_qimm   ; inline operand = 1
  $A7AA  61                         PUSH_qimm   ; inline operand = 1
  $A7AB  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A7AF  62                         PUSH_qimm   ; inline operand = 2
  $A7B0  3C                         PUSH_quick   ; inline operand = 12
  $A7B1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A7B5  B3                         PUSHL
  $A7B6  8E 3C BC                   PUSH_imm2              $BC3C
  $A7B9  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7BD  63                         PUSH_qimm   ; inline operand = 3
  $A7BE  3C                         PUSH_quick   ; inline operand = 12
  $A7BF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A7C3  B3                         PUSHL
  $A7C4  8E 40 BC                   PUSH_imm2              $BC40
  $A7C7  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7CB  8E 47 BC                   PUSH_imm2              $BC47 (msg_strategy)
  $A7CE  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A7D2  CF                         RETURN

; ============================================================
; sub $A7D3   (frame_off=-1, body @ $A7D8)
; ============================================================
  $A7D8  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7DB  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $A7DE  A0 0D 00                   BYTE_LOADL_far         $000D
  $A7E1  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $A7E4  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7E7  B3                         PUSHL
  $A7E8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A7EB  5D                         LOADR_qimm   ; inline operand = 13
  $A7EC  B5                         MULT
  $A7ED  B4                         POPR
  $A7EE  BB                         ADD
  $A7EF  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A7F2  BB                         ADD
  $A7F3  D3                         BYTE_DEREF
  $A7F4  51                         LOADR_qimm   ; inline operand = 1
  $A7F5  C0                         CMPEQ
  $A7F6  D7 FD A7                   JUMPT_abs              $A7FD
  $A7F9  61                         PUSH_qimm   ; inline operand = 1
  $A7FA  D6 FE A7                   JUMP_abs               $A7FE
 >$A7FD  60                         PUSH_qimm   ; inline operand = 0
 >$A7FE  8E 14 B0                   PUSH_imm2              $B014
  $A801  8E EE 00                   PUSH_imm2              $00EE
  $A804  62                         PUSH_qimm   ; inline operand = 2
  $A805  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A809  CF                         RETURN

; ============================================================
; sub $A80A   (frame_off=-9, body @ $A80F)
; ============================================================
  $A80F  3C                         PUSH_quick   ; inline operand = 12
  $A810  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $A814  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A817  0C                         LOADL_quick   ; inline operand = 12
  $A818  7C                         ADD_qimm   ; inline operand = 12
  $A819  B0                         DEREF
  $A81A  2A                         STORE_quick   ; inline operand = 10
  $A81B  40                         LOADL_qimm   ; inline operand = 0
  $A81C  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $A81F  40                         LOADL_qimm   ; inline operand = 0
  $A820  D6 99 A8                   JUMP_abs               $A899
 >$A823  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A826  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $A829  BB                         ADD
  $A82A  D3                         BYTE_DEREF
  $A82B  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A82E  0C                         LOADL_quick   ; inline operand = 12
  $A82F  8F 12                      BYTE_ADD_imm1          +18
  $A831  D3                         BYTE_DEREF
  $A832  54                         LOADR_qimm   ; inline operand = 4
  $A833  BE                         URSHIFT
  $A834  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A837  0C                         LOADL_quick   ; inline operand = 12
  $A838  8F 12                      BYTE_ADD_imm1          +18
  $A83A  D3                         BYTE_DEREF
  $A83B  5F                         LOADR_qimm   ; inline operand = 15
  $A83C  DA                         AND
  $A83D  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A840  61                         PUSH_qimm   ; inline operand = 1
  $A841  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A844  B3                         PUSHL
  $A845  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A848  B3                         PUSHL
  $A849  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A84C  B3                         PUSHL
  $A84D  E9 82 96 08                CALL_abs_imm1          $9682 {native}, $08
  $A851  D8 95 A8                   JUMPF_abs              $A895
  $A854  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A857  B3                         PUSHL
  $A858  DE F9 FF                   LEAL_far               $FFF9
  $A85B  B3                         PUSHL
  $A85C  DE FA FF                   LEAL_far               $FFFA
  $A85F  B3                         PUSHL
  $A860  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A864  D8 95 A8                   JUMPF_abs              $A895
  $A867  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A86A  B3                         PUSHL
  $A86B  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A86E  B3                         PUSHL
  $A86F  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $A873  2B                         STORE_quick   ; inline operand = 11
  $A874  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A877  51                         LOADR_qimm   ; inline operand = 1
  $A878  BE                         URSHIFT
  $A879  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $A87C  BB                         ADD
  $A87D  D3                         BYTE_DEREF
  $A87E  52                         LOADR_qimm   ; inline operand = 2
  $A87F  C0                         CMPEQ
  $A880  D7 8F A8                   JUMPT_abs              $A88F
  $A883  0A                         LOADL_quick   ; inline operand = 10
  $A884  53                         LOADR_qimm   ; inline operand = 3
  $A885  B5                         MULT
  $A886  B3                         PUSHL
  $A887  0B                         LOADL_quick   ; inline operand = 11
  $A888  7C                         ADD_qimm   ; inline operand = 12
  $A889  B0                         DEREF
  $A88A  B4                         POPR
  $A88B  C6                         UCMPLT
  $A88C  D8 95 A8                   JUMPF_abs              $A895
 >$A88F  0B                         LOADL_quick   ; inline operand = 11
  $A890  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $A893  41                         LOADL_qimm   ; inline operand = 1
  $A894  CF                         RETURN
 >$A895  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A898  D0                         INC
 >$A899  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A89C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A89F  56                         LOADR_qimm   ; inline operand = 6
  $A8A0  C6                         UCMPLT
  $A8A1  D7 23 A8                   JUMPT_abs              $A823
  $A8A4  40                         LOADL_qimm   ; inline operand = 0
  $A8A5  CF                         RETURN

; ============================================================
; sub $A8A6   (frame_off=-3, body @ $A8AB)
; ============================================================
  $A8AB  0C                         LOADL_quick   ; inline operand = 12
  $A8AC  8F 12                      BYTE_ADD_imm1          +18
  $A8AE  D3                         BYTE_DEREF
  $A8AF  54                         LOADR_qimm   ; inline operand = 4
  $A8B0  BE                         URSHIFT
  $A8B1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A8B4  0C                         LOADL_quick   ; inline operand = 12
  $A8B5  8F 12                      BYTE_ADD_imm1          +18
  $A8B7  D3                         BYTE_DEREF
  $A8B8  5F                         LOADR_qimm   ; inline operand = 15
  $A8B9  DA                         AND
  $A8BA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A8BD  A0 0D 00                   BYTE_LOADL_far         $000D
  $A8C0  51                         LOADR_qimm   ; inline operand = 1
  $A8C1  C0                         CMPEQ
  $A8C2  D8 C9 A8                   JUMPF_abs              $A8C9
  $A8C5  44                         LOADL_qimm   ; inline operand = 4
  $A8C6  D6 CB A8                   JUMP_abs               $A8CB
 >$A8C9  89 10                      BYTE_LOADL_imm1        +16
 >$A8CB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A8CE  A5 5F 7F                   BYTE_LOADL_abs         $7F5F
  $A8D1  D8 65 A9                   JUMPF_abs              $A965
  $A8D4  A0 0D 00                   BYTE_LOADL_far         $000D
  $A8D7  51                         LOADR_qimm   ; inline operand = 1
  $A8D8  BE                         URSHIFT
  $A8D9  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $A8DC  BB                         ADD
  $A8DD  D3                         BYTE_DEREF
  $A8DE  53                         LOADR_qimm   ; inline operand = 3
  $A8DF  C0                         CMPEQ
  $A8E0  D7 63 A9                   JUMPT_abs              $A963
  $A8E3  3C                         PUSH_quick   ; inline operand = 12
  $A8E4  E9 9F A4 02                CALL_abs_imm1          $A49F (ai_should_retreat) {bytecode}, $02
  $A8E8  D7 63 A9                   JUMPT_abs              $A963
  $A8EB  3C                         PUSH_quick   ; inline operand = 12
  $A8EC  8E 12 AD                   PUSH_imm2              $AD12
  $A8EF  8E EE 00                   PUSH_imm2              $00EE
  $A8F2  62                         PUSH_qimm   ; inline operand = 2
  $A8F3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A8F7  D7 1D A9                   JUMPT_abs              $A91D
  $A8FA  A0 0D 00                   BYTE_LOADL_far         $000D
  $A8FD  51                         LOADR_qimm   ; inline operand = 1
  $A8FE  DA                         AND
  $A8FF  D7 1D A9                   JUMPT_abs              $A91D
  $A902  A0 0D 00                   BYTE_LOADL_far         $000D
  $A905  B3                         PUSHL
  $A906  3C                         PUSH_quick   ; inline operand = 12
  $A907  E9 19 B2 04                CALL_abs_imm1          $B219 (apply_battle_ploy) {bytecode}, $04
  $A90B  D8 1D A9                   JUMPF_abs              $A91D
  $A90E  A0 0D 00                   BYTE_LOADL_far         $000D
  $A911  51                         LOADR_qimm   ; inline operand = 1
  $A912  BE                         URSHIFT
  $A913  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $A916  BB                         ADD
  $A917  D3                         BYTE_DEREF
  $A918  54                         LOADR_qimm   ; inline operand = 4
  $A919  C0                         CMPEQ
  $A91A  D7 63 A9                   JUMPT_abs              $A963
 >$A91D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A920  B3                         PUSHL
  $A921  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A924  5D                         LOADR_qimm   ; inline operand = 13
  $A925  B5                         MULT
  $A926  B4                         POPR
  $A927  BB                         ADD
  $A928  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A92B  BB                         ADD
  $A92C  D3                         BYTE_DEREF
  $A92D  8B 20                      BYTE_LOADR_imm1        +32
  $A92F  DA                         AND
  $A930  D8 4D A9                   JUMPF_abs              $A94D
  $A933  3C                         PUSH_quick   ; inline operand = 12
  $A934  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A937  B3                         PUSHL
  $A938  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A93B  B3                         PUSHL
  $A93C  E9 CE B5 06                CALL_abs_imm1          $B5CE (all_adjacent_blocked) {bytecode}, $06
  $A940  D8 4D A9                   JUMPF_abs              $A94D
  $A943  0C                         LOADL_quick   ; inline operand = 12
  $A944  7C                         ADD_qimm   ; inline operand = 12
  $A945  B0                         DEREF
  $A946  8C B8 0B                   LOADR_imm2             $0BB8
  $A949  C6                         UCMPLT
  $A94A  D7 63 A9                   JUMPT_abs              $A963
 >$A94D  A0 0D 00                   BYTE_LOADL_far         $000D
  $A950  51                         LOADR_qimm   ; inline operand = 1
  $A951  DA                         AND
  $A952  51                         LOADR_qimm   ; inline operand = 1
  $A953  C0                         CMPEQ
  $A954  D8 65 A9                   JUMPF_abs              $A965
  $A957  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A95A  B3                         PUSHL
  $A95B  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $A95E  B4                         POPR
  $A95F  DA                         AND
  $A960  D8 65 A9                   JUMPF_abs              $A965
 >$A963  41                         LOADL_qimm   ; inline operand = 1
  $A964  CF                         RETURN
 >$A965  40                         LOADL_qimm   ; inline operand = 0
  $A966  CF                         RETURN

; ============================================================
; sub $A967   (frame_off=-1, body @ $A96C)
; ============================================================
  $A96C  A0 0D 00                   BYTE_LOADL_far         $000D
  $A96F  53                         LOADR_qimm   ; inline operand = 3
  $A970  C1                         CMPNE
  $A971  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A974  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A977  B3                         PUSHL
  $A978  A0 0B 00                   BYTE_LOADL_far         $000B
  $A97B  B3                         PUSHL
  $A97C  8E 29 B2                   PUSH_imm2              $B229
  $A97F  8E EE 00                   PUSH_imm2              $00EE
  $A982  62                         PUSH_qimm   ; inline operand = 2
  $A983  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A987  A0 0D 00                   BYTE_LOADL_far         $000D
  $A98A  A9 0C 7D                   BYTE_STORE_abs         $7D0C (battle_action_type)
  $A98D  A0 0F 00                   BYTE_LOADL_far         $000F
  $A990  B3                         PUSHL
  $A991  A0 11 00                   BYTE_LOADL_far         $0011
  $A994  B3                         PUSHL
  $A995  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
  $A999  CF                         RETURN

; ============================================================
; sub $A99A   (frame_off=-2, body @ $A99F)
; ============================================================
  $A99F  3C                         PUSH_quick   ; inline operand = 12
  $A9A0  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $A9A4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9A7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9AA  B3                         PUSHL
  $A9AB  3C                         PUSH_quick   ; inline operand = 12
  $A9AC  E9 A6 A8 04                CALL_abs_imm1          $A8A6 (ai_consider_special) {bytecode}, $04
  $A9B0  D8 D9 A9                   JUMPF_abs              $A9D9
  $A9B3  3C                         PUSH_quick   ; inline operand = 12
  $A9B4  8E 12 AD                   PUSH_imm2              $AD12
  $A9B7  8E EE 00                   PUSH_imm2              $00EE
  $A9BA  62                         PUSH_qimm   ; inline operand = 2
  $A9BB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A9BF  D8 C6 A9                   JUMPF_abs              $A9C6
  $A9C2  49                         LOADL_qimm   ; inline operand = 9
  $A9C3  D6 C7 A9                   JUMP_abs               $A9C7
 >$A9C6  4A                         LOADL_qimm   ; inline operand = 10
 >$A9C7  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A9CA  8E EC 00                   PUSH_imm2              $00EC
  $A9CD  61                         PUSH_qimm   ; inline operand = 1
  $A9CE  60                         PUSH_qimm   ; inline operand = 0
  $A9CF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9D2  B3                         PUSHL
  $A9D3  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $A9D7  41                         LOADL_qimm   ; inline operand = 1
  $A9D8  CF                         RETURN
 >$A9D9  A0 0D 00                   BYTE_LOADL_far         $000D
  $A9DC  B3                         PUSHL
  $A9DD  A0 0F 00                   BYTE_LOADL_far         $000F
  $A9E0  5D                         LOADR_qimm   ; inline operand = 13
  $A9E1  B5                         MULT
  $A9E2  B4                         POPR
  $A9E3  BB                         ADD
  $A9E4  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A9E7  BB                         ADD
  $A9E8  D3                         BYTE_DEREF
  $A9E9  8B 20                      BYTE_LOADR_imm1        +32
  $A9EB  DA                         AND
  $A9EC  D8 0D AA                   JUMPF_abs              $AA0D
  $A9EF  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $A9F2  D7 FD A9                   JUMPT_abs              $A9FD
  $A9F5  3C                         PUSH_quick   ; inline operand = 12
  $A9F6  E9 0A A8 02                CALL_abs_imm1          $A80A (ai_find_charge_target) {bytecode}, $02
  $A9FA  D8 0D AA                   JUMPF_abs              $AA0D
 >$A9FD  8E EC 00                   PUSH_imm2              $00EC
  $AA00  65                         PUSH_qimm   ; inline operand = 5
  $AA01  64                         PUSH_qimm   ; inline operand = 4
  $AA02  65                         PUSH_qimm   ; inline operand = 5
  $AA03  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $AA07  40                         LOADL_qimm   ; inline operand = 0
  $AA08  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $AA0B  41                         LOADL_qimm   ; inline operand = 1
  $AA0C  CF                         RETURN
 >$AA0D  40                         LOADL_qimm   ; inline operand = 0
  $AA0E  CF                         RETURN

; ============================================================
; sub $AA0F   (frame_off=-12, body @ $AA14)
; ============================================================
  $AA14  61                         PUSH_qimm   ; inline operand = 1
  $AA15  A0 0F 00                   BYTE_LOADL_far         $000F
  $AA18  B3                         PUSHL
  $AA19  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA1C  B3                         PUSHL
  $AA1D  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $AA21  D8 39 AB                   JUMPF_abs              $AB39
  $AA24  3C                         PUSH_quick   ; inline operand = 12
  $AA25  8E 2B A8                   PUSH_imm2              $A82B
  $AA28  8E F4 00                   PUSH_imm2              $00F4
  $AA2B  62                         PUSH_qimm   ; inline operand = 2
  $AA2C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AA30  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AA33  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AA36  53                         LOADR_qimm   ; inline operand = 3
  $AA37  DA                         AND
  $AA38  D8 3F AA                   JUMPF_abs              $AA3F
  $AA3B  40                         LOADL_qimm   ; inline operand = 0
  $AA3C  D6 40 AA                   JUMP_abs               $AA40
 >$AA3F  42                         LOADL_qimm   ; inline operand = 2
 >$AA40  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AA43  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AA46  53                         LOADR_qimm   ; inline operand = 3
  $AA47  DA                         AND
  $AA48  D8 4F AA                   JUMPF_abs              $AA4F
  $AA4B  42                         LOADL_qimm   ; inline operand = 2
  $AA4C  D6 50 AA                   JUMP_abs               $AA50
 >$AA4F  40                         LOADL_qimm   ; inline operand = 0
 >$AA50  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AA53  0C                         LOADL_quick   ; inline operand = 12
  $AA54  7C                         ADD_qimm   ; inline operand = 12
  $AA55  B0                         DEREF
  $AA56  2B                         STORE_quick   ; inline operand = 11
  $AA57  3C                         PUSH_quick   ; inline operand = 12
  $AA58  E9 5A B4 02                CALL_abs_imm1          $B45A (ai_pick_move_target) {bytecode}, $02
  $AA5C  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $AA5F  D7 64 AA                   JUMPT_abs              $AA64
  $AA62  40                         LOADL_qimm   ; inline operand = 0
  $AA63  CF                         RETURN
 >$AA64  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $AA67  7C                         ADD_qimm   ; inline operand = 12
  $AA68  B0                         DEREF
  $AA69  2A                         STORE_quick   ; inline operand = 10
  $AA6A  3C                         PUSH_quick   ; inline operand = 12
  $AA6B  8E 12 AD                   PUSH_imm2              $AD12
  $AA6E  8E EE 00                   PUSH_imm2              $00EE
  $AA71  62                         PUSH_qimm   ; inline operand = 2
  $AA72  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AA76  D7 F1 AA                   JUMPT_abs              $AAF1
  $AA79  0B                         LOADL_quick   ; inline operand = 11
  $AA7A  8C B8 0B                   LOADR_imm2             $0BB8
  $AA7D  C8                         UCMPGT
  $AA7E  D8 F1 AA                   JUMPF_abs              $AAF1
  $AA81  66                         PUSH_qimm   ; inline operand = 6
  $AA82  A0 0F 00                   BYTE_LOADL_far         $000F
  $AA85  B3                         PUSHL
  $AA86  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA89  B3                         PUSHL
  $AA8A  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $AA8E  D7 A4 AA                   JUMPT_abs              $AAA4
  $AA91  8D 64                      BYTE_PUSH_imm1         +100
  $AA93  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AA97  55                         LOADR_qimm   ; inline operand = 5
  $AA98  C6                         UCMPLT
  $AA99  D8 A0 AA                   JUMPF_abs              $AAA0
  $AA9C  41                         LOADL_qimm   ; inline operand = 1
  $AA9D  D6 A1 AA                   JUMP_abs               $AAA1
 >$AAA0  40                         LOADL_qimm   ; inline operand = 0
 >$AAA1  D7 E1 AA                   JUMPT_abs              $AAE1
 >$AAA4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AAA7  51                         LOADR_qimm   ; inline operand = 1
  $AAA8  BE                         URSHIFT
  $AAA9  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $AAAC  BB                         ADD
  $AAAD  D3                         BYTE_DEREF
  $AAAE  52                         LOADR_qimm   ; inline operand = 2
  $AAAF  C0                         CMPEQ
  $AAB0  D7 E1 AA                   JUMPT_abs              $AAE1
  $AAB3  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AAB6  B3                         PUSHL
  $AAB7  A0 0F 00                   BYTE_LOADL_far         $000F
  $AABA  B3                         PUSHL
  $AABB  A0 0D 00                   BYTE_LOADL_far         $000D
  $AABE  B3                         PUSHL
  $AABF  E9 D0 AD 06                CALL_abs_imm1          $ADD0 (has_adjacent_ally) {bytecode}, $06
  $AAC3  D8 F1 AA                   JUMPF_abs              $AAF1
  $AAC6  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AAC9  B3                         PUSHL
  $AACA  E9 9A AD 02                CALL_abs_imm1          $AD9A (is_general_vulnerable) {bytecode}, $02
  $AACE  D7 D9 AA                   JUMPT_abs              $AAD9
  $AAD1  A5 08 7D                   BYTE_LOADL_abs         $7D08
  $AAD4  51                         LOADR_qimm   ; inline operand = 1
  $AAD5  C0                         CMPEQ
  $AAD6  D8 F1 AA                   JUMPF_abs              $AAF1
 >$AAD9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AADC  53                         LOADR_qimm   ; inline operand = 3
  $AADD  DA                         AND
  $AADE  D8 F1 AA                   JUMPF_abs              $AAF1
 >$AAE1  8E EC 00                   PUSH_imm2              $00EC
  $AAE4  65                         PUSH_qimm   ; inline operand = 5
  $AAE5  64                         PUSH_qimm   ; inline operand = 4
  $AAE6  65                         PUSH_qimm   ; inline operand = 5
  $AAE7  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $AAEB  40                         LOADL_qimm   ; inline operand = 0
  $AAEC  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $AAEF  41                         LOADL_qimm   ; inline operand = 1
  $AAF0  CF                         RETURN
 >$AAF1  3A                         PUSH_quick   ; inline operand = 10
  $AAF2  3B                         PUSH_quick   ; inline operand = 11
  $AAF3  3C                         PUSH_quick   ; inline operand = 12
  $AAF4  E9 E2 B2 06                CALL_abs_imm1          $B2E2 (ai_should_duel) {bytecode}, $06
  $AAF8  D8 13 AB                   JUMPF_abs              $AB13
  $AAFB  8E EC 00                   PUSH_imm2              $00EC
  $AAFE  63                         PUSH_qimm   ; inline operand = 3
  $AAFF  63                         PUSH_qimm   ; inline operand = 3
  $AB00  64                         PUSH_qimm   ; inline operand = 4
  $AB01  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $AB05  8E FD AB                   PUSH_imm2              $ABFD
  $AB08  8E E0 00                   PUSH_imm2              $00E0
  $AB0B  62                         PUSH_qimm   ; inline operand = 2
  $AB0C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB10  D6 33 AB                   JUMP_abs               $AB33
 >$AB13  0B                         LOADL_quick   ; inline operand = 11
  $AB14  8C F4 01                   LOADR_imm2             $01F4
  $AB17  C6                         UCMPLT
  $AB18  D8 23 AB                   JUMPF_abs              $AB23
  $AB1B  0B                         LOADL_quick   ; inline operand = 11
  $AB1C  1A                         LOADR_quick   ; inline operand = 10
  $AB1D  C6                         UCMPLT
  $AB1E  D8 23 AB                   JUMPF_abs              $AB23
  $AB21  40                         LOADL_qimm   ; inline operand = 0
  $AB22  CF                         RETURN
 >$AB23  42                         LOADL_qimm   ; inline operand = 2
  $AB24  A9 0C 7D                   BYTE_STORE_abs         $7D0C (battle_action_type)
  $AB27  41                         LOADL_qimm   ; inline operand = 1
  $AB28  A9 09 7D                   BYTE_STORE_abs         $7D09 (battle_phase)
  $AB2B  62                         PUSH_qimm   ; inline operand = 2
  $AB2C  8E EC 00                   PUSH_imm2              $00EC
  $AB2F  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
 >$AB33  40                         LOADL_qimm   ; inline operand = 0
  $AB34  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $AB37  41                         LOADL_qimm   ; inline operand = 1
  $AB38  CF                         RETURN
 >$AB39  0C                         LOADL_quick   ; inline operand = 12
  $AB3A  A6 F9 7B                   LOADR_abs              $7BF9
  $AB3D  C0                         CMPEQ
  $AB3E  D8 05 AC                   JUMPF_abs              $AC05
  $AB41  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $AB44  B3                         PUSHL
  $AB45  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $AB48  B3                         PUSHL
  $AB49  E9 73 A0 04                CALL_abs_imm1          $A073 (find_two_step_attack) {bytecode}, $04
  $AB4D  D8 05 AC                   JUMPF_abs              $AC05
  $AB50  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $AB53  B3                         PUSHL
  $AB54  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $AB57  B3                         PUSHL
  $AB58  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB5B  B3                         PUSHL
  $AB5C  A0 0D 00                   BYTE_LOADL_far         $000D
  $AB5F  B3                         PUSHL
  $AB60  8E 82 B3                   PUSH_imm2              $B382
  $AB63  8E EE 00                   PUSH_imm2              $00EE
  $AB66  62                         PUSH_qimm   ; inline operand = 2
  $AB67  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AB6B  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $AB6E  40                         LOADL_qimm   ; inline operand = 0
  $AB6F  D6 FA AB                   JUMP_abs               $ABFA
 >$AB72  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AB75  B3                         PUSHL
  $AB76  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AB79  B3                         PUSHL
  $AB7A  E9 78 B6 04                CALL_abs_imm1          $B678 (remap_dir_by_wind) {bytecode}, $04
  $AB7E  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $AB81  A0 0D 00                   BYTE_LOADL_far         $000D
  $AB84  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AB87  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB8A  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $AB8D  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AB90  B3                         PUSHL
  $AB91  DE F4 FF                   LEAL_far               $FFF4
  $AB94  B3                         PUSHL
  $AB95  DE F5 FF                   LEAL_far               $FFF5
  $AB98  B3                         PUSHL
  $AB99  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AB9D  D8 F6 AB                   JUMPF_abs              $ABF6
  $ABA0  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $ABA3  B3                         PUSHL
  $ABA4  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $ABA7  5D                         LOADR_qimm   ; inline operand = 13
  $ABA8  B5                         MULT
  $ABA9  B4                         POPR
  $ABAA  BB                         ADD
  $ABAB  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $ABAE  BB                         ADD
  $ABAF  D3                         BYTE_DEREF
  $ABB0  5F                         LOADR_qimm   ; inline operand = 15
  $ABB1  DA                         AND
  $ABB2  D7 F6 AB                   JUMPT_abs              $ABF6
  $ABB5  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $ABB8  B3                         PUSHL
  $ABB9  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $ABBC  B3                         PUSHL
  $ABBD  E9 BA B2 04                CALL_abs_imm1          $B2BA (is_cell_passable) {bytecode}, $04
  $ABC1  D8 F6 AB                   JUMPF_abs              $ABF6
  $ABC4  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $ABC7  B3                         PUSHL
  $ABC8  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $ABCB  5D                         LOADR_qimm   ; inline operand = 13
  $ABCC  B5                         MULT
  $ABCD  B4                         POPR
  $ABCE  BB                         ADD
  $ABCF  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $ABD2  BB                         ADD
  $ABD3  D3                         BYTE_DEREF
  $ABD4  8B 20                      BYTE_LOADR_imm1        +32
  $ABD6  DA                         AND
  $ABD7  D7 F6 AB                   JUMPT_abs              $ABF6
  $ABDA  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $ABDD  B3                         PUSHL
  $ABDE  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $ABE1  B3                         PUSHL
  $ABE2  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $ABE6  40                         LOADL_qimm   ; inline operand = 0
  $ABE7  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $ABEA  8E EC 00                   PUSH_imm2              $00EC
  $ABED  63                         PUSH_qimm   ; inline operand = 3
  $ABEE  63                         PUSH_qimm   ; inline operand = 3
  $ABEF  64                         PUSH_qimm   ; inline operand = 4
  $ABF0  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $ABF4  41                         LOADL_qimm   ; inline operand = 1
  $ABF5  CF                         RETURN
 >$ABF6  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $ABF9  D0                         INC
 >$ABFA  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $ABFD  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AC00  53                         LOADR_qimm   ; inline operand = 3
  $AC01  C6                         UCMPLT
  $AC02  D7 72 AB                   JUMPT_abs              $AB72
 >$AC05  40                         LOADL_qimm   ; inline operand = 0
  $AC06  CF                         RETURN

; ============================================================
; sub $AC07   (frame_off=+0, body @ $AC0C)
; ============================================================
  $AC0C  3C                         PUSH_quick   ; inline operand = 12
  $AC0D  8E 12 AD                   PUSH_imm2              $AD12
  $AC10  8E EE 00                   PUSH_imm2              $00EE
  $AC13  62                         PUSH_qimm   ; inline operand = 2
  $AC14  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AC18  D8 31 AC                   JUMPF_abs              $AC31
  $AC1B  AC 38 B0                   CALL_abs               $B038 (ai_try_recruit_officer) {bytecode}
  $AC1E  D8 31 AC                   JUMPF_abs              $AC31
  $AC21  8E EA 00                   PUSH_imm2              $00EA
  $AC24  66                         PUSH_qimm   ; inline operand = 6
  $AC25  60                         PUSH_qimm   ; inline operand = 0
  $AC26  68                         PUSH_qimm   ; inline operand = 8
  $AC27  E9 67 A9 08                CALL_abs_imm1          $A967 (exec_battle_action) {bytecode}, $08
  $AC2B  40                         LOADL_qimm   ; inline operand = 0
  $AC2C  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $AC2F  41                         LOADL_qimm   ; inline operand = 1
  $AC30  CF                         RETURN
 >$AC31  40                         LOADL_qimm   ; inline operand = 0
  $AC32  CF                         RETURN

; ============================================================
; sub $AC33   (frame_off=+0, body @ $AC38)
; ============================================================
  $AC38  3C                         PUSH_quick   ; inline operand = 12
  $AC39  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC3C  B3                         PUSHL
  $AC3D  E9 87 A5 04                CALL_abs_imm1          $A587 (ai_try_unit_actions) {bytecode}, $04
  $AC41  61                         PUSH_qimm   ; inline operand = 1
  $AC42  0C                         LOADL_quick   ; inline operand = 12
  $AC43  8F 12                      BYTE_ADD_imm1          +18
  $AC45  D3                         BYTE_DEREF
  $AC46  5F                         LOADR_qimm   ; inline operand = 15
  $AC47  DA                         AND
  $AC48  B3                         PUSHL
  $AC49  0C                         LOADL_quick   ; inline operand = 12
  $AC4A  8F 12                      BYTE_ADD_imm1          +18
  $AC4C  D3                         BYTE_DEREF
  $AC4D  54                         LOADR_qimm   ; inline operand = 4
  $AC4E  BE                         URSHIFT
  $AC4F  B3                         PUSHL
  $AC50  8E C3 AB                   PUSH_imm2              $ABC3
  $AC53  8E F3 00                   PUSH_imm2              $00F3
  $AC56  62                         PUSH_qimm   ; inline operand = 2
  $AC57  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AC5B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC5E  B3                         PUSHL
  $AC5F  3C                         PUSH_quick   ; inline operand = 12
  $AC60  8E 03 A0                   PUSH_imm2              $A003 (has_adjacent_enemy)
  $AC63  8E F3 00                   PUSH_imm2              $00F3
  $AC66  62                         PUSH_qimm   ; inline operand = 2
  $AC67  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AC6B  CF                         RETURN

; ============================================================
; sub $AC6C   (frame_off=-2, body @ $AC71)
; ============================================================
  $AC71  0C                         LOADL_quick   ; inline operand = 12
  $AC72  8F 12                      BYTE_ADD_imm1          +18
  $AC74  D3                         BYTE_DEREF
  $AC75  54                         LOADR_qimm   ; inline operand = 4
  $AC76  BE                         URSHIFT
  $AC77  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC7A  0C                         LOADL_quick   ; inline operand = 12
  $AC7B  8F 12                      BYTE_ADD_imm1          +18
  $AC7D  D3                         BYTE_DEREF
  $AC7E  5F                         LOADR_qimm   ; inline operand = 15
  $AC7F  DA                         AND
  $AC80  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC83  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC86  B3                         PUSHL
  $AC87  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC8A  B3                         PUSHL
  $AC8B  E9 D3 A7 04                CALL_abs_imm1          $A7D3 (set_active_unit_cell) {bytecode}, $04
  $AC8F  3C                         PUSH_quick   ; inline operand = 12
  $AC90  E9 99 A7 02                CALL_abs_imm1          $A799 (draw_duel_intro) {bytecode}, $02
  $AC94  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC97  B3                         PUSHL
  $AC98  3C                         PUSH_quick   ; inline operand = 12
  $AC99  E9 33 AC 04                CALL_abs_imm1          $AC33 (animate_unit_move) {bytecode}, $04
  $AC9D  D8 A1 AC                   JUMPF_abs              $ACA1
  $ACA0  CF                         RETURN
 >$ACA1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ACA4  B3                         PUSHL
  $ACA5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ACA8  B3                         PUSHL
  $ACA9  3C                         PUSH_quick   ; inline operand = 12
  $ACAA  E9 9A A9 06                CALL_abs_imm1          $A99A (ai_attack_or_charge) {bytecode}, $06
  $ACAE  D8 B2 AC                   JUMPF_abs              $ACB2
  $ACB1  CF                         RETURN
 >$ACB2  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACB5  D7 EA AC                   JUMPT_abs              $ACEA
  $ACB8  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $ACBB  55                         LOADR_qimm   ; inline operand = 5
  $ACBC  C8                         UCMPGT
  $ACBD  D8 EA AC                   JUMPF_abs              $ACEA
  $ACC0  60                         PUSH_qimm   ; inline operand = 0
  $ACC1  AA F9 7B                   PUSH_abs               $7BF9
  $ACC4  8E F5 A7                   PUSH_imm2              $A7F5
  $ACC7  8E F4 00                   PUSH_imm2              $00F4
  $ACCA  62                         PUSH_qimm   ; inline operand = 2
  $ACCB  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $ACCF  5A                         LOADR_qimm   ; inline operand = 10
  $ACD0  C6                         UCMPLT
  $ACD1  D8 EA AC                   JUMPF_abs              $ACEA
  $ACD4  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $ACD7  E9 89 8F 02                CALL_abs_imm1          $8F89 (list_has_undeployed) {native}, $02
  $ACDB  D8 EA AC                   JUMPF_abs              $ACEA
  $ACDE  42                         LOADL_qimm   ; inline operand = 2
  $ACDF  A9 09 7D                   BYTE_STORE_abs         $7D09 (battle_phase)
  $ACE2  65                         PUSH_qimm   ; inline operand = 5
  $ACE3  8E EA 00                   PUSH_imm2              $00EA
  $ACE6  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
 >$ACEA  A5 61 7F                   BYTE_LOADL_abs         $7F61
  $ACED  D8 F9 AC                   JUMPF_abs              $ACF9
  $ACF0  3C                         PUSH_quick   ; inline operand = 12
  $ACF1  E9 99 A7 02                CALL_abs_imm1          $A799 (draw_duel_intro) {bytecode}, $02
  $ACF5  40                         LOADL_qimm   ; inline operand = 0
  $ACF6  A9 61 7F                   BYTE_STORE_abs         $7F61
 >$ACF9  3C                         PUSH_quick   ; inline operand = 12
  $ACFA  E9 07 AC 02                CALL_abs_imm1          $AC07 (ai_try_fire_attack) {bytecode}, $02
  $ACFE  D8 02 AD                   JUMPF_abs              $AD02
  $AD01  CF                         RETURN
 >$AD02  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD05  B3                         PUSHL
  $AD06  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD09  B3                         PUSHL
  $AD0A  3C                         PUSH_quick   ; inline operand = 12
  $AD0B  E9 0F AA 06                CALL_abs_imm1          $AA0F (ai_resolve_melee_decision) {bytecode}, $06
  $AD0F  D8 13 AD                   JUMPF_abs              $AD13
  $AD12  CF                         RETURN
 >$AD13  61                         PUSH_qimm   ; inline operand = 1
  $AD14  66                         PUSH_qimm   ; inline operand = 6
  $AD15  8E 29 B2                   PUSH_imm2              $B229
  $AD18  8E EE 00                   PUSH_imm2              $00EE
  $AD1B  62                         PUSH_qimm   ; inline operand = 2
  $AD1C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AD20  60                         PUSH_qimm   ; inline operand = 0
  $AD21  E9 AD 80 02                CALL_abs_imm1          $80AD (register_unit_attack) {native}, $02
  $AD25  CF                         RETURN

; ============================================================
; sub $AD26   (frame_off=-5, body @ $AD2B)
; ============================================================
  $AD2B  A5 33 7F                   BYTE_LOADL_abs         $7F33
  $AD2E  59                         LOADR_qimm   ; inline operand = 9
  $AD2F  B5                         MULT
  $AD30  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $AD33  BB                         ADD
  $AD34  2B                         STORE_quick   ; inline operand = 11
  $AD35  0B                         LOADL_quick   ; inline operand = 11
  $AD36  74                         ADD_qimm   ; inline operand = 4
  $AD37  B0                         DEREF
  $AD38  D7 40 AD                   JUMPT_abs              $AD40
  $AD3B  40                         LOADL_qimm   ; inline operand = 0
  $AD3C  A9 34 7F                   BYTE_STORE_abs         $7F34
  $AD3F  CF                         RETURN
 >$AD40  0B                         LOADL_quick   ; inline operand = 11
  $AD41  74                         ADD_qimm   ; inline operand = 4
  $AD42  B0                         DEREF
  $AD43  B3                         PUSHL
  $AD44  E9 AC 8E 02                CALL_abs_imm1          $8EAC (build_retreat_targets) {native}, $02
  $AD48  64                         PUSH_qimm   ; inline operand = 4
  $AD49  8E EC 00                   PUSH_imm2              $00EC
  $AD4C  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
  $AD50  0B                         LOADL_quick   ; inline operand = 11
  $AD51  74                         ADD_qimm   ; inline operand = 4
  $AD52  B0                         DEREF
  $AD53  D6 90 AD                   JUMP_abs               $AD90
 >$AD56  8E 2A B3                   PUSH_imm2              $B32A
  $AD59  8E F0 00                   PUSH_imm2              $00F0
  $AD5C  62                         PUSH_qimm   ; inline operand = 2
  $AD5D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AD61  0A                         LOADL_quick   ; inline operand = 10
  $AD62  A8 2C 7D                   STORE_abs              $7D2C (battle_active_unit)
  $AD65  0A                         LOADL_quick   ; inline operand = 10
  $AD66  B0                         DEREF
  $AD67  A8 2E 7D                   STORE_abs              $7D2E (menu_state)
  $AD6A  3A                         PUSH_quick   ; inline operand = 10
  $AD6B  E9 AF 99 02                CALL_abs_imm1          $99AF {native}, $02
  $AD6F  40                         LOADL_qimm   ; inline operand = 0
  $AD70  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $AD73  A5 33 7F                   BYTE_LOADL_abs         $7F33
  $AD76  B3                         PUSHL
  $AD77  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AD7A  E9 6C AC 04                CALL_abs_imm1          $AC6C (run_unit_ai_turn) {bytecode}, $04
  $AD7E  AC 04 85                   CALL_abs               $8504 (post_command_check) {native}
  $AD81  D8 89 AD                   JUMPF_abs              $AD89
  $AD84  41                         LOADL_qimm   ; inline operand = 1
  $AD85  A9 34 7F                   BYTE_STORE_abs         $7F34
  $AD88  CF                         RETURN
 >$AD89  40                         LOADL_qimm   ; inline operand = 0
  $AD8A  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $AD8D  A4 2E 7D                   LOADL_abs              $7D2E (menu_state)
 >$AD90  2A                         STORE_quick   ; inline operand = 10
  $AD91  0A                         LOADL_quick   ; inline operand = 10
  $AD92  D7 56 AD                   JUMPT_abs              $AD56
  $AD95  40                         LOADL_qimm   ; inline operand = 0
  $AD96  A9 34 7F                   BYTE_STORE_abs         $7F34
  $AD99  CF                         RETURN

; ============================================================
; sub $AD9A   (frame_off=-2, body @ $AD9F)
; ============================================================
  $AD9F  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADA2  59                         LOADR_qimm   ; inline operand = 9
  $ADA3  B5                         MULT
  $ADA4  8C F9 7B                   LOADR_imm2             $7BF9
  $ADA7  BB                         ADD
  $ADA8  B0                         DEREF
  $ADA9  2B                         STORE_quick   ; inline operand = 11
  $ADAA  0B                         LOADL_quick   ; inline operand = 11
  $ADAB  7C                         ADD_qimm   ; inline operand = 12
  $ADAC  B0                         DEREF
  $ADAD  8C B8 0B                   LOADR_imm2             $0BB8
  $ADB0  C6                         UCMPLT
  $ADB1  D8 CA AD                   JUMPF_abs              $ADCA
  $ADB4  60                         PUSH_qimm   ; inline operand = 0
  $ADB5  0B                         LOADL_quick   ; inline operand = 11
  $ADB6  8F 12                      BYTE_ADD_imm1          +18
  $ADB8  D3                         BYTE_DEREF
  $ADB9  5F                         LOADR_qimm   ; inline operand = 15
  $ADBA  DA                         AND
  $ADBB  B3                         PUSHL
  $ADBC  0B                         LOADL_quick   ; inline operand = 11
  $ADBD  8F 12                      BYTE_ADD_imm1          +18
  $ADBF  D3                         BYTE_DEREF
  $ADC0  54                         LOADR_qimm   ; inline operand = 4
  $ADC1  BE                         URSHIFT
  $ADC2  B3                         PUSHL
  $ADC3  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $ADC7  D7 CE AD                   JUMPT_abs              $ADCE
 >$ADCA  40                         LOADL_qimm   ; inline operand = 0
  $ADCB  D6 CF AD                   JUMP_abs               $ADCF
 >$ADCE  41                         LOADL_qimm   ; inline operand = 1
 >$ADCF  CF                         RETURN

; ============================================================
; sub $ADD0   (frame_off=-3, body @ $ADD5)
; ============================================================
  $ADD5  40                         LOADL_qimm   ; inline operand = 0
  $ADD6  D6 2F AE                   JUMP_abs               $AE2F
 >$ADD9  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADDC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $ADDF  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADE2  A2 FD FF                   BYTE_STORE_far         $FFFD
  $ADE5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ADE8  B3                         PUSHL
  $ADE9  DE FD FF                   LEAL_far               $FFFD
  $ADEC  B3                         PUSHL
  $ADED  DE FE FF                   LEAL_far               $FFFE
  $ADF0  B3                         PUSHL
  $ADF1  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $ADF5  D8 2B AE                   JUMPF_abs              $AE2B
  $ADF8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ADFB  B3                         PUSHL
  $ADFC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ADFF  5D                         LOADR_qimm   ; inline operand = 13
  $AE00  B5                         MULT
  $AE01  B4                         POPR
  $AE02  BB                         ADD
  $AE03  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AE06  BB                         ADD
  $AE07  D3                         BYTE_DEREF
  $AE08  5F                         LOADR_qimm   ; inline operand = 15
  $AE09  DA                         AND
  $AE0A  D8 2B AE                   JUMPF_abs              $AE2B
  $AE0D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE10  B3                         PUSHL
  $AE11  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE14  B3                         PUSHL
  $AE15  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $AE19  B3                         PUSHL
  $AE1A  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE1D  59                         LOADR_qimm   ; inline operand = 9
  $AE1E  B5                         MULT
  $AE1F  8C F9 7B                   LOADR_imm2             $7BF9
  $AE22  BB                         ADD
  $AE23  B0                         DEREF
  $AE24  B4                         POPR
  $AE25  C0                         CMPEQ
  $AE26  D8 2B AE                   JUMPF_abs              $AE2B
  $AE29  41                         LOADL_qimm   ; inline operand = 1
  $AE2A  CF                         RETURN
 >$AE2B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE2E  D0                         INC
 >$AE2F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE32  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE35  56                         LOADR_qimm   ; inline operand = 6
  $AE36  C6                         UCMPLT
  $AE37  D7 D9 AD                   JUMPT_abs              $ADD9
  $AE3A  40                         LOADL_qimm   ; inline operand = 0
  $AE3B  CF                         RETURN

; ============================================================
; sub $AE3C   (frame_off=-10, body @ $AE41)
; ============================================================
  $AE41  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE44  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AE47  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE4A  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $AE4D  40                         LOADL_qimm   ; inline operand = 0
  $AE4E  D6 F8 AE                   JUMP_abs               $AEF8
 >$AE51  8E 2A B3                   PUSH_imm2              $B32A
  $AE54  8E F0 00                   PUSH_imm2              $00F0
  $AE57  62                         PUSH_qimm   ; inline operand = 2
  $AE58  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AE5C  46                         LOADL_qimm   ; inline operand = 6
  $AE5D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AE60  40                         LOADL_qimm   ; inline operand = 0
  $AE61  D6 D9 AE                   JUMP_abs               $AED9
 >$AE64  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE67  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $AE6A  BB                         ADD
  $AE6B  D3                         BYTE_DEREF
  $AE6C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AE6F  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE72  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AE75  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE78  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AE7B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE7E  B3                         PUSHL
  $AE7F  DE FA FF                   LEAL_far               $FFFA
  $AE82  B3                         PUSHL
  $AE83  DE FB FF                   LEAL_far               $FFFB
  $AE86  B3                         PUSHL
  $AE87  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AE8B  D8 D5 AE                   JUMPF_abs              $AED5
  $AE8E  0C                         LOADL_quick   ; inline operand = 12
  $AE8F  8F 11                      BYTE_ADD_imm1          +17
  $AE91  D3                         BYTE_DEREF
  $AE92  B3                         PUSHL
  $AE93  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AE96  B3                         PUSHL
  $AE97  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE9A  B3                         PUSHL
  $AE9B  8E BC A8                   PUSH_imm2              $A8BC
  $AE9E  8E F4 00                   PUSH_imm2              $00F4
  $AEA1  62                         PUSH_qimm   ; inline operand = 2
  $AEA2  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AEA6  D7 D5 AE                   JUMPT_abs              $AED5
  $AEA9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AEAC  B3                         PUSHL
  $AEAD  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AEB0  B3                         PUSHL
  $AEB1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEB4  B3                         PUSHL
  $AEB5  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AEB8  B3                         PUSHL
  $AEB9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AEBC  B3                         PUSHL
  $AEBD  E9 AE 8F 08                CALL_abs_imm1          $8FAE (count_attackable_adjacent) {native}, $08
  $AEC1  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $AEC4  B4                         POPR
  $AEC5  C6                         UCMPLT
  $AEC6  D8 D5 AE                   JUMPF_abs              $AED5
  $AEC9  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AECC  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AECF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AED2  A2 F6 FF                   BYTE_STORE_far         $FFF6
 >$AED5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AED8  D0                         INC
 >$AED9  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AEDC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AEDF  56                         LOADR_qimm   ; inline operand = 6
  $AEE0  C6                         UCMPLT
  $AEE1  D7 64 AE                   JUMPT_abs              $AE64
  $AEE4  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AEE7  B3                         PUSHL
  $AEE8  DE 0F 00                   LEAL_far               $000F
  $AEEB  B3                         PUSHL
  $AEEC  DE 0D 00                   LEAL_far               $000D
  $AEEF  B3                         PUSHL
  $AEF0  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AEF4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEF7  D0                         INC
 >$AEF8  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AEFB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEFE  53                         LOADR_qimm   ; inline operand = 3
  $AEFF  C6                         UCMPLT
  $AF00  D7 51 AE                   JUMPT_abs              $AE51
  $AF03  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF06  B3                         PUSHL
  $AF07  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF0A  B3                         PUSHL
  $AF0B  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $AF0F  CF                         RETURN

; ============================================================
; sub $AF10   (frame_off=-12, body @ $AF15)
; ============================================================
  $AF15  60                         PUSH_qimm   ; inline operand = 0
  $AF16  3C                         PUSH_quick   ; inline operand = 12
  $AF17  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $AF1B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $AF1E  B3                         PUSHL
  $AF1F  8E 7E A3                   PUSH_imm2              $A37E
  $AF22  8E F4 00                   PUSH_imm2              $00F4
  $AF25  62                         PUSH_qimm   ; inline operand = 2
  $AF26  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF2A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF2D  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF30  B3                         PUSHL
  $AF31  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF34  B3                         PUSHL
  $AF35  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF38  B3                         PUSHL
  $AF39  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF3C  B3                         PUSHL
  $AF3D  E9 AE 8F 08                CALL_abs_imm1          $8FAE (count_attackable_adjacent) {native}, $08
  $AF41  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AF44  3C                         PUSH_quick   ; inline operand = 12
  $AF45  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $AF49  28                         STORE_quick   ; inline operand = 8
  $AF4A  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AF4D  52                         LOADR_qimm   ; inline operand = 2
  $AF4E  C0                         CMPEQ
  $AF4F  D8 56 AF                   JUMPF_abs              $AF56
  $AF52  40                         LOADL_qimm   ; inline operand = 0
  $AF53  D6 57 AF                   JUMP_abs               $AF57
 >$AF56  42                         LOADL_qimm   ; inline operand = 2
 >$AF57  59                         LOADR_qimm   ; inline operand = 9
  $AF58  B5                         MULT
  $AF59  8C F9 7B                   LOADR_imm2             $7BF9
  $AF5C  BB                         ADD
  $AF5D  B0                         DEREF
  $AF5E  26                         STORE_quick   ; inline operand = 6
  $AF5F  36                         PUSH_quick   ; inline operand = 6
  $AF60  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $AF64  27                         STORE_quick   ; inline operand = 7
  $AF65  0C                         LOADL_quick   ; inline operand = 12
  $AF66  7C                         ADD_qimm   ; inline operand = 12
  $AF67  B0                         DEREF
  $AF68  8C B8 0B                   LOADR_imm2             $0BB8
  $AF6B  C8                         UCMPGT
  $AF6C  D8 73 AF                   JUMPF_abs              $AF73
  $AF6F  42                         LOADL_qimm   ; inline operand = 2
  $AF70  D6 74 AF                   JUMP_abs               $AF74
 >$AF73  40                         LOADL_qimm   ; inline operand = 0
 >$AF74  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AF77  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AF7A  8C E8 03                   LOADR_imm2             $03E8
  $AF7D  B5                         MULT
  $AF7E  29                         STORE_quick   ; inline operand = 9
  $AF7F  3C                         PUSH_quick   ; inline operand = 12
  $AF80  8E 12 AD                   PUSH_imm2              $AD12
  $AF83  8E EE 00                   PUSH_imm2              $00EE
  $AF86  62                         PUSH_qimm   ; inline operand = 2
  $AF87  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AF8B  D8 CC AF                   JUMPF_abs              $AFCC
  $AF8E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF91  52                         LOADR_qimm   ; inline operand = 2
  $AF92  C8                         UCMPGT
  $AF93  D8 CC AF                   JUMPF_abs              $AFCC
  $AF96  08                         LOADL_quick   ; inline operand = 8
  $AF97  17                         LOADR_quick   ; inline operand = 7
  $AF98  C2                         SCMPLT
  $AF99  D7 A8 AF                   JUMPT_abs              $AFA8
  $AF9C  0C                         LOADL_quick   ; inline operand = 12
  $AF9D  7C                         ADD_qimm   ; inline operand = 12
  $AF9E  B0                         DEREF
  $AF9F  B3                         PUSHL
  $AFA0  06                         LOADL_quick   ; inline operand = 6
  $AFA1  7C                         ADD_qimm   ; inline operand = 12
  $AFA2  B0                         DEREF
  $AFA3  B4                         POPR
  $AFA4  C8                         UCMPGT
  $AFA5  D8 CC AF                   JUMPF_abs              $AFCC
 >$AFA8  3C                         PUSH_quick   ; inline operand = 12
  $AFA9  A0 0F 00                   BYTE_LOADL_far         $000F
  $AFAC  B3                         PUSHL
  $AFAD  A0 0D 00                   BYTE_LOADL_far         $000D
  $AFB0  B3                         PUSHL
  $AFB1  E9 CE B5 06                CALL_abs_imm1          $B5CE (all_adjacent_blocked) {bytecode}, $06
  $AFB5  D7 CC AF                   JUMPT_abs              $AFCC
  $AFB8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AFBB  B3                         PUSHL
  $AFBC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AFBF  B4                         POPR
  $AFC0  C8                         UCMPGT
  $AFC1  D7 D0 AF                   JUMPT_abs              $AFD0
  $AFC4  0C                         LOADL_quick   ; inline operand = 12
  $AFC5  7C                         ADD_qimm   ; inline operand = 12
  $AFC6  B0                         DEREF
  $AFC7  19                         LOADR_quick   ; inline operand = 9
  $AFC8  C6                         UCMPLT
  $AFC9  D7 D0 AF                   JUMPT_abs              $AFD0
 >$AFCC  40                         LOADL_qimm   ; inline operand = 0
  $AFCD  D6 D1 AF                   JUMP_abs               $AFD1
 >$AFD0  41                         LOADL_qimm   ; inline operand = 1
 >$AFD1  CF                         RETURN

; ============================================================
; sub $AFD2   (frame_off=+0, body @ $AFD7)
; ============================================================
  $AFD7  0C                         LOADL_quick   ; inline operand = 12
  $AFD8  72                         ADD_qimm   ; inline operand = 2
  $AFD9  D3                         BYTE_DEREF
  $AFDA  54                         LOADR_qimm   ; inline operand = 4
  $AFDB  DA                         AND
  $AFDC  D8 EB AF                   JUMPF_abs              $AFEB
  $AFDF  0D                         LOADL_quick   ; inline operand = 13
  $AFE0  77                         ADD_qimm   ; inline operand = 7
  $AFE1  D3                         BYTE_DEREF
  $AFE2  B3                         PUSHL
  $AFE3  0C                         LOADL_quick   ; inline operand = 12
  $AFE4  7A                         ADD_qimm   ; inline operand = 10
  $AFE5  D3                         BYTE_DEREF
  $AFE6  B4                         POPR
  $AFE7  C0                         CMPEQ
  $AFE8  D7 EF AF                   JUMPT_abs              $AFEF
 >$AFEB  40                         LOADL_qimm   ; inline operand = 0
  $AFEC  D6 F0 AF                   JUMP_abs               $AFF0
 >$AFEF  41                         LOADL_qimm   ; inline operand = 1
 >$AFF0  CF                         RETURN

; ============================================================
; sub $AFF1   (frame_off=-1, body @ $AFF6)
; ============================================================
  $AFF6  60                         PUSH_qimm   ; inline operand = 0
  $AFF7  3C                         PUSH_quick   ; inline operand = 12
  $AFF8  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $AFFC  53                         LOADR_qimm   ; inline operand = 3
  $AFFD  B8                         UDIV
  $AFFE  B3                         PUSHL
  $AFFF  3C                         PUSH_quick   ; inline operand = 12
  $B000  8E 12 AD                   PUSH_imm2              $AD12
  $B003  8E EE 00                   PUSH_imm2              $00EE
  $B006  62                         PUSH_qimm   ; inline operand = 2
  $B007  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B00B  D8 13 B0                   JUMPF_abs              $B013
  $B00E  89 12                      BYTE_LOADL_imm1        +18
  $B010  D6 14 B0                   JUMP_abs               $B014
 >$B013  48                         LOADL_qimm   ; inline operand = 8
 >$B014  B3                         PUSHL
  $B015  0C                         LOADL_quick   ; inline operand = 12
  $B016  78                         ADD_qimm   ; inline operand = 8
  $B017  D3                         BYTE_DEREF
  $B018  D2                         LSHIFT1
  $B019  53                         LOADR_qimm   ; inline operand = 3
  $B01A  B8                         UDIV
  $B01B  B4                         POPR
  $B01C  BB                         ADD
  $B01D  B4                         POPR
  $B01E  BB                         ADD
  $B01F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B022  0C                         LOADL_quick   ; inline operand = 12
  $B023  78                         ADD_qimm   ; inline operand = 8
  $B024  D3                         BYTE_DEREF
  $B025  8B 64                      BYTE_LOADR_imm1        +100
  $B027  C0                         CMPEQ
  $B028  D8 34 B0                   JUMPF_abs              $B034
  $B02B  47                         LOADL_qimm   ; inline operand = 7
  $B02C  CD                         SWAP
  $B02D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B030  BB                         ADD
  $B031  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B034  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B037  CF                         RETURN

; ============================================================
; sub $B038   (frame_off=-9, body @ $B03D)
; ============================================================
  $B03D  40                         LOADL_qimm   ; inline operand = 0
  $B03E  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B041  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B044  8E 2B A8                   PUSH_imm2              $A82B
  $B047  8E F4 00                   PUSH_imm2              $00F4
  $B04A  62                         PUSH_qimm   ; inline operand = 2
  $B04B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B04F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B052  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B055  52                         LOADR_qimm   ; inline operand = 2
  $B056  BE                         URSHIFT
  $B057  D2                         LSHIFT1
  $B058  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $B05B  BB                         ADD
  $B05C  B0                         DEREF
  $B05D  85 FB                      STORE_near             $FB
  $B05F  8B 32                      BYTE_LOADR_imm1        +50
  $B061  C6                         UCMPLT
  $B062  D8 67 B0                   JUMPF_abs              $B067
  $B065  40                         LOADL_qimm   ; inline operand = 0
  $B066  CF                         RETURN
 >$B067  87 FB                      PUSH_near              $FB
  $B069  8D 64                      BYTE_PUSH_imm1         +100
  $B06B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B06F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B072  8D 1E                      BYTE_PUSH_imm1         +30
  $B074  87 FB                      PUSH_near              $FB
  $B076  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B07A  53                         LOADR_qimm   ; inline operand = 3
  $B07B  B6                         SDIV
  $B07C  B3                         PUSHL
  $B07D  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B081  85 FB                      STORE_near             $FB
  $B083  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B086  51                         LOADR_qimm   ; inline operand = 1
  $B087  DA                         AND
  $B088  D8 8F B0                   JUMPF_abs              $B08F
  $B08B  42                         LOADL_qimm   ; inline operand = 2
  $B08C  D6 90 B0                   JUMP_abs               $B090
 >$B08F  40                         LOADL_qimm   ; inline operand = 0
 >$B090  59                         LOADR_qimm   ; inline operand = 9
  $B091  B5                         MULT
  $B092  8C F9 7B                   LOADR_imm2             $7BF9
  $B095  BB                         ADD
  $B096  D6 F2 B0                   JUMP_abs               $B0F2
 >$B099  87 F9                      PUSH_near              $F9
  $B09B  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B09F  D7 F0 B0                   JUMPT_abs              $B0F0
  $B0A2  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B0A5  87 F9                      PUSH_near              $F9
  $B0A7  E9 D2 AF 04                CALL_abs_imm1          $AFD2 (is_captive_of) {bytecode}, $04
  $B0AB  D7 E9 B0                   JUMPT_abs              $B0E9
  $B0AE  81 F9                      LOADL_near             $F9
  $B0B0  73                         ADD_qimm   ; inline operand = 3
  $B0B1  D3                         BYTE_DEREF
  $B0B2  8C F0 00                   LOADR_imm2             $00F0
  $B0B5  DA                         AND
  $B0B6  D7 E9 B0                   JUMPT_abs              $B0E9
  $B0B9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B0BC  B3                         PUSHL
  $B0BD  87 F9                      PUSH_near              $F9
  $B0BF  E9 F1 AF 02                CALL_abs_imm1          $AFF1 (calc_recruit_score) {bytecode}, $02
  $B0C3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B0C6  B4                         POPR
  $B0C7  C6                         UCMPLT
  $B0C8  D8 F0 B0                   JUMPF_abs              $B0F0
  $B0CB  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B0CE  B3                         PUSHL
  $B0CF  81 FB                      LOADL_near             $FB
  $B0D1  8F 61                      BYTE_ADD_imm1          +97
  $B0D3  B4                         POPR
  $B0D4  BC                         SUB
  $B0D5  B3                         PUSHL
  $B0D6  8D 64                      BYTE_PUSH_imm1         +100
  $B0D8  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B0DC  B4                         POPR
  $B0DD  C6                         UCMPLT
  $B0DE  D8 E5 B0                   JUMPF_abs              $B0E5
  $B0E1  41                         LOADL_qimm   ; inline operand = 1
  $B0E2  D6 E6 B0                   JUMP_abs               $B0E6
 >$B0E5  40                         LOADL_qimm   ; inline operand = 0
 >$B0E6  D8 F0 B0                   JUMPF_abs              $B0F0
 >$B0E9  81 F9                      LOADL_near             $F9
  $B0EB  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B0EE  41                         LOADL_qimm   ; inline operand = 1
  $B0EF  CF                         RETURN
 >$B0F0  81 F9                      LOADL_near             $F9
 >$B0F2  B0                         DEREF
  $B0F3  85 F9                      STORE_near             $F9
  $B0F5  81 F9                      LOADL_near             $F9
  $B0F7  D7 99 B0                   JUMPT_abs              $B099
  $B0FA  40                         LOADL_qimm   ; inline operand = 0
  $B0FB  CF                         RETURN

; ============================================================
; sub $B0FC   (frame_off=-4, body @ $B101)
; ============================================================
  $B101  40                         LOADL_qimm   ; inline operand = 0
  $B102  D6 47 B1                   JUMP_abs               $B147
 >$B105  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B108  8C 24 7D                   LOADR_imm2             $7D24
  $B10B  BB                         ADD
  $B10C  D3                         BYTE_DEREF
  $B10D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B110  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B113  54                         LOADR_qimm   ; inline operand = 4
  $B114  C6                         UCMPLT
  $B115  D8 43 B1                   JUMPF_abs              $B143
  $B118  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B11B  59                         LOADR_qimm   ; inline operand = 9
  $B11C  B5                         MULT
  $B11D  8C F9 7B                   LOADR_imm2             $7BF9
  $B120  BB                         ADD
  $B121  D6 3D B1                   JUMP_abs               $B13D
 >$B124  66                         PUSH_qimm   ; inline operand = 6
  $B125  0A                         LOADL_quick   ; inline operand = 10
  $B126  8F 12                      BYTE_ADD_imm1          +18
  $B128  D3                         BYTE_DEREF
  $B129  5F                         LOADR_qimm   ; inline operand = 15
  $B12A  DA                         AND
  $B12B  B3                         PUSHL
  $B12C  0A                         LOADL_quick   ; inline operand = 10
  $B12D  8F 12                      BYTE_ADD_imm1          +18
  $B12F  D3                         BYTE_DEREF
  $B130  54                         LOADR_qimm   ; inline operand = 4
  $B131  BE                         URSHIFT
  $B132  B3                         PUSHL
  $B133  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $B137  D7 3C B1                   JUMPT_abs              $B13C
  $B13A  41                         LOADL_qimm   ; inline operand = 1
  $B13B  CF                         RETURN
 >$B13C  0A                         LOADL_quick   ; inline operand = 10
 >$B13D  B0                         DEREF
  $B13E  2A                         STORE_quick   ; inline operand = 10
  $B13F  0A                         LOADL_quick   ; inline operand = 10
  $B140  D7 24 B1                   JUMPT_abs              $B124
 >$B143  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B146  D0                         INC
 >$B147  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B14A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B14D  53                         LOADR_qimm   ; inline operand = 3
  $B14E  C6                         UCMPLT
  $B14F  D7 05 B1                   JUMPT_abs              $B105
  $B152  40                         LOADL_qimm   ; inline operand = 0
  $B153  CF                         RETURN

; ============================================================
; sub $B154   (frame_off=-4, body @ $B159)
; ============================================================
  $B159  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B15C  B3                         PUSHL
  $B15D  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B160  5D                         LOADR_qimm   ; inline operand = 13
  $B161  B5                         MULT
  $B162  B4                         POPR
  $B163  BB                         ADD
  $B164  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B167  BB                         ADD
  $B168  D3                         BYTE_DEREF
  $B169  5F                         LOADR_qimm   ; inline operand = 15
  $B16A  DA                         AND
  $B16B  D7 97 B1                   JUMPT_abs              $B197
  $B16E  0C                         LOADL_quick   ; inline operand = 12
  $B16F  8F 11                      BYTE_ADD_imm1          +17
  $B171  D3                         BYTE_DEREF
  $B172  B3                         PUSHL
  $B173  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B176  B3                         PUSHL
  $B177  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B17A  B3                         PUSHL
  $B17B  8E BC A8                   PUSH_imm2              $A8BC
  $B17E  8E F4 00                   PUSH_imm2              $00F4
  $B181  62                         PUSH_qimm   ; inline operand = 2
  $B182  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B186  D7 97 B1                   JUMPT_abs              $B197
  $B189  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $B18C  B3                         PUSHL
  $B18D  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $B190  B3                         PUSHL
  $B191  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $B195  41                         LOADL_qimm   ; inline operand = 1
  $B196  CF                         RETURN
 >$B197  40                         LOADL_qimm   ; inline operand = 0
  $B198  D6 0C B2                   JUMP_abs               $B20C
 >$B19B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B19E  B3                         PUSHL
  $B19F  A5 26 7C                   BYTE_LOADL_abs         $7C26 (hazard_param_b)
  $B1A2  B3                         PUSHL
  $B1A3  E9 78 B6 04                CALL_abs_imm1          $B678 (remap_dir_by_wind) {bytecode}, $04
  $B1A7  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B1AA  0C                         LOADL_quick   ; inline operand = 12
  $B1AB  8F 12                      BYTE_ADD_imm1          +18
  $B1AD  D3                         BYTE_DEREF
  $B1AE  54                         LOADR_qimm   ; inline operand = 4
  $B1AF  BE                         URSHIFT
  $B1B0  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B1B3  0C                         LOADL_quick   ; inline operand = 12
  $B1B4  8F 12                      BYTE_ADD_imm1          +18
  $B1B6  D3                         BYTE_DEREF
  $B1B7  5F                         LOADR_qimm   ; inline operand = 15
  $B1B8  DA                         AND
  $B1B9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B1BC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B1BF  B3                         PUSHL
  $B1C0  DE FD FF                   LEAL_far               $FFFD
  $B1C3  B3                         PUSHL
  $B1C4  DE FE FF                   LEAL_far               $FFFE
  $B1C7  B3                         PUSHL
  $B1C8  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B1CC  D8 08 B2                   JUMPF_abs              $B208
  $B1CF  66                         PUSH_qimm   ; inline operand = 6
  $B1D0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B1D3  B3                         PUSHL
  $B1D4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B1D7  B3                         PUSHL
  $B1D8  E9 24 B6 06                CALL_abs_imm1          $B624 (has_adjacent_cell_type) {bytecode}, $06
  $B1DC  D8 08 B2                   JUMPF_abs              $B208
  $B1DF  0C                         LOADL_quick   ; inline operand = 12
  $B1E0  8F 11                      BYTE_ADD_imm1          +17
  $B1E2  D3                         BYTE_DEREF
  $B1E3  B3                         PUSHL
  $B1E4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B1E7  B3                         PUSHL
  $B1E8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B1EB  B3                         PUSHL
  $B1EC  8E BC A8                   PUSH_imm2              $A8BC
  $B1EF  8E F4 00                   PUSH_imm2              $00F4
  $B1F2  62                         PUSH_qimm   ; inline operand = 2
  $B1F3  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B1F7  D7 08 B2                   JUMPT_abs              $B208
  $B1FA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B1FD  B3                         PUSHL
  $B1FE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B201  B3                         PUSHL
  $B202  E9 C7 B3 04                CALL_abs_imm1          $B3C7 (set_target_cell) {bytecode}, $04
  $B206  41                         LOADL_qimm   ; inline operand = 1
  $B207  CF                         RETURN
 >$B208  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B20B  D0                         INC
 >$B20C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B20F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B212  56                         LOADR_qimm   ; inline operand = 6
  $B213  C6                         UCMPLT
  $B214  D7 9B B1                   JUMPT_abs              $B19B
  $B217  40                         LOADL_qimm   ; inline operand = 0
  $B218  CF                         RETURN

; ============================================================
; sub $B219   (frame_off=-8, body @ $B21E)
; ============================================================
  $B21E  3C                         PUSH_quick   ; inline operand = 12
  $B21F  A0 0D 00                   BYTE_LOADL_far         $000D
  $B222  B3                         PUSHL
  $B223  8E 1A A3                   PUSH_imm2              $A31A
  $B226  8E F4 00                   PUSH_imm2              $00F4
  $B229  62                         PUSH_qimm   ; inline operand = 2
  $B22A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B22E  B7 0E                      LONG                   $0E
  $B230  FC                         UNK
  $B231  FF                         UNK
  $B232  60                         PUSH_qimm   ; inline operand = 0
  $B233  A0 0D 00                   BYTE_LOADL_far         $000D
  $B236  D7 3D B2                   JUMPT_abs              $B23D
  $B239  42                         LOADL_qimm   ; inline operand = 2
  $B23A  D6 3E B2                   JUMP_abs               $B23E
 >$B23D  40                         LOADL_qimm   ; inline operand = 0
 >$B23E  B3                         PUSHL
  $B23F  8E 1A A3                   PUSH_imm2              $A31A
  $B242  8E F4 00                   PUSH_imm2              $00F4
  $B245  62                         PUSH_qimm   ; inline operand = 2
  $B246  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B24A  B7 0E                      LONG                   $0E
  $B24C  F8                         UNK
  $B24D  FF                         UNK
  $B24E  B7 0C                      LONG                   $0C
  $B250  FC                         UNK
  $B251  FF                         UNK
  $B252  B7 0D                      LONG                   $0D
  $B254  F8                         UNK
  $B255  FF                         UNK
  $B256  B7 0B                      LONG                   $0B
  $B258  CF                         RETURN

; ============================================================
; sub $B259   (frame_off=-2, body @ $B25E)
; ============================================================
  $B25E  0C                         LOADL_quick   ; inline operand = 12
  $B25F  74                         ADD_qimm   ; inline operand = 4
  $B260  D3                         BYTE_DEREF
  $B261  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B264  0C                         LOADL_quick   ; inline operand = 12
  $B265  75                         ADD_qimm   ; inline operand = 5
  $B266  D3                         BYTE_DEREF
  $B267  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B26A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B26D  B3                         PUSHL
  $B26E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B271  B3                         PUSHL
  $B272  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B276  8B 46                      BYTE_LOADR_imm1        +70
  $B278  C8                         UCMPGT
  $B279  D8 7E B2                   JUMPF_abs              $B27E
  $B27C  40                         LOADL_qimm   ; inline operand = 0
  $B27D  CF                         RETURN
 >$B27E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B281  B3                         PUSHL
  $B282  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B285  B3                         PUSHL
  $B286  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $B28A  8B 32                      BYTE_LOADR_imm1        +50
  $B28C  C6                         UCMPLT
  $B28D  D8 92 B2                   JUMPF_abs              $B292
  $B290  41                         LOADL_qimm   ; inline operand = 1
  $B291  CF                         RETURN
 >$B292  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B295  8B 46                      BYTE_LOADR_imm1        +70
  $B297  C8                         UCMPGT
  $B298  D8 9D B2                   JUMPF_abs              $B29D
  $B29B  42                         LOADL_qimm   ; inline operand = 2
  $B29C  CF                         RETURN
 >$B29D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B2A0  8B 46                      BYTE_LOADR_imm1        +70
  $B2A2  C8                         UCMPGT
  $B2A3  D8 A8 B2                   JUMPF_abs              $B2A8
  $B2A6  43                         LOADL_qimm   ; inline operand = 3
  $B2A7  CF                         RETURN
 >$B2A8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B2AB  B3                         PUSHL
  $B2AC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2AF  B4                         POPR
  $B2B0  C8                         UCMPGT
  $B2B1  D8 B8 B2                   JUMPF_abs              $B2B8
  $B2B4  44                         LOADL_qimm   ; inline operand = 4
  $B2B5  D6 B9 B2                   JUMP_abs               $B2B9
 >$B2B8  45                         LOADL_qimm   ; inline operand = 5
 >$B2B9  CF                         RETURN

; ============================================================
; sub $B2BA   (frame_off=+0, body @ $B2BF)
; ============================================================
  $B2BF  A0 0B 00                   BYTE_LOADL_far         $000B
  $B2C2  B3                         PUSHL
  $B2C3  A0 0D 00                   BYTE_LOADL_far         $000D
  $B2C6  5D                         LOADR_qimm   ; inline operand = 13
  $B2C7  B5                         MULT
  $B2C8  B4                         POPR
  $B2C9  BB                         ADD
  $B2CA  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B2CD  BB                         ADD
  $B2CE  D3                         BYTE_DEREF
  $B2CF  54                         LOADR_qimm   ; inline operand = 4
  $B2D0  C0                         CMPEQ
  $B2D1  D7 DC B2                   JUMPT_abs              $B2DC
  $B2D4  A5 25 7C                   BYTE_LOADL_abs         $7C25 (hazard_param_a)
  $B2D7  53                         LOADR_qimm   ; inline operand = 3
  $B2D8  C1                         CMPNE
  $B2D9  D7 E0 B2                   JUMPT_abs              $B2E0
 >$B2DC  40                         LOADL_qimm   ; inline operand = 0
  $B2DD  D6 E1 B2                   JUMP_abs               $B2E1
 >$B2E0  41                         LOADL_qimm   ; inline operand = 1
 >$B2E1  CF                         RETURN

; ============================================================
; sub $B2E2   (frame_off=-2, body @ $B2E7)
; ============================================================
  $B2E7  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B2EA  8F 12                      BYTE_ADD_imm1          +18
  $B2EC  D3                         BYTE_DEREF
  $B2ED  5F                         LOADR_qimm   ; inline operand = 15
  $B2EE  DA                         AND
  $B2EF  B3                         PUSHL
  $B2F0  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B2F3  8F 12                      BYTE_ADD_imm1          +18
  $B2F5  D3                         BYTE_DEREF
  $B2F6  54                         LOADR_qimm   ; inline operand = 4
  $B2F7  BE                         URSHIFT
  $B2F8  B3                         PUSHL
  $B2F9  E9 BA B2 04                CALL_abs_imm1          $B2BA (is_cell_passable) {bytecode}, $04
  $B2FD  D8 73 B3                   JUMPF_abs              $B373
  $B300  3C                         PUSH_quick   ; inline operand = 12
  $B301  8E 2B A8                   PUSH_imm2              $A82B
  $B304  8E F4 00                   PUSH_imm2              $00F4
  $B307  62                         PUSH_qimm   ; inline operand = 2
  $B308  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B30C  5C                         LOADR_qimm   ; inline operand = 12
  $B30D  DA                         AND
  $B30E  D8 15 B3                   JUMPF_abs              $B315
  $B311  46                         LOADL_qimm   ; inline operand = 6
  $B312  D6 1A B3                   JUMP_abs               $B31A
 >$B315  3C                         PUSH_quick   ; inline operand = 12
  $B316  E9 59 B2 02                CALL_abs_imm1          $B259 (classify_officer_stats) {bytecode}, $02
 >$B31A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B31D  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B320  E9 59 B2 02                CALL_abs_imm1          $B259 (classify_officer_stats) {bytecode}, $02
  $B324  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B327  0D                         LOADL_quick   ; inline operand = 13
  $B328  8C F4 01                   LOADR_imm2             $01F4
  $B32B  C6                         UCMPLT
  $B32C  D8 35 B3                   JUMPF_abs              $B335
  $B32F  0D                         LOADL_quick   ; inline operand = 13
  $B330  1E                         LOADR_quick   ; inline operand = 14
  $B331  C6                         UCMPLT
  $B332  D7 4D B3                   JUMPT_abs              $B34D
 >$B335  0C                         LOADL_quick   ; inline operand = 12
  $B336  A6 F9 7B                   LOADR_abs              $7BF9
  $B339  C0                         CMPEQ
  $B33A  D8 4F B3                   JUMPF_abs              $B34F
  $B33D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B340  53                         LOADR_qimm   ; inline operand = 3
  $B341  C1                         CMPNE
  $B342  D7 4D B3                   JUMPT_abs              $B34D
  $B345  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B348  52                         LOADR_qimm   ; inline operand = 2
  $B349  C1                         CMPNE
  $B34A  D8 4F B3                   JUMPF_abs              $B34F
 >$B34D  41                         LOADL_qimm   ; inline operand = 1
  $B34E  CF                         RETURN
 >$B34F  0D                         LOADL_quick   ; inline operand = 13
  $B350  1E                         LOADR_quick   ; inline operand = 14
  $B351  C6                         UCMPLT
  $B352  D8 73 B3                   JUMPF_abs              $B373
  $B355  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B358  8C 52 BC                   LOADR_imm2             $BC52
  $B35B  BB                         ADD
  $B35C  D3                         BYTE_DEREF
  $B35D  B3                         PUSHL
  $B35E  8D 64                      BYTE_PUSH_imm1         +100
  $B360  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B364  B4                         POPR
  $B365  C6                         UCMPLT
  $B366  D8 6D B3                   JUMPF_abs              $B36D
  $B369  41                         LOADL_qimm   ; inline operand = 1
  $B36A  D6 6E B3                   JUMP_abs               $B36E
 >$B36D  40                         LOADL_qimm   ; inline operand = 0
 >$B36E  D8 73 B3                   JUMPF_abs              $B373
  $B371  41                         LOADL_qimm   ; inline operand = 1
  $B372  CF                         RETURN
 >$B373  40                         LOADL_qimm   ; inline operand = 0
  $B374  CF                         RETURN

; ============================================================
; sub $B375   (frame_off=-3, body @ $B37A)
; ============================================================
  $B37A  40                         LOADL_qimm   ; inline operand = 0
  $B37B  D6 BA B3                   JUMP_abs               $B3BA
 >$B37E  A0 0B 00                   BYTE_LOADL_far         $000B
  $B381  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B384  A0 0D 00                   BYTE_LOADL_far         $000D
  $B387  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B38A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B38D  B3                         PUSHL
  $B38E  DE FD FF                   LEAL_far               $FFFD
  $B391  B3                         PUSHL
  $B392  DE FE FF                   LEAL_far               $FFFE
  $B395  B3                         PUSHL
  $B396  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B39A  D8 B6 B3                   JUMPF_abs              $B3B6
  $B39D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B3A0  B3                         PUSHL
  $B3A1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B3A4  B3                         PUSHL
  $B3A5  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3A8  B3                         PUSHL
  $B3A9  A0 0B 00                   BYTE_LOADL_far         $000B
  $B3AC  B3                         PUSHL
  $B3AD  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $B3B1  D8 B6 B3                   JUMPF_abs              $B3B6
  $B3B4  41                         LOADL_qimm   ; inline operand = 1
  $B3B5  CF                         RETURN
 >$B3B6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B3B9  D0                         INC
 >$B3BA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B3BD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B3C0  56                         LOADR_qimm   ; inline operand = 6
  $B3C1  C6                         UCMPLT
  $B3C2  D7 7E B3                   JUMPT_abs              $B37E
  $B3C5  40                         LOADL_qimm   ; inline operand = 0
  $B3C6  CF                         RETURN

; ============================================================
; sub $B3C7   (frame_off=+0, body @ $B3CC)
; ============================================================
  $B3CC  A0 0B 00                   BYTE_LOADL_far         $000B
  $B3CF  A9 11 7D                   BYTE_STORE_abs         $7D11 (melee_target_col)
  $B3D2  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3D5  A9 12 7D                   BYTE_STORE_abs         $7D12 (melee_target_row)
  $B3D8  CF                         RETURN

; ============================================================
; sub $B3D9   (frame_off=-6, body @ $B3DE)
; ============================================================
  $B3DE  40                         LOADL_qimm   ; inline operand = 0
  $B3DF  D6 4D B4                   JUMP_abs               $B44D
 >$B3E2  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3E5  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B3E8  A0 0F 00                   BYTE_LOADL_far         $000F
  $B3EB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B3EE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B3F1  B3                         PUSHL
  $B3F2  DE FD FF                   LEAL_far               $FFFD
  $B3F5  B3                         PUSHL
  $B3F6  DE FE FF                   LEAL_far               $FFFE
  $B3F9  B3                         PUSHL
  $B3FA  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B3FE  D8 49 B4                   JUMPF_abs              $B449
  $B401  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B404  B3                         PUSHL
  $B405  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B408  5D                         LOADR_qimm   ; inline operand = 13
  $B409  B5                         MULT
  $B40A  B4                         POPR
  $B40B  BB                         ADD
  $B40C  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B40F  BB                         ADD
  $B410  D3                         BYTE_DEREF
  $B411  5F                         LOADR_qimm   ; inline operand = 15
  $B412  DA                         AND
  $B413  D8 49 B4                   JUMPF_abs              $B449
  $B416  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B419  B3                         PUSHL
  $B41A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B41D  B3                         PUSHL
  $B41E  A0 0F 00                   BYTE_LOADL_far         $000F
  $B421  B3                         PUSHL
  $B422  A0 0D 00                   BYTE_LOADL_far         $000D
  $B425  B3                         PUSHL
  $B426  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $B42A  D8 49 B4                   JUMPF_abs              $B449
  $B42D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B430  B3                         PUSHL
  $B431  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B434  B3                         PUSHL
  $B435  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B439  29                         STORE_quick   ; inline operand = 9
  $B43A  B3                         PUSHL
  $B43B  3C                         PUSH_quick   ; inline operand = 12
  $B43C  E9 9B 92 04                CALL_abs_imm1          $929B (can_attack) {native}, $04
  $B440  D8 49 B4                   JUMPF_abs              $B449
  $B443  09                         LOADL_quick   ; inline operand = 9
  $B444  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B447  41                         LOADL_qimm   ; inline operand = 1
  $B448  CF                         RETURN
 >$B449  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B44C  D0                         INC
 >$B44D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B450  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B453  56                         LOADR_qimm   ; inline operand = 6
  $B454  C6                         UCMPLT
  $B455  D7 E2 B3                   JUMPT_abs              $B3E2
  $B458  40                         LOADL_qimm   ; inline operand = 0
  $B459  CF                         RETURN

; ============================================================
; sub $B45A   (frame_off=-14, body @ $B45F)
; ============================================================
  $B45F  40                         LOADL_qimm   ; inline operand = 0
  $B460  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B463  3C                         PUSH_quick   ; inline operand = 12
  $B464  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B468  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $B46B  0C                         LOADL_quick   ; inline operand = 12
  $B46C  8F 12                      BYTE_ADD_imm1          +18
  $B46E  D3                         BYTE_DEREF
  $B46F  54                         LOADR_qimm   ; inline operand = 4
  $B470  BE                         URSHIFT
  $B471  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B474  0C                         LOADL_quick   ; inline operand = 12
  $B475  8F 12                      BYTE_ADD_imm1          +18
  $B477  D3                         BYTE_DEREF
  $B478  5F                         LOADR_qimm   ; inline operand = 15
  $B479  DA                         AND
  $B47A  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B47D  3C                         PUSH_quick   ; inline operand = 12
  $B47E  8E 2B A8                   PUSH_imm2              $A82B
  $B481  8E F4 00                   PUSH_imm2              $00F4
  $B484  62                         PUSH_qimm   ; inline operand = 2
  $B485  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B489  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B48C  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B48F  51                         LOADR_qimm   ; inline operand = 1
  $B490  C0                         CMPEQ
  $B491  D8 98 B4                   JUMPF_abs              $B498
  $B494  42                         LOADL_qimm   ; inline operand = 2
  $B495  D6 99 B4                   JUMP_abs               $B499
 >$B498  48                         LOADL_qimm   ; inline operand = 8
 >$B499  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B49C  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B49F  51                         LOADR_qimm   ; inline operand = 1
  $B4A0  C0                         CMPEQ
  $B4A1  D8 A8 B4                   JUMPF_abs              $B4A8
  $B4A4  41                         LOADL_qimm   ; inline operand = 1
  $B4A5  D6 AA B4                   JUMP_abs               $B4AA
 >$B4A8  89 20                      BYTE_LOADL_imm1        +32
 >$B4AA  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B4AD  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B4B0  5A                         LOADR_qimm   ; inline operand = 10
  $B4B1  DA                         AND
  $B4B2  D8 DE B4                   JUMPF_abs              $B4DE
  $B4B5  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B4B8  B3                         PUSHL
  $B4B9  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B4BC  B4                         POPR
  $B4BD  C0                         CMPEQ
  $B4BE  D8 DE B4                   JUMPF_abs              $B4DE
  $B4C1  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B4C4  B3                         PUSHL
  $B4C5  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $B4C8  B4                         POPR
  $B4C9  DA                         AND
  $B4CA  D8 DE B4                   JUMPF_abs              $B4DE
  $B4CD  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4D0  B3                         PUSHL
  $B4D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4D4  B3                         PUSHL
  $B4D5  3C                         PUSH_quick   ; inline operand = 12
  $B4D6  E9 D9 B3 06                CALL_abs_imm1          $B3D9 (find_attackable_adjacent) {bytecode}, $06
  $B4DA  D8 DE B4                   JUMPF_abs              $B4DE
  $B4DD  CF                         RETURN
 >$B4DE  40                         LOADL_qimm   ; inline operand = 0
  $B4DF  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B4E2  40                         LOADL_qimm   ; inline operand = 0
  $B4E3  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B4E6  D6 C5 B5                   JUMP_abs               $B5C5
 >$B4E9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B4EC  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $B4EF  BB                         ADD
  $B4F0  D3                         BYTE_DEREF
  $B4F1  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B4F4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4F7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B4FA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4FD  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B500  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B503  B3                         PUSHL
  $B504  DE FC FF                   LEAL_far               $FFFC
  $B507  B3                         PUSHL
  $B508  DE FD FF                   LEAL_far               $FFFD
  $B50B  B3                         PUSHL
  $B50C  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B510  D8 BE B5                   JUMPF_abs              $B5BE
  $B513  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B516  B3                         PUSHL
  $B517  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B51A  5D                         LOADR_qimm   ; inline operand = 13
  $B51B  B5                         MULT
  $B51C  B4                         POPR
  $B51D  BB                         ADD
  $B51E  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B521  BB                         ADD
  $B522  D3                         BYTE_DEREF
  $B523  5F                         LOADR_qimm   ; inline operand = 15
  $B524  DA                         AND
  $B525  D8 BE B5                   JUMPF_abs              $B5BE
  $B528  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B52B  B3                         PUSHL
  $B52C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B52F  B3                         PUSHL
  $B530  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B533  B3                         PUSHL
  $B534  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B537  B3                         PUSHL
  $B538  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $B53C  D7 BE B5                   JUMPT_abs              $B5BE
  $B53F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B542  B3                         PUSHL
  $B543  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B546  5D                         LOADR_qimm   ; inline operand = 13
  $B547  B5                         MULT
  $B548  B4                         POPR
  $B549  BB                         ADD
  $B54A  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B54D  BB                         ADD
  $B54E  D3                         BYTE_DEREF
  $B54F  8C 80 00                   LOADR_imm2             $0080
  $B552  DA                         AND
  $B553  D8 70 B5                   JUMPF_abs              $B570
  $B556  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B559  8B 14                      BYTE_LOADR_imm1        +20
  $B55B  B5                         MULT
  $B55C  B3                         PUSHL
  $B55D  8D 64                      BYTE_PUSH_imm1         +100
  $B55F  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B563  B4                         POPR
  $B564  C6                         UCMPLT
  $B565  D8 6C B5                   JUMPF_abs              $B56C
  $B568  41                         LOADL_qimm   ; inline operand = 1
  $B569  D6 6D B5                   JUMP_abs               $B56D
 >$B56C  40                         LOADL_qimm   ; inline operand = 0
 >$B56D  D8 BE B5                   JUMPF_abs              $B5BE
 >$B570  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B573  B3                         PUSHL
  $B574  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B577  B3                         PUSHL
  $B578  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B57C  25                         STORE_quick   ; inline operand = 5
  $B57D  35                         PUSH_quick   ; inline operand = 5
  $B57E  8E 12 AD                   PUSH_imm2              $AD12
  $B581  8E EE 00                   PUSH_imm2              $00EE
  $B584  62                         PUSH_qimm   ; inline operand = 2
  $B585  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B589  D8 91 B5                   JUMPF_abs              $B591
  $B58C  05                         LOADL_quick   ; inline operand = 5
  $B58D  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B590  CF                         RETURN
 >$B591  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B594  B3                         PUSHL
  $B595  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B598  B3                         PUSHL
  $B599  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B59C  B3                         PUSHL
  $B59D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B5A0  B3                         PUSHL
  $B5A1  E9 AE 8F 08                CALL_abs_imm1          $8FAE (count_attackable_adjacent) {native}, $08
  $B5A5  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B5A8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5AB  B3                         PUSHL
  $B5AC  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B5AF  B4                         POPR
  $B5B0  C6                         UCMPLT
  $B5B1  D8 BE B5                   JUMPF_abs              $B5BE
  $B5B4  05                         LOADL_quick   ; inline operand = 5
  $B5B5  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
  $B5B8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5BB  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B5BE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5C1  D0                         INC
  $B5C2  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B5C5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5C8  56                         LOADR_qimm   ; inline operand = 6
  $B5C9  C6                         UCMPLT
  $B5CA  D7 E9 B4                   JUMPT_abs              $B4E9
  $B5CD  CF                         RETURN

; ============================================================
; sub $B5CE   (frame_off=-3, body @ $B5D3)
; ============================================================
  $B5D3  40                         LOADL_qimm   ; inline operand = 0
  $B5D4  D6 17 B6                   JUMP_abs               $B617
 >$B5D7  A0 0B 00                   BYTE_LOADL_far         $000B
  $B5DA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B5DD  A0 0D 00                   BYTE_LOADL_far         $000D
  $B5E0  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B5E3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B5E6  B3                         PUSHL
  $B5E7  DE FD FF                   LEAL_far               $FFFD
  $B5EA  B3                         PUSHL
  $B5EB  DE FE FF                   LEAL_far               $FFFE
  $B5EE  B3                         PUSHL
  $B5EF  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B5F3  D8 13 B6                   JUMPF_abs              $B613
  $B5F6  0E                         LOADL_quick   ; inline operand = 14
  $B5F7  8F 11                      BYTE_ADD_imm1          +17
  $B5F9  D3                         BYTE_DEREF
  $B5FA  B3                         PUSHL
  $B5FB  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B5FE  B3                         PUSHL
  $B5FF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B602  B3                         PUSHL
  $B603  8E BC A8                   PUSH_imm2              $A8BC
  $B606  8E F4 00                   PUSH_imm2              $00F4
  $B609  62                         PUSH_qimm   ; inline operand = 2
  $B60A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B60E  D7 13 B6                   JUMPT_abs              $B613
  $B611  40                         LOADL_qimm   ; inline operand = 0
  $B612  CF                         RETURN
 >$B613  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B616  D0                         INC
 >$B617  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B61A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B61D  56                         LOADR_qimm   ; inline operand = 6
  $B61E  C6                         UCMPLT
  $B61F  D7 D7 B5                   JUMPT_abs              $B5D7
  $B622  41                         LOADL_qimm   ; inline operand = 1
  $B623  CF                         RETURN

; ============================================================
; sub $B624   (frame_off=-3, body @ $B629)
; ============================================================
  $B629  40                         LOADL_qimm   ; inline operand = 0
  $B62A  D6 6B B6                   JUMP_abs               $B66B
 >$B62D  A0 0B 00                   BYTE_LOADL_far         $000B
  $B630  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B633  A0 0D 00                   BYTE_LOADL_far         $000D
  $B636  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B639  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B63C  B3                         PUSHL
  $B63D  DE FD FF                   LEAL_far               $FFFD
  $B640  B3                         PUSHL
  $B641  DE FE FF                   LEAL_far               $FFFE
  $B644  B3                         PUSHL
  $B645  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B649  D8 67 B6                   JUMPF_abs              $B667
  $B64C  A0 0F 00                   BYTE_LOADL_far         $000F
  $B64F  B3                         PUSHL
  $B650  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B653  B3                         PUSHL
  $B654  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B657  5D                         LOADR_qimm   ; inline operand = 13
  $B658  B5                         MULT
  $B659  B4                         POPR
  $B65A  BB                         ADD
  $B65B  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B65E  BB                         ADD
  $B65F  D3                         BYTE_DEREF
  $B660  B4                         POPR
  $B661  C0                         CMPEQ
  $B662  D8 67 B6                   JUMPF_abs              $B667
  $B665  41                         LOADL_qimm   ; inline operand = 1
  $B666  CF                         RETURN
 >$B667  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B66A  D0                         INC
 >$B66B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B66E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B671  56                         LOADR_qimm   ; inline operand = 6
  $B672  C6                         UCMPLT
  $B673  D7 2D B6                   JUMPT_abs              $B62D
  $B676  40                         LOADL_qimm   ; inline operand = 0
  $B677  CF                         RETURN

; ============================================================
; sub $B678   (frame_off=+0, body @ $B67D)
; ============================================================
  $B67D  A0 0B 00                   BYTE_LOADL_far         $000B
  $B680  56                         LOADR_qimm   ; inline operand = 6
  $B681  C0                         CMPEQ
  $B682  D8 8E B6                   JUMPF_abs              $B68E
  $B685  A0 0D 00                   BYTE_LOADL_far         $000D
  $B688  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $B68B  D6 9C B6                   JUMP_abs               $B69C
 >$B68E  A0 0D 00                   BYTE_LOADL_far         $000D
  $B691  B3                         PUSHL
  $B692  A0 0B 00                   BYTE_LOADL_far         $000B
  $B695  56                         LOADR_qimm   ; inline operand = 6
  $B696  B5                         MULT
  $B697  B4                         POPR
  $B698  BB                         ADD
  $B699  8C 59 BC                   LOADR_imm2             $BC59
 >$B69C  BB                         ADD
  $B69D  D3                         BYTE_DEREF
  $B69E  CF                         RETURN

; ============================================================
; sub $B69F   (frame_off=+0, body @ $B6A4)
; ============================================================
  $B6A4  A0 0F 00                   BYTE_LOADL_far         $000F
  $B6A7  8C FF 00                   LOADR_imm2             $00FF
  $B6AA  C1                         CMPNE
  $B6AB  D8 C8 B6                   JUMPF_abs              $B6C8
  $B6AE  A0 0F 00                   BYTE_LOADL_far         $000F
  $B6B1  51                         LOADR_qimm   ; inline operand = 1
  $B6B2  C0                         CMPEQ
  $B6B3  D8 BA B6                   JUMPF_abs              $B6BA
  $B6B6  0D                         LOADL_quick   ; inline operand = 13
  $B6B7  D6 BB B6                   JUMP_abs               $B6BB
 >$B6BA  0C                         LOADL_quick   ; inline operand = 12
 >$B6BB  B3                         PUSHL
  $B6BC  8E B2 AD                   PUSH_imm2              $ADB2
  $B6BF  8E EE 00                   PUSH_imm2              $00EE
  $B6C2  62                         PUSH_qimm   ; inline operand = 2
  $B6C3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B6C7  CF                         RETURN
 >$B6C8  3C                         PUSH_quick   ; inline operand = 12
  $B6C9  8E B2 AD                   PUSH_imm2              $ADB2
  $B6CC  8E EE 00                   PUSH_imm2              $00EE
  $B6CF  62                         PUSH_qimm   ; inline operand = 2
  $B6D0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B6D4  3D                         PUSH_quick   ; inline operand = 13
  $B6D5  8E B2 AD                   PUSH_imm2              $ADB2
  $B6D8  8E EE 00                   PUSH_imm2              $00EE
  $B6DB  62                         PUSH_qimm   ; inline operand = 2
  $B6DC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B6E0  CF                         RETURN

; ============================================================
; sub $B6E1   (frame_off=+0, body @ $B6E6)
; ============================================================
  $B6E6  0C                         LOADL_quick   ; inline operand = 12
  $B6E7  7C                         ADD_qimm   ; inline operand = 12
  $B6E8  B0                         DEREF
  $B6E9  A6 16 7D                   LOADR_abs              $7D16
  $B6EC  C6                         UCMPLT
  $B6ED  D8 00 B7                   JUMPF_abs              $B700
  $B6F0  0D                         LOADL_quick   ; inline operand = 13
  $B6F1  7C                         ADD_qimm   ; inline operand = 12
  $B6F2  B0                         DEREF
  $B6F3  A6 18 7D                   LOADR_abs              $7D18
  $B6F6  C6                         UCMPLT
  $B6F7  D8 FE B6                   JUMPF_abs              $B6FE
  $B6FA  42                         LOADL_qimm   ; inline operand = 2
  $B6FB  D6 FF B6                   JUMP_abs               $B6FF
 >$B6FE  41                         LOADL_qimm   ; inline operand = 1
 >$B6FF  CF                         RETURN
 >$B700  0D                         LOADL_quick   ; inline operand = 13
  $B701  7C                         ADD_qimm   ; inline operand = 12
  $B702  B0                         DEREF
  $B703  A6 18 7D                   LOADR_abs              $7D18
  $B706  C6                         UCMPLT
  $B707  D8 0E B7                   JUMPF_abs              $B70E
  $B70A  40                         LOADL_qimm   ; inline operand = 0
  $B70B  D6 11 B7                   JUMP_abs               $B711
 >$B70E  8A FF 00                   LOADL_imm2             $00FF
 >$B711  CF                         RETURN

; ============================================================
; sub $B712   (frame_off=-6, body @ $B717)
; ============================================================
  $B717  40                         LOADL_qimm   ; inline operand = 0
  $B718  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B71B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B71E  0C                         LOADL_quick   ; inline operand = 12
  $B71F  8F 13                      BYTE_ADD_imm1          +19
  $B721  B0                         DEREF
  $B722  2B                         STORE_quick   ; inline operand = 11
  $B723  0D                         LOADL_quick   ; inline operand = 13
  $B724  8F 13                      BYTE_ADD_imm1          +19
  $B726  B0                         DEREF
  $B727  2A                         STORE_quick   ; inline operand = 10
  $B728  A0 13 00                   BYTE_LOADL_far         $0013
  $B72B  B3                         PUSHL
  $B72C  A0 11 00                   BYTE_LOADL_far         $0011
  $B72F  B3                         PUSHL
  $B730  3D                         PUSH_quick   ; inline operand = 13
  $B731  3C                         PUSH_quick   ; inline operand = 12
  $B732  E9 B8 8C 08                CALL_abs_imm1          $8CB8 (eliminate_unit) {native}, $08
  $B736  3E                         PUSH_quick   ; inline operand = 14
  $B737  0D                         LOADL_quick   ; inline operand = 13
  $B738  7C                         ADD_qimm   ; inline operand = 12
  $B739  B4                         POPR
  $B73A  B3                         PUSHL
  $B73B  B0                         DEREF
  $B73C  BC                         SUB
  $B73D  B1                         POPSTORE
  $B73E  0C                         LOADL_quick   ; inline operand = 12
  $B73F  8F 13                      BYTE_ADD_imm1          +19
  $B741  B0                         DEREF
  $B742  8B FF                      BYTE_LOADR_imm1        -1
  $B744  C0                         CMPEQ
  $B745  D8 52 B7                   JUMPF_abs              $B752
  $B748  0C                         LOADL_quick   ; inline operand = 12
  $B749  8F 13                      BYTE_ADD_imm1          +19
  $B74B  B3                         PUSHL
  $B74C  0B                         LOADL_quick   ; inline operand = 11
  $B74D  B1                         POPSTORE
  $B74E  41                         LOADL_qimm   ; inline operand = 1
  $B74F  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B752  0D                         LOADL_quick   ; inline operand = 13
  $B753  8F 13                      BYTE_ADD_imm1          +19
  $B755  B0                         DEREF
  $B756  8B FF                      BYTE_LOADR_imm1        -1
  $B758  C0                         CMPEQ
  $B759  D8 66 B7                   JUMPF_abs              $B766
  $B75C  0D                         LOADL_quick   ; inline operand = 13
  $B75D  8F 13                      BYTE_ADD_imm1          +19
  $B75F  B3                         PUSHL
  $B760  0A                         LOADL_quick   ; inline operand = 10
  $B761  B1                         POPSTORE
  $B762  41                         LOADL_qimm   ; inline operand = 1
  $B763  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$B766  A0 13 00                   BYTE_LOADL_far         $0013
  $B769  B3                         PUSHL
  $B76A  3D                         PUSH_quick   ; inline operand = 13
  $B76B  3C                         PUSH_quick   ; inline operand = 12
  $B76C  E9 5B 8D 06                CALL_abs_imm1          $8D5B (announce_unit_result) {native}, $06
  $B770  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B773  D8 7D B7                   JUMPF_abs              $B77D
  $B776  0C                         LOADL_quick   ; inline operand = 12
  $B777  8F 13                      BYTE_ADD_imm1          +19
  $B779  B3                         PUSHL
  $B77A  89 FF                      BYTE_LOADL_imm1        -1
  $B77C  B1                         POPSTORE
 >$B77D  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B780  D8 8A B7                   JUMPF_abs              $B78A
  $B783  0D                         LOADL_quick   ; inline operand = 13
  $B784  8F 13                      BYTE_ADD_imm1          +19
  $B786  B3                         PUSHL
  $B787  89 FF                      BYTE_LOADL_imm1        -1
  $B789  B1                         POPSTORE
 >$B78A  CF                         RETURN

; ============================================================
; sub $B78B   (frame_off=-8, body @ $B790)
; ============================================================
  $B790  40                         LOADL_qimm   ; inline operand = 0
  $B791  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B794  A0 11 00                   BYTE_LOADL_far         $0011
  $B797  D8 36 B8                   JUMPF_abs              $B836
  $B79A  3D                         PUSH_quick   ; inline operand = 13
  $B79B  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B79F  D8 A9 B7                   JUMPF_abs              $B7A9
  $B7A2  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B7A5  D1                         DEC
  $B7A6  D6 AA B7                   JUMP_abs               $B7AA
 >$B7A9  40                         LOADL_qimm   ; inline operand = 0
 >$B7AA  CD                         SWAP
  $B7AB  0E                         LOADL_quick   ; inline operand = 14
  $B7AC  BB                         ADD
  $B7AD  2E                         STORE_quick   ; inline operand = 14
 >$B7AE  41                         LOADL_qimm   ; inline operand = 1
 >$B7AF  85 F9                      STORE_near             $F9
  $B7B1  3C                         PUSH_quick   ; inline operand = 12
  $B7B2  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $B7B6  2B                         STORE_quick   ; inline operand = 11
  $B7B7  3D                         PUSH_quick   ; inline operand = 13
  $B7B8  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $B7BC  2A                         STORE_quick   ; inline operand = 10
  $B7BD  3D                         PUSH_quick   ; inline operand = 13
  $B7BE  3E                         PUSH_quick   ; inline operand = 14
  $B7BF  A5 13 7D                   BYTE_LOADL_abs         $7D13 (attack_result_a)
  $B7C2  B3                         PUSHL
  $B7C3  3A                         PUSH_quick   ; inline operand = 10
  $B7C4  3B                         PUSH_quick   ; inline operand = 11
  $B7C5  E9 55 91 0A                CALL_abs_imm1          $9155 (calc_melee_damage) {native}, $0A
  $B7C9  CB                         MINUS
  $B7CA  A8 16 7D                   STORE_abs              $7D16
  $B7CD  3C                         PUSH_quick   ; inline operand = 12
  $B7CE  87 F9                      PUSH_near              $F9
  $B7D0  A5 14 7D                   BYTE_LOADL_abs         $7D14 (attack_result_b)
  $B7D3  B3                         PUSHL
  $B7D4  3B                         PUSH_quick   ; inline operand = 11
  $B7D5  3A                         PUSH_quick   ; inline operand = 10
  $B7D6  E9 55 91 0A                CALL_abs_imm1          $9155 (calc_melee_damage) {native}, $0A
  $B7DA  CB                         MINUS
  $B7DB  A8 18 7D                   STORE_abs              $7D18
  $B7DE  3C                         PUSH_quick   ; inline operand = 12
  $B7DF  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $B7E3  B3                         PUSHL
  $B7E4  AA 16 7D                   PUSH_abs               $7D16
  $B7E7  0C                         LOADL_quick   ; inline operand = 12
  $B7E8  7C                         ADD_qimm   ; inline operand = 12
  $B7E9  B0                         DEREF
  $B7EA  B3                         PUSHL
  $B7EB  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B7EF  B3                         PUSHL
  $B7F0  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $B7F4  B3                         PUSHL
  $B7F5  3C                         PUSH_quick   ; inline operand = 12
  $B7F6  E9 20 90 04                CALL_abs_imm1          $9020 (reduce_unit_troops) {native}, $04
  $B7FA  3D                         PUSH_quick   ; inline operand = 13
  $B7FB  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $B7FF  B3                         PUSHL
  $B800  AA 18 7D                   PUSH_abs               $7D18
  $B803  0D                         LOADL_quick   ; inline operand = 13
  $B804  7C                         ADD_qimm   ; inline operand = 12
  $B805  B0                         DEREF
  $B806  B3                         PUSHL
  $B807  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B80B  B3                         PUSHL
  $B80C  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $B810  B3                         PUSHL
  $B811  3D                         PUSH_quick   ; inline operand = 13
  $B812  E9 20 90 04                CALL_abs_imm1          $9020 (reduce_unit_troops) {native}, $04
  $B816  A5 0C 7D                   BYTE_LOADL_abs         $7D0C (battle_action_type)
  $B819  54                         LOADR_qimm   ; inline operand = 4
  $B81A  C0                         CMPEQ
  $B81B  D8 4C B8                   JUMPF_abs              $B84C
  $B81E  0C                         LOADL_quick   ; inline operand = 12
  $B81F  74                         ADD_qimm   ; inline operand = 4
  $B820  D3                         BYTE_DEREF
  $B821  B3                         PUSHL
  $B822  89 64                      BYTE_LOADL_imm1        +100
  $B824  B4                         POPR
  $B825  BC                         SUB
  $B826  B3                         PUSHL
  $B827  8D 64                      BYTE_PUSH_imm1         +100
  $B829  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B82D  B4                         POPR
  $B82E  C6                         UCMPLT
  $B82F  D8 44 B8                   JUMPF_abs              $B844
  $B832  41                         LOADL_qimm   ; inline operand = 1
  $B833  D6 45 B8                   JUMP_abs               $B845
 >$B836  3D                         PUSH_quick   ; inline operand = 13
  $B837  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $B83B  D7 AE B7                   JUMPT_abs              $B7AE
  $B83E  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B841  D6 AF B7                   JUMP_abs               $B7AF
 >$B844  40                         LOADL_qimm   ; inline operand = 0
 >$B845  D8 4C B8                   JUMPF_abs              $B84C
  $B848  41                         LOADL_qimm   ; inline operand = 1
  $B849  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$B84C  3D                         PUSH_quick   ; inline operand = 13
  $B84D  3C                         PUSH_quick   ; inline operand = 12
  $B84E  E9 E1 B6 04                CALL_abs_imm1          $B6E1 (duel_outcome) {bytecode}, $04
  $B852  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B855  D9 04 00 00 00 6A B8 01 00 7C B8 02 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 0=>$B86A 1=>$B87C 2=>$B889 255=>$B89C default=>$B878
 >$B86A  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B86D  B3                         PUSHL
  $B86E  61                         PUSH_qimm   ; inline operand = 1
  $B86F  AA 16 7D                   PUSH_abs               $7D16
 >$B872  3C                         PUSH_quick   ; inline operand = 12
  $B873  3D                         PUSH_quick   ; inline operand = 13
 >$B874  E9 12 B7 0A                CALL_abs_imm1          $B712 (apply_duel_result) {bytecode}, $0A
 >$B878  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B87B  CF                         RETURN
 >$B87C  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B87F  B3                         PUSHL
  $B880  61                         PUSH_qimm   ; inline operand = 1
  $B881  AA 18 7D                   PUSH_abs               $7D18
  $B884  3D                         PUSH_quick   ; inline operand = 13
  $B885  3C                         PUSH_quick   ; inline operand = 12
  $B886  D6 74 B8                   JUMP_abs               $B874
 >$B889  0C                         LOADL_quick   ; inline operand = 12
  $B88A  8F 10                      BYTE_ADD_imm1          +16
  $B88C  B3                         PUSHL
  $B88D  89 64                      BYTE_LOADL_imm1        +100
  $B88F  D4                         BYTE_POPSTORE
  $B890  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B893  B3                         PUSHL
  $B894  61                         PUSH_qimm   ; inline operand = 1
  $B895  0C                         LOADL_quick   ; inline operand = 12
  $B896  7C                         ADD_qimm   ; inline operand = 12
  $B897  B0                         DEREF
  $B898  B3                         PUSHL
  $B899  D6 72 B8                   JUMP_abs               $B872
 >$B89C  AA 18 7D                   PUSH_abs               $7D18
  $B89F  0D                         LOADL_quick   ; inline operand = 13
  $B8A0  7C                         ADD_qimm   ; inline operand = 12
  $B8A1  B4                         POPR
  $B8A2  B3                         PUSHL
  $B8A3  B0                         DEREF
  $B8A4  BC                         SUB
  $B8A5  B1                         POPSTORE
  $B8A6  AA 16 7D                   PUSH_abs               $7D16
  $B8A9  0C                         LOADL_quick   ; inline operand = 12
  $B8AA  7C                         ADD_qimm   ; inline operand = 12
  $B8AB  B4                         POPR
  $B8AC  B3                         PUSHL
  $B8AD  B0                         DEREF
  $B8AE  BC                         SUB
  $B8AF  B1                         POPSTORE
  $B8B0  D6 78 B8                   JUMP_abs               $B878

; ============================================================
; sub $B8B3   (frame_off=-1, body @ $B8B8)
; ============================================================
  $B8B8  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8BB  B3                         PUSHL
  $B8BC  A0 0D 00                   BYTE_LOADL_far         $000D
  $B8BF  5D                         LOADR_qimm   ; inline operand = 13
  $B8C0  B5                         MULT
  $B8C1  B4                         POPR
  $B8C2  BB                         ADD
  $B8C3  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B8C6  BB                         ADD
  $B8C7  D3                         BYTE_DEREF
  $B8C8  B3                         PUSHL
  $B8C9  E9 67 90 02                CALL_abs_imm1          $9067 (terrain_attack_base) {native}, $02
  $B8CD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B8D0  A5 25 7C                   BYTE_LOADL_abs         $7C25 (hazard_param_a)
  $B8D3  53                         LOADR_qimm   ; inline operand = 3
  $B8D4  C0                         CMPEQ
  $B8D5  D7 DE B8                   JUMPT_abs              $B8DE
  $B8D8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B8DB  D7 E0 B8                   JUMPT_abs              $B8E0
 >$B8DE  40                         LOADL_qimm   ; inline operand = 0
  $B8DF  CF                         RETURN
 >$B8E0  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8E3  B3                         PUSHL
  $B8E4  A0 0D 00                   BYTE_LOADL_far         $000D
  $B8E7  5D                         LOADR_qimm   ; inline operand = 13
  $B8E8  B5                         MULT
  $B8E9  B4                         POPR
  $B8EA  BB                         ADD
  $B8EB  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B8EE  BB                         ADD
  $B8EF  D3                         BYTE_DEREF
  $B8F0  5F                         LOADR_qimm   ; inline operand = 15
  $B8F1  DA                         AND
  $B8F2  D8 08 B9                   JUMPF_abs              $B908
  $B8F5  A0 0D 00                   BYTE_LOADL_far         $000D
  $B8F8  B3                         PUSHL
  $B8F9  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8FC  B3                         PUSHL
  $B8FD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B900  B3                         PUSHL
  $B901  E9 8F 90 06                CALL_abs_imm1          $908F (calc_attack_strength) {native}, $06
  $B905  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B908  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B90B  B3                         PUSHL
  $B90C  8D 64                      BYTE_PUSH_imm1         +100
  $B90E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B912  B4                         POPR
  $B913  C6                         UCMPLT
  $B914  D8 1B B9                   JUMPF_abs              $B91B
  $B917  41                         LOADL_qimm   ; inline operand = 1
  $B918  D6 1C B9                   JUMP_abs               $B91C
 >$B91B  40                         LOADL_qimm   ; inline operand = 0
 >$B91C  CF                         RETURN

; ============================================================
; sub $B91D   (frame_off=-4, body @ $B922)
; ============================================================
  $B922  0D                         LOADL_quick   ; inline operand = 13
  $B923  B0                         DEREF
  $B924  2B                         STORE_quick   ; inline operand = 11
  $B925  3D                         PUSH_quick   ; inline operand = 13
  $B926  0C                         LOADL_quick   ; inline operand = 12
  $B927  72                         ADD_qimm   ; inline operand = 2
  $B928  B0                         DEREF
  $B929  B3                         PUSHL
  $B92A  8E C7 BA                   PUSH_imm2              $BAC7
  $B92D  8E E0 00                   PUSH_imm2              $00E0
  $B930  62                         PUSH_qimm   ; inline operand = 2
  $B931  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B935  2A                         STORE_quick   ; inline operand = 10
  $B936  0A                         LOADL_quick   ; inline operand = 10
  $B937  D7 40 B9                   JUMPT_abs              $B940
  $B93A  0C                         LOADL_quick   ; inline operand = 12
  $B93B  72                         ADD_qimm   ; inline operand = 2
  $B93C  B3                         PUSHL
  $B93D  D6 41 B9                   JUMP_abs               $B941
 >$B940  3A                         PUSH_quick   ; inline operand = 10
 >$B941  0B                         LOADL_quick   ; inline operand = 11
  $B942  B1                         POPSTORE
  $B943  CF                         RETURN

; ============================================================
; sub $B944   (frame_off=+0, body @ $B949)
; ============================================================
  $B949  A0 0D 00                   BYTE_LOADL_far         $000D
  $B94C  56                         LOADR_qimm   ; inline operand = 6
  $B94D  BA                         UMOD
  $B94E  54                         LOADR_qimm   ; inline operand = 4
  $B94F  BD                         LSHIFT
  $B950  8F 18                      BYTE_ADD_imm1          +24
  $B952  B3                         PUSHL
  $B953  A0 0D 00                   BYTE_LOADL_far         $000D
  $B956  56                         LOADR_qimm   ; inline operand = 6
  $B957  B8                         UDIV
  $B958  5D                         LOADR_qimm   ; inline operand = 13
  $B959  B5                         MULT
  $B95A  8F 36                      BYTE_ADD_imm1          +54
  $B95C  B3                         PUSHL
  $B95D  E9 D6 C3 04                CALL_abs_imm1          $C3D6 (set_cursor_xy_signed) {bytecode}, $04
  $B961  0C                         LOADL_quick   ; inline operand = 12
  $B962  7C                         ADD_qimm   ; inline operand = 12
  $B963  B0                         DEREF
  $B964  B3                         PUSHL
  $B965  60                         PUSH_qimm   ; inline operand = 0
  $B966  3C                         PUSH_quick   ; inline operand = 12
  $B967  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B96B  B3                         PUSHL
  $B96C  8E 7D BC                   PUSH_imm2              $BC7D
  $B96F  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $B973  CF                         RETURN

; ============================================================
; sub $B974   (frame_off=+0, body @ $B979)
; ============================================================
  $B979  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B97C  B3                         PUSHL
  $B97D  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B980  B3                         PUSHL
  $B981  3D                         PUSH_quick   ; inline operand = 13
  $B982  E9 19 80 06                CALL_abs_imm1          $8019 (cell_blocks_unit) {native}, $06
  $B986  D8 8B B9                   JUMPF_abs              $B98B
  $B989  40                         LOADL_qimm   ; inline operand = 0
  $B98A  CF                         RETURN
 >$B98B  0C                         LOADL_quick   ; inline operand = 12
  $B98C  8F 11                      BYTE_ADD_imm1          +17
  $B98E  B3                         PUSHL
  $B98F  40                         LOADL_qimm   ; inline operand = 0
  $B990  D4                         BYTE_POPSTORE
  $B991  0C                         LOADL_quick   ; inline operand = 12
  $B992  8F 12                      BYTE_ADD_imm1          +18
  $B994  B3                         PUSHL
  $B995  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B998  B3                         PUSHL
  $B999  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B99C  54                         LOADR_qimm   ; inline operand = 4
  $B99D  BD                         LSHIFT
  $B99E  B4                         POPR
  $B99F  DB                         OR
  $B9A0  D4                         BYTE_POPSTORE
  $B9A1  41                         LOADL_qimm   ; inline operand = 1
  $B9A2  CF                         RETURN

; ============================================================
; sub $B9A3   (frame_off=-2, body @ $B9A8)
; ============================================================
  $B9A8  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B9AB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B9AE  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B9B1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B9B4  A5 2D 7F                   BYTE_LOADL_abs         $7F2D
  $B9B7  D5 00 00 04 00 DA BA C6 B9 04 BA 5C ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$B9C6 1=>$BA04 2=>$BA5C 3=>$BA8A default=>$BADA
 >$B9C6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9C9  54                         LOADR_qimm   ; inline operand = 4
  $B9CA  C7                         UCMPLE
  $B9CB  D8 D6 B9                   JUMPF_abs              $B9D6
  $B9CE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9D1  56                         LOADR_qimm   ; inline operand = 6
  $B9D2  C7                         UCMPLE
  $B9D3  D7 FE B9                   JUMPT_abs              $B9FE
 >$B9D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9D9  55                         LOADR_qimm   ; inline operand = 5
  $B9DA  C9                         UCMPGE
  $B9DB  D8 EE B9                   JUMPF_abs              $B9EE
  $B9DE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9E1  56                         LOADR_qimm   ; inline operand = 6
  $B9E2  C7                         UCMPLE
  $B9E3  D8 EE B9                   JUMPF_abs              $B9EE
  $B9E6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9E9  55                         LOADR_qimm   ; inline operand = 5
  $B9EA  C7                         UCMPLE
  $B9EB  D7 FE B9                   JUMPT_abs              $B9FE
 >$B9EE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9F1  57                         LOADR_qimm   ; inline operand = 7
  $B9F2  C0                         CMPEQ
  $B9F3  D8 DA BA                   JUMPF_abs              $BADA
  $B9F6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9F9  54                         LOADR_qimm   ; inline operand = 4
  $B9FA  C7                         UCMPLE
  $B9FB  D8 DA BA                   JUMPF_abs              $BADA
 >$B9FE  43                         LOADL_qimm   ; inline operand = 3
  $B9FF  A9 2D 7F                   BYTE_STORE_abs         $7F2D
  $BA02  41                         LOADL_qimm   ; inline operand = 1
  $BA03  CF                         RETURN
 >$BA04  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA07  57                         LOADR_qimm   ; inline operand = 7
  $BA08  C9                         UCMPGE
  $BA09  D8 1C BA                   JUMPF_abs              $BA1C
  $BA0C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA0F  51                         LOADR_qimm   ; inline operand = 1
  $BA10  DA                         AND
  $BA11  D7 1C BA                   JUMPT_abs              $BA1C
  $BA14  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA17  56                         LOADR_qimm   ; inline operand = 6
  $BA18  C7                         UCMPLE
  $BA19  D7 56 BA                   JUMPT_abs              $BA56
 >$BA1C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA1F  57                         LOADR_qimm   ; inline operand = 7
  $BA20  C9                         UCMPGE
  $BA21  D8 36 BA                   JUMPF_abs              $BA36
  $BA24  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA27  51                         LOADR_qimm   ; inline operand = 1
  $BA28  DA                         AND
  $BA29  51                         LOADR_qimm   ; inline operand = 1
  $BA2A  C0                         CMPEQ
  $BA2B  D8 36 BA                   JUMPF_abs              $BA36
  $BA2E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA31  55                         LOADR_qimm   ; inline operand = 5
  $BA32  C7                         UCMPLE
  $BA33  D7 56 BA                   JUMPT_abs              $BA56
 >$BA36  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA39  56                         LOADR_qimm   ; inline operand = 6
  $BA3A  C0                         CMPEQ
  $BA3B  D8 46 BA                   JUMPF_abs              $BA46
  $BA3E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA41  55                         LOADR_qimm   ; inline operand = 5
  $BA42  C7                         UCMPLE
  $BA43  D7 56 BA                   JUMPT_abs              $BA56
 >$BA46  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA49  55                         LOADR_qimm   ; inline operand = 5
  $BA4A  C0                         CMPEQ
  $BA4B  D8 DA BA                   JUMPF_abs              $BADA
  $BA4E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA51  54                         LOADR_qimm   ; inline operand = 4
  $BA52  C7                         UCMPLE
  $BA53  D8 DA BA                   JUMPF_abs              $BADA
 >$BA56  42                         LOADL_qimm   ; inline operand = 2
  $BA57  A9 2D 7F                   BYTE_STORE_abs         $7F2D
  $BA5A  41                         LOADL_qimm   ; inline operand = 1
  $BA5B  CF                         RETURN
 >$BA5C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA5F  55                         LOADR_qimm   ; inline operand = 5
  $BA60  C7                         UCMPLE
  $BA61  D8 6C BA                   JUMPF_abs              $BA6C
  $BA64  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA67  55                         LOADR_qimm   ; inline operand = 5
  $BA68  C9                         UCMPGE
  $BA69  D7 84 BA                   JUMPT_abs              $BA84
 >$BA6C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA6F  56                         LOADR_qimm   ; inline operand = 6
  $BA70  C9                         UCMPGE
  $BA71  D8 DA BA                   JUMPF_abs              $BADA
  $BA74  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA77  57                         LOADR_qimm   ; inline operand = 7
  $BA78  C7                         UCMPLE
  $BA79  D8 DA BA                   JUMPF_abs              $BADA
  $BA7C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA7F  56                         LOADR_qimm   ; inline operand = 6
  $BA80  C9                         UCMPGE
  $BA81  D8 DA BA                   JUMPF_abs              $BADA
 >$BA84  41                         LOADL_qimm   ; inline operand = 1
  $BA85  A9 2D 7F                   BYTE_STORE_abs         $7F2D
  $BA88  41                         LOADL_qimm   ; inline operand = 1
  $BA89  CF                         RETURN
 >$BA8A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA8D  57                         LOADR_qimm   ; inline operand = 7
  $BA8E  C9                         UCMPGE
  $BA8F  D8 A2 BA                   JUMPF_abs              $BAA2
  $BA92  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA95  51                         LOADR_qimm   ; inline operand = 1
  $BA96  DA                         AND
  $BA97  D7 A2 BA                   JUMPT_abs              $BAA2
  $BA9A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA9D  55                         LOADR_qimm   ; inline operand = 5
  $BA9E  C9                         UCMPGE
  $BA9F  D7 D4 BA                   JUMPT_abs              $BAD4
 >$BAA2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BAA5  57                         LOADR_qimm   ; inline operand = 7
  $BAA6  C9                         UCMPGE
  $BAA7  D8 BC BA                   JUMPF_abs              $BABC
  $BAAA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BAAD  51                         LOADR_qimm   ; inline operand = 1
  $BAAE  DA                         AND
  $BAAF  51                         LOADR_qimm   ; inline operand = 1
  $BAB0  C0                         CMPEQ
  $BAB1  D8 BC BA                   JUMPF_abs              $BABC
  $BAB4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BAB7  54                         LOADR_qimm   ; inline operand = 4
  $BAB8  C9                         UCMPGE
  $BAB9  D7 D4 BA                   JUMPT_abs              $BAD4
 >$BABC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BABF  55                         LOADR_qimm   ; inline operand = 5
  $BAC0  C9                         UCMPGE
  $BAC1  D8 DA BA                   JUMPF_abs              $BADA
  $BAC4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BAC7  56                         LOADR_qimm   ; inline operand = 6
  $BAC8  C7                         UCMPLE
  $BAC9  D8 DA BA                   JUMPF_abs              $BADA
  $BACC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BACF  56                         LOADR_qimm   ; inline operand = 6
  $BAD0  C9                         UCMPGE
  $BAD1  D8 DA BA                   JUMPF_abs              $BADA
 >$BAD4  40                         LOADL_qimm   ; inline operand = 0
  $BAD5  A9 2D 7F                   BYTE_STORE_abs         $7F2D
  $BAD8  41                         LOADL_qimm   ; inline operand = 1
  $BAD9  CF                         RETURN
 >$BADA  40                         LOADL_qimm   ; inline operand = 0
  $BADB  CF                         RETURN

; ============================================================
; sub $BADC   (frame_off=-2, body @ $BAE1)
; ============================================================
  $BAE1  6A                         PUSH_qimm   ; inline operand = 10
  $BAE2  6C                         PUSH_qimm   ; inline operand = 12
  $BAE3  DE FE FF                   LEAL_far               $FFFE
  $BAE6  B3                         PUSHL
  $BAE7  DE FF FF                   LEAL_far               $FFFF
  $BAEA  B3                         PUSHL
  $BAEB  8E 65 A5                   PUSH_imm2              $A565
  $BAEE  8E F4 00                   PUSH_imm2              $00F4
  $BAF1  62                         PUSH_qimm   ; inline operand = 2
  $BAF2  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $BAF6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BAF9  B3                         PUSHL
  $BAFA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BAFD  B3                         PUSHL
  $BAFE  8E 9F AC                   PUSH_imm2              $AC9F
  $BB01  8E E0 00                   PUSH_imm2              $00E0
  $BB04  62                         PUSH_qimm   ; inline operand = 2
  $BB05  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BB09  CF                         RETURN

; ============================================================
; sub $BB0A   (frame_off=+0, body @ $BB0F)
; ============================================================
  $BB0F  AC A3 B9                   CALL_abs               $B9A3 (pan_battle_view) {bytecode}
  $BB12  D8 18 BB                   JUMPF_abs              $BB18
  $BB15  AC DC BA                   CALL_abs               $BADC (recenter_battle_window) {bytecode}
 >$BB18  CF                         RETURN

; ============================================================
; sub $BB19   (frame_off=+0, body @ $BB1E)
; ============================================================
  $BB1E  A0 0B 00                   BYTE_LOADL_far         $000B
  $BB21  D9 04 00 10 00 36 BB 20 00 38 BB 40 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 16=>$BB36 32=>$BB38 64=>$BB3A 128=>$BB46 default=>$BB52
 >$BB36  44                         LOADL_qimm   ; inline operand = 4
  $BB37  CF                         RETURN
 >$BB38  41                         LOADL_qimm   ; inline operand = 1
  $BB39  CF                         RETURN
 >$BB3A  A0 0D 00                   BYTE_LOADL_far         $000D
  $BB3D  51                         LOADR_qimm   ; inline operand = 1
  $BB3E  DA                         AND
  $BB3F  D8 44 BB                   JUMPF_abs              $BB44
  $BB42  43                         LOADL_qimm   ; inline operand = 3
  $BB43  CF                         RETURN
 >$BB44  40                         LOADL_qimm   ; inline operand = 0
  $BB45  CF                         RETURN
 >$BB46  A0 0D 00                   BYTE_LOADL_far         $000D
  $BB49  51                         LOADR_qimm   ; inline operand = 1
  $BB4A  DA                         AND
  $BB4B  D8 50 BB                   JUMPF_abs              $BB50
  $BB4E  45                         LOADL_qimm   ; inline operand = 5
  $BB4F  CF                         RETURN
 >$BB50  42                         LOADL_qimm   ; inline operand = 2
  $BB51  CF                         RETURN
 >$BB52  89 FF                      BYTE_LOADL_imm1        -1
  $BB54  CF                         RETURN

; ============================================================
; sub $BB55   (frame_off=-3, body @ $BB5A)
; ============================================================
  $BB5A  D6 61 BB                   JUMP_abs               $BB61
 >$BB5D  41                         LOADL_qimm   ; inline operand = 1
  $BB5E  A9 32 7F                   BYTE_STORE_abs         $7F32
 >$BB61  60                         PUSH_qimm   ; inline operand = 0
  $BB62  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $BB66  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BB69  D8 5D BB                   JUMPF_abs              $BB5D
  $BB6C  A5 32 7F                   BYTE_LOADL_abs         $7F32
  $BB6F  D8 8F BB                   JUMPF_abs              $BB8F
  $BB72  89 64                      BYTE_LOADL_imm1        +100
  $BB74  D6 81 BB                   JUMP_abs               $BB81
 >$BB77  4D                         LOADL_qimm   ; inline operand = 13
  $BB78  CF                         RETURN
 >$BB79  81 FD                      LOADL_near             $FD
  $BB7B  D8 8B BB                   JUMPF_abs              $BB8B
  $BB7E  81 FD                      LOADL_near             $FD
  $BB80  D1                         DEC
 >$BB81  85 FD                      STORE_near             $FD
  $BB83  60                         PUSH_qimm   ; inline operand = 0
  $BB84  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $BB88  D7 79 BB                   JUMPT_abs              $BB79
 >$BB8B  40                         LOADL_qimm   ; inline operand = 0
  $BB8C  A9 32 7F                   BYTE_STORE_abs         $7F32
 >$BB8F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BB92  51                         LOADR_qimm   ; inline operand = 1
  $BB93  C0                         CMPEQ
  $BB94  D7 77 BB                   JUMPT_abs              $BB77
  $BB97  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BB9A  52                         LOADR_qimm   ; inline operand = 2
  $BB9B  C0                         CMPEQ
  $BB9C  D8 A2 BB                   JUMPF_abs              $BBA2
  $BB9F  89 30                      BYTE_LOADL_imm1        +48
  $BBA1  CF                         RETURN
 >$BBA2  A0 0B 00                   BYTE_LOADL_far         $000B
  $BBA5  B3                         PUSHL
  $BBA6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBA9  B3                         PUSHL
  $BBAA  E9 19 BB 04                CALL_abs_imm1          $BB19 (button_to_direction) {bytecode}, $04
  $BBAE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BBB1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBB4  8C FF 00                   LOADR_imm2             $00FF
  $BBB7  C1                         CMPNE
  $BBB8  D8 61 BB                   JUMPF_abs              $BB61
  $BBBB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBBE  CF                         RETURN

; ============================================================
; sub $BBBF   (frame_off=-2, body @ $BBC4)
; ============================================================
  $BBC4  41                         LOADL_qimm   ; inline operand = 1
  $BBC5  A9 32 7F                   BYTE_STORE_abs         $7F32
  $BBC8  89 FF                      BYTE_LOADL_imm1        -1
  $BBCA  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$BBCD  61                         PUSH_qimm   ; inline operand = 1
  $BBCE  8E 14 B0                   PUSH_imm2              $B014
  $BBD1  8E EE 00                   PUSH_imm2              $00EE
  $BBD4  62                         PUSH_qimm   ; inline operand = 2
  $BBD5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BBD9  6A                         PUSH_qimm   ; inline operand = 10
  $BBDA  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $BBDE  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $BBE1  B3                         PUSHL
  $BBE2  E9 55 BB 02                CALL_abs_imm1          $BB55 (read_move_direction) {bytecode}, $02
  $BBE6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BBE9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBEC  53                         LOADR_qimm   ; inline operand = 3
  $BBED  B9                         SMOD
  $BBEE  B3                         PUSHL
  $BBEF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BBF2  53                         LOADR_qimm   ; inline operand = 3
  $BBF3  B9                         SMOD
  $BBF4  B4                         POPR
  $BBF5  C1                         CMPNE
  $BBF6  D8 FD BB                   JUMPF_abs              $BBFD
  $BBF9  41                         LOADL_qimm   ; inline operand = 1
  $BBFA  A9 32 7F                   BYTE_STORE_abs         $7F32
 >$BBFD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BC00  A2 FE FF                   BYTE_STORE_far         $FFFE
  $BC03  60                         PUSH_qimm   ; inline operand = 0
  $BC04  8E 14 B0                   PUSH_imm2              $B014
  $BC07  8E EE 00                   PUSH_imm2              $00EE
  $BC0A  62                         PUSH_qimm   ; inline operand = 2
  $BC0B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BC0F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BC12  5D                         LOADR_qimm   ; inline operand = 13
  $BC13  C0                         CMPEQ
  $BC14  D8 1E BC                   JUMPF_abs              $BC1E
  $BC17  3D                         PUSH_quick   ; inline operand = 13
  $BC18  3C                         PUSH_quick   ; inline operand = 12
  $BC19  E9 74 B9 04                CALL_abs_imm1          $B974 (try_move_active_unit) {bytecode}, $04
  $BC1D  CF                         RETURN
 >$BC1E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BC21  B3                         PUSHL
  $BC22  8E 1B 7D                   PUSH_imm2              $7D1B (battle_cursor_row)
  $BC25  8E 1A 7D                   PUSH_imm2              $7D1A (battle_cursor_col)
  $BC28  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $BC2C  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $BC2F  B3                         PUSHL
  $BC30  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $BC33  B3                         PUSHL
  $BC34  E9 0A BB 04                CALL_abs_imm1          $BB0A (pan_and_recenter) {bytecode}, $04
  $BC38  D6 CD BB                   JUMP_abs               $BBCD

; ============================================================
; sub $BE03   (frame_off=-5, body @ $BE08)
; ============================================================
  $BE08  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $BE0B  2A                         STORE_quick   ; inline operand = 10
  $BE0C  40                         LOADL_qimm   ; inline operand = 0
  $BE0D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $BE10  D6 33 BE                   JUMP_abs               $BE33
 >$BE13  8D 46                      BYTE_PUSH_imm1         +70
  $BE15  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $BE19  D8 25 BE                   JUMPF_abs              $BE25
  $BE1C  62                         PUSH_qimm   ; inline operand = 2
  $BE1D  0A                         LOADL_quick   ; inline operand = 10
  $BE1E  8F 11                      BYTE_ADD_imm1          +17
  $BE20  B4                         POPR
  $BE21  B3                         PUSHL
  $BE22  D3                         BYTE_DEREF
  $BE23  DB                         OR
  $BE24  D4                         BYTE_POPSTORE
 >$BE25  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $BE28  D0                         INC
  $BE29  A2 FB FF                   BYTE_STORE_far         $FFFB
  $BE2C  D1                         DEC
  $BE2D  0A                         LOADL_quick   ; inline operand = 10
  $BE2E  8F 19                      BYTE_ADD_imm1          +25
  $BE30  2A                         STORE_quick   ; inline operand = 10
  $BE31  8F E7                      BYTE_ADD_imm1          -25
 >$BE33  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $BE36  8B 29                      BYTE_LOADR_imm1        +41
  $BE38  C6                         UCMPLT
  $BE39  D7 13 BE                   JUMPT_abs              $BE13
  $BE3C  60                         PUSH_qimm   ; inline operand = 0
  $BE3D  60                         PUSH_qimm   ; inline operand = 0
  $BE3E  63                         PUSH_qimm   ; inline operand = 3
  $BE3F  65                         PUSH_qimm   ; inline operand = 5
  $BE40  63                         PUSH_qimm   ; inline operand = 3
  $BE41  62                         PUSH_qimm   ; inline operand = 2
  $BE42  67                         PUSH_qimm   ; inline operand = 7
  $BE43  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $BE47  CF                         RETURN

; ============================================================
; sub $BE48   (frame_off=+0, body @ $BE4D)
; ============================================================
  $BE4D  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE50  8B 64                      BYTE_LOADR_imm1        +100
  $BE52  C6                         UCMPLT
  $BE53  D8 5D BE                   JUMPF_abs              $BE5D
  $BE56  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE59  D0                         INC
  $BE5A  A2 0B 00                   BYTE_STORE_far         $000B
 >$BE5D  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE60  CF                         RETURN

; ============================================================
; sub $BE61   (frame_off=+0, body @ $BE66)
; ============================================================
  $BE66  A0 0D 00                   BYTE_LOADL_far         $000D
  $BE69  B3                         PUSHL
  $BE6A  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE6D  B4                         POPR
  $BE6E  C8                         UCMPGT
  $BE6F  D8 79 BE                   JUMPF_abs              $BE79
  $BE72  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE75  D1                         DEC
  $BE76  A2 0B 00                   BYTE_STORE_far         $000B
 >$BE79  A0 0B 00                   BYTE_LOADL_far         $000B
  $BE7C  CF                         RETURN

; ============================================================
; sub $BE7D   (frame_off=-12, body @ $BE82)
; ============================================================
  $BE82  89 21                      BYTE_LOADL_imm1        +33
  $BE84  2B                         STORE_quick   ; inline operand = 11
  $BE85  40                         LOADL_qimm   ; inline operand = 0
  $BE86  D6 C4 BE                   JUMP_abs               $BEC4
 >$BE89  0A                         LOADL_quick   ; inline operand = 10
  $BE8A  57                         LOADR_qimm   ; inline operand = 7
  $BE8B  DA                         AND
  $BE8C  D2                         LSHIFT1
  $BE8D  78                         ADD_qimm   ; inline operand = 8
  $BE8E  29                         STORE_quick   ; inline operand = 9
  $BE8F  0A                         LOADL_quick   ; inline operand = 10
  $BE90  53                         LOADR_qimm   ; inline operand = 3
  $BE91  BE                         URSHIFT
  $BE92  D2                         LSHIFT1
  $BE93  7B                         ADD_qimm   ; inline operand = 11
  $BE94  28                         STORE_quick   ; inline operand = 8
  $BE95  0B                         LOADL_quick   ; inline operand = 11
  $BE96  8C FF 00                   LOADR_imm2             $00FF
  $BE99  DA                         AND
  $BE9A  27                         STORE_quick   ; inline operand = 7
  $BE9B  0B                         LOADL_quick   ; inline operand = 11
  $BE9C  8C 00 FF                   LOADR_imm2             $FF00
  $BE9F  DA                         AND
  $BEA0  58                         LOADR_qimm   ; inline operand = 8
  $BEA1  C8                         UCMPGT
  $BEA2  26                         STORE_quick   ; inline operand = 6
  $BEA3  36                         PUSH_quick   ; inline operand = 6
  $BEA4  37                         PUSH_quick   ; inline operand = 7
  $BEA5  61                         PUSH_qimm   ; inline operand = 1
  $BEA6  61                         PUSH_qimm   ; inline operand = 1
  $BEA7  38                         PUSH_quick   ; inline operand = 8
  $BEA8  39                         PUSH_quick   ; inline operand = 9
  $BEA9  67                         PUSH_qimm   ; inline operand = 7
  $BEAA  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $BEAE  0A                         LOADL_quick   ; inline operand = 10
  $BEAF  D5 E7 FF 05 00 EE BE C0 BE DC BE E0 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 25=>$BEC0 26=>$BEDC 27=>$BEE0 28=>$BEE4 29=>$BEE8 default=>$BEEE
 >$BEC0  4E                         LOADL_qimm   ; inline operand = 14
 >$BEC1  2B                         STORE_quick   ; inline operand = 11
  $BEC2  0A                         LOADL_quick   ; inline operand = 10
  $BEC3  D0                         INC
 >$BEC4  2A                         STORE_quick   ; inline operand = 10
  $BEC5  0A                         LOADL_quick   ; inline operand = 10
  $BEC6  8B 20                      BYTE_LOADR_imm1        +32
  $BEC8  C6                         UCMPLT
  $BEC9  D7 89 BE                   JUMPT_abs              $BE89
  $BECC  8D 11                      BYTE_PUSH_imm1         +17
  $BECE  8D 16                      BYTE_PUSH_imm1         +22
  $BED0  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $BED4  8E 90 BF                   PUSH_imm2              $BF90 (msg_end)
  $BED7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $BEDB  CF                         RETURN
 >$BEDC  47                         LOADL_qimm   ; inline operand = 7
  $BEDD  D6 C1 BE                   JUMP_abs               $BEC1
 >$BEE0  4C                         LOADL_qimm   ; inline operand = 12
  $BEE1  D6 C1 BE                   JUMP_abs               $BEC1
 >$BEE4  4D                         LOADL_qimm   ; inline operand = 13
  $BEE5  D6 C1 BE                   JUMP_abs               $BEC1
 >$BEE8  8A E2 00                   LOADL_imm2             $00E2
  $BEEB  D6 C1 BE                   JUMP_abs               $BEC1
 >$BEEE  0B                         LOADL_quick   ; inline operand = 11
  $BEEF  D0                         INC
  $BEF0  D6 C1 BE                   JUMP_abs               $BEC1

; ============================================================
; sub $BEF3   (frame_off=+0, body @ $BEF8)
; ============================================================
  $BEF8  D6 06 BF                   JUMP_abs               $BF06
 >$BEFB  8D 20                      BYTE_PUSH_imm1         +32
  $BEFD  0C                         LOADL_quick   ; inline operand = 12
  $BEFE  B4                         POPR
  $BEFF  B3                         PUSHL
  $BF00  D3                         BYTE_DEREF
  $BF01  BB                         ADD
  $BF02  D4                         BYTE_POPSTORE
  $BF03  0C                         LOADL_quick   ; inline operand = 12
  $BF04  D0                         INC
  $BF05  2C                         STORE_quick   ; inline operand = 12
 >$BF06  0C                         LOADL_quick   ; inline operand = 12
  $BF07  D3                         BYTE_DEREF
  $BF08  D7 FB BE                   JUMPT_abs              $BEFB
  $BF0B  CF                         RETURN

