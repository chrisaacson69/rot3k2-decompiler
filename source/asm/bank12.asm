VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 12
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 12: found 47 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-5, body @ $A008)
; ============================================================
  $A008  0C                         LOADL_quick   ; inline operand = 12
  $A009  74                         ADD_qimm   ; inline operand = 4
  $A00A  B0                         DEREF
  $A00B  D7 31 A0                   JUMPT_abs              $A031
  $A00E  0C                         LOADL_quick   ; inline operand = 12
  $A00F  74                         ADD_qimm   ; inline operand = 4
  $A010  B3                         PUSHL
  $A011  0C                         LOADL_quick   ; inline operand = 12
  $A012  72                         ADD_qimm   ; inline operand = 2
  $A013  B0                         DEREF
  $A014  72                         ADD_qimm   ; inline operand = 2
  $A015  B0                         DEREF
  $A016  B1                         POPSTORE
  $A017  85 FB                      STORE_near             $FB
  $A019  0C                         LOADL_quick   ; inline operand = 12
  $A01A  72                         ADD_qimm   ; inline operand = 2
  $A01B  B0                         DEREF
  $A01C  72                         ADD_qimm   ; inline operand = 2
  $A01D  B0                         DEREF
  $A01E  B3                         PUSHL
  $A01F  0C                         LOADL_quick   ; inline operand = 12
  $A020  72                         ADD_qimm   ; inline operand = 2
  $A021  B0                         DEREF
  $A022  B3                         PUSHL
  $A023  8E 1D B9                   PUSH_imm2              $B91D
  $A026  8E E9 00                   PUSH_imm2              $00E9
  $A029  62                         PUSH_qimm   ; inline operand = 2
  $A02A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A02E  D6 42 A0                   JUMP_abs               $A042
 >$A031  0C                         LOADL_quick   ; inline operand = 12
  $A032  74                         ADD_qimm   ; inline operand = 4
  $A033  B0                         DEREF
  $A034  B3                         PUSHL
  $A035  8E 89 BA                   PUSH_imm2              $BA89
  $A038  8E E0 00                   PUSH_imm2              $00E0
  $A03B  62                         PUSH_qimm   ; inline operand = 2
  $A03C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A040  85 FB                      STORE_near             $FB
 >$A042  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $A045  85 FD                      STORE_near             $FD
  $A047  40                         LOADL_qimm   ; inline operand = 0
  $A048  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A04B  D6 A3 A0                   JUMP_abs               $A0A3
 >$A04E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A051  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A054  BB                         ADD
  $A055  D3                         BYTE_DEREF
  $A056  D8 94 A0                   JUMPF_abs              $A094
  $A059  81 FD                      LOADL_near             $FD
  $A05B  B0                         DEREF
  $A05C  B3                         PUSHL
  $A05D  0C                         LOADL_quick   ; inline operand = 12
  $A05E  72                         ADD_qimm   ; inline operand = 2
  $A05F  B0                         DEREF
  $A060  B3                         PUSHL
  $A061  8E 1D B9                   PUSH_imm2              $B91D
  $A064  8E E9 00                   PUSH_imm2              $00E9
  $A067  62                         PUSH_qimm   ; inline operand = 2
  $A068  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A06C  81 FD                      LOADL_near             $FD
  $A06E  B0                         DEREF
  $A06F  B3                         PUSHL
  $A070  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A074  D8 89 A0                   JUMPF_abs              $A089
  $A077  81 FD                      LOADL_near             $FD
  $A079  B0                         DEREF
  $A07A  B3                         PUSHL
  $A07B  0C                         LOADL_quick   ; inline operand = 12
  $A07C  74                         ADD_qimm   ; inline operand = 4
  $A07D  B0                         DEREF
  $A07E  B1                         POPSTORE
  $A07F  0C                         LOADL_quick   ; inline operand = 12
  $A080  74                         ADD_qimm   ; inline operand = 4
  $A081  B3                         PUSHL
  $A082  81 FD                      LOADL_near             $FD
  $A084  B0                         DEREF
  $A085  B1                         POPSTORE
  $A086  D6 94 A0                   JUMP_abs               $A094
 >$A089  87 FB                      PUSH_near              $FB
  $A08B  81 FD                      LOADL_near             $FD
  $A08D  B0                         DEREF
  $A08E  B1                         POPSTORE
  $A08F  81 FD                      LOADL_near             $FD
  $A091  B0                         DEREF
  $A092  85 FB                      STORE_near             $FB
 >$A094  81 FD                      LOADL_near             $FD
  $A096  72                         ADD_qimm   ; inline operand = 2
  $A097  85 FD                      STORE_near             $FD
  $A099  8F FE                      BYTE_ADD_imm1          -2
  $A09B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A09E  D0                         INC
  $A09F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A0A2  D1                         DEC
 >$A0A3  81 FD                      LOADL_near             $FD
  $A0A5  B0                         DEREF
  $A0A6  D7 4E A0                   JUMPT_abs              $A04E
  $A0A9  87 FB                      PUSH_near              $FB
  $A0AB  40                         LOADL_qimm   ; inline operand = 0
  $A0AC  B1                         POPSTORE
  $A0AD  CF                         RETURN

; ============================================================
; sub $A0AE   (frame_off=-8, body @ $A0B3)
; ============================================================
  $A0B3  40                         LOADL_qimm   ; inline operand = 0
  $A0B4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A0B7  8A FF 00                   LOADL_imm2             $00FF
  $A0BA  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A0BD  40                         LOADL_qimm   ; inline operand = 0
  $A0BE  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A0C1  D6 63 A1                   JUMP_abs               $A163
 >$A0C4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A0C7  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $A0CA  BB                         ADD
  $A0CB  D3                         BYTE_DEREF
  $A0CC  54                         LOADR_qimm   ; inline operand = 4
  $A0CD  BE                         URSHIFT
  $A0CE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A0D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A0D4  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $A0D7  BB                         ADD
  $A0D8  D3                         BYTE_DEREF
  $A0D9  5F                         LOADR_qimm   ; inline operand = 15
  $A0DA  DA                         AND
  $A0DB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A0DE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A0E1  B3                         PUSHL
  $A0E2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0E5  5D                         LOADR_qimm   ; inline operand = 13
  $A0E6  B5                         MULT
  $A0E7  B4                         POPR
  $A0E8  BB                         ADD
  $A0E9  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $A0EC  BB                         ADD
  $A0ED  D3                         BYTE_DEREF
  $A0EE  5F                         LOADR_qimm   ; inline operand = 15
  $A0EF  DA                         AND
  $A0F0  D7 5C A1                   JUMPT_abs              $A15C
  $A0F3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A0F6  B3                         PUSHL
  $A0F7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0FA  5D                         LOADR_qimm   ; inline operand = 13
  $A0FB  B5                         MULT
  $A0FC  B4                         POPR
  $A0FD  BB                         ADD
  $A0FE  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $A101  BB                         ADD
  $A102  D3                         BYTE_DEREF
  $A103  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A106  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A109  B3                         PUSHL
  $A10A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A10D  B4                         POPR
  $A10E  C8                         UCMPGT
  $A10F  D7 5C A1                   JUMPT_abs              $A15C
  $A112  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A115  B3                         PUSHL
  $A116  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A119  B4                         POPR
  $A11A  C0                         CMPEQ
  $A11B  D8 37 A1                   JUMPF_abs              $A137
  $A11E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A121  B3                         PUSHL
  $A122  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A125  5D                         LOADR_qimm   ; inline operand = 13
  $A126  B5                         MULT
  $A127  B4                         POPR
  $A128  BB                         ADD
  $A129  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A12C  BB                         ADD
  $A12D  D3                         BYTE_DEREF
  $A12E  B3                         PUSHL
  $A12F  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A132  B4                         POPR
  $A133  C8                         UCMPGT
  $A134  D7 5C A1                   JUMPT_abs              $A15C
 >$A137  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A13A  B3                         PUSHL
  $A13B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A13E  5D                         LOADR_qimm   ; inline operand = 13
  $A13F  B5                         MULT
  $A140  B4                         POPR
  $A141  BB                         ADD
  $A142  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A145  BB                         ADD
  $A146  D3                         BYTE_DEREF
  $A147  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A14A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A14D  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A150  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A153  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A156  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A159  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$A15C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A15F  D0                         INC
  $A160  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A163  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A166  8C 42 7D                   LOADR_imm2             $7D42 (cmd_target_officer)
  $A169  BB                         ADD
  $A16A  D3                         BYTE_DEREF
  $A16B  8C FF 00                   LOADR_imm2             $00FF
  $A16E  C1                         CMPNE
  $A16F  D7 C4 A0                   JUMPT_abs              $A0C4
  $A172  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A175  8C FF 00                   LOADR_imm2             $00FF
  $A178  C1                         CMPNE
  $A179  D8 DC A1                   JUMPF_abs              $A1DC
  $A17C  A0 0B 00                   BYTE_LOADL_far         $000B
  $A17F  B3                         PUSHL
  $A180  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A183  B3                         PUSHL
  $A184  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A187  B3                         PUSHL
  $A188  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $A18C  0D                         LOADL_quick   ; inline operand = 13
  $A18D  8F 12                      BYTE_ADD_imm1          +18
  $A18F  B3                         PUSHL
  $A190  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A193  B3                         PUSHL
  $A194  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A197  54                         LOADR_qimm   ; inline operand = 4
  $A198  BD                         LSHIFT
  $A199  B4                         POPR
  $A19A  DB                         OR
  $A19B  D4                         BYTE_POPSTORE
  $A19C  A5 00 7D                   BYTE_LOADL_abs         $7D00
  $A19F  8B 37                      BYTE_LOADR_imm1        +55
  $A1A1  C6                         UCMPLT
  $A1A2  D7 D0 A1                   JUMPT_abs              $A1D0
  $A1A5  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $A1A8  7C                         ADD_qimm   ; inline operand = 12
  $A1A9  B0                         DEREF
  $A1AA  8C E8 03                   LOADR_imm2             $03E8
  $A1AD  C6                         UCMPLT
  $A1AE  D7 D0 A1                   JUMPT_abs              $A1D0
  $A1B1  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A1B4  B3                         PUSHL
  $A1B5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A1B8  5D                         LOADR_qimm   ; inline operand = 13
  $A1B9  B5                         MULT
  $A1BA  B4                         POPR
  $A1BB  BB                         ADD
  $A1BC  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A1BF  BB                         ADD
  $A1C0  D3                         BYTE_DEREF
  $A1C1  51                         LOADR_qimm   ; inline operand = 1
  $A1C2  C0                         CMPEQ
  $A1C3  D7 DA A1                   JUMPT_abs              $A1DA
  $A1C6  0D                         LOADL_quick   ; inline operand = 13
  $A1C7  7C                         ADD_qimm   ; inline operand = 12
  $A1C8  B0                         DEREF
  $A1C9  8C DB 05                   LOADR_imm2             $05DB
  $A1CC  C8                         UCMPGT
  $A1CD  D8 DA A1                   JUMPF_abs              $A1DA
 >$A1D0  8E 80 00                   PUSH_imm2              $0080
  $A1D3  0D                         LOADL_quick   ; inline operand = 13
  $A1D4  72                         ADD_qimm   ; inline operand = 2
  $A1D5  B4                         POPR
  $A1D6  B3                         PUSHL
  $A1D7  D3                         BYTE_DEREF
  $A1D8  DB                         OR
  $A1D9  D4                         BYTE_POPSTORE
 >$A1DA  41                         LOADL_qimm   ; inline operand = 1
  $A1DB  CF                         RETURN
 >$A1DC  40                         LOADL_qimm   ; inline operand = 0
  $A1DD  CF                         RETURN

; ============================================================
; sub $A1DE   (frame_off=-9, body @ $A1E3)
; ============================================================
  $A1E3  60                         PUSH_qimm   ; inline operand = 0
  $A1E4  AA 0B 7C                   PUSH_abs               $7C0B (ai_path_cursor)
  $A1E7  8E F5 A7                   PUSH_imm2              $A7F5
  $A1EA  8E F4 00                   PUSH_imm2              $00F4
  $A1ED  62                         PUSH_qimm   ; inline operand = 2
  $A1EE  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A1F2  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A1F5  60                         PUSH_qimm   ; inline operand = 0
  $A1F6  AA F9 7B                   PUSH_abs               $7BF9
  $A1F9  8E F5 A7                   PUSH_imm2              $A7F5
  $A1FC  8E F4 00                   PUSH_imm2              $00F4
  $A1FF  62                         PUSH_qimm   ; inline operand = 2
  $A200  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A204  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A207  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A20A  5A                         LOADR_qimm   ; inline operand = 10
  $A20B  B5                         MULT
  $A20C  B3                         PUSHL
  $A20D  89 50                      BYTE_LOADL_imm1        +80
  $A20F  B4                         POPR
  $A210  BC                         SUB
  $A211  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A214  8A FF 00                   LOADL_imm2             $00FF
  $A217  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A21A  40                         LOADL_qimm   ; inline operand = 0
  $A21B  D6 73 A2                   JUMP_abs               $A273
 >$A21E  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A221  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A224  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A227  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A22A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A22D  B3                         PUSHL
  $A22E  DE FC FF                   LEAL_far               $FFFC
  $A231  B3                         PUSHL
  $A232  DE FD FF                   LEAL_far               $FFFD
  $A235  B3                         PUSHL
  $A236  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A23A  D8 6F A2                   JUMPF_abs              $A26F
  $A23D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A240  B3                         PUSHL
  $A241  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A244  5D                         LOADR_qimm   ; inline operand = 13
  $A245  B5                         MULT
  $A246  B4                         POPR
  $A247  BB                         ADD
  $A248  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $A24B  BB                         ADD
  $A24C  D3                         BYTE_DEREF
  $A24D  B3                         PUSHL
  $A24E  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A251  B4                         POPR
  $A252  C8                         UCMPGT
  $A253  D8 6F A2                   JUMPF_abs              $A26F
  $A256  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A259  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A25C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A25F  B3                         PUSHL
  $A260  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A263  5D                         LOADR_qimm   ; inline operand = 13
  $A264  B5                         MULT
  $A265  B4                         POPR
  $A266  BB                         ADD
  $A267  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $A26A  BB                         ADD
  $A26B  D3                         BYTE_DEREF
  $A26C  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$A26F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A272  D0                         INC
 >$A273  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A276  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A279  56                         LOADR_qimm   ; inline operand = 6
  $A27A  C6                         UCMPLT
  $A27B  D7 1E A2                   JUMPT_abs              $A21E
  $A27E  40                         LOADL_qimm   ; inline operand = 0
  $A27F  D6 47 A3                   JUMP_abs               $A347
 >$A282  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A285  B3                         PUSHL
  $A286  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A289  B3                         PUSHL
  $A28A  8E 78 B6                   PUSH_imm2              $B678
  $A28D  8E E9 00                   PUSH_imm2              $00E9
  $A290  62                         PUSH_qimm   ; inline operand = 2
  $A291  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A295  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A298  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A29B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A29E  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A2A1  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A2A4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2A7  B3                         PUSHL
  $A2A8  DE FC FF                   LEAL_far               $FFFC
  $A2AB  B3                         PUSHL
  $A2AC  DE FD FF                   LEAL_far               $FFFD
  $A2AF  B3                         PUSHL
  $A2B0  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $A2B4  D8 43 A3                   JUMPF_abs              $A343
  $A2B7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A2BA  B3                         PUSHL
  $A2BB  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2BE  B3                         PUSHL
  $A2BF  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A2C2  E9 19 80 06                CALL_abs_imm1          $8019 (cell_blocks_unit) {native}, $06
  $A2C6  D7 43 A3                   JUMPT_abs              $A343
  $A2C9  A0 0D 00                   BYTE_LOADL_far         $000D
  $A2CC  B3                         PUSHL
  $A2CD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A2D0  B3                         PUSHL
  $A2D1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2D4  B3                         PUSHL
  $A2D5  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $A2D9  0C                         LOADL_quick   ; inline operand = 12
  $A2DA  8F 12                      BYTE_ADD_imm1          +18
  $A2DC  B3                         PUSHL
  $A2DD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A2E0  B3                         PUSHL
  $A2E1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2E4  54                         LOADR_qimm   ; inline operand = 4
  $A2E5  BD                         LSHIFT
  $A2E6  B4                         POPR
  $A2E7  DB                         OR
  $A2E8  D4                         BYTE_POPSTORE
  $A2E9  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $A2EC  7C                         ADD_qimm   ; inline operand = 12
  $A2ED  B0                         DEREF
  $A2EE  8C E8 03                   LOADR_imm2             $03E8
  $A2F1  C6                         UCMPLT
  $A2F2  D7 37 A3                   JUMPT_abs              $A337
  $A2F5  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A2F8  B3                         PUSHL
  $A2F9  8D 64                      BYTE_PUSH_imm1         +100
  $A2FB  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A2FF  B4                         POPR
  $A300  C6                         UCMPLT
  $A301  D8 08 A3                   JUMPF_abs              $A308
  $A304  41                         LOADL_qimm   ; inline operand = 1
  $A305  D6 09 A3                   JUMP_abs               $A309
 >$A308  40                         LOADL_qimm   ; inline operand = 0
 >$A309  D7 15 A3                   JUMPT_abs              $A315
  $A30C  0C                         LOADL_quick   ; inline operand = 12
  $A30D  75                         ADD_qimm   ; inline operand = 5
  $A30E  D3                         BYTE_DEREF
  $A30F  8B 54                      BYTE_LOADR_imm1        +84
  $A311  C8                         UCMPGT
  $A312  D8 41 A3                   JUMPF_abs              $A341
 >$A315  0C                         LOADL_quick   ; inline operand = 12
  $A316  7C                         ADD_qimm   ; inline operand = 12
  $A317  B0                         DEREF
  $A318  8C CF 07                   LOADR_imm2             $07CF
  $A31B  C8                         UCMPGT
  $A31C  D8 41 A3                   JUMPF_abs              $A341
  $A31F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A322  B3                         PUSHL
  $A323  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A326  B4                         POPR
  $A327  C8                         UCMPGT
  $A328  D8 41 A3                   JUMPF_abs              $A341
  $A32B  A4 F9 7B                   LOADL_abs              $7BF9
  $A32E  7C                         ADD_qimm   ; inline operand = 12
  $A32F  B0                         DEREF
  $A330  8C BC 02                   LOADR_imm2             $02BC
  $A333  C8                         UCMPGT
  $A334  D8 41 A3                   JUMPF_abs              $A341
 >$A337  8E 80 00                   PUSH_imm2              $0080
  $A33A  0C                         LOADL_quick   ; inline operand = 12
  $A33B  72                         ADD_qimm   ; inline operand = 2
  $A33C  B4                         POPR
  $A33D  B3                         PUSHL
  $A33E  D3                         BYTE_DEREF
  $A33F  DB                         OR
  $A340  D4                         BYTE_POPSTORE
 >$A341  41                         LOADL_qimm   ; inline operand = 1
  $A342  CF                         RETURN
 >$A343  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A346  D0                         INC
 >$A347  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A34A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A34D  56                         LOADR_qimm   ; inline operand = 6
  $A34E  C6                         UCMPLT
  $A34F  D7 82 A2                   JUMPT_abs              $A282
  $A352  40                         LOADL_qimm   ; inline operand = 0
  $A353  CF                         RETURN

; ============================================================
; sub $A354   (frame_off=+0, body @ $A359)
; ============================================================
  $A359  8D 7F                      BYTE_PUSH_imm1         +127
  $A35B  0D                         LOADL_quick   ; inline operand = 13
  $A35C  72                         ADD_qimm   ; inline operand = 2
  $A35D  B4                         POPR
  $A35E  B3                         PUSHL
  $A35F  D3                         BYTE_DEREF
  $A360  DA                         AND
  $A361  D4                         BYTE_POPSTORE
  $A362  A0 0F 00                   BYTE_LOADL_far         $000F
  $A365  B3                         PUSHL
  $A366  3D                         PUSH_quick   ; inline operand = 13
  $A367  A0 0B 00                   BYTE_LOADL_far         $000B
  $A36A  B3                         PUSHL
  $A36B  E9 F6 BA 06                CALL_abs_imm1          $BAF6 {native}, $06
  $A36F  3D                         PUSH_quick   ; inline operand = 13
  $A370  8E B2 AD                   PUSH_imm2              $ADB2
  $A373  8E EE 00                   PUSH_imm2              $00EE
  $A376  62                         PUSH_qimm   ; inline operand = 2
  $A377  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A37B  61                         PUSH_qimm   ; inline operand = 1
  $A37C  0D                         LOADL_quick   ; inline operand = 13
  $A37D  72                         ADD_qimm   ; inline operand = 2
  $A37E  B4                         POPR
  $A37F  B3                         PUSHL
  $A380  D3                         BYTE_DEREF
  $A381  DB                         OR
  $A382  D4                         BYTE_POPSTORE
  $A383  CF                         RETURN

; ============================================================
; sub $A384   (frame_off=-4, body @ $A389)
; ============================================================
  $A389  A5 0F 7D                   BYTE_LOADL_abs         $7D0F (deploy_cursor)
  $A38C  A9 11 7D                   BYTE_STORE_abs         $7D11 (melee_target_col)
  $A38F  A5 10 7D                   BYTE_LOADL_abs         $7D10 (deploy_state)
  $A392  A9 12 7D                   BYTE_STORE_abs         $7D12 (melee_target_row)
  $A395  60                         PUSH_qimm   ; inline operand = 0
  $A396  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A399  B3                         PUSHL
  $A39A  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A39D  B3                         PUSHL
  $A39E  8E C3 AB                   PUSH_imm2              $ABC3
  $A3A1  8E F3 00                   PUSH_imm2              $00F3
  $A3A4  62                         PUSH_qimm   ; inline operand = 2
  $A3A5  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A3A9  3E                         PUSH_quick   ; inline operand = 14
  $A3AA  E9 EB 98 02                CALL_abs_imm1          $98EB {native}, $02
  $A3AE  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A3B1  D6 DF A3                   JUMP_abs               $A3DF
 >$A3B4  0D                         LOADL_quick   ; inline operand = 13
  $A3B5  8F 12                      BYTE_ADD_imm1          +18
  $A3B7  B3                         PUSHL
  $A3B8  8A FF 00                   LOADL_imm2             $00FF
  $A3BB  D4                         BYTE_POPSTORE
  $A3BC  0D                         LOADL_quick   ; inline operand = 13
  $A3BD  8F 11                      BYTE_ADD_imm1          +17
  $A3BF  B3                         PUSHL
  $A3C0  40                         LOADL_qimm   ; inline operand = 0
  $A3C1  D4                         BYTE_POPSTORE
  $A3C2  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A3C5  D8 E3 A3                   JUMPF_abs              $A3E3
  $A3C8  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A3CB  B3                         PUSHL
  $A3CC  3D                         PUSH_quick   ; inline operand = 13
  $A3CD  A0 0B 00                   BYTE_LOADL_far         $000B
  $A3D0  B3                         PUSHL
  $A3D1  E9 54 A3 06                CALL_abs_imm1          $A354 (place_unit_redraw) {bytecode}, $06
  $A3D5  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A3D8  D1                         DEC
  $A3D9  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A3DC  0D                         LOADL_quick   ; inline operand = 13
  $A3DD  B0                         DEREF
  $A3DE  2D                         STORE_quick   ; inline operand = 13
 >$A3DF  0D                         LOADL_quick   ; inline operand = 13
  $A3E0  D7 B4 A3                   JUMPT_abs              $A3B4
 >$A3E3  CF                         RETURN

; ============================================================
; sub $A3E4   (frame_off=+0, body @ $A3E9)
; ============================================================
  $A3E9  8E AA A5                   PUSH_imm2              $A5AA
  $A3EC  8E F4 00                   PUSH_imm2              $00F4
  $A3EF  62                         PUSH_qimm   ; inline operand = 2
  $A3F0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A3F4  61                         PUSH_qimm   ; inline operand = 1
  $A3F5  3C                         PUSH_quick   ; inline operand = 12
  $A3F6  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3FA  B3                         PUSHL
  $A3FB  8E 40 BD                   PUSH_imm2              $BD40
  $A3FE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A402  8E 45 BD                   PUSH_imm2              $BD45 (msg_position_where)
  $A405  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A409  CF                         RETURN

; ============================================================
; sub $A40A   (frame_off=+0, body @ $A40F)
; ============================================================
  $A40F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A412  D7 1B A4                   JUMPT_abs              $A41B
  $A415  A5 0D 7D                   BYTE_LOADL_abs         $7D0D (ai_move_col)
  $A418  D6 1E A4                   JUMP_abs               $A41E
 >$A41B  A5 0F 7D                   BYTE_LOADL_abs         $7D0F (deploy_cursor)
 >$A41E  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $A421  A0 0B 00                   BYTE_LOADL_far         $000B
  $A424  D7 2D A4                   JUMPT_abs              $A42D
  $A427  A5 0E 7D                   BYTE_LOADL_abs         $7D0E (ai_move_row)
  $A42A  D6 30 A4                   JUMP_abs               $A430
 >$A42D  A5 10 7D                   BYTE_LOADL_abs         $7D10 (deploy_state)
 >$A430  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $A433  CF                         RETURN

; ============================================================
; sub $A434   (frame_off=-4, body @ $A439)
; ============================================================
  $A439  A0 0D 00                   BYTE_LOADL_far         $000D
  $A43C  B3                         PUSHL
  $A43D  E9 0A A4 02                CALL_abs_imm1          $A40A (set_side_start_cursor) {bytecode}, $02
  $A441  0C                         LOADL_quick   ; inline operand = 12
  $A442  2B                         STORE_quick   ; inline operand = 11
  $A443  3B                         PUSH_quick   ; inline operand = 11
  $A444  E9 E4 A3 02                CALL_abs_imm1          $A3E4 (draw_deploy_prompt) {bytecode}, $02
  $A448  40                         LOADL_qimm   ; inline operand = 0
  $A449  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A44C  D6 B6 A4                   JUMP_abs               $A4B6
 >$A44F  0B                         LOADL_quick   ; inline operand = 11
  $A450  8F 12                      BYTE_ADD_imm1          +18
  $A452  B3                         PUSHL
  $A453  8A FF 00                   LOADL_imm2             $00FF
  $A456  D4                         BYTE_POPSTORE
  $A457  A0 0F 00                   BYTE_LOADL_far         $000F
  $A45A  B3                         PUSHL
  $A45B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A45E  B4                         POPR
  $A45F  C0                         CMPEQ
  $A460  D8 64 A4                   JUMPF_abs              $A464
  $A463  CF                         RETURN
 >$A464  3F                         PUSH_quick   ; inline operand = 15
  $A465  3B                         PUSH_quick   ; inline operand = 11
  $A466  8E BF BB                   PUSH_imm2              $BBBF
  $A469  8E E9 00                   PUSH_imm2              $00E9
  $A46C  62                         PUSH_qimm   ; inline operand = 2
  $A46D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A471  D8 B6 A4                   JUMPF_abs              $A4B6
  $A474  8E FD AB                   PUSH_imm2              $ABFD
  $A477  8E E0 00                   PUSH_imm2              $00E0
  $A47A  62                         PUSH_qimm   ; inline operand = 2
  $A47B  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A47F  61                         PUSH_qimm   ; inline operand = 1
  $A480  0B                         LOADL_quick   ; inline operand = 11
  $A481  72                         ADD_qimm   ; inline operand = 2
  $A482  B4                         POPR
  $A483  B3                         PUSHL
  $A484  D3                         BYTE_DEREF
  $A485  DB                         OR
  $A486  D4                         BYTE_POPSTORE
  $A487  A0 0D 00                   BYTE_LOADL_far         $000D
  $A48A  B3                         PUSHL
  $A48B  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $A48E  B3                         PUSHL
  $A48F  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $A492  B3                         PUSHL
  $A493  E9 59 80 06                CALL_abs_imm1          $8059 (set_cell_flag) {native}, $06
  $A497  3B                         PUSH_quick   ; inline operand = 11
  $A498  8E B2 AD                   PUSH_imm2              $ADB2
  $A49B  8E EE 00                   PUSH_imm2              $00EE
  $A49E  62                         PUSH_qimm   ; inline operand = 2
  $A49F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A4A3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A4A6  D0                         INC
  $A4A7  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A4AA  0B                         LOADL_quick   ; inline operand = 11
  $A4AB  B0                         DEREF
  $A4AC  2B                         STORE_quick   ; inline operand = 11
  $A4AD  0B                         LOADL_quick   ; inline operand = 11
  $A4AE  D8 B6 A4                   JUMPF_abs              $A4B6
  $A4B1  3B                         PUSH_quick   ; inline operand = 11
  $A4B2  E9 E4 A3 02                CALL_abs_imm1          $A3E4 (draw_deploy_prompt) {bytecode}, $02
 >$A4B6  0B                         LOADL_quick   ; inline operand = 11
  $A4B7  D7 4F A4                   JUMPT_abs              $A44F
  $A4BA  CF                         RETURN

; ============================================================
; sub $A4BB   (frame_off=+0, body @ $A4C0)
; ============================================================
  $A4C0  CF                         RETURN

; ============================================================
; sub $A4C1   (frame_off=-2, body @ $A4C6)
; ============================================================
  $A4C6  40                         LOADL_qimm   ; inline operand = 0
  $A4C7  D6 F4 A4                   JUMP_abs               $A4F4
 >$A4CA  40                         LOADL_qimm   ; inline operand = 0
  $A4CB  D6 E5 A4                   JUMP_abs               $A4E5
 >$A4CE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4D1  B3                         PUSHL
  $A4D2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4D5  B3                         PUSHL
  $A4D6  8E D5 AE                   PUSH_imm2              $AED5
  $A4D9  8E EE 00                   PUSH_imm2              $00EE
  $A4DC  62                         PUSH_qimm   ; inline operand = 2
  $A4DD  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A4E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4E4  D0                         INC
 >$A4E5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A4E8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4EB  5D                         LOADR_qimm   ; inline operand = 13
  $A4EC  C6                         UCMPLT
  $A4ED  D7 CE A4                   JUMPT_abs              $A4CE
  $A4F0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4F3  D0                         INC
 >$A4F4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A4F7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A4FA  5C                         LOADR_qimm   ; inline operand = 12
  $A4FB  C6                         UCMPLT
  $A4FC  D7 CA A4                   JUMPT_abs              $A4CA
  $A4FF  CF                         RETURN

; ============================================================
; sub $A500   (frame_off=-2, body @ $A505)
; ============================================================
  $A505  40                         LOADL_qimm   ; inline operand = 0
  $A506  D6 6E A5                   JUMP_abs               $A56E
 >$A509  40                         LOADL_qimm   ; inline operand = 0
  $A50A  D6 5F A5                   JUMP_abs               $A55F
 >$A50D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A510  B3                         PUSHL
  $A511  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A514  5D                         LOADR_qimm   ; inline operand = 13
  $A515  B5                         MULT
  $A516  B4                         POPR
  $A517  BB                         ADD
  $A518  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $A51B  BB                         ADD
  $A51C  D3                         BYTE_DEREF
  $A51D  56                         LOADR_qimm   ; inline operand = 6
  $A51E  C0                         CMPEQ
  $A51F  D8 2E A5                   JUMPF_abs              $A52E
  $A522  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A525  A9 0D 7D                   BYTE_STORE_abs         $7D0D (ai_move_col)
  $A528  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A52B  A9 0E 7D                   BYTE_STORE_abs         $7D0E (ai_move_row)
 >$A52E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A531  B3                         PUSHL
  $A532  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A535  5D                         LOADR_qimm   ; inline operand = 13
  $A536  B5                         MULT
  $A537  B4                         POPR
  $A538  BB                         ADD
  $A539  8C 90 7E                   LOADR_imm2             $7E90
  $A53C  BB                         ADD
  $A53D  D3                         BYTE_DEREF
  $A53E  B3                         PUSHL
  $A53F  A4 09 7C                   LOADL_abs              $7C09 (conquest_attacker_prov)
  $A542  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A545  BC                         SUB
  $A546  8B 19                      BYTE_LOADR_imm1        +25
  $A548  B8                         UDIV
  $A549  D0                         INC
  $A54A  B4                         POPR
  $A54B  C0                         CMPEQ
  $A54C  D8 5B A5                   JUMPF_abs              $A55B
  $A54F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A552  A9 0F 7D                   BYTE_STORE_abs         $7D0F (deploy_cursor)
  $A555  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A558  A9 10 7D                   BYTE_STORE_abs         $7D10 (deploy_state)
 >$A55B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A55E  D0                         INC
 >$A55F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A562  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A565  5D                         LOADR_qimm   ; inline operand = 13
  $A566  C6                         UCMPLT
  $A567  D7 0D A5                   JUMPT_abs              $A50D
  $A56A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A56D  D0                         INC
 >$A56E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A571  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A574  5C                         LOADR_qimm   ; inline operand = 12
  $A575  C6                         UCMPLT
  $A576  D7 09 A5                   JUMPT_abs              $A509
  $A579  CF                         RETURN

; ============================================================
; sub $A57A   (frame_off=-2, body @ $A57F)
; ============================================================
  $A57F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A582  D7 87 A5                   JUMPT_abs              $A587
  $A585  40                         LOADL_qimm   ; inline operand = 0
  $A586  CF                         RETURN
 >$A587  A0 0B 00                   BYTE_LOADL_far         $000B
  $A58A  57                         LOADR_qimm   ; inline operand = 7
  $A58B  C0                         CMPEQ
  $A58C  D8 93 A5                   JUMPF_abs              $A593
  $A58F  A0 0F 00                   BYTE_LOADL_far         $000F
  $A592  CF                         RETURN
 >$A593  A0 0B 00                   BYTE_LOADL_far         $000B
  $A596  50                         LOADR_qimm   ; inline operand = 0
  $A597  C4                         SCMPGT
  $A598  D8 AB A5                   JUMPF_abs              $A5AB
  $A59B  A0 0B 00                   BYTE_LOADL_far         $000B
  $A59E  57                         LOADR_qimm   ; inline operand = 7
  $A59F  C2                         SCMPLT
  $A5A0  D8 AB A5                   JUMPF_abs              $A5AB
  $A5A3  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5A6  1D                         LOADR_quick   ; inline operand = 13
  $A5A7  BB                         ADD
  $A5A8  D1                         DEC
  $A5A9  D3                         BYTE_DEREF
  $A5AA  CF                         RETURN
 >$A5AB  8D 18                      BYTE_PUSH_imm1         +24
  $A5AD  8D 14                      BYTE_PUSH_imm1         +20
  $A5AF  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A5B3  8E 56 BD                   PUSH_imm2              $BD56 (msg_data_err)
  $A5B6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A5BA  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $A5BD  CF                         RETURN

; ============================================================
; sub $A5BE   (frame_off=-12, body @ $A5C3)
; ============================================================
  $A5C3  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A5C6  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A5C9  BC                         SUB
  $A5CA  8B 19                      BYTE_LOADR_imm1        +25
  $A5CC  B8                         UDIV
  $A5CD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A5D0  8D 4E                      BYTE_PUSH_imm1         +78
  $A5D2  8E 58 7D                   PUSH_imm2              $7D58 (battle_grid_terrain)
  $A5D5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5D8  8B 4E                      BYTE_LOADR_imm1        +78
  $A5DA  B5                         MULT
  $A5DB  8C E8 AF                   LOADR_imm2             $AFE8
  $A5DE  BB                         ADD
  $A5DF  B3                         PUSHL
  $A5E0  8E F3 00                   PUSH_imm2              $00F3
  $A5E3  62                         PUSH_qimm   ; inline operand = 2
  $A5E4  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A5E8  8A F3 7D                   LOADL_imm2             $7DF3
  $A5EB  29                         STORE_quick   ; inline operand = 9
  $A5EC  2A                         STORE_quick   ; inline operand = 10
  $A5ED  89 4E                      BYTE_LOADL_imm1        +78
  $A5EF  CD                         SWAP
  $A5F0  09                         LOADL_quick   ; inline operand = 9
  $A5F1  BC                         SUB
  $A5F2  29                         STORE_quick   ; inline operand = 9
  $A5F3  40                         LOADL_qimm   ; inline operand = 0
  $A5F4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A5F7  D6 19 A6                   JUMP_abs               $A619
 >$A5FA  3A                         PUSH_quick   ; inline operand = 10
  $A5FB  09                         LOADL_quick   ; inline operand = 9
  $A5FC  D3                         BYTE_DEREF
  $A5FD  5F                         LOADR_qimm   ; inline operand = 15
  $A5FE  DA                         AND
  $A5FF  D4                         BYTE_POPSTORE
  $A600  0A                         LOADL_quick   ; inline operand = 10
  $A601  D1                         DEC
  $A602  2A                         STORE_quick   ; inline operand = 10
  $A603  3A                         PUSH_quick   ; inline operand = 10
  $A604  09                         LOADL_quick   ; inline operand = 9
  $A605  D3                         BYTE_DEREF
  $A606  54                         LOADR_qimm   ; inline operand = 4
  $A607  BF                         SRSHIFT
  $A608  D4                         BYTE_POPSTORE
  $A609  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A60C  D0                         INC
  $A60D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A610  D1                         DEC
  $A611  0A                         LOADL_quick   ; inline operand = 10
  $A612  D1                         DEC
  $A613  2A                         STORE_quick   ; inline operand = 10
  $A614  D0                         INC
  $A615  09                         LOADL_quick   ; inline operand = 9
  $A616  D1                         DEC
  $A617  29                         STORE_quick   ; inline operand = 9
  $A618  D0                         INC
 >$A619  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A61C  8B 4E                      BYTE_LOADR_imm1        +78
  $A61E  C6                         UCMPLT
  $A61F  D7 FA A5                   JUMPT_abs              $A5FA
  $A622  8E 9C 00                   PUSH_imm2              $009C
  $A625  8E 90 7E                   PUSH_imm2              $7E90
  $A628  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A62B  8B 4E                      BYTE_LOADR_imm1        +78
  $A62D  B5                         MULT
  $A62E  8C 24 A9                   LOADR_imm2             $A924
  $A631  BB                         ADD
  $A632  B3                         PUSHL
  $A633  8E F4 00                   PUSH_imm2              $00F4
  $A636  62                         PUSH_qimm   ; inline operand = 2
  $A637  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A63B  66                         PUSH_qimm   ; inline operand = 6
  $A63C  DE F4 FF                   LEAL_far               $FFF4
  $A63F  B3                         PUSHL
  $A640  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A643  56                         LOADR_qimm   ; inline operand = 6
  $A644  B5                         MULT
  $A645  8C 04 A0                   LOADR_imm2             $A004
  $A648  BB                         ADD
  $A649  B3                         PUSHL
  $A64A  8E F4 00                   PUSH_imm2              $00F4
  $A64D  62                         PUSH_qimm   ; inline operand = 2
  $A64E  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A652  8A 2B 7F                   LOADL_imm2             $7F2B
  $A655  29                         STORE_quick   ; inline operand = 9
  $A656  2A                         STORE_quick   ; inline operand = 10
  $A657  89 4E                      BYTE_LOADL_imm1        +78
  $A659  CD                         SWAP
  $A65A  09                         LOADL_quick   ; inline operand = 9
  $A65B  BC                         SUB
  $A65C  29                         STORE_quick   ; inline operand = 9
  $A65D  40                         LOADL_qimm   ; inline operand = 0
  $A65E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A661  D6 9F A6                   JUMP_abs               $A69F
 >$A664  3A                         PUSH_quick   ; inline operand = 10
  $A665  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A668  D0                         INC
  $A669  B3                         PUSHL
  $A66A  DE F4 FF                   LEAL_far               $FFF4
  $A66D  B3                         PUSHL
  $A66E  09                         LOADL_quick   ; inline operand = 9
  $A66F  D3                         BYTE_DEREF
  $A670  5F                         LOADR_qimm   ; inline operand = 15
  $A671  DA                         AND
  $A672  B3                         PUSHL
  $A673  E9 7A A5 06                CALL_abs_imm1          $A57A (map_terrain_display) {bytecode}, $06
  $A677  D4                         BYTE_POPSTORE
  $A678  0A                         LOADL_quick   ; inline operand = 10
  $A679  D1                         DEC
  $A67A  2A                         STORE_quick   ; inline operand = 10
  $A67B  3A                         PUSH_quick   ; inline operand = 10
  $A67C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A67F  D0                         INC
  $A680  B3                         PUSHL
  $A681  DE F4 FF                   LEAL_far               $FFF4
  $A684  B3                         PUSHL
  $A685  09                         LOADL_quick   ; inline operand = 9
  $A686  D3                         BYTE_DEREF
  $A687  54                         LOADR_qimm   ; inline operand = 4
  $A688  BF                         SRSHIFT
  $A689  B3                         PUSHL
  $A68A  E9 7A A5 06                CALL_abs_imm1          $A57A (map_terrain_display) {bytecode}, $06
  $A68E  D4                         BYTE_POPSTORE
  $A68F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A692  D0                         INC
  $A693  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A696  D1                         DEC
  $A697  0A                         LOADL_quick   ; inline operand = 10
  $A698  D1                         DEC
  $A699  2A                         STORE_quick   ; inline operand = 10
  $A69A  D0                         INC
  $A69B  09                         LOADL_quick   ; inline operand = 9
  $A69C  D1                         DEC
  $A69D  29                         STORE_quick   ; inline operand = 9
  $A69E  D0                         INC
 >$A69F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A6A2  8B 4E                      BYTE_LOADR_imm1        +78
  $A6A4  C6                         UCMPLT
  $A6A5  D7 64 A6                   JUMPT_abs              $A664
  $A6A8  60                         PUSH_qimm   ; inline operand = 0
  $A6A9  8E 9C 00                   PUSH_imm2              $009C
  $A6AC  8E F4 7D                   PUSH_imm2              $7DF4 (battle_grid_flags)
  $A6AF  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $A6B3  CF                         RETURN

; ============================================================
; sub $A6B4   (frame_off=-83, body @ $A6B9)
; ============================================================
  $A6B9  8D 4E                      BYTE_PUSH_imm1         +78
  $A6BB  DE B2 FF                   LEAL_far               $FFB2
  $A6BE  B3                         PUSHL
  $A6BF  8E F4 7D                   PUSH_imm2              $7DF4 (battle_grid_flags)
  $A6C2  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A6C6  8A F4 7D                   LOADL_imm2             $7DF4 (battle_grid_flags)
  $A6C9  85 B0                      STORE_near             $B0
  $A6CB  40                         LOADL_qimm   ; inline operand = 0
  $A6CC  D6 3D A7                   JUMP_abs               $A73D
 >$A6CF  40                         LOADL_qimm   ; inline operand = 0
  $A6D0  A2 AE FF                   BYTE_STORE_far         $FFAE
  $A6D3  D6 31 A7                   JUMP_abs               $A731
 >$A6D6  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $A6D9  D7 EB A6                   JUMPT_abs              $A6EB
  $A6DC  DE B2 FF                   LEAL_far               $FFB2
  $A6DF  B3                         PUSHL
  $A6E0  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $A6E3  B4                         POPR
  $A6E4  BB                         ADD
  $A6E5  D3                         BYTE_DEREF
  $A6E6  54                         LOADR_qimm   ; inline operand = 4
  $A6E7  BE                         URSHIFT
  $A6E8  D6 F7 A6                   JUMP_abs               $A6F7
 >$A6EB  DE B2 FF                   LEAL_far               $FFB2
  $A6EE  B3                         PUSHL
  $A6EF  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $A6F2  B4                         POPR
  $A6F3  BB                         ADD
  $A6F4  D3                         BYTE_DEREF
  $A6F5  5F                         LOADR_qimm   ; inline operand = 15
  $A6F6  DA                         AND
 >$A6F7  A2 AD FF                   BYTE_STORE_far         $FFAD
  $A6FA  A0 AD FF                   BYTE_LOADL_far         $FFAD
  $A6FD  57                         LOADR_qimm   ; inline operand = 7
  $A6FE  DA                         AND
  $A6FF  D5 FF FF 04 00 5C A7 0E A7 4A A7 50 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 1=>$A70E 2=>$A74A 3=>$A750 4=>$A756 default=>$A75C
 >$A70E  87 B0                      PUSH_near              $B0
  $A710  41                         LOADL_qimm   ; inline operand = 1
 >$A711  D4                         BYTE_POPSTORE
  $A712  A0 AD FF                   BYTE_LOADL_far         $FFAD
  $A715  58                         LOADR_qimm   ; inline operand = 8
  $A716  DA                         AND
  $A717  D8 23 A7                   JUMPF_abs              $A723
  $A71A  8D 20                      BYTE_PUSH_imm1         +32
  $A71C  81 B0                      LOADL_near             $B0
  $A71E  B4                         POPR
  $A71F  B3                         PUSHL
  $A720  D3                         BYTE_DEREF
  $A721  DB                         OR
  $A722  D4                         BYTE_POPSTORE
 >$A723  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $A726  D0                         INC
  $A727  A2 AE FF                   BYTE_STORE_far         $FFAE
  $A72A  D1                         DEC
  $A72B  81 B0                      LOADL_near             $B0
  $A72D  D0                         INC
  $A72E  85 B0                      STORE_near             $B0
  $A730  D1                         DEC
 >$A731  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $A734  52                         LOADR_qimm   ; inline operand = 2
  $A735  C6                         UCMPLT
  $A736  D7 D6 A6                   JUMPT_abs              $A6D6
  $A739  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $A73C  D0                         INC
 >$A73D  A2 AF FF                   BYTE_STORE_far         $FFAF
  $A740  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $A743  8B 4E                      BYTE_LOADR_imm1        +78
  $A745  C6                         UCMPLT
  $A746  D7 CF A6                   JUMPT_abs              $A6CF
  $A749  CF                         RETURN
 >$A74A  87 B0                      PUSH_near              $B0
  $A74C  42                         LOADL_qimm   ; inline operand = 2
  $A74D  D6 11 A7                   JUMP_abs               $A711
 >$A750  87 B0                      PUSH_near              $B0
  $A752  44                         LOADL_qimm   ; inline operand = 4
  $A753  D6 11 A7                   JUMP_abs               $A711
 >$A756  87 B0                      PUSH_near              $B0
  $A758  48                         LOADL_qimm   ; inline operand = 8
  $A759  D6 11 A7                   JUMP_abs               $A711
 >$A75C  87 B0                      PUSH_near              $B0
  $A75E  40                         LOADL_qimm   ; inline operand = 0
  $A75F  D6 11 A7                   JUMP_abs               $A711

; ============================================================
; sub $A762   (frame_off=-3, body @ $A767)
; ============================================================
  $A767  61                         PUSH_qimm   ; inline operand = 1
  $A768  64                         PUSH_qimm   ; inline operand = 4
  $A769  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $A76D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A770  60                         PUSH_qimm   ; inline operand = 0
  $A771  61                         PUSH_qimm   ; inline operand = 1
  $A772  63                         PUSH_qimm   ; inline operand = 3
  $A773  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A777  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A77A  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A77D  BC                         SUB
  $A77E  8B 19                      BYTE_LOADR_imm1        +25
  $A780  B8                         UDIV
  $A781  8C B9 00                   LOADR_imm2             $00B9
  $A784  B5                         MULT
  $A785  8C 04 80                   LOADR_imm2             $8004
  $A788  BB                         ADD
  $A789  85 FD                      STORE_near             $FD
  $A78B  8D 24                      BYTE_PUSH_imm1         +36
  $A78D  8E F5 7B                   PUSH_imm2              $7BF5 (battle_side_records)
  $A790  87 FD                      PUSH_near              $FD
  $A792  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A796  8D 47                      BYTE_PUSH_imm1         +71
  $A798  8E 19 7C                   PUSH_imm2              $7C19 (battle_troop_counts)
  $A79B  81 FD                      LOADL_near             $FD
  $A79D  8F 24                      BYTE_ADD_imm1          +36
  $A79F  B3                         PUSHL
  $A7A0  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A7A4  8D 4E                      BYTE_PUSH_imm1         +78
  $A7A6  8E F4 7D                   PUSH_imm2              $7DF4 (battle_grid_flags)
  $A7A9  81 FD                      LOADL_near             $FD
  $A7AB  8F 6B                      BYTE_ADD_imm1          +107
  $A7AD  B3                         PUSHL
  $A7AE  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A7B2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7B5  B3                         PUSHL
  $A7B6  61                         PUSH_qimm   ; inline operand = 1
  $A7B7  63                         PUSH_qimm   ; inline operand = 3
  $A7B8  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A7BC  AC B4 A6                   CALL_abs               $A6B4 (build_grid_flags) {bytecode}
  $A7BF  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A7C2  78                         ADD_qimm   ; inline operand = 8
  $A7C3  B0                         DEREF
  $A7C4  CD                         SWAP
  $A7C5  A4 19 7C                   LOADL_abs              $7C19 (battle_troop_counts)
  $A7C8  BB                         ADD
  $A7C9  A8 19 7C                   STORE_abs              $7C19 (battle_troop_counts)
  $A7CC  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A7CF  7A                         ADD_qimm   ; inline operand = 10
  $A7D0  B0                         DEREF
  $A7D1  B7 26                      LONG                   $26
  $A7D3  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $A7D9  B7 01                      LONG                   $01
  $A7DB  B7 1A                      LONG                   $1A
  $A7DD  B7 10                      LONG                   $10
  $A7DF  1D                         LOADR_quick   ; inline operand = 13
  $A7E0  7C                         ADD_qimm   ; inline operand = 12
  $A7E1  B7 03                      LONG                   $03
  $A7E3  B7 12                      LONG                   $12
  $A7E5  1D                         LOADR_quick   ; inline operand = 13
  $A7E6  7C                         ADD_qimm   ; inline operand = 12
  $A7E7  B7 10                      LONG                   $10
  $A7E9  1D                         LOADR_quick   ; inline operand = 13
  $A7EA  7C                         ADD_qimm   ; inline operand = 12
  $A7EB  B7 19 C0 C6 2D 00          LONG                   $19 $C0 $C6 $2D $00
  $A7F1  B7 0A                      LONG                   $0A
  $A7F3  D8 00 A8                   JUMPF_abs              $A800
  $A7F6  B7 18 C0 C6 2D 00          LONG                   $18 $C0 $C6 $2D $00
  $A7FC  B7 12                      LONG                   $12
  $A7FE  1D                         LOADR_quick   ; inline operand = 13
  $A7FF  7C                         ADD_qimm   ; inline operand = 12
 >$A800  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A803  78                         ADD_qimm   ; inline operand = 8
  $A804  B3                         PUSHL
  $A805  40                         LOADL_qimm   ; inline operand = 0
  $A806  B1                         POPSTORE
  $A807  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A80A  7A                         ADD_qimm   ; inline operand = 10
  $A80B  B3                         PUSHL
  $A80C  40                         LOADL_qimm   ; inline operand = 0
  $A80D  B1                         POPSTORE
  $A80E  8E 76 AB                   PUSH_imm2              $AB76
  $A811  8E EB 00                   PUSH_imm2              $00EB
  $A814  62                         PUSH_qimm   ; inline operand = 2
  $A815  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A819  A9 5E 7F                   BYTE_STORE_abs         $7F5E
  $A81C  6C                         PUSH_qimm   ; inline operand = 12
  $A81D  8E 1E 7D                   PUSH_imm2              $7D1E (coop_formation)
  $A820  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $A823  5C                         LOADR_qimm   ; inline operand = 12
  $A824  B5                         MULT
  $A825  8C C0 B9                   LOADR_imm2             $B9C0
  $A828  BB                         ADD
  $A829  B3                         PUSHL
  $A82A  8E F4 00                   PUSH_imm2              $00F4
  $A82D  62                         PUSH_qimm   ; inline operand = 2
  $A82E  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A832  CF                         RETURN

; ============================================================
; sub $A833   (frame_off=-9, body @ $A838)
; ============================================================
  $A838  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $A83B  2B                         STORE_quick   ; inline operand = 11
  $A83C  0B                         LOADL_quick   ; inline operand = 11
  $A83D  72                         ADD_qimm   ; inline operand = 2
  $A83E  B0                         DEREF
  $A83F  72                         ADD_qimm   ; inline operand = 2
  $A840  B0                         DEREF
  $A841  2A                         STORE_quick   ; inline operand = 10
  $A842  3A                         PUSH_quick   ; inline operand = 10
  $A843  0B                         LOADL_quick   ; inline operand = 11
  $A844  72                         ADD_qimm   ; inline operand = 2
  $A845  B0                         DEREF
  $A846  B3                         PUSHL
  $A847  8E 1D B9                   PUSH_imm2              $B91D
  $A84A  8E E9 00                   PUSH_imm2              $00E9
  $A84D  62                         PUSH_qimm   ; inline operand = 2
  $A84E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A852  0B                         LOADL_quick   ; inline operand = 11
  $A853  74                         ADD_qimm   ; inline operand = 4
  $A854  B3                         PUSHL
  $A855  0A                         LOADL_quick   ; inline operand = 10
  $A856  28                         STORE_quick   ; inline operand = 8
  $A857  B1                         POPSTORE
  $A858  0A                         LOADL_quick   ; inline operand = 10
  $A859  B0                         DEREF
  $A85A  29                         STORE_quick   ; inline operand = 9
  $A85B  3A                         PUSH_quick   ; inline operand = 10
  $A85C  40                         LOADL_qimm   ; inline operand = 0
  $A85D  B1                         POPSTORE
  $A85E  40                         LOADL_qimm   ; inline operand = 0
  $A85F  D6 99 A8                   JUMP_abs               $A899
 >$A862  0A                         LOADL_quick   ; inline operand = 10
  $A863  B0                         DEREF
  $A864  29                         STORE_quick   ; inline operand = 9
  $A865  0A                         LOADL_quick   ; inline operand = 10
  $A866  73                         ADD_qimm   ; inline operand = 3
  $A867  D3                         BYTE_DEREF
  $A868  5F                         LOADR_qimm   ; inline operand = 15
  $A869  DA                         AND
  $A86A  D8 71 A8                   JUMPF_abs              $A871
  $A86D  40                         LOADL_qimm   ; inline operand = 0
  $A86E  D6 72 A8                   JUMP_abs               $A872
 >$A871  41                         LOADL_qimm   ; inline operand = 1
 >$A872  D8 9C A8                   JUMPF_abs              $A89C
  $A875  0A                         LOADL_quick   ; inline operand = 10
  $A876  7C                         ADD_qimm   ; inline operand = 12
  $A877  B0                         DEREF
  $A878  51                         LOADR_qimm   ; inline operand = 1
  $A879  C6                         UCMPLT
  $A87A  D7 9C A8                   JUMPT_abs              $A89C
  $A87D  3A                         PUSH_quick   ; inline operand = 10
  $A87E  0B                         LOADL_quick   ; inline operand = 11
  $A87F  72                         ADD_qimm   ; inline operand = 2
  $A880  B0                         DEREF
  $A881  B3                         PUSHL
  $A882  8E 1D B9                   PUSH_imm2              $B91D
  $A885  8E E9 00                   PUSH_imm2              $00E9
  $A888  62                         PUSH_qimm   ; inline operand = 2
  $A889  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A88D  38                         PUSH_quick   ; inline operand = 8
  $A88E  0A                         LOADL_quick   ; inline operand = 10
  $A88F  B1                         POPSTORE
  $A890  3A                         PUSH_quick   ; inline operand = 10
  $A891  40                         LOADL_qimm   ; inline operand = 0
  $A892  B1                         POPSTORE
  $A893  0A                         LOADL_quick   ; inline operand = 10
  $A894  28                         STORE_quick   ; inline operand = 8
  $A895  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A898  D0                         INC
 >$A899  A2 F7 FF                   BYTE_STORE_far         $FFF7
 >$A89C  09                         LOADL_quick   ; inline operand = 9
  $A89D  2A                         STORE_quick   ; inline operand = 10
  $A89E  0A                         LOADL_quick   ; inline operand = 10
  $A89F  D8 AA A8                   JUMPF_abs              $A8AA
  $A8A2  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A8A5  59                         LOADR_qimm   ; inline operand = 9
  $A8A6  C6                         UCMPLT
  $A8A7  D7 62 A8                   JUMPT_abs              $A862
 >$A8AA  CF                         RETURN

; ============================================================
; sub $A8AB   (frame_off=+0, body @ $A8B0)
; ============================================================
  $A8B0  D6 C4 A8                   JUMP_abs               $A8C4
 >$A8B3  0C                         LOADL_quick   ; inline operand = 12
  $A8B4  8F 12                      BYTE_ADD_imm1          +18
  $A8B6  B3                         PUSHL
  $A8B7  8A FF 00                   LOADL_imm2             $00FF
  $A8BA  D4                         BYTE_POPSTORE
  $A8BB  0C                         LOADL_quick   ; inline operand = 12
  $A8BC  8F 11                      BYTE_ADD_imm1          +17
  $A8BE  B3                         PUSHL
  $A8BF  40                         LOADL_qimm   ; inline operand = 0
  $A8C0  D4                         BYTE_POPSTORE
  $A8C1  0C                         LOADL_quick   ; inline operand = 12
  $A8C2  B0                         DEREF
  $A8C3  2C                         STORE_quick   ; inline operand = 12
 >$A8C4  0C                         LOADL_quick   ; inline operand = 12
  $A8C5  D7 B3 A8                   JUMPT_abs              $A8B3
  $A8C8  CF                         RETURN

; ============================================================
; sub $A8C9   (frame_off=-2, body @ $A8CE)
; ============================================================
  $A8CE  0C                         LOADL_quick   ; inline operand = 12
  $A8CF  D6 DD A8                   JUMP_abs               $A8DD
 >$A8D2  8D 64                      BYTE_PUSH_imm1         +100
  $A8D4  0B                         LOADL_quick   ; inline operand = 11
  $A8D5  7C                         ADD_qimm   ; inline operand = 12
  $A8D6  B4                         POPR
  $A8D7  B3                         PUSHL
  $A8D8  B0                         DEREF
  $A8D9  B5                         MULT
  $A8DA  B1                         POPSTORE
  $A8DB  0B                         LOADL_quick   ; inline operand = 11
  $A8DC  B0                         DEREF
 >$A8DD  2B                         STORE_quick   ; inline operand = 11
  $A8DE  0B                         LOADL_quick   ; inline operand = 11
  $A8DF  D7 D2 A8                   JUMPT_abs              $A8D2
  $A8E2  CF                         RETURN

; ============================================================
; sub $A8E3   (frame_off=-5, body @ $A8E8)
; ============================================================
  $A8E8  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $A8EB  85 FD                      STORE_near             $FD
  $A8ED  81 FD                      LOADL_near             $FD
  $A8EF  72                         ADD_qimm   ; inline operand = 2
  $A8F0  B0                         DEREF
  $A8F1  72                         ADD_qimm   ; inline operand = 2
  $A8F2  B0                         DEREF
  $A8F3  B3                         PUSHL
  $A8F4  E9 AB A8 02                CALL_abs_imm1          $A8AB (clear_units_grid_pos) {bytecode}, $02
  $A8F8  81 FD                      LOADL_near             $FD
  $A8FA  72                         ADD_qimm   ; inline operand = 2
  $A8FB  B0                         DEREF
  $A8FC  72                         ADD_qimm   ; inline operand = 2
  $A8FD  B0                         DEREF
  $A8FE  B3                         PUSHL
  $A8FF  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A903  B3                         PUSHL
  $A904  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A908  D8 64 A9                   JUMPF_abs              $A964
  $A90B  81 FD                      LOADL_near             $FD
  $A90D  78                         ADD_qimm   ; inline operand = 8
  $A90E  D3                         BYTE_DEREF
  $A90F  D7 64 A9                   JUMPT_abs              $A964
 >$A912  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A915  85 FB                      STORE_near             $FB
  $A917  81 FD                      LOADL_near             $FD
  $A919  72                         ADD_qimm   ; inline operand = 2
  $A91A  B0                         DEREF
  $A91B  A8 2F 78                   STORE_abs              $782F (active_record)
  $A91E  89 80                      BYTE_LOADL_imm1        -128
  $A920  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A923  8E FF 00                   PUSH_imm2              $00FF
  $A926  69                         PUSH_qimm   ; inline operand = 9
  $A927  8E FF 00                   PUSH_imm2              $00FF
  $A92A  64                         PUSH_qimm   ; inline operand = 4
  $A92B  60                         PUSH_qimm   ; inline operand = 0
  $A92C  8E FF 00                   PUSH_imm2              $00FF
  $A92F  87 FD                      PUSH_near              $FD
  $A931  8E B0 B3                   PUSH_imm2              $B3B0
  $A934  8E E0 00                   PUSH_imm2              $00E0
  $A937  62                         PUSH_qimm   ; inline operand = 2
  $A938  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A93C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A93F  81 FB                      LOADL_near             $FB
  $A941  A8 2F 78                   STORE_abs              $782F (active_record)
  $A944  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $A947  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A94A  8C FF 00                   LOADR_imm2             $00FF
  $A94D  C0                         CMPEQ
  $A94E  D7 57 A9                   JUMPT_abs              $A957
  $A951  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $A954  D8 12 A9                   JUMPF_abs              $A912
 >$A957  40                         LOADL_qimm   ; inline operand = 0
  $A958  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $A95B  87 FD                      PUSH_near              $FD
  $A95D  E9 03 A0 02                CALL_abs_imm1          $A003 (relink_conquered_units) {bytecode}, $02
  $A961  D6 67 A9                   JUMP_abs               $A967
 >$A964  AC 33 A8                   CALL_abs               $A833 (build_defender_roster) {bytecode}
 >$A967  81 FD                      LOADL_near             $FD
  $A969  74                         ADD_qimm   ; inline operand = 4
  $A96A  B0                         DEREF
  $A96B  B3                         PUSHL
  $A96C  E9 C9 A8 02                CALL_abs_imm1          $A8C9 (scale_troops_x100) {bytecode}, $02
  $A970  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A973  72                         ADD_qimm   ; inline operand = 2
  $A974  B0                         DEREF
  $A975  B3                         PUSHL
  $A976  E9 C9 A8 02                CALL_abs_imm1          $A8C9 (scale_troops_x100) {bytecode}, $02
  $A97A  CF                         RETURN

; ============================================================
; sub $A97B   (frame_off=-5, body @ $A980)
; ============================================================
  $A980  40                         LOADL_qimm   ; inline operand = 0
  $A981  D6 BC A9                   JUMP_abs               $A9BC
 >$A984  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A987  8C 00 7D                   LOADR_imm2             $7D00
  $A98A  BB                         ADD
  $A98B  B3                         PUSHL
  $A98C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A98F  D2                         LSHIFT1
  $A990  B3                         PUSHL
  $A991  8E AE A5                   PUSH_imm2              $A5AE
  $A994  8E EA 00                   PUSH_imm2              $00EA
  $A997  62                         PUSH_qimm   ; inline operand = 2
  $A998  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A99C  B7 0E                      LONG                   $0E
  $A99E  FB                         UNK
  $A99F  FF                         UNK
  $A9A0  B7 19 FF 00 00 00          LONG                   $19 $FF $00 $00 $00
  $A9A6  B7 0A                      LONG                   $0A
  $A9A8  D8 B1 A9                   JUMPF_abs              $A9B1
  $A9AB  8A FF 00                   LOADL_imm2             $00FF
  $A9AE  D6 B7 A9                   JUMP_abs               $A9B7
 >$A9B1  B7 0C                      LONG                   $0C
  $A9B3  FB                         UNK
  $A9B4  FF                         UNK
  $A9B5  B7 27                      LONG                   $27
 >$A9B7  D4                         BYTE_POPSTORE
  $A9B8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9BB  D0                         INC
 >$A9BC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9BF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9C2  52                         LOADR_qimm   ; inline operand = 2
  $A9C3  C6                         UCMPLT
  $A9C4  D7 84 A9                   JUMPT_abs              $A984
  $A9C7  CF                         RETURN

; ============================================================
; sub $A9C8   (frame_off=+0, body @ $A9CD)
; ============================================================
  $A9CD  0C                         LOADL_quick   ; inline operand = 12
  $A9CE  D7 D2 A9                   JUMPT_abs              $A9D2
  $A9D1  CF                         RETURN
 >$A9D2  3C                         PUSH_quick   ; inline operand = 12
  $A9D3  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $A9D7  D8 F7 A9                   JUMPF_abs              $A9F7
  $A9DA  0C                         LOADL_quick   ; inline operand = 12
  $A9DB  78                         ADD_qimm   ; inline operand = 8
  $A9DC  D3                         BYTE_DEREF
  $A9DD  D7 F7 A9                   JUMPT_abs              $A9F7
  $A9E0  0C                         LOADL_quick   ; inline operand = 12
  $A9E1  72                         ADD_qimm   ; inline operand = 2
  $A9E2  B0                         DEREF
  $A9E3  B3                         PUSHL
  $A9E4  A0 0F 00                   BYTE_LOADL_far         $000F
  $A9E7  B3                         PUSHL
  $A9E8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A9EB  B3                         PUSHL
  $A9EC  0C                         LOADL_quick   ; inline operand = 12
  $A9ED  74                         ADD_qimm   ; inline operand = 4
  $A9EE  B0                         DEREF
  $A9EF  B3                         PUSHL
  $A9F0  E9 34 A4 08                CALL_abs_imm1          $A434 (deploy_group_input) {bytecode}, $08
  $A9F4  D6 18 AA                   JUMP_abs               $AA18
 >$A9F7  A0 0D 00                   BYTE_LOADL_far         $000D
  $A9FA  D7 00 AA                   JUMPT_abs              $AA00
  $A9FD  AC 7B A9                   CALL_abs               $A97B (draw_battle_init_stats) {bytecode}
 >$AA00  0C                         LOADL_quick   ; inline operand = 12
  $AA01  72                         ADD_qimm   ; inline operand = 2
  $AA02  B0                         DEREF
  $AA03  B3                         PUSHL
  $AA04  0C                         LOADL_quick   ; inline operand = 12
  $AA05  74                         ADD_qimm   ; inline operand = 4
  $AA06  B0                         DEREF
  $AA07  B3                         PUSHL
  $AA08  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA0B  B3                         PUSHL
  $AA0C  E9 84 A3 06                CALL_abs_imm1          $A384 (place_unit_chain) {bytecode}, $06
  $AA10  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA13  52                         LOADR_qimm   ; inline operand = 2
  $AA14  C0                         CMPEQ
  $AA15  D8 27 AA                   JUMPF_abs              $AA27
 >$AA18  0C                         LOADL_quick   ; inline operand = 12
  $AA19  72                         ADD_qimm   ; inline operand = 2
  $AA1A  B0                         DEREF
  $AA1B  B3                         PUSHL
  $AA1C  8E F5 BD                   PUSH_imm2              $BDF5
  $AA1F  8E F4 00                   PUSH_imm2              $00F4
  $AA22  62                         PUSH_qimm   ; inline operand = 2
  $AA23  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$AA27  CF                         RETURN

; ============================================================
; sub $AA28   (frame_off=-7, body @ $AA2D)
; ============================================================
  $AA2D  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $AA30  85 FB                      STORE_near             $FB
  $AA32  81 FB                      LOADL_near             $FB
  $AA34  72                         ADD_qimm   ; inline operand = 2
  $AA35  B0                         DEREF
  $AA36  B3                         PUSHL
  $AA37  E9 F5 81 02                CALL_abs_imm1          $81F5 (is_field16_bit4) {native}, $02
  $AA3B  D7 C3 AA                   JUMPT_abs              $AAC3
  $AA3E  87 FB                      PUSH_near              $FB
  $AA40  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $AA44  D8 5F AA                   JUMPF_abs              $AA5F
  $AA47  81 FB                      LOADL_near             $FB
  $AA49  78                         ADD_qimm   ; inline operand = 8
  $AA4A  D3                         BYTE_DEREF
  $AA4B  D7 5F AA                   JUMPT_abs              $AA5F
  $AA4E  60                         PUSH_qimm   ; inline operand = 0
  $AA4F  81 FB                      LOADL_near             $FB
  $AA51  72                         ADD_qimm   ; inline operand = 2
  $AA52  B0                         DEREF
  $AA53  B3                         PUSHL
  $AA54  8E 5D BE                   PUSH_imm2              $BE5D
  $AA57  8E F4 00                   PUSH_imm2              $00F4
  $AA5A  62                         PUSH_qimm   ; inline operand = 2
  $AA5B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$AA5F  87 FB                      PUSH_near              $FB
  $AA61  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $AA65  D8 6F AA                   JUMPF_abs              $AA6F
  $AA68  81 FB                      LOADL_near             $FB
  $AA6A  78                         ADD_qimm   ; inline operand = 8
  $AA6B  D3                         BYTE_DEREF
  $AA6C  D8 79 AA                   JUMPF_abs              $AA79
 >$AA6F  8E 07 7C                   PUSH_imm2              $7C07 (conquest_target_prov)
  $AA72  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {native}, $02
  $AA76  D8 88 AA                   JUMPF_abs              $AA88
 >$AA79  61                         PUSH_qimm   ; inline operand = 1
  $AA7A  AA 09 7C                   PUSH_abs               $7C09 (conquest_attacker_prov)
  $AA7D  8E 5D BE                   PUSH_imm2              $BE5D
  $AA80  8E F4 00                   PUSH_imm2              $00F4
  $AA83  62                         PUSH_qimm   ; inline operand = 2
  $AA84  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$AA88  40                         LOADL_qimm   ; inline operand = 0
  $AA89  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA8C  81 FB                      LOADL_near             $FB
  $AA8E  D6 B6 AA                   JUMP_abs               $AAB6
 >$AA91  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA94  D7 9B AA                   JUMPT_abs              $AA9B
  $AA97  4A                         LOADL_qimm   ; inline operand = 10
  $AA98  D6 9C AA                   JUMP_abs               $AA9C
 >$AA9B  45                         LOADL_qimm   ; inline operand = 5
 >$AA9C  B3                         PUSHL
  $AA9D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAA0  B3                         PUSHL
  $AAA1  87 F9                      PUSH_near              $F9
  $AAA3  E9 C8 A9 06                CALL_abs_imm1          $A9C8 (deploy_one_group) {bytecode}, $06
  $AAA7  42                         LOADL_qimm   ; inline operand = 2
  $AAA8  CD                         SWAP
  $AAA9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAAC  BB                         ADD
  $AAAD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AAB0  89 12                      BYTE_LOADL_imm1        +18
  $AAB2  CD                         SWAP
  $AAB3  81 F9                      LOADL_near             $F9
  $AAB5  BB                         ADD
 >$AAB6  85 F9                      STORE_near             $F9
  $AAB8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AABB  53                         LOADR_qimm   ; inline operand = 3
  $AABC  C6                         UCMPLT
  $AABD  D7 91 AA                   JUMPT_abs              $AA91
  $AAC0  D6 02 AB                   JUMP_abs               $AB02
 >$AAC3  40                         LOADL_qimm   ; inline operand = 0
  $AAC4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AAC7  81 FB                      LOADL_near             $FB
  $AAC9  85 F9                      STORE_near             $F9
  $AACB  D6 FA AA                   JUMP_abs               $AAFA
 >$AACE  81 F9                      LOADL_near             $F9
  $AAD0  74                         ADD_qimm   ; inline operand = 4
  $AAD1  D6 E3 AA                   JUMP_abs               $AAE3
 >$AAD4  87 FD                      PUSH_near              $FD
  $AAD6  8E B2 AD                   PUSH_imm2              $ADB2
  $AAD9  8E EE 00                   PUSH_imm2              $00EE
  $AADC  62                         PUSH_qimm   ; inline operand = 2
  $AADD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AAE1  81 FD                      LOADL_near             $FD
 >$AAE3  B0                         DEREF
  $AAE4  85 FD                      STORE_near             $FD
  $AAE6  81 FD                      LOADL_near             $FD
  $AAE8  D7 D4 AA                   JUMPT_abs              $AAD4
  $AAEB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAEE  D0                         INC
  $AAEF  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AAF2  D1                         DEC
  $AAF3  81 F9                      LOADL_near             $F9
  $AAF5  79                         ADD_qimm   ; inline operand = 9
  $AAF6  85 F9                      STORE_near             $F9
  $AAF8  8F F7                      BYTE_ADD_imm1          -9
 >$AAFA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAFD  54                         LOADR_qimm   ; inline operand = 4
  $AAFE  C6                         UCMPLT
  $AAFF  D7 CE AA                   JUMPT_abs              $AACE
 >$AB02  CF                         RETURN

; ============================================================
; sub $AB03   (frame_off=-5, body @ $AB08)
; ============================================================
  $AB08  40                         LOADL_qimm   ; inline operand = 0
  $AB09  D6 8F AB                   JUMP_abs               $AB8F
 >$AB0C  40                         LOADL_qimm   ; inline operand = 0
  $AB0D  D6 80 AB                   JUMP_abs               $AB80
 >$AB10  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB13  B3                         PUSHL
  $AB14  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AB17  8E CD A8                   PUSH_imm2              $A8CD
  $AB1A  8E E0 00                   PUSH_imm2              $00E0
  $AB1D  62                         PUSH_qimm   ; inline operand = 2
  $AB1E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AB22  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AB25  8C FF 00                   LOADR_imm2             $00FF
  $AB28  C1                         CMPNE
  $AB29  D8 7C AB                   JUMPF_abs              $AB7C
  $AB2C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AB2F  8B 19                      BYTE_LOADR_imm1        +25
  $AB31  B5                         MULT
  $AB32  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $AB35  BB                         ADD
  $AB36  85 FB                      STORE_near             $FB
  $AB38  87 FB                      PUSH_near              $FB
  $AB3A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AB3E  1C                         LOADR_quick   ; inline operand = 12
  $AB3F  C0                         CMPEQ
  $AB40  D8 62 AB                   JUMPF_abs              $AB62
  $AB43  81 FB                      LOADL_near             $FB
  $AB45  7F                         ADD_qimm   ; inline operand = 15
  $AB46  D3                         BYTE_DEREF
  $AB47  8C FF 00                   LOADR_imm2             $00FF
  $AB4A  C1                         CMPNE
  $AB4B  D8 52 AB                   JUMPF_abs              $AB52
  $AB4E  41                         LOADL_qimm   ; inline operand = 1
  $AB4F  D6 53 AB                   JUMP_abs               $AB53
 >$AB52  40                         LOADL_qimm   ; inline operand = 0
 >$AB53  D8 5F AB                   JUMPF_abs              $AB5F
  $AB56  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB59  D8 7C AB                   JUMPF_abs              $AB7C
  $AB5C  81 FB                      LOADL_near             $FB
  $AB5E  CF                         RETURN
 >$AB5F  81 FB                      LOADL_near             $FB
  $AB61  CF                         RETURN
 >$AB62  87 FB                      PUSH_near              $FB
  $AB64  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AB68  D7 6F AB                   JUMPT_abs              $AB6F
  $AB6B  41                         LOADL_qimm   ; inline operand = 1
  $AB6C  D6 70 AB                   JUMP_abs               $AB70
 >$AB6F  40                         LOADL_qimm   ; inline operand = 0
 >$AB70  D8 7C AB                   JUMPF_abs              $AB7C
  $AB73  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB76  D8 7C AB                   JUMPF_abs              $AB7C
  $AB79  81 FB                      LOADL_near             $FB
  $AB7B  CF                         RETURN
 >$AB7C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB7F  D0                         INC
 >$AB80  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AB83  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB86  56                         LOADR_qimm   ; inline operand = 6
  $AB87  C6                         UCMPLT
  $AB88  D7 10 AB                   JUMPT_abs              $AB10
  $AB8B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB8E  D0                         INC
 >$AB8F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB92  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB95  52                         LOADR_qimm   ; inline operand = 2
  $AB96  C6                         UCMPLT
  $AB97  D7 0C AB                   JUMPT_abs              $AB0C
  $AB9A  40                         LOADL_qimm   ; inline operand = 0
  $AB9B  CF                         RETURN

; ============================================================
; sub $AB9C   (frame_off=-14, body @ $ABA1)
; ============================================================
  $ABA1  41                         LOADL_qimm   ; inline operand = 1
  $ABA2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $ABA5  40                         LOADL_qimm   ; inline operand = 0
  $ABA6  D6 96 AC                   JUMP_abs               $AC96
 >$ABA9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABAC  59                         LOADR_qimm   ; inline operand = 9
  $ABAD  B5                         MULT
  $ABAE  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $ABB1  BB                         ADD
  $ABB2  29                         STORE_quick   ; inline operand = 9
  $ABB3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABB6  51                         LOADR_qimm   ; inline operand = 1
  $ABB7  C0                         CMPEQ
  $ABB8  D8 BF AB                   JUMPF_abs              $ABBF
  $ABBB  42                         LOADL_qimm   ; inline operand = 2
  $ABBC  D6 C0 AB                   JUMP_abs               $ABC0
 >$ABBF  48                         LOADL_qimm   ; inline operand = 8
 >$ABC0  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ABC3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ABC6  B3                         PUSHL
  $ABC7  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $ABCA  B4                         POPR
  $ABCB  DA                         AND
  $ABCC  D7 87 AC                   JUMPT_abs              $AC87
  $ABCF  09                         LOADL_quick   ; inline operand = 9
  $ABD0  B0                         DEREF
  $ABD1  D8 87 AC                   JUMPF_abs              $AC87
  $ABD4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ABD7  59                         LOADR_qimm   ; inline operand = 9
  $ABD8  B5                         MULT
  $ABD9  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $ABDC  BB                         ADD
  $ABDD  B0                         DEREF
  $ABDE  B3                         PUSHL
  $ABDF  09                         LOADL_quick   ; inline operand = 9
  $ABE0  B0                         DEREF
  $ABE1  B3                         PUSHL
  $ABE2  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $ABE6  D7 87 AC                   JUMPT_abs              $AC87
  $ABE9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABEC  51                         LOADR_qimm   ; inline operand = 1
  $ABED  C0                         CMPEQ
  $ABEE  D8 F5 AB                   JUMPF_abs              $ABF5
  $ABF1  44                         LOADL_qimm   ; inline operand = 4
  $ABF2  D6 F7 AB                   JUMP_abs               $ABF7
 >$ABF5  89 10                      BYTE_LOADL_imm1        +16
 >$ABF7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $ABFA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ABFD  CD                         SWAP
  $ABFE  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $AC01  DB                         OR
  $AC02  A9 5F 7C                   BYTE_STORE_abs         $7C5F
  $AC05  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC08  51                         LOADR_qimm   ; inline operand = 1
  $AC09  BE                         URSHIFT
  $AC0A  D2                         LSHIFT1
  $AC0B  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $AC0E  BB                         ADD
  $AC0F  B0                         DEREF
  $AC10  28                         STORE_quick   ; inline operand = 8
  $AC11  D8 87 AC                   JUMPF_abs              $AC87
  $AC14  09                         LOADL_quick   ; inline operand = 9
  $AC15  72                         ADD_qimm   ; inline operand = 2
  $AC16  B0                         DEREF
  $AC17  72                         ADD_qimm   ; inline operand = 2
  $AC18  B0                         DEREF
  $AC19  26                         STORE_quick   ; inline operand = 6
  $AC1A  D8 61 AC                   JUMPF_abs              $AC61
  $AC1D  36                         PUSH_quick   ; inline operand = 6
  $AC1E  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $AC22  B3                         PUSHL
  $AC23  38                         PUSH_quick   ; inline operand = 8
  $AC24  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $AC28  B4                         POPR
  $AC29  C0                         CMPEQ
  $AC2A  D8 31 AC                   JUMPF_abs              $AC31
  $AC2D  36                         PUSH_quick   ; inline operand = 6
  $AC2E  D6 4F AC                   JUMP_abs               $AC4F
 >$AC31  09                         LOADL_quick   ; inline operand = 9
  $AC32  B0                         DEREF
  $AC33  B3                         PUSHL
  $AC34  E9 03 AB 02                CALL_abs_imm1          $AB03 (find_officer_aide) {bytecode}, $02
  $AC38  25                         STORE_quick   ; inline operand = 5
  $AC39  D8 41 AC                   JUMPF_abs              $AC41
 >$AC3C  05                         LOADL_quick   ; inline operand = 5
  $AC3D  72                         ADD_qimm   ; inline operand = 2
  $AC3E  D6 4D AC                   JUMP_abs               $AC4D
 >$AC41  09                         LOADL_quick   ; inline operand = 9
  $AC42  B0                         DEREF
  $AC43  72                         ADD_qimm   ; inline operand = 2
  $AC44  B0                         DEREF
  $AC45  25                         STORE_quick   ; inline operand = 5
  $AC46  D7 3C AC                   JUMPT_abs              $AC3C
  $AC49  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AC4C  74                         ADD_qimm   ; inline operand = 4
 >$AC4D  B0                         DEREF
  $AC4E  B3                         PUSHL
 >$AC4F  8E 89 BA                   PUSH_imm2              $BA89
  $AC52  8E E0 00                   PUSH_imm2              $00E0
  $AC55  62                         PUSH_qimm   ; inline operand = 2
  $AC56  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AC5A  27                         STORE_quick   ; inline operand = 7
  $AC5B  37                         PUSH_quick   ; inline operand = 7
  $AC5C  08                         LOADL_quick   ; inline operand = 8
  $AC5D  B1                         POPSTORE
  $AC5E  D6 7A AC                   JUMP_abs               $AC7A
 >$AC61  09                         LOADL_quick   ; inline operand = 9
  $AC62  72                         ADD_qimm   ; inline operand = 2
  $AC63  B0                         DEREF
  $AC64  72                         ADD_qimm   ; inline operand = 2
  $AC65  B3                         PUSHL
  $AC66  08                         LOADL_quick   ; inline operand = 8
  $AC67  B1                         POPSTORE
  $AC68  09                         LOADL_quick   ; inline operand = 9
  $AC69  72                         ADD_qimm   ; inline operand = 2
  $AC6A  B0                         DEREF
  $AC6B  B3                         PUSHL
  $AC6C  09                         LOADL_quick   ; inline operand = 9
  $AC6D  B0                         DEREF
  $AC6E  B3                         PUSHL
  $AC6F  8E 5B A9                   PUSH_imm2              $A95B
  $AC72  8E E0 00                   PUSH_imm2              $00E0
  $AC75  62                         PUSH_qimm   ; inline operand = 2
  $AC76  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$AC7A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC7D  51                         LOADR_qimm   ; inline operand = 1
  $AC7E  BE                         URSHIFT
  $AC7F  D2                         LSHIFT1
  $AC80  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $AC83  BB                         ADD
  $AC84  B3                         PUSHL
  $AC85  40                         LOADL_qimm   ; inline operand = 0
  $AC86  B1                         POPSTORE
 >$AC87  42                         LOADL_qimm   ; inline operand = 2
  $AC88  CD                         SWAP
  $AC89  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC8C  BB                         ADD
  $AC8D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC90  42                         LOADL_qimm   ; inline operand = 2
  $AC91  CD                         SWAP
  $AC92  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC95  BB                         ADD
 >$AC96  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC99  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC9C  54                         LOADR_qimm   ; inline operand = 4
  $AC9D  C6                         UCMPLT
  $AC9E  D7 A9 AB                   JUMPT_abs              $ABA9
  $ACA1  CF                         RETURN

; ============================================================
; sub $ACA2   (frame_off=-2, body @ $ACA7)
; ============================================================
  $ACA7  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $ACAA  2B                         STORE_quick   ; inline operand = 11
  $ACAB  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $ACAE  72                         ADD_qimm   ; inline operand = 2
  $ACAF  B0                         DEREF
  $ACB0  B3                         PUSHL
  $ACB1  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $ACB5  D8 CB AC                   JUMPF_abs              $ACCB
  $ACB8  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $ACBB  72                         ADD_qimm   ; inline operand = 2
  $ACBC  B0                         DEREF
  $ACBD  B3                         PUSHL
  $ACBE  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $ACC2  D8 CB AC                   JUMPF_abs              $ACCB
  $ACC5  0B                         LOADL_quick   ; inline operand = 11
  $ACC6  78                         ADD_qimm   ; inline operand = 8
  $ACC7  B3                         PUSHL
  $ACC8  40                         LOADL_qimm   ; inline operand = 0
  $ACC9  D4                         BYTE_POPSTORE
  $ACCA  CF                         RETURN
 >$ACCB  A0 0B 00                   BYTE_LOADL_far         $000B
  $ACCE  D8 EC AC                   JUMPF_abs              $ACEC
  $ACD1  0B                         LOADL_quick   ; inline operand = 11
  $ACD2  74                         ADD_qimm   ; inline operand = 4
  $ACD3  B0                         DEREF
  $ACD4  B3                         PUSHL
  $ACD5  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $ACD9  D8 EC AC                   JUMPF_abs              $ACEC
  $ACDC  0B                         LOADL_quick   ; inline operand = 11
  $ACDD  74                         ADD_qimm   ; inline operand = 4
  $ACDE  B0                         DEREF
  $ACDF  B3                         PUSHL
  $ACE0  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {native}, $02
  $ACE4  D8 EC AC                   JUMPF_abs              $ACEC
  $ACE7  0B                         LOADL_quick   ; inline operand = 11
  $ACE8  78                         ADD_qimm   ; inline operand = 8
  $ACE9  B3                         PUSHL
  $ACEA  40                         LOADL_qimm   ; inline operand = 0
  $ACEB  D4                         BYTE_POPSTORE
 >$ACEC  CF                         RETURN

; ============================================================
; sub $ACED   (frame_off=+0, body @ $ACF2)
; ============================================================
  $ACF2  8A FF 00                   LOADL_imm2             $00FF
  $ACF5  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $ACF8  41                         LOADL_qimm   ; inline operand = 1
  $ACF9  A9 1C 7D                   BYTE_STORE_abs         $7D1C (ai_battle_target)
  $ACFC  AC BE A5                   CALL_abs               $A5BE (load_battle_terrain) {bytecode}
  $ACFF  60                         PUSH_qimm   ; inline operand = 0
  $AD00  E9 A2 AC 02                CALL_abs_imm1          $ACA2 (check_commanders_alive) {bytecode}, $02
  $AD04  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AD07  E9 F5 81 02                CALL_abs_imm1          $81F5 (is_field16_bit4) {native}, $02
  $AD0B  D7 14 AD                   JUMPT_abs              $AD14
  $AD0E  AC E3 A8                   CALL_abs               $A8E3 (setup_defender_side) {bytecode}
  $AD11  D6 1F AD                   JUMP_abs               $AD1F
 >$AD14  AC 62 A7                   CALL_abs               $A762 (load_battle_full) {bytecode}
  $AD17  61                         PUSH_qimm   ; inline operand = 1
  $AD18  E9 A2 AC 02                CALL_abs_imm1          $ACA2 (check_commanders_alive) {bytecode}, $02
  $AD1C  AC 9C AB                   CALL_abs               $AB9C (process_coop_links) {bytecode}
 >$AD1F  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $AD22  61                         PUSH_qimm   ; inline operand = 1
  $AD23  8E 7D AF                   PUSH_imm2              $AF7D
  $AD26  8E EE 00                   PUSH_imm2              $00EE
  $AD29  62                         PUSH_qimm   ; inline operand = 2
  $AD2A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AD2E  61                         PUSH_qimm   ; inline operand = 1
  $AD2F  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $AD33  AC C1 A4                   CALL_abs               $A4C1 (clear_grid_sprites) {bytecode}
  $AD36  AC BB A4                   CALL_abs               $A4BB (battle_stub_a4bb) {bytecode}
  $AD39  AC 00 A5                   CALL_abs               $A500 (find_home_cells) {bytecode}
  $AD3C  AC 28 AA                   CALL_abs               $AA28 (deploy_all_sides) {bytecode}
  $AD3F  CF                         RETURN

; ============================================================
; sub $AD40   (frame_off=+0, body @ $AD45)
; ============================================================
  $AD45  A5 09 7D                   BYTE_LOADL_abs         $7D09 (battle_phase)
  $AD48  D2                         LSHIFT1
  $AD49  8C 5F BD                   LOADR_imm2             $BD5F (battle_setup_handlers)
  $AD4C  BB                         ADD
  $AD4D  B0                         DEREF
  $AD4E  DD                         CALLPTR
  $AD4F  CF                         RETURN

; ============================================================
; sub $AD50   (frame_off=-2, body @ $AD55)
; ============================================================
  $AD55  40                         LOADL_qimm   ; inline operand = 0
  $AD56  2B                         STORE_quick   ; inline operand = 11
  $AD57  D6 89 AD                   JUMP_abs               $AD89
 >$AD5A  0C                         LOADL_quick   ; inline operand = 12
  $AD5B  1E                         LOADR_quick   ; inline operand = 14
  $AD5C  C0                         CMPEQ
  $AD5D  D7 86 AD                   JUMPT_abs              $AD86
  $AD60  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD63  1C                         LOADR_quick   ; inline operand = 12
  $AD64  BB                         ADD
  $AD65  74                         ADD_qimm   ; inline operand = 4
  $AD66  D3                         BYTE_DEREF
  $AD67  CD                         SWAP
  $AD68  0B                         LOADL_quick   ; inline operand = 11
  $AD69  BB                         ADD
  $AD6A  2B                         STORE_quick   ; inline operand = 11
  $AD6B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD6E  51                         LOADR_qimm   ; inline operand = 1
  $AD6F  C0                         CMPEQ
  $AD70  D8 86 AD                   JUMPF_abs              $AD86
  $AD73  61                         PUSH_qimm   ; inline operand = 1
  $AD74  3C                         PUSH_quick   ; inline operand = 12
  $AD75  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AD79  8C A3 00                   LOADR_imm2             $00A3
  $AD7C  C0                         CMPEQ
  $AD7D  D8 86 AD                   JUMPF_abs              $AD86
  $AD80  89 14                      BYTE_LOADL_imm1        +20
  $AD82  CD                         SWAP
  $AD83  0B                         LOADL_quick   ; inline operand = 11
  $AD84  BB                         ADD
  $AD85  2B                         STORE_quick   ; inline operand = 11
 >$AD86  0C                         LOADL_quick   ; inline operand = 12
  $AD87  B0                         DEREF
  $AD88  2C                         STORE_quick   ; inline operand = 12
 >$AD89  0C                         LOADL_quick   ; inline operand = 12
  $AD8A  D7 5A AD                   JUMPT_abs              $AD5A
  $AD8D  0B                         LOADL_quick   ; inline operand = 11
  $AD8E  CF                         RETURN

; ============================================================
; sub $AD8F   (frame_off=-6, body @ $AD94)
; ============================================================
  $AD94  40                         LOADL_qimm   ; inline operand = 0
  $AD95  29                         STORE_quick   ; inline operand = 9
  $AD96  40                         LOADL_qimm   ; inline operand = 0
  $AD97  D6 D7 AD                   JUMP_abs               $ADD7
 >$AD9A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AD9D  B3                         PUSHL
  $AD9E  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADA1  51                         LOADR_qimm   ; inline operand = 1
  $ADA2  BE                         URSHIFT
  $ADA3  D2                         LSHIFT1
  $ADA4  53                         LOADR_qimm   ; inline operand = 3
  $ADA5  B5                         MULT
  $ADA6  B4                         POPR
  $ADA7  BB                         ADD
  $ADA8  8C 1E 7D                   LOADR_imm2             $7D1E (coop_formation)
  $ADAB  BB                         ADD
  $ADAC  D3                         BYTE_DEREF
  $ADAD  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ADB0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ADB3  54                         LOADR_qimm   ; inline operand = 4
  $ADB4  C6                         UCMPLT
  $ADB5  D8 D3 AD                   JUMPF_abs              $ADD3
  $ADB8  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ADBB  59                         LOADR_qimm   ; inline operand = 9
  $ADBC  B5                         MULT
  $ADBD  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $ADC0  BB                         ADD
  $ADC1  2B                         STORE_quick   ; inline operand = 11
  $ADC2  3E                         PUSH_quick   ; inline operand = 14
  $ADC3  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADC6  B3                         PUSHL
  $ADC7  0B                         LOADL_quick   ; inline operand = 11
  $ADC8  74                         ADD_qimm   ; inline operand = 4
  $ADC9  B0                         DEREF
  $ADCA  B3                         PUSHL
  $ADCB  E9 50 AD 06                CALL_abs_imm1          $AD50 (sum_list_stat) {bytecode}, $06
  $ADCF  CD                         SWAP
  $ADD0  09                         LOADL_quick   ; inline operand = 9
  $ADD1  BB                         ADD
  $ADD2  29                         STORE_quick   ; inline operand = 9
 >$ADD3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ADD6  D0                         INC
 >$ADD7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $ADDA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ADDD  53                         LOADR_qimm   ; inline operand = 3
  $ADDE  C6                         UCMPLT
  $ADDF  D7 9A AD                   JUMPT_abs              $AD9A
  $ADE2  09                         LOADL_quick   ; inline operand = 9
  $ADE3  CF                         RETURN

; ============================================================
; sub $ADE4   (frame_off=-6, body @ $ADE9)
; ============================================================
  $ADE9  40                         LOADL_qimm   ; inline operand = 0
  $ADEA  D6 AE AE                   JUMP_abs               $AEAE
 >$ADED  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADF0  A2 FD FF                   BYTE_STORE_far         $FFFD
  $ADF3  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADF6  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ADF9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ADFC  B3                         PUSHL
  $ADFD  DE FC FF                   LEAL_far               $FFFC
  $AE00  B3                         PUSHL
  $AE01  DE FD FF                   LEAL_far               $FFFD
  $AE04  B3                         PUSHL
  $AE05  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AE09  D8 AA AE                   JUMPF_abs              $AEAA
  $AE0C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE0F  B3                         PUSHL
  $AE10  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE13  5D                         LOADR_qimm   ; inline operand = 13
  $AE14  B5                         MULT
  $AE15  B4                         POPR
  $AE16  BB                         ADD
  $AE17  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AE1A  BB                         ADD
  $AE1B  D3                         BYTE_DEREF
  $AE1C  5F                         LOADR_qimm   ; inline operand = 15
  $AE1D  DA                         AND
  $AE1E  D8 4A AE                   JUMPF_abs              $AE4A
  $AE21  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE24  B3                         PUSHL
  $AE25  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE28  B3                         PUSHL
  $AE29  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE2C  B3                         PUSHL
  $AE2D  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE30  B3                         PUSHL
  $AE31  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $AE35  D8 48 AE                   JUMPF_abs              $AE48
  $AE38  61                         PUSH_qimm   ; inline operand = 1
  $AE39  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE3C  B3                         PUSHL
  $AE3D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE40  B3                         PUSHL
  $AE41  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $AE45  D8 4A AE                   JUMPF_abs              $AE4A
 >$AE48  41                         LOADL_qimm   ; inline operand = 1
  $AE49  CF                         RETURN
 >$AE4A  40                         LOADL_qimm   ; inline operand = 0
  $AE4B  D6 9F AE                   JUMP_abs               $AE9F
 >$AE4E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE51  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AE54  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE57  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AE5A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE5D  B3                         PUSHL
  $AE5E  DE FA FF                   LEAL_far               $FFFA
  $AE61  B3                         PUSHL
  $AE62  DE FB FF                   LEAL_far               $FFFB
  $AE65  B3                         PUSHL
  $AE66  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $AE6A  D8 9B AE                   JUMPF_abs              $AE9B
  $AE6D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE70  B3                         PUSHL
  $AE71  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AE74  5D                         LOADR_qimm   ; inline operand = 13
  $AE75  B5                         MULT
  $AE76  B4                         POPR
  $AE77  BB                         ADD
  $AE78  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $AE7B  BB                         ADD
  $AE7C  D3                         BYTE_DEREF
  $AE7D  5F                         LOADR_qimm   ; inline operand = 15
  $AE7E  DA                         AND
  $AE7F  D8 9B AE                   JUMPF_abs              $AE9B
  $AE82  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AE85  B3                         PUSHL
  $AE86  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE89  B3                         PUSHL
  $AE8A  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE8D  B3                         PUSHL
  $AE8E  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE91  B3                         PUSHL
  $AE92  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $AE96  D7 9B AE                   JUMPT_abs              $AE9B
  $AE99  41                         LOADL_qimm   ; inline operand = 1
  $AE9A  CF                         RETURN
 >$AE9B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AE9E  D0                         INC
 >$AE9F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AEA2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AEA5  56                         LOADR_qimm   ; inline operand = 6
  $AEA6  C6                         UCMPLT
  $AEA7  D7 4E AE                   JUMPT_abs              $AE4E
 >$AEAA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEAD  D0                         INC
 >$AEAE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AEB1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEB4  56                         LOADR_qimm   ; inline operand = 6
  $AEB5  C6                         UCMPLT
  $AEB6  D7 ED AD                   JUMPT_abs              $ADED
  $AEB9  40                         LOADL_qimm   ; inline operand = 0
  $AEBA  CF                         RETURN

; ============================================================
; sub $AEBB   (frame_off=-12, body @ $AEC0)
; ============================================================
  $AEC0  A0 0D 00                   BYTE_LOADL_far         $000D
  $AEC3  51                         LOADR_qimm   ; inline operand = 1
  $AEC4  BE                         URSHIFT
  $AEC5  8C 00 7D                   LOADR_imm2             $7D00
  $AEC8  BB                         ADD
  $AEC9  D3                         BYTE_DEREF
  $AECA  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AECD  A0 0D 00                   BYTE_LOADL_far         $000D
  $AED0  D7 D7 AE                   JUMPT_abs              $AED7
  $AED3  41                         LOADL_qimm   ; inline operand = 1
  $AED4  D6 D8 AE                   JUMP_abs               $AED8
 >$AED7  40                         LOADL_qimm   ; inline operand = 0
 >$AED8  8C 00 7D                   LOADR_imm2             $7D00
  $AEDB  BB                         ADD
  $AEDC  D3                         BYTE_DEREF
  $AEDD  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $AEE0  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $AEE3  B3                         PUSHL
  $AEE4  89 1E                      BYTE_LOADL_imm1        +30
  $AEE6  B4                         POPR
  $AEE7  BC                         SUB
  $AEE8  D0                         INC
  $AEE9  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $AEEC  60                         PUSH_qimm   ; inline operand = 0
  $AEED  A0 0D 00                   BYTE_LOADL_far         $000D
  $AEF0  B3                         PUSHL
  $AEF1  8E 1A A3                   PUSH_imm2              $A31A
  $AEF4  8E F4 00                   PUSH_imm2              $00F4
  $AEF7  62                         PUSH_qimm   ; inline operand = 2
  $AEF8  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AEFC  B7 0E                      LONG                   $0E
  $AEFE  FC                         UNK
  $AEFF  FF                         UNK
  $AF00  60                         PUSH_qimm   ; inline operand = 0
  $AF01  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF04  D7 0B AF                   JUMPT_abs              $AF0B
  $AF07  42                         LOADL_qimm   ; inline operand = 2
  $AF08  D6 0C AF                   JUMP_abs               $AF0C
 >$AF0B  40                         LOADL_qimm   ; inline operand = 0
 >$AF0C  B3                         PUSHL
  $AF0D  8E 1A A3                   PUSH_imm2              $A31A
  $AF10  8E F4 00                   PUSH_imm2              $00F4
  $AF13  62                         PUSH_qimm   ; inline operand = 2
  $AF14  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AF18  B7 0E                      LONG                   $0E
  $AF1A  F8                         UNK
  $AF1B  FF                         UNK
  $AF1C  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF1F  59                         LOADR_qimm   ; inline operand = 9
  $AF20  B5                         MULT
  $AF21  8C F9 7B                   LOADR_imm2             $7BF9
  $AF24  BB                         ADD
  $AF25  B0                         DEREF
  $AF26  8F 12                      BYTE_ADD_imm1          +18
  $AF28  D3                         BYTE_DEREF
  $AF29  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $AF2C  A5 5F 7F                   BYTE_LOADL_abs         $7F5F
  $AF2F  D8 8F AF                   JUMPF_abs              $AF8F
  $AF32  64                         PUSH_qimm   ; inline operand = 4
  $AF33  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $AF36  B3                         PUSHL
  $AF37  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AF3B  B3                         PUSHL
  $AF3C  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AF3F  B3                         PUSHL
  $AF40  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AF44  B3                         PUSHL
  $AF45  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AF48  B4                         POPR
  $AF49  C6                         UCMPLT
  $AF4A  D8 4F AF                   JUMPF_abs              $AF4F
  $AF4D  41                         LOADL_qimm   ; inline operand = 1
  $AF4E  CF                         RETURN
 >$AF4F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $AF52  B3                         PUSHL
  $AF53  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $AF56  B4                         POPR
  $AF57  C8                         UCMPGT
  $AF58  D8 8F AF                   JUMPF_abs              $AF8F
  $AF5B  B7 0C                      LONG                   $0C
  $AF5D  FC                         UNK
  $AF5E  FF                         UNK
  $AF5F  B7 19 06 00 00 00          LONG                   $19 $06 $00 $00 $00
  $AF65  B7 01                      LONG                   $01
  $AF67  B7 14                      LONG                   $14
  $AF69  B7 0C                      LONG                   $0C
  $AF6B  F8                         UNK
  $AF6C  FF                         UNK
  $AF6D  B7 15                      LONG                   $15
  $AF6F  B7 0B                      LONG                   $0B
  $AF71  D8 8F AF                   JUMPF_abs              $AF8F
  $AF74  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF77  D7 8D AF                   JUMPT_abs              $AF8D
  $AF7A  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AF7D  5F                         LOADR_qimm   ; inline operand = 15
  $AF7E  DA                         AND
  $AF7F  B3                         PUSHL
  $AF80  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $AF83  54                         LOADR_qimm   ; inline operand = 4
  $AF84  BE                         URSHIFT
  $AF85  B3                         PUSHL
  $AF86  E9 E4 AD 04                CALL_abs_imm1          $ADE4 (enemy_within_2steps) {bytecode}, $04
  $AF8A  D6 8E AF                   JUMP_abs               $AF8E
 >$AF8D  41                         LOADL_qimm   ; inline operand = 1
 >$AF8E  CF                         RETURN
 >$AF8F  40                         LOADL_qimm   ; inline operand = 0
  $AF90  CF                         RETURN

; ============================================================
; sub $AF91   (frame_off=-2, body @ $AF96)
; ============================================================
  $AF96  D6 B2 AF                   JUMP_abs               $AFB2
 >$AF99  0C                         LOADL_quick   ; inline operand = 12
  $AF9A  B0                         DEREF
  $AF9B  2B                         STORE_quick   ; inline operand = 11
  $AF9C  A0 0F 00                   BYTE_LOADL_far         $000F
  $AF9F  B3                         PUSHL
  $AFA0  A0 0D 00                   BYTE_LOADL_far         $000D
  $AFA3  B3                         PUSHL
  $AFA4  3C                         PUSH_quick   ; inline operand = 12
  $AFA5  8E 4B B5                   PUSH_imm2              $B54B
  $AFA8  8E EB 00                   PUSH_imm2              $00EB
  $AFAB  62                         PUSH_qimm   ; inline operand = 2
  $AFAC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AFB0  0B                         LOADL_quick   ; inline operand = 11
  $AFB1  2C                         STORE_quick   ; inline operand = 12
 >$AFB2  0C                         LOADL_quick   ; inline operand = 12
  $AFB3  D7 99 AF                   JUMPT_abs              $AF99
  $AFB6  CF                         RETURN

; ============================================================
; sub $AFB7   (frame_off=-2, body @ $AFBC)
; ============================================================
  $AFBC  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AFBF  8E 2B A8                   PUSH_imm2              $A82B
  $AFC2  8E F4 00                   PUSH_imm2              $00F4
  $AFC5  62                         PUSH_qimm   ; inline operand = 2
  $AFC6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AFCA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AFCD  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AFD0  8E 05 B6                   PUSH_imm2              $B605
  $AFD3  8E EB 00                   PUSH_imm2              $00EB
  $AFD6  62                         PUSH_qimm   ; inline operand = 2
  $AFD7  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AFDB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AFDE  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AFE1  8E 12 AD                   PUSH_imm2              $AD12
  $AFE4  8E EE 00                   PUSH_imm2              $00EE
  $AFE7  62                         PUSH_qimm   ; inline operand = 2
  $AFE8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AFEC  D8 21 B0                   JUMPF_abs              $B021
  $AFEF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFF2  B3                         PUSHL
  $AFF3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AFF6  B3                         PUSHL
  $AFF7  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $AFFA  E9 91 AF 06                CALL_abs_imm1          $AF91 (withdraw_unit_list) {bytecode}, $06
  $AFFE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B001  51                         LOADR_qimm   ; inline operand = 1
  $B002  C0                         CMPEQ
  $B003  D8 0A B0                   JUMPF_abs              $B00A
  $B006  42                         LOADL_qimm   ; inline operand = 2
  $B007  D6 0B B0                   JUMP_abs               $B00B
 >$B00A  46                         LOADL_qimm   ; inline operand = 6
 >$B00B  B3                         PUSHL
  $B00C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B00F  51                         LOADR_qimm   ; inline operand = 1
  $B010  C0                         CMPEQ
  $B011  D8 18 B0                   JUMPF_abs              $B018
  $B014  41                         LOADL_qimm   ; inline operand = 1
  $B015  D6 19 B0                   JUMP_abs               $B019
 >$B018  40                         LOADL_qimm   ; inline operand = 0
 >$B019  B3                         PUSHL
  $B01A  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {native}, $04
  $B01E  D6 37 B0                   JUMP_abs               $B037
 >$B021  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B024  B3                         PUSHL
  $B025  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B028  B3                         PUSHL
  $B029  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B02C  8E 4B B5                   PUSH_imm2              $B54B
  $B02F  8E EB 00                   PUSH_imm2              $00EB
  $B032  62                         PUSH_qimm   ; inline operand = 2
  $B033  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$B037  CF                         RETURN

; ============================================================
; sub $B038   (frame_off=-1, body @ $B03D)
; ============================================================
  $B03D  8D 20                      BYTE_PUSH_imm1         +32
  $B03F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B042  B3                         PUSHL
  $B043  A0 0D 00                   BYTE_LOADL_far         $000D
  $B046  5D                         LOADR_qimm   ; inline operand = 13
  $B047  B5                         MULT
  $B048  B4                         POPR
  $B049  BB                         ADD
  $B04A  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B04D  BB                         ADD
  $B04E  B4                         POPR
  $B04F  B3                         PUSHL
  $B050  D3                         BYTE_DEREF
  $B051  DB                         OR
  $B052  D4                         BYTE_POPSTORE
  $B053  A0 0D 00                   BYTE_LOADL_far         $000D
  $B056  B3                         PUSHL
  $B057  A0 0B 00                   BYTE_LOADL_far         $000B
  $B05A  B3                         PUSHL
  $B05B  8E D5 AE                   PUSH_imm2              $AED5
  $B05E  8E EE 00                   PUSH_imm2              $00EE
  $B061  62                         PUSH_qimm   ; inline operand = 2
  $B062  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B066  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B069  D8 8F B0                   JUMPF_abs              $B08F
  $B06C  61                         PUSH_qimm   ; inline operand = 1
  $B06D  3E                         PUSH_quick   ; inline operand = 14
  $B06E  E9 14 83 04                CALL_abs_imm1          $8314 (unit_take_casualty) {native}, $04
  $B072  D8 79 B0                   JUMPF_abs              $B079
  $B075  40                         LOADL_qimm   ; inline operand = 0
  $B076  A8 2A 7D                   STORE_abs              $7D2A (battle_target_unit)
 >$B079  8D 7F                      BYTE_PUSH_imm1         +127
  $B07B  A0 0B 00                   BYTE_LOADL_far         $000B
  $B07E  B3                         PUSHL
  $B07F  A0 0D 00                   BYTE_LOADL_far         $000D
  $B082  5D                         LOADR_qimm   ; inline operand = 13
  $B083  B5                         MULT
  $B084  B4                         POPR
  $B085  BB                         ADD
  $B086  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B089  BB                         ADD
  $B08A  B4                         POPR
  $B08B  B3                         PUSHL
  $B08C  D3                         BYTE_DEREF
  $B08D  DA                         AND
  $B08E  D4                         BYTE_POPSTORE
 >$B08F  CF                         RETURN

; ============================================================
; sub $B090   (frame_off=+0, body @ $B095)
; ============================================================
  $B095  A0 0B 00                   BYTE_LOADL_far         $000B
  $B098  D8 9F B0                   JUMPF_abs              $B09F
  $B09B  42                         LOADL_qimm   ; inline operand = 2
  $B09C  D6 A0 B0                   JUMP_abs               $B0A0
 >$B09F  43                         LOADL_qimm   ; inline operand = 3
 >$B0A0  B3                         PUSHL
  $B0A1  8E 04 A4                   PUSH_imm2              $A404
  $B0A4  8E F4 00                   PUSH_imm2              $00F4
  $B0A7  62                         PUSH_qimm   ; inline operand = 2
  $B0A8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B0AC  CF                         RETURN

; ============================================================
; sub $B0AD   (frame_off=-5, body @ $B0B2)
; ============================================================
  $B0B2  40                         LOADL_qimm   ; inline operand = 0
  $B0B3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B0B6  41                         LOADL_qimm   ; inline operand = 1
  $B0B7  A9 63 7F                   BYTE_STORE_abs         $7F63
  $B0BA  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B0BD  D8 30 B1                   JUMPF_abs              $B130
  $B0C0  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B0C3  8E 5A B4                   PUSH_imm2              $B45A
  $B0C6  8E E9 00                   PUSH_imm2              $00E9
  $B0C9  62                         PUSH_qimm   ; inline operand = 2
  $B0CA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B0CE  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B0D1  8F 12                      BYTE_ADD_imm1          +18
  $B0D3  D3                         BYTE_DEREF
  $B0D4  54                         LOADR_qimm   ; inline operand = 4
  $B0D5  BE                         URSHIFT
  $B0D6  A9 11 7D                   BYTE_STORE_abs         $7D11 (melee_target_col)
  $B0D9  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B0DC  8F 12                      BYTE_ADD_imm1          +18
  $B0DE  D3                         BYTE_DEREF
  $B0DF  5F                         LOADR_qimm   ; inline operand = 15
  $B0E0  DA                         AND
  $B0E1  A9 12 7D                   BYTE_STORE_abs         $7D12 (melee_target_row)
  $B0E4  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B0E7  85 FB                      STORE_near             $FB
  $B0E9  87 FB                      PUSH_near              $FB
  $B0EB  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B0EE  E9 FB 92 04                CALL_abs_imm1          $92FB (are_units_allied) {native}, $04
  $B0F2  D8 01 B1                   JUMPF_abs              $B101
  $B0F5  87 FB                      PUSH_near              $FB
  $B0F7  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B0FA  E9 8F 89 04                CALL_abs_imm1          $898F (can_units_cooperate) {native}, $04
  $B0FE  D6 02 B1                   JUMP_abs               $B102
 >$B101  40                         LOADL_qimm   ; inline operand = 0
 >$B102  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B105  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B108  B3                         PUSHL
  $B109  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B10C  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B110  B3                         PUSHL
  $B111  8E AF AB                   PUSH_imm2              $ABAF
  $B114  8E EB 00                   PUSH_imm2              $00EB
  $B117  62                         PUSH_qimm   ; inline operand = 2
  $B118  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B11C  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $B11F  B3                         PUSHL
  $B120  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $B123  B3                         PUSHL
  $B124  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B128  B3                         PUSHL
  $B129  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B12D  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B130  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $B133  B3                         PUSHL
  $B134  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $B137  B3                         PUSHL
  $B138  8E B3 B8                   PUSH_imm2              $B8B3
  $B13B  8E E9 00                   PUSH_imm2              $00E9
  $B13E  62                         PUSH_qimm   ; inline operand = 2
  $B13F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B143  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B146  D8 58 B1                   JUMPF_abs              $B158
  $B149  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B14C  A5 12 7D                   BYTE_LOADL_abs         $7D12 (melee_target_row)
  $B14F  B3                         PUSHL
  $B150  A5 11 7D                   BYTE_LOADL_abs         $7D11 (melee_target_col)
  $B153  B3                         PUSHL
  $B154  E9 38 B0 06                CALL_abs_imm1          $B038 (mark_attack_cell) {bytecode}, $06
 >$B158  A5 62 7F                   BYTE_LOADL_abs         $7F62
  $B15B  D7 69 B1                   JUMPT_abs              $B169
  $B15E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B161  B3                         PUSHL
  $B162  E9 90 B0 02                CALL_abs_imm1          $B090 (draw_battle_msg_b090) {bytecode}, $02
  $B166  D6 6D B1                   JUMP_abs               $B16D
 >$B169  40                         LOADL_qimm   ; inline operand = 0
  $B16A  A9 62 7F                   BYTE_STORE_abs         $7F62
 >$B16D  41                         LOADL_qimm   ; inline operand = 1
  $B16E  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B171  8D 7F                      BYTE_PUSH_imm1         +127
  $B173  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B176  8F 12                      BYTE_ADD_imm1          +18
  $B178  D3                         BYTE_DEREF
  $B179  54                         LOADR_qimm   ; inline operand = 4
  $B17A  BE                         URSHIFT
  $B17B  B3                         PUSHL
  $B17C  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B17F  8F 12                      BYTE_ADD_imm1          +18
  $B181  D3                         BYTE_DEREF
  $B182  5F                         LOADR_qimm   ; inline operand = 15
  $B183  DA                         AND
  $B184  5D                         LOADR_qimm   ; inline operand = 13
  $B185  B5                         MULT
  $B186  B4                         POPR
  $B187  BB                         ADD
  $B188  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B18B  BB                         ADD
  $B18C  B4                         POPR
  $B18D  B3                         PUSHL
  $B18E  D3                         BYTE_DEREF
  $B18F  DA                         AND
  $B190  D4                         BYTE_POPSTORE
  $B191  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B194  B3                         PUSHL
  $B195  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B198  B3                         PUSHL
  $B199  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B19C  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B1A0  B3                         PUSHL
  $B1A1  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B1A5  CF                         RETURN

; ============================================================
; sub $B1A6   (frame_off=-3, body @ $B1AB)
; ============================================================
  $B1AB  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1AE  59                         LOADR_qimm   ; inline operand = 9
  $B1AF  B5                         MULT
  $B1B0  8C F9 7B                   LOADR_imm2             $7BF9
  $B1B3  BB                         ADD
  $B1B4  B0                         DEREF
  $B1B5  85 FD                      STORE_near             $FD
  $B1B7  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B1BA  8F 12                      BYTE_ADD_imm1          +18
  $B1BC  D3                         BYTE_DEREF
  $B1BD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B1C0  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1C3  B3                         PUSHL
  $B1C4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B1C7  5F                         LOADR_qimm   ; inline operand = 15
  $B1C8  DA                         AND
  $B1C9  B3                         PUSHL
  $B1CA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B1CD  54                         LOADR_qimm   ; inline operand = 4
  $B1CE  BE                         URSHIFT
  $B1CF  B3                         PUSHL
  $B1D0  8E D0 AD                   PUSH_imm2              $ADD0
  $B1D3  8E E9 00                   PUSH_imm2              $00E9
  $B1D6  62                         PUSH_qimm   ; inline operand = 2
  $B1D7  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B1DB  D8 05 B2                   JUMPF_abs              $B205
  $B1DE  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B1E1  83 FD                      LOADR_near             $FD
  $B1E3  C1                         CMPNE
  $B1E4  D8 05 B2                   JUMPF_abs              $B205
  $B1E7  81 FD                      LOADL_near             $FD
  $B1E9  7C                         ADD_qimm   ; inline operand = 12
  $B1EA  B0                         DEREF
  $B1EB  8C B8 0B                   LOADR_imm2             $0BB8
  $B1EE  C6                         UCMPLT
  $B1EF  D8 05 B2                   JUMPF_abs              $B205
  $B1F2  87 FD                      PUSH_near              $FD
  $B1F4  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $B1F8  B3                         PUSHL
  $B1F9  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B1FC  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {native}, $02
  $B200  B4                         POPR
  $B201  C4                         SCMPGT
  $B202  D7 09 B2                   JUMPT_abs              $B209
 >$B205  40                         LOADL_qimm   ; inline operand = 0
  $B206  D6 0A B2                   JUMP_abs               $B20A
 >$B209  41                         LOADL_qimm   ; inline operand = 1
 >$B20A  CF                         RETURN

; ============================================================
; sub $B20B   (frame_off=-18, body @ $B210)
; ============================================================
  $B210  41                         LOADL_qimm   ; inline operand = 1
  $B211  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B214  A0 0D 00                   BYTE_LOADL_far         $000D
  $B217  B3                         PUSHL
  $B218  A0 0F 00                   BYTE_LOADL_far         $000F
  $B21B  5D                         LOADR_qimm   ; inline operand = 13
  $B21C  B5                         MULT
  $B21D  B4                         POPR
  $B21E  BB                         ADD
  $B21F  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B222  BB                         ADD
  $B223  D3                         BYTE_DEREF
  $B224  A9 14 7D                   BYTE_STORE_abs         $7D14 (attack_result_b)
  $B227  3C                         PUSH_quick   ; inline operand = 12
  $B228  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B22B  E9 FB 92 04                CALL_abs_imm1          $92FB (are_units_allied) {native}, $04
  $B22F  D8 3D B2                   JUMPF_abs              $B23D
  $B232  3C                         PUSH_quick   ; inline operand = 12
  $B233  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B236  E9 8F 89 04                CALL_abs_imm1          $898F (can_units_cooperate) {native}, $04
  $B23A  D6 3E B2                   JUMP_abs               $B23E
 >$B23D  40                         LOADL_qimm   ; inline operand = 0
 >$B23E  A2 EE FF                   BYTE_STORE_far         $FFEE
  $B241  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $B244  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B248  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B24B  A0 EE FF                   BYTE_LOADL_far         $FFEE
  $B24E  B3                         PUSHL
  $B24F  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B252  B3                         PUSHL
  $B253  8E AF AB                   PUSH_imm2              $ABAF
  $B256  8E EB 00                   PUSH_imm2              $00EB
  $B259  62                         PUSH_qimm   ; inline operand = 2
  $B25A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B25E  3C                         PUSH_quick   ; inline operand = 12
  $B25F  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B263  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $B266  40                         LOADL_qimm   ; inline operand = 0
  $B267  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B26A  40                         LOADL_qimm   ; inline operand = 0
  $B26B  85 EF                      STORE_near             $EF
  $B26D  D6 00 B3                   JUMP_abs               $B300
 >$B270  DE F8 FF                   LEAL_far               $FFF8
  $B273  B3                         PUSHL
  $B274  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B277  B4                         POPR
  $B278  BB                         ADD
  $B279  B3                         PUSHL
  $B27A  40                         LOADL_qimm   ; inline operand = 0
  $B27B  D4                         BYTE_POPSTORE
  $B27C  A0 0D 00                   BYTE_LOADL_far         $000D
  $B27F  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B282  A0 0F 00                   BYTE_LOADL_far         $000F
  $B285  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B288  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B28B  B3                         PUSHL
  $B28C  DE F6 FF                   LEAL_far               $FFF6
  $B28F  B3                         PUSHL
  $B290  DE F7 FF                   LEAL_far               $FFF7
  $B293  B3                         PUSHL
  $B294  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B298  D8 F9 B2                   JUMPF_abs              $B2F9
  $B29B  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B29E  B3                         PUSHL
  $B29F  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B2A2  5D                         LOADR_qimm   ; inline operand = 13
  $B2A3  B5                         MULT
  $B2A4  B4                         POPR
  $B2A5  BB                         ADD
  $B2A6  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B2A9  BB                         ADD
  $B2AA  D3                         BYTE_DEREF
  $B2AB  5F                         LOADR_qimm   ; inline operand = 15
  $B2AC  DA                         AND
  $B2AD  D8 F9 B2                   JUMPF_abs              $B2F9
  $B2B0  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B2B3  B3                         PUSHL
  $B2B4  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B2B7  B3                         PUSHL
  $B2B8  A0 0F 00                   BYTE_LOADL_far         $000F
  $B2BB  B3                         PUSHL
  $B2BC  A0 0D 00                   BYTE_LOADL_far         $000D
  $B2BF  B3                         PUSHL
  $B2C0  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $B2C4  D7 F9 B2                   JUMPT_abs              $B2F9
  $B2C7  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B2CA  51                         LOADR_qimm   ; inline operand = 1
  $B2CB  BE                         URSHIFT
  $B2CC  D2                         LSHIFT1
  $B2CD  B3                         PUSHL
  $B2CE  E9 A6 B1 02                CALL_abs_imm1          $B1A6 (ai_target_worth_coordinated) {bytecode}, $02
  $B2D2  D8 E8 B2                   JUMPF_abs              $B2E8
  $B2D5  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B2D8  B3                         PUSHL
  $B2D9  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B2DC  B3                         PUSHL
  $B2DD  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B2E1  A6 2C 7D                   LOADR_abs              $7D2C (battle_active_unit)
  $B2E4  C0                         CMPEQ
  $B2E5  D8 F9 B2                   JUMPF_abs              $B2F9
 >$B2E8  DE F8 FF                   LEAL_far               $FFF8
  $B2EB  B3                         PUSHL
  $B2EC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2EF  B4                         POPR
  $B2F0  BB                         ADD
  $B2F1  B3                         PUSHL
  $B2F2  41                         LOADL_qimm   ; inline operand = 1
  $B2F3  D4                         BYTE_POPSTORE
  $B2F4  81 EF                      LOADL_near             $EF
  $B2F6  D0                         INC
  $B2F7  85 EF                      STORE_near             $EF
 >$B2F9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2FC  D0                         INC
  $B2FD  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B300  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B303  56                         LOADR_qimm   ; inline operand = 6
  $B304  C6                         UCMPLT
  $B305  D7 70 B2                   JUMPT_abs              $B270
  $B308  61                         PUSH_qimm   ; inline operand = 1
  $B309  81 EF                      LOADL_near             $EF
  $B30B  51                         LOADR_qimm   ; inline operand = 1
  $B30C  C0                         CMPEQ
  $B30D  D8 14 B3                   JUMPF_abs              $B314
  $B310  43                         LOADL_qimm   ; inline operand = 3
  $B311  D6 15 B3                   JUMP_abs               $B315
 >$B314  42                         LOADL_qimm   ; inline operand = 2
 >$B315  B3                         PUSHL
  $B316  8E 29 B2                   PUSH_imm2              $B229
  $B319  8E EE 00                   PUSH_imm2              $00EE
  $B31C  62                         PUSH_qimm   ; inline operand = 2
  $B31D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B321  40                         LOADL_qimm   ; inline operand = 0
  $B322  D6 1D B4                   JUMP_abs               $B41D
 >$B325  40                         LOADL_qimm   ; inline operand = 0
  $B326  D6 0E B4                   JUMP_abs               $B40E
 >$B329  DE F8 FF                   LEAL_far               $FFF8
  $B32C  B3                         PUSHL
  $B32D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B330  B4                         POPR
  $B331  BB                         ADD
  $B332  D3                         BYTE_DEREF
  $B333  D8 0A B4                   JUMPF_abs              $B40A
  $B336  A0 0D 00                   BYTE_LOADL_far         $000D
  $B339  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B33C  A0 0F 00                   BYTE_LOADL_far         $000F
  $B33F  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B342  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B345  B3                         PUSHL
  $B346  DE F6 FF                   LEAL_far               $FFF6
  $B349  B3                         PUSHL
  $B34A  DE F7 FF                   LEAL_far               $FFF7
  $B34D  B3                         PUSHL
  $B34E  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B352  D8 0A B4                   JUMPF_abs              $B40A
  $B355  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B358  B3                         PUSHL
  $B359  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B35C  B3                         PUSHL
  $B35D  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $B361  85 F1                      STORE_near             $F1
  $B363  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B366  D7 72 B3                   JUMPT_abs              $B372
  $B369  81 F1                      LOADL_near             $F1
  $B36B  A6 2C 7D                   LOADR_abs              $7D2C (battle_active_unit)
  $B36E  C1                         CMPNE
  $B36F  D7 0A B4                   JUMPT_abs              $B40A
 >$B372  DE F8 FF                   LEAL_far               $FFF8
  $B375  B3                         PUSHL
  $B376  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B379  B4                         POPR
  $B37A  BB                         ADD
  $B37B  B3                         PUSHL
  $B37C  40                         LOADL_qimm   ; inline operand = 0
  $B37D  D4                         BYTE_POPSTORE
  $B37E  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B381  B3                         PUSHL
  $B382  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B385  5D                         LOADR_qimm   ; inline operand = 13
  $B386  B5                         MULT
  $B387  B4                         POPR
  $B388  BB                         ADD
  $B389  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B38C  BB                         ADD
  $B38D  D3                         BYTE_DEREF
  $B38E  A9 13 7D                   BYTE_STORE_abs         $7D13 (attack_result_a)
  $B391  A0 0F 00                   BYTE_LOADL_far         $000F
  $B394  B3                         PUSHL
  $B395  A0 0D 00                   BYTE_LOADL_far         $000D
  $B398  B3                         PUSHL
  $B399  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B39C  B3                         PUSHL
  $B39D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B3A0  B3                         PUSHL
  $B3A1  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $B3A5  61                         PUSH_qimm   ; inline operand = 1
  $B3A6  87 EF                      PUSH_near              $EF
  $B3A8  3C                         PUSH_quick   ; inline operand = 12
  $B3A9  87 F1                      PUSH_near              $F1
  $B3AB  8E 8B B7                   PUSH_imm2              $B78B
  $B3AE  8E E9 00                   PUSH_imm2              $00E9
  $B3B1  62                         PUSH_qimm   ; inline operand = 2
  $B3B2  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $B3B6  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $B3B9  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B3BC  B3                         PUSHL
  $B3BD  3C                         PUSH_quick   ; inline operand = 12
  $B3BE  87 F1                      PUSH_near              $F1
  $B3C0  8E 9F B6                   PUSH_imm2              $B69F
  $B3C3  8E E9 00                   PUSH_imm2              $00E9
  $B3C6  62                         PUSH_qimm   ; inline operand = 2
  $B3C7  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B3CB  8D 7F                      BYTE_PUSH_imm1         +127
  $B3CD  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B3D0  B3                         PUSHL
  $B3D1  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B3D4  5D                         LOADR_qimm   ; inline operand = 13
  $B3D5  B5                         MULT
  $B3D6  B4                         POPR
  $B3D7  BB                         ADD
  $B3D8  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B3DB  BB                         ADD
  $B3DC  B4                         POPR
  $B3DD  B3                         PUSHL
  $B3DE  D3                         BYTE_DEREF
  $B3DF  DA                         AND
  $B3E0  D4                         BYTE_POPSTORE
  $B3E1  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B3E4  D8 F9 B3                   JUMPF_abs              $B3F9
  $B3E7  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B3EA  52                         LOADR_qimm   ; inline operand = 2
  $B3EB  C0                         CMPEQ
  $B3EC  D7 F9 B3                   JUMPT_abs              $B3F9
  $B3EF  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $B3F2  8C FF 00                   LOADR_imm2             $00FF
  $B3F5  C1                         CMPNE
  $B3F6  D8 0A B4                   JUMPF_abs              $B40A
 >$B3F9  A0 EE FF                   BYTE_LOADL_far         $FFEE
  $B3FC  B3                         PUSHL
  $B3FD  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B400  B3                         PUSHL
  $B401  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B404  B3                         PUSHL
  $B405  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B409  CF                         RETURN
 >$B40A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B40D  D0                         INC
 >$B40E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B411  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B414  56                         LOADR_qimm   ; inline operand = 6
  $B415  C6                         UCMPLT
  $B416  D7 29 B3                   JUMPT_abs              $B329
  $B419  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B41C  D0                         INC
 >$B41D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B420  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B423  52                         LOADR_qimm   ; inline operand = 2
  $B424  C6                         UCMPLT
  $B425  D7 25 B3                   JUMPT_abs              $B325
  $B428  8D 7F                      BYTE_PUSH_imm1         +127
  $B42A  A0 0D 00                   BYTE_LOADL_far         $000D
  $B42D  B3                         PUSHL
  $B42E  A0 0F 00                   BYTE_LOADL_far         $000F
  $B431  5D                         LOADR_qimm   ; inline operand = 13
  $B432  B5                         MULT
  $B433  B4                         POPR
  $B434  BB                         ADD
  $B435  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B438  BB                         ADD
  $B439  B4                         POPR
  $B43A  B3                         PUSHL
  $B43B  D3                         BYTE_DEREF
  $B43C  DA                         AND
  $B43D  D4                         BYTE_POPSTORE
  $B43E  A0 EE FF                   BYTE_LOADL_far         $FFEE
  $B441  B3                         PUSHL
  $B442  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B445  B3                         PUSHL
  $B446  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B449  B3                         PUSHL
  $B44A  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B44E  CF                         RETURN

; ============================================================
; sub $B44F   (frame_off=-2, body @ $B454)
; ============================================================
  $B454  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B457  8F 12                      BYTE_ADD_imm1          +18
  $B459  D3                         BYTE_DEREF
  $B45A  54                         LOADR_qimm   ; inline operand = 4
  $B45B  BE                         URSHIFT
  $B45C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B45F  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B462  8F 12                      BYTE_ADD_imm1          +18
  $B464  D3                         BYTE_DEREF
  $B465  5F                         LOADR_qimm   ; inline operand = 15
  $B466  DA                         AND
  $B467  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B46A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B46D  B3                         PUSHL
  $B46E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B471  B3                         PUSHL
  $B472  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B475  E9 0B B2 06                CALL_abs_imm1          $B20B (resolve_coordinated_attack) {bytecode}, $06
  $B479  CF                         RETURN

; ============================================================
; sub $B47A   (frame_off=-16, body @ $B47F)
; ============================================================
  $B47F  40                         LOADL_qimm   ; inline operand = 0
  $B480  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $B483  41                         LOADL_qimm   ; inline operand = 1
  $B484  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $B487  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $B48A  24                         STORE_quick   ; inline operand = 4
  $B48B  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B48E  34                         PUSH_quick   ; inline operand = 4
  $B48F  E9 FB 92 04                CALL_abs_imm1          $92FB (are_units_allied) {native}, $04
  $B493  D8 A1 B4                   JUMPF_abs              $B4A1
  $B496  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B499  34                         PUSH_quick   ; inline operand = 4
  $B49A  E9 8F 89 04                CALL_abs_imm1          $898F (can_units_cooperate) {native}, $04
  $B49E  D6 A2 B4                   JUMP_abs               $B4A2
 >$B4A1  40                         LOADL_qimm   ; inline operand = 0
 >$B4A2  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $B4A5  34                         PUSH_quick   ; inline operand = 4
  $B4A6  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B4AA  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $B4AD  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B4B0  B3                         PUSHL
  $B4B1  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B4B4  B3                         PUSHL
  $B4B5  8E AF AB                   PUSH_imm2              $ABAF
  $B4B8  8E EB 00                   PUSH_imm2              $00EB
  $B4BB  62                         PUSH_qimm   ; inline operand = 2
  $B4BC  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B4C0  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B4C3  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $B4C7  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B4CA  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B4CD  8F 12                      BYTE_ADD_imm1          +18
  $B4CF  D3                         BYTE_DEREF
  $B4D0  54                         LOADR_qimm   ; inline operand = 4
  $B4D1  BE                         URSHIFT
  $B4D2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B4D5  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $B4D8  8F 12                      BYTE_ADD_imm1          +18
  $B4DA  D3                         BYTE_DEREF
  $B4DB  5F                         LOADR_qimm   ; inline operand = 15
  $B4DC  DA                         AND
  $B4DD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B4E0  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B4E3  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B4E6  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B4E9  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B4EC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4EF  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B4F2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4F5  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B4F8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B4FB  B3                         PUSHL
  $B4FC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4FF  B3                         PUSHL
  $B500  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B503  B3                         PUSHL
  $B504  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B507  B3                         PUSHL
  $B508  8E 82 B3                   PUSH_imm2              $B382
  $B50B  8E EE 00                   PUSH_imm2              $00EE
  $B50E  62                         PUSH_qimm   ; inline operand = 2
  $B50F  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $B513  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B516  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B519  B3                         PUSHL
  $B51A  DE FC FF                   LEAL_far               $FFFC
  $B51D  B3                         PUSHL
  $B51E  DE FD FF                   LEAL_far               $FFFD
  $B521  B3                         PUSHL
  $B522  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $B526  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B529  B3                         PUSHL
  $B52A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B52D  5D                         LOADR_qimm   ; inline operand = 13
  $B52E  B5                         MULT
  $B52F  B4                         POPR
  $B530  BB                         ADD
  $B531  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B534  BB                         ADD
  $B535  D3                         BYTE_DEREF
  $B536  A9 14 7D                   BYTE_STORE_abs         $7D14 (attack_result_b)
  $B539  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B53C  B3                         PUSHL
  $B53D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B540  5D                         LOADR_qimm   ; inline operand = 13
  $B541  B5                         MULT
  $B542  B4                         POPR
  $B543  BB                         ADD
  $B544  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B547  BB                         ADD
  $B548  D3                         BYTE_DEREF
  $B549  A9 13 7D                   BYTE_STORE_abs         $7D13 (attack_result_a)
  $B54C  6A                         PUSH_qimm   ; inline operand = 10
  $B54D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B551  D0                         INC
  $B552  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B555  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $B558  B3                         PUSHL
  $B559  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $B55C  B3                         PUSHL
  $B55D  8E D5 AE                   PUSH_imm2              $AED5
  $B560  8E EE 00                   PUSH_imm2              $00EE
  $B563  62                         PUSH_qimm   ; inline operand = 2
  $B564  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B568  8E AA A5                   PUSH_imm2              $A5AA
  $B56B  8E F4 00                   PUSH_imm2              $00F4
  $B56E  62                         PUSH_qimm   ; inline operand = 2
  $B56F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B573  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B576  34                         PUSH_quick   ; inline operand = 4
  $B577  8E F2 AB                   PUSH_imm2              $ABF2
  $B57A  8E EB 00                   PUSH_imm2              $00EB
  $B57D  62                         PUSH_qimm   ; inline operand = 2
  $B57E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B582  40                         LOADL_qimm   ; inline operand = 0
  $B583  D6 85 B6                   JUMP_abs               $B685
 >$B586  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B589  B3                         PUSHL
  $B58A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B58D  B3                         PUSHL
  $B58E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B591  B3                         PUSHL
  $B592  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B595  B3                         PUSHL
  $B596  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {native}, $08
  $B59A  61                         PUSH_qimm   ; inline operand = 1
  $B59B  61                         PUSH_qimm   ; inline operand = 1
  $B59C  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B59F  34                         PUSH_quick   ; inline operand = 4
  $B5A0  8E 8B B7                   PUSH_imm2              $B78B
  $B5A3  8E E9 00                   PUSH_imm2              $00E9
  $B5A6  62                         PUSH_qimm   ; inline operand = 2
  $B5A7  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $B5AB  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B5AE  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5B1  8C FF 00                   LOADR_imm2             $00FF
  $B5B4  C1                         CMPNE
  $B5B5  D8 4E B6                   JUMPF_abs              $B64E
  $B5B8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B5BB  51                         LOADR_qimm   ; inline operand = 1
  $B5BC  C0                         CMPEQ
  $B5BD  D8 D1 B5                   JUMPF_abs              $B5D1
  $B5C0  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B5C3  8E B2 AD                   PUSH_imm2              $ADB2
  $B5C6  8E EE 00                   PUSH_imm2              $00EE
  $B5C9  62                         PUSH_qimm   ; inline operand = 2
  $B5CA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B5CE  D6 1C B6                   JUMP_abs               $B61C
 >$B5D1  04                         LOADL_quick   ; inline operand = 4
  $B5D2  8F 12                      BYTE_ADD_imm1          +18
  $B5D4  B3                         PUSHL
  $B5D5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B5D8  B3                         PUSHL
  $B5D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B5DC  54                         LOADR_qimm   ; inline operand = 4
  $B5DD  BD                         LSHIFT
  $B5DE  B4                         POPR
  $B5DF  DB                         OR
  $B5E0  D4                         BYTE_POPSTORE
  $B5E1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B5E4  B3                         PUSHL
  $B5E5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B5E8  B3                         PUSHL
  $B5E9  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B5EC  B3                         PUSHL
  $B5ED  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B5F0  B3                         PUSHL
  $B5F1  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $B5F5  34                         PUSH_quick   ; inline operand = 4
  $B5F6  8E B2 AD                   PUSH_imm2              $ADB2
  $B5F9  8E EE 00                   PUSH_imm2              $00EE
  $B5FC  62                         PUSH_qimm   ; inline operand = 2
  $B5FD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B601  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $B604  8C FF 00                   LOADR_imm2             $00FF
  $B607  C0                         CMPEQ
  $B608  D8 1C B6                   JUMPF_abs              $B61C
  $B60B  34                         PUSH_quick   ; inline operand = 4
  $B60C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B60F  B3                         PUSHL
  $B610  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B613  B3                         PUSHL
  $B614  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B617  B3                         PUSHL
  $B618  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
 >$B61C  8D 7F                      BYTE_PUSH_imm1         +127
  $B61E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B621  B3                         PUSHL
  $B622  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B625  5D                         LOADR_qimm   ; inline operand = 13
  $B626  B5                         MULT
  $B627  B4                         POPR
  $B628  BB                         ADD
  $B629  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B62C  BB                         ADD
  $B62D  B4                         POPR
  $B62E  B3                         PUSHL
  $B62F  D3                         BYTE_DEREF
  $B630  DA                         AND
  $B631  D4                         BYTE_POPSTORE
  $B632  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B635  B3                         PUSHL
  $B636  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B639  B3                         PUSHL
  $B63A  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B63D  B3                         PUSHL
  $B63E  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B642  8E FD AB                   PUSH_imm2              $ABFD
  $B645  8E E0 00                   PUSH_imm2              $00E0
  $B648  62                         PUSH_qimm   ; inline operand = 2
  $B649  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B64D  CF                         RETURN
 >$B64E  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B651  34                         PUSH_quick   ; inline operand = 4
  $B652  8E F2 AB                   PUSH_imm2              $ABF2
  $B655  8E EB 00                   PUSH_imm2              $00EB
  $B658  62                         PUSH_qimm   ; inline operand = 2
  $B659  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B65D  AA 2A 7D                   PUSH_abs               $7D2A (battle_target_unit)
  $B660  8E B2 AD                   PUSH_imm2              $ADB2
  $B663  8E EE 00                   PUSH_imm2              $00EE
  $B666  62                         PUSH_qimm   ; inline operand = 2
  $B667  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B66B  8D 7F                      BYTE_PUSH_imm1         +127
  $B66D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B670  B3                         PUSHL
  $B671  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B674  5D                         LOADR_qimm   ; inline operand = 13
  $B675  B5                         MULT
  $B676  B4                         POPR
  $B677  BB                         ADD
  $B678  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B67B  BB                         ADD
  $B67C  B4                         POPR
  $B67D  B3                         PUSHL
  $B67E  D3                         BYTE_DEREF
  $B67F  DA                         AND
  $B680  D4                         BYTE_POPSTORE
  $B681  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B684  D0                         INC
 >$B685  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B688  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B68B  B3                         PUSHL
  $B68C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B68F  B4                         POPR
  $B690  C6                         UCMPLT
  $B691  D7 86 B5                   JUMPT_abs              $B586
  $B694  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B697  B3                         PUSHL
  $B698  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B69B  5D                         LOADR_qimm   ; inline operand = 13
  $B69C  B5                         MULT
  $B69D  B4                         POPR
  $B69E  BB                         ADD
  $B69F  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $B6A2  BB                         ADD
  $B6A3  D3                         BYTE_DEREF
  $B6A4  53                         LOADR_qimm   ; inline operand = 3
  $B6A5  C0                         CMPEQ
  $B6A6  D7 13 B7                   JUMPT_abs              $B713
  $B6A9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B6AC  B3                         PUSHL
  $B6AD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6B0  5D                         LOADR_qimm   ; inline operand = 13
  $B6B1  B5                         MULT
  $B6B2  B4                         POPR
  $B6B3  BB                         ADD
  $B6B4  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B6B7  BB                         ADD
  $B6B8  D3                         BYTE_DEREF
  $B6B9  8B 20                      BYTE_LOADR_imm1        +32
  $B6BB  DA                         AND
  $B6BC  D7 13 B7                   JUMPT_abs              $B713
  $B6BF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B6C2  B3                         PUSHL
  $B6C3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6C6  5D                         LOADR_qimm   ; inline operand = 13
  $B6C7  B5                         MULT
  $B6C8  B4                         POPR
  $B6C9  BB                         ADD
  $B6CA  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B6CD  BB                         ADD
  $B6CE  D3                         BYTE_DEREF
  $B6CF  5F                         LOADR_qimm   ; inline operand = 15
  $B6D0  DA                         AND
  $B6D1  D7 13 B7                   JUMPT_abs              $B713
  $B6D4  04                         LOADL_quick   ; inline operand = 4
  $B6D5  75                         ADD_qimm   ; inline operand = 5
  $B6D6  D3                         BYTE_DEREF
  $B6D7  B3                         PUSHL
  $B6D8  8D 64                      BYTE_PUSH_imm1         +100
  $B6DA  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B6DE  B4                         POPR
  $B6DF  C6                         UCMPLT
  $B6E0  D8 E7 B6                   JUMPF_abs              $B6E7
  $B6E3  41                         LOADL_qimm   ; inline operand = 1
  $B6E4  D6 E8 B6                   JUMP_abs               $B6E8
 >$B6E7  40                         LOADL_qimm   ; inline operand = 0
 >$B6E8  D8 13 B7                   JUMPF_abs              $B713
  $B6EB  04                         LOADL_quick   ; inline operand = 4
  $B6EC  8F 12                      BYTE_ADD_imm1          +18
  $B6EE  B3                         PUSHL
  $B6EF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6F2  B3                         PUSHL
  $B6F3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B6F6  54                         LOADR_qimm   ; inline operand = 4
  $B6F7  BD                         LSHIFT
  $B6F8  B4                         POPR
  $B6F9  DB                         OR
  $B6FA  D4                         BYTE_POPSTORE
  $B6FB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6FE  B3                         PUSHL
  $B6FF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B702  B3                         PUSHL
  $B703  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B706  B3                         PUSHL
  $B707  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B70A  B3                         PUSHL
  $B70B  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {native}, $08
  $B70F  41                         LOADL_qimm   ; inline operand = 1
  $B710  A2 F2 FF                   BYTE_STORE_far         $FFF2
 >$B713  8E FD AB                   PUSH_imm2              $ABFD
  $B716  8E E0 00                   PUSH_imm2              $00E0
  $B719  62                         PUSH_qimm   ; inline operand = 2
  $B71A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B71E  34                         PUSH_quick   ; inline operand = 4
  $B71F  8E B2 AD                   PUSH_imm2              $ADB2
  $B722  8E EE 00                   PUSH_imm2              $00EE
  $B725  62                         PUSH_qimm   ; inline operand = 2
  $B726  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B72A  8D 7F                      BYTE_PUSH_imm1         +127
  $B72C  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B72F  B3                         PUSHL
  $B730  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B733  5D                         LOADR_qimm   ; inline operand = 13
  $B734  B5                         MULT
  $B735  B4                         POPR
  $B736  BB                         ADD
  $B737  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B73A  BB                         ADD
  $B73B  B4                         POPR
  $B73C  B3                         PUSHL
  $B73D  D3                         BYTE_DEREF
  $B73E  DA                         AND
  $B73F  D4                         BYTE_POPSTORE
  $B740  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B743  B3                         PUSHL
  $B744  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B747  B3                         PUSHL
  $B748  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B74B  B3                         PUSHL
  $B74C  E9 D8 89 06                CALL_abs_imm1          $89D8 (merge_defeated_side) {native}, $06
  $B750  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $B753  D8 7D B7                   JUMPF_abs              $B77D
  $B756  8D 7F                      BYTE_PUSH_imm1         +127
  $B758  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B75B  B3                         PUSHL
  $B75C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B75F  5D                         LOADR_qimm   ; inline operand = 13
  $B760  B5                         MULT
  $B761  B4                         POPR
  $B762  BB                         ADD
  $B763  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $B766  BB                         ADD
  $B767  B4                         POPR
  $B768  B3                         PUSHL
  $B769  D3                         BYTE_DEREF
  $B76A  DA                         AND
  $B76B  D4                         BYTE_POPSTORE
  $B76C  34                         PUSH_quick   ; inline operand = 4
  $B76D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B770  B3                         PUSHL
  $B771  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B774  B3                         PUSHL
  $B775  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B778  B3                         PUSHL
  $B779  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {native}, $08
 >$B77D  CF                         RETURN

; ============================================================
; sub $B77E   (frame_off=+0, body @ $B783)
; ============================================================
  $B783  0C                         LOADL_quick   ; inline operand = 12
  $B784  1D                         LOADR_quick   ; inline operand = 13
  $B785  C9                         UCMPGE
  $B786  CF                         RETURN

; ============================================================
; sub $B787   (frame_off=-6, body @ $B78C)
; ============================================================
  $B78C  40                         LOADL_qimm   ; inline operand = 0
  $B78D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B790  A0 0B 00                   BYTE_LOADL_far         $000B
  $B793  59                         LOADR_qimm   ; inline operand = 9
  $B794  B5                         MULT
  $B795  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B798  BB                         ADD
  $B799  29                         STORE_quick   ; inline operand = 9
  $B79A  40                         LOADL_qimm   ; inline operand = 0
  $B79B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B79E  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B7A1  D6 D4 B7                   JUMP_abs               $B7D4
 >$B7A4  0B                         LOADL_quick   ; inline operand = 11
  $B7A5  B0                         DEREF
  $B7A6  72                         ADD_qimm   ; inline operand = 2
  $B7A7  B0                         DEREF
  $B7A8  B3                         PUSHL
  $B7A9  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B7AD  B3                         PUSHL
  $B7AE  09                         LOADL_quick   ; inline operand = 9
  $B7AF  74                         ADD_qimm   ; inline operand = 4
  $B7B0  B0                         DEREF
  $B7B1  B3                         PUSHL
  $B7B2  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B7B6  B4                         POPR
  $B7B7  C0                         CMPEQ
  $B7B8  D8 D2 B7                   JUMPF_abs              $B7D2
  $B7BB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B7BE  D2                         LSHIFT1
  $B7BF  8C 30 7D                   LOADR_imm2             $7D30 (cmd_type)
  $B7C2  BB                         ADD
  $B7C3  B3                         PUSHL
  $B7C4  0B                         LOADL_quick   ; inline operand = 11
  $B7C5  B0                         DEREF
  $B7C6  B1                         POPSTORE
  $B7C7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B7CA  D0                         INC
  $B7CB  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B7CE  41                         LOADL_qimm   ; inline operand = 1
  $B7CF  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B7D2  0B                         LOADL_quick   ; inline operand = 11
  $B7D3  72                         ADD_qimm   ; inline operand = 2
 >$B7D4  2B                         STORE_quick   ; inline operand = 11
  $B7D5  0B                         LOADL_quick   ; inline operand = 11
  $B7D6  B0                         DEREF
  $B7D7  D7 A4 B7                   JUMPT_abs              $B7A4
  $B7DA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B7DD  D2                         LSHIFT1
  $B7DE  8C 30 7D                   LOADR_imm2             $7D30 (cmd_type)
  $B7E1  BB                         ADD
  $B7E2  B3                         PUSHL
  $B7E3  40                         LOADL_qimm   ; inline operand = 0
  $B7E4  B1                         POPSTORE
  $B7E5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B7E8  CF                         RETURN

; ============================================================
; sub $B7E9   (frame_off=+0, body @ $B7EE)
; ============================================================
  $B7EE  A0 0F 00                   BYTE_LOADL_far         $000F
  $B7F1  B7 26                      LONG                   $26
  $B7F3  B7 14                      LONG                   $14
  $B7F5  B7 0C                      LONG                   $0C
  $B7F7  0B                         LOADL_quick   ; inline operand = 11
  $B7F8  00                         LOADL_quick   ; inline operand = 0
  $B7F9  B7 15                      LONG                   $15
  $B7FB  B7 02                      LONG                   $02
  $B7FD  B7 27                      LONG                   $27
  $B7FF  CF                         RETURN

; ============================================================
; sub $B800   (frame_off=-7, body @ $B805)
; ============================================================
  $B805  0C                         LOADL_quick   ; inline operand = 12
  $B806  72                         ADD_qimm   ; inline operand = 2
  $B807  B0                         DEREF
  $B808  D7 0D B8                   JUMPT_abs              $B80D
  $B80B  40                         LOADL_qimm   ; inline operand = 0
  $B80C  CF                         RETURN
 >$B80D  60                         PUSH_qimm   ; inline operand = 0
  $B80E  0C                         LOADL_quick   ; inline operand = 12
  $B80F  72                         ADD_qimm   ; inline operand = 2
  $B810  B0                         DEREF
  $B811  B3                         PUSHL
  $B812  8E F5 A7                   PUSH_imm2              $A7F5
  $B815  8E F4 00                   PUSH_imm2              $00F4
  $B818  62                         PUSH_qimm   ; inline operand = 2
  $B819  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B81D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B820  60                         PUSH_qimm   ; inline operand = 0
  $B821  0C                         LOADL_quick   ; inline operand = 12
  $B822  72                         ADD_qimm   ; inline operand = 2
  $B823  B0                         DEREF
  $B824  B3                         PUSHL
  $B825  8E 67 A8                   PUSH_imm2              $A867
  $B828  8E F4 00                   PUSH_imm2              $00F4
  $B82B  62                         PUSH_qimm   ; inline operand = 2
  $B82C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B830  B7 0E                      LONG                   $0E
  $B832  F9                         UNK
  $B833  FF                         UNK
  $B834  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B837  B3                         PUSHL
  $B838  B7 0F                      LONG                   $0F
  $B83A  F9                         UNK
  $B83B  FF                         UNK
  $B83C  E9 E9 B7 06                CALL_abs_imm1          $B7E9 (calc_stat_b7e9) {bytecode}, $06
  $B840  85 FD                      STORE_near             $FD
  $B842  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B845  52                         LOADR_qimm   ; inline operand = 2
  $B846  C8                         UCMPGT
  $B847  D8 62 B8                   JUMPF_abs              $B862
  $B84A  B7 0C                      LONG                   $0C
  $B84C  F9                         UNK
  $B84D  FF                         UNK
  $B84E  B7 19 10 27 00 00          LONG                   $19 $10 $27 $00 $00
  $B854  B7 0A                      LONG                   $0A
  $B856  D8 62 B8                   JUMPF_abs              $B862
  $B859  81 FD                      LOADL_near             $FD
  $B85B  8C D0 07                   LOADR_imm2             $07D0
  $B85E  C8                         UCMPGT
  $B85F  D7 66 B8                   JUMPT_abs              $B866
 >$B862  40                         LOADL_qimm   ; inline operand = 0
  $B863  D6 67 B8                   JUMP_abs               $B867
 >$B866  41                         LOADL_qimm   ; inline operand = 1
 >$B867  CF                         RETURN

; ============================================================
; sub $B868   (frame_off=-2, body @ $B86D)
; ============================================================
  $B86D  8A 30 7D                   LOADL_imm2             $7D30 (cmd_type)
  $B870  D6 81 B8                   JUMP_abs               $B881
 >$B873  0B                         LOADL_quick   ; inline operand = 11
  $B874  B0                         DEREF
  $B875  B3                         PUSHL
  $B876  E9 00 B8 02                CALL_abs_imm1          $B800 (ai_should_flee_b800) {bytecode}, $02
  $B87A  D8 7F B8                   JUMPF_abs              $B87F
  $B87D  41                         LOADL_qimm   ; inline operand = 1
  $B87E  CF                         RETURN
 >$B87F  0B                         LOADL_quick   ; inline operand = 11
  $B880  72                         ADD_qimm   ; inline operand = 2
 >$B881  2B                         STORE_quick   ; inline operand = 11
  $B882  0B                         LOADL_quick   ; inline operand = 11
  $B883  B0                         DEREF
  $B884  D7 73 B8                   JUMPT_abs              $B873
  $B887  40                         LOADL_qimm   ; inline operand = 0
  $B888  CF                         RETURN

; ============================================================
; sub $B889   (frame_off=-13, body @ $B88E)
; ============================================================
  $B88E  3D                         PUSH_quick   ; inline operand = 13
  $B88F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B892  B3                         PUSHL
  $B893  8E 1A A3                   PUSH_imm2              $A31A
  $B896  8E F4 00                   PUSH_imm2              $00F4
  $B899  62                         PUSH_qimm   ; inline operand = 2
  $B89A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B89E  B7 0E                      LONG                   $0E
  $B8A0  FC                         UNK
  $B8A1  FF                         UNK
  $B8A2  3D                         PUSH_quick   ; inline operand = 13
  $B8A3  60                         PUSH_qimm   ; inline operand = 0
  $B8A4  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8A7  B3                         PUSHL
  $B8A8  E9 8F AD 06                CALL_abs_imm1          $AD8F (sum_formation_strength) {bytecode}, $06
  $B8AC  85 F7                      STORE_near             $F7
  $B8AE  3D                         PUSH_quick   ; inline operand = 13
  $B8AF  61                         PUSH_qimm   ; inline operand = 1
  $B8B0  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8B3  B3                         PUSHL
  $B8B4  E9 8F AD 06                CALL_abs_imm1          $AD8F (sum_formation_strength) {bytecode}, $06
  $B8B8  85 F5                      STORE_near             $F5
  $B8BA  3D                         PUSH_quick   ; inline operand = 13
  $B8BB  A0 0B 00                   BYTE_LOADL_far         $000B
  $B8BE  B3                         PUSHL
  $B8BF  8E 7E A3                   PUSH_imm2              $A37E
  $B8C2  8E F4 00                   PUSH_imm2              $00F4
  $B8C5  62                         PUSH_qimm   ; inline operand = 2
  $B8C6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B8CA  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B8CD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B8D0  B3                         PUSHL
  $B8D1  B7 0F                      LONG                   $0F
  $B8D3  FC                         UNK
  $B8D4  FF                         UNK
  $B8D5  E9 E9 B7 06                CALL_abs_imm1          $B7E9 (calc_stat_b7e9) {bytecode}, $06
  $B8D9  85 F9                      STORE_near             $F9
  $B8DB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B8DE  B3                         PUSHL
  $B8DF  81 F7                      LOADL_near             $F7
  $B8E1  B7 26                      LONG                   $26
  $B8E3  B7 14                      LONG                   $14
  $B8E5  E9 E9 B7 06                CALL_abs_imm1          $B7E9 (calc_stat_b7e9) {bytecode}, $06
  $B8E9  85 F7                      STORE_near             $F7
  $B8EB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B8EE  B3                         PUSHL
  $B8EF  81 F5                      LOADL_near             $F5
  $B8F1  B7 26                      LONG                   $26
  $B8F3  B7 14                      LONG                   $14
  $B8F5  E9 E9 B7 06                CALL_abs_imm1          $B7E9 (calc_stat_b7e9) {bytecode}, $06
  $B8F9  85 F5                      STORE_near             $F5
  $B8FB  81 F9                      LOADL_near             $F9
  $B8FD  8B 32                      BYTE_LOADR_imm1        +50
  $B8FF  B8                         UDIV
  $B900  83 F7                      LOADR_near             $F7
  $B902  BB                         ADD
  $B903  83 F5                      LOADR_near             $F5
  $B905  BB                         ADD
  $B906  85 F3                      STORE_near             $F3
  $B908  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B90B  83 F3                      LOADR_near             $F3
  $B90D  B5                         MULT
  $B90E  CF                         RETURN

; ============================================================
; sub $B90F   (frame_off=-19, body @ $B914)
; ============================================================
  $B914  AC 7B A9                   CALL_abs               $A97B (draw_battle_init_stats) {bytecode}
  $B917  40                         LOADL_qimm   ; inline operand = 0
  $B918  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B91B  41                         LOADL_qimm   ; inline operand = 1
  $B91C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B91F  D6 5A BA                   JUMP_abs               $BA5A
 >$B922  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B925  D2                         LSHIFT1
  $B926  59                         LOADR_qimm   ; inline operand = 9
  $B927  B5                         MULT
  $B928  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B92B  BB                         ADD
  $B92C  85 F5                      STORE_near             $F5
  $B92E  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $B931  B3                         PUSHL
  $B932  89 1E                      BYTE_LOADL_imm1        +30
  $B934  B4                         POPR
  $B935  BC                         SUB
  $B936  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B939  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B93C  8C 00 7D                   LOADR_imm2             $7D00
  $B93F  BB                         ADD
  $B940  D3                         BYTE_DEREF
  $B941  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B944  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B947  8C 00 7D                   LOADR_imm2             $7D00
  $B94A  BB                         ADD
  $B94B  D3                         BYTE_DEREF
  $B94C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B94F  60                         PUSH_qimm   ; inline operand = 0
  $B950  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B953  D2                         LSHIFT1
  $B954  B3                         PUSHL
  $B955  E9 89 B8 04                CALL_abs_imm1          $B889 (calc_side_battle_power) {bytecode}, $04
  $B959  85 F9                      STORE_near             $F9
  $B95B  60                         PUSH_qimm   ; inline operand = 0
  $B95C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B95F  D2                         LSHIFT1
  $B960  B3                         PUSHL
  $B961  E9 89 B8 04                CALL_abs_imm1          $B889 (calc_side_battle_power) {bytecode}, $04
  $B965  85 F7                      STORE_near             $F7
  $B967  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B96A  D7 74 B9                   JUMPT_abs              $B974
  $B96D  AA F9 7B                   PUSH_abs               $7BF9
  $B970  60                         PUSH_qimm   ; inline operand = 0
  $B971  D6 7A B9                   JUMP_abs               $B97A
 >$B974  60                         PUSH_qimm   ; inline operand = 0
  $B975  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B978  D2                         LSHIFT1
  $B979  B3                         PUSHL
 >$B97A  8E 1A A3                   PUSH_imm2              $A31A
  $B97D  8E F4 00                   PUSH_imm2              $00F4
  $B980  62                         PUSH_qimm   ; inline operand = 2
  $B981  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B985  B7 0E                      LONG                   $0E
  $B987  F1                         UNK
  $B988  FF                         UNK
  $B989  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B98C  D7 96 B9                   JUMPT_abs              $B996
  $B98F  AA F9 7B                   PUSH_abs               $7BF9
  $B992  60                         PUSH_qimm   ; inline operand = 0
  $B993  D6 9C B9                   JUMP_abs               $B99C
 >$B996  60                         PUSH_qimm   ; inline operand = 0
  $B997  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B99A  D2                         LSHIFT1
  $B99B  B3                         PUSHL
 >$B99C  8E 1A A3                   PUSH_imm2              $A31A
  $B99F  8E F4 00                   PUSH_imm2              $00F4
  $B9A2  62                         PUSH_qimm   ; inline operand = 2
  $B9A3  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B9A7  B7 0E                      LONG                   $0E
  $B9A9  ED                         UNK
  $B9AA  FF                         UNK
  $B9AB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9AE  D2                         LSHIFT1
  $B9AF  B3                         PUSHL
  $B9B0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9B3  D2                         LSHIFT1
  $B9B4  59                         LOADR_qimm   ; inline operand = 9
  $B9B5  B5                         MULT
  $B9B6  8C F9 7B                   LOADR_imm2             $7BF9
  $B9B9  BB                         ADD
  $B9BA  B0                         DEREF
  $B9BB  B3                         PUSHL
  $B9BC  E9 BB AE 04                CALL_abs_imm1          $AEBB (ai_should_coordinate_attack) {bytecode}, $04
  $B9C0  D8 CF B9                   JUMPF_abs              $B9CF
  $B9C3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9C6  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $B9C9  BB                         ADD
  $B9CA  B3                         PUSHL
  $B9CB  43                         LOADL_qimm   ; inline operand = 3
  $B9CC  D6 49 BA                   JUMP_abs               $BA49
 >$B9CF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9D2  B3                         PUSHL
  $B9D3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B9D6  B4                         POPR
  $B9D7  C9                         UCMPGE
  $B9D8  D8 63 BA                   JUMPF_abs              $BA63
  $B9DB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B9DE  B3                         PUSHL
  $B9DF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B9E2  B4                         POPR
  $B9E3  C6                         UCMPLT
  $B9E4  D8 F3 B9                   JUMPF_abs              $B9F3
 >$B9E7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B9EA  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $B9ED  BB                         ADD
  $B9EE  B3                         PUSHL
 >$B9EF  41                         LOADL_qimm   ; inline operand = 1
  $B9F0  D6 49 BA                   JUMP_abs               $BA49
 >$B9F3  87 F7                      PUSH_near              $F7
  $B9F5  87 F9                      PUSH_near              $F9
  $B9F7  E9 7E B7 04                CALL_abs_imm1          $B77E (ge_unsigned) {bytecode}, $04
  $B9FB  D8 17 BA                   JUMPF_abs              $BA17
  $B9FE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA01  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $BA04  BB                         ADD
  $BA05  B3                         PUSHL
  $BA06  B7 0C                      LONG                   $0C
  $BA08  F1                         UNK
  $BA09  FF                         UNK
  $BA0A  B7 0D                      LONG                   $0D
  $BA0C  ED                         UNK
  $BA0D  FF                         UNK
  $BA0E  B7 0A                      LONG                   $0A
  $BA10  D8 A6 BA                   JUMPF_abs              $BAA6
  $BA13  40                         LOADL_qimm   ; inline operand = 0
  $BA14  D6 49 BA                   JUMP_abs               $BA49
 >$BA17  A5 5F 7F                   BYTE_LOADL_abs         $7F5F
  $BA1A  D8 40 BA                   JUMPF_abs              $BA40
  $BA1D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA20  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $BA23  BB                         ADD
  $BA24  B3                         PUSHL
  $BA25  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA28  D2                         LSHIFT1
  $BA29  B3                         PUSHL
  $BA2A  E9 87 B7 02                CALL_abs_imm1          $B787 (build_ally_general_list) {bytecode}, $02
  $BA2E  D8 A6 BA                   JUMPF_abs              $BAA6
  $BA31  AC 68 B8                   CALL_abs               $B868 (any_ally_wants_flee) {bytecode}
  $BA34  D8 A6 BA                   JUMPF_abs              $BAA6
  $BA37  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA3A  D7 A6 BA                   JUMPT_abs              $BAA6
  $BA3D  D6 EF B9                   JUMP_abs               $B9EF
 >$BA40  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA43  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $BA46  BB                         ADD
  $BA47  B3                         PUSHL
 >$BA48  42                         LOADL_qimm   ; inline operand = 2
 >$BA49  D4                         BYTE_POPSTORE
  $BA4A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA4D  D0                         INC
  $BA4E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $BA51  D1                         DEC
  $BA52  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BA55  D1                         DEC
  $BA56  A2 FD FF                   BYTE_STORE_far         $FFFD
  $BA59  D0                         INC
 >$BA5A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA5D  52                         LOADR_qimm   ; inline operand = 2
  $BA5E  C6                         UCMPLT
  $BA5F  D7 22 B9                   JUMPT_abs              $B922
  $BA62  CF                         RETURN
 >$BA63  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BA66  B3                         PUSHL
  $BA67  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $BA6A  B4                         POPR
  $BA6B  C6                         UCMPLT
  $BA6C  D8 7B BA                   JUMPF_abs              $BA7B
  $BA6F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $BA72  B3                         PUSHL
  $BA73  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $BA76  B4                         POPR
  $BA77  C9                         UCMPGE
  $BA78  D7 E7 B9                   JUMPT_abs              $B9E7
 >$BA7B  87 F7                      PUSH_near              $F7
  $BA7D  87 F9                      PUSH_near              $F9
  $BA7F  E9 7E B7 04                CALL_abs_imm1          $B77E (ge_unsigned) {bytecode}, $04
  $BA83  D8 98 BA                   JUMPF_abs              $BA98
  $BA86  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA89  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $BA8C  BB                         ADD
  $BA8D  B3                         PUSHL
  $BA8E  A5 5F 7F                   BYTE_LOADL_abs         $7F5F
  $BA91  D8 48 BA                   JUMPF_abs              $BA48
  $BA94  44                         LOADL_qimm   ; inline operand = 4
  $BA95  D6 49 BA                   JUMP_abs               $BA49
 >$BA98  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $BA9B  8C 06 7D                   LOADR_imm2             $7D06 (ai_battle_mode)
  $BA9E  BB                         ADD
  $BA9F  B3                         PUSHL
  $BAA0  A5 5F 7F                   BYTE_LOADL_abs         $7F5F
  $BAA3  D8 48 BA                   JUMPF_abs              $BA48
 >$BAA6  45                         LOADL_qimm   ; inline operand = 5
  $BAA7  D6 49 BA                   JUMP_abs               $BA49

