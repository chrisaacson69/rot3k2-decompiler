VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 4
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 4: found 54 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-3, body @ $A008)
; ============================================================
  $A008  0C                         LOADL_quick   ; inline operand = 12
  $A009  7F                         ADD_qimm   ; inline operand = 15
  $A00A  D3                         BYTE_DEREF
  $A00B  8C FF 00                   LOADR_imm2             $00FF
  $A00E  C1                         CMPNE
  $A00F  D8 16 A0                   JUMPF_abs              $A016
  $A012  41                         LOADL_qimm   ; inline operand = 1
  $A013  D6 17 A0                   JUMP_abs               $A017
 >$A016  40                         LOADL_qimm   ; inline operand = 0
 >$A017  D8 1C A0                   JUMPF_abs              $A01C
  $A01A  40                         LOADL_qimm   ; inline operand = 0
  $A01B  CF                         RETURN
 >$A01C  0C                         LOADL_quick   ; inline operand = 12
  $A01D  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A020  3C                         PUSH_quick   ; inline operand = 12
  $A021  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A025  2B                         STORE_quick   ; inline operand = 11
  $A026  8E CF A0                   PUSH_imm2              $A0CF
  $A029  8E E3 00                   PUSH_imm2              $00E3
  $A02C  62                         PUSH_qimm   ; inline operand = 2
  $A02D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A031  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $A034  D7 39 A0                   JUMPT_abs              $A039
  $A037  40                         LOADL_qimm   ; inline operand = 0
  $A038  CF                         RETURN
 >$A039  8D 64                      BYTE_PUSH_imm1         +100
  $A03B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A03F  8B 14                      BYTE_LOADR_imm1        +20
  $A041  C6                         UCMPLT
  $A042  D8 49 A0                   JUMPF_abs              $A049
  $A045  41                         LOADL_qimm   ; inline operand = 1
  $A046  D6 4A A0                   JUMP_abs               $A04A
 >$A049  40                         LOADL_qimm   ; inline operand = 0
 >$A04A  D8 5C A0                   JUMPF_abs              $A05C
  $A04D  8E 0E AF                   PUSH_imm2              $AF0E
  $A050  8E E2 00                   PUSH_imm2              $00E2
  $A053  62                         PUSH_qimm   ; inline operand = 2
  $A054  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A058  AC 14 9E                   CALL_abs               $9E14 {native}
  $A05B  CF                         RETURN
 >$A05C  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A05F  3B                         PUSH_quick   ; inline operand = 11
  $A060  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A064  D8 7D A0                   JUMPF_abs              $A07D
  $A067  8D 64                      BYTE_PUSH_imm1         +100
  $A069  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A06D  8B 32                      BYTE_LOADR_imm1        +50
  $A06F  C6                         UCMPLT
  $A070  D8 77 A0                   JUMPF_abs              $A077
  $A073  41                         LOADL_qimm   ; inline operand = 1
  $A074  D6 78 A0                   JUMP_abs               $A078
 >$A077  40                         LOADL_qimm   ; inline operand = 0
 >$A078  D8 7D A0                   JUMPF_abs              $A07D
  $A07B  40                         LOADL_qimm   ; inline operand = 0
  $A07C  CF                         RETURN
 >$A07D  8D 64                      BYTE_PUSH_imm1         +100
  $A07F  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A083  8B 32                      BYTE_LOADR_imm1        +50
  $A085  C6                         UCMPLT
  $A086  D8 8D A0                   JUMPF_abs              $A08D
  $A089  41                         LOADL_qimm   ; inline operand = 1
  $A08A  D6 8E A0                   JUMP_abs               $A08E
 >$A08D  40                         LOADL_qimm   ; inline operand = 0
 >$A08E  D8 B9 A0                   JUMPF_abs              $A0B9
  $A091  49                         LOADL_qimm   ; inline operand = 9
  $A092  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A095  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A098  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A09B  3B                         PUSH_quick   ; inline operand = 11
  $A09C  E9 A8 84 06                CALL_abs_imm1          $84A8 (score_recruit) {native}, $06
  $A0A0  D6 DD A0                   JUMP_abs               $A0DD
 >$A0A3  4B                         LOADL_qimm   ; inline operand = 11
  $A0A4  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A0A7  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A0AA  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A0AD  3B                         PUSH_quick   ; inline operand = 11
  $A0AE  E9 33 84 06                CALL_abs_imm1          $8433 (score_attack) {native}, $06
  $A0B2  D6 DD A0                   JUMP_abs               $A0DD
 >$A0B5  41                         LOADL_qimm   ; inline operand = 1
  $A0B6  D6 EA A0                   JUMP_abs               $A0EA
 >$A0B9  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A0BC  72                         ADD_qimm   ; inline operand = 2
  $A0BD  B0                         DEREF
  $A0BE  B3                         PUSHL
  $A0BF  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A0C3  D7 A3 A0                   JUMPT_abs              $A0A3
  $A0C6  47                         LOADL_qimm   ; inline operand = 7
  $A0C7  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A0CA  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A0CD  72                         ADD_qimm   ; inline operand = 2
  $A0CE  B0                         DEREF
  $A0CF  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $A0D2  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A0D5  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A0D8  3B                         PUSH_quick   ; inline operand = 11
  $A0D9  E9 0B 85 06                CALL_abs_imm1          $850B (score_search) {native}, $06
 >$A0DD  B3                         PUSHL
  $A0DE  8D 64                      BYTE_PUSH_imm1         +100
  $A0E0  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A0E4  B4                         POPR
  $A0E5  C6                         UCMPLT
  $A0E6  D7 B5 A0                   JUMPT_abs              $A0B5
  $A0E9  40                         LOADL_qimm   ; inline operand = 0
 >$A0EA  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A0ED  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A0F0  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A0F4  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $A0F7  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A0FA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A0FD  D8 04 A1                   JUMPF_abs              $A104
  $A100  40                         LOADL_qimm   ; inline operand = 0
  $A101  D6 05 A1                   JUMP_abs               $A105
 >$A104  41                         LOADL_qimm   ; inline operand = 1
 >$A105  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A108  8E 31 B2                   PUSH_imm2              $B231
  $A10B  8E E3 00                   PUSH_imm2              $00E3
  $A10E  62                         PUSH_qimm   ; inline operand = 2
  $A10F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A113  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A116  D8 1B A1                   JUMPF_abs              $A11B
  $A119  41                         LOADL_qimm   ; inline operand = 1
  $A11A  CF                         RETURN
 >$A11B  AC A0 9D                   CALL_abs               $9DA0 {native}
  $A11E  CF                         RETURN

; ============================================================
; sub $A11F   (frame_off=-8, body @ $A124)
; ============================================================
  $A124  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A127  79                         ADD_qimm   ; inline operand = 9
  $A128  D3                         BYTE_DEREF
  $A129  8C FF 00                   LOADR_imm2             $00FF
  $A12C  C0                         CMPEQ
  $A12D  D8 32 A1                   JUMPF_abs              $A132
  $A130  40                         LOADL_qimm   ; inline operand = 0
  $A131  CF                         RETURN
 >$A132  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A135  79                         ADD_qimm   ; inline operand = 9
  $A136  D3                         BYTE_DEREF
  $A137  8B 22                      BYTE_LOADR_imm1        +34
  $A139  B5                         MULT
  $A13A  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A13D  BB                         ADD
  $A13E  2B                         STORE_quick   ; inline operand = 11
  $A13F  0B                         LOADL_quick   ; inline operand = 11
  $A140  72                         ADD_qimm   ; inline operand = 2
  $A141  D6 A6 A1                   JUMP_abs               $A1A6
 >$A144  0A                         LOADL_quick   ; inline operand = 10
  $A145  7F                         ADD_qimm   ; inline operand = 15
  $A146  D3                         BYTE_DEREF
  $A147  8C FF 00                   LOADR_imm2             $00FF
  $A14A  C1                         CMPNE
  $A14B  D8 52 A1                   JUMPF_abs              $A152
  $A14E  41                         LOADL_qimm   ; inline operand = 1
  $A14F  D6 53 A1                   JUMP_abs               $A153
 >$A152  40                         LOADL_qimm   ; inline operand = 0
 >$A153  D7 A5 A1                   JUMPT_abs              $A1A5
  $A156  3A                         PUSH_quick   ; inline operand = 10
  $A157  8E 09 A9                   PUSH_imm2              $A909
  $A15A  8E E0 00                   PUSH_imm2              $00E0
  $A15D  62                         PUSH_qimm   ; inline operand = 2
  $A15E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A162  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A165  D6 94 A1                   JUMP_abs               $A194
 >$A168  39                         PUSH_quick   ; inline operand = 9
  $A169  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A16D  D7 74 A1                   JUMPT_abs              $A174
  $A170  41                         LOADL_qimm   ; inline operand = 1
  $A171  D6 75 A1                   JUMP_abs               $A175
 >$A174  40                         LOADL_qimm   ; inline operand = 0
 >$A175  D7 92 A1                   JUMPT_abs              $A192
  $A178  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A17B  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A17F  B3                         PUSHL
  $A180  39                         PUSH_quick   ; inline operand = 9
  $A181  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A185  B4                         POPR
  $A186  C0                         CMPEQ
  $A187  D8 8E A1                   JUMPF_abs              $A18E
  $A18A  41                         LOADL_qimm   ; inline operand = 1
  $A18B  D6 8F A1                   JUMP_abs               $A18F
 >$A18E  40                         LOADL_qimm   ; inline operand = 0
 >$A18F  D7 9B A1                   JUMPT_abs              $A19B
 >$A192  08                         LOADL_quick   ; inline operand = 8
  $A193  72                         ADD_qimm   ; inline operand = 2
 >$A194  28                         STORE_quick   ; inline operand = 8
  $A195  08                         LOADL_quick   ; inline operand = 8
  $A196  B0                         DEREF
  $A197  29                         STORE_quick   ; inline operand = 9
  $A198  D7 68 A1                   JUMPT_abs              $A168
 >$A19B  09                         LOADL_quick   ; inline operand = 9
  $A19C  D8 A5 A1                   JUMPF_abs              $A1A5
  $A19F  3A                         PUSH_quick   ; inline operand = 10
  $A1A0  E9 03 A0 02                CALL_abs_imm1          $A003 (ai_act_through_officer) {bytecode}, $02
  $A1A4  CF                         RETURN
 >$A1A5  0A                         LOADL_quick   ; inline operand = 10
 >$A1A6  B0                         DEREF
  $A1A7  2A                         STORE_quick   ; inline operand = 10
  $A1A8  0A                         LOADL_quick   ; inline operand = 10
  $A1A9  D7 44 A1                   JUMPT_abs              $A144
  $A1AC  40                         LOADL_qimm   ; inline operand = 0
  $A1AD  CF                         RETURN

; ============================================================
; sub $A1AE   (frame_off=-8, body @ $A1B3)
; ============================================================
  $A1B3  AC 3A 8F                   CALL_abs               $8F3A (clear_stale_target) {native}
  $A1B6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A1B9  8F 1E                      BYTE_ADD_imm1          +30
  $A1BB  D3                         BYTE_DEREF
  $A1BC  8C FF 00                   LOADR_imm2             $00FF
  $A1BF  C1                         CMPNE
  $A1C0  D8 C5 A1                   JUMPF_abs              $A1C5
  $A1C3  40                         LOADL_qimm   ; inline operand = 0
  $A1C4  CF                         RETURN
 >$A1C5  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A1C8  72                         ADD_qimm   ; inline operand = 2
  $A1C9  D6 26 A2                   JUMP_abs               $A226
 >$A1CC  09                         LOADL_quick   ; inline operand = 9
  $A1CD  7F                         ADD_qimm   ; inline operand = 15
  $A1CE  D3                         BYTE_DEREF
  $A1CF  8C FF 00                   LOADR_imm2             $00FF
  $A1D2  C1                         CMPNE
  $A1D3  D8 DA A1                   JUMPF_abs              $A1DA
  $A1D6  41                         LOADL_qimm   ; inline operand = 1
  $A1D7  D6 DB A1                   JUMP_abs               $A1DB
 >$A1DA  40                         LOADL_qimm   ; inline operand = 0
 >$A1DB  D7 25 A2                   JUMPT_abs              $A225
  $A1DE  09                         LOADL_quick   ; inline operand = 9
  $A1DF  8F 13                      BYTE_ADD_imm1          +19
  $A1E1  D3                         BYTE_DEREF
  $A1E2  8C FF 00                   LOADR_imm2             $00FF
  $A1E5  C1                         CMPNE
  $A1E6  D8 25 A2                   JUMPF_abs              $A225
  $A1E9  09                         LOADL_quick   ; inline operand = 9
  $A1EA  8F 13                      BYTE_ADD_imm1          +19
  $A1EC  D3                         BYTE_DEREF
  $A1ED  B3                         PUSHL
  $A1EE  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A1F2  2A                         STORE_quick   ; inline operand = 10
  $A1F3  3A                         PUSH_quick   ; inline operand = 10
  $A1F4  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A1F8  D7 FF A1                   JUMPT_abs              $A1FF
  $A1FB  41                         LOADL_qimm   ; inline operand = 1
  $A1FC  D6 00 A2                   JUMP_abs               $A200
 >$A1FF  40                         LOADL_qimm   ; inline operand = 0
 >$A200  D7 1D A2                   JUMPT_abs              $A21D
  $A203  3A                         PUSH_quick   ; inline operand = 10
  $A204  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A208  B3                         PUSHL
  $A209  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A20C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A210  B4                         POPR
  $A211  C0                         CMPEQ
  $A212  D8 19 A2                   JUMPF_abs              $A219
  $A215  41                         LOADL_qimm   ; inline operand = 1
  $A216  D6 1A A2                   JUMP_abs               $A21A
 >$A219  40                         LOADL_qimm   ; inline operand = 0
 >$A21A  D8 2C A2                   JUMPF_abs              $A22C
 >$A21D  09                         LOADL_quick   ; inline operand = 9
  $A21E  8F 13                      BYTE_ADD_imm1          +19
  $A220  B3                         PUSHL
  $A221  8A FF 00                   LOADL_imm2             $00FF
  $A224  D4                         BYTE_POPSTORE
 >$A225  09                         LOADL_quick   ; inline operand = 9
 >$A226  B0                         DEREF
  $A227  29                         STORE_quick   ; inline operand = 9
  $A228  09                         LOADL_quick   ; inline operand = 9
  $A229  D7 CC A1                   JUMPT_abs              $A1CC
 >$A22C  09                         LOADL_quick   ; inline operand = 9
  $A22D  D8 42 A2                   JUMPF_abs              $A242
  $A230  0A                         LOADL_quick   ; inline operand = 10
  $A231  7F                         ADD_qimm   ; inline operand = 15
  $A232  D3                         BYTE_DEREF
  $A233  8C FF 00                   LOADR_imm2             $00FF
  $A236  C1                         CMPNE
  $A237  D8 3E A2                   JUMPF_abs              $A23E
  $A23A  41                         LOADL_qimm   ; inline operand = 1
  $A23B  D6 3F A2                   JUMP_abs               $A23F
 >$A23E  40                         LOADL_qimm   ; inline operand = 0
 >$A23F  D8 44 A2                   JUMPF_abs              $A244
 >$A242  40                         LOADL_qimm   ; inline operand = 0
  $A243  CF                         RETURN
 >$A244  3A                         PUSH_quick   ; inline operand = 10
  $A245  8E 4A A2                   PUSH_imm2              $A24A
  $A248  8E E3 00                   PUSH_imm2              $00E3
  $A24B  62                         PUSH_qimm   ; inline operand = 2
  $A24C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A250  28                         STORE_quick   ; inline operand = 8
  $A251  D8 68 A2                   JUMPF_abs              $A268
  $A254  8D 64                      BYTE_PUSH_imm1         +100
  $A256  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A25A  8B 1E                      BYTE_LOADR_imm1        +30
  $A25C  C6                         UCMPLT
  $A25D  D8 64 A2                   JUMPF_abs              $A264
  $A260  41                         LOADL_qimm   ; inline operand = 1
  $A261  D6 65 A2                   JUMP_abs               $A265
 >$A264  40                         LOADL_qimm   ; inline operand = 0
 >$A265  D8 6E A2                   JUMPF_abs              $A26E
 >$A268  3A                         PUSH_quick   ; inline operand = 10
  $A269  E9 03 A0 02                CALL_abs_imm1          $A003 (ai_act_through_officer) {bytecode}, $02
  $A26D  CF                         RETURN
 >$A26E  38                         PUSH_quick   ; inline operand = 8
  $A26F  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $A273  D8 86 A2                   JUMPF_abs              $A286
  $A276  60                         PUSH_qimm   ; inline operand = 0
  $A277  38                         PUSH_quick   ; inline operand = 8
  $A278  8E 83 AD                   PUSH_imm2              $AD83
  $A27B  8E F5 00                   PUSH_imm2              $00F5
  $A27E  62                         PUSH_qimm   ; inline operand = 2
  $A27F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A283  D8 88 A2                   JUMPF_abs              $A288
 >$A286  41                         LOADL_qimm   ; inline operand = 1
  $A287  CF                         RETURN
 >$A288  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A28B  38                         PUSH_quick   ; inline operand = 8
  $A28C  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A290  D7 95 A2                   JUMPT_abs              $A295
  $A293  40                         LOADL_qimm   ; inline operand = 0
  $A294  CF                         RETURN
 >$A295  0A                         LOADL_quick   ; inline operand = 10
  $A296  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A299  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A29C  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A2A0  41                         LOADL_qimm   ; inline operand = 1
  $A2A1  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A2A4  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $A2A7  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A2AA  08                         LOADL_quick   ; inline operand = 8
  $A2AB  72                         ADD_qimm   ; inline operand = 2
  $A2AC  B0                         DEREF
  $A2AD  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A2B0  0A                         LOADL_quick   ; inline operand = 10
  $A2B1  A8 3E 7D                   STORE_abs              $7D3E (duel_champions)
  $A2B4  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A2B7  38                         PUSH_quick   ; inline operand = 8
  $A2B8  E9 5C 86 04                CALL_abs_imm1          $865C (score_develop_politics) {native}, $04
  $A2BC  B3                         PUSHL
  $A2BD  8D 64                      BYTE_PUSH_imm1         +100
  $A2BF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A2C3  B4                         POPR
  $A2C4  C6                         UCMPLT
  $A2C5  D8 CC A2                   JUMPF_abs              $A2CC
  $A2C8  41                         LOADL_qimm   ; inline operand = 1
  $A2C9  D6 CD A2                   JUMP_abs               $A2CD
 >$A2CC  40                         LOADL_qimm   ; inline operand = 0
 >$A2CD  D8 D4 A2                   JUMPF_abs              $A2D4
  $A2D0  40                         LOADL_qimm   ; inline operand = 0
  $A2D1  D6 D5 A2                   JUMP_abs               $A2D5
 >$A2D4  41                         LOADL_qimm   ; inline operand = 1
 >$A2D5  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A2D8  8E 31 B2                   PUSH_imm2              $B231
  $A2DB  8E E3 00                   PUSH_imm2              $00E3
  $A2DE  62                         PUSH_qimm   ; inline operand = 2
  $A2DF  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A2E3  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A2E6  D8 EB A2                   JUMPF_abs              $A2EB
  $A2E9  41                         LOADL_qimm   ; inline operand = 1
  $A2EA  CF                         RETURN
 >$A2EB  AC A0 9D                   CALL_abs               $9DA0 {native}
  $A2EE  CF                         RETURN

; ============================================================
; sub $A2EF   (frame_off=+0, body @ $A2F4)
; ============================================================
  $A2F4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A2F7  79                         ADD_qimm   ; inline operand = 9
  $A2F8  D3                         BYTE_DEREF
  $A2F9  B3                         PUSHL
  $A2FA  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A2FD  78                         ADD_qimm   ; inline operand = 8
  $A2FE  D3                         BYTE_DEREF
  $A2FF  B4                         POPR
  $A300  C1                         CMPNE
  $A301  D8 1E A3                   JUMPF_abs              $A31E
  $A304  61                         PUSH_qimm   ; inline operand = 1
  $A305  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A308  78                         ADD_qimm   ; inline operand = 8
  $A309  D3                         BYTE_DEREF
  $A30A  8B 22                      BYTE_LOADR_imm1        +34
  $A30C  B5                         MULT
  $A30D  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A310  BB                         ADD
  $A311  B3                         PUSHL
  $A312  8E 83 AD                   PUSH_imm2              $AD83
  $A315  8E F5 00                   PUSH_imm2              $00F5
  $A318  62                         PUSH_qimm   ; inline operand = 2
  $A319  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A31D  CF                         RETURN
 >$A31E  40                         LOADL_qimm   ; inline operand = 0
  $A31F  CF                         RETURN

; ============================================================
; sub $A320   (frame_off=-5, body @ $A325)
; ============================================================
  $A325  8E E1 A2                   PUSH_imm2              $A2E1
  $A328  8E E3 00                   PUSH_imm2              $00E3
  $A32B  62                         PUSH_qimm   ; inline operand = 2
  $A32C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A330  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A333  5A                         LOADR_qimm   ; inline operand = 10
  $A334  B5                         MULT
  $A335  8F 14                      BYTE_ADD_imm1          +20
  $A337  B3                         PUSHL
  $A338  8D 64                      BYTE_PUSH_imm1         +100
  $A33A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A33E  B4                         POPR
  $A33F  C6                         UCMPLT
  $A340  D8 47 A3                   JUMPF_abs              $A347
  $A343  41                         LOADL_qimm   ; inline operand = 1
  $A344  D6 48 A3                   JUMP_abs               $A348
 >$A347  40                         LOADL_qimm   ; inline operand = 0
 >$A348  D8 56 A3                   JUMPF_abs              $A356
  $A34B  8E 66 B1                   PUSH_imm2              $B166
  $A34E  8E E2 00                   PUSH_imm2              $00E2
  $A351  62                         PUSH_qimm   ; inline operand = 2
  $A352  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$A356  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A359  72                         ADD_qimm   ; inline operand = 2
  $A35A  B0                         DEREF
  $A35B  B3                         PUSHL
  $A35C  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A360  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A363  62                         PUSH_qimm   ; inline operand = 2
  $A364  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A368  B3                         PUSHL
  $A369  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A36C  51                         LOADR_qimm   ; inline operand = 1
  $A36D  BE                         URSHIFT
  $A36E  B4                         POPR
  $A36F  BB                         ADD
  $A370  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A373  63                         PUSH_qimm   ; inline operand = 3
  $A374  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A378  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A37B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A37E  B3                         PUSHL
  $A37F  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A382  D2                         LSHIFT1
  $A383  B4                         POPR
  $A384  BB                         ADD
  $A385  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A388  D6 E9 A3                   JUMP_abs               $A3E9
 >$A38B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A38E  D8 F5 A3                   JUMPF_abs              $A3F5
  $A391  40                         LOADL_qimm   ; inline operand = 0
  $A392  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A395  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A398  55                         LOADR_qimm   ; inline operand = 5
  $A399  BA                         UMOD
  $A39A  D5 00 00 05 00 B1 A3 AB A3 B9 A3 BF ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$A3AB 1=>$A3B9 2=>$A3BF 3=>$A3CD 4=>$A3D3 default=>$A3B1
 >$A3AB  AC EF A2                   CALL_abs               $A2EF (ai_attack_strategy_province) {bytecode}
 >$A3AE  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A3B1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3B4  D8 D9 A3                   JUMPF_abs              $A3D9
  $A3B7  41                         LOADL_qimm   ; inline operand = 1
  $A3B8  CF                         RETURN
 >$A3B9  AC AE A1                   CALL_abs               $A1AE (ai_consider_neighbors) {bytecode}
  $A3BC  D6 AE A3                   JUMP_abs               $A3AE
 >$A3BF  8E 79 B8                   PUSH_imm2              $B879
 >$A3C2  8E E3 00                   PUSH_imm2              $00E3
  $A3C5  62                         PUSH_qimm   ; inline operand = 2
  $A3C6  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A3CA  D6 AE A3                   JUMP_abs               $A3AE
 >$A3CD  AC 1F A1                   CALL_abs               $A11F (ai_target_rival_neighbor) {bytecode}
  $A3D0  D6 AE A3                   JUMP_abs               $A3AE
 >$A3D3  8E DA B7                   PUSH_imm2              $B7DA
  $A3D6  D6 C2 A3                   JUMP_abs               $A3C2
 >$A3D9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A3DC  D0                         INC
  $A3DD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A3E0  D1                         DEC
  $A3E1  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A3E4  D1                         DEC
  $A3E5  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A3E8  D0                         INC
 >$A3E9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A3EC  B3                         PUSHL
  $A3ED  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A3F0  B4                         POPR
  $A3F1  C6                         UCMPLT
  $A3F2  D7 8B A3                   JUMPT_abs              $A38B
 >$A3F5  40                         LOADL_qimm   ; inline operand = 0
  $A3F6  CF                         RETURN

; ============================================================
; sub $A3F7   (frame_off=-12, body @ $A3FC)
; ============================================================
  $A3FC  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A3FF  72                         ADD_qimm   ; inline operand = 2
  $A400  D6 1E A4                   JUMP_abs               $A41E
 >$A403  0B                         LOADL_quick   ; inline operand = 11
  $A404  7F                         ADD_qimm   ; inline operand = 15
  $A405  D3                         BYTE_DEREF
  $A406  8C FF 00                   LOADR_imm2             $00FF
  $A409  C1                         CMPNE
  $A40A  D8 11 A4                   JUMPF_abs              $A411
  $A40D  41                         LOADL_qimm   ; inline operand = 1
  $A40E  D6 12 A4                   JUMP_abs               $A412
 >$A411  40                         LOADL_qimm   ; inline operand = 0
 >$A412  D7 1D A4                   JUMPT_abs              $A41D
  $A415  0B                         LOADL_quick   ; inline operand = 11
  $A416  A6 2F 78                   LOADR_abs              $782F (active_record)
  $A419  C1                         CMPNE
  $A41A  D7 24 A4                   JUMPT_abs              $A424
 >$A41D  0B                         LOADL_quick   ; inline operand = 11
 >$A41E  B0                         DEREF
  $A41F  2B                         STORE_quick   ; inline operand = 11
  $A420  0B                         LOADL_quick   ; inline operand = 11
  $A421  D7 03 A4                   JUMPT_abs              $A403
 >$A424  0B                         LOADL_quick   ; inline operand = 11
  $A425  D7 2A A4                   JUMPT_abs              $A42A
  $A428  40                         LOADL_qimm   ; inline operand = 0
  $A429  CF                         RETURN
 >$A42A  60                         PUSH_qimm   ; inline operand = 0
  $A42B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A42E  3B                         PUSH_quick   ; inline operand = 11
  $A42F  8E 9A BA                   PUSH_imm2              $BA9A
  $A432  8E F0 00                   PUSH_imm2              $00F0
  $A435  62                         PUSH_qimm   ; inline operand = 2
  $A436  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A43A  40                         LOADL_qimm   ; inline operand = 0
  $A43B  2A                         STORE_quick   ; inline operand = 10
  $A43C  89 29                      BYTE_LOADL_imm1        +41
  $A43E  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A441  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A444  72                         ADD_qimm   ; inline operand = 2
  $A445  D6 9F A4                   JUMP_abs               $A49F
 >$A448  0B                         LOADL_quick   ; inline operand = 11
  $A449  7F                         ADD_qimm   ; inline operand = 15
  $A44A  D3                         BYTE_DEREF
  $A44B  8C FF 00                   LOADR_imm2             $00FF
  $A44E  C1                         CMPNE
  $A44F  D8 56 A4                   JUMPF_abs              $A456
  $A452  41                         LOADL_qimm   ; inline operand = 1
  $A453  D6 57 A4                   JUMP_abs               $A457
 >$A456  40                         LOADL_qimm   ; inline operand = 0
 >$A457  D7 9E A4                   JUMPT_abs              $A49E
  $A45A  0B                         LOADL_quick   ; inline operand = 11
  $A45B  A6 2F 78                   LOADR_abs              $782F (active_record)
  $A45E  C1                         CMPNE
  $A45F  D8 9E A4                   JUMPF_abs              $A49E
  $A462  3B                         PUSH_quick   ; inline operand = 11
  $A463  8E 70 A0                   PUSH_imm2              $A070
  $A466  8E E3 00                   PUSH_imm2              $00E3
  $A469  62                         PUSH_qimm   ; inline operand = 2
  $A46A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A46E  D8 9E A4                   JUMPF_abs              $A49E
  $A471  61                         PUSH_qimm   ; inline operand = 1
  $A472  3B                         PUSH_quick   ; inline operand = 11
  $A473  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $A477  B3                         PUSHL
  $A478  62                         PUSH_qimm   ; inline operand = 2
  $A479  3B                         PUSH_quick   ; inline operand = 11
  $A47A  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $A47E  53                         LOADR_qimm   ; inline operand = 3
  $A47F  BD                         LSHIFT
  $A480  B4                         POPR
  $A481  BB                         ADD
  $A482  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $A485  BB                         ADD
  $A486  D3                         BYTE_DEREF
  $A487  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A48A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A48D  B3                         PUSHL
  $A48E  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A491  B4                         POPR
  $A492  C6                         UCMPLT
  $A493  D8 9E A4                   JUMPF_abs              $A49E
  $A496  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A499  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A49C  0B                         LOADL_quick   ; inline operand = 11
  $A49D  2A                         STORE_quick   ; inline operand = 10
 >$A49E  0B                         LOADL_quick   ; inline operand = 11
 >$A49F  B0                         DEREF
  $A4A0  2B                         STORE_quick   ; inline operand = 11
  $A4A1  0B                         LOADL_quick   ; inline operand = 11
  $A4A2  D7 48 A4                   JUMPT_abs              $A448
  $A4A5  0A                         LOADL_quick   ; inline operand = 10
  $A4A6  D8 83 A5                   JUMPF_abs              $A583
  $A4A9  61                         PUSH_qimm   ; inline operand = 1
  $A4AA  3A                         PUSH_quick   ; inline operand = 10
  $A4AB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A4AE  8E 9A BA                   PUSH_imm2              $BA9A
  $A4B1  8E F0 00                   PUSH_imm2              $00F0
  $A4B4  62                         PUSH_qimm   ; inline operand = 2
  $A4B5  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A4B9  40                         LOADL_qimm   ; inline operand = 0
  $A4BA  2A                         STORE_quick   ; inline operand = 10
  $A4BB  8A FA 00                   LOADL_imm2             $00FA
  $A4BE  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A4C1  61                         PUSH_qimm   ; inline operand = 1
  $A4C2  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A4C5  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $A4C9  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $A4CC  62                         PUSH_qimm   ; inline operand = 2
  $A4CD  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A4D0  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $A4D4  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $A4D7  40                         LOADL_qimm   ; inline operand = 0
  $A4D8  D6 78 A5                   JUMP_abs               $A578
 >$A4DB  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $A4DE  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A4E1  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $A4E4  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $A4E7  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A4EA  B3                         PUSHL
  $A4EB  DE F6 FF                   LEAL_far               $FFF6
  $A4EE  B3                         PUSHL
  $A4EF  DE F7 FF                   LEAL_far               $FFF7
  $A4F2  B3                         PUSHL
  $A4F3  8E 57 A8                   PUSH_imm2              $A857
  $A4F6  8E E0 00                   PUSH_imm2              $00E0
  $A4F9  62                         PUSH_qimm   ; inline operand = 2
  $A4FA  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A4FE  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A501  8C FF 00                   LOADR_imm2             $00FF
  $A504  C1                         CMPNE
  $A505  D8 74 A5                   JUMPF_abs              $A574
  $A508  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A50B  B3                         PUSHL
  $A50C  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A510  2B                         STORE_quick   ; inline operand = 11
  $A511  3B                         PUSH_quick   ; inline operand = 11
  $A512  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A516  D7 1D A5                   JUMPT_abs              $A51D
  $A519  41                         LOADL_qimm   ; inline operand = 1
  $A51A  D6 1E A5                   JUMP_abs               $A51E
 >$A51D  40                         LOADL_qimm   ; inline operand = 0
 >$A51E  D7 4D A5                   JUMPT_abs              $A54D
  $A521  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A524  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A528  B3                         PUSHL
  $A529  3B                         PUSH_quick   ; inline operand = 11
  $A52A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A52E  B4                         POPR
  $A52F  C0                         CMPEQ
  $A530  D8 37 A5                   JUMPF_abs              $A537
  $A533  41                         LOADL_qimm   ; inline operand = 1
  $A534  D6 38 A5                   JUMP_abs               $A538
 >$A537  40                         LOADL_qimm   ; inline operand = 0
 >$A538  D8 74 A5                   JUMPF_abs              $A574
  $A53B  0B                         LOADL_quick   ; inline operand = 11
  $A53C  7F                         ADD_qimm   ; inline operand = 15
  $A53D  D3                         BYTE_DEREF
  $A53E  8C FF 00                   LOADR_imm2             $00FF
  $A541  C1                         CMPNE
  $A542  D8 49 A5                   JUMPF_abs              $A549
  $A545  41                         LOADL_qimm   ; inline operand = 1
  $A546  D6 4A A5                   JUMP_abs               $A54A
 >$A549  40                         LOADL_qimm   ; inline operand = 0
 >$A54A  D7 74 A5                   JUMPT_abs              $A574
 >$A54D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A550  B3                         PUSHL
  $A551  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $A554  53                         LOADR_qimm   ; inline operand = 3
  $A555  BD                         LSHIFT
  $A556  B4                         POPR
  $A557  BB                         ADD
  $A558  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $A55B  BB                         ADD
  $A55C  D3                         BYTE_DEREF
  $A55D  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A560  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A563  B3                         PUSHL
  $A564  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A567  B4                         POPR
  $A568  C6                         UCMPLT
  $A569  D8 74 A5                   JUMPF_abs              $A574
  $A56C  0B                         LOADL_quick   ; inline operand = 11
  $A56D  2A                         STORE_quick   ; inline operand = 10
  $A56E  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A571  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$A574  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A577  D0                         INC
 >$A578  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A57B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A57E  56                         LOADR_qimm   ; inline operand = 6
  $A57F  C6                         UCMPLT
  $A580  D7 DB A4                   JUMPT_abs              $A4DB
 >$A583  0A                         LOADL_quick   ; inline operand = 10
  $A584  CF                         RETURN

; ============================================================
; sub $A585   (frame_off=-4, body @ $A58A)
; ============================================================
  $A58A  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A58D  8E 09 A9                   PUSH_imm2              $A909
  $A590  8E E0 00                   PUSH_imm2              $00E0
  $A593  62                         PUSH_qimm   ; inline operand = 2
  $A594  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A598  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A59B  D6 F8 A5                   JUMP_abs               $A5F8
 >$A59E  3A                         PUSH_quick   ; inline operand = 10
  $A59F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A5A3  D7 AA A5                   JUMPT_abs              $A5AA
  $A5A6  41                         LOADL_qimm   ; inline operand = 1
  $A5A7  D6 AB A5                   JUMP_abs               $A5AB
 >$A5AA  40                         LOADL_qimm   ; inline operand = 0
 >$A5AB  D8 B0 A5                   JUMPF_abs              $A5B0
  $A5AE  0A                         LOADL_quick   ; inline operand = 10
  $A5AF  CF                         RETURN
 >$A5B0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A5B3  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A5B7  B3                         PUSHL
  $A5B8  3A                         PUSH_quick   ; inline operand = 10
  $A5B9  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A5BD  B4                         POPR
  $A5BE  C0                         CMPEQ
  $A5BF  D8 C6 A5                   JUMPF_abs              $A5C6
  $A5C2  41                         LOADL_qimm   ; inline operand = 1
  $A5C3  D6 C7 A5                   JUMP_abs               $A5C7
 >$A5C6  40                         LOADL_qimm   ; inline operand = 0
 >$A5C7  D8 F6 A5                   JUMPF_abs              $A5F6
  $A5CA  0A                         LOADL_quick   ; inline operand = 10
  $A5CB  7F                         ADD_qimm   ; inline operand = 15
  $A5CC  D3                         BYTE_DEREF
  $A5CD  8C FF 00                   LOADR_imm2             $00FF
  $A5D0  C1                         CMPNE
  $A5D1  D8 D8 A5                   JUMPF_abs              $A5D8
  $A5D4  41                         LOADL_qimm   ; inline operand = 1
  $A5D5  D6 D9 A5                   JUMP_abs               $A5D9
 >$A5D8  40                         LOADL_qimm   ; inline operand = 0
 >$A5D9  D7 F6 A5                   JUMPT_abs              $A5F6
  $A5DC  0A                         LOADL_quick   ; inline operand = 10
  $A5DD  72                         ADD_qimm   ; inline operand = 2
  $A5DE  B0                         DEREF
  $A5DF  B3                         PUSHL
  $A5E0  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A5E4  D8 F6 A5                   JUMPF_abs              $A5F6
  $A5E7  0A                         LOADL_quick   ; inline operand = 10
  $A5E8  72                         ADD_qimm   ; inline operand = 2
  $A5E9  B0                         DEREF
  $A5EA  B3                         PUSHL
  $A5EB  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A5EF  55                         LOADR_qimm   ; inline operand = 5
  $A5F0  C6                         UCMPLT
  $A5F1  D8 F6 A5                   JUMPF_abs              $A5F6
  $A5F4  0A                         LOADL_quick   ; inline operand = 10
  $A5F5  CF                         RETURN
 >$A5F6  0B                         LOADL_quick   ; inline operand = 11
  $A5F7  72                         ADD_qimm   ; inline operand = 2
 >$A5F8  2B                         STORE_quick   ; inline operand = 11
  $A5F9  0B                         LOADL_quick   ; inline operand = 11
  $A5FA  B0                         DEREF
  $A5FB  2A                         STORE_quick   ; inline operand = 10
  $A5FC  D7 9E A5                   JUMPT_abs              $A59E
  $A5FF  40                         LOADL_qimm   ; inline operand = 0
  $A600  CF                         RETURN

; ============================================================
; sub $A601   (frame_off=-10, body @ $A606)
; ============================================================
  $A606  8E 03 A0                   PUSH_imm2              $A003 (ai_act_through_officer)
  $A609  8E E3 00                   PUSH_imm2              $00E3
  $A60C  62                         PUSH_qimm   ; inline operand = 2
  $A60D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A611  D7 16 A6                   JUMPT_abs              $A616
  $A614  40                         LOADL_qimm   ; inline operand = 0
  $A615  CF                         RETURN
 >$A616  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A619  8E 70 A0                   PUSH_imm2              $A070
  $A61C  8E E3 00                   PUSH_imm2              $00E3
  $A61F  62                         PUSH_qimm   ; inline operand = 2
  $A620  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A624  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $A627  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A62A  72                         ADD_qimm   ; inline operand = 2
  $A62B  B0                         DEREF
  $A62C  B3                         PUSHL
  $A62D  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A631  D8 3E A6                   JUMPF_abs              $A63E
  $A634  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $A637  D7 3E A6                   JUMPT_abs              $A63E
  $A63A  41                         LOADL_qimm   ; inline operand = 1
  $A63B  D6 3F A6                   JUMP_abs               $A63F
 >$A63E  49                         LOADL_qimm   ; inline operand = 9
 >$A63F  B3                         PUSHL
  $A640  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A643  8E 75 BB                   PUSH_imm2              $BB75
  $A646  8E E0 00                   PUSH_imm2              $00E0
  $A649  62                         PUSH_qimm   ; inline operand = 2
  $A64A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A64E  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A651  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $A654  D7 5B A6                   JUMPT_abs              $A65B
  $A657  40                         LOADL_qimm   ; inline operand = 0
  $A658  D6 5C A6                   JUMP_abs               $A65C
 >$A65B  43                         LOADL_qimm   ; inline operand = 3
 >$A65C  B3                         PUSHL
  $A65D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A660  72                         ADD_qimm   ; inline operand = 2
  $A661  B0                         DEREF
  $A662  B3                         PUSHL
  $A663  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A667  D8 6E A6                   JUMPF_abs              $A66E
  $A66A  47                         LOADL_qimm   ; inline operand = 7
  $A66B  D6 6F A6                   JUMP_abs               $A66F
 >$A66E  42                         LOADL_qimm   ; inline operand = 2
 >$A66F  B4                         POPR
  $A670  BB                         ADD
  $A671  B3                         PUSHL
  $A672  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A675  B4                         POPR
  $A676  C6                         UCMPLT
  $A677  D8 7C A6                   JUMPF_abs              $A67C
  $A67A  40                         LOADL_qimm   ; inline operand = 0
  $A67B  CF                         RETURN
 >$A67C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A67F  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A683  2A                         STORE_quick   ; inline operand = 10
  $A684  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A687  7A                         ADD_qimm   ; inline operand = 10
  $A688  B0                         DEREF
  $A689  51                         LOADR_qimm   ; inline operand = 1
  $A68A  BE                         URSHIFT
  $A68B  1A                         LOADR_quick   ; inline operand = 10
  $A68C  C6                         UCMPLT
  $A68D  D8 92 A6                   JUMPF_abs              $A692
  $A690  40                         LOADL_qimm   ; inline operand = 0
  $A691  CF                         RETURN
 >$A692  8D 64                      BYTE_PUSH_imm1         +100
  $A694  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A698  8B 46                      BYTE_LOADR_imm1        +70
  $A69A  C6                         UCMPLT
  $A69B  D8 A2 A6                   JUMPF_abs              $A6A2
  $A69E  41                         LOADL_qimm   ; inline operand = 1
  $A69F  D6 A3 A6                   JUMP_abs               $A6A3
 >$A6A2  40                         LOADL_qimm   ; inline operand = 0
 >$A6A3  D8 AC A6                   JUMPF_abs              $A6AC
  $A6A6  AC 85 A5                   CALL_abs               $A585 (ai_find_overstaffed_province) {bytecode}
  $A6A9  D6 AF A6                   JUMP_abs               $A6AF
 >$A6AC  AC F7 A3                   CALL_abs               $A3F7 (ai_pick_attack_route) {bytecode}
 >$A6AF  2B                         STORE_quick   ; inline operand = 11
  $A6B0  0B                         LOADL_quick   ; inline operand = 11
  $A6B1  D8 C5 A6                   JUMPF_abs              $A6C5
  $A6B4  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A6B7  B3                         PUSHL
  $A6B8  0B                         LOADL_quick   ; inline operand = 11
  $A6B9  72                         ADD_qimm   ; inline operand = 2
  $A6BA  B0                         DEREF
  $A6BB  B3                         PUSHL
  $A6BC  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A6C0  B4                         POPR
  $A6C1  C9                         UCMPGE
  $A6C2  D8 C7 A6                   JUMPF_abs              $A6C7
 >$A6C5  40                         LOADL_qimm   ; inline operand = 0
  $A6C6  CF                         RETURN
 >$A6C7  8E CC AE                   PUSH_imm2              $AECC
  $A6CA  8E E0 00                   PUSH_imm2              $00E0
  $A6CD  62                         PUSH_qimm   ; inline operand = 2
  $A6CE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A6D2  40                         LOADL_qimm   ; inline operand = 0
  $A6D3  29                         STORE_quick   ; inline operand = 9
  $A6D4  40                         LOADL_qimm   ; inline operand = 0
  $A6D5  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A6D8  40                         LOADL_qimm   ; inline operand = 0
  $A6D9  D6 11 A7                   JUMP_abs               $A711
 >$A6DC  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A6DF  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A6E2  BB                         ADD
  $A6E3  B3                         PUSHL
  $A6E4  41                         LOADL_qimm   ; inline operand = 1
  $A6E5  D4                         BYTE_POPSTORE
  $A6E6  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A6E9  D0                         INC
  $A6EA  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A6ED  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A6F0  D2                         LSHIFT1
  $A6F1  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A6F4  BB                         ADD
  $A6F5  B0                         DEREF
  $A6F6  7C                         ADD_qimm   ; inline operand = 12
  $A6F7  B0                         DEREF
  $A6F8  CD                         SWAP
  $A6F9  09                         LOADL_quick   ; inline operand = 9
  $A6FA  BB                         ADD
  $A6FB  29                         STORE_quick   ; inline operand = 9
  $A6FC  0A                         LOADL_quick   ; inline operand = 10
  $A6FD  53                         LOADR_qimm   ; inline operand = 3
  $A6FE  B8                         UDIV
  $A6FF  B3                         PUSHL
  $A700  09                         LOADL_quick   ; inline operand = 9
  $A701  B4                         POPR
  $A702  C8                         UCMPGT
  $A703  D7 20 A7                   JUMPT_abs              $A720
  $A706  62                         PUSH_qimm   ; inline operand = 2
  $A707  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A70B  D0                         INC
  $A70C  CD                         SWAP
  $A70D  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A710  BB                         ADD
 >$A711  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A714  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A717  B3                         PUSHL
  $A718  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A71B  B4                         POPR
  $A71C  C6                         UCMPLT
  $A71D  D7 DC A6                   JUMPT_abs              $A6DC
 >$A720  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A723  D8 49 A7                   JUMPF_abs              $A749
  $A726  3B                         PUSH_quick   ; inline operand = 11
  $A727  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A72B  D7 32 A7                   JUMPT_abs              $A732
  $A72E  41                         LOADL_qimm   ; inline operand = 1
  $A72F  D6 33 A7                   JUMP_abs               $A733
 >$A732  40                         LOADL_qimm   ; inline operand = 0
 >$A733  D8 4B A7                   JUMPF_abs              $A74B
  $A736  3B                         PUSH_quick   ; inline operand = 11
  $A737  8E 30 A0                   PUSH_imm2              $A030
  $A73A  8E E3 00                   PUSH_imm2              $00E3
  $A73D  62                         PUSH_qimm   ; inline operand = 2
  $A73E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A742  51                         LOADR_qimm   ; inline operand = 1
  $A743  BE                         URSHIFT
  $A744  19                         LOADR_quick   ; inline operand = 9
  $A745  C8                         UCMPGT
  $A746  D8 4B A7                   JUMPF_abs              $A74B
 >$A749  40                         LOADL_qimm   ; inline operand = 0
  $A74A  CF                         RETURN
 >$A74B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A74E  78                         ADD_qimm   ; inline operand = 8
  $A74F  B0                         DEREF
  $A750  53                         LOADR_qimm   ; inline operand = 3
  $A751  B8                         UDIV
  $A752  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A755  0A                         LOADL_quick   ; inline operand = 10
  $A756  D0                         INC
  $A757  B3                         PUSHL
  $A758  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A75B  7A                         ADD_qimm   ; inline operand = 10
  $A75C  B0                         DEREF
  $A75D  19                         LOADR_quick   ; inline operand = 9
  $A75E  B5                         MULT
  $A75F  B4                         POPR
  $A760  B8                         UDIV
  $A761  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A764  89 30                      BYTE_LOADL_imm1        +48
  $A766  A8 EF 7B                   STORE_abs              $7BEF (march_step_count)
  $A769  40                         LOADL_qimm   ; inline operand = 0
  $A76A  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $A76D  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A770  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A774  D8 7F A7                   JUMPF_abs              $A77F
  $A777  3B                         PUSH_quick   ; inline operand = 11
  $A778  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A77B  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
 >$A77F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A782  B3                         PUSHL
  $A783  3B                         PUSH_quick   ; inline operand = 11
  $A784  8E D2 B5                   PUSH_imm2              $B5D2
  $A787  8E E2 00                   PUSH_imm2              $00E2
  $A78A  62                         PUSH_qimm   ; inline operand = 2
  $A78B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A78F  AC 14 9E                   CALL_abs               $9E14 {native}
  $A792  CF                         RETURN

; ============================================================
; sub $A793   (frame_off=-12, body @ $A798)
; ============================================================
  $A798  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A79B  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $A79F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A7A2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A7A5  D8 B7 A7                   JUMPF_abs              $A7B7
  $A7A8  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A7AB  8F 10                      BYTE_ADD_imm1          +16
  $A7AD  D3                         BYTE_DEREF
  $A7AE  53                         LOADR_qimm   ; inline operand = 3
  $A7AF  DA                         AND
  $A7B0  52                         LOADR_qimm   ; inline operand = 2
  $A7B1  C1                         CMPNE
  $A7B2  D8 B7 A7                   JUMPF_abs              $A7B7
  $A7B5  40                         LOADL_qimm   ; inline operand = 0
  $A7B6  CF                         RETURN
 >$A7B7  8A C8 00                   LOADL_imm2             $00C8
  $A7BA  26                         STORE_quick   ; inline operand = 6
  $A7BB  40                         LOADL_qimm   ; inline operand = 0
  $A7BC  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A7BF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A7C2  8E 09 A9                   PUSH_imm2              $A909
  $A7C5  8E E0 00                   PUSH_imm2              $00E0
  $A7C8  62                         PUSH_qimm   ; inline operand = 2
  $A7C9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A7CD  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A7D0  D6 0D A8                   JUMP_abs               $A80D
 >$A7D3  39                         PUSH_quick   ; inline operand = 9
  $A7D4  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $A7D8  D8 0B A8                   JUMPF_abs              $A80B
  $A7DB  39                         PUSH_quick   ; inline operand = 9
  $A7DC  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A7E0  51                         LOADR_qimm   ; inline operand = 1
  $A7E1  BE                         URSHIFT
  $A7E2  B3                         PUSHL
  $A7E3  09                         LOADL_quick   ; inline operand = 9
  $A7E4  7A                         ADD_qimm   ; inline operand = 10
  $A7E5  B0                         DEREF
  $A7E6  B4                         POPR
  $A7E7  C6                         UCMPLT
  $A7E8  D8 F2 A7                   JUMPF_abs              $A7F2
  $A7EB  09                         LOADL_quick   ; inline operand = 9
  $A7EC  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A7EF  D6 14 A8                   JUMP_abs               $A814
 >$A7F2  39                         PUSH_quick   ; inline operand = 9
  $A7F3  8E 22 BC                   PUSH_imm2              $BC22
  $A7F6  8E E3 00                   PUSH_imm2              $00E3
  $A7F9  62                         PUSH_qimm   ; inline operand = 2
  $A7FA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A7FE  27                         STORE_quick   ; inline operand = 7
  $A7FF  07                         LOADL_quick   ; inline operand = 7
  $A800  16                         LOADR_quick   ; inline operand = 6
  $A801  C6                         UCMPLT
  $A802  D8 0B A8                   JUMPF_abs              $A80B
  $A805  07                         LOADL_quick   ; inline operand = 7
  $A806  26                         STORE_quick   ; inline operand = 6
  $A807  09                         LOADL_quick   ; inline operand = 9
  $A808  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
 >$A80B  0A                         LOADL_quick   ; inline operand = 10
  $A80C  72                         ADD_qimm   ; inline operand = 2
 >$A80D  2A                         STORE_quick   ; inline operand = 10
  $A80E  0A                         LOADL_quick   ; inline operand = 10
  $A80F  B0                         DEREF
  $A810  29                         STORE_quick   ; inline operand = 9
  $A811  D7 D3 A7                   JUMPT_abs              $A7D3
 >$A814  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A817  D8 83 A8                   JUMPF_abs              $A883
  $A81A  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A81D  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A821  28                         STORE_quick   ; inline operand = 8
  $A822  38                         PUSH_quick   ; inline operand = 8
  $A823  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A827  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $A82A  BB                         ADD
  $A82B  7E                         ADD_qimm   ; inline operand = 14
  $A82C  D3                         BYTE_DEREF
  $A82D  B3                         PUSHL
  $A82E  89 64                      BYTE_LOADL_imm1        +100
  $A830  B4                         POPR
  $A831  BC                         SUB
  $A832  51                         LOADR_qimm   ; inline operand = 1
  $A833  BE                         URSHIFT
  $A834  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A837  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A83A  38                         PUSH_quick   ; inline operand = 8
  $A83B  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A83F  D7 4D A8                   JUMPT_abs              $A84D
  $A842  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A845  38                         PUSH_quick   ; inline operand = 8
  $A846  E9 2A 8E 04                CALL_abs_imm1          $8E2A (are_officers_bonded) {native}, $04
  $A84A  D8 68 A8                   JUMPF_abs              $A868
 >$A84D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A850  D8 55 A8                   JUMPF_abs              $A855
  $A853  40                         LOADL_qimm   ; inline operand = 0
  $A854  CF                         RETURN
 >$A855  61                         PUSH_qimm   ; inline operand = 1
  $A856  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $A859  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A85D  55                         LOADR_qimm   ; inline operand = 5
  $A85E  B8                         UDIV
  $A85F  75                         ADD_qimm   ; inline operand = 5
  $A860  CD                         SWAP
  $A861  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A864  BB                         ADD
  $A865  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A868  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A86B  B3                         PUSHL
  $A86C  8D 64                      BYTE_PUSH_imm1         +100
  $A86E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A872  B4                         POPR
  $A873  C6                         UCMPLT
  $A874  D8 7B A8                   JUMPF_abs              $A87B
  $A877  41                         LOADL_qimm   ; inline operand = 1
  $A878  D6 7C A8                   JUMP_abs               $A87C
 >$A87B  40                         LOADL_qimm   ; inline operand = 0
 >$A87C  D8 83 A8                   JUMPF_abs              $A883
  $A87F  40                         LOADL_qimm   ; inline operand = 0
  $A880  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
 >$A883  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A886  50                         LOADR_qimm   ; inline operand = 0
  $A887  C1                         CMPNE
  $A888  CF                         RETURN

; ============================================================
; sub $A889   (frame_off=-12, body @ $A88E)
; ============================================================
  $A88E  8E CC AE                   PUSH_imm2              $AECC
  $A891  8E E0 00                   PUSH_imm2              $00E0
  $A894  62                         PUSH_qimm   ; inline operand = 2
  $A895  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A899  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A89C  72                         ADD_qimm   ; inline operand = 2
  $A89D  B0                         DEREF
  $A89E  B3                         PUSHL
  $A89F  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A8A3  A9 6A 7D                   BYTE_STORE_abs         $7D6A
  $A8A6  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A8A9  D7 C0 A8                   JUMPT_abs              $A8C0
  $A8AC  8D 64                      BYTE_PUSH_imm1         +100
  $A8AE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A8B2  8B 50                      BYTE_LOADR_imm1        +80
  $A8B4  C6                         UCMPLT
  $A8B5  D8 BC A8                   JUMPF_abs              $A8BC
  $A8B8  41                         LOADL_qimm   ; inline operand = 1
  $A8B9  D6 BD A8                   JUMP_abs               $A8BD
 >$A8BC  40                         LOADL_qimm   ; inline operand = 0
 >$A8BD  D8 C4 A8                   JUMPF_abs              $A8C4
 >$A8C0  49                         LOADL_qimm   ; inline operand = 9
  $A8C1  D6 C5 A8                   JUMP_abs               $A8C5
 >$A8C4  41                         LOADL_qimm   ; inline operand = 1
 >$A8C5  B3                         PUSHL
  $A8C6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A8C9  8E 75 BB                   PUSH_imm2              $BB75
  $A8CC  8E E0 00                   PUSH_imm2              $00E0
  $A8CF  62                         PUSH_qimm   ; inline operand = 2
  $A8D0  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A8D4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A8D7  40                         LOADL_qimm   ; inline operand = 0
  $A8D8  A8 6C 7D                   STORE_abs              $7D6C (transfer_troops)
  $A8DB  40                         LOADL_qimm   ; inline operand = 0
  $A8DC  A9 69 7D                   BYTE_STORE_abs         $7D69 (transfer_officer_count)
  $A8DF  8A 52 7D                   LOADL_imm2             $7D52 (march_group)
  $A8E2  29                         STORE_quick   ; inline operand = 9
  $A8E3  63                         PUSH_qimm   ; inline operand = 3
  $A8E4  62                         PUSH_qimm   ; inline operand = 2
  $A8E5  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A8E8  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A8EC  B3                         PUSHL
  $A8ED  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $A8F1  27                         STORE_quick   ; inline operand = 7
  $A8F2  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A8F5  D8 FE A8                   JUMPF_abs              $A8FE
  $A8F8  07                         LOADL_quick   ; inline operand = 7
  $A8F9  53                         LOADR_qimm   ; inline operand = 3
  $A8FA  B8                         UDIV
  $A8FB  D6 05 A9                   JUMP_abs               $A905
 >$A8FE  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A901  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
 >$A905  28                         STORE_quick   ; inline operand = 8
  $A906  40                         LOADL_qimm   ; inline operand = 0
  $A907  D6 80 A9                   JUMP_abs               $A980
 >$A90A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A90D  D2                         LSHIFT1
  $A90E  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $A911  BB                         ADD
  $A912  B0                         DEREF
  $A913  2A                         STORE_quick   ; inline operand = 10
  $A914  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A917  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $A91A  BB                         ADD
  $A91B  B3                         PUSHL
  $A91C  41                         LOADL_qimm   ; inline operand = 1
  $A91D  D4                         BYTE_POPSTORE
  $A91E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A921  72                         ADD_qimm   ; inline operand = 2
  $A922  B0                         DEREF
  $A923  1A                         LOADR_quick   ; inline operand = 10
  $A924  C0                         CMPEQ
  $A925  D8 2D A9                   JUMPF_abs              $A92D
  $A928  89 50                      BYTE_LOADL_imm1        +80
  $A92A  D6 2E A9                   JUMP_abs               $A92E
 >$A92D  4F                         LOADL_qimm   ; inline operand = 15
 >$A92E  B3                         PUSHL
  $A92F  0A                         LOADL_quick   ; inline operand = 10
  $A930  7C                         ADD_qimm   ; inline operand = 12
  $A931  B0                         DEREF
  $A932  B4                         POPR
  $A933  C6                         UCMPLT
  $A934  D7 7C A9                   JUMPT_abs              $A97C
  $A937  3A                         PUSH_quick   ; inline operand = 10
  $A938  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $A93C  D8 7C A9                   JUMPF_abs              $A97C
  $A93F  3A                         PUSH_quick   ; inline operand = 10
  $A940  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A944  D7 50 A9                   JUMPT_abs              $A950
  $A947  0A                         LOADL_quick   ; inline operand = 10
  $A948  78                         ADD_qimm   ; inline operand = 8
  $A949  D3                         BYTE_DEREF
  $A94A  8B 4B                      BYTE_LOADR_imm1        +75
  $A94C  C6                         UCMPLT
  $A94D  D7 7C A9                   JUMPT_abs              $A97C
 >$A950  09                         LOADL_quick   ; inline operand = 9
  $A951  72                         ADD_qimm   ; inline operand = 2
  $A952  29                         STORE_quick   ; inline operand = 9
  $A953  8F FE                      BYTE_ADD_imm1          -2
  $A955  B3                         PUSHL
  $A956  0A                         LOADL_quick   ; inline operand = 10
  $A957  B1                         POPSTORE
  $A958  0A                         LOADL_quick   ; inline operand = 10
  $A959  7C                         ADD_qimm   ; inline operand = 12
  $A95A  B0                         DEREF
  $A95B  CD                         SWAP
  $A95C  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $A95F  BB                         ADD
  $A960  A8 6C 7D                   STORE_abs              $7D6C (transfer_troops)
  $A963  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A966  D0                         INC
  $A967  A9 69 7D                   BYTE_STORE_abs         $7D69 (transfer_officer_count)
  $A96A  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $A96D  17                         LOADR_quick   ; inline operand = 7
  $A96E  C8                         UCMPGT
  $A96F  D7 9B A9                   JUMPT_abs              $A99B
  $A972  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $A975  53                         LOADR_qimm   ; inline operand = 3
  $A976  B8                         UDIV
  $A977  18                         LOADR_quick   ; inline operand = 8
  $A978  C8                         UCMPGT
  $A979  D7 9B A9                   JUMPT_abs              $A99B
 >$A97C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A97F  D0                         INC
 >$A980  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A983  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A986  B3                         PUSHL
  $A987  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A98A  B4                         POPR
  $A98B  C6                         UCMPLT
  $A98C  D8 9B A9                   JUMPF_abs              $A99B
  $A98F  A0 0B 00                   BYTE_LOADL_far         $000B
  $A992  B3                         PUSHL
  $A993  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A996  B4                         POPR
  $A997  C6                         UCMPLT
  $A998  D7 0A A9                   JUMPT_abs              $A90A
 >$A99B  39                         PUSH_quick   ; inline operand = 9
  $A99C  40                         LOADL_qimm   ; inline operand = 0
  $A99D  B1                         POPSTORE
  $A99E  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A9A1  50                         LOADR_qimm   ; inline operand = 0
  $A9A2  C8                         UCMPGT
  $A9A3  CF                         RETURN

; ============================================================
; sub $A9A4   (frame_off=+0, body @ $A9A9)
; ============================================================
  $A9A9  0E                         LOADL_quick   ; inline operand = 14
  $A9AA  8F 10                      BYTE_ADD_imm1          +16
  $A9AC  D3                         BYTE_DEREF
  $A9AD  B3                         PUSHL
  $A9AE  3E                         PUSH_quick   ; inline operand = 14
  $A9AF  E9 71 C3 02                CALL_abs_imm1          $C371 (calc_loyalty_pct_div) {bytecode}, $02
  $A9B3  B4                         POPR
  $A9B4  BB                         ADD
  $A9B5  5A                         LOADR_qimm   ; inline operand = 10
  $A9B6  B8                         UDIV
  $A9B7  1D                         LOADR_quick   ; inline operand = 13
  $A9B8  BB                         ADD
  $A9B9  B3                         PUSHL
  $A9BA  3C                         PUSH_quick   ; inline operand = 12
  $A9BB  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $A9BF  CF                         RETURN

; ============================================================
; sub $A9C0   (frame_off=-7, body @ $A9C5)
; ============================================================
  $A9C5  40                         LOADL_qimm   ; inline operand = 0
  $A9C6  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A9C9  AC 3A 8F                   CALL_abs               $8F3A (clear_stale_target) {native}
  $A9CC  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A9CF  D7 B1 AA                   JUMPT_abs              $AAB1
  $A9D2  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A9D5  72                         ADD_qimm   ; inline operand = 2
  $A9D6  B0                         DEREF
  $A9D7  B3                         PUSHL
  $A9D8  8D 55                      BYTE_PUSH_imm1         +85
  $A9DA  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A9DD  8E 22 BC                   PUSH_imm2              $BC22
  $A9E0  8E E3 00                   PUSH_imm2              $00E3
  $A9E3  62                         PUSH_qimm   ; inline operand = 2
  $A9E4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A9E8  B3                         PUSHL
  $A9E9  8E C2 01                   PUSH_imm2              $01C2
  $A9EC  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A9F0  B3                         PUSHL
  $A9F1  E9 A4 A9 06                CALL_abs_imm1          $A9A4 (scale_by_loyalty) {bytecode}, $06
  $A9F5  2B                         STORE_quick   ; inline operand = 11
  $A9F6  AA 52 7D                   PUSH_abs               $7D52 (march_group)
  $A9F9  8D 32                      BYTE_PUSH_imm1         +50
  $A9FB  AA 6C 7D                   PUSH_abs               $7D6C (transfer_troops)
  $A9FE  E9 A4 A9 06                CALL_abs_imm1          $A9A4 (scale_by_loyalty) {bytecode}, $06
  $AA02  2A                         STORE_quick   ; inline operand = 10
  $AA03  AA 52 7D                   PUSH_abs               $7D52 (march_group)
  $AA06  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AA0A  D8 15 AA                   JUMPF_abs              $AA15
  $AA0D  8D 46                      BYTE_PUSH_imm1         +70
  $AA0F  3A                         PUSH_quick   ; inline operand = 10
  $AA10  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $AA14  2A                         STORE_quick   ; inline operand = 10
 >$AA15  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AA18  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $AA1C  29                         STORE_quick   ; inline operand = 9
  $AA1D  09                         LOADL_quick   ; inline operand = 9
  $AA1E  8C F4 01                   LOADR_imm2             $01F4
  $AA21  C8                         UCMPGT
  $AA22  D8 2F AA                   JUMPF_abs              $AA2F
  $AA25  09                         LOADL_quick   ; inline operand = 9
  $AA26  90 0C FE                   ADD_imm2               $FE0C
  $AA29  51                         LOADR_qimm   ; inline operand = 1
  $AA2A  BE                         URSHIFT
  $AA2B  CD                         SWAP
  $AA2C  0A                         LOADL_quick   ; inline operand = 10
  $AA2D  BB                         ADD
  $AA2E  2A                         STORE_quick   ; inline operand = 10
 >$AA2F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AA32  8F 1E                      BYTE_ADD_imm1          +30
  $AA34  D3                         BYTE_DEREF
  $AA35  8C FF 00                   LOADR_imm2             $00FF
  $AA38  C1                         CMPNE
  $AA39  D8 76 AA                   JUMPF_abs              $AA76
  $AA3C  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AA3F  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AA43  B3                         PUSHL
  $AA44  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AA47  8F 1F                      BYTE_ADD_imm1          +31
  $AA49  D3                         BYTE_DEREF
  $AA4A  B4                         POPR
  $AA4B  C0                         CMPEQ
  $AA4C  D8 76 AA                   JUMPF_abs              $AA76
  $AA4F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AA52  77                         ADD_qimm   ; inline operand = 7
  $AA53  D3                         BYTE_DEREF
  $AA54  58                         LOADR_qimm   ; inline operand = 8
  $AA55  DA                         AND
  $AA56  D7 6D AA                   JUMPT_abs              $AA6D
  $AA59  8D 64                      BYTE_PUSH_imm1         +100
  $AA5B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AA5F  8B 46                      BYTE_LOADR_imm1        +70
  $AA61  C6                         UCMPLT
  $AA62  D8 69 AA                   JUMPF_abs              $AA69
  $AA65  41                         LOADL_qimm   ; inline operand = 1
  $AA66  D6 6A AA                   JUMP_abs               $AA6A
 >$AA69  40                         LOADL_qimm   ; inline operand = 0
 >$AA6A  D8 76 AA                   JUMPF_abs              $AA76
 >$AA6D  41                         LOADL_qimm   ; inline operand = 1
  $AA6E  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AA71  42                         LOADL_qimm   ; inline operand = 2
  $AA72  CD                         SWAP
  $AA73  0A                         LOADL_quick   ; inline operand = 10
  $AA74  B5                         MULT
  $AA75  2A                         STORE_quick   ; inline operand = 10
 >$AA76  0B                         LOADL_quick   ; inline operand = 11
  $AA77  1A                         LOADR_quick   ; inline operand = 10
  $AA78  C8                         UCMPGT
  $AA79  D8 B1 AA                   JUMPF_abs              $AAB1
  $AA7C  0B                         LOADL_quick   ; inline operand = 11
  $AA7D  51                         LOADR_qimm   ; inline operand = 1
  $AA7E  BE                         URSHIFT
  $AA7F  B3                         PUSHL
  $AA80  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AA83  7A                         ADD_qimm   ; inline operand = 10
  $AA84  B0                         DEREF
  $AA85  B4                         POPR
  $AA86  C8                         UCMPGT
  $AA87  D8 B1 AA                   JUMPF_abs              $AAB1
  $AA8A  0B                         LOADL_quick   ; inline operand = 11
  $AA8B  53                         LOADR_qimm   ; inline operand = 3
  $AA8C  B8                         UDIV
  $AA8D  1A                         LOADR_quick   ; inline operand = 10
  $AA8E  C6                         UCMPLT
  $AA8F  D8 AF AA                   JUMPF_abs              $AAAF
  $AA92  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AA95  72                         ADD_qimm   ; inline operand = 2
  $AA96  B0                         DEREF
  $AA97  B3                         PUSHL
  $AA98  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AA9C  52                         LOADR_qimm   ; inline operand = 2
  $AA9D  C8                         UCMPGT
  $AA9E  D8 AF AA                   JUMPF_abs              $AAAF
  $AAA1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AAA4  8F 13                      BYTE_ADD_imm1          +19
  $AAA6  B3                         PUSHL
  $AAA7  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AAAA  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AAAE  D4                         BYTE_POPSTORE
 >$AAAF  40                         LOADL_qimm   ; inline operand = 0
  $AAB0  CF                         RETURN
 >$AAB1  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $AAB4  D2                         LSHIFT1
  $AAB5  D2                         LSHIFT1
  $AAB6  B3                         PUSHL
  $AAB7  8E 2C 01                   PUSH_imm2              $012C
  $AABA  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $AABE  B3                         PUSHL
  $AABF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AAC2  78                         ADD_qimm   ; inline operand = 8
  $AAC3  B0                         DEREF
  $AAC4  55                         LOADR_qimm   ; inline operand = 5
  $AAC5  B8                         UDIV
  $AAC6  B3                         PUSHL
  $AAC7  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AACB  A8 6E 7D                   STORE_abs              $7D6E (transfer_extra)
  $AACE  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AAD1  D8 D8 AA                   JUMPF_abs              $AAD8
  $AAD4  42                         LOADL_qimm   ; inline operand = 2
  $AAD5  D6 D9 AA                   JUMP_abs               $AAD9
 >$AAD8  44                         LOADL_qimm   ; inline operand = 4
 >$AAD9  B3                         PUSHL
  $AADA  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $AADD  55                         LOADR_qimm   ; inline operand = 5
  $AADE  B5                         MULT
  $AADF  B4                         POPR
  $AAE0  B8                         UDIV
  $AAE1  B3                         PUSHL
  $AAE2  A4 6C 7D                   LOADL_abs              $7D6C (transfer_troops)
  $AAE5  51                         LOADR_qimm   ; inline operand = 1
  $AAE6  BE                         URSHIFT
  $AAE7  B3                         PUSHL
  $AAE8  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AAEC  B4                         POPR
  $AAED  BB                         ADD
  $AAEE  A8 70 7D                   STORE_abs              $7D70 (transfer_gold)
  $AAF1  40                         LOADL_qimm   ; inline operand = 0
  $AAF2  A9 68 7D                   BYTE_STORE_abs         $7D68
  $AAF5  8E 3D A9                   PUSH_imm2              $A93D
  $AAF8  8E E2 00                   PUSH_imm2              $00E2
  $AAFB  62                         PUSH_qimm   ; inline operand = 2
  $AAFC  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB00  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $AB03  D7 36 AB                   JUMPT_abs              $AB36
  $AB06  41                         LOADL_qimm   ; inline operand = 1
  $AB07  CD                         SWAP
  $AB08  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $AB0B  DB                         OR
  $AB0C  A9 31 78                   BYTE_STORE_abs         $7831 (turn_phase_flags)
  $AB0F  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AB12  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AB15  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AB19  D0                         INC
  $AB1A  B3                         PUSHL
  $AB1B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AB1E  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AB22  D0                         INC
  $AB23  B3                         PUSHL
  $AB24  60                         PUSH_qimm   ; inline operand = 0
  $AB25  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $AB28  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB2C  B3                         PUSHL
  $AB2D  8E C8 BD                   PUSH_imm2              $BDC8 (msg_of_province_has_invaded_province)
  $AB30  E9 9D C6 08                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $08
  $AB34  41                         LOADL_qimm   ; inline operand = 1
  $AB35  CF                         RETURN
 >$AB36  AC 14 9E                   CALL_abs               $9E14 {native}
  $AB39  CF                         RETURN

; ============================================================
; sub $AB3A   (frame_off=-2, body @ $AB3F)
; ============================================================
  $AB3F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB42  8F 13                      BYTE_ADD_imm1          +19
  $AB44  D3                         BYTE_DEREF
  $AB45  8C FF 00                   LOADR_imm2             $00FF
  $AB48  C0                         CMPEQ
  $AB49  D8 5C AB                   JUMPF_abs              $AB5C
  $AB4C  8E 03 A0                   PUSH_imm2              $A003 (ai_act_through_officer)
  $AB4F  8E E3 00                   PUSH_imm2              $00E3
  $AB52  62                         PUSH_qimm   ; inline operand = 2
  $AB53  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB57  D7 5C AB                   JUMPT_abs              $AB5C
  $AB5A  40                         LOADL_qimm   ; inline operand = 0
  $AB5B  CF                         RETURN
 >$AB5C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB5F  8F 13                      BYTE_ADD_imm1          +19
  $AB61  D3                         BYTE_DEREF
  $AB62  8C FF 00                   LOADR_imm2             $00FF
  $AB65  C1                         CMPNE
  $AB66  D8 99 AB                   JUMPF_abs              $AB99
  $AB69  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB6C  8F 13                      BYTE_ADD_imm1          +19
  $AB6E  D3                         BYTE_DEREF
  $AB6F  B3                         PUSHL
  $AB70  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $AB74  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
 >$AB77  8E 96 BB                   PUSH_imm2              $BB96
  $AB7A  8E E3 00                   PUSH_imm2              $00E3
  $AB7D  62                         PUSH_qimm   ; inline operand = 2
  $AB7E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB82  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB85  64                         PUSH_qimm   ; inline operand = 4
  $AB86  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
  $AB8A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB8D  B3                         PUSHL
  $AB8E  E9 89 A8 02                CALL_abs_imm1          $A889 (ai_build_attack_force) {bytecode}, $02
  $AB92  D8 A1 AB                   JUMPF_abs              $ABA1
  $AB95  AC C0 A9                   CALL_abs               $A9C0 (ai_execute_attack) {bytecode}
  $AB98  CF                         RETURN
 >$AB99  AC 93 A7                   CALL_abs               $A793 (ai_pick_target_for_attack) {bytecode}
  $AB9C  D7 77 AB                   JUMPT_abs              $AB77
  $AB9F  40                         LOADL_qimm   ; inline operand = 0
  $ABA0  CF                         RETURN
 >$ABA1  40                         LOADL_qimm   ; inline operand = 0
  $ABA2  CF                         RETURN

; ============================================================
; sub $ABA3   (frame_off=-6, body @ $ABA8)
; ============================================================
  $ABA8  6F                         PUSH_qimm   ; inline operand = 15
  $ABA9  0C                         LOADL_quick   ; inline operand = 12
  $ABAA  73                         ADD_qimm   ; inline operand = 3
  $ABAB  B4                         POPR
  $ABAC  B3                         PUSHL
  $ABAD  D3                         BYTE_DEREF
  $ABAE  DA                         AND
  $ABAF  D4                         BYTE_POPSTORE
  $ABB0  0C                         LOADL_quick   ; inline operand = 12
  $ABB1  75                         ADD_qimm   ; inline operand = 5
  $ABB2  D3                         BYTE_DEREF
  $ABB3  8B 1E                      BYTE_LOADR_imm1        +30
  $ABB5  B8                         UDIV
  $ABB6  B3                         PUSHL
  $ABB7  62                         PUSH_qimm   ; inline operand = 2
  $ABB8  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $ABBC  73                         ADD_qimm   ; inline operand = 3
  $ABBD  B4                         POPR
  $ABBE  BC                         SUB
  $ABBF  B3                         PUSHL
  $ABC0  0C                         LOADL_quick   ; inline operand = 12
  $ABC1  73                         ADD_qimm   ; inline operand = 3
  $ABC2  B4                         POPR
  $ABC3  B3                         PUSHL
  $ABC4  D3                         BYTE_DEREF
  $ABC5  DB                         OR
  $ABC6  D4                         BYTE_POPSTORE
  $ABC7  A0 0D 00                   BYTE_LOADL_far         $000D
  $ABCA  59                         LOADR_qimm   ; inline operand = 9
  $ABCB  B5                         MULT
  $ABCC  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $ABCF  BB                         ADD
  $ABD0  29                         STORE_quick   ; inline operand = 9
  $ABD1  09                         LOADL_quick   ; inline operand = 9
  $ABD2  76                         ADD_qimm   ; inline operand = 6
  $ABD3  B0                         DEREF
  $ABD4  D7 E0 AB                   JUMPT_abs              $ABE0
  $ABD7  09                         LOADL_quick   ; inline operand = 9
  $ABD8  76                         ADD_qimm   ; inline operand = 6
  $ABD9  B3                         PUSHL
  $ABDA  0C                         LOADL_quick   ; inline operand = 12
  $ABDB  B1                         POPSTORE
  $ABDC  3C                         PUSH_quick   ; inline operand = 12
  $ABDD  40                         LOADL_qimm   ; inline operand = 0
  $ABDE  B1                         POPSTORE
  $ABDF  CF                         RETURN
 >$ABE0  3C                         PUSH_quick   ; inline operand = 12
  $ABE1  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $ABE5  D8 F5 AB                   JUMPF_abs              $ABF5
  $ABE8  09                         LOADL_quick   ; inline operand = 9
  $ABE9  76                         ADD_qimm   ; inline operand = 6
  $ABEA  B0                         DEREF
  $ABEB  2B                         STORE_quick   ; inline operand = 11
  $ABEC  09                         LOADL_quick   ; inline operand = 9
  $ABED  76                         ADD_qimm   ; inline operand = 6
  $ABEE  B3                         PUSHL
  $ABEF  0C                         LOADL_quick   ; inline operand = 12
  $ABF0  B1                         POPSTORE
  $ABF1  3C                         PUSH_quick   ; inline operand = 12
  $ABF2  0B                         LOADL_quick   ; inline operand = 11
  $ABF3  B1                         POPSTORE
  $ABF4  CF                         RETURN
 >$ABF5  09                         LOADL_quick   ; inline operand = 9
  $ABF6  76                         ADD_qimm   ; inline operand = 6
  $ABF7  B0                         DEREF
  $ABF8  B3                         PUSHL
  $ABF9  8E 89 BA                   PUSH_imm2              $BA89
  $ABFC  8E E0 00                   PUSH_imm2              $00E0
  $ABFF  62                         PUSH_qimm   ; inline operand = 2
  $AC00  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AC04  2B                         STORE_quick   ; inline operand = 11
  $AC05  3B                         PUSH_quick   ; inline operand = 11
  $AC06  0C                         LOADL_quick   ; inline operand = 12
  $AC07  B1                         POPSTORE
  $AC08  3C                         PUSH_quick   ; inline operand = 12
  $AC09  40                         LOADL_qimm   ; inline operand = 0
  $AC0A  B1                         POPSTORE
  $AC0B  CF                         RETURN

; ============================================================
; sub $AC0C   (frame_off=-2, body @ $AC11)
; ============================================================
  $AC11  63                         PUSH_qimm   ; inline operand = 3
  $AC12  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AC16  75                         ADD_qimm   ; inline operand = 5
  $AC17  B3                         PUSHL
  $AC18  0C                         LOADL_quick   ; inline operand = 12
  $AC19  7C                         ADD_qimm   ; inline operand = 12
  $AC1A  B0                         DEREF
  $AC1B  5A                         LOADR_qimm   ; inline operand = 10
  $AC1C  B8                         UDIV
  $AC1D  B3                         PUSHL
  $AC1E  0C                         LOADL_quick   ; inline operand = 12
  $AC1F  8F 10                      BYTE_ADD_imm1          +16
  $AC21  D3                         BYTE_DEREF
  $AC22  B3                         PUSHL
  $AC23  0C                         LOADL_quick   ; inline operand = 12
  $AC24  74                         ADD_qimm   ; inline operand = 4
  $AC25  D3                         BYTE_DEREF
  $AC26  B3                         PUSHL
  $AC27  0C                         LOADL_quick   ; inline operand = 12
  $AC28  75                         ADD_qimm   ; inline operand = 5
  $AC29  D3                         BYTE_DEREF
  $AC2A  B3                         PUSHL
  $AC2B  8D 32                      BYTE_PUSH_imm1         +50
  $AC2D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AC31  B4                         POPR
  $AC32  BB                         ADD
  $AC33  B4                         POPR
  $AC34  BB                         ADD
  $AC35  B4                         POPR
  $AC36  BB                         ADD
  $AC37  B4                         POPR
  $AC38  BB                         ADD
  $AC39  B4                         POPR
  $AC3A  B8                         UDIV
  $AC3B  2B                         STORE_quick   ; inline operand = 11
  $AC3C  A5 00 7D                   BYTE_LOADL_abs         $7D00
  $AC3F  D8 48 AC                   JUMPF_abs              $AC48
  $AC42  89 32                      BYTE_LOADL_imm1        +50
  $AC44  CD                         SWAP
  $AC45  0B                         LOADL_quick   ; inline operand = 11
  $AC46  BB                         ADD
  $AC47  2B                         STORE_quick   ; inline operand = 11
 >$AC48  3C                         PUSH_quick   ; inline operand = 12
  $AC49  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AC4D  D7 5D AC                   JUMPT_abs              $AC5D
  $AC50  61                         PUSH_qimm   ; inline operand = 1
  $AC51  3C                         PUSH_quick   ; inline operand = 12
  $AC52  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AC56  8C A3 00                   LOADR_imm2             $00A3
  $AC59  C0                         CMPEQ
  $AC5A  D8 63 AC                   JUMPF_abs              $AC63
 >$AC5D  89 14                      BYTE_LOADL_imm1        +20
  $AC5F  CD                         SWAP
  $AC60  0B                         LOADL_quick   ; inline operand = 11
  $AC61  BB                         ADD
  $AC62  2B                         STORE_quick   ; inline operand = 11
 >$AC63  8D 64                      BYTE_PUSH_imm1         +100
  $AC65  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AC69  1B                         LOADR_quick   ; inline operand = 11
  $AC6A  C6                         UCMPLT
  $AC6B  D8 70 AC                   JUMPF_abs              $AC70
  $AC6E  41                         LOADL_qimm   ; inline operand = 1
  $AC6F  CF                         RETURN
 >$AC70  40                         LOADL_qimm   ; inline operand = 0
  $AC71  CF                         RETURN

; ============================================================
; sub $AC72   (frame_off=-6, body @ $AC77)
; ============================================================
  $AC77  40                         LOADL_qimm   ; inline operand = 0
  $AC78  2B                         STORE_quick   ; inline operand = 11
 >$AC79  40                         LOADL_qimm   ; inline operand = 0
  $AC7A  D6 C8 AC                   JUMP_abs               $ACC8
 >$AC7D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AC80  B3                         PUSHL
  $AC81  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AC84  8E CD A8                   PUSH_imm2              $A8CD
  $AC87  8E E0 00                   PUSH_imm2              $00E0
  $AC8A  62                         PUSH_qimm   ; inline operand = 2
  $AC8B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AC8F  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AC92  8C FF 00                   LOADR_imm2             $00FF
  $AC95  C1                         CMPNE
  $AC96  D8 C4 AC                   JUMPF_abs              $ACC4
  $AC99  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AC9C  B3                         PUSHL
  $AC9D  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $ACA1  29                         STORE_quick   ; inline operand = 9
  $ACA2  39                         PUSH_quick   ; inline operand = 9
  $ACA3  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ACA7  D7 AE AC                   JUMPT_abs              $ACAE
  $ACAA  41                         LOADL_qimm   ; inline operand = 1
  $ACAB  D6 AF AC                   JUMP_abs               $ACAF
 >$ACAE  40                         LOADL_qimm   ; inline operand = 0
 >$ACAF  D8 B8 AC                   JUMPF_abs              $ACB8
  $ACB2  0B                         LOADL_quick   ; inline operand = 11
  $ACB3  D8 C4 AC                   JUMPF_abs              $ACC4
  $ACB6  09                         LOADL_quick   ; inline operand = 9
  $ACB7  CF                         RETURN
 >$ACB8  39                         PUSH_quick   ; inline operand = 9
  $ACB9  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ACBD  1C                         LOADR_quick   ; inline operand = 12
  $ACBE  C0                         CMPEQ
  $ACBF  D8 C4 AC                   JUMPF_abs              $ACC4
  $ACC2  09                         LOADL_quick   ; inline operand = 9
  $ACC3  CF                         RETURN
 >$ACC4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ACC7  D0                         INC
 >$ACC8  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ACCB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ACCE  56                         LOADR_qimm   ; inline operand = 6
  $ACCF  C6                         UCMPLT
  $ACD0  D7 7D AC                   JUMPT_abs              $AC7D
  $ACD3  0B                         LOADL_quick   ; inline operand = 11
  $ACD4  D0                         INC
  $ACD5  2B                         STORE_quick   ; inline operand = 11
  $ACD6  0B                         LOADL_quick   ; inline operand = 11
  $ACD7  52                         LOADR_qimm   ; inline operand = 2
  $ACD8  C2                         SCMPLT
  $ACD9  D7 79 AC                   JUMPT_abs              $AC79
  $ACDC  40                         LOADL_qimm   ; inline operand = 0
  $ACDD  CF                         RETURN

; ============================================================
; sub $ACDE   (frame_off=-7, body @ $ACE3)
; ============================================================
  $ACE3  0C                         LOADL_quick   ; inline operand = 12
  $ACE4  74                         ADD_qimm   ; inline operand = 4
  $ACE5  B0                         DEREF
  $ACE6  D6 DF AD                   JUMP_abs               $ADDF
 >$ACE9  09                         LOADL_quick   ; inline operand = 9
  $ACEA  B0                         DEREF
  $ACEB  2A                         STORE_quick   ; inline operand = 10
  $ACEC  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACEF  52                         LOADR_qimm   ; inline operand = 2
  $ACF0  C0                         CMPEQ
  $ACF1  D8 06 AD                   JUMPF_abs              $AD06
  $ACF4  0C                         LOADL_quick   ; inline operand = 12
  $ACF5  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $ACF8  C0                         CMPEQ
  $ACF9  D8 06 AD                   JUMPF_abs              $AD06
  $ACFC  0C                         LOADL_quick   ; inline operand = 12
  $ACFD  B0                         DEREF
  $ACFE  B3                         PUSHL
  $ACFF  E9 72 AC 02                CALL_abs_imm1          $AC72 (find_skilled_officer_elsewhere) {bytecode}, $02
  $AD03  D6 09 AD                   JUMP_abs               $AD09
 >$AD06  0C                         LOADL_quick   ; inline operand = 12
  $AD07  72                         ADD_qimm   ; inline operand = 2
  $AD08  B0                         DEREF
 >$AD09  2B                         STORE_quick   ; inline operand = 11
  $AD0A  0B                         LOADL_quick   ; inline operand = 11
  $AD0B  D8 7A AD                   JUMPF_abs              $AD7A
  $AD0E  39                         PUSH_quick   ; inline operand = 9
  $AD0F  E9 0C AC 02                CALL_abs_imm1          $AC0C (roll_officer_stays) {bytecode}, $02
  $AD13  D8 7A AD                   JUMPF_abs              $AD7A
  $AD16  3B                         PUSH_quick   ; inline operand = 11
  $AD17  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AD1B  D7 22 AD                   JUMPT_abs              $AD22
  $AD1E  41                         LOADL_qimm   ; inline operand = 1
  $AD1F  D6 23 AD                   JUMP_abs               $AD23
 >$AD22  40                         LOADL_qimm   ; inline operand = 0
 >$AD23  D8 4F AD                   JUMPF_abs              $AD4F
  $AD26  8D 64                      BYTE_PUSH_imm1         +100
  $AD28  09                         LOADL_quick   ; inline operand = 9
  $AD29  7C                         ADD_qimm   ; inline operand = 12
  $AD2A  B4                         POPR
  $AD2B  B3                         PUSHL
  $AD2C  B0                         DEREF
  $AD2D  B8                         UDIV
  $AD2E  B1                         POPSTORE
  $AD2F  41                         LOADL_qimm   ; inline operand = 1
  $AD30  A9 00 7D                   BYTE_STORE_abs         $7D00
  $AD33  39                         PUSH_quick   ; inline operand = 9
  $AD34  3B                         PUSH_quick   ; inline operand = 11
  $AD35  8E 33 AA                   PUSH_imm2              $AA33
  $AD38  8E E0 00                   PUSH_imm2              $00E0
  $AD3B  62                         PUSH_qimm   ; inline operand = 2
  $AD3C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AD40  3B                         PUSH_quick   ; inline operand = 11
  $AD41  8E 2C A4                   PUSH_imm2              $A42C
  $AD44  8E E0 00                   PUSH_imm2              $00E0
  $AD47  62                         PUSH_qimm   ; inline operand = 2
  $AD48  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AD4C  D6 DE AD                   JUMP_abs               $ADDE
 >$AD4F  0B                         LOADL_quick   ; inline operand = 11
  $AD50  7F                         ADD_qimm   ; inline operand = 15
  $AD51  D3                         BYTE_DEREF
  $AD52  8C FF 00                   LOADR_imm2             $00FF
  $AD55  C1                         CMPNE
  $AD56  D8 5D AD                   JUMPF_abs              $AD5D
  $AD59  41                         LOADL_qimm   ; inline operand = 1
  $AD5A  D6 5E AD                   JUMP_abs               $AD5E
 >$AD5D  40                         LOADL_qimm   ; inline operand = 0
 >$AD5E  D7 6A AD                   JUMPT_abs              $AD6A
  $AD61  8D 64                      BYTE_PUSH_imm1         +100
  $AD63  09                         LOADL_quick   ; inline operand = 9
  $AD64  7C                         ADD_qimm   ; inline operand = 12
  $AD65  B4                         POPR
  $AD66  B3                         PUSHL
  $AD67  B0                         DEREF
  $AD68  B8                         UDIV
  $AD69  B1                         POPSTORE
 >$AD6A  39                         PUSH_quick   ; inline operand = 9
  $AD6B  3B                         PUSH_quick   ; inline operand = 11
  $AD6C  8E 33 AA                   PUSH_imm2              $AA33
  $AD6F  8E E0 00                   PUSH_imm2              $00E0
  $AD72  62                         PUSH_qimm   ; inline operand = 2
  $AD73  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AD77  D6 DE AD                   JUMP_abs               $ADDE
 >$AD7A  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD7D  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AD80  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD83  D0                         INC
  $AD84  59                         LOADR_qimm   ; inline operand = 9
  $AD85  B5                         MULT
  $AD86  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $AD89  BB                         ADD
  $AD8A  B0                         DEREF
  $AD8B  D8 D5 AD                   JUMPF_abs              $ADD5
  $AD8E  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD91  B3                         PUSHL
  $AD92  8E 76 B9                   PUSH_imm2              $B976
  $AD95  8E E2 00                   PUSH_imm2              $00E2
  $AD98  62                         PUSH_qimm   ; inline operand = 2
  $AD99  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AD9D  B3                         PUSHL
  $AD9E  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADA1  D0                         INC
  $ADA2  B3                         PUSHL
  $ADA3  8E 76 B9                   PUSH_imm2              $B976
  $ADA6  8E E2 00                   PUSH_imm2              $00E2
  $ADA9  62                         PUSH_qimm   ; inline operand = 2
  $ADAA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $ADAE  B3                         PUSHL
  $ADAF  8E 4D B9                   PUSH_imm2              $B94D
  $ADB2  8E E2 00                   PUSH_imm2              $00E2
  $ADB5  62                         PUSH_qimm   ; inline operand = 2
  $ADB6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $ADBA  B3                         PUSHL
  $ADBB  8D 64                      BYTE_PUSH_imm1         +100
  $ADBD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $ADC1  B4                         POPR
  $ADC2  C6                         UCMPLT
  $ADC3  D8 CA AD                   JUMPF_abs              $ADCA
  $ADC6  41                         LOADL_qimm   ; inline operand = 1
  $ADC7  D6 CB AD                   JUMP_abs               $ADCB
 >$ADCA  40                         LOADL_qimm   ; inline operand = 0
 >$ADCB  D8 D5 AD                   JUMPF_abs              $ADD5
  $ADCE  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $ADD1  D0                         INC
  $ADD2  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$ADD5  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $ADD8  B3                         PUSHL
  $ADD9  39                         PUSH_quick   ; inline operand = 9
  $ADDA  E9 A3 AB 04                CALL_abs_imm1          $ABA3 (link_officer_to_side) {bytecode}, $04
 >$ADDE  0A                         LOADL_quick   ; inline operand = 10
 >$ADDF  29                         STORE_quick   ; inline operand = 9
  $ADE0  09                         LOADL_quick   ; inline operand = 9
  $ADE1  D7 E9 AC                   JUMPT_abs              $ACE9
  $ADE4  CF                         RETURN

; ============================================================
; sub $ADE5   (frame_off=-5, body @ $ADEA)
; ============================================================
  $ADEA  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $ADED  54                         LOADR_qimm   ; inline operand = 4
  $ADEE  C6                         UCMPLT
  $ADEF  D8 FA AD                   JUMPF_abs              $ADFA
  $ADF2  40                         LOADL_qimm   ; inline operand = 0
  $ADF3  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ADF6  42                         LOADL_qimm   ; inline operand = 2
  $ADF7  D6 FF AD                   JUMP_abs               $ADFF
 >$ADFA  42                         LOADL_qimm   ; inline operand = 2
  $ADFB  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ADFE  40                         LOADL_qimm   ; inline operand = 0
 >$ADFF  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AE02  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE05  72                         ADD_qimm   ; inline operand = 2
  $AE06  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AE09  D6 31 AE                   JUMP_abs               $AE31
 >$AE0C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE0F  59                         LOADR_qimm   ; inline operand = 9
  $AE10  B5                         MULT
  $AE11  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $AE14  BB                         ADD
  $AE15  2B                         STORE_quick   ; inline operand = 11
  $AE16  0B                         LOADL_quick   ; inline operand = 11
  $AE17  74                         ADD_qimm   ; inline operand = 4
  $AE18  B0                         DEREF
  $AE19  D8 2A AE                   JUMPF_abs              $AE2A
  $AE1C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AE1F  B3                         PUSHL
  $AE20  3B                         PUSH_quick   ; inline operand = 11
  $AE21  E9 DE AC 04                CALL_abs_imm1          $ACDE (redistribute_side_officers) {bytecode}, $04
  $AE25  0B                         LOADL_quick   ; inline operand = 11
  $AE26  74                         ADD_qimm   ; inline operand = 4
  $AE27  B3                         PUSHL
  $AE28  40                         LOADL_qimm   ; inline operand = 0
  $AE29  B1                         POPSTORE
 >$AE2A  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE2D  D0                         INC
  $AE2E  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$AE31  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE34  B3                         PUSHL
  $AE35  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AE38  B4                         POPR
  $AE39  C6                         UCMPLT
  $AE3A  D7 0C AE                   JUMPT_abs              $AE0C
  $AE3D  CF                         RETURN

; ============================================================
; sub $AE3E   (frame_off=-4, body @ $AE43)
; ============================================================
  $AE43  0C                         LOADL_quick   ; inline operand = 12
  $AE44  77                         ADD_qimm   ; inline operand = 7
  $AE45  B3                         PUSHL
  $AE46  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE49  D4                         BYTE_POPSTORE
  $AE4A  0C                         LOADL_quick   ; inline operand = 12
  $AE4B  7A                         ADD_qimm   ; inline operand = 10
  $AE4C  B3                         PUSHL
  $AE4D  8A FF 00                   LOADL_imm2             $00FF
  $AE50  D4                         BYTE_POPSTORE
  $AE51  0C                         LOADL_quick   ; inline operand = 12
  $AE52  79                         ADD_qimm   ; inline operand = 9
  $AE53  B3                         PUSHL
  $AE54  41                         LOADL_qimm   ; inline operand = 1
  $AE55  D4                         BYTE_POPSTORE
  $AE56  0C                         LOADL_quick   ; inline operand = 12
  $AE57  78                         ADD_qimm   ; inline operand = 8
  $AE58  B3                         PUSHL
  $AE59  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE5C  D4                         BYTE_POPSTORE
  $AE5D  3C                         PUSH_quick   ; inline operand = 12
  $AE5E  8E E2 A6                   PUSH_imm2              $A6E2
  $AE61  8E E0 00                   PUSH_imm2              $00E0
  $AE64  62                         PUSH_qimm   ; inline operand = 2
  $AE65  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AE69  8A 07 7C                   LOADL_imm2             $7C07 (conquest_target_prov)
  $AE6C  2B                         STORE_quick   ; inline operand = 11
  $AE6D  0B                         LOADL_quick   ; inline operand = 11
  $AE6E  74                         ADD_qimm   ; inline operand = 4
  $AE6F  B0                         DEREF
  $AE70  B3                         PUSHL
  $AE71  8E 89 BA                   PUSH_imm2              $BA89
  $AE74  8E E0 00                   PUSH_imm2              $00E0
  $AE77  62                         PUSH_qimm   ; inline operand = 2
  $AE78  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AE7C  2A                         STORE_quick   ; inline operand = 10
  $AE7D  3A                         PUSH_quick   ; inline operand = 10
  $AE7E  0C                         LOADL_quick   ; inline operand = 12
  $AE7F  B1                         POPSTORE
  $AE80  3C                         PUSH_quick   ; inline operand = 12
  $AE81  40                         LOADL_qimm   ; inline operand = 0
  $AE82  B1                         POPSTORE
  $AE83  CF                         RETURN

; ============================================================
; sub $AE84   (frame_off=-4, body @ $AE89)
; ============================================================
  $AE89  0C                         LOADL_quick   ; inline operand = 12
  $AE8A  B0                         DEREF
  $AE8B  2B                         STORE_quick   ; inline operand = 11
  $AE8C  3C                         PUSH_quick   ; inline operand = 12
  $AE8D  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AE90  72                         ADD_qimm   ; inline operand = 2
  $AE91  B0                         DEREF
  $AE92  B3                         PUSHL
  $AE93  8E C7 BA                   PUSH_imm2              $BAC7
  $AE96  8E E0 00                   PUSH_imm2              $00E0
  $AE99  62                         PUSH_qimm   ; inline operand = 2
  $AE9A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AE9E  2A                         STORE_quick   ; inline operand = 10
  $AE9F  0A                         LOADL_quick   ; inline operand = 10
  $AEA0  D7 AB AE                   JUMPT_abs              $AEAB
  $AEA3  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AEA6  72                         ADD_qimm   ; inline operand = 2
  $AEA7  B3                         PUSHL
  $AEA8  D6 AC AE                   JUMP_abs               $AEAC
 >$AEAB  3A                         PUSH_quick   ; inline operand = 10
 >$AEAC  0B                         LOADL_quick   ; inline operand = 11
  $AEAD  B1                         POPSTORE
  $AEAE  CF                         RETURN

; ============================================================
; sub $AEAF   (frame_off=-4, body @ $AEB4)
; ============================================================
  $AEB4  A4 0B 7C                   LOADL_abs              $7C0B (ai_path_cursor)
  $AEB7  2B                         STORE_quick   ; inline operand = 11
  $AEB8  0C                         LOADL_quick   ; inline operand = 12
  $AEB9  72                         ADD_qimm   ; inline operand = 2
  $AEBA  D3                         BYTE_DEREF
  $AEBB  54                         LOADR_qimm   ; inline operand = 4
  $AEBC  DA                         AND
  $AEBD  D8 01 AF                   JUMPF_abs              $AF01
  $AEC0  0B                         LOADL_quick   ; inline operand = 11
  $AEC1  77                         ADD_qimm   ; inline operand = 7
  $AEC2  D3                         BYTE_DEREF
  $AEC3  B3                         PUSHL
  $AEC4  0C                         LOADL_quick   ; inline operand = 12
  $AEC5  7A                         ADD_qimm   ; inline operand = 10
  $AEC6  D3                         BYTE_DEREF
  $AEC7  B4                         POPR
  $AEC8  C0                         CMPEQ
  $AEC9  D8 01 AF                   JUMPF_abs              $AF01
  $AECC  3C                         PUSH_quick   ; inline operand = 12
  $AECD  E9 84 AE 02                CALL_abs_imm1          $AE84 (unlink_battle_officer) {bytecode}, $02
  $AED1  8D 64                      BYTE_PUSH_imm1         +100
  $AED3  0C                         LOADL_quick   ; inline operand = 12
  $AED4  7A                         ADD_qimm   ; inline operand = 10
  $AED5  D3                         BYTE_DEREF
  $AED6  B3                         PUSHL
  $AED7  3C                         PUSH_quick   ; inline operand = 12
  $AED8  E9 3E AE 06                CALL_abs_imm1          $AE3E (assign_captured_officer) {bytecode}, $06
  $AEDC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AEDF  60                         PUSH_qimm   ; inline operand = 0
  $AEE0  A4 F5 7B                   LOADL_abs              $7BF5 (battle_side_records)
  $AEE3  B0                         DEREF
  $AEE4  B3                         PUSHL
  $AEE5  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AEE9  B3                         PUSHL
  $AEEA  8E F8 BD                   PUSH_imm2              $BDF8
  $AEED  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AEF1  60                         PUSH_qimm   ; inline operand = 0
  $AEF2  3C                         PUSH_quick   ; inline operand = 12
  $AEF3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AEF7  B3                         PUSHL
  $AEF8  8E FF BD                   PUSH_imm2              $BDFF (msg_s_army_was_a_hidden)
  $AEFB  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AEFF  41                         LOADL_qimm   ; inline operand = 1
  $AF00  CF                         RETURN
 >$AF01  0C                         LOADL_quick   ; inline operand = 12
  $AF02  73                         ADD_qimm   ; inline operand = 3
  $AF03  D3                         BYTE_DEREF
  $AF04  8C F0 00                   LOADR_imm2             $00F0
  $AF07  DA                         AND
  $AF08  D8 40 AF                   JUMPF_abs              $AF40
  $AF0B  3C                         PUSH_quick   ; inline operand = 12
  $AF0C  E9 84 AE 02                CALL_abs_imm1          $AE84 (unlink_battle_officer) {bytecode}, $02
  $AF10  8D 64                      BYTE_PUSH_imm1         +100
  $AF12  0B                         LOADL_quick   ; inline operand = 11
  $AF13  77                         ADD_qimm   ; inline operand = 7
  $AF14  D3                         BYTE_DEREF
  $AF15  B3                         PUSHL
  $AF16  3C                         PUSH_quick   ; inline operand = 12
  $AF17  E9 3E AE 06                CALL_abs_imm1          $AE3E (assign_captured_officer) {bytecode}, $06
  $AF1B  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AF1E  60                         PUSH_qimm   ; inline operand = 0
  $AF1F  3C                         PUSH_quick   ; inline operand = 12
  $AF20  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF24  B3                         PUSHL
  $AF25  8E 21 BE                   PUSH_imm2              $BE21
  $AF28  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AF2C  60                         PUSH_qimm   ; inline operand = 0
  $AF2D  A4 F5 7B                   LOADL_abs              $7BF5 (battle_side_records)
  $AF30  B0                         DEREF
  $AF31  B3                         PUSHL
  $AF32  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF36  B3                         PUSHL
  $AF37  8E 29 BE                   PUSH_imm2              $BE29 (msg_s_army_had_a_secret)
  $AF3A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AF3E  41                         LOADL_qimm   ; inline operand = 1
  $AF3F  CF                         RETURN
 >$AF40  40                         LOADL_qimm   ; inline operand = 0
  $AF41  CF                         RETURN

; ============================================================
; sub $AF42   (frame_off=-7, body @ $AF47)
; ============================================================
  $AF47  40                         LOADL_qimm   ; inline operand = 0
  $AF48  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AF4B  D6 8E AF                   JUMP_abs               $AF8E
 >$AF4E  0C                         LOADL_quick   ; inline operand = 12
  $AF4F  B0                         DEREF
  $AF50  29                         STORE_quick   ; inline operand = 9
  $AF51  3C                         PUSH_quick   ; inline operand = 12
  $AF52  E9 AF AE 02                CALL_abs_imm1          $AEAF (try_recapture_officer) {bytecode}, $02
  $AF56  D7 84 AF                   JUMPT_abs              $AF84
  $AF59  3C                         PUSH_quick   ; inline operand = 12
  $AF5A  E9 84 AE 02                CALL_abs_imm1          $AE84 (unlink_battle_officer) {bytecode}, $02
  $AF5E  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $AF61  2B                         STORE_quick   ; inline operand = 11
  $AF62  0B                         LOADL_quick   ; inline operand = 11
  $AF63  74                         ADD_qimm   ; inline operand = 4
  $AF64  B0                         DEREF
  $AF65  D7 6E AF                   JUMPT_abs              $AF6E
  $AF68  0B                         LOADL_quick   ; inline operand = 11
  $AF69  74                         ADD_qimm   ; inline operand = 4
  $AF6A  B3                         PUSHL
  $AF6B  D6 7F AF                   JUMP_abs               $AF7F
 >$AF6E  0B                         LOADL_quick   ; inline operand = 11
  $AF6F  74                         ADD_qimm   ; inline operand = 4
  $AF70  B0                         DEREF
  $AF71  B3                         PUSHL
  $AF72  8E 89 BA                   PUSH_imm2              $BA89
  $AF75  8E E0 00                   PUSH_imm2              $00E0
  $AF78  62                         PUSH_qimm   ; inline operand = 2
  $AF79  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AF7D  2A                         STORE_quick   ; inline operand = 10
  $AF7E  3A                         PUSH_quick   ; inline operand = 10
 >$AF7F  0C                         LOADL_quick   ; inline operand = 12
  $AF80  B1                         POPSTORE
  $AF81  3C                         PUSH_quick   ; inline operand = 12
  $AF82  40                         LOADL_qimm   ; inline operand = 0
  $AF83  B1                         POPSTORE
 >$AF84  09                         LOADL_quick   ; inline operand = 9
  $AF85  2C                         STORE_quick   ; inline operand = 12
  $AF86  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AF89  D0                         INC
  $AF8A  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AF8D  D1                         DEC
 >$AF8E  0C                         LOADL_quick   ; inline operand = 12
  $AF8F  D7 4E AF                   JUMPT_abs              $AF4E
  $AF92  CF                         RETURN

; ============================================================
; sub $AF93   (frame_off=-11, body @ $AF98)
; ============================================================
  $AF98  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $AF9B  2B                         STORE_quick   ; inline operand = 11
  $AF9C  60                         PUSH_qimm   ; inline operand = 0
  $AF9D  0B                         LOADL_quick   ; inline operand = 11
  $AF9E  B0                         DEREF
  $AF9F  B0                         DEREF
  $AFA0  B3                         PUSHL
  $AFA1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AFA5  85 F5                      STORE_near             $F5
  $AFA7  0B                         LOADL_quick   ; inline operand = 11
  $AFA8  72                         ADD_qimm   ; inline operand = 2
  $AFA9  B0                         DEREF
  $AFAA  72                         ADD_qimm   ; inline operand = 2
  $AFAB  B0                         DEREF
  $AFAC  2A                         STORE_quick   ; inline operand = 10
  $AFAD  0A                         LOADL_quick   ; inline operand = 10
  $AFAE  B0                         DEREF
  $AFAF  29                         STORE_quick   ; inline operand = 9
  $AFB0  3A                         PUSH_quick   ; inline operand = 10
  $AFB1  E9 AF AE 02                CALL_abs_imm1          $AEAF (try_recapture_officer) {bytecode}, $02
  $AFB5  D8 CF AF                   JUMPF_abs              $AFCF
  $AFB8  39                         PUSH_quick   ; inline operand = 9
  $AFB9  E9 42 AF 02                CALL_abs_imm1          $AF42 (process_captured_officers) {bytecode}, $02
  $AFBD  42                         LOADL_qimm   ; inline operand = 2
  $AFBE  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $AFC1  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AFC4  87 F5                      PUSH_near              $F5
  $AFC6  8E 58 BE                   PUSH_imm2              $BE58 (msg_the_governor_of_s_army)
  $AFC9  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AFCD  40                         LOADL_qimm   ; inline operand = 0
  $AFCE  CF                         RETURN
 >$AFCF  3A                         PUSH_quick   ; inline operand = 10
  $AFD0  E9 84 AE 02                CALL_abs_imm1          $AE84 (unlink_battle_officer) {bytecode}, $02
  $AFD4  0B                         LOADL_quick   ; inline operand = 11
  $AFD5  74                         ADD_qimm   ; inline operand = 4
  $AFD6  B3                         PUSHL
  $AFD7  0A                         LOADL_quick   ; inline operand = 10
  $AFD8  28                         STORE_quick   ; inline operand = 8
  $AFD9  B1                         POPSTORE
  $AFDA  3A                         PUSH_quick   ; inline operand = 10
  $AFDB  40                         LOADL_qimm   ; inline operand = 0
  $AFDC  B1                         POPSTORE
  $AFDD  40                         LOADL_qimm   ; inline operand = 0
  $AFDE  D6 16 B0                   JUMP_abs               $B016
 >$AFE1  0A                         LOADL_quick   ; inline operand = 10
  $AFE2  B0                         DEREF
  $AFE3  29                         STORE_quick   ; inline operand = 9
  $AFE4  3A                         PUSH_quick   ; inline operand = 10
  $AFE5  E9 AF AE 02                CALL_abs_imm1          $AEAF (try_recapture_officer) {bytecode}, $02
  $AFE9  D7 19 B0                   JUMPT_abs              $B019
  $AFEC  0A                         LOADL_quick   ; inline operand = 10
  $AFED  73                         ADD_qimm   ; inline operand = 3
  $AFEE  D3                         BYTE_DEREF
  $AFEF  5F                         LOADR_qimm   ; inline operand = 15
  $AFF0  DA                         AND
  $AFF1  D8 F8 AF                   JUMPF_abs              $AFF8
  $AFF4  40                         LOADL_qimm   ; inline operand = 0
  $AFF5  D6 F9 AF                   JUMP_abs               $AFF9
 >$AFF8  41                         LOADL_qimm   ; inline operand = 1
 >$AFF9  D8 19 B0                   JUMPF_abs              $B019
  $AFFC  0A                         LOADL_quick   ; inline operand = 10
  $AFFD  7C                         ADD_qimm   ; inline operand = 12
  $AFFE  B0                         DEREF
  $AFFF  8B 64                      BYTE_LOADR_imm1        +100
  $B001  C6                         UCMPLT
  $B002  D7 19 B0                   JUMPT_abs              $B019
  $B005  3A                         PUSH_quick   ; inline operand = 10
  $B006  E9 84 AE 02                CALL_abs_imm1          $AE84 (unlink_battle_officer) {bytecode}, $02
  $B00A  38                         PUSH_quick   ; inline operand = 8
  $B00B  0A                         LOADL_quick   ; inline operand = 10
  $B00C  B1                         POPSTORE
  $B00D  3A                         PUSH_quick   ; inline operand = 10
  $B00E  40                         LOADL_qimm   ; inline operand = 0
  $B00F  B1                         POPSTORE
  $B010  0A                         LOADL_quick   ; inline operand = 10
  $B011  28                         STORE_quick   ; inline operand = 8
  $B012  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B015  D0                         INC
 >$B016  A2 F7 FF                   BYTE_STORE_far         $FFF7
 >$B019  09                         LOADL_quick   ; inline operand = 9
  $B01A  2A                         STORE_quick   ; inline operand = 10
  $B01B  0A                         LOADL_quick   ; inline operand = 10
  $B01C  D8 27 B0                   JUMPF_abs              $B027
  $B01F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B022  59                         LOADR_qimm   ; inline operand = 9
  $B023  C6                         UCMPLT
  $B024  D7 E1 AF                   JUMPT_abs              $AFE1
 >$B027  41                         LOADL_qimm   ; inline operand = 1
  $B028  CF                         RETURN

; ============================================================
; sub $B029   (frame_off=-4, body @ $B02E)
; ============================================================
  $B02E  A4 5D 7C                   LOADL_abs              $7C5D (captured_commander)
  $B031  2A                         STORE_quick   ; inline operand = 10
  $B032  AA F9 7B                   PUSH_abs               $7BF9
  $B035  8E 89 BA                   PUSH_imm2              $BA89
  $B038  8E E0 00                   PUSH_imm2              $00E0
  $B03B  62                         PUSH_qimm   ; inline operand = 2
  $B03C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B040  2B                         STORE_quick   ; inline operand = 11
  $B041  3B                         PUSH_quick   ; inline operand = 11
  $B042  0A                         LOADL_quick   ; inline operand = 10
  $B043  B1                         POPSTORE
  $B044  3A                         PUSH_quick   ; inline operand = 10
  $B045  40                         LOADL_qimm   ; inline operand = 0
  $B046  B1                         POPSTORE
  $B047  40                         LOADL_qimm   ; inline operand = 0
  $B048  A8 5D 7C                   STORE_abs              $7C5D (captured_commander)
  $B04B  CF                         RETURN

; ============================================================
; sub $B04C   (frame_off=-7, body @ $B051)
; ============================================================
  $B051  8A FE 7B                   LOADL_imm2             $7BFE
  $B054  2B                         STORE_quick   ; inline operand = 11
  $B055  40                         LOADL_qimm   ; inline operand = 0
  $B056  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B059  D6 B2 B0                   JUMP_abs               $B0B2
 >$B05C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B05F  D2                         LSHIFT1
  $B060  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B063  BB                         ADD
  $B064  B0                         DEREF
  $B065  D8 95 B0                   JUMPF_abs              $B095
  $B068  0B                         LOADL_quick   ; inline operand = 11
  $B069  74                         ADD_qimm   ; inline operand = 4
  $B06A  B3                         PUSHL
  $B06B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B06E  D2                         LSHIFT1
  $B06F  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B072  BB                         ADD
  $B073  B0                         DEREF
  $B074  B1                         POPSTORE
  $B075  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B078  D2                         LSHIFT1
  $B079  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B07C  BB                         ADD
  $B07D  B3                         PUSHL
  $B07E  40                         LOADL_qimm   ; inline operand = 0
  $B07F  B1                         POPSTORE
  $B080  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B083  72                         ADD_qimm   ; inline operand = 2
  $B084  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $B087  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B08A  0B                         LOADL_quick   ; inline operand = 11
  $B08B  72                         ADD_qimm   ; inline operand = 2
  $B08C  B0                         DEREF
  $B08D  B3                         PUSHL
  $B08E  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
  $B092  D6 9B B0                   JUMP_abs               $B09B
 >$B095  0B                         LOADL_quick   ; inline operand = 11
  $B096  72                         ADD_qimm   ; inline operand = 2
  $B097  B0                         DEREF
  $B098  D8 A4 B0                   JUMPF_abs              $B0A4
 >$B09B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B09E  D7 A4 B0                   JUMPT_abs              $B0A4
  $B0A1  AC 29 B0                   CALL_abs               $B029 (return_captive_to_pool) {bytecode}
 >$B0A4  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0A7  D0                         INC
  $B0A8  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B0AB  D1                         DEC
  $B0AC  89 12                      BYTE_LOADL_imm1        +18
  $B0AE  CD                         SWAP
  $B0AF  0B                         LOADL_quick   ; inline operand = 11
  $B0B0  BB                         ADD
  $B0B1  2B                         STORE_quick   ; inline operand = 11
 >$B0B2  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0B5  52                         LOADR_qimm   ; inline operand = 2
  $B0B6  C6                         UCMPLT
  $B0B7  D7 5C B0                   JUMPT_abs              $B05C
  $B0BA  CF                         RETURN

; ============================================================
; sub $B0BB   (frame_off=-18, body @ $B0C0)
; ============================================================
  $B0C0  40                         LOADL_qimm   ; inline operand = 0
  $B0C1  A9 00 7D                   BYTE_STORE_abs         $7D00
  $B0C4  40                         LOADL_qimm   ; inline operand = 0
  $B0C5  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B0C8  A4 09 7C                   LOADL_abs              $7C09 (conquest_attacker_prov)
  $B0CB  2A                         STORE_quick   ; inline operand = 10
  $B0CC  60                         PUSH_qimm   ; inline operand = 0
  $B0CD  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B0D0  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B0D4  25                         STORE_quick   ; inline operand = 5
  $B0D5  61                         PUSH_qimm   ; inline operand = 1
  $B0D6  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $B0D9  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B0DD  24                         STORE_quick   ; inline operand = 4
  $B0DE  40                         LOADL_qimm   ; inline operand = 0
  $B0DF  23                         STORE_quick   ; inline operand = 3
  $B0E0  60                         PUSH_qimm   ; inline operand = 0
  $B0E1  8E 76 B9                   PUSH_imm2              $B976
  $B0E4  8E E2 00                   PUSH_imm2              $00E2
  $B0E7  62                         PUSH_qimm   ; inline operand = 2
  $B0E8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B0EC  B3                         PUSHL
  $B0ED  63                         PUSH_qimm   ; inline operand = 3
  $B0EE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B0F2  74                         ADD_qimm   ; inline operand = 4
  $B0F3  B4                         POPR
  $B0F4  B5                         MULT
  $B0F5  D0                         INC
  $B0F6  27                         STORE_quick   ; inline operand = 7
  $B0F7  62                         PUSH_qimm   ; inline operand = 2
  $B0F8  8E 76 B9                   PUSH_imm2              $B976
  $B0FB  8E E2 00                   PUSH_imm2              $00E2
  $B0FE  62                         PUSH_qimm   ; inline operand = 2
  $B0FF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B103  B3                         PUSHL
  $B104  62                         PUSH_qimm   ; inline operand = 2
  $B105  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B109  73                         ADD_qimm   ; inline operand = 3
  $B10A  B4                         POPR
  $B10B  B5                         MULT
  $B10C  D0                         INC
  $B10D  26                         STORE_quick   ; inline operand = 6
  $B10E  36                         PUSH_quick   ; inline operand = 6
  $B10F  37                         PUSH_quick   ; inline operand = 7
  $B110  8E 4D B9                   PUSH_imm2              $B94D
  $B113  8E E2 00                   PUSH_imm2              $00E2
  $B116  62                         PUSH_qimm   ; inline operand = 2
  $B117  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B11B  27                         STORE_quick   ; inline operand = 7
  $B11C  89 64                      BYTE_LOADL_imm1        +100
  $B11E  17                         LOADR_quick   ; inline operand = 7
  $B11F  BC                         SUB
  $B120  26                         STORE_quick   ; inline operand = 6
  $B121  36                         PUSH_quick   ; inline operand = 6
  $B122  37                         PUSH_quick   ; inline operand = 7
  $B123  8E 72 B6                   PUSH_imm2              $B672
  $B126  8E E3 00                   PUSH_imm2              $00E3
  $B129  62                         PUSH_qimm   ; inline operand = 2
  $B12A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B12E  04                         LOADL_quick   ; inline operand = 4
  $B12F  53                         LOADR_qimm   ; inline operand = 3
  $B130  BD                         LSHIFT
  $B131  B3                         PUSHL
  $B132  05                         LOADL_quick   ; inline operand = 5
  $B133  53                         LOADR_qimm   ; inline operand = 3
  $B134  BD                         LSHIFT
  $B135  B3                         PUSHL
  $B136  8E 67 BA                   PUSH_imm2              $BA67
  $B139  8E E2 00                   PUSH_imm2              $00E2
  $B13C  62                         PUSH_qimm   ; inline operand = 2
  $B13D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B141  60                         PUSH_qimm   ; inline operand = 0
  $B142  8E 2E BA                   PUSH_imm2              $BA2E
  $B145  8E E2 00                   PUSH_imm2              $00E2
  $B148  62                         PUSH_qimm   ; inline operand = 2
  $B149  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B14D  B7 1D                      LONG                   $1D
  $B14F  D7 57 B1                   JUMPT_abs              $B157
  $B152  42                         LOADL_qimm   ; inline operand = 2
  $B153  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B156  CF                         RETURN
 >$B157  62                         PUSH_qimm   ; inline operand = 2
  $B158  8E 2E BA                   PUSH_imm2              $BA2E
  $B15B  8E E2 00                   PUSH_imm2              $00E2
  $B15E  62                         PUSH_qimm   ; inline operand = 2
  $B15F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B163  B7 1D                      LONG                   $1D
  $B165  D7 6D B1                   JUMPT_abs              $B16D
  $B168  46                         LOADL_qimm   ; inline operand = 6
  $B169  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B16C  CF                         RETURN
 >$B16D  60                         PUSH_qimm   ; inline operand = 0
  $B16E  8E 43 BA                   PUSH_imm2              $BA43
  $B171  8E E2 00                   PUSH_imm2              $00E2
  $B174  62                         PUSH_qimm   ; inline operand = 2
  $B175  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B179  B7 19 01 00 00 00          LONG                   $19 $01 $00 $00 $00
  $B17F  B7 03                      LONG                   $03
  $B181  B7 14                      LONG                   $14
  $B183  62                         PUSH_qimm   ; inline operand = 2
  $B184  8E 43 BA                   PUSH_imm2              $BA43
  $B187  8E E2 00                   PUSH_imm2              $00E2
  $B18A  62                         PUSH_qimm   ; inline operand = 2
  $B18B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B18F  B7 15                      LONG                   $15
  $B191  B7 02                      LONG                   $02
  $B193  B7 19 06 00 00 00          LONG                   $19 $06 $00 $00 $00
  $B199  B7 0B                      LONG                   $0B
  $B19B  D8 B1 B1                   JUMPF_abs              $B1B1
  $B19E  AA F5 7B                   PUSH_abs               $7BF5 (battle_side_records)
  $B1A1  E9 72 AC 02                CALL_abs_imm1          $AC72 (find_skilled_officer_elsewhere) {bytecode}, $02
  $B1A5  D8 B1 B1                   JUMPF_abs              $B1B1
  $B1A8  41                         LOADL_qimm   ; inline operand = 1
  $B1A9  A9 00 7D                   BYTE_STORE_abs         $7D00
  $B1AC  43                         LOADL_qimm   ; inline operand = 3
  $B1AD  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B1B0  CF                         RETURN
 >$B1B1  89 30                      BYTE_LOADL_imm1        +48
  $B1B3  A8 EF 7B                   STORE_abs              $7BEF (march_step_count)
  $B1B6  AC 4C B0                   CALL_abs               $B04C (return_grid_units_b4) {bytecode}
  $B1B9  40                         LOADL_qimm   ; inline operand = 0
  $B1BA  D6 EA B2                   JUMP_abs               $B2EA
 >$B1BD  04                         LOADL_quick   ; inline operand = 4
  $B1BE  53                         LOADR_qimm   ; inline operand = 3
  $B1BF  BD                         LSHIFT
  $B1C0  B3                         PUSHL
  $B1C1  05                         LOADL_quick   ; inline operand = 5
  $B1C2  53                         LOADR_qimm   ; inline operand = 3
  $B1C3  BD                         LSHIFT
  $B1C4  B3                         PUSHL
  $B1C5  8E 67 BA                   PUSH_imm2              $BA67
  $B1C8  8E E2 00                   PUSH_imm2              $00E2
  $B1CB  62                         PUSH_qimm   ; inline operand = 2
  $B1CC  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B1D0  60                         PUSH_qimm   ; inline operand = 0
  $B1D1  8E 03 B7                   PUSH_imm2              $B703
  $B1D4  8E E3 00                   PUSH_imm2              $00E3
  $B1D7  62                         PUSH_qimm   ; inline operand = 2
  $B1D8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B1DC  D8 E4 B1                   JUMPF_abs              $B1E4
  $B1DF  40                         LOADL_qimm   ; inline operand = 0
  $B1E0  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B1E3  CF                         RETURN
 >$B1E4  61                         PUSH_qimm   ; inline operand = 1
  $B1E5  8E 03 B7                   PUSH_imm2              $B703
  $B1E8  8E E3 00                   PUSH_imm2              $00E3
  $B1EB  62                         PUSH_qimm   ; inline operand = 2
  $B1EC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B1F0  D8 F8 B1                   JUMPF_abs              $B1F8
  $B1F3  44                         LOADL_qimm   ; inline operand = 4
  $B1F4  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B1F7  CF                         RETURN
 >$B1F8  60                         PUSH_qimm   ; inline operand = 0
  $B1F9  8E 76 B9                   PUSH_imm2              $B976
  $B1FC  8E E2 00                   PUSH_imm2              $00E2
  $B1FF  62                         PUSH_qimm   ; inline operand = 2
  $B200  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B204  B3                         PUSHL
  $B205  62                         PUSH_qimm   ; inline operand = 2
  $B206  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B20A  74                         ADD_qimm   ; inline operand = 4
  $B20B  B4                         POPR
  $B20C  B5                         MULT
  $B20D  D0                         INC
  $B20E  27                         STORE_quick   ; inline operand = 7
  $B20F  62                         PUSH_qimm   ; inline operand = 2
  $B210  8E 76 B9                   PUSH_imm2              $B976
  $B213  8E E2 00                   PUSH_imm2              $00E2
  $B216  62                         PUSH_qimm   ; inline operand = 2
  $B217  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B21B  B3                         PUSHL
  $B21C  62                         PUSH_qimm   ; inline operand = 2
  $B21D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B221  73                         ADD_qimm   ; inline operand = 3
  $B222  B4                         POPR
  $B223  B5                         MULT
  $B224  D0                         INC
  $B225  26                         STORE_quick   ; inline operand = 6
  $B226  61                         PUSH_qimm   ; inline operand = 1
  $B227  8E 76 B9                   PUSH_imm2              $B976
  $B22A  8E E2 00                   PUSH_imm2              $00E2
  $B22D  62                         PUSH_qimm   ; inline operand = 2
  $B22E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B232  B3                         PUSHL
  $B233  62                         PUSH_qimm   ; inline operand = 2
  $B234  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B238  73                         ADD_qimm   ; inline operand = 3
  $B239  B4                         POPR
  $B23A  B5                         MULT
  $B23B  D0                         INC
  $B23C  CD                         SWAP
  $B23D  07                         LOADL_quick   ; inline operand = 7
  $B23E  BB                         ADD
  $B23F  27                         STORE_quick   ; inline operand = 7
  $B240  63                         PUSH_qimm   ; inline operand = 3
  $B241  8E 76 B9                   PUSH_imm2              $B976
  $B244  8E E2 00                   PUSH_imm2              $00E2
  $B247  62                         PUSH_qimm   ; inline operand = 2
  $B248  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B24C  B3                         PUSHL
  $B24D  62                         PUSH_qimm   ; inline operand = 2
  $B24E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B252  73                         ADD_qimm   ; inline operand = 3
  $B253  B4                         POPR
  $B254  B5                         MULT
  $B255  D0                         INC
  $B256  CD                         SWAP
  $B257  06                         LOADL_quick   ; inline operand = 6
  $B258  BB                         ADD
  $B259  26                         STORE_quick   ; inline operand = 6
  $B25A  36                         PUSH_quick   ; inline operand = 6
  $B25B  37                         PUSH_quick   ; inline operand = 7
  $B25C  8E 4D B9                   PUSH_imm2              $B94D
  $B25F  8E E2 00                   PUSH_imm2              $00E2
  $B262  62                         PUSH_qimm   ; inline operand = 2
  $B263  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B267  27                         STORE_quick   ; inline operand = 7
  $B268  89 64                      BYTE_LOADL_imm1        +100
  $B26A  17                         LOADR_quick   ; inline operand = 7
  $B26B  BC                         SUB
  $B26C  26                         STORE_quick   ; inline operand = 6
  $B26D  36                         PUSH_quick   ; inline operand = 6
  $B26E  37                         PUSH_quick   ; inline operand = 7
  $B26F  8E 72 B6                   PUSH_imm2              $B672
  $B272  8E E3 00                   PUSH_imm2              $00E3
  $B275  62                         PUSH_qimm   ; inline operand = 2
  $B276  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B27A  60                         PUSH_qimm   ; inline operand = 0
  $B27B  8E F5 B9                   PUSH_imm2              $B9F5
  $B27E  8E E2 00                   PUSH_imm2              $00E2
  $B281  62                         PUSH_qimm   ; inline operand = 2
  $B282  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B286  B7 1D                      LONG                   $1D
  $B288  D7 90 B2                   JUMPT_abs              $B290
  $B28B  42                         LOADL_qimm   ; inline operand = 2
  $B28C  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B28F  CF                         RETURN
 >$B290  62                         PUSH_qimm   ; inline operand = 2
  $B291  8E F5 B9                   PUSH_imm2              $B9F5
  $B294  8E E2 00                   PUSH_imm2              $00E2
  $B297  62                         PUSH_qimm   ; inline operand = 2
  $B298  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B29C  B7 1D                      LONG                   $1D
  $B29E  D7 A6 B2                   JUMPT_abs              $B2A6
  $B2A1  46                         LOADL_qimm   ; inline operand = 6
  $B2A2  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B2A5  CF                         RETURN
 >$B2A6  60                         PUSH_qimm   ; inline operand = 0
  $B2A7  8E 43 BA                   PUSH_imm2              $BA43
  $B2AA  8E E2 00                   PUSH_imm2              $00E2
  $B2AD  62                         PUSH_qimm   ; inline operand = 2
  $B2AE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B2B2  B7 19 01 00 00 00          LONG                   $19 $01 $00 $00 $00
  $B2B8  B7 03                      LONG                   $03
  $B2BA  B7 14                      LONG                   $14
  $B2BC  62                         PUSH_qimm   ; inline operand = 2
  $B2BD  8E 43 BA                   PUSH_imm2              $BA43
  $B2C0  8E E2 00                   PUSH_imm2              $00E2
  $B2C3  62                         PUSH_qimm   ; inline operand = 2
  $B2C4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B2C8  B7 15                      LONG                   $15
  $B2CA  B7 02                      LONG                   $02
  $B2CC  B7 19 06 00 00 00          LONG                   $19 $06 $00 $00 $00
  $B2D2  B7 0B                      LONG                   $0B
  $B2D4  D8 E6 B2                   JUMPF_abs              $B2E6
  $B2D7  AA F5 7B                   PUSH_abs               $7BF5 (battle_side_records)
  $B2DA  E9 72 AC 02                CALL_abs_imm1          $AC72 (find_skilled_officer_elsewhere) {bytecode}, $02
  $B2DE  D8 E6 B2                   JUMPF_abs              $B2E6
  $B2E1  43                         LOADL_qimm   ; inline operand = 3
  $B2E2  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B2E5  CF                         RETURN
 >$B2E6  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B2E9  D0                         INC
 >$B2EA  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B2ED  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B2F0  56                         LOADR_qimm   ; inline operand = 6
  $B2F1  C6                         UCMPLT
  $B2F2  D7 BD B1                   JUMPT_abs              $B1BD
  $B2F5  60                         PUSH_qimm   ; inline operand = 0
  $B2F6  8E 43 BA                   PUSH_imm2              $BA43
  $B2F9  8E E2 00                   PUSH_imm2              $00E2
  $B2FC  62                         PUSH_qimm   ; inline operand = 2
  $B2FD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B301  B7 19 01 00 00 00          LONG                   $19 $01 $00 $00 $00
  $B307  B7 03                      LONG                   $03
  $B309  B7 14                      LONG                   $14
  $B30B  62                         PUSH_qimm   ; inline operand = 2
  $B30C  8E 43 BA                   PUSH_imm2              $BA43
  $B30F  8E E2 00                   PUSH_imm2              $00E2
  $B312  62                         PUSH_qimm   ; inline operand = 2
  $B313  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B317  B7 15                      LONG                   $15
  $B319  B7 02                      LONG                   $02
  $B31B  B7 19 07 00 00 00          LONG                   $19 $07 $00 $00 $00
  $B321  B7 0B                      LONG                   $0B
  $B323  D8 2A B3                   JUMPF_abs              $B32A
  $B326  43                         LOADL_qimm   ; inline operand = 3
  $B327  D6 2B B3                   JUMP_abs               $B32B
 >$B32A  46                         LOADL_qimm   ; inline operand = 6
 >$B32B  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B32E  CF                         RETURN

; ============================================================
; sub $B32F   (frame_off=-2, body @ $B334)
; ============================================================
  $B334  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $B337  72                         ADD_qimm   ; inline operand = 2
  $B338  D6 45 B3                   JUMP_abs               $B345
 >$B33B  8D 64                      BYTE_PUSH_imm1         +100
  $B33D  0B                         LOADL_quick   ; inline operand = 11
  $B33E  7C                         ADD_qimm   ; inline operand = 12
  $B33F  B4                         POPR
  $B340  B3                         PUSHL
  $B341  B0                         DEREF
  $B342  B5                         MULT
  $B343  B1                         POPSTORE
  $B344  0B                         LOADL_quick   ; inline operand = 11
 >$B345  B0                         DEREF
  $B346  2B                         STORE_quick   ; inline operand = 11
  $B347  0B                         LOADL_quick   ; inline operand = 11
  $B348  D7 3B B3                   JUMPT_abs              $B33B
  $B34B  CF                         RETURN

; ============================================================
; sub $B34C   (frame_off=-4, body @ $B351)
; ============================================================
  $B351  AC 2F B3                   CALL_abs               $B32F (scale_officers_loyalty_x100) {bytecode}
  $B354  AC 93 AF                   CALL_abs               $AF93 (resolve_battle_officers) {bytecode}
  $B357  D8 5D B3                   JUMPF_abs              $B35D
  $B35A  AC BB B0                   CALL_abs               $B0BB (simulate_field_battle) {bytecode}
 >$B35D  AC E5 AD                   CALL_abs               $ADE5 (redistribute_all_officers) {bytecode}
  $B360  40                         LOADL_qimm   ; inline operand = 0
  $B361  A9 5F 7C                   BYTE_STORE_abs         $7C5F
  $B364  8A 80 00                   LOADL_imm2             $0080
  $B367  CD                         SWAP
  $B368  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $B36B  DB                         OR
  $B36C  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $B36F  40                         LOADL_qimm   ; inline operand = 0
  $B370  2B                         STORE_quick   ; inline operand = 11
  $B371  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B374  2A                         STORE_quick   ; inline operand = 10
  $B375  D6 8C B3                   JUMP_abs               $B38C
 >$B378  8D 40                      BYTE_PUSH_imm1         +64
  $B37A  0A                         LOADL_quick   ; inline operand = 10
  $B37B  8F 11                      BYTE_ADD_imm1          +17
  $B37D  B4                         POPR
  $B37E  B3                         PUSHL
  $B37F  D3                         BYTE_DEREF
  $B380  DB                         OR
  $B381  D4                         BYTE_POPSTORE
  $B382  0B                         LOADL_quick   ; inline operand = 11
  $B383  D0                         INC
  $B384  2B                         STORE_quick   ; inline operand = 11
  $B385  D1                         DEC
  $B386  0A                         LOADL_quick   ; inline operand = 10
  $B387  8F 19                      BYTE_ADD_imm1          +25
  $B389  2A                         STORE_quick   ; inline operand = 10
  $B38A  8F E7                      BYTE_ADD_imm1          -25
 >$B38C  0B                         LOADL_quick   ; inline operand = 11
  $B38D  8B 29                      BYTE_LOADR_imm1        +41
  $B38F  C6                         UCMPLT
  $B390  D7 78 B3                   JUMPT_abs              $B378
  $B393  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B396  CF                         RETURN

; ============================================================
; sub $B397   (frame_off=+0, body @ $B39C)
; ============================================================
  $B39C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B39F  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B3A3  B3                         PUSHL
  $B3A4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B3A7  7A                         ADD_qimm   ; inline operand = 10
  $B3A8  B0                         DEREF
  $B3A9  53                         LOADR_qimm   ; inline operand = 3
  $B3AA  B8                         UDIV
  $B3AB  B4                         POPR
  $B3AC  C8                         UCMPGT
  $B3AD  D8 B8 B3                   JUMPF_abs              $B3B8
  $B3B0  AC 3A AB                   CALL_abs               $AB3A (ai_try_attack) {bytecode}
  $B3B3  D8 B8 B3                   JUMPF_abs              $B3B8
  $B3B6  41                         LOADL_qimm   ; inline operand = 1
  $B3B7  CF                         RETURN
 >$B3B8  8D 64                      BYTE_PUSH_imm1         +100
  $B3BA  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B3BE  8B 1E                      BYTE_LOADR_imm1        +30
  $B3C0  C6                         UCMPLT
  $B3C1  D8 C8 B3                   JUMPF_abs              $B3C8
  $B3C4  41                         LOADL_qimm   ; inline operand = 1
  $B3C5  D6 C9 B3                   JUMP_abs               $B3C9
 >$B3C8  40                         LOADL_qimm   ; inline operand = 0
 >$B3C9  D8 D0 B3                   JUMPF_abs              $B3D0
  $B3CC  AC 01 A6                   CALL_abs               $A601 (ai_redistribute_officers) {bytecode}
  $B3CF  CF                         RETURN
 >$B3D0  40                         LOADL_qimm   ; inline operand = 0
  $B3D1  CF                         RETURN

; ============================================================
; sub $B3D2   (frame_off=-3, body @ $B3D7)
; ============================================================
  $B3D7  8D 64                      BYTE_PUSH_imm1         +100
  $B3D9  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B3DD  8B 1E                      BYTE_LOADR_imm1        +30
  $B3DF  C6                         UCMPLT
  $B3E0  D8 E7 B3                   JUMPF_abs              $B3E7
  $B3E3  41                         LOADL_qimm   ; inline operand = 1
  $B3E4  D6 E8 B3                   JUMP_abs               $B3E8
 >$B3E7  40                         LOADL_qimm   ; inline operand = 0
 >$B3E8  D8 F0 B3                   JUMPF_abs              $B3F0
  $B3EB  62                         PUSH_qimm   ; inline operand = 2
  $B3EC  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
 >$B3F0  AC 14 9E                   CALL_abs               $9E14 {native}
  $B3F3  D8 F8 B3                   JUMPF_abs              $B3F8
  $B3F6  41                         LOADL_qimm   ; inline operand = 1
  $B3F7  CF                         RETURN
 >$B3F8  64                         PUSH_qimm   ; inline operand = 4
  $B3F9  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B3FD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B400  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B403  B3                         PUSHL
  $B404  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B407  51                         LOADR_qimm   ; inline operand = 1
  $B408  BE                         URSHIFT
  $B409  B4                         POPR
  $B40A  BB                         ADD
  $B40B  72                         ADD_qimm   ; inline operand = 2
  $B40C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B40F  D6 2F B4                   JUMP_abs               $B42F
 >$B412  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B415  53                         LOADR_qimm   ; inline operand = 3
  $B416  DA                         AND
  $B417  79                         ADD_qimm   ; inline operand = 9
  $B418  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B41B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B41E  B3                         PUSHL
  $B41F  E9 B7 BD 02                CALL_abs_imm1          $BDB7 (ai_dispatch_action) {bytecode}, $02
  $B423  D8 28 B4                   JUMPF_abs              $B428
  $B426  41                         LOADL_qimm   ; inline operand = 1
  $B427  CF                         RETURN
 >$B428  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B42B  D0                         INC
  $B42C  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B42F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B432  B3                         PUSHL
  $B433  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B436  B4                         POPR
  $B437  C6                         UCMPLT
  $B438  D7 12 B4                   JUMPT_abs              $B412
  $B43B  40                         LOADL_qimm   ; inline operand = 0
  $B43C  CF                         RETURN

; ============================================================
; sub $B43D   (frame_off=-3, body @ $B442)
; ============================================================
  $B442  8D 64                      BYTE_PUSH_imm1         +100
  $B444  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B448  8B 1E                      BYTE_LOADR_imm1        +30
  $B44A  C6                         UCMPLT
  $B44B  D8 52 B4                   JUMPF_abs              $B452
  $B44E  41                         LOADL_qimm   ; inline operand = 1
  $B44F  D6 53 B4                   JUMP_abs               $B453
 >$B452  40                         LOADL_qimm   ; inline operand = 0
 >$B453  D8 5B B4                   JUMPF_abs              $B45B
  $B456  63                         PUSH_qimm   ; inline operand = 3
  $B457  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
 >$B45B  AC 14 9E                   CALL_abs               $9E14 {native}
  $B45E  D8 63 B4                   JUMPF_abs              $B463
  $B461  41                         LOADL_qimm   ; inline operand = 1
  $B462  CF                         RETURN
 >$B463  64                         PUSH_qimm   ; inline operand = 4
  $B464  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B468  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B46B  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B46E  B3                         PUSHL
  $B46F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B472  B4                         POPR
  $B473  BB                         ADD
  $B474  D0                         INC
  $B475  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B478  D6 98 B4                   JUMP_abs               $B498
 >$B47B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B47E  53                         LOADR_qimm   ; inline operand = 3
  $B47F  DA                         AND
  $B480  75                         ADD_qimm   ; inline operand = 5
  $B481  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B484  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B487  B3                         PUSHL
  $B488  E9 B7 BD 02                CALL_abs_imm1          $BDB7 (ai_dispatch_action) {bytecode}, $02
  $B48C  D8 91 B4                   JUMPF_abs              $B491
  $B48F  41                         LOADL_qimm   ; inline operand = 1
  $B490  CF                         RETURN
 >$B491  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B494  D0                         INC
  $B495  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B498  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B49B  B3                         PUSHL
  $B49C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B49F  B4                         POPR
  $B4A0  C6                         UCMPLT
  $B4A1  D7 7B B4                   JUMPT_abs              $B47B
  $B4A4  40                         LOADL_qimm   ; inline operand = 0
  $B4A5  CF                         RETURN

; ============================================================
; sub $B4A6   (frame_off=-3, body @ $B4AB)
; ============================================================
  $B4AB  8D 64                      BYTE_PUSH_imm1         +100
  $B4AD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B4B1  8B 1E                      BYTE_LOADR_imm1        +30
  $B4B3  C6                         UCMPLT
  $B4B4  D8 BB B4                   JUMPF_abs              $B4BB
  $B4B7  41                         LOADL_qimm   ; inline operand = 1
  $B4B8  D6 BC B4                   JUMP_abs               $B4BC
 >$B4BB  40                         LOADL_qimm   ; inline operand = 0
 >$B4BC  D8 C4 B4                   JUMPF_abs              $B4C4
  $B4BF  61                         PUSH_qimm   ; inline operand = 1
  $B4C0  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
 >$B4C4  AC 14 9E                   CALL_abs               $9E14 {native}
  $B4C7  D8 CC B4                   JUMPF_abs              $B4CC
  $B4CA  41                         LOADL_qimm   ; inline operand = 1
  $B4CB  CF                         RETURN
 >$B4CC  65                         PUSH_qimm   ; inline operand = 5
  $B4CD  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B4D1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B4D4  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B4D7  B3                         PUSHL
  $B4D8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4DB  B4                         POPR
  $B4DC  BB                         ADD
  $B4DD  D0                         INC
  $B4DE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B4E1  D6 00 B5                   JUMP_abs               $B500
 >$B4E4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4E7  55                         LOADR_qimm   ; inline operand = 5
  $B4E8  BA                         UMOD
  $B4E9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B4EC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B4EF  B3                         PUSHL
  $B4F0  E9 B7 BD 02                CALL_abs_imm1          $BDB7 (ai_dispatch_action) {bytecode}, $02
  $B4F4  D8 F9 B4                   JUMPF_abs              $B4F9
  $B4F7  41                         LOADL_qimm   ; inline operand = 1
  $B4F8  CF                         RETURN
 >$B4F9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4FC  D0                         INC
  $B4FD  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B500  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B503  B3                         PUSHL
  $B504  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B507  B4                         POPR
  $B508  C6                         UCMPLT
  $B509  D7 E4 B4                   JUMPT_abs              $B4E4
  $B50C  40                         LOADL_qimm   ; inline operand = 0
  $B50D  CF                         RETURN

; ============================================================
; sub $B50E   (frame_off=-2, body @ $B513)
; ============================================================
  $B513  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B516  72                         ADD_qimm   ; inline operand = 2
  $B517  B0                         DEREF
  $B518  2B                         STORE_quick   ; inline operand = 11
  $B519  62                         PUSH_qimm   ; inline operand = 2
  $B51A  3B                         PUSH_quick   ; inline operand = 11
  $B51B  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $B51F  8B 50                      BYTE_LOADR_imm1        +80
  $B521  C9                         UCMPGE
  $B522  D8 2C B5                   JUMPF_abs              $B52C
  $B525  62                         PUSH_qimm   ; inline operand = 2
  $B526  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B52A  D0                         INC
  $B52B  CF                         RETURN
 >$B52C  40                         LOADL_qimm   ; inline operand = 0
  $B52D  CF                         RETURN

; ============================================================
; sub $B52E   (frame_off=-1, body @ $B533)
; ============================================================
  $B533  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B536  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B53A  D8 53 B5                   JUMPF_abs              $B553
  $B53D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B540  8F 10                      BYTE_ADD_imm1          +16
  $B542  D3                         BYTE_DEREF
  $B543  53                         LOADR_qimm   ; inline operand = 3
  $B544  DA                         AND
  $B545  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B548  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B54B  D8 53 B5                   JUMPF_abs              $B553
  $B54E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B551  D1                         DEC
  $B552  CF                         RETURN
 >$B553  AC 0E B5                   CALL_abs               $B50E (ai_charisma_action_count) {bytecode}
  $B556  CF                         RETURN

; ============================================================
; sub $B557   (frame_off=-3, body @ $B55C)
; ============================================================
  $B55C  40                         LOADL_qimm   ; inline operand = 0
  $B55D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B560  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $B563  2B                         STORE_quick   ; inline operand = 11
  $B564  D6 83 B5                   JUMP_abs               $B583
 >$B567  0B                         LOADL_quick   ; inline operand = 11
  $B568  B0                         DEREF
  $B569  D8 76 B5                   JUMPF_abs              $B576
  $B56C  0B                         LOADL_quick   ; inline operand = 11
  $B56D  78                         ADD_qimm   ; inline operand = 8
  $B56E  D3                         BYTE_DEREF
  $B56F  51                         LOADR_qimm   ; inline operand = 1
  $B570  C1                         CMPNE
  $B571  D8 76 B5                   JUMPF_abs              $B576
  $B574  41                         LOADL_qimm   ; inline operand = 1
  $B575  CF                         RETURN
 >$B576  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B579  D0                         INC
  $B57A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B57D  D1                         DEC
  $B57E  0B                         LOADL_quick   ; inline operand = 11
  $B57F  79                         ADD_qimm   ; inline operand = 9
  $B580  2B                         STORE_quick   ; inline operand = 11
  $B581  8F F7                      BYTE_ADD_imm1          -9
 >$B583  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B586  54                         LOADR_qimm   ; inline operand = 4
  $B587  C6                         UCMPLT
  $B588  D7 67 B5                   JUMPT_abs              $B567
  $B58B  40                         LOADL_qimm   ; inline operand = 0
  $B58C  CF                         RETURN

; ============================================================
; sub $B58D   (frame_off=-4, body @ $B592)
; ============================================================
  $B592  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $B595  D8 D1 B5                   JUMPF_abs              $B5D1
  $B598  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B59B  A6 07 78                   LOADR_abs              $7807 (province_turn_order)
  $B59E  C0                         CMPEQ
  $B59F  D8 D1 B5                   JUMPF_abs              $B5D1
  $B5A2  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B5A5  72                         ADD_qimm   ; inline operand = 2
  $B5A6  B0                         DEREF
  $B5A7  A6 2F 78                   LOADR_abs              $782F (active_record)
  $B5AA  C0                         CMPEQ
  $B5AB  D8 D1 B5                   JUMPF_abs              $B5D1
  $B5AE  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B5B1  61                         PUSH_qimm   ; inline operand = 1
  $B5B2  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B5B5  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B5B9  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B5BC  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B5BF  62                         PUSH_qimm   ; inline operand = 2
  $B5C0  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $B5C4  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B5C7  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B5CA  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B5CD  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
 >$B5D1  AC 14 9E                   CALL_abs               $9E14 {native}
  $B5D4  D8 D8 B5                   JUMPF_abs              $B5D8
  $B5D7  CF                         RETURN
 >$B5D8  8E 93 A6                   PUSH_imm2              $A693
  $B5DB  8E E3 00                   PUSH_imm2              $00E3
  $B5DE  62                         PUSH_qimm   ; inline operand = 2
  $B5DF  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B5E3  D8 EE B5                   JUMPF_abs              $B5EE
  $B5E6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B5E9  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $B5ED  CF                         RETURN
 >$B5EE  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5F1  72                         ADD_qimm   ; inline operand = 2
  $B5F2  B0                         DEREF
  $B5F3  A6 2C 78                   LOADR_abs              $782C (active_lord)
  $B5F6  C0                         CMPEQ
  $B5F7  D8 08 B6                   JUMPF_abs              $B608
  $B5FA  AC 20 A3                   CALL_abs               $A320 (ai_run_diplomacy_phase) {bytecode}
  $B5FD  D8 08 B6                   JUMPF_abs              $B608
  $B600  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B603  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $B607  CF                         RETURN
 >$B608  40                         LOADL_qimm   ; inline operand = 0
  $B609  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
  $B60C  AC 2E B5                   CALL_abs               $B52E (ai_select_action_set) {bytecode}
  $B60F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B612  40                         LOADL_qimm   ; inline operand = 0
  $B613  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B616  40                         LOADL_qimm   ; inline operand = 0
  $B617  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B61A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B61D  55                         LOADR_qimm   ; inline operand = 5
  $B61E  C6                         UCMPLT
  $B61F  D7 2A B6                   JUMPT_abs              $B62A
 >$B622  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B625  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $B629  CF                         RETURN
 >$B62A  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B62D  D7 4A B6                   JUMPT_abs              $B64A
  $B630  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B633  8F 13                      BYTE_ADD_imm1          +19
  $B635  D3                         BYTE_DEREF
  $B636  8C FF 00                   LOADR_imm2             $00FF
  $B639  C1                         CMPNE
  $B63A  D8 4A B6                   JUMPF_abs              $B64A
  $B63D  AC 97 B3                   CALL_abs               $B397 (ai_try_recruit_or_attack) {bytecode}
  $B640  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B643  41                         LOADL_qimm   ; inline operand = 1
  $B644  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B647  D6 64 B6                   JUMP_abs               $B664
 >$B64A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B64D  D0                         INC
  $B64E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B651  D1                         DEC
  $B652  D2                         LSHIFT1
  $B653  B3                         PUSHL
  $B654  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B657  5A                         LOADR_qimm   ; inline operand = 10
  $B658  B5                         MULT
  $B659  B4                         POPR
  $B65A  BB                         ADD
  $B65B  8C 8C BE                   LOADR_imm2             $BE8C
  $B65E  BB                         ADD
  $B65F  B0                         DEREF
  $B660  DD                         CALLPTR
  $B661  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B664  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $B667  51                         LOADR_qimm   ; inline operand = 1
  $B668  DA                         AND
  $B669  D8 9E B6                   JUMPF_abs              $B69E
  $B66C  AC E4 D1                   CALL_abs               $D1E4 (play_current_record_theme) {bytecode}
  $B66F  AC 38 9C                   CALL_abs               $9C38 (invoke_end_turn) {native}
  $B672  AC 57 B5                   CALL_abs               $B557 (any_officer_full_morale) {bytecode}
  $B675  D7 80 B6                   JUMPT_abs              $B680
  $B678  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $B67B  58                         LOADR_qimm   ; inline operand = 8
  $B67C  DA                         AND
  $B67D  D8 86 B6                   JUMPF_abs              $B686
 >$B680  AC B4 E0                   CALL_abs               $E0B4 (os_enter_mode_232) {bytecode}
  $B683  D6 8C B6                   JUMP_abs               $B68C
 >$B686  AC 4C B3                   CALL_abs               $B34C (resolve_battle_aftermath) {bytecode}
  $B689  AC 4C E0                   CALL_abs               $E04C (call_e00f_vm_saved) {bytecode}
 >$B68C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B68F  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
  $B693  8A FE 00                   LOADL_imm2             $00FE
  $B696  CD                         SWAP
  $B697  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $B69A  DA                         AND
  $B69B  A9 31 78                   BYTE_STORE_abs         $7831 (turn_phase_flags)
 >$B69E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B6A1  D7 22 B6                   JUMPT_abs              $B622
  $B6A4  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B6A7  E9 54 D5 02                CALL_abs_imm1          $D554 (is_field16_bit7) {bytecode}, $02
  $B6AB  D7 22 B6                   JUMPT_abs              $B622
  $B6AE  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B6B1  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B6B5  D7 BC B6                   JUMPT_abs              $B6BC
  $B6B8  41                         LOADL_qimm   ; inline operand = 1
  $B6B9  D6 BD B6                   JUMP_abs               $B6BD
 >$B6BC  40                         LOADL_qimm   ; inline operand = 0
 >$B6BD  D7 22 B6                   JUMPT_abs              $B622
  $B6C0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B6C3  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B6C7  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $B6CA  C1                         CMPNE
  $B6CB  D8 1A B6                   JUMPF_abs              $B61A
  $B6CE  D6 22 B6                   JUMP_abs               $B622

; ============================================================
; sub $B6D1   (frame_off=-3, body @ $B6D6)
; ============================================================
  $B6D6  AC 01 8F                   CALL_abs               $8F01 (is_officer_captive) {native}
  $B6D9  D8 F4 B6                   JUMPF_abs              $B6F4
  $B6DC  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B6DF  8F 15                      BYTE_ADD_imm1          +21
  $B6E1  D3                         BYTE_DEREF
  $B6E2  8B 32                      BYTE_LOADR_imm1        +50
  $B6E4  C6                         UCMPLT
  $B6E5  D7 F4 B6                   JUMPT_abs              $B6F4
  $B6E8  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B6EB  78                         ADD_qimm   ; inline operand = 8
  $B6EC  B0                         DEREF
  $B6ED  8C 90 01                   LOADR_imm2             $0190
  $B6F0  C6                         UCMPLT
  $B6F1  D8 F6 B6                   JUMPF_abs              $B6F6
 >$B6F4  40                         LOADL_qimm   ; inline operand = 0
  $B6F5  CF                         RETURN
 >$B6F6  40                         LOADL_qimm   ; inline operand = 0
  $B6F7  D6 51 B7                   JUMP_abs               $B751
 >$B6FA  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B6FD  E9 71 C3 02                CALL_abs_imm1          $C371 (calc_loyalty_pct_div) {bytecode}, $02
  $B701  8B 64                      BYTE_LOADR_imm1        +100
  $B703  C6                         UCMPLT
  $B704  D8 4D B7                   JUMPF_abs              $B74D
  $B707  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B70A  7E                         ADD_qimm   ; inline operand = 14
  $B70B  B0                         DEREF
  $B70C  B3                         PUSHL
  $B70D  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B710  7C                         ADD_qimm   ; inline operand = 12
  $B711  B0                         DEREF
  $B712  8B 64                      BYTE_LOADR_imm1        +100
  $B714  B5                         MULT
  $B715  B4                         POPR
  $B716  BC                         SUB
  $B717  8F 63                      BYTE_ADD_imm1          +99
  $B719  8B 64                      BYTE_LOADR_imm1        +100
  $B71B  B8                         UDIV
  $B71C  2B                         STORE_quick   ; inline operand = 11
  $B71D  0B                         LOADL_quick   ; inline operand = 11
  $B71E  50                         LOADR_qimm   ; inline operand = 0
  $B71F  C8                         UCMPGT
  $B720  D8 45 B7                   JUMPF_abs              $B745
  $B723  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B726  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B72A  3B                         PUSH_quick   ; inline operand = 11
  $B72B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B72E  78                         ADD_qimm   ; inline operand = 8
  $B72F  B4                         POPR
  $B730  B3                         PUSHL
  $B731  B0                         DEREF
  $B732  BC                         SUB
  $B733  B1                         POPSTORE
  $B734  8E 10 27                   PUSH_imm2              $2710
  $B737  0B                         LOADL_quick   ; inline operand = 11
  $B738  8B 64                      BYTE_LOADR_imm1        +100
  $B73A  B5                         MULT
  $B73B  B3                         PUSHL
  $B73C  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B73F  7E                         ADD_qimm   ; inline operand = 14
  $B740  B3                         PUSHL
  $B741  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
 >$B745  AC A0 9D                   CALL_abs               $9DA0 {native}
  $B748  D8 4D B7                   JUMPF_abs              $B74D
  $B74B  41                         LOADL_qimm   ; inline operand = 1
  $B74C  CF                         RETURN
 >$B74D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B750  D0                         INC
 >$B751  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B754  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B757  B3                         PUSHL
  $B758  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B75B  B4                         POPR
  $B75C  C7                         UCMPLE
  $B75D  D7 FA B6                   JUMPT_abs              $B6FA
  $B760  40                         LOADL_qimm   ; inline operand = 0
  $B761  CF                         RETURN

; ============================================================
; sub $B762   (frame_off=-4, body @ $B767)
; ============================================================
  $B767  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B76A  72                         ADD_qimm   ; inline operand = 2
  $B76B  D6 9C B7                   JUMP_abs               $B79C
 >$B76E  0B                         LOADL_quick   ; inline operand = 11
  $B76F  7C                         ADD_qimm   ; inline operand = 12
  $B770  B0                         DEREF
  $B771  2A                         STORE_quick   ; inline operand = 10
  $B772  AA 76 7D                   PUSH_abs               $7D76 (redistrib_total)
  $B775  A5 78 7D                   BYTE_LOADL_abs         $7D78
  $B778  B3                         PUSHL
  $B779  3A                         PUSH_quick   ; inline operand = 10
  $B77A  0B                         LOADL_quick   ; inline operand = 11
  $B77B  8F 10                      BYTE_ADD_imm1          +16
  $B77D  D3                         BYTE_DEREF
  $B77E  B3                         PUSHL
  $B77F  E9 0E E2 08                CALL_abs_imm1          $E20E (weighted_avg) {bytecode}, $08
  $B783  A9 78 7D                   BYTE_STORE_abs         $7D78
  $B786  0A                         LOADL_quick   ; inline operand = 10
  $B787  CD                         SWAP
  $B788  A4 76 7D                   LOADL_abs              $7D76 (redistrib_total)
  $B78B  BB                         ADD
  $B78C  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
  $B78F  0B                         LOADL_quick   ; inline operand = 11
  $B790  7C                         ADD_qimm   ; inline operand = 12
  $B791  B3                         PUSHL
  $B792  40                         LOADL_qimm   ; inline operand = 0
  $B793  B1                         POPSTORE
  $B794  0B                         LOADL_quick   ; inline operand = 11
  $B795  8F 10                      BYTE_ADD_imm1          +16
  $B797  B3                         PUSHL
  $B798  89 64                      BYTE_LOADL_imm1        +100
  $B79A  D4                         BYTE_POPSTORE
  $B79B  0B                         LOADL_quick   ; inline operand = 11
 >$B79C  B0                         DEREF
  $B79D  2B                         STORE_quick   ; inline operand = 11
  $B79E  0B                         LOADL_quick   ; inline operand = 11
  $B79F  D7 6E B7                   JUMPT_abs              $B76E
  $B7A2  A4 76 7D                   LOADL_abs              $7D76 (redistrib_total)
  $B7A5  50                         LOADR_qimm   ; inline operand = 0
  $B7A6  C8                         UCMPGT
  $B7A7  CF                         RETURN

; ============================================================
; sub $B7A8   (frame_off=-5, body @ $B7AD)
; ============================================================
  $B7AD  A4 76 7D                   LOADL_abs              $7D76 (redistrib_total)
  $B7B0  D7 CD B7                   JUMPT_abs              $B7CD
  $B7B3  8D 64                      BYTE_PUSH_imm1         +100
  $B7B5  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B7B9  8B 21                      BYTE_LOADR_imm1        +33
  $B7BB  C6                         UCMPLT
  $B7BC  D8 C3 B7                   JUMPF_abs              $B7C3
  $B7BF  41                         LOADL_qimm   ; inline operand = 1
  $B7C0  D6 C4 B7                   JUMP_abs               $B7C4
 >$B7C3  40                         LOADL_qimm   ; inline operand = 0
 >$B7C4  D8 C9 B7                   JUMPF_abs              $B7C9
  $B7C7  40                         LOADL_qimm   ; inline operand = 0
  $B7C8  CF                         RETURN
 >$B7C9  40                         LOADL_qimm   ; inline operand = 0
  $B7CA  A9 78 7D                   BYTE_STORE_abs         $7D78
 >$B7CD  AC 62 B7                   CALL_abs               $B762 (sum_officer_troops_morale) {bytecode}
  $B7D0  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B7D3  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B7D7  62                         PUSH_qimm   ; inline operand = 2
  $B7D8  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
  $B7DC  65                         PUSH_qimm   ; inline operand = 5
  $B7DD  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
  $B7E1  89 3C                      BYTE_LOADL_imm1        +60
  $B7E3  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B7E6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B7E9  72                         ADD_qimm   ; inline operand = 2
  $B7EA  D6 33 B8                   JUMP_abs               $B833
 >$B7ED  0B                         LOADL_quick   ; inline operand = 11
  $B7EE  B0                         DEREF
  $B7EF  D7 F7 B7                   JUMPT_abs              $B7F7
  $B7F2  89 64                      BYTE_LOADL_imm1        +100
  $B7F4  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B7F7  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B7FA  B3                         PUSHL
  $B7FB  AA 76 7D                   PUSH_abs               $7D76 (redistrib_total)
  $B7FE  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $B802  B3                         PUSHL
  $B803  8D 64                      BYTE_PUSH_imm1         +100
  $B805  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B809  2A                         STORE_quick   ; inline operand = 10
  $B80A  0B                         LOADL_quick   ; inline operand = 11
  $B80B  8F 10                      BYTE_ADD_imm1          +16
  $B80D  B3                         PUSHL
  $B80E  A5 78 7D                   BYTE_LOADL_abs         $7D78
  $B811  D4                         BYTE_POPSTORE
  $B812  0B                         LOADL_quick   ; inline operand = 11
  $B813  7C                         ADD_qimm   ; inline operand = 12
  $B814  B3                         PUSHL
  $B815  0A                         LOADL_quick   ; inline operand = 10
  $B816  B1                         POPSTORE
  $B817  0A                         LOADL_quick   ; inline operand = 10
  $B818  CD                         SWAP
  $B819  A4 76 7D                   LOADL_abs              $7D76 (redistrib_total)
  $B81C  BC                         SUB
  $B81D  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
  $B820  0A                         LOADL_quick   ; inline operand = 10
  $B821  8B 64                      BYTE_LOADR_imm1        +100
  $B823  C6                         UCMPLT
  $B824  D8 32 B8                   JUMPF_abs              $B832
  $B827  8D 64                      BYTE_PUSH_imm1         +100
  $B829  6A                         PUSH_qimm   ; inline operand = 10
  $B82A  DE FB FF                   LEAL_far               $FFFB
  $B82D  B3                         PUSHL
  $B82E  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$B832  0B                         LOADL_quick   ; inline operand = 11
 >$B833  B0                         DEREF
  $B834  2B                         STORE_quick   ; inline operand = 11
  $B835  A4 76 7D                   LOADL_abs              $7D76 (redistrib_total)
  $B838  50                         LOADR_qimm   ; inline operand = 0
  $B839  C8                         UCMPGT
  $B83A  D8 41 B8                   JUMPF_abs              $B841
  $B83D  0B                         LOADL_quick   ; inline operand = 11
  $B83E  D7 ED B7                   JUMPT_abs              $B7ED
 >$B841  AC 14 9E                   CALL_abs               $9E14 {native}
  $B844  CF                         RETURN

; ============================================================
; sub $B845   (frame_off=-6, body @ $B84A)
; ============================================================
  $B84A  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B84D  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B851  2A                         STORE_quick   ; inline operand = 10
  $B852  65                         PUSH_qimm   ; inline operand = 5
  $B853  62                         PUSH_qimm   ; inline operand = 2
  $B854  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B857  7A                         ADD_qimm   ; inline operand = 10
  $B858  B0                         DEREF
  $B859  B3                         PUSHL
  $B85A  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $B85E  29                         STORE_quick   ; inline operand = 9
  $B85F  0A                         LOADL_quick   ; inline operand = 10
  $B860  19                         LOADR_quick   ; inline operand = 9
  $B861  C8                         UCMPGT
  $B862  D8 67 B8                   JUMPF_abs              $B867
  $B865  40                         LOADL_qimm   ; inline operand = 0
  $B866  CF                         RETURN
 >$B867  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B86A  7C                         ADD_qimm   ; inline operand = 12
  $B86B  B0                         DEREF
  $B86C  B3                         PUSHL
  $B86D  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B871  5A                         LOADR_qimm   ; inline operand = 10
  $B872  B5                         MULT
  $B873  B3                         PUSHL
  $B874  0A                         LOADL_quick   ; inline operand = 10
  $B875  B4                         POPR
  $B876  C8                         UCMPGT
  $B877  D8 98 B8                   JUMPF_abs              $B898
  $B87A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B87D  8F 14                      BYTE_ADD_imm1          +20
  $B87F  D3                         BYTE_DEREF
  $B880  55                         LOADR_qimm   ; inline operand = 5
  $B881  B8                         UDIV
  $B882  B3                         PUSHL
  $B883  8D 64                      BYTE_PUSH_imm1         +100
  $B885  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B889  B4                         POPR
  $B88A  C6                         UCMPLT
  $B88B  D8 92 B8                   JUMPF_abs              $B892
  $B88E  41                         LOADL_qimm   ; inline operand = 1
  $B88F  D6 93 B8                   JUMP_abs               $B893
 >$B892  40                         LOADL_qimm   ; inline operand = 0
 >$B893  D7 98 B8                   JUMPT_abs              $B898
  $B896  40                         LOADL_qimm   ; inline operand = 0
  $B897  CF                         RETURN
 >$B898  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B89B  78                         ADD_qimm   ; inline operand = 8
  $B89C  B0                         DEREF
  $B89D  5F                         LOADR_qimm   ; inline operand = 15
  $B89E  B8                         UDIV
  $B89F  B3                         PUSHL
  $B8A0  8E DF B4                   PUSH_imm2              $B4DF
  $B8A3  8E E3 00                   PUSH_imm2              $00E3
  $B8A6  62                         PUSH_qimm   ; inline operand = 2
  $B8A7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B8AB  B3                         PUSHL
  $B8AC  0A                         LOADL_quick   ; inline operand = 10
  $B8AD  D2                         LSHIFT1
  $B8AE  B3                         PUSHL
  $B8AF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B8B2  7A                         ADD_qimm   ; inline operand = 10
  $B8B3  B0                         DEREF
  $B8B4  B4                         POPR
  $B8B5  BC                         SUB
  $B8B6  B3                         PUSHL
  $B8B7  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B8BB  B3                         PUSHL
  $B8BC  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B8C0  2B                         STORE_quick   ; inline operand = 11
  $B8C1  0B                         LOADL_quick   ; inline operand = 11
  $B8C2  5A                         LOADR_qimm   ; inline operand = 10
  $B8C3  C8                         UCMPGT
  $B8C4  D8 DF B8                   JUMPF_abs              $B8DF
  $B8C7  3B                         PUSH_quick   ; inline operand = 11
  $B8C8  8E 9C B5                   PUSH_imm2              $B59C
  $B8CB  8E E3 00                   PUSH_imm2              $00E3
  $B8CE  62                         PUSH_qimm   ; inline operand = 2
  $B8CF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B8D3  0B                         LOADL_quick   ; inline operand = 11
  $B8D4  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
  $B8D7  4A                         LOADL_qimm   ; inline operand = 10
  $B8D8  A9 78 7D                   BYTE_STORE_abs         $7D78
  $B8DB  AC A8 B7                   CALL_abs               $B7A8 (ai_redistribute_troops) {bytecode}
  $B8DE  CF                         RETURN
 >$B8DF  40                         LOADL_qimm   ; inline operand = 0
  $B8E0  CF                         RETURN

; ============================================================
; sub $B8E1   (frame_off=-1, body @ $B8E6)
; ============================================================
  $B8E6  40                         LOADL_qimm   ; inline operand = 0
  $B8E7  D6 17 B9                   JUMP_abs               $B917
 >$B8EA  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B8ED  8F 10                      BYTE_ADD_imm1          +16
  $B8EF  D3                         BYTE_DEREF
  $B8F0  8B 64                      BYTE_LOADR_imm1        +100
  $B8F2  C6                         UCMPLT
  $B8F3  D8 0B B9                   JUMPF_abs              $B90B
  $B8F6  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B8F9  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B8FD  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B900  8E 53 B5                   PUSH_imm2              $B553
  $B903  8E E3 00                   PUSH_imm2              $00E3
  $B906  62                         PUSH_qimm   ; inline operand = 2
  $B907  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B90B  AC A0 9D                   CALL_abs               $9DA0 {native}
  $B90E  D8 13 B9                   JUMPF_abs              $B913
  $B911  41                         LOADL_qimm   ; inline operand = 1
  $B912  CF                         RETURN
 >$B913  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B916  D0                         INC
 >$B917  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B91A  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B91D  B3                         PUSHL
  $B91E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B921  B4                         POPR
  $B922  C7                         UCMPLE
  $B923  D7 EA B8                   JUMPT_abs              $B8EA
  $B926  40                         LOADL_qimm   ; inline operand = 0
  $B927  CF                         RETURN

; ============================================================
; sub $B928   (frame_off=-3, body @ $B92D)
; ============================================================
  $B92D  0C                         LOADL_quick   ; inline operand = 12
  $B92E  74                         ADD_qimm   ; inline operand = 4
  $B92F  D3                         BYTE_DEREF
  $B930  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B933  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B936  72                         ADD_qimm   ; inline operand = 2
  $B937  D6 4A B9                   JUMP_abs               $B94A
 >$B93A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B93D  B3                         PUSHL
  $B93E  0B                         LOADL_quick   ; inline operand = 11
  $B93F  74                         ADD_qimm   ; inline operand = 4
  $B940  D3                         BYTE_DEREF
  $B941  D0                         INC
  $B942  B4                         POPR
  $B943  C6                         UCMPLT
  $B944  D8 49 B9                   JUMPF_abs              $B949
  $B947  0B                         LOADL_quick   ; inline operand = 11
  $B948  CF                         RETURN
 >$B949  0B                         LOADL_quick   ; inline operand = 11
 >$B94A  B0                         DEREF
  $B94B  2B                         STORE_quick   ; inline operand = 11
  $B94C  0B                         LOADL_quick   ; inline operand = 11
  $B94D  D7 3A B9                   JUMPT_abs              $B93A
  $B950  40                         LOADL_qimm   ; inline operand = 0
  $B951  CF                         RETURN

; ============================================================
; sub $B952   (frame_off=-4, body @ $B957)
; ============================================================
  $B957  8D 64                      BYTE_PUSH_imm1         +100
  $B959  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B95D  8B 5A                      BYTE_LOADR_imm1        +90
  $B95F  C6                         UCMPLT
  $B960  D8 67 B9                   JUMPF_abs              $B967
  $B963  41                         LOADL_qimm   ; inline operand = 1
  $B964  D6 68 B9                   JUMP_abs               $B968
 >$B967  40                         LOADL_qimm   ; inline operand = 0
 >$B968  D8 6D B9                   JUMPF_abs              $B96D
  $B96B  40                         LOADL_qimm   ; inline operand = 0
  $B96C  CF                         RETURN
 >$B96D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B970  74                         ADD_qimm   ; inline operand = 4
  $B971  B0                         DEREF
  $B972  2B                         STORE_quick   ; inline operand = 11
  $B973  D7 78 B9                   JUMPT_abs              $B978
  $B976  40                         LOADL_qimm   ; inline operand = 0
  $B977  CF                         RETURN
 >$B978  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B97B  3B                         PUSH_quick   ; inline operand = 11
  $B97C  E9 6A D5 04                CALL_abs_imm1          $D56A (list_contains) {bytecode}, $04
  $B980  D8 8C B9                   JUMPF_abs              $B98C
  $B983  3B                         PUSH_quick   ; inline operand = 11
  $B984  E9 28 B9 02                CALL_abs_imm1          $B928 (find_weaker_officer) {bytecode}, $02
  $B988  2A                         STORE_quick   ; inline operand = 10
  $B989  D7 8E B9                   JUMPT_abs              $B98E
 >$B98C  40                         LOADL_qimm   ; inline operand = 0
  $B98D  CF                         RETURN
 >$B98E  0A                         LOADL_quick   ; inline operand = 10
  $B98F  74                         ADD_qimm   ; inline operand = 4
  $B990  B3                         PUSHL
  $B991  D3                         BYTE_DEREF
  $B992  D0                         INC
  $B993  D4                         BYTE_POPSTORE
  $B994  AC 14 9E                   CALL_abs               $9E14 {native}
  $B997  CF                         RETURN

; ============================================================
; sub $B998   (frame_off=-2, body @ $B99D)
; ============================================================
  $B99D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B9A0  72                         ADD_qimm   ; inline operand = 2
  $B9A1  B0                         DEREF
  $B9A2  2B                         STORE_quick   ; inline operand = 11
  $B9A3  3B                         PUSH_quick   ; inline operand = 11
  $B9A4  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B9A8  D8 AE B9                   JUMPF_abs              $B9AE
 >$B9AB  0B                         LOADL_quick   ; inline operand = 11
  $B9AC  B0                         DEREF
  $B9AD  2B                         STORE_quick   ; inline operand = 11
 >$B9AE  0B                         LOADL_quick   ; inline operand = 11
  $B9AF  D7 B4 B9                   JUMPT_abs              $B9B4
  $B9B2  40                         LOADL_qimm   ; inline operand = 0
  $B9B3  CF                         RETURN
 >$B9B4  0B                         LOADL_quick   ; inline operand = 11
  $B9B5  78                         ADD_qimm   ; inline operand = 8
  $B9B6  D3                         BYTE_DEREF
  $B9B7  8B 64                      BYTE_LOADR_imm1        +100
  $B9B9  C0                         CMPEQ
  $B9BA  D7 AB B9                   JUMPT_abs              $B9AB
  $B9BD  3B                         PUSH_quick   ; inline operand = 11
  $B9BE  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $B9C2  51                         LOADR_qimm   ; inline operand = 1
  $B9C3  C0                         CMPEQ
  $B9C4  D7 E3 B9                   JUMPT_abs              $B9E3
  $B9C7  0B                         LOADL_quick   ; inline operand = 11
  $B9C8  78                         ADD_qimm   ; inline operand = 8
  $B9C9  D3                         BYTE_DEREF
  $B9CA  B3                         PUSHL
  $B9CB  89 78                      BYTE_LOADL_imm1        +120
  $B9CD  B4                         POPR
  $B9CE  BC                         SUB
  $B9CF  B3                         PUSHL
  $B9D0  8D 64                      BYTE_PUSH_imm1         +100
  $B9D2  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B9D6  B4                         POPR
  $B9D7  C6                         UCMPLT
  $B9D8  D8 DF B9                   JUMPF_abs              $B9DF
  $B9DB  41                         LOADL_qimm   ; inline operand = 1
  $B9DC  D6 E0 B9                   JUMP_abs               $B9E0
 >$B9DF  40                         LOADL_qimm   ; inline operand = 0
 >$B9E0  D8 AB B9                   JUMPF_abs              $B9AB
 >$B9E3  0B                         LOADL_quick   ; inline operand = 11
  $B9E4  CF                         RETURN

; ============================================================
; sub $B9E5   (frame_off=-4, body @ $B9EA)
; ============================================================
  $B9EA  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B9ED  72                         ADD_qimm   ; inline operand = 2
  $B9EE  B0                         DEREF
  $B9EF  B3                         PUSHL
  $B9F0  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $B9F4  D7 F9 B9                   JUMPT_abs              $B9F9
  $B9F7  40                         LOADL_qimm   ; inline operand = 0
  $B9F8  CF                         RETURN
 >$B9F9  AC 98 B9                   CALL_abs               $B998 (ai_pick_disloyal_officer) {bytecode}
  $B9FC  2B                         STORE_quick   ; inline operand = 11
  $B9FD  D8 72 BA                   JUMPF_abs              $BA72
  $BA00  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA03  8F 17                      BYTE_ADD_imm1          +23
  $BA05  D3                         BYTE_DEREF
  $BA06  50                         LOADR_qimm   ; inline operand = 0
  $BA07  C8                         UCMPGT
  $BA08  D8 43 BA                   JUMPF_abs              $BA43
  $BA0B  40                         LOADL_qimm   ; inline operand = 0
  $BA0C  2A                         STORE_quick   ; inline operand = 10
 >$BA0D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA10  72                         ADD_qimm   ; inline operand = 2
  $BA11  B0                         DEREF
  $BA12  B3                         PUSHL
  $BA13  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BA17  8D 64                      BYTE_PUSH_imm1         +100
  $BA19  3A                         PUSH_quick   ; inline operand = 10
  $BA1A  3B                         PUSH_quick   ; inline operand = 11
  $BA1B  E9 15 90 04                CALL_abs_imm1          $9015 (calc_develop_effect) {native}, $04
  $BA1F  B3                         PUSHL
  $BA20  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $BA23  B3                         PUSHL
  $BA24  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $BA28  B4                         POPR
  $BA29  BB                         ADD
  $BA2A  D0                         INC
  $BA2B  B3                         PUSHL
  $BA2C  0B                         LOADL_quick   ; inline operand = 11
  $BA2D  78                         ADD_qimm   ; inline operand = 8
  $BA2E  B3                         PUSHL
  $BA2F  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $BA33  0A                         LOADL_quick   ; inline operand = 10
  $BA34  D7 68 BA                   JUMPT_abs              $BA68
  $BA37  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA3A  8F 17                      BYTE_ADD_imm1          +23
  $BA3C  B3                         PUSHL
  $BA3D  D3                         BYTE_DEREF
  $BA3E  D1                         DEC
  $BA3F  D4                         BYTE_POPSTORE
  $BA40  D6 72 BA                   JUMP_abs               $BA72
 >$BA43  8D 64                      BYTE_PUSH_imm1         +100
  $BA45  0B                         LOADL_quick   ; inline operand = 11
  $BA46  78                         ADD_qimm   ; inline operand = 8
  $BA47  D3                         BYTE_DEREF
  $BA48  B3                         PUSHL
  $BA49  89 64                      BYTE_LOADL_imm1        +100
  $BA4B  B4                         POPR
  $BA4C  BC                         SUB
  $BA4D  55                         LOADR_qimm   ; inline operand = 5
  $BA4E  B5                         MULT
  $BA4F  B3                         PUSHL
  $BA50  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA53  78                         ADD_qimm   ; inline operand = 8
  $BA54  B0                         DEREF
  $BA55  B3                         PUSHL
  $BA56  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BA5A  B3                         PUSHL
  $BA5B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BA5F  2A                         STORE_quick   ; inline operand = 10
  $BA60  0A                         LOADL_quick   ; inline operand = 10
  $BA61  5A                         LOADR_qimm   ; inline operand = 10
  $BA62  C6                         UCMPLT
  $BA63  D8 0D BA                   JUMPF_abs              $BA0D
  $BA66  40                         LOADL_qimm   ; inline operand = 0
  $BA67  CF                         RETURN
 >$BA68  3A                         PUSH_quick   ; inline operand = 10
  $BA69  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA6C  78                         ADD_qimm   ; inline operand = 8
  $BA6D  B4                         POPR
  $BA6E  B3                         PUSHL
  $BA6F  B0                         DEREF
  $BA70  BC                         SUB
  $BA71  B1                         POPSTORE
 >$BA72  AC 14 9E                   CALL_abs               $9E14 {native}
  $BA75  CF                         RETURN

; ============================================================
; sub $BA76   (frame_off=-6, body @ $BA7B)
; ============================================================
  $BA7B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BA7E  76                         ADD_qimm   ; inline operand = 6
  $BA7F  B0                         DEREF
  $BA80  D8 F2 BA                   JUMPF_abs              $BAF2
  $BA83  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BA86  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BA8A  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BA8D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BA90  E9 20 87 04                CALL_abs_imm1          $8720 (score_market) {native}, $04
  $BA94  B3                         PUSHL
  $BA95  8D 64                      BYTE_PUSH_imm1         +100
  $BA97  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BA9B  B4                         POPR
  $BA9C  C6                         UCMPLT
  $BA9D  D8 A4 BA                   JUMPF_abs              $BAA4
  $BAA0  41                         LOADL_qimm   ; inline operand = 1
  $BAA1  D6 A5 BA                   JUMP_abs               $BAA5
 >$BAA4  40                         LOADL_qimm   ; inline operand = 0
 >$BAA5  D8 EE BA                   JUMPF_abs              $BAEE
  $BAA8  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BAAB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BAAE  8E B8 B4                   PUSH_imm2              $B4B8
  $BAB1  8E E3 00                   PUSH_imm2              $00E3
  $BAB4  62                         PUSH_qimm   ; inline operand = 2
  $BAB5  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BAB9  2B                         STORE_quick   ; inline operand = 11
  $BABA  0B                         LOADL_quick   ; inline operand = 11
  $BABB  B0                         DEREF
  $BABC  2A                         STORE_quick   ; inline operand = 10
  $BABD  3B                         PUSH_quick   ; inline operand = 11
  $BABE  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BAC1  76                         ADD_qimm   ; inline operand = 6
  $BAC2  B0                         DEREF
  $BAC3  B3                         PUSHL
  $BAC4  8E C7 BA                   PUSH_imm2              $BAC7
  $BAC7  8E E0 00                   PUSH_imm2              $00E0
  $BACA  62                         PUSH_qimm   ; inline operand = 2
  $BACB  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BACF  29                         STORE_quick   ; inline operand = 9
  $BAD0  09                         LOADL_quick   ; inline operand = 9
  $BAD1  D7 DC BA                   JUMPT_abs              $BADC
  $BAD4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BAD7  76                         ADD_qimm   ; inline operand = 6
  $BAD8  B3                         PUSHL
  $BAD9  D6 DD BA                   JUMP_abs               $BADD
 >$BADC  39                         PUSH_quick   ; inline operand = 9
 >$BADD  0A                         LOADL_quick   ; inline operand = 10
  $BADE  B1                         POPSTORE
  $BADF  3B                         PUSH_quick   ; inline operand = 11
  $BAE0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BAE3  8E 84 A7                   PUSH_imm2              $A784
  $BAE6  8E E0 00                   PUSH_imm2              $00E0
  $BAE9  62                         PUSH_qimm   ; inline operand = 2
  $BAEA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$BAEE  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BAF1  CF                         RETURN
 >$BAF2  40                         LOADL_qimm   ; inline operand = 0
  $BAF3  CF                         RETURN

; ============================================================
; sub $BAF4   (frame_off=-2, body @ $BAF9)
; ============================================================
  $BAF9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BAFC  74                         ADD_qimm   ; inline operand = 4
  $BAFD  B0                         DEREF
  $BAFE  D8 3A BB                   JUMPF_abs              $BB3A
  $BB01  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB04  74                         ADD_qimm   ; inline operand = 4
  $BB05  B0                         DEREF
  $BB06  2B                         STORE_quick   ; inline operand = 11
  $BB07  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BB0A  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BB0E  63                         PUSH_qimm   ; inline operand = 3
  $BB0F  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BB12  3B                         PUSH_quick   ; inline operand = 11
  $BB13  E9 44 88 06                CALL_abs_imm1          $8844 (score_reward_officer) {native}, $06
  $BB17  B3                         PUSHL
  $BB18  8D 64                      BYTE_PUSH_imm1         +100
  $BB1A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BB1E  B4                         POPR
  $BB1F  C6                         UCMPLT
  $BB20  D8 27 BB                   JUMPF_abs              $BB27
  $BB23  41                         LOADL_qimm   ; inline operand = 1
  $BB24  D6 28 BB                   JUMP_abs               $BB28
 >$BB27  40                         LOADL_qimm   ; inline operand = 0
 >$BB28  D8 36 BB                   JUMPF_abs              $BB36
  $BB2B  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BB2E  3B                         PUSH_quick   ; inline operand = 11
  $BB2F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BB32  E9 A3 93 06                CALL_abs_imm1          $93A3 (apply_recruit_result) {native}, $06
 >$BB36  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BB39  CF                         RETURN
 >$BB3A  40                         LOADL_qimm   ; inline operand = 0
  $BB3B  CF                         RETURN

; ============================================================
; sub $BB3C   (frame_off=-1, body @ $BB41)
; ============================================================
  $BB41  AC 01 8F                   CALL_abs               $8F01 (is_officer_captive) {native}
  $BB44  D8 65 BB                   JUMPF_abs              $BB65
  $BB47  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB4A  8F 17                      BYTE_ADD_imm1          +23
  $BB4C  D3                         BYTE_DEREF
  $BB4D  53                         LOADR_qimm   ; inline operand = 3
  $BB4E  B8                         UDIV
  $BB4F  8F 3C                      BYTE_ADD_imm1          +60
  $BB51  B3                         PUSHL
  $BB52  8D 64                      BYTE_PUSH_imm1         +100
  $BB54  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BB58  B4                         POPR
  $BB59  C6                         UCMPLT
  $BB5A  D8 61 BB                   JUMPF_abs              $BB61
  $BB5D  41                         LOADL_qimm   ; inline operand = 1
  $BB5E  D6 62 BB                   JUMP_abs               $BB62
 >$BB61  40                         LOADL_qimm   ; inline operand = 0
 >$BB62  D8 67 BB                   JUMPF_abs              $BB67
 >$BB65  40                         LOADL_qimm   ; inline operand = 0
  $BB66  CF                         RETURN
 >$BB67  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB6A  78                         ADD_qimm   ; inline operand = 8
  $BB6B  B0                         DEREF
  $BB6C  8C F4 01                   LOADR_imm2             $01F4
  $BB6F  C8                         UCMPGT
  $BB70  D8 D0 BB                   JUMPF_abs              $BBD0
  $BB73  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB76  8F 14                      BYTE_ADD_imm1          +20
  $BB78  D3                         BYTE_DEREF
  $BB79  8B 46                      BYTE_LOADR_imm1        +70
  $BB7B  C8                         UCMPGT
  $BB7C  D8 D0 BB                   JUMPF_abs              $BBD0
  $BB7F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB82  78                         ADD_qimm   ; inline operand = 8
  $BB83  B0                         DEREF
  $BB84  8B 32                      BYTE_LOADR_imm1        +50
  $BB86  B6                         SDIV
  $BB87  B3                         PUSHL
  $BB88  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $BB8C  B3                         PUSHL
  $BB8D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB90  8F 17                      BYTE_ADD_imm1          +23
  $BB92  D3                         BYTE_DEREF
  $BB93  B3                         PUSHL
  $BB94  89 64                      BYTE_LOADL_imm1        +100
  $BB96  B4                         POPR
  $BB97  BC                         SUB
  $BB98  B3                         PUSHL
  $BB99  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BB9D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BBA0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBA3  50                         LOADR_qimm   ; inline operand = 0
  $BBA4  C8                         UCMPGT
  $BBA5  D8 D0 BB                   JUMPF_abs              $BBD0
  $BBA8  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BBAB  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BBAF  A3 FF FF                   BYTE_PUSH_far          $FFFF
  $BBB2  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BBB5  8F 17                      BYTE_ADD_imm1          +23
  $BBB7  B4                         POPR
  $BBB8  B3                         PUSHL
  $BBB9  D3                         BYTE_DEREF
  $BBBA  BB                         ADD
  $BBBB  D4                         BYTE_POPSTORE
  $BBBC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BBBF  8B 64                      BYTE_LOADR_imm1        +100
  $BBC1  B5                         MULT
  $BBC2  B3                         PUSHL
  $BBC3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BBC6  78                         ADD_qimm   ; inline operand = 8
  $BBC7  B4                         POPR
  $BBC8  B3                         PUSHL
  $BBC9  B0                         DEREF
  $BBCA  BC                         SUB
  $BBCB  B1                         POPSTORE
  $BBCC  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BBCF  CF                         RETURN
 >$BBD0  40                         LOADL_qimm   ; inline operand = 0
  $BBD1  CF                         RETURN

; ============================================================
; sub $BBD2   (frame_off=-4, body @ $BBD7)
; ============================================================
  $BBD7  AC 01 8F                   CALL_abs               $8F01 (is_officer_captive) {native}
  $BBDA  D7 DF BB                   JUMPT_abs              $BBDF
  $BBDD  40                         LOADL_qimm   ; inline operand = 0
  $BBDE  CF                         RETURN
 >$BBDF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BBE2  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $BBE6  B3                         PUSHL
  $BBE7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BBEA  7A                         ADD_qimm   ; inline operand = 10
  $BBEB  B0                         DEREF
  $BBEC  55                         LOADR_qimm   ; inline operand = 5
  $BBED  B8                         UDIV
  $BBEE  B4                         POPR
  $BBEF  C8                         UCMPGT
  $BBF0  D8 50 BC                   JUMPF_abs              $BC50
  $BBF3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BBF6  7A                         ADD_qimm   ; inline operand = 10
  $BBF7  B0                         DEREF
  $BBF8  52                         LOADR_qimm   ; inline operand = 2
  $BBF9  BE                         URSHIFT
  $BBFA  2B                         STORE_quick   ; inline operand = 11
  $BBFB  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BBFE  8F 18                      BYTE_ADD_imm1          +24
  $BC00  D3                         BYTE_DEREF
  $BC01  B3                         PUSHL
  $BC02  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC05  78                         ADD_qimm   ; inline operand = 8
  $BC06  B0                         DEREF
  $BC07  B3                         PUSHL
  $BC08  8A 30 75                   LOADL_imm2             $7530
  $BC0B  B4                         POPR
  $BC0C  BC                         SUB
  $BC0D  B3                         PUSHL
  $BC0E  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $BC12  2A                         STORE_quick   ; inline operand = 10
  $BC13  0B                         LOADL_quick   ; inline operand = 11
  $BC14  1A                         LOADR_quick   ; inline operand = 10
  $BC15  C8                         UCMPGT
  $BC16  D8 1B BC                   JUMPF_abs              $BC1B
  $BC19  0A                         LOADL_quick   ; inline operand = 10
  $BC1A  2B                         STORE_quick   ; inline operand = 11
 >$BC1B  0B                         LOADL_quick   ; inline operand = 11
  $BC1C  8C C8 00                   LOADR_imm2             $00C8
  $BC1F  C8                         UCMPGT
  $BC20  D8 50 BC                   JUMPF_abs              $BC50
  $BC23  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BC26  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BC2A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC2D  8F 18                      BYTE_ADD_imm1          +24
  $BC2F  D3                         BYTE_DEREF
  $BC30  B3                         PUSHL
  $BC31  8D 64                      BYTE_PUSH_imm1         +100
  $BC33  3B                         PUSH_quick   ; inline operand = 11
  $BC34  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $BC38  B3                         PUSHL
  $BC39  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC3C  78                         ADD_qimm   ; inline operand = 8
  $BC3D  B4                         POPR
  $BC3E  B3                         PUSHL
  $BC3F  B0                         DEREF
  $BC40  BB                         ADD
  $BC41  B1                         POPSTORE
  $BC42  3B                         PUSH_quick   ; inline operand = 11
  $BC43  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC46  7A                         ADD_qimm   ; inline operand = 10
  $BC47  B4                         POPR
  $BC48  B3                         PUSHL
  $BC49  B0                         DEREF
  $BC4A  BC                         SUB
  $BC4B  B1                         POPSTORE
  $BC4C  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BC4F  CF                         RETURN
 >$BC50  40                         LOADL_qimm   ; inline operand = 0
  $BC51  CF                         RETURN

; ============================================================
; sub $BC52   (frame_off=-6, body @ $BC57)
; ============================================================
  $BC57  63                         PUSH_qimm   ; inline operand = 3
  $BC58  62                         PUSH_qimm   ; inline operand = 2
  $BC59  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC5C  7A                         ADD_qimm   ; inline operand = 10
  $BC5D  B0                         DEREF
  $BC5E  B3                         PUSHL
  $BC5F  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $BC63  2B                         STORE_quick   ; inline operand = 11
  $BC64  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BC67  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $BC6B  2A                         STORE_quick   ; inline operand = 10
  $BC6C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC6F  8F 15                      BYTE_ADD_imm1          +21
  $BC71  D3                         BYTE_DEREF
  $BC72  8B 64                      BYTE_LOADR_imm1        +100
  $BC74  C6                         UCMPLT
  $BC75  D8 CF BC                   JUMPF_abs              $BCCF
  $BC78  0A                         LOADL_quick   ; inline operand = 10
  $BC79  8F 14                      BYTE_ADD_imm1          +20
  $BC7B  B3                         PUSHL
  $BC7C  0B                         LOADL_quick   ; inline operand = 11
  $BC7D  B4                         POPR
  $BC7E  C8                         UCMPGT
  $BC7F  D8 CF BC                   JUMPF_abs              $BCCF
  $BC82  0B                         LOADL_quick   ; inline operand = 11
  $BC83  1A                         LOADR_quick   ; inline operand = 10
  $BC84  BC                         SUB
  $BC85  B3                         PUSHL
  $BC86  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BC89  8F 15                      BYTE_ADD_imm1          +21
  $BC8B  D3                         BYTE_DEREF
  $BC8C  B3                         PUSHL
  $BC8D  89 78                      BYTE_LOADL_imm1        +120
  $BC8F  B4                         POPR
  $BC90  BC                         SUB
  $BC91  B3                         PUSHL
  $BC92  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BC96  B3                         PUSHL
  $BC97  8D 64                      BYTE_PUSH_imm1         +100
  $BC99  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BC9D  29                         STORE_quick   ; inline operand = 9
  $BC9E  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BCA1  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BCA5  8D 64                      BYTE_PUSH_imm1         +100
  $BCA7  39                         PUSH_quick   ; inline operand = 9
  $BCA8  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BCAB  8E 6E B4                   PUSH_imm2              $B46E
  $BCAE  8E E3 00                   PUSH_imm2              $00E3
  $BCB1  62                         PUSH_qimm   ; inline operand = 2
  $BCB2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $BCB6  B3                         PUSHL
  $BCB7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BCBA  8F 15                      BYTE_ADD_imm1          +21
  $BCBC  B3                         PUSHL
  $BCBD  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $BCC1  39                         PUSH_quick   ; inline operand = 9
  $BCC2  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BCC5  7A                         ADD_qimm   ; inline operand = 10
  $BCC6  B4                         POPR
  $BCC7  B3                         PUSHL
  $BCC8  B0                         DEREF
  $BCC9  BC                         SUB
  $BCCA  B1                         POPSTORE
  $BCCB  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BCCE  CF                         RETURN
 >$BCCF  40                         LOADL_qimm   ; inline operand = 0
  $BCD0  CF                         RETURN

; ============================================================
; sub $BCD1   (frame_off=-2, body @ $BCD6)
; ============================================================
  $BCD6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BCD9  78                         ADD_qimm   ; inline operand = 8
  $BCDA  B0                         DEREF
  $BCDB  B3                         PUSHL
  $BCDC  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $BCE0  52                         LOADR_qimm   ; inline operand = 2
  $BCE1  B6                         SDIV
  $BCE2  2B                         STORE_quick   ; inline operand = 11
  $BCE3  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $BCE6  D2                         LSHIFT1
  $BCE7  D2                         LSHIFT1
  $BCE8  B3                         PUSHL
  $BCE9  0B                         LOADL_quick   ; inline operand = 11
  $BCEA  B4                         POPR
  $BCEB  C6                         UCMPLT
  $BCEC  D8 F1 BC                   JUMPF_abs              $BCF1
  $BCEF  40                         LOADL_qimm   ; inline operand = 0
  $BCF0  CF                         RETURN
 >$BCF1  8D 64                      BYTE_PUSH_imm1         +100
  $BCF3  3B                         PUSH_quick   ; inline operand = 11
  $BCF4  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BCF7  0D                         LOADL_quick   ; inline operand = 13
  $BCF8  EA 04                      CALLPTR_imm1           $04
  $BCFA  B3                         PUSHL
  $BCFB  3C                         PUSH_quick   ; inline operand = 12
  $BCFC  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $BD00  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $BD03  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $BD07  3B                         PUSH_quick   ; inline operand = 11
  $BD08  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD0B  78                         ADD_qimm   ; inline operand = 8
  $BD0C  B4                         POPR
  $BD0D  B3                         PUSHL
  $BD0E  B0                         DEREF
  $BD0F  BC                         SUB
  $BD10  B1                         POPSTORE
  $BD11  AC A0 9D                   CALL_abs               $9DA0 {native}
  $BD14  CF                         RETURN

; ============================================================
; sub $BD15   (frame_off=-1, body @ $BD1A)
; ============================================================
  $BD1A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD1D  8F 16                      BYTE_ADD_imm1          +22
  $BD1F  D3                         BYTE_DEREF
  $BD20  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BD23  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD26  8B 64                      BYTE_LOADR_imm1        +100
  $BD28  C6                         UCMPLT
  $BD29  D8 64 BD                   JUMPF_abs              $BD64
  $BD2C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD2F  B3                         PUSHL
  $BD30  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD33  78                         ADD_qimm   ; inline operand = 8
  $BD34  B0                         DEREF
  $BD35  B4                         POPR
  $BD36  C8                         UCMPGT
  $BD37  D8 64 BD                   JUMPF_abs              $BD64
  $BD3A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD3D  B3                         PUSHL
  $BD3E  89 69                      BYTE_LOADL_imm1        +105
  $BD40  B4                         POPR
  $BD41  BC                         SUB
  $BD42  B3                         PUSHL
  $BD43  8D 64                      BYTE_PUSH_imm1         +100
  $BD45  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BD49  B4                         POPR
  $BD4A  C6                         UCMPLT
  $BD4B  D8 52 BD                   JUMPF_abs              $BD52
  $BD4E  41                         LOADL_qimm   ; inline operand = 1
  $BD4F  D6 53 BD                   JUMP_abs               $BD53
 >$BD52  40                         LOADL_qimm   ; inline operand = 0
 >$BD53  D8 64 BD                   JUMPF_abs              $BD64
  $BD56  8E 91 90                   PUSH_imm2              $9091 (calc_flood_amount)
  $BD59  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD5C  8F 16                      BYTE_ADD_imm1          +22
  $BD5E  B3                         PUSHL
  $BD5F  E9 D1 BC 04                CALL_abs_imm1          $BCD1 (ai_invest_stat) {bytecode}, $04
  $BD63  CF                         RETURN
 >$BD64  40                         LOADL_qimm   ; inline operand = 0
  $BD65  CF                         RETURN

; ============================================================
; sub $BD66   (frame_off=-1, body @ $BD6B)
; ============================================================
  $BD6B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD6E  8F 14                      BYTE_ADD_imm1          +20
  $BD70  D3                         BYTE_DEREF
  $BD71  A2 FF FF                   BYTE_STORE_far         $FFFF
  $BD74  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD77  8B 64                      BYTE_LOADR_imm1        +100
  $BD79  C6                         UCMPLT
  $BD7A  D8 B5 BD                   JUMPF_abs              $BDB5
  $BD7D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD80  B3                         PUSHL
  $BD81  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BD84  78                         ADD_qimm   ; inline operand = 8
  $BD85  B0                         DEREF
  $BD86  B4                         POPR
  $BD87  C8                         UCMPGT
  $BD88  D8 B5 BD                   JUMPF_abs              $BDB5
  $BD8B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $BD8E  B3                         PUSHL
  $BD8F  89 6E                      BYTE_LOADL_imm1        +110
  $BD91  B4                         POPR
  $BD92  BC                         SUB
  $BD93  B3                         PUSHL
  $BD94  8D 64                      BYTE_PUSH_imm1         +100
  $BD96  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $BD9A  B4                         POPR
  $BD9B  C6                         UCMPLT
  $BD9C  D8 A3 BD                   JUMPF_abs              $BDA3
  $BD9F  41                         LOADL_qimm   ; inline operand = 1
  $BDA0  D6 A4 BD                   JUMP_abs               $BDA4
 >$BDA3  40                         LOADL_qimm   ; inline operand = 0
 >$BDA4  D8 B5 BD                   JUMPF_abs              $BDB5
  $BDA7  8E B2 90                   PUSH_imm2              $90B2 (calc_support_amount)
  $BDAA  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BDAD  8F 14                      BYTE_ADD_imm1          +20
  $BDAF  B3                         PUSHL
  $BDB0  E9 D1 BC 04                CALL_abs_imm1          $BCD1 (ai_invest_stat) {bytecode}, $04
  $BDB4  CF                         RETURN
 >$BDB5  40                         LOADL_qimm   ; inline operand = 0
  $BDB6  CF                         RETURN

; ============================================================
; sub $BDB7   (frame_off=+0, body @ $BDBC)
; ============================================================
  $BDBC  A0 0B 00                   BYTE_LOADL_far         $000B
  $BDBF  D2                         LSHIFT1
  $BDC0  8C AA BE                   LOADR_imm2             $BEAA
  $BDC3  BB                         ADD
  $BDC4  B0                         DEREF
  $BDC5  DD                         CALLPTR
  $BDC6  CF                         RETURN

