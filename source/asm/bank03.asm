VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 3
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 3: found 63 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-2, body @ $A008)
; ============================================================
  $A008  62                         PUSH_qimm   ; inline operand = 2
  $A009  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $A00C  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A010  2B                         STORE_quick   ; inline operand = 11
  $A011  0B                         LOADL_quick   ; inline operand = 11
  $A012  8B 3C                      BYTE_LOADR_imm1        +60
  $A014  C6                         UCMPLT
  $A015  D8 1D A0                   JUMPF_abs              $A01D
  $A018  0B                         LOADL_quick   ; inline operand = 11
  $A019  53                         LOADR_qimm   ; inline operand = 3
  $A01A  B8                         UDIV
  $A01B  72                         ADD_qimm   ; inline operand = 2
  $A01C  2B                         STORE_quick   ; inline operand = 11
 >$A01D  0B                         LOADL_quick   ; inline operand = 11
  $A01E  B3                         PUSHL
  $A01F  8D 64                      BYTE_PUSH_imm1         +100
  $A021  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A025  B4                         POPR
  $A026  C6                         UCMPLT
  $A027  D8 2E A0                   JUMPF_abs              $A02E
  $A02A  41                         LOADL_qimm   ; inline operand = 1
  $A02B  D6 2F A0                   JUMP_abs               $A02F
 >$A02E  40                         LOADL_qimm   ; inline operand = 0
 >$A02F  CF                         RETURN

; ============================================================
; sub $A030   (frame_off=-6, body @ $A035)
; ============================================================
  $A035  40                         LOADL_qimm   ; inline operand = 0
  $A036  29                         STORE_quick   ; inline operand = 9
  $A037  3C                         PUSH_quick   ; inline operand = 12
  $A038  8E 09 A9                   PUSH_imm2              $A909
  $A03B  8E E0 00                   PUSH_imm2              $00E0
  $A03E  62                         PUSH_qimm   ; inline operand = 2
  $A03F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A043  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A046  D6 67 A0                   JUMP_abs               $A067
 >$A049  3A                         PUSH_quick   ; inline operand = 10
  $A04A  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $A04E  D8 65 A0                   JUMPF_abs              $A065
  $A051  39                         PUSH_quick   ; inline operand = 9
  $A052  3A                         PUSH_quick   ; inline operand = 10
  $A053  E9 22 BC 02                CALL_abs_imm1          $BC22 {native}, $02
  $A057  B3                         PUSHL
  $A058  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $A05C  B3                         PUSHL
  $A05D  8E C2 01                   PUSH_imm2              $01C2
  $A060  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A064  29                         STORE_quick   ; inline operand = 9
 >$A065  0B                         LOADL_quick   ; inline operand = 11
  $A066  72                         ADD_qimm   ; inline operand = 2
 >$A067  2B                         STORE_quick   ; inline operand = 11
  $A068  0B                         LOADL_quick   ; inline operand = 11
  $A069  B0                         DEREF
  $A06A  2A                         STORE_quick   ; inline operand = 10
  $A06B  D7 49 A0                   JUMPT_abs              $A049
  $A06E  09                         LOADL_quick   ; inline operand = 9
  $A06F  CF                         RETURN

; ============================================================
; sub $A070   (frame_off=-5, body @ $A075)
; ============================================================
  $A075  3C                         PUSH_quick   ; inline operand = 12
  $A076  8E 09 A9                   PUSH_imm2              $A909
  $A079  8E E0 00                   PUSH_imm2              $00E0
  $A07C  62                         PUSH_qimm   ; inline operand = 2
  $A07D  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A081  40                         LOADL_qimm   ; inline operand = 0
  $A082  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A085  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A088  D6 C4 A0                   JUMP_abs               $A0C4
 >$A08B  3A                         PUSH_quick   ; inline operand = 10
  $A08C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A090  D7 97 A0                   JUMPT_abs              $A097
  $A093  41                         LOADL_qimm   ; inline operand = 1
  $A094  D6 98 A0                   JUMP_abs               $A098
 >$A097  40                         LOADL_qimm   ; inline operand = 0
 >$A098  D8 9F A0                   JUMPF_abs              $A09F
  $A09B  41                         LOADL_qimm   ; inline operand = 1
  $A09C  D6 BA A0                   JUMP_abs               $A0BA
 >$A09F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A0A2  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A0A6  B3                         PUSHL
  $A0A7  3A                         PUSH_quick   ; inline operand = 10
  $A0A8  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A0AC  B4                         POPR
  $A0AD  C0                         CMPEQ
  $A0AE  D8 B5 A0                   JUMPF_abs              $A0B5
  $A0B1  41                         LOADL_qimm   ; inline operand = 1
  $A0B2  D6 B6 A0                   JUMP_abs               $A0B6
 >$A0B5  40                         LOADL_qimm   ; inline operand = 0
 >$A0B6  D7 C2 A0                   JUMPT_abs              $A0C2
  $A0B9  42                         LOADL_qimm   ; inline operand = 2
 >$A0BA  CD                         SWAP
  $A0BB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A0BE  DB                         OR
  $A0BF  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$A0C2  0B                         LOADL_quick   ; inline operand = 11
  $A0C3  72                         ADD_qimm   ; inline operand = 2
 >$A0C4  2B                         STORE_quick   ; inline operand = 11
  $A0C5  0B                         LOADL_quick   ; inline operand = 11
  $A0C6  B0                         DEREF
  $A0C7  2A                         STORE_quick   ; inline operand = 10
  $A0C8  D7 8B A0                   JUMPT_abs              $A08B
  $A0CB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A0CE  CF                         RETURN

; ============================================================
; sub $A0CF   (frame_off=-4, body @ $A0D4)
; ============================================================
  $A0D4  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A0D7  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A0DB  B0                         DEREF
  $A0DC  2A                         STORE_quick   ; inline operand = 10
  $A0DD  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A0E0  72                         ADD_qimm   ; inline operand = 2
  $A0E1  D6 5E A1                   JUMP_abs               $A15E
 >$A0E4  3B                         PUSH_quick   ; inline operand = 11
  $A0E5  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A0E9  D7 5D A1                   JUMPT_abs              $A15D
  $A0EC  60                         PUSH_qimm   ; inline operand = 0
  $A0ED  3A                         PUSH_quick   ; inline operand = 10
  $A0EE  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $A0F2  B3                         PUSHL
  $A0F3  60                         PUSH_qimm   ; inline operand = 0
  $A0F4  3B                         PUSH_quick   ; inline operand = 11
  $A0F5  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $A0F9  B4                         POPR
  $A0FA  DA                         AND
  $A0FB  D7 5D A1                   JUMPT_abs              $A15D
  $A0FE  0B                         LOADL_quick   ; inline operand = 11
  $A0FF  78                         ADD_qimm   ; inline operand = 8
  $A100  D3                         BYTE_DEREF
  $A101  B3                         PUSHL
  $A102  8D 64                      BYTE_PUSH_imm1         +100
  $A104  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A108  B4                         POPR
  $A109  C6                         UCMPLT
  $A10A  D8 11 A1                   JUMPF_abs              $A111
  $A10D  41                         LOADL_qimm   ; inline operand = 1
  $A10E  D6 12 A1                   JUMP_abs               $A112
 >$A111  40                         LOADL_qimm   ; inline operand = 0
 >$A112  D7 5D A1                   JUMPT_abs              $A15D
  $A115  0B                         LOADL_quick   ; inline operand = 11
  $A116  72                         ADD_qimm   ; inline operand = 2
  $A117  D3                         BYTE_DEREF
  $A118  52                         LOADR_qimm   ; inline operand = 2
  $A119  DA                         AND
  $A11A  D7 5D A1                   JUMPT_abs              $A15D
  $A11D  3A                         PUSH_quick   ; inline operand = 10
  $A11E  3B                         PUSH_quick   ; inline operand = 11
  $A11F  8E 98 B9                   PUSH_imm2              $B998
  $A122  8E E0 00                   PUSH_imm2              $00E0
  $A125  62                         PUSH_qimm   ; inline operand = 2
  $A126  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A12A  8F 50                      BYTE_ADD_imm1          +80
  $A12C  B3                         PUSHL
  $A12D  0B                         LOADL_quick   ; inline operand = 11
  $A12E  78                         ADD_qimm   ; inline operand = 8
  $A12F  D3                         BYTE_DEREF
  $A130  B4                         POPR
  $A131  C6                         UCMPLT
  $A132  D7 5B A1                   JUMPT_abs              $A15B
  $A135  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A138  72                         ADD_qimm   ; inline operand = 2
  $A139  B0                         DEREF
  $A13A  1B                         LOADR_quick   ; inline operand = 11
  $A13B  C0                         CMPEQ
  $A13C  D8 5D A1                   JUMPF_abs              $A15D
  $A13F  0B                         LOADL_quick   ; inline operand = 11
  $A140  78                         ADD_qimm   ; inline operand = 8
  $A141  D3                         BYTE_DEREF
  $A142  B3                         PUSHL
  $A143  89 64                      BYTE_LOADL_imm1        +100
  $A145  B4                         POPR
  $A146  BC                         SUB
  $A147  B3                         PUSHL
  $A148  8D 64                      BYTE_PUSH_imm1         +100
  $A14A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A14E  B4                         POPR
  $A14F  C6                         UCMPLT
  $A150  D8 57 A1                   JUMPF_abs              $A157
  $A153  41                         LOADL_qimm   ; inline operand = 1
  $A154  D6 58 A1                   JUMP_abs               $A158
 >$A157  40                         LOADL_qimm   ; inline operand = 0
 >$A158  D8 5D A1                   JUMPF_abs              $A15D
 >$A15B  0B                         LOADL_quick   ; inline operand = 11
  $A15C  CF                         RETURN
 >$A15D  0B                         LOADL_quick   ; inline operand = 11
 >$A15E  B0                         DEREF
  $A15F  2B                         STORE_quick   ; inline operand = 11
  $A160  0B                         LOADL_quick   ; inline operand = 11
  $A161  D7 E4 A0                   JUMPT_abs              $A0E4
  $A164  40                         LOADL_qimm   ; inline operand = 0
  $A165  CF                         RETURN

; ============================================================
; sub $A166   (frame_off=-6, body @ $A16B)
; ============================================================
  $A16B  60                         PUSH_qimm   ; inline operand = 0
  $A16C  8E F6 BA                   PUSH_imm2              $BAF6
  $A16F  8E E0 00                   PUSH_imm2              $00E0
  $A172  62                         PUSH_qimm   ; inline operand = 2
  $A173  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A177  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A17A  D7 7F A1                   JUMPT_abs              $A17F
  $A17D  40                         LOADL_qimm   ; inline operand = 0
  $A17E  CF                         RETURN
 >$A17F  40                         LOADL_qimm   ; inline operand = 0
  $A180  D6 C5 A1                   JUMP_abs               $A1C5
 >$A183  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A186  B3                         PUSHL
  $A187  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A18B  D2                         LSHIFT1
  $A18C  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $A18F  BB                         ADD
  $A190  B0                         DEREF
  $A191  29                         STORE_quick   ; inline operand = 9
  $A192  09                         LOADL_quick   ; inline operand = 9
  $A193  72                         ADD_qimm   ; inline operand = 2
  $A194  D6 B7 A1                   JUMP_abs               $A1B7
 >$A197  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A19A  7F                         ADD_qimm   ; inline operand = 15
  $A19B  D3                         BYTE_DEREF
  $A19C  8C FF 00                   LOADR_imm2             $00FF
  $A19F  C1                         CMPNE
  $A1A0  D8 A7 A1                   JUMPF_abs              $A1A7
  $A1A3  41                         LOADL_qimm   ; inline operand = 1
  $A1A4  D6 A8 A1                   JUMP_abs               $A1A8
 >$A1A7  40                         LOADL_qimm   ; inline operand = 0
 >$A1A8  D7 B4 A1                   JUMPT_abs              $A1B4
  $A1AB  AC CF A0                   CALL_abs               $A0CF (ai_pick_defector) {bytecode}
  $A1AE  2B                         STORE_quick   ; inline operand = 11
  $A1AF  D8 B4 A1                   JUMPF_abs              $A1B4
  $A1B2  0B                         LOADL_quick   ; inline operand = 11
  $A1B3  CF                         RETURN
 >$A1B4  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
 >$A1B7  B0                         DEREF
  $A1B8  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A1BB  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A1BE  D7 97 A1                   JUMPT_abs              $A197
  $A1C1  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A1C4  D0                         INC
 >$A1C5  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A1C8  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A1CB  B3                         PUSHL
  $A1CC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A1CF  B4                         POPR
  $A1D0  C6                         UCMPLT
  $A1D1  D7 83 A1                   JUMPT_abs              $A183
  $A1D4  40                         LOADL_qimm   ; inline operand = 0
  $A1D5  CF                         RETURN

; ============================================================
; sub $A1D6   (frame_off=-10, body @ $A1DB)
; ============================================================
  $A1DB  40                         LOADL_qimm   ; inline operand = 0
  $A1DC  27                         STORE_quick   ; inline operand = 7
  $A1DD  40                         LOADL_qimm   ; inline operand = 0
  $A1DE  29                         STORE_quick   ; inline operand = 9
  $A1DF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1E2  8E 09 A9                   PUSH_imm2              $A909
  $A1E5  8E E0 00                   PUSH_imm2              $00E0
  $A1E8  62                         PUSH_qimm   ; inline operand = 2
  $A1E9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A1ED  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A1F0  D6 33 A2                   JUMP_abs               $A233
 >$A1F3  3A                         PUSH_quick   ; inline operand = 10
  $A1F4  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $A1F8  D8 31 A2                   JUMPF_abs              $A231
  $A1FB  3A                         PUSH_quick   ; inline operand = 10
  $A1FC  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A200  B3                         PUSHL
  $A201  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A204  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A208  D7 31 A2                   JUMPT_abs              $A231
  $A20B  3A                         PUSH_quick   ; inline operand = 10
  $A20C  E9 22 BC 02                CALL_abs_imm1          $BC22 {native}, $02
  $A210  28                         STORE_quick   ; inline operand = 8
  $A211  3A                         PUSH_quick   ; inline operand = 10
  $A212  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A216  B3                         PUSHL
  $A217  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A21B  D8 27 A2                   JUMPF_abs              $A227
  $A21E  8E 96 00                   PUSH_imm2              $0096
  $A221  38                         PUSH_quick   ; inline operand = 8
  $A222  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $A226  28                         STORE_quick   ; inline operand = 8
 >$A227  08                         LOADL_quick   ; inline operand = 8
  $A228  17                         LOADR_quick   ; inline operand = 7
  $A229  C8                         UCMPGT
  $A22A  D8 31 A2                   JUMPF_abs              $A231
  $A22D  08                         LOADL_quick   ; inline operand = 8
  $A22E  27                         STORE_quick   ; inline operand = 7
  $A22F  0A                         LOADL_quick   ; inline operand = 10
  $A230  29                         STORE_quick   ; inline operand = 9
 >$A231  0B                         LOADL_quick   ; inline operand = 11
  $A232  72                         ADD_qimm   ; inline operand = 2
 >$A233  2B                         STORE_quick   ; inline operand = 11
  $A234  0B                         LOADL_quick   ; inline operand = 11
  $A235  B0                         DEREF
  $A236  2A                         STORE_quick   ; inline operand = 10
  $A237  D7 F3 A1                   JUMPT_abs              $A1F3
  $A23A  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A23D  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A241  17                         LOADR_quick   ; inline operand = 7
  $A242  C8                         UCMPGT
  $A243  D8 48 A2                   JUMPF_abs              $A248
  $A246  40                         LOADL_qimm   ; inline operand = 0
  $A247  CF                         RETURN
 >$A248  09                         LOADL_quick   ; inline operand = 9
  $A249  CF                         RETURN

; ============================================================
; sub $A24A   (frame_off=-7, body @ $A24F)
; ============================================================
  $A24F  3C                         PUSH_quick   ; inline operand = 12
  $A250  8E 09 A9                   PUSH_imm2              $A909
  $A253  8E E0 00                   PUSH_imm2              $00E0
  $A256  62                         PUSH_qimm   ; inline operand = 2
  $A257  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A25B  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A25E  D6 D8 A2                   JUMP_abs               $A2D8
 >$A261  3A                         PUSH_quick   ; inline operand = 10
  $A262  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $A266  D8 D6 A2                   JUMPF_abs              $A2D6
  $A269  3A                         PUSH_quick   ; inline operand = 10
  $A26A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A26E  B3                         PUSHL
  $A26F  3C                         PUSH_quick   ; inline operand = 12
  $A270  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A274  B4                         POPR
  $A275  C0                         CMPEQ
  $A276  D8 7D A2                   JUMPF_abs              $A27D
  $A279  41                         LOADL_qimm   ; inline operand = 1
  $A27A  D6 7E A2                   JUMP_abs               $A27E
 >$A27D  40                         LOADL_qimm   ; inline operand = 0
 >$A27E  D7 D6 A2                   JUMPT_abs              $A2D6
  $A281  3A                         PUSH_quick   ; inline operand = 10
  $A282  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A286  29                         STORE_quick   ; inline operand = 9
  $A287  39                         PUSH_quick   ; inline operand = 9
  $A288  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A28B  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A28F  D8 94 A2                   JUMPF_abs              $A294
  $A292  09                         LOADL_quick   ; inline operand = 9
  $A293  CF                         RETURN
 >$A294  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A297  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A29A  BC                         SUB
  $A29B  8B 22                      BYTE_LOADR_imm1        +34
  $A29D  B8                         UDIV
  $A29E  19                         LOADR_quick   ; inline operand = 9
  $A29F  BB                         ADD
  $A2A0  7E                         ADD_qimm   ; inline operand = 14
  $A2A1  D3                         BYTE_DEREF
  $A2A2  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A2A5  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A2A8  79                         ADD_qimm   ; inline operand = 9
  $A2A9  D3                         BYTE_DEREF
  $A2AA  B3                         PUSHL
  $A2AB  09                         LOADL_quick   ; inline operand = 9
  $A2AC  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A2AF  BC                         SUB
  $A2B0  8B 22                      BYTE_LOADR_imm1        +34
  $A2B2  B8                         UDIV
  $A2B3  B4                         POPR
  $A2B4  C0                         CMPEQ
  $A2B5  D8 C1 A2                   JUMPF_abs              $A2C1
  $A2B8  42                         LOADL_qimm   ; inline operand = 2
  $A2B9  CD                         SWAP
  $A2BA  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A2BD  B5                         MULT
  $A2BE  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$A2C1  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A2C4  5A                         LOADR_qimm   ; inline operand = 10
  $A2C5  B5                         MULT
  $A2C6  B3                         PUSHL
  $A2C7  89 5A                      BYTE_LOADL_imm1        +90
  $A2C9  B4                         POPR
  $A2CA  BC                         SUB
  $A2CB  B3                         PUSHL
  $A2CC  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A2CF  B4                         POPR
  $A2D0  C6                         UCMPLT
  $A2D1  D8 D6 A2                   JUMPF_abs              $A2D6
  $A2D4  09                         LOADL_quick   ; inline operand = 9
  $A2D5  CF                         RETURN
 >$A2D6  0B                         LOADL_quick   ; inline operand = 11
  $A2D7  72                         ADD_qimm   ; inline operand = 2
 >$A2D8  2B                         STORE_quick   ; inline operand = 11
  $A2D9  0B                         LOADL_quick   ; inline operand = 11
  $A2DA  B0                         DEREF
  $A2DB  2A                         STORE_quick   ; inline operand = 10
  $A2DC  D7 61 A2                   JUMPT_abs              $A261
  $A2DF  40                         LOADL_qimm   ; inline operand = 0
  $A2E0  CF                         RETURN

; ============================================================
; sub $A2E1   (frame_off=-7, body @ $A2E6)
; ============================================================
  $A2E6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A2E9  7E                         ADD_qimm   ; inline operand = 14
  $A2EA  2B                         STORE_quick   ; inline operand = 11
  $A2EB  60                         PUSH_qimm   ; inline operand = 0
  $A2EC  8E F6 BA                   PUSH_imm2              $BAF6
  $A2EF  8E E0 00                   PUSH_imm2              $00E0
  $A2F2  62                         PUSH_qimm   ; inline operand = 2
  $A2F3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A2F7  8A BF 7B                   LOADL_imm2             $7BBF (ruler_work_list)
  $A2FA  D6 83 A3                   JUMP_abs               $A383
 >$A2FD  81 FB                      LOADL_near             $FB
  $A2FF  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A302  BC                         SUB
  $A303  8B 22                      BYTE_LOADR_imm1        +34
  $A305  B8                         UDIV
  $A306  1B                         LOADR_quick   ; inline operand = 11
  $A307  BB                         ADD
  $A308  D3                         BYTE_DEREF
  $A309  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A30C  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A30F  55                         LOADR_qimm   ; inline operand = 5
  $A310  B5                         MULT
  $A311  B3                         PUSHL
  $A312  89 5A                      BYTE_LOADL_imm1        +90
  $A314  B4                         POPR
  $A315  BC                         SUB
  $A316  B3                         PUSHL
  $A317  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A31A  B4                         POPR
  $A31B  C8                         UCMPGT
  $A31C  D8 50 A3                   JUMPF_abs              $A350
  $A31F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A322  79                         ADD_qimm   ; inline operand = 9
  $A323  D3                         BYTE_DEREF
  $A324  8C FF 00                   LOADR_imm2             $00FF
  $A327  C0                         CMPEQ
  $A328  D8 50 A3                   JUMPF_abs              $A350
  $A32B  87 FB                      PUSH_near              $FB
  $A32D  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A330  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A334  D8 41 A3                   JUMPF_abs              $A341
  $A337  61                         PUSH_qimm   ; inline operand = 1
  $A338  87 FB                      PUSH_near              $FB
  $A33A  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A33D  E9 D3 90 06                CALL_abs_imm1          $90D3 (break_alliance) {native}, $06
 >$A341  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A344  79                         ADD_qimm   ; inline operand = 9
  $A345  B3                         PUSHL
  $A346  81 FB                      LOADL_near             $FB
  $A348  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A34B  BC                         SUB
  $A34C  8B 22                      BYTE_LOADR_imm1        +34
  $A34E  B8                         UDIV
  $A34F  D4                         BYTE_POPSTORE
 >$A350  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A353  55                         LOADR_qimm   ; inline operand = 5
  $A354  B5                         MULT
  $A355  B3                         PUSHL
  $A356  89 23                      BYTE_LOADL_imm1        +35
  $A358  B4                         POPR
  $A359  BC                         SUB
  $A35A  B3                         PUSHL
  $A35B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A35E  B4                         POPR
  $A35F  C6                         UCMPLT
  $A360  D8 80 A3                   JUMPF_abs              $A380
  $A363  81 FB                      LOADL_near             $FB
  $A365  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A368  BC                         SUB
  $A369  8B 22                      BYTE_LOADR_imm1        +34
  $A36B  B8                         UDIV
  $A36C  B3                         PUSHL
  $A36D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A370  79                         ADD_qimm   ; inline operand = 9
  $A371  D3                         BYTE_DEREF
  $A372  B4                         POPR
  $A373  C0                         CMPEQ
  $A374  D8 80 A3                   JUMPF_abs              $A380
  $A377  87 FB                      PUSH_near              $FB
  $A379  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A37C  E9 DB 91 04                CALL_abs_imm1          $91DB (clear_officer_liege_refs) {native}, $04
 >$A380  81 F9                      LOADL_near             $F9
  $A382  72                         ADD_qimm   ; inline operand = 2
 >$A383  85 F9                      STORE_near             $F9
  $A385  81 F9                      LOADL_near             $F9
  $A387  B0                         DEREF
  $A388  85 FB                      STORE_near             $FB
  $A38A  D7 FD A2                   JUMPT_abs              $A2FD
  $A38D  CF                         RETURN

; ============================================================
; sub $A38E   (frame_off=-5, body @ $A393)
; ============================================================
  $A393  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A396  78                         ADD_qimm   ; inline operand = 8
  $A397  B0                         DEREF
  $A398  8C D0 07                   LOADR_imm2             $07D0
  $A39B  C6                         UCMPLT
  $A39C  D7 B3 A3                   JUMPT_abs              $A3B3
  $A39F  8D 64                      BYTE_PUSH_imm1         +100
  $A3A1  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A3A5  8B 55                      BYTE_LOADR_imm1        +85
  $A3A7  C6                         UCMPLT
  $A3A8  D8 AF A3                   JUMPF_abs              $A3AF
  $A3AB  41                         LOADL_qimm   ; inline operand = 1
  $A3AC  D6 B0 A3                   JUMP_abs               $A3B0
 >$A3AF  40                         LOADL_qimm   ; inline operand = 0
 >$A3B0  D8 B5 A3                   JUMPF_abs              $A3B5
 >$A3B3  40                         LOADL_qimm   ; inline operand = 0
  $A3B4  CF                         RETURN
 >$A3B5  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A3B8  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A3BB  BC                         SUB
  $A3BC  8B 22                      BYTE_LOADR_imm1        +34
  $A3BE  B8                         UDIV
  $A3BF  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A3C2  60                         PUSH_qimm   ; inline operand = 0
  $A3C3  8E F6 BA                   PUSH_imm2              $BAF6
  $A3C6  8E E0 00                   PUSH_imm2              $00E0
  $A3C9  62                         PUSH_qimm   ; inline operand = 2
  $A3CA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A3CE  8A BF 7B                   LOADL_imm2             $7BBF (ruler_work_list)
  $A3D1  D6 0B A4                   JUMP_abs               $A40B
 >$A3D4  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A3D7  3A                         PUSH_quick   ; inline operand = 10
  $A3D8  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A3DC  D8 09 A4                   JUMPF_abs              $A409
  $A3DF  3A                         PUSH_quick   ; inline operand = 10
  $A3E0  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $A3E4  D8 09 A4                   JUMPF_abs              $A409
  $A3E7  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A3EA  7C                         ADD_qimm   ; inline operand = 12
  $A3EB  B0                         DEREF
  $A3EC  B3                         PUSHL
  $A3ED  0A                         LOADL_quick   ; inline operand = 10
  $A3EE  7C                         ADD_qimm   ; inline operand = 12
  $A3EF  B0                         DEREF
  $A3F0  B4                         POPR
  $A3F1  C6                         UCMPLT
  $A3F2  D7 09 A4                   JUMPT_abs              $A409
  $A3F5  8D 29                      BYTE_PUSH_imm1         +41
  $A3F7  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A3FB  7A                         ADD_qimm   ; inline operand = 10
  $A3FC  B3                         PUSHL
  $A3FD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A400  1A                         LOADR_quick   ; inline operand = 10
  $A401  BB                         ADD
  $A402  7E                         ADD_qimm   ; inline operand = 14
  $A403  D3                         BYTE_DEREF
  $A404  B4                         POPR
  $A405  C8                         UCMPGT
  $A406  D7 12 A4                   JUMPT_abs              $A412
 >$A409  0B                         LOADL_quick   ; inline operand = 11
  $A40A  72                         ADD_qimm   ; inline operand = 2
 >$A40B  2B                         STORE_quick   ; inline operand = 11
  $A40C  0B                         LOADL_quick   ; inline operand = 11
  $A40D  B0                         DEREF
  $A40E  2A                         STORE_quick   ; inline operand = 10
  $A40F  D7 D4 A3                   JUMPT_abs              $A3D4
 >$A412  0A                         LOADL_quick   ; inline operand = 10
  $A413  D7 18 A4                   JUMPT_abs              $A418
  $A416  40                         LOADL_qimm   ; inline operand = 0
  $A417  CF                         RETURN
 >$A418  43                         LOADL_qimm   ; inline operand = 3
  $A419  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A41C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A41F  78                         ADD_qimm   ; inline operand = 8
  $A420  B0                         DEREF
  $A421  8F 9C                      BYTE_ADD_imm1          -100
  $A423  B3                         PUSHL
  $A424  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A428  8F 64                      BYTE_ADD_imm1          +100
  $A42A  B3                         PUSHL
  $A42B  8E E8 03                   PUSH_imm2              $03E8
  $A42E  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A432  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A435  40                         LOADL_qimm   ; inline operand = 0
  $A436  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A439  40                         LOADL_qimm   ; inline operand = 0
  $A43A  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A43D  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A440  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A444  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $A447  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A44A  0A                         LOADL_quick   ; inline operand = 10
  $A44B  72                         ADD_qimm   ; inline operand = 2
  $A44C  B0                         DEREF
  $A44D  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A450  AC 31 B2                   CALL_abs               $B231 (run_command_march) {bytecode}
  $A453  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A456  D8 5B A4                   JUMPF_abs              $A45B
  $A459  41                         LOADL_qimm   ; inline operand = 1
  $A45A  CF                         RETURN
 >$A45B  AC A0 9D                   CALL_abs               $9DA0 {native}
  $A45E  CF                         RETURN

; ============================================================
; sub $A45F   (frame_off=-2, body @ $A464)
; ============================================================
  $A464  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A467  78                         ADD_qimm   ; inline operand = 8
  $A468  D3                         BYTE_DEREF
  $A469  8C FF 00                   LOADR_imm2             $00FF
  $A46C  C0                         CMPEQ
  $A46D  D8 89 A4                   JUMPF_abs              $A489
  $A470  AC D6 A1                   CALL_abs               $A1D6 (ai_pick_attack_target) {bytecode}
  $A473  2B                         STORE_quick   ; inline operand = 11
  $A474  D8 89 A4                   JUMPF_abs              $A489
  $A477  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A47A  78                         ADD_qimm   ; inline operand = 8
  $A47B  B3                         PUSHL
  $A47C  3B                         PUSH_quick   ; inline operand = 11
  $A47D  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A481  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A484  BC                         SUB
  $A485  8B 22                      BYTE_LOADR_imm1        +34
  $A487  B8                         UDIV
  $A488  D4                         BYTE_POPSTORE
 >$A489  CF                         RETURN

; ============================================================
; sub $A48A   (frame_off=+0, body @ $A48F)
; ============================================================
  $A48F  8D 64                      BYTE_PUSH_imm1         +100
  $A491  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A495  8B 4B                      BYTE_LOADR_imm1        +75
  $A497  C6                         UCMPLT
  $A498  D8 9F A4                   JUMPF_abs              $A49F
  $A49B  41                         LOADL_qimm   ; inline operand = 1
  $A49C  D6 A0 A4                   JUMP_abs               $A4A0
 >$A49F  40                         LOADL_qimm   ; inline operand = 0
 >$A4A0  D7 D4 A4                   JUMPT_abs              $A4D4
  $A4A3  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A4A6  E9 70 A0 02                CALL_abs_imm1          $A070 (check_foreign_neighbors) {bytecode}, $02
  $A4AA  52                         LOADR_qimm   ; inline operand = 2
  $A4AB  DA                         AND
  $A4AC  D8 BB A4                   JUMPF_abs              $A4BB
  $A4AF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4B2  78                         ADD_qimm   ; inline operand = 8
  $A4B3  B0                         DEREF
  $A4B4  8C D0 07                   LOADR_imm2             $07D0
  $A4B7  C6                         UCMPLT
  $A4B8  D7 D4 A4                   JUMPT_abs              $A4D4
 >$A4BB  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4BE  72                         ADD_qimm   ; inline operand = 2
  $A4BF  B0                         DEREF
  $A4C0  B3                         PUSHL
  $A4C1  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A4C5  8C C8 00                   LOADR_imm2             $00C8
  $A4C8  B5                         MULT
  $A4C9  B3                         PUSHL
  $A4CA  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A4CD  78                         ADD_qimm   ; inline operand = 8
  $A4CE  B0                         DEREF
  $A4CF  B4                         POPR
  $A4D0  C6                         UCMPLT
  $A4D1  D8 D6 A4                   JUMPF_abs              $A4D6
 >$A4D4  40                         LOADL_qimm   ; inline operand = 0
  $A4D5  CF                         RETURN
 >$A4D6  8D 14                      BYTE_PUSH_imm1         +20
  $A4D8  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A4DC  8F 14                      BYTE_ADD_imm1          +20
  $A4DE  B3                         PUSHL
  $A4DF  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A4E2  E9 D1 95 02                CALL_abs_imm1          $95D1 (calc_town_dev_cap) {native}, $02
  $A4E6  B3                         PUSHL
  $A4E7  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $A4EB  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A4EE  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A4F1  E9 EB 95 02                CALL_abs_imm1          $95EB (calc_flood_dev_cap) {native}, $02
  $A4F5  B3                         PUSHL
  $A4F6  8D 14                      BYTE_PUSH_imm1         +20
  $A4F8  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A4FC  8F 14                      BYTE_ADD_imm1          +20
  $A4FE  B4                         POPR
  $A4FF  B5                         MULT
  $A500  8B 64                      BYTE_LOADR_imm1        +100
  $A502  B8                         UDIV
  $A503  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A506  A4 44 7D                   LOADL_abs              $7D44 (develop_town_amt)
  $A509  8B 64                      BYTE_LOADR_imm1        +100
  $A50B  C6                         UCMPLT
  $A50C  D8 19 A5                   JUMPF_abs              $A519
  $A50F  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $A512  5A                         LOADR_qimm   ; inline operand = 10
  $A513  C6                         UCMPLT
  $A514  D8 19 A5                   JUMPF_abs              $A519
  $A517  40                         LOADL_qimm   ; inline operand = 0
  $A518  CF                         RETURN
 >$A519  41                         LOADL_qimm   ; inline operand = 1
  $A51A  CF                         RETURN

; ============================================================
; sub $A51B   (frame_off=+0, body @ $A520)
; ============================================================
  $A520  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A523  8F 12                      BYTE_ADD_imm1          +18
  $A525  D3                         BYTE_DEREF
  $A526  8C FF 00                   LOADR_imm2             $00FF
  $A529  C1                         CMPNE
  $A52A  D8 91 A5                   JUMPF_abs              $A591
  $A52D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A530  8F 12                      BYTE_ADD_imm1          +18
  $A532  D3                         BYTE_DEREF
  $A533  8B 19                      BYTE_LOADR_imm1        +25
  $A535  B5                         MULT
  $A536  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A539  BB                         ADD
  $A53A  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A53D  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A540  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A544  D7 4B A5                   JUMPT_abs              $A54B
  $A547  41                         LOADL_qimm   ; inline operand = 1
  $A548  D6 4C A5                   JUMP_abs               $A54C
 >$A54B  40                         LOADL_qimm   ; inline operand = 0
 >$A54C  D7 6B A5                   JUMPT_abs              $A56B
  $A54F  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A552  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A556  B3                         PUSHL
  $A557  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A55A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A55E  B4                         POPR
  $A55F  C0                         CMPEQ
  $A560  D8 67 A5                   JUMPF_abs              $A567
  $A563  41                         LOADL_qimm   ; inline operand = 1
  $A564  D6 68 A5                   JUMP_abs               $A568
 >$A567  40                         LOADL_qimm   ; inline operand = 0
 >$A568  D7 77 A5                   JUMPT_abs              $A577
 >$A56B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A56E  8F 12                      BYTE_ADD_imm1          +18
  $A570  B3                         PUSHL
  $A571  8A FF 00                   LOADL_imm2             $00FF
  $A574  D4                         BYTE_POPSTORE
  $A575  40                         LOADL_qimm   ; inline operand = 0
  $A576  CF                         RETURN
 >$A577  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A57A  7F                         ADD_qimm   ; inline operand = 15
  $A57B  D3                         BYTE_DEREF
  $A57C  8C FF 00                   LOADR_imm2             $00FF
  $A57F  C1                         CMPNE
  $A580  D8 87 A5                   JUMPF_abs              $A587
  $A583  41                         LOADL_qimm   ; inline operand = 1
  $A584  D6 88 A5                   JUMP_abs               $A588
 >$A587  40                         LOADL_qimm   ; inline operand = 0
 >$A588  D8 8D A5                   JUMPF_abs              $A58D
  $A58B  40                         LOADL_qimm   ; inline operand = 0
  $A58C  CF                         RETURN
 >$A58D  AC 8A A4                   CALL_abs               $A48A (ai_decide_develop) {bytecode}
  $A590  CF                         RETURN
 >$A591  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A594  72                         ADD_qimm   ; inline operand = 2
  $A595  D6 44 A6                   JUMP_abs               $A644
 >$A598  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A59B  A6 2F 78                   LOADR_abs              $782F (active_record)
  $A59E  C1                         CMPNE
  $A59F  D8 41 A6                   JUMPF_abs              $A641
  $A5A2  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A5A5  7F                         ADD_qimm   ; inline operand = 15
  $A5A6  D3                         BYTE_DEREF
  $A5A7  8C FF 00                   LOADR_imm2             $00FF
  $A5AA  C1                         CMPNE
  $A5AB  D8 B2 A5                   JUMPF_abs              $A5B2
  $A5AE  41                         LOADL_qimm   ; inline operand = 1
  $A5AF  D6 B3 A5                   JUMP_abs               $A5B3
 >$A5B2  40                         LOADL_qimm   ; inline operand = 0
 >$A5B3  D8 F2 A5                   JUMPF_abs              $A5F2
  $A5B6  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A5B9  8F 11                      BYTE_ADD_imm1          +17
  $A5BB  D3                         BYTE_DEREF
  $A5BC  58                         LOADR_qimm   ; inline operand = 8
  $A5BD  DA                         AND
  $A5BE  D8 41 A6                   JUMPF_abs              $A641
  $A5C1  40                         LOADL_qimm   ; inline operand = 0
  $A5C2  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A5C5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A5C8  7A                         ADD_qimm   ; inline operand = 10
  $A5C9  B0                         DEREF
  $A5CA  53                         LOADR_qimm   ; inline operand = 3
  $A5CB  B8                         UDIV
  $A5CC  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A5CF  8D 64                      BYTE_PUSH_imm1         +100
  $A5D1  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A5D5  8B 1E                      BYTE_LOADR_imm1        +30
  $A5D7  C6                         UCMPLT
  $A5D8  D8 DF A5                   JUMPF_abs              $A5DF
  $A5DB  41                         LOADL_qimm   ; inline operand = 1
  $A5DC  D6 E0 A5                   JUMP_abs               $A5E0
 >$A5DF  40                         LOADL_qimm   ; inline operand = 0
 >$A5E0  D8 F0 A5                   JUMPF_abs              $A5F0
  $A5E3  8E F7 00                   PUSH_imm2              $00F7
  $A5E6  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A5E9  8F 11                      BYTE_ADD_imm1          +17
  $A5EB  B4                         POPR
  $A5EC  B3                         PUSHL
  $A5ED  D3                         BYTE_DEREF
  $A5EE  DA                         AND
  $A5EF  D4                         BYTE_POPSTORE
 >$A5F0  41                         LOADL_qimm   ; inline operand = 1
  $A5F1  CF                         RETURN
 >$A5F2  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A5F5  72                         ADD_qimm   ; inline operand = 2
  $A5F6  B0                         DEREF
  $A5F7  B3                         PUSHL
  $A5F8  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A5FC  8C 96 00                   LOADR_imm2             $0096
  $A5FF  B5                         MULT
  $A600  B3                         PUSHL
  $A601  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A604  78                         ADD_qimm   ; inline operand = 8
  $A605  B0                         DEREF
  $A606  B4                         POPR
  $A607  C6                         UCMPLT
  $A608  D7 1F A6                   JUMPT_abs              $A61F
  $A60B  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A60E  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A612  B3                         PUSHL
  $A613  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A616  7A                         ADD_qimm   ; inline operand = 10
  $A617  B0                         DEREF
  $A618  51                         LOADR_qimm   ; inline operand = 1
  $A619  BE                         URSHIFT
  $A61A  B4                         POPR
  $A61B  C6                         UCMPLT
  $A61C  D8 41 A6                   JUMPF_abs              $A641
 >$A61F  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A622  E9 70 A0 02                CALL_abs_imm1          $A070 (check_foreign_neighbors) {bytecode}, $02
  $A626  D7 3D A6                   JUMPT_abs              $A63D
  $A629  8D 64                      BYTE_PUSH_imm1         +100
  $A62B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A62F  8B 55                      BYTE_LOADR_imm1        +85
  $A631  C6                         UCMPLT
  $A632  D8 39 A6                   JUMPF_abs              $A639
  $A635  41                         LOADL_qimm   ; inline operand = 1
  $A636  D6 3A A6                   JUMP_abs               $A63A
 >$A639  40                         LOADL_qimm   ; inline operand = 0
 >$A63A  D7 41 A6                   JUMPT_abs              $A641
 >$A63D  AC 8A A4                   CALL_abs               $A48A (ai_decide_develop) {bytecode}
  $A640  CF                         RETURN
 >$A641  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
 >$A644  B0                         DEREF
  $A645  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A648  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A64B  D7 98 A5                   JUMPT_abs              $A598
  $A64E  40                         LOADL_qimm   ; inline operand = 0
  $A64F  CF                         RETURN

; ============================================================
; sub $A650   (frame_off=+0, body @ $A655)
; ============================================================
  $A655  AC 1B A5                   CALL_abs               $A51B (ai_choose_develop_target) {bytecode}
  $A658  D8 91 A6                   JUMPF_abs              $A691
  $A65B  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $A65E  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A662  4C                         LOADL_qimm   ; inline operand = 12
  $A663  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A666  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $A669  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A66C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A66F  E9 05 96 02                CALL_abs_imm1          $9605 (deduct_develop_spend) {native}, $02
  $A673  AC 31 B2                   CALL_abs               $B231 (run_command_march) {bytecode}
  $A676  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $A679  53                         LOADR_qimm   ; inline operand = 3
  $A67A  C0                         CMPEQ
  $A67B  D8 85 A6                   JUMPF_abs              $A685
  $A67E  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A681  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
 >$A685  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A688  D8 8D A6                   JUMPF_abs              $A68D
  $A68B  41                         LOADL_qimm   ; inline operand = 1
  $A68C  CF                         RETURN
 >$A68D  AC A0 9D                   CALL_abs               $9DA0 {native}
  $A690  CF                         RETURN
 >$A691  40                         LOADL_qimm   ; inline operand = 0
  $A692  CF                         RETURN

; ============================================================
; sub $A693   (frame_off=-2, body @ $A698)
; ============================================================
  $A698  8E 89 AB                   PUSH_imm2              $AB89
  $A69B  8E F5 00                   PUSH_imm2              $00F5
  $A69E  62                         PUSH_qimm   ; inline operand = 2
  $A69F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A6A3  D8 B0 A6                   JUMPF_abs              $A6B0
  $A6A6  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6A9  8F 13                      BYTE_ADD_imm1          +19
  $A6AB  B3                         PUSHL
  $A6AC  8A FF 00                   LOADL_imm2             $00FF
  $A6AF  D4                         BYTE_POPSTORE
 >$A6B0  8E 83 AA                   PUSH_imm2              $AA83
  $A6B3  8E F5 00                   PUSH_imm2              $00F5
  $A6B6  62                         PUSH_qimm   ; inline operand = 2
  $A6B7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A6BB  2B                         STORE_quick   ; inline operand = 11
  $A6BC  D8 CE A6                   JUMPF_abs              $A6CE
  $A6BF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6C2  8F 13                      BYTE_ADD_imm1          +19
  $A6C4  B3                         PUSHL
  $A6C5  0B                         LOADL_quick   ; inline operand = 11
  $A6C6  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A6C9  BC                         SUB
  $A6CA  8B 19                      BYTE_LOADR_imm1        +25
  $A6CC  B8                         UDIV
  $A6CD  D4                         BYTE_POPSTORE
 >$A6CE  8E FE AA                   PUSH_imm2              $AAFE
  $A6D1  8E F5 00                   PUSH_imm2              $00F5
  $A6D4  62                         PUSH_qimm   ; inline operand = 2
  $A6D5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A6D9  D7 E8 A6                   JUMPT_abs              $A6E8
  $A6DC  AC 50 A6                   CALL_abs               $A650 (ai_try_develop) {bytecode}
  $A6DF  D7 E8 A6                   JUMPT_abs              $A6E8
  $A6E2  AC 8E A3                   CALL_abs               $A38E (ai_try_extort) {bytecode}
  $A6E5  D8 EA A6                   JUMPF_abs              $A6EA
 >$A6E8  41                         LOADL_qimm   ; inline operand = 1
  $A6E9  CF                         RETURN
 >$A6EA  AC 5F A4                   CALL_abs               $A45F (ai_set_strategy_target) {bytecode}
  $A6ED  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A6F0  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A6F4  D7 1F A7                   JUMPT_abs              $A71F
  $A6F7  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A6FA  8B 19                      BYTE_LOADR_imm1        +25
  $A6FC  B5                         MULT
  $A6FD  B3                         PUSHL
  $A6FE  8D 64                      BYTE_PUSH_imm1         +100
  $A700  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A704  B4                         POPR
  $A705  C6                         UCMPLT
  $A706  D8 0D A7                   JUMPF_abs              $A70D
  $A709  41                         LOADL_qimm   ; inline operand = 1
  $A70A  D6 0E A7                   JUMP_abs               $A70E
 >$A70D  40                         LOADL_qimm   ; inline operand = 0
 >$A70E  D8 1F A7                   JUMPF_abs              $A71F
  $A711  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A714  8E 58 B7                   PUSH_imm2              $B758
  $A717  8E E0 00                   PUSH_imm2              $00E0
  $A71A  62                         PUSH_qimm   ; inline operand = 2
  $A71B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$A71F  40                         LOADL_qimm   ; inline operand = 0
  $A720  CF                         RETURN

; ============================================================
; sub $A721   (frame_off=+0, body @ $A726)
; ============================================================
  $A726  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A729  57                         LOADR_qimm   ; inline operand = 7
  $A72A  C9                         UCMPGE
  $A72B  D8 44 A7                   JUMPF_abs              $A744
  $A72E  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A731  5B                         LOADR_qimm   ; inline operand = 11
  $A732  C7                         UCMPLE
  $A733  D8 44 A7                   JUMPF_abs              $A744
  $A736  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A739  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A73D  A6 4C 7D                   LOADR_abs              $7D4C (cmd_subtarget)
  $A740  C0                         CMPEQ
  $A741  D7 5A A7                   JUMPT_abs              $A75A
 >$A744  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A747  51                         LOADR_qimm   ; inline operand = 1
  $A748  C0                         CMPEQ
  $A749  D8 7A A7                   JUMPF_abs              $A77A
  $A74C  AA 3E 7D                   PUSH_abs               $7D3E (duel_champions)
  $A74F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A753  A6 4C 7D                   LOADR_abs              $7D4C (cmd_subtarget)
  $A756  C0                         CMPEQ
  $A757  D8 7A A7                   JUMPF_abs              $A77A
 >$A75A  63                         PUSH_qimm   ; inline operand = 3
  $A75B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A75E  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $A761  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $A765  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A768  58                         LOADR_qimm   ; inline operand = 8
  $A769  C0                         CMPEQ
  $A76A  D8 78 A7                   JUMPF_abs              $A778
  $A76D  8D 20                      BYTE_PUSH_imm1         +32
  $A76F  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $A772  72                         ADD_qimm   ; inline operand = 2
  $A773  B4                         POPR
  $A774  B3                         PUSHL
  $A775  D3                         BYTE_DEREF
  $A776  DB                         OR
  $A777  D4                         BYTE_POPSTORE
 >$A778  41                         LOADL_qimm   ; inline operand = 1
  $A779  CF                         RETURN
 >$A77A  40                         LOADL_qimm   ; inline operand = 0
  $A77B  CF                         RETURN

; ============================================================
; sub $A77C   (frame_off=-1, body @ $A781)
; ============================================================
  $A781  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $A784  D8 B7 A7                   JUMPF_abs              $A7B7
  $A787  60                         PUSH_qimm   ; inline operand = 0
  $A788  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A78B  B0                         DEREF
  $A78C  B3                         PUSHL
  $A78D  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A791  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A794  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A797  53                         LOADR_qimm   ; inline operand = 3
  $A798  B5                         MULT
  $A799  B3                         PUSHL
  $A79A  89 64                      BYTE_LOADL_imm1        +100
  $A79C  B4                         POPR
  $A79D  BC                         SUB
  $A79E  B3                         PUSHL
  $A79F  61                         PUSH_qimm   ; inline operand = 1
  $A7A0  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A7A3  B0                         DEREF
  $A7A4  B3                         PUSHL
  $A7A5  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A7A9  53                         LOADR_qimm   ; inline operand = 3
  $A7AA  B8                         UDIV
  $A7AB  B3                         PUSHL
  $A7AC  DE FF FF                   LEAL_far               $FFFF
  $A7AF  B3                         PUSHL
  $A7B0  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $A7B4  D6 E0 A7                   JUMP_abs               $A7E0
 >$A7B7  61                         PUSH_qimm   ; inline operand = 1
  $A7B8  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A7BB  B0                         DEREF
  $A7BC  B3                         PUSHL
  $A7BD  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A7C1  51                         LOADR_qimm   ; inline operand = 1
  $A7C2  BE                         URSHIFT
  $A7C3  8F 32                      BYTE_ADD_imm1          +50
  $A7C5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A7C8  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A7CB  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A7CF  A6 4C 7D                   LOADR_abs              $7D4C (cmd_subtarget)
  $A7D2  BB                         ADD
  $A7D3  7E                         ADD_qimm   ; inline operand = 14
  $A7D4  D3                         BYTE_DEREF
  $A7D5  51                         LOADR_qimm   ; inline operand = 1
  $A7D6  BE                         URSHIFT
  $A7D7  B3                         PUSHL
  $A7D8  DE FF FF                   LEAL_far               $FFFF
  $A7DB  B3                         PUSHL
  $A7DC  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
 >$A7E0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7E3  B3                         PUSHL
  $A7E4  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A7E8  CF                         RETURN

; ============================================================
; sub $A7E9   (frame_off=-1, body @ $A7EE)
; ============================================================
  $A7EE  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $A7F1  D8 F9 A7                   JUMPF_abs              $A7F9
  $A7F4  89 78                      BYTE_LOADL_imm1        +120
  $A7F6  D6 FB A7                   JUMP_abs               $A7FB
 >$A7F9  89 50                      BYTE_LOADL_imm1        +80
 >$A7FB  B3                         PUSHL
  $A7FC  61                         PUSH_qimm   ; inline operand = 1
  $A7FD  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A800  B0                         DEREF
  $A801  B3                         PUSHL
  $A802  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A806  B4                         POPR
  $A807  BB                         ADD
  $A808  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A80B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A80E  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A812  A6 4C 7D                   LOADR_abs              $7D4C (cmd_subtarget)
  $A815  BB                         ADD
  $A816  7E                         ADD_qimm   ; inline operand = 14
  $A817  D3                         BYTE_DEREF
  $A818  B3                         PUSHL
  $A819  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A81C  76                         ADD_qimm   ; inline operand = 6
  $A81D  D3                         BYTE_DEREF
  $A81E  B4                         POPR
  $A81F  BB                         ADD
  $A820  B3                         PUSHL
  $A821  DE FF FF                   LEAL_far               $FFFF
  $A824  B3                         PUSHL
  $A825  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $A829  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A82C  B3                         PUSHL
  $A82D  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A831  CF                         RETURN

; ============================================================
; sub $A832   (frame_off=-3, body @ $A837)
; ============================================================
  $A837  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A83A  73                         ADD_qimm   ; inline operand = 3
  $A83B  D3                         BYTE_DEREF
  $A83C  8B 40                      BYTE_LOADR_imm1        +64
  $A83E  DA                         AND
  $A83F  D8 44 A8                   JUMPF_abs              $A844
  $A842  41                         LOADL_qimm   ; inline operand = 1
  $A843  CF                         RETURN
 >$A844  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A847  74                         ADD_qimm   ; inline operand = 4
  $A848  2B                         STORE_quick   ; inline operand = 11
  $A849  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A84C  B3                         PUSHL
  $A84D  89 64                      BYTE_LOADL_imm1        +100
  $A84F  B4                         POPR
  $A850  BC                         SUB
  $A851  B3                         PUSHL
  $A852  0B                         LOADL_quick   ; inline operand = 11
  $A853  D3                         BYTE_DEREF
  $A854  52                         LOADR_qimm   ; inline operand = 2
  $A855  BE                         URSHIFT
  $A856  B3                         PUSHL
  $A857  0B                         LOADL_quick   ; inline operand = 11
  $A858  D0                         INC
  $A859  D3                         BYTE_DEREF
  $A85A  51                         LOADR_qimm   ; inline operand = 1
  $A85B  BE                         URSHIFT
  $A85C  B4                         POPR
  $A85D  BB                         ADD
  $A85E  8F 28                      BYTE_ADD_imm1          +40
  $A860  B3                         PUSHL
  $A861  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A865  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A868  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A86B  B3                         PUSHL
  $A86C  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A870  CF                         RETURN

; ============================================================
; sub $A871   (frame_off=+0, body @ $A876)
; ============================================================
  $A876  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A879  72                         ADD_qimm   ; inline operand = 2
  $A87A  B0                         DEREF
  $A87B  D7 95 A8                   JUMPT_abs              $A895
  $A87E  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A881  8E 9D A9                   PUSH_imm2              $A99D
  $A884  8E E0 00                   PUSH_imm2              $00E0
  $A887  62                         PUSH_qimm   ; inline operand = 2
  $A888  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A88C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A88F  8E 2C A4                   PUSH_imm2              $A42C
  $A892  D6 9B A8                   JUMP_abs               $A89B
 >$A895  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A898  8E 58 B7                   PUSH_imm2              $B758
 >$A89B  8E E0 00                   PUSH_imm2              $00E0
  $A89E  62                         PUSH_qimm   ; inline operand = 2
  $A89F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A8A3  CF                         RETURN

; ============================================================
; sub $A8A4   (frame_off=-1, body @ $A8A9)
; ============================================================
  $A8A9  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A8AC  55                         LOADR_qimm   ; inline operand = 5
  $A8AD  C0                         CMPEQ
  $A8AE  D8 B5 A8                   JUMPF_abs              $A8B5
  $A8B1  43                         LOADL_qimm   ; inline operand = 3
  $A8B2  D6 BC A8                   JUMP_abs               $A8BC
 >$A8B5  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A8B8  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
 >$A8BC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A8BF  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A8C2  74                         ADD_qimm   ; inline operand = 4
  $A8C3  B0                         DEREF
  $A8C4  A6 38 7D                   LOADR_abs              $7D38 (cmd_officer)
  $A8C7  C0                         CMPEQ
  $A8C8  D8 D2 A8                   JUMPF_abs              $A8D2
  $A8CB  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A8CE  74                         ADD_qimm   ; inline operand = 4
  $A8CF  B3                         PUSHL
  $A8D0  40                         LOADL_qimm   ; inline operand = 0
  $A8D1  B1                         POPSTORE
 >$A8D2  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A8D5  55                         LOADR_qimm   ; inline operand = 5
  $A8D6  C1                         CMPNE
  $A8D7  D8 EB A8                   JUMPF_abs              $A8EB
  $A8DA  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A8DD  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A8E0  8E C1 AA                   PUSH_imm2              $AAC1
  $A8E3  8E E0 00                   PUSH_imm2              $00E0
  $A8E6  62                         PUSH_qimm   ; inline operand = 2
  $A8E7  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$A8EB  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A8EE  8E AB AA                   PUSH_imm2              $AAAB
  $A8F1  8E E0 00                   PUSH_imm2              $00E0
  $A8F4  62                         PUSH_qimm   ; inline operand = 2
  $A8F5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A8F9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8FC  51                         LOADR_qimm   ; inline operand = 1
  $A8FD  C0                         CMPEQ
  $A8FE  D8 04 A9                   JUMPF_abs              $A904
  $A901  AC 71 A8                   CALL_abs               $A871 (notify_officer_lost) {bytecode}
 >$A904  CF                         RETURN

; ============================================================
; sub $A905   (frame_off=-1, body @ $A90A)
; ============================================================
  $A90A  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A90D  55                         LOADR_qimm   ; inline operand = 5
  $A90E  C0                         CMPEQ
  $A90F  D8 19 A9                   JUMPF_abs              $A919
  $A912  43                         LOADL_qimm   ; inline operand = 3
  $A913  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A916  D6 34 A9                   JUMP_abs               $A934
 >$A919  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A91C  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $A920  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A923  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A926  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A929  8E C1 AA                   PUSH_imm2              $AAC1
  $A92C  8E E0 00                   PUSH_imm2              $00E0
  $A92F  62                         PUSH_qimm   ; inline operand = 2
  $A930  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$A934  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $A937  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A93A  8E F5 A7                   PUSH_imm2              $A7F5
  $A93D  8E E0 00                   PUSH_imm2              $00E0
  $A940  62                         PUSH_qimm   ; inline operand = 2
  $A941  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A945  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A948  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $A94B  8E 33 AA                   PUSH_imm2              $AA33
  $A94E  8E E0 00                   PUSH_imm2              $00E0
  $A951  62                         PUSH_qimm   ; inline operand = 2
  $A952  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A956  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A959  51                         LOADR_qimm   ; inline operand = 1
  $A95A  C0                         CMPEQ
  $A95B  D8 61 A9                   JUMPF_abs              $A961
  $A95E  AC 71 A8                   CALL_abs               $A871 (notify_officer_lost) {bytecode}
 >$A961  CF                         RETURN

; ============================================================
; sub $A962   (frame_off=-1, body @ $A967)
; ============================================================
  $A967  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $A96A  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A96E  D8 7F A9                   JUMPF_abs              $A97F
  $A971  8E 6B A2                   PUSH_imm2              $A26B
  $A974  8E E2 00                   PUSH_imm2              $00E2
  $A977  62                         PUSH_qimm   ; inline operand = 2
  $A978  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A97C  D6 B3 A9                   JUMP_abs               $A9B3
 >$A97F  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A982  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A986  D7 AE A9                   JUMPT_abs              $A9AE
  $A989  6F                         PUSH_qimm   ; inline operand = 15
  $A98A  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A98E  8F 23                      BYTE_ADD_imm1          +35
  $A990  B3                         PUSHL
  $A991  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A994  8E 7B B6                   PUSH_imm2              $B67B
  $A997  8E E0 00                   PUSH_imm2              $00E0
  $A99A  62                         PUSH_qimm   ; inline operand = 2
  $A99B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A99F  B4                         POPR
  $A9A0  C6                         UCMPLT
  $A9A1  D8 B2 A9                   JUMPF_abs              $A9B2
  $A9A4  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A9A7  7C                         ADD_qimm   ; inline operand = 12
  $A9A8  B0                         DEREF
  $A9A9  5A                         LOADR_qimm   ; inline operand = 10
  $A9AA  C6                         UCMPLT
  $A9AB  D8 B2 A9                   JUMPF_abs              $A9B2
 >$A9AE  42                         LOADL_qimm   ; inline operand = 2
  $A9AF  D6 B3 A9                   JUMP_abs               $A9B3
 >$A9B2  41                         LOADL_qimm   ; inline operand = 1
 >$A9B3  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9B6  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A9B9  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A9BD  D8 DA A9                   JUMPF_abs              $A9DA
  $A9C0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9C3  51                         LOADR_qimm   ; inline operand = 1
  $A9C4  C0                         CMPEQ
  $A9C5  D8 CA A9                   JUMPF_abs              $A9CA
  $A9C8  40                         LOADL_qimm   ; inline operand = 0
  $A9C9  CF                         RETURN
 >$A9CA  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A9CD  8E D5 A6                   PUSH_imm2              $A6D5
  $A9D0  8E E0 00                   PUSH_imm2              $00E0
  $A9D3  62                         PUSH_qimm   ; inline operand = 2
  $A9D4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A9D8  41                         LOADL_qimm   ; inline operand = 1
  $A9D9  CF                         RETURN
 >$A9DA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9DD  51                         LOADR_qimm   ; inline operand = 1
  $A9DE  C0                         CMPEQ
  $A9DF  D8 E7 A9                   JUMPF_abs              $A9E7
  $A9E2  AC 05 A9                   CALL_abs               $A905 (transfer_officer_to_target) {bytecode}
  $A9E5  40                         LOADL_qimm   ; inline operand = 0
  $A9E6  CF                         RETURN
 >$A9E7  AC A4 A8                   CALL_abs               $A8A4 (remove_officer_executed) {bytecode}
  $A9EA  41                         LOADL_qimm   ; inline operand = 1
  $A9EB  CF                         RETURN

; ============================================================
; sub $A9EC   (frame_off=-1, body @ $A9F1)
; ============================================================
  $A9F1  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $A9F4  D8 06 AA                   JUMPF_abs              $AA06
  $A9F7  AC 21 A7                   CALL_abs               $A721 (update_target_affinity) {bytecode}
  $A9FA  D7 06 AA                   JUMPT_abs              $AA06
  $A9FD  8D FB                      BYTE_PUSH_imm1         -5
  $A9FF  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA02  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AA06  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AA09  D8 10 AA                   JUMPF_abs              $AA10
  $AA0C  4A                         LOADL_qimm   ; inline operand = 10
  $AA0D  D6 11 AA                   JUMP_abs               $AA11
 >$AA10  48                         LOADL_qimm   ; inline operand = 8
 >$AA11  B3                         PUSHL
  $AA12  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA15  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AA18  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AA1C  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AA1F  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AA23  D8 37 AA                   JUMPF_abs              $AA37
  $AA26  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AA29  D8 37 AA                   JUMPF_abs              $AA37
  $AA2C  60                         PUSH_qimm   ; inline operand = 0
  $AA2D  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AA30  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA33  E9 D3 90 06                CALL_abs_imm1          $90D3 (break_alliance) {native}, $06
 >$AA37  AC 32 A8                   CALL_abs               $A832 (roll_officer_flee) {bytecode}
  $AA3A  D8 4E AA                   JUMPF_abs              $AA4E
  $AA3D  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA40  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AA44  D8 4C AA                   JUMPF_abs              $AA4C
  $AA47  64                         PUSH_qimm   ; inline operand = 4
  $AA48  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
 >$AA4C  40                         LOADL_qimm   ; inline operand = 0
  $AA4D  CF                         RETURN
 >$AA4E  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA51  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AA55  D7 80 AA                   JUMPT_abs              $AA80
  $AA58  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AA5B  60                         PUSH_qimm   ; inline operand = 0
  $AA5C  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AA5F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AA63  B3                         PUSHL
  $AA64  8E 1E BD                   PUSH_imm2              $BD1E (msg_has_been_caught_by)
  $AA67  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AA6B  60                         PUSH_qimm   ; inline operand = 0
  $AA6C  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $AA6F  B0                         DEREF
  $AA70  B3                         PUSHL
  $AA71  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AA75  B3                         PUSHL
  $AA76  8E 35 BD                   PUSH_imm2              $BD35
  $AA79  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $AA7D  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$AA80  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AA83  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AA87  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA8A  AC 62 A9                   CALL_abs               $A962 (resolve_officer_capture) {bytecode}
  $AA8D  D8 CC AA                   JUMPF_abs              $AACC
  $AA90  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA93  D8 AF AA                   JUMPF_abs              $AAAF
  $AA96  8D 64                      BYTE_PUSH_imm1         +100
  $AA98  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AA9B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AA9E  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AAA2  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AAA5  79                         ADD_qimm   ; inline operand = 9
  $AAA6  B3                         PUSHL
  $AAA7  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AAAA  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AAAE  D4                         BYTE_POPSTORE
 >$AAAF  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AAB2  D8 CA AA                   JUMPF_abs              $AACA
  $AAB5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAB8  D8 C0 AA                   JUMPF_abs              $AAC0
  $AABB  89 E7                      BYTE_LOADL_imm1        -25
  $AABD  D6 C2 AA                   JUMP_abs               $AAC2
 >$AAC0  89 FB                      BYTE_LOADL_imm1        -5
 >$AAC2  B3                         PUSHL
  $AAC3  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AAC6  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AACA  43                         LOADL_qimm   ; inline operand = 3
  $AACB  CF                         RETURN
 >$AACC  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AACF  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AAD3  D8 DA AA                   JUMPF_abs              $AADA
  $AAD6  41                         LOADL_qimm   ; inline operand = 1
  $AAD7  D6 DB AA                   JUMP_abs               $AADB
 >$AADA  42                         LOADL_qimm   ; inline operand = 2
 >$AADB  CF                         RETURN

; ============================================================
; sub $AADC   (frame_off=+0, body @ $AAE1)
; ============================================================
  $AAE1  AC EC A9                   CALL_abs               $A9EC (resolve_persuade) {bytecode}
  $AAE4  73                         ADD_qimm   ; inline operand = 3
  $AAE5  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AAE8  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AAEB  53                         LOADR_qimm   ; inline operand = 3
  $AAEC  C9                         UCMPGE
  $AAED  D8 15 AB                   JUMPF_abs              $AB15
  $AAF0  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AAF3  D7 15 AB                   JUMPT_abs              $AB15
  $AAF6  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AAF9  D8 0C AB                   JUMPF_abs              $AB0C
  $AAFC  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AAFF  52                         LOADR_qimm   ; inline operand = 2
  $AB00  C0                         CMPEQ
  $AB01  D7 0C AB                   JUMPT_abs              $AB0C
  $AB04  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AB07  53                         LOADR_qimm   ; inline operand = 3
  $AB08  C0                         CMPEQ
  $AB09  D8 15 AB                   JUMPF_abs              $AB15
 >$AB0C  8D FD                      BYTE_PUSH_imm1         -3
  $AB0E  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AB11  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AB15  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AB18  55                         LOADR_qimm   ; inline operand = 5
  $AB19  C9                         UCMPGE
  $AB1A  D8 34 AB                   JUMPF_abs              $AB34
  $AB1D  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AB20  D9 02 00 03 00 2D AB 02 00 35 AB 34 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 3=>$AB2D 2=>$AB35 default=>$AB34
 >$AB2D  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AB30  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
 >$AB34  CF                         RETURN
 >$AB35  62                         PUSH_qimm   ; inline operand = 2
  $AB36  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AB39  77                         ADD_qimm   ; inline operand = 7
  $AB3A  B4                         POPR
  $AB3B  B3                         PUSHL
  $AB3C  D3                         BYTE_DEREF
  $AB3D  DB                         OR
  $AB3E  D4                         BYTE_POPSTORE
  $AB3F  D6 34 AB                   JUMP_abs               $AB34

; ============================================================
; sub $AB42   (frame_off=+0, body @ $AB47)
; ============================================================
  $AB47  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AB4A  D5 FE FF 05 00 6F AB 64 AB 6F AB 74 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 2=>$AB64 3=>$AB6F 4=>$AB74 5=>$AB5B 6=>$AB7E default=>$AB6F
 >$AB5B  8D FB                      BYTE_PUSH_imm1         -5
  $AB5D  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AB60  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AB64  65                         PUSH_qimm   ; inline operand = 5
  $AB65  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AB68  AA 2A 78                   PUSH_abs               $782A (active_ruler)
 >$AB6B  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
 >$AB6F  41                         LOADL_qimm   ; inline operand = 1
  $AB70  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AB73  CF                         RETURN
 >$AB74  6A                         PUSH_qimm   ; inline operand = 10
 >$AB75  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AB78  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AB7B  D6 6B AB                   JUMP_abs               $AB6B
 >$AB7E  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AB81  D8 88 AB                   JUMPF_abs              $AB88
  $AB84  4A                         LOADL_qimm   ; inline operand = 10
  $AB85  D6 89 AB                   JUMP_abs               $AB89
 >$AB88  45                         LOADL_qimm   ; inline operand = 5
 >$AB89  B3                         PUSHL
  $AB8A  D6 75 AB                   JUMP_abs               $AB75

; ============================================================
; sub $AB8D   (frame_off=+0, body @ $AB92)
; ============================================================
  $AB92  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AB95  D5 00 00 07 00 AD AB AA AB B2 AB B8 ... SWITCH_contig          limit=7   ; .table 7 word targets (contiguous); SWITCH 0=>$ABAA 1=>$ABB2 2=>$ABB8 3=>$ABBE 4=>$ABC4 5=>$ABD8 6=>$ABE8 default=>$ABAD
 >$ABAA  AC C9 92                   CALL_abs               $92C9 (declare_war) {native}
 >$ABAD  40                         LOADL_qimm   ; inline operand = 0
  $ABAE  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $ABB1  CF                         RETURN
 >$ABB2  AC 80 92                   CALL_abs               $9280 (set_hostage_link) {native}
  $ABB5  D6 AD AB                   JUMP_abs               $ABAD
 >$ABB8  AC 1C 92                   CALL_abs               $921C (form_bond) {native}
  $ABBB  D6 AD AB                   JUMP_abs               $ABAD
 >$ABBE  AC 91 91                   CALL_abs               $9191 (apply_gift_affinity) {native}
  $ABC1  D6 AD AB                   JUMP_abs               $ABAD
 >$ABC4  8E 72 B1                   PUSH_imm2              $B172
  $ABC7  D6 CD AB                   JUMP_abs               $ABCD
 >$ABCA  8E EF A1                   PUSH_imm2              $A1EF
 >$ABCD  8E E2 00                   PUSH_imm2              $00E2
  $ABD0  62                         PUSH_qimm   ; inline operand = 2
  $ABD1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ABD5  D6 AD AB                   JUMP_abs               $ABAD
 >$ABD8  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $ABDB  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $ABDF  D7 CA AB                   JUMPT_abs              $ABCA
  $ABE2  8E 6C AC                   PUSH_imm2              $AC6C
  $ABE5  D6 CD AB                   JUMP_abs               $ABCD
 >$ABE8  AC 37 B4                   CALL_abs               $B437 (absorb_eliminated_officers) {bytecode}
  $ABEB  D6 AD AB                   JUMP_abs               $ABAD

; ============================================================
; sub $ABEE   (frame_off=+0, body @ $ABF3)
; ============================================================
  $ABF3  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $ABF6  D7 FB AB                   JUMPT_abs              $ABFB
  $ABF9  41                         LOADL_qimm   ; inline operand = 1
  $ABFA  CF                         RETURN
 >$ABFB  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $ABFE  D5 00 00 07 00 30 AC 24 AC 24 AC 24 ... SWITCH_contig          limit=7   ; .table 7 word targets (contiguous); SWITCH 0=>$AC24 1=>$AC24 2=>$AC24 3=>$AC24 4=>$AC24 5=>$AC24 6=>$AC13 default=>$AC30
 >$AC13  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AC16  D8 22 AC                   JUMPF_abs              $AC22
  $AC19  8D FD                      BYTE_PUSH_imm1         -3
  $AC1B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AC1E  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AC22  42                         LOADL_qimm   ; inline operand = 2
  $AC23  CF                         RETURN
 >$AC24  AC 7C A7                   CALL_abs               $A77C (roll_persuade_success) {bytecode}
  $AC27  D8 2E AC                   JUMPF_abs              $AC2E
  $AC2A  42                         LOADL_qimm   ; inline operand = 2
  $AC2B  D6 2F AC                   JUMP_abs               $AC2F
 >$AC2E  43                         LOADL_qimm   ; inline operand = 3
 >$AC2F  CF                         RETURN
 >$AC30  CF                         RETURN

; ============================================================
; sub $AC31   (frame_off=+0, body @ $AC36)
; ============================================================
  $AC36  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AC39  D8 45 AC                   JUMPF_abs              $AC45
  $AC3C  8D FD                      BYTE_PUSH_imm1         -3
  $AC3E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AC41  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AC45  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AC48  D8 4F AC                   JUMPF_abs              $AC4F
  $AC4B  4A                         LOADL_qimm   ; inline operand = 10
  $AC4C  D6 50 AC                   JUMP_abs               $AC50
 >$AC4F  45                         LOADL_qimm   ; inline operand = 5
 >$AC50  B3                         PUSHL
  $AC51  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AC54  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AC57  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AC5B  CF                         RETURN

; ============================================================
; sub $AC5C   (frame_off=+0, body @ $AC61)
; ============================================================
  $AC61  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AC64  5B                         LOADR_qimm   ; inline operand = 11
  $AC65  C1                         CMPNE
  $AC66  D8 91 AC                   JUMPF_abs              $AC91
  $AC69  8D 14                      BYTE_PUSH_imm1         +20
  $AC6B  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $AC6F  B3                         PUSHL
  $AC70  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AC73  75                         ADD_qimm   ; inline operand = 5
  $AC74  D3                         BYTE_DEREF
  $AC75  B3                         PUSHL
  $AC76  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AC79  74                         ADD_qimm   ; inline operand = 4
  $AC7A  D3                         BYTE_DEREF
  $AC7B  B4                         POPR
  $AC7C  BB                         ADD
  $AC7D  53                         LOADR_qimm   ; inline operand = 3
  $AC7E  B8                         UDIV
  $AC7F  B3                         PUSHL
  $AC80  89 64                      BYTE_LOADL_imm1        +100
  $AC82  B4                         POPR
  $AC83  BC                         SUB
  $AC84  B4                         POPR
  $AC85  BB                         ADD
  $AC86  B3                         PUSHL
  $AC87  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AC8B  D8 91 AC                   JUMPF_abs              $AC91
  $AC8E  AC 93 B3                   CALL_abs               $B393 (announce_officer_captured) {bytecode}
 >$AC91  CF                         RETURN

; ============================================================
; sub $AC92   (frame_off=-1, body @ $AC97)
; ============================================================
  $AC97  41                         LOADL_qimm   ; inline operand = 1
  $AC98  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC9B  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AC9E  D5 F9 FF 06 00 CE AD 54 AD 69 AD 8D ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 7=>$AD54 8=>$AD69 9=>$AD8D 10=>$AD1F 11=>$AD9C 12=>$ACB1 default=>$ADCE
 >$ACB1  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $ACB4  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ACB8  B3                         PUSHL
  $ACB9  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $ACBD  D8 10 AD                   JUMPF_abs              $AD10
  $ACC0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $ACC3  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $ACC7  D8 10 AD                   JUMPF_abs              $AD10
  $ACCA  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $ACCD  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $ACD1  D7 10 AD                   JUMPT_abs              $AD10
  $ACD4  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ACD7  60                         PUSH_qimm   ; inline operand = 0
  $ACD8  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $ACDB  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACDF  B3                         PUSHL
  $ACE0  8E 39 BD                   PUSH_imm2              $BD39 (msg_master)
  $ACE3  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ACE7  AA 2F 78                   PUSH_abs               $782F (active_record)
  $ACEA  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $ACEE  D0                         INC
  $ACEF  B3                         PUSHL
  $ACF0  60                         PUSH_qimm   ; inline operand = 0
  $ACF1  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $ACF4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACF8  B3                         PUSHL
  $ACF9  8E 46 BD                   PUSH_imm2              $BD46 (msg_of_province_has_brought)
  $ACFC  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $AD00  AA 46 7D                   PUSH_abs               $7D46 (develop_flood_amt)
  $AD03  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $AD06  8E 66 BD                   PUSH_imm2              $BD66
  $AD09  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $AD0D  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$AD10  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AD13  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
  $AD17  40                         LOADL_qimm   ; inline operand = 0
  $AD18  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
 >$AD1B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD1E  CF                         RETURN
 >$AD1F  AC 5C AC                   CALL_abs               $AC5C (roll_capture_officer) {bytecode}
  $AD22  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD25  D7 1B AD                   JUMPT_abs              $AD1B
  $AD28  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AD2B  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $AD2F  51                         LOADR_qimm   ; inline operand = 1
  $AD30  C0                         CMPEQ
  $AD31  D8 38 AD                   JUMPF_abs              $AD38
  $AD34  4A                         LOADL_qimm   ; inline operand = 10
  $AD35  D6 39 AD                   JUMP_abs               $AD39
 >$AD38  45                         LOADL_qimm   ; inline operand = 5
 >$AD39  B3                         PUSHL
  $AD3A  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AD3D  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AD40  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AD44  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AD47  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AD4A  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AD4D  E9 A3 93 06                CALL_abs_imm1          $93A3 (apply_recruit_result) {native}, $06
  $AD51  D6 1B AD                   JUMP_abs               $AD1B
 >$AD54  AC 5C AC                   CALL_abs               $AC5C (roll_capture_officer) {bytecode}
  $AD57  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD5A  D7 63 AD                   JUMPT_abs              $AD63
  $AD5D  AC 16 B4                   CALL_abs               $B416 (apply_recruit_join) {bytecode}
  $AD60  D6 1B AD                   JUMP_abs               $AD1B
 >$AD63  AC 31 AC                   CALL_abs               $AC31 (apply_diplo_support) {bytecode}
  $AD66  D6 1B AD                   JUMP_abs               $AD1B
 >$AD69  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD6C  D7 7F AD                   JUMPT_abs              $AD7F
  $AD6F  AC 5C AC                   CALL_abs               $AC5C (roll_capture_officer) {bytecode}
  $AD72  64                         PUSH_qimm   ; inline operand = 4
  $AD73  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $AD76  72                         ADD_qimm   ; inline operand = 2
  $AD77  B4                         POPR
  $AD78  B3                         PUSHL
  $AD79  D3                         BYTE_DEREF
  $AD7A  DB                         OR
 >$AD7B  D4                         BYTE_POPSTORE
  $AD7C  D6 1B AD                   JUMP_abs               $AD1B
 >$AD7F  AC 31 AC                   CALL_abs               $AC31 (apply_diplo_support) {bytecode}
  $AD82  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $AD85  7A                         ADD_qimm   ; inline operand = 10
  $AD86  B3                         PUSHL
  $AD87  8A FF 00                   LOADL_imm2             $00FF
  $AD8A  D6 7B AD                   JUMP_abs               $AD7B
 >$AD8D  AC 5C AC                   CALL_abs               $AC5C (roll_capture_officer) {bytecode}
  $AD90  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD93  D7 63 AD                   JUMPT_abs              $AD63
  $AD96  AC EB B3                   CALL_abs               $B3EB (apply_defect_result) {bytecode}
  $AD99  D6 1B AD                   JUMP_abs               $AD1B
 >$AD9C  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD9F  D7 A8 AD                   JUMPT_abs              $ADA8
  $ADA2  AC D2 B3                   CALL_abs               $B3D2 (apply_capture_loyalty) {bytecode}
  $ADA5  D6 1B AD                   JUMP_abs               $AD1B
 >$ADA8  AC 31 AC                   CALL_abs               $AC31 (apply_diplo_support) {bytecode}
  $ADAB  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $ADAE  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $ADB2  D8 1B AD                   JUMPF_abs              $AD1B
  $ADB5  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ADB8  60                         PUSH_qimm   ; inline operand = 0
  $ADB9  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $ADBC  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ADC0  B3                         PUSHL
  $ADC1  8E 7C BD                   PUSH_imm2              $BD7C (msg_has_unwisely_brought_a_forged)
  $ADC4  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $ADC8  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $ADCB  D6 1B AD                   JUMP_abs               $AD1B
 >$ADCE  40                         LOADL_qimm   ; inline operand = 0
  $ADCF  A2 FF FF                   BYTE_STORE_far         $FFFF
  $ADD2  D6 1B AD                   JUMP_abs               $AD1B

; ============================================================
; sub $ADD5   (frame_off=+0, body @ $ADDA)
; ============================================================
  $ADDA  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $ADDD  55                         LOADR_qimm   ; inline operand = 5
  $ADDE  C0                         CMPEQ
  $ADDF  D8 FD AD                   JUMPF_abs              $ADFD
  $ADE2  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADE5  55                         LOADR_qimm   ; inline operand = 5
  $ADE6  C9                         UCMPGE
  $ADE7  D8 FD AD                   JUMPF_abs              $ADFD
  $ADEA  8D 64                      BYTE_PUSH_imm1         +100
  $ADEC  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $ADEF  7C                         ADD_qimm   ; inline operand = 12
  $ADF0  B4                         POPR
  $ADF1  B3                         PUSHL
  $ADF2  B0                         DEREF
  $ADF3  B8                         UDIV
  $ADF4  B1                         POPSTORE
  $ADF5  40                         LOADL_qimm   ; inline operand = 0
  $ADF6  A8 5D 7C                   STORE_abs              $7C5D (captured_commander)
  $ADF9  40                         LOADL_qimm   ; inline operand = 0
  $ADFA  A8 00 7C                   STORE_abs              $7C00
 >$ADFD  CF                         RETURN

; ============================================================
; sub $ADFE   (frame_off=-1, body @ $AE03)
; ============================================================
  $AE03  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $AE06  A8 4A 7D                   STORE_abs              $7D4A (cmd_aux_ruler)
  $AE09  A4 36 7D                   LOADL_abs              $7D36 (recruit_target_prov)
  $AE0C  A8 4C 7D                   STORE_abs              $7D4C (cmd_subtarget)
  $AE0F  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AE12  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AE15  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $AE19  A9 4E 7D                   BYTE_STORE_abs         $7D4E
  $AE1C  AC 92 AC                   CALL_abs               $AC92 (resolve_command_outcome) {bytecode}
  $AE1F  D8 23 AE                   JUMPF_abs              $AE23
  $AE22  CF                         RETURN
 >$AE23  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AE26  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AE2A  D8 3E AE                   JUMPF_abs              $AE3E
  $AE2D  8E 91 A3                   PUSH_imm2              $A391
  $AE30  8E E2 00                   PUSH_imm2              $00E2
  $AE33  62                         PUSH_qimm   ; inline operand = 2
  $AE34  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AE38  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE3B  D6 55 AE                   JUMP_abs               $AE55
 >$AE3E  AC EE AB                   CALL_abs               $ABEE (resolve_diplo_outcome) {bytecode}
  $AE41  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE44  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $AE47  D8 55 AE                   JUMPF_abs              $AE55
  $AE4A  8E 91 A3                   PUSH_imm2              $A391
  $AE4D  8E E2 00                   PUSH_imm2              $00E2
  $AE50  62                         PUSH_qimm   ; inline operand = 2
  $AE51  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$AE55  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE58  D1                         DEC
  $AE59  D2                         LSHIFT1
  $AE5A  8C A4 BD                   LOADR_imm2             $BDA4
  $AE5D  BB                         ADD
  $AE5E  B0                         DEREF
  $AE5F  DD                         CALLPTR
  $AE60  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AE63  B3                         PUSHL
  $AE64  E9 D5 AD 02                CALL_abs_imm1          $ADD5 (cleanup_recruit_march) {bytecode}, $02
  $AE68  CF                         RETURN

; ============================================================
; sub $AE69   (frame_off=+0, body @ $AE6E)
; ============================================================
  $AE6E  AC EC A9                   CALL_abs               $A9EC (resolve_persuade) {bytecode}
  $AE71  73                         ADD_qimm   ; inline operand = 3
  $AE72  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
  $AE75  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $AE78  55                         LOADR_qimm   ; inline operand = 5
  $AE79  C9                         UCMPGE
  $AE7A  D8 98 AE                   JUMPF_abs              $AE98
  $AE7D  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AE80  D9 03 00 03 00 91 AE 02 00 99 AE 0A ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 3=>$AE91 2=>$AE99 10=>$AEA6 default=>$AE98
 >$AE91  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $AE94  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
 >$AE98  CF                         RETURN
 >$AE99  62                         PUSH_qimm   ; inline operand = 2
  $AE9A  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AE9D  77                         ADD_qimm   ; inline operand = 7
  $AE9E  B4                         POPR
  $AE9F  B3                         PUSHL
  $AEA0  D3                         BYTE_DEREF
  $AEA1  DB                         OR
  $AEA2  D4                         BYTE_POPSTORE
  $AEA3  D6 98 AE                   JUMP_abs               $AE98
 >$AEA6  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $AEA9  D9 02 00 02 00 91 AE 01 00 B6 AE 98 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 2=>$AE91 1=>$AEB6 default=>$AE98
 >$AEB6  8D 64                      BYTE_PUSH_imm1         +100
  $AEB8  61                         PUSH_qimm   ; inline operand = 1
  $AEB9  A4 4A 7D                   LOADL_abs              $7D4A (cmd_aux_ruler)
  $AEBC  8F 17                      BYTE_ADD_imm1          +23
  $AEBE  B3                         PUSHL
  $AEBF  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $AEC3  D6 98 AE                   JUMP_abs               $AE98

; ============================================================
; sub $AEC6   (frame_off=+0, body @ $AECB)
; ============================================================
  $AECB  A0 0B 00                   BYTE_LOADL_far         $000B
  $AECE  D9 02 00 01 00 DB AE 02 00 E8 AE 0C ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$AEDB 2=>$AEE8 default=>$AF0C
 >$AEDB  41                         LOADL_qimm   ; inline operand = 1
 >$AEDC  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
 >$AEDF  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $AEE2  B3                         PUSHL
  $AEE3  E9 D5 AD 02                CALL_abs_imm1          $ADD5 (cleanup_recruit_march) {bytecode}, $02
  $AEE7  CF                         RETURN
 >$AEE8  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AEEB  D8 FD AE                   JUMPF_abs              $AEFD
  $AEEE  AC 21 A7                   CALL_abs               $A721 (update_target_affinity) {bytecode}
  $AEF1  D7 FD AE                   JUMPT_abs              $AEFD
  $AEF4  8D FD                      BYTE_PUSH_imm1         -3
  $AEF6  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AEF9  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AEFD  65                         PUSH_qimm   ; inline operand = 5
  $AEFE  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AF01  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AF04  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AF08  42                         LOADL_qimm   ; inline operand = 2
  $AF09  D6 DC AE                   JUMP_abs               $AEDC
 >$AF0C  AC 69 AE                   CALL_abs               $AE69 (apply_search_result) {bytecode}
  $AF0F  D6 DF AE                   JUMP_abs               $AEDF

; ============================================================
; sub $AF12   (frame_off=-1, body @ $AF17)
; ============================================================
  $AF17  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AF1A  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AF1E  D8 32 AF                   JUMPF_abs              $AF32
  $AF21  8E E6 A4                   PUSH_imm2              $A4E6
  $AF24  8E E2 00                   PUSH_imm2              $00E2
  $AF27  62                         PUSH_qimm   ; inline operand = 2
  $AF28  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AF2C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF2F  D6 6D AF                   JUMP_abs               $AF6D
 >$AF32  AC E9 A7                   CALL_abs               $A7E9 (roll_recruit_success) {bytecode}
  $AF35  D8 3E AF                   JUMPF_abs              $AF3E
  $AF38  8A FF 00                   LOADL_imm2             $00FF
  $AF3B  D6 59 AF                   JUMP_abs               $AF59
 >$AF3E  AC 21 A7                   CALL_abs               $A721 (update_target_affinity) {bytecode}
  $AF41  D7 4A AF                   JUMPT_abs              $AF4A
  $AF44  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AF47  D7 58 AF                   JUMPT_abs              $AF58
 >$AF4A  AC 7C A7                   CALL_abs               $A77C (roll_persuade_success) {bytecode}
  $AF4D  D8 54 AF                   JUMPF_abs              $AF54
  $AF50  42                         LOADL_qimm   ; inline operand = 2
  $AF51  D6 59 AF                   JUMP_abs               $AF59
 >$AF54  43                         LOADL_qimm   ; inline operand = 3
  $AF55  D6 59 AF                   JUMP_abs               $AF59
 >$AF58  41                         LOADL_qimm   ; inline operand = 1
 >$AF59  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF5C  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $AF5F  D8 6D AF                   JUMPF_abs              $AF6D
  $AF62  8E E6 A4                   PUSH_imm2              $A4E6
  $AF65  8E E2 00                   PUSH_imm2              $00E2
  $AF68  62                         PUSH_qimm   ; inline operand = 2
  $AF69  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$AF6D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF70  8C FF 00                   LOADR_imm2             $00FF
  $AF73  C0                         CMPEQ
  $AF74  D8 88 AF                   JUMPF_abs              $AF88
  $AF77  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AF7A  D8 90 AF                   JUMPF_abs              $AF90
  $AF7D  63                         PUSH_qimm   ; inline operand = 3
  $AF7E  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AF81  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $AF85  D6 90 AF                   JUMP_abs               $AF90
 >$AF88  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF8B  B3                         PUSHL
  $AF8C  E9 C6 AE 02                CALL_abs_imm1          $AEC6 (dispatch_search_result) {bytecode}, $02
 >$AF90  CF                         RETURN

; ============================================================
; sub $AF91   (frame_off=+0, body @ $AF96)
; ============================================================
  $AF96  A0 0B 00                   BYTE_LOADL_far         $000B
  $AF99  D9 02 00 01 00 A6 AF 02 00 DA AF F8 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$AFA6 2=>$AFDA default=>$AFF8
 >$AFA6  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $AFA9  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
  $AFAD  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AFB0  D8 CA AF                   JUMPF_abs              $AFCA
  $AFB3  6A                         PUSH_qimm   ; inline operand = 10
  $AFB4  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AFB7  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AFBA  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AFBE  8D FD                      BYTE_PUSH_imm1         -3
  $AFC0  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AFC3  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $AFC7  D6 D5 AF                   JUMP_abs               $AFD5
 >$AFCA  65                         PUSH_qimm   ; inline operand = 5
  $AFCB  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AFCE  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AFD1  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
 >$AFD5  42                         LOADL_qimm   ; inline operand = 2
 >$AFD6  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
 >$AFD9  CF                         RETURN
 >$AFDA  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $AFDD  D8 E8 AF                   JUMPF_abs              $AFE8
  $AFE0  63                         PUSH_qimm   ; inline operand = 3
  $AFE1  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AFE4  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
 >$AFE8  8D FD                      BYTE_PUSH_imm1         -3
  $AFEA  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $AFED  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AFF0  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $AFF4  40                         LOADL_qimm   ; inline operand = 0
  $AFF5  D6 D6 AF                   JUMP_abs               $AFD6
 >$AFF8  AC EC A9                   CALL_abs               $A9EC (resolve_persuade) {bytecode}
  $AFFB  73                         ADD_qimm   ; inline operand = 3
  $AFFC  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
  $AFFF  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B002  55                         LOADR_qimm   ; inline operand = 5
  $B003  C9                         UCMPGE
  $B004  D8 D9 AF                   JUMPF_abs              $AFD9
  $B007  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $B00A  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
  $B00E  D6 D9 AF                   JUMP_abs               $AFD9

; ============================================================
; sub $B011   (frame_off=-1, body @ $B016)
; ============================================================
  $B016  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $B019  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B01D  D7 2D B0                   JUMPT_abs              $B02D
  $B020  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B023  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $B026  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B02A  D8 42 B0                   JUMPF_abs              $B042
 >$B02D  AA 4A 7D                   PUSH_abs               $7D4A (cmd_aux_ruler)
  $B030  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B034  D7 3D B0                   JUMPT_abs              $B03D
  $B037  AC 32 A8                   CALL_abs               $A832 (roll_officer_flee) {bytecode}
  $B03A  D7 41 B0                   JUMPT_abs              $B041
 >$B03D  42                         LOADL_qimm   ; inline operand = 2
  $B03E  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
 >$B041  CF                         RETURN
 >$B042  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $B045  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B049  D8 5D B0                   JUMPF_abs              $B05D
  $B04C  8E EB A5                   PUSH_imm2              $A5EB
  $B04F  8E E2 00                   PUSH_imm2              $00E2
  $B052  62                         PUSH_qimm   ; inline operand = 2
  $B053  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B057  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B05A  D6 86 B0                   JUMP_abs               $B086
 >$B05D  AC E9 A7                   CALL_abs               $A7E9 (roll_recruit_success) {bytecode}
  $B060  D8 67 B0                   JUMPF_abs              $B067
  $B063  42                         LOADL_qimm   ; inline operand = 2
  $B064  D6 72 B0                   JUMP_abs               $B072
 >$B067  AC 7C A7                   CALL_abs               $A77C (roll_persuade_success) {bytecode}
  $B06A  D8 71 B0                   JUMPF_abs              $B071
  $B06D  41                         LOADL_qimm   ; inline operand = 1
  $B06E  D6 72 B0                   JUMP_abs               $B072
 >$B071  43                         LOADL_qimm   ; inline operand = 3
 >$B072  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B075  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $B078  D8 86 B0                   JUMPF_abs              $B086
  $B07B  8E EB A5                   PUSH_imm2              $A5EB
  $B07E  8E E2 00                   PUSH_imm2              $00E2
  $B081  62                         PUSH_qimm   ; inline operand = 2
  $B082  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$B086  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B089  B3                         PUSHL
  $B08A  E9 91 AF 02                CALL_abs_imm1          $AF91 (dispatch_market_result) {bytecode}, $02
  $B08E  CF                         RETURN

; ============================================================
; sub $B08F   (frame_off=-1, body @ $B094)
; ============================================================
  $B094  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $B097  55                         LOADR_qimm   ; inline operand = 5
  $B098  B8                         UDIV
  $B099  B3                         PUSHL
  $B09A  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B09E  B3                         PUSHL
  $B09F  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $B0A2  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B0A6  B4                         POPR
  $B0A7  BB                         ADD
  $B0A8  B3                         PUSHL
  $B0A9  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B0AC  5A                         LOADR_qimm   ; inline operand = 10
  $B0AD  B5                         MULT
  $B0AE  B4                         POPR
  $B0AF  BB                         ADD
  $B0B0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B0B3  A0 0B 00                   BYTE_LOADL_far         $000B
  $B0B6  B3                         PUSHL
  $B0B7  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B0BA  74                         ADD_qimm   ; inline operand = 4
  $B0BB  D3                         BYTE_DEREF
  $B0BC  B4                         POPR
  $B0BD  BB                         ADD
  $B0BE  51                         LOADR_qimm   ; inline operand = 1
  $B0BF  BE                         URSHIFT
  $B0C0  B3                         PUSHL
  $B0C1  DE FF FF                   LEAL_far               $FFFF
  $B0C4  B3                         PUSHL
  $B0C5  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B0C9  65                         PUSH_qimm   ; inline operand = 5
  $B0CA  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B0CE  B3                         PUSHL
  $B0CF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B0D2  B4                         POPR
  $B0D3  BB                         ADD
  $B0D4  CF                         RETURN

; ============================================================
; sub $B0D5   (frame_off=-1, body @ $B0DA)
; ============================================================
  $B0DA  0C                         LOADL_quick   ; inline operand = 12
  $B0DB  A6 34 7D                   LOADR_abs              $7D34 (cmd_target)
  $B0DE  C0                         CMPEQ
  $B0DF  D8 F4 B0                   JUMPF_abs              $B0F4
  $B0E2  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B0E5  74                         ADD_qimm   ; inline operand = 4
  $B0E6  D3                         BYTE_DEREF
  $B0E7  51                         LOADR_qimm   ; inline operand = 1
  $B0E8  BE                         URSHIFT
  $B0E9  B3                         PUSHL
  $B0EA  89 32                      BYTE_LOADL_imm1        +50
  $B0EC  B4                         POPR
  $B0ED  BC                         SUB
  $B0EE  B3                         PUSHL
  $B0EF  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B0F3  CF                         RETURN
 >$B0F4  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B0F7  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B0FB  B3                         PUSHL
  $B0FC  3C                         PUSH_quick   ; inline operand = 12
  $B0FD  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B101  B4                         POPR
  $B102  BB                         ADD
  $B103  7E                         ADD_qimm   ; inline operand = 14
  $B104  D3                         BYTE_DEREF
  $B105  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B108  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B10B  5C                         LOADR_qimm   ; inline operand = 12
  $B10C  C0                         CMPEQ
  $B10D  D8 23 B1                   JUMPF_abs              $B123
  $B110  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B113  B3                         PUSHL
  $B114  89 69                      BYTE_LOADL_imm1        +105
  $B116  B4                         POPR
  $B117  BC                         SUB
  $B118  B3                         PUSHL
  $B119  E9 8F B0 02                CALL_abs_imm1          $B08F (calc_persuade_score) {bytecode}, $02
  $B11D  B3                         PUSHL
  $B11E  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B122  CF                         RETURN
 >$B123  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B126  53                         LOADR_qimm   ; inline operand = 3
  $B127  B5                         MULT
  $B128  B3                         PUSHL
  $B129  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B12D  B3                         PUSHL
  $B12E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B131  B3                         PUSHL
  $B132  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B135  74                         ADD_qimm   ; inline operand = 4
  $B136  D3                         BYTE_DEREF
  $B137  8F 64                      BYTE_ADD_imm1          +100
  $B139  B4                         POPR
  $B13A  BC                         SUB
  $B13B  55                         LOADR_qimm   ; inline operand = 5
  $B13C  B8                         UDIV
  $B13D  B3                         PUSHL
  $B13E  60                         PUSH_qimm   ; inline operand = 0
  $B13F  3C                         PUSH_quick   ; inline operand = 12
  $B140  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $B144  B3                         PUSHL
  $B145  6C                         PUSH_qimm   ; inline operand = 12
  $B146  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B14A  53                         LOADR_qimm   ; inline operand = 3
  $B14B  B5                         MULT
  $B14C  8F 1E                      BYTE_ADD_imm1          +30
  $B14E  B4                         POPR
  $B14F  BC                         SUB
  $B150  B4                         POPR
  $B151  BB                         ADD
  $B152  B3                         PUSHL
  $B153  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B157  CF                         RETURN

; ============================================================
; sub $B158   (frame_off=+0, body @ $B15D)
; ============================================================
  $B15D  0C                         LOADL_quick   ; inline operand = 12
  $B15E  8F 15                      BYTE_ADD_imm1          +21
  $B160  D3                         BYTE_DEREF
  $B161  B3                         PUSHL
  $B162  E9 8F B0 02                CALL_abs_imm1          $B08F (calc_persuade_score) {bytecode}, $02
  $B166  B3                         PUSHL
  $B167  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B16B  CF                         RETURN

; ============================================================
; sub $B16C   (frame_off=-1, body @ $B171)
; ============================================================
  $B171  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B174  73                         ADD_qimm   ; inline operand = 3
  $B175  D3                         BYTE_DEREF
  $B176  8B 40                      BYTE_LOADR_imm1        +64
  $B178  DA                         AND
  $B179  D8 7E B1                   JUMPF_abs              $B17E
  $B17C  40                         LOADL_qimm   ; inline operand = 0
  $B17D  CF                         RETURN
 >$B17E  3C                         PUSH_quick   ; inline operand = 12
  $B17F  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B183  D8 C0 B1                   JUMPF_abs              $B1C0
  $B186  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B189  1C                         LOADR_quick   ; inline operand = 12
  $B18A  C0                         CMPEQ
  $B18B  D8 BE B1                   JUMPF_abs              $B1BE
  $B18E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B191  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B195  D8 BE B1                   JUMPF_abs              $B1BE
  $B198  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B19B  75                         ADD_qimm   ; inline operand = 5
  $B19C  D3                         BYTE_DEREF
  $B19D  51                         LOADR_qimm   ; inline operand = 1
  $B19E  BE                         URSHIFT
  $B19F  B3                         PUSHL
  $B1A0  89 50                      BYTE_LOADL_imm1        +80
  $B1A2  B4                         POPR
  $B1A3  BC                         SUB
  $B1A4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B1A7  6A                         PUSH_qimm   ; inline operand = 10
  $B1A8  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B1AC  B3                         PUSHL
  $B1AD  DE FF FF                   LEAL_far               $FFFF
  $B1B0  B3                         PUSHL
  $B1B1  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B1B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B1B8  B3                         PUSHL
  $B1B9  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B1BD  CF                         RETURN
 >$B1BE  40                         LOADL_qimm   ; inline operand = 0
  $B1BF  CF                         RETURN
 >$B1C0  3C                         PUSH_quick   ; inline operand = 12
  $B1C1  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B1C5  D7 D3 B1                   JUMPT_abs              $B1D3
  $B1C8  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B1CB  3C                         PUSH_quick   ; inline operand = 12
  $B1CC  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B1D0  D8 EB B1                   JUMPF_abs              $B1EB
 >$B1D3  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B1D6  5C                         LOADR_qimm   ; inline operand = 12
  $B1D7  C0                         CMPEQ
  $B1D8  D8 E9 B1                   JUMPF_abs              $B1E9
  $B1DB  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B1DE  1C                         LOADR_quick   ; inline operand = 12
  $B1DF  C1                         CMPNE
  $B1E0  D8 E9 B1                   JUMPF_abs              $B1E9
  $B1E3  3C                         PUSH_quick   ; inline operand = 12
  $B1E4  E9 58 B1 02                CALL_abs_imm1          $B158 (roll_by_officer_field21) {bytecode}, $02
  $B1E8  CF                         RETURN
 >$B1E9  40                         LOADL_qimm   ; inline operand = 0
  $B1EA  CF                         RETURN
 >$B1EB  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B1EE  3C                         PUSH_quick   ; inline operand = 12
  $B1EF  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $B1F3  D8 00 B2                   JUMPF_abs              $B200
  $B1F6  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B1F9  56                         LOADR_qimm   ; inline operand = 6
  $B1FA  C7                         UCMPLE
  $B1FB  D8 00 B2                   JUMPF_abs              $B200
  $B1FE  40                         LOADL_qimm   ; inline operand = 0
  $B1FF  CF                         RETURN
 >$B200  0C                         LOADL_quick   ; inline operand = 12
  $B201  A6 34 7D                   LOADR_abs              $7D34 (cmd_target)
  $B204  C0                         CMPEQ
  $B205  D8 2B B2                   JUMPF_abs              $B22B
  $B208  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B20B  57                         LOADR_qimm   ; inline operand = 7
  $B20C  C9                         UCMPGE
  $B20D  D7 18 B2                   JUMPT_abs              $B218
  $B210  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B213  5A                         LOADR_qimm   ; inline operand = 10
  $B214  C7                         UCMPLE
  $B215  D8 29 B2                   JUMPF_abs              $B229
 >$B218  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B21B  72                         ADD_qimm   ; inline operand = 2
  $B21C  B0                         DEREF
  $B21D  B3                         PUSHL
  $B21E  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B222  51                         LOADR_qimm   ; inline operand = 1
  $B223  C0                         CMPEQ
  $B224  D8 2B B2                   JUMPF_abs              $B22B
  $B227  40                         LOADL_qimm   ; inline operand = 0
  $B228  CF                         RETURN
 >$B229  40                         LOADL_qimm   ; inline operand = 0
  $B22A  CF                         RETURN
 >$B22B  3C                         PUSH_quick   ; inline operand = 12
  $B22C  E9 D5 B0 02                CALL_abs_imm1          $B0D5 (roll_target_response) {bytecode}, $02
  $B230  CF                         RETURN

; ============================================================
; sub $B231   (frame_off=-88, body @ $B236)
; ============================================================
  $B236  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $B239  5F                         LOADR_qimm   ; inline operand = 15
  $B23A  DA                         AND
  $B23B  51                         LOADR_qimm   ; inline operand = 1
  $B23C  C0                         CMPEQ
  $B23D  D8 46 B2                   JUMPF_abs              $B246
  $B240  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B243  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
 >$B246  A5 46 78                   BYTE_LOADL_abs         $7846 (msg_speed)
  $B249  D2                         LSHIFT1
  $B24A  D2                         LSHIFT1
  $B24B  72                         ADD_qimm   ; inline operand = 2
  $B24C  A8 EF 7B                   STORE_abs              $7BEF (march_step_count)
  $B24F  40                         LOADL_qimm   ; inline operand = 0
  $B250  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $B253  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B256  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B25A  A8 36 7D                   STORE_abs              $7D36 (recruit_target_prov)
  $B25D  40                         LOADL_qimm   ; inline operand = 0
  $B25E  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
  $B261  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B264  DE AE FF                   LEAL_far               $FFAE
  $B267  B3                         PUSHL
  $B268  8E CE BC                   PUSH_imm2              $BCCE
  $B26B  8E F0 00                   PUSH_imm2              $00F0
  $B26E  62                         PUSH_qimm   ; inline operand = 2
  $B26F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B273  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B276  55                         LOADR_qimm   ; inline operand = 5
  $B277  C0                         CMPEQ
  $B278  D8 80 B2                   JUMPF_abs              $B280
  $B27B  81 B0                      LOADL_near             $B0
  $B27D  A8 00 7C                   STORE_abs              $7C00
 >$B280  DE AE FF                   LEAL_far               $FFAE
  $B283  85 A8                      STORE_near             $A8
 >$B285  81 A8                      LOADL_near             $A8
  $B287  72                         ADD_qimm   ; inline operand = 2
  $B288  85 A8                      STORE_near             $A8
  $B28A  8F FE                      BYTE_ADD_imm1          -2
  $B28C  B0                         DEREF
  $B28D  85 AC                      STORE_near             $AC
  $B28F  81 A8                      LOADL_near             $A8
  $B291  B0                         DEREF
  $B292  85 AA                      STORE_near             $AA
  $B294  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B297  51                         LOADR_qimm   ; inline operand = 1
  $B298  C9                         UCMPGE
  $B299  D8 A0 B2                   JUMPF_abs              $B2A0
  $B29C  41                         LOADL_qimm   ; inline operand = 1
  $B29D  D6 A1 B2                   JUMP_abs               $B2A1
 >$B2A0  40                         LOADL_qimm   ; inline operand = 0
 >$B2A1  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $B2A4  87 AA                      PUSH_near              $AA
  $B2A6  87 AC                      PUSH_near              $AC
  $B2A8  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
  $B2AC  87 AA                      PUSH_near              $AA
  $B2AE  E9 6C B1 02                CALL_abs_imm1          $B16C (eval_command_target) {bytecode}, $02
  $B2B2  D8 F8 B2                   JUMPF_abs              $B2F8
  $B2B5  81 AA                      LOADL_near             $AA
  $B2B7  A8 3A 7D                   STORE_abs              $7D3A (target_prov_idx)
  $B2BA  A8 4A 7D                   STORE_abs              $7D4A (cmd_aux_ruler)
  $B2BD  87 AA                      PUSH_near              $AA
  $B2BF  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B2C3  A8 3C 7D                   STORE_abs              $7D3C
  $B2C6  A8 4C 7D                   STORE_abs              $7D4C (cmd_subtarget)
  $B2C9  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $B2CC  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B2CF  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $B2D3  A9 4E 7D                   BYTE_STORE_abs         $7D4E
  $B2D6  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B2D9  5C                         LOADR_qimm   ; inline operand = 12
  $B2DA  C0                         CMPEQ
  $B2DB  D8 E4 B2                   JUMPF_abs              $B2E4
  $B2DE  AC 11 B0                   CALL_abs               $B011 (resolve_market) {bytecode}
  $B2E1  D6 E7 B2                   JUMP_abs               $B2E7
 >$B2E4  AC 12 AF                   CALL_abs               $AF12 (resolve_search) {bytecode}
 >$B2E7  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B2EA  55                         LOADR_qimm   ; inline operand = 5
  $B2EB  C9                         UCMPGE
  $B2EC  D8 F0 B2                   JUMPF_abs              $B2F0
  $B2EF  CF                         RETURN
 >$B2F0  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B2F3  52                         LOADR_qimm   ; inline operand = 2
  $B2F4  C9                         UCMPGE
  $B2F5  D7 01 B3                   JUMPT_abs              $B301
 >$B2F8  81 AA                      LOADL_near             $AA
  $B2FA  A6 34 7D                   LOADR_abs              $7D34 (cmd_target)
  $B2FD  C0                         CMPEQ
  $B2FE  D8 85 B2                   JUMPF_abs              $B285
 >$B301  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B304  51                         LOADR_qimm   ; inline operand = 1
  $B305  C7                         UCMPLE
  $B306  D8 15 B3                   JUMPF_abs              $B315
  $B309  AC FE AD                   CALL_abs               $ADFE (run_command_resolution) {bytecode}
  $B30C  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $B30F  54                         LOADR_qimm   ; inline operand = 4
  $B310  C8                         UCMPGT
  $B311  D8 15 B3                   JUMPF_abs              $B315
  $B314  CF                         RETURN
 >$B315  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $B318  55                         LOADR_qimm   ; inline operand = 5
  $B319  C0                         CMPEQ
  $B31A  D8 1E B3                   JUMPF_abs              $B31E
  $B31D  CF                         RETURN
 >$B31E  81 A8                      LOADL_near             $A8
  $B320  8F FE                      BYTE_ADD_imm1          -2
  $B322  85 A8                      STORE_near             $A8
  $B324  72                         ADD_qimm   ; inline operand = 2
  $B325  B0                         DEREF
  $B326  85 AC                      STORE_near             $AC
  $B328  81 A8                      LOADL_near             $A8
  $B32A  B0                         DEREF
  $B32B  85 AA                      STORE_near             $AA
  $B32D  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B330  51                         LOADR_qimm   ; inline operand = 1
  $B331  C9                         UCMPGE
  $B332  D8 39 B3                   JUMPF_abs              $B339
  $B335  41                         LOADL_qimm   ; inline operand = 1
  $B336  D6 3A B3                   JUMP_abs               $B33A
 >$B339  40                         LOADL_qimm   ; inline operand = 0
 >$B33A  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $B33D  87 AA                      PUSH_near              $AA
  $B33F  87 AC                      PUSH_near              $AC
  $B341  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
  $B345  81 AA                      LOADL_near             $AA
  $B347  A6 2F 78                   LOADR_abs              $782F (active_record)
  $B34A  C0                         CMPEQ
  $B34B  D8 1E B3                   JUMPF_abs              $B31E
  $B34E  CF                         RETURN

; ============================================================
; sub $B34F   (frame_off=+0, body @ $B354)
; ============================================================
  $B354  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B357  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $B35A  B3                         PUSHL
  $B35B  E9 82 8A 04                CALL_abs_imm1          $8A82 (draw_diplo_result) {native}, $04
  $B35F  CF                         RETURN

; ============================================================
; sub $B360   (frame_off=-1, body @ $B365)
; ============================================================
  $B365  41                         LOADL_qimm   ; inline operand = 1
  $B366  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B369  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B36C  D9 02 00 00 00 79 B3 01 00 81 B3 85 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$B379 1=>$B381 default=>$B385
 >$B379  40                         LOADL_qimm   ; inline operand = 0
  $B37A  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B37D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B380  CF                         RETURN
 >$B381  40                         LOADL_qimm   ; inline operand = 0
  $B382  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B385  AA 3A 7D                   PUSH_abs               $7D3A (target_prov_idx)
  $B388  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B38B  B3                         PUSHL
  $B38C  E9 82 8A 04                CALL_abs_imm1          $8A82 (draw_diplo_result) {native}, $04
  $B390  D6 7D B3                   JUMP_abs               $B37D

; ============================================================
; sub $B393   (frame_off=+0, body @ $B398)
; ============================================================
  $B398  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $B39B  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B39F  D8 D1 B3                   JUMPF_abs              $B3D1
  $B3A2  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B3A5  60                         PUSH_qimm   ; inline operand = 0
  $B3A6  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B3A9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B3AD  B3                         PUSHL
  $B3AE  8E F0 BD                   PUSH_imm2              $BDF0
  $B3B1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B3B5  60                         PUSH_qimm   ; inline operand = 0
  $B3B6  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B3B9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B3BD  B3                         PUSHL
  $B3BE  62                         PUSH_qimm   ; inline operand = 2
  $B3BF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B3C3  D2                         LSHIFT1
  $B3C4  8C AA BD                   LOADR_imm2             $BDAA
  $B3C7  BB                         ADD
  $B3C8  B0                         DEREF
  $B3C9  B3                         PUSHL
  $B3CA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B3CE  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$B3D1  CF                         RETURN

; ============================================================
; sub $B3D2   (frame_off=+0, body @ $B3D7)
; ============================================================
  $B3D7  AC 93 B3                   CALL_abs               $B393 (announce_officer_captured) {bytecode}
  $B3DA  68                         PUSH_qimm   ; inline operand = 8
  $B3DB  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B3DF  73                         ADD_qimm   ; inline operand = 3
  $B3E0  B3                         PUSHL
  $B3E1  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B3E4  78                         ADD_qimm   ; inline operand = 8
  $B3E5  B3                         PUSHL
  $B3E6  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B3EA  CF                         RETURN

; ============================================================
; sub $B3EB   (frame_off=+0, body @ $B3F0)
; ============================================================
  $B3F0  68                         PUSH_qimm   ; inline operand = 8
  $B3F1  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B3F5  73                         ADD_qimm   ; inline operand = 3
  $B3F6  B3                         PUSHL
  $B3F7  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B3FA  78                         ADD_qimm   ; inline operand = 8
  $B3FB  B3                         PUSHL
  $B3FC  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B400  6F                         PUSH_qimm   ; inline operand = 15
  $B401  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B404  73                         ADD_qimm   ; inline operand = 3
  $B405  B4                         POPR
  $B406  B3                         PUSHL
  $B407  D3                         BYTE_DEREF
  $B408  DA                         AND
  $B409  D4                         BYTE_POPSTORE
  $B40A  8D 40                      BYTE_PUSH_imm1         +64
  $B40C  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B40F  73                         ADD_qimm   ; inline operand = 3
  $B410  B4                         POPR
  $B411  B3                         PUSHL
  $B412  D3                         BYTE_DEREF
  $B413  DB                         OR
  $B414  D4                         BYTE_POPSTORE
  $B415  CF                         RETURN

; ============================================================
; sub $B416   (frame_off=+0, body @ $B41B)
; ============================================================
  $B41B  8D 10                      BYTE_PUSH_imm1         +16
  $B41D  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B421  75                         ADD_qimm   ; inline operand = 5
  $B422  B3                         PUSHL
  $B423  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B426  78                         ADD_qimm   ; inline operand = 8
  $B427  B3                         PUSHL
  $B428  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B42C  68                         PUSH_qimm   ; inline operand = 8
  $B42D  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B430  72                         ADD_qimm   ; inline operand = 2
  $B431  B4                         POPR
  $B432  B3                         PUSHL
  $B433  D3                         BYTE_DEREF
  $B434  DB                         OR
  $B435  D4                         BYTE_POPSTORE
  $B436  CF                         RETURN

; ============================================================
; sub $B437   (frame_off=-4, body @ $B43C)
; ============================================================
  $B43C  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B43F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B443  2B                         STORE_quick   ; inline operand = 11
  $B444  8D 32                      BYTE_PUSH_imm1         +50
  $B446  AA 40 7D                   PUSH_abs               $7D40 (diplo_target_ruler)
  $B449  3B                         PUSH_quick   ; inline operand = 11
  $B44A  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $B44E  0B                         LOADL_quick   ; inline operand = 11
  $B44F  79                         ADD_qimm   ; inline operand = 9
  $B450  B3                         PUSHL
  $B451  AA 40 7D                   PUSH_abs               $7D40 (diplo_target_ruler)
  $B454  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B458  D4                         BYTE_POPSTORE
  $B459  0B                         LOADL_quick   ; inline operand = 11
  $B45A  72                         ADD_qimm   ; inline operand = 2
  $B45B  D6 67 B4                   JUMP_abs               $B467
 >$B45E  0A                         LOADL_quick   ; inline operand = 10
  $B45F  8F 13                      BYTE_ADD_imm1          +19
  $B461  B3                         PUSHL
  $B462  8A FF 00                   LOADL_imm2             $00FF
  $B465  D4                         BYTE_POPSTORE
  $B466  0A                         LOADL_quick   ; inline operand = 10
 >$B467  B0                         DEREF
  $B468  2A                         STORE_quick   ; inline operand = 10
  $B469  0A                         LOADL_quick   ; inline operand = 10
  $B46A  D7 5E B4                   JUMPT_abs              $B45E
  $B46D  CF                         RETURN

; ============================================================
; sub $B46E   (frame_off=-1, body @ $B473)
; ============================================================
  $B473  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B476  8F 15                      BYTE_ADD_imm1          +21
  $B478  D3                         BYTE_DEREF
  $B479  8B 64                      BYTE_LOADR_imm1        +100
  $B47B  C9                         UCMPGE
  $B47C  D8 81 B4                   JUMPF_abs              $B481
  $B47F  40                         LOADL_qimm   ; inline operand = 0
  $B480  CF                         RETURN
 >$B481  0C                         LOADL_quick   ; inline operand = 12
  $B482  76                         ADD_qimm   ; inline operand = 6
  $B483  D3                         BYTE_DEREF
  $B484  B3                         PUSHL
  $B485  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B488  72                         ADD_qimm   ; inline operand = 2
  $B489  B0                         DEREF
  $B48A  76                         ADD_qimm   ; inline operand = 6
  $B48B  D3                         BYTE_DEREF
  $B48C  B4                         POPR
  $B48D  BB                         ADD
  $B48E  51                         LOADR_qimm   ; inline operand = 1
  $B48F  BE                         URSHIFT
  $B490  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B493  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $B496  77                         ADD_qimm   ; inline operand = 7
  $B497  B3                         PUSHL
  $B498  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B49B  7C                         ADD_qimm   ; inline operand = 12
  $B49C  B0                         DEREF
  $B49D  B3                         PUSHL
  $B49E  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B4A2  B4                         POPR
  $B4A3  B5                         MULT
  $B4A4  B3                         PUSHL
  $B4A5  0D                         LOADL_quick   ; inline operand = 13
  $B4A6  8B 64                      BYTE_LOADR_imm1        +100
  $B4A8  B5                         MULT
  $B4A9  B3                         PUSHL
  $B4AA  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B4AE  B3                         PUSHL
  $B4AF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B4B2  B3                         PUSHL
  $B4B3  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $B4B7  CF                         RETURN

; ============================================================
; sub $B4B8   (frame_off=-8, body @ $B4BD)
; ============================================================
  $B4BD  3C                         PUSH_quick   ; inline operand = 12
  $B4BE  E9 FD 86 02                CALL_abs_imm1          $86FD (count_rice_officers) {native}, $02
  $B4C2  2B                         STORE_quick   ; inline operand = 11
  $B4C3  3B                         PUSH_quick   ; inline operand = 11
  $B4C4  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B4C8  2A                         STORE_quick   ; inline operand = 10
  $B4C9  40                         LOADL_qimm   ; inline operand = 0
  $B4CA  29                         STORE_quick   ; inline operand = 9
  $B4CB  0C                         LOADL_quick   ; inline operand = 12
  $B4CC  76                         ADD_qimm   ; inline operand = 6
  $B4CD  D6 D5 B4                   JUMP_abs               $B4D5
 >$B4D0  09                         LOADL_quick   ; inline operand = 9
  $B4D1  D0                         INC
  $B4D2  29                         STORE_quick   ; inline operand = 9
  $B4D3  D1                         DEC
  $B4D4  08                         LOADL_quick   ; inline operand = 8
 >$B4D5  B0                         DEREF
  $B4D6  28                         STORE_quick   ; inline operand = 8
  $B4D7  09                         LOADL_quick   ; inline operand = 9
  $B4D8  1A                         LOADR_quick   ; inline operand = 10
  $B4D9  C1                         CMPNE
  $B4DA  D7 D0 B4                   JUMPT_abs              $B4D0
  $B4DD  08                         LOADL_quick   ; inline operand = 8
  $B4DE  CF                         RETURN

; ============================================================
; sub $B4DF   (frame_off=-4, body @ $B4E4)
; ============================================================
  $B4E4  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B4E7  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B4EB  2B                         STORE_quick   ; inline operand = 11
  $B4EC  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B4EF  7C                         ADD_qimm   ; inline operand = 12
  $B4F0  B0                         DEREF
  $B4F1  8C F4 01                   LOADR_imm2             $01F4
  $B4F4  C7                         UCMPLE
  $B4F5  D7 02 B5                   JUMPT_abs              $B502
  $B4F8  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B4FB  7C                         ADD_qimm   ; inline operand = 12
  $B4FC  B0                         DEREF
  $B4FD  1B                         LOADR_quick   ; inline operand = 11
  $B4FE  C7                         UCMPLE
  $B4FF  D8 04 B5                   JUMPF_abs              $B504
 >$B502  40                         LOADL_qimm   ; inline operand = 0
  $B503  CF                         RETURN
 >$B504  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B507  7C                         ADD_qimm   ; inline operand = 12
  $B508  B0                         DEREF
  $B509  1B                         LOADR_quick   ; inline operand = 11
  $B50A  BB                         ADD
  $B50B  51                         LOADR_qimm   ; inline operand = 1
  $B50C  BE                         URSHIFT
  $B50D  1B                         LOADR_quick   ; inline operand = 11
  $B50E  BC                         SUB
  $B50F  B3                         PUSHL
  $B510  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B513  7C                         ADD_qimm   ; inline operand = 12
  $B514  B0                         DEREF
  $B515  90 0C FE                   ADD_imm2               $FE0C
  $B518  B3                         PUSHL
  $B519  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B51D  2A                         STORE_quick   ; inline operand = 10
  $B51E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B521  7A                         ADD_qimm   ; inline operand = 10
  $B522  B0                         DEREF
  $B523  8C B8 0B                   LOADR_imm2             $0BB8
  $B526  C8                         UCMPGT
  $B527  D8 30 B5                   JUMPF_abs              $B530
  $B52A  8A B8 0B                   LOADL_imm2             $0BB8
  $B52D  D6 35 B5                   JUMP_abs               $B535
 >$B530  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B533  7A                         ADD_qimm   ; inline operand = 10
  $B534  B0                         DEREF
 >$B535  2B                         STORE_quick   ; inline operand = 11
  $B536  3B                         PUSH_quick   ; inline operand = 11
  $B537  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B53A  78                         ADD_qimm   ; inline operand = 8
  $B53B  B0                         DEREF
  $B53C  5A                         LOADR_qimm   ; inline operand = 10
  $B53D  B8                         UDIV
  $B53E  B3                         PUSHL
  $B53F  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B543  B3                         PUSHL
  $B544  AC 8B 95                   CALL_abs               $958B (sum_troop_deficit) {native}
  $B547  B3                         PUSHL
  $B548  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B54C  B3                         PUSHL
  $B54D  3A                         PUSH_quick   ; inline operand = 10
  $B54E  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B552  CF                         RETURN

; ============================================================
; sub $B553   (frame_off=-3, body @ $B558)
; ============================================================
  $B558  40                         LOADL_qimm   ; inline operand = 0
  $B559  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B55C  3C                         PUSH_quick   ; inline operand = 12
  $B55D  E9 B7 95 02                CALL_abs_imm1          $95B7 (calc_conscript_amount) {native}, $02
  $B561  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B564  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B567  72                         ADD_qimm   ; inline operand = 2
  $B568  D6 92 B5                   JUMP_abs               $B592
 >$B56B  0C                         LOADL_quick   ; inline operand = 12
  $B56C  8F 10                      BYTE_ADD_imm1          +16
  $B56E  D3                         BYTE_DEREF
  $B56F  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B572  8D 64                      BYTE_PUSH_imm1         +100
  $B574  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B577  B3                         PUSHL
  $B578  0C                         LOADL_quick   ; inline operand = 12
  $B579  8F 10                      BYTE_ADD_imm1          +16
  $B57B  B3                         PUSHL
  $B57C  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $B580  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B583  B3                         PUSHL
  $B584  0C                         LOADL_quick   ; inline operand = 12
  $B585  8F 10                      BYTE_ADD_imm1          +16
  $B587  D3                         BYTE_DEREF
  $B588  B4                         POPR
  $B589  C8                         UCMPGT
  $B58A  D8 91 B5                   JUMPF_abs              $B591
  $B58D  41                         LOADL_qimm   ; inline operand = 1
  $B58E  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B591  0C                         LOADL_quick   ; inline operand = 12
 >$B592  B0                         DEREF
  $B593  2C                         STORE_quick   ; inline operand = 12
  $B594  0C                         LOADL_quick   ; inline operand = 12
  $B595  D7 6B B5                   JUMPT_abs              $B56B
  $B598  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B59B  CF                         RETURN

; ============================================================
; sub $B59C   (frame_off=+0, body @ $B5A1)
; ============================================================
  $B5A1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5A4  8F 15                      BYTE_ADD_imm1          +21
  $B5A6  B3                         PUSHL
  $B5A7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5AA  7C                         ADD_qimm   ; inline operand = 12
  $B5AB  B0                         DEREF
  $B5AC  B3                         PUSHL
  $B5AD  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5B0  7C                         ADD_qimm   ; inline operand = 12
  $B5B1  B0                         DEREF
  $B5B2  1C                         LOADR_quick   ; inline operand = 12
  $B5B3  BC                         SUB
  $B5B4  B3                         PUSHL
  $B5B5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5B8  8F 15                      BYTE_ADD_imm1          +21
  $B5BA  D3                         BYTE_DEREF
  $B5BB  B3                         PUSHL
  $B5BC  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $B5C0  D4                         BYTE_POPSTORE
  $B5C1  0C                         LOADL_quick   ; inline operand = 12
  $B5C2  8B 32                      BYTE_LOADR_imm1        +50
  $B5C4  B8                         UDIV
  $B5C5  B3                         PUSHL
  $B5C6  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B5CA  B3                         PUSHL
  $B5CB  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5CE  8F 15                      BYTE_ADD_imm1          +21
  $B5D0  B3                         PUSHL
  $B5D1  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B5D5  0C                         LOADL_quick   ; inline operand = 12
  $B5D6  5A                         LOADR_qimm   ; inline operand = 10
  $B5D7  B5                         MULT
  $B5D8  B3                         PUSHL
  $B5D9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5DC  78                         ADD_qimm   ; inline operand = 8
  $B5DD  B4                         POPR
  $B5DE  B3                         PUSHL
  $B5DF  B0                         DEREF
  $B5E0  BC                         SUB
  $B5E1  B1                         POPSTORE
  $B5E2  3C                         PUSH_quick   ; inline operand = 12
  $B5E3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5E6  7A                         ADD_qimm   ; inline operand = 10
  $B5E7  B4                         POPR
  $B5E8  B3                         PUSHL
  $B5E9  B0                         DEREF
  $B5EA  BC                         SUB
  $B5EB  B1                         POPSTORE
  $B5EC  3C                         PUSH_quick   ; inline operand = 12
  $B5ED  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B5F0  7C                         ADD_qimm   ; inline operand = 12
  $B5F1  B4                         POPR
  $B5F2  B3                         PUSHL
  $B5F3  B0                         DEREF
  $B5F4  BC                         SUB
  $B5F5  B1                         POPSTORE
  $B5F6  CF                         RETURN

; ============================================================
; sub $B5F7   (frame_off=-4, body @ $B5FC)
; ============================================================
  $B5FC  8D 1F                      BYTE_PUSH_imm1         +31
  $B5FE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B602  8F 55                      BYTE_ADD_imm1          +85
  $B604  B3                         PUSHL
  $B605  0C                         LOADL_quick   ; inline operand = 12
  $B606  7C                         ADD_qimm   ; inline operand = 12
  $B607  B0                         DEREF
  $B608  8B 64                      BYTE_LOADR_imm1        +100
  $B60A  B8                         UDIV
  $B60B  D0                         INC
  $B60C  B3                         PUSHL
  $B60D  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $B611  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B614  A0 11 00                   BYTE_LOADL_far         $0011
  $B617  B3                         PUSHL
  $B618  63                         PUSH_qimm   ; inline operand = 3
  $B619  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B61D  73                         ADD_qimm   ; inline operand = 3
  $B61E  B3                         PUSHL
  $B61F  3E                         PUSH_quick   ; inline operand = 14
  $B620  3D                         PUSH_quick   ; inline operand = 13
  $B621  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B624  B3                         PUSHL
  $B625  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $B629  B4                         POPR
  $B62A  B8                         UDIV
  $B62B  B4                         POPR
  $B62C  BB                         ADD
  $B62D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B630  0C                         LOADL_quick   ; inline operand = 12
  $B631  7C                         ADD_qimm   ; inline operand = 12
  $B632  B0                         DEREF
  $B633  B3                         PUSHL
  $B634  8D 64                      BYTE_PUSH_imm1         +100
  $B636  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B63A  B3                         PUSHL
  $B63B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B63E  8B 64                      BYTE_LOADR_imm1        +100
  $B640  B5                         MULT
  $B641  B4                         POPR
  $B642  BB                         ADD
  $B643  B3                         PUSHL
  $B644  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B648  2A                         STORE_quick   ; inline operand = 10
  $B649  3C                         PUSH_quick   ; inline operand = 12
  $B64A  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $B64E  B3                         PUSHL
  $B64F  3A                         PUSH_quick   ; inline operand = 10
  $B650  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $B654  B3                         PUSHL
  $B655  0C                         LOADL_quick   ; inline operand = 12
  $B656  7E                         ADD_qimm   ; inline operand = 14
  $B657  B4                         POPR
  $B658  B3                         PUSHL
  $B659  B0                         DEREF
  $B65A  BC                         SUB
  $B65B  B1                         POPSTORE
  $B65C  3A                         PUSH_quick   ; inline operand = 10
  $B65D  0C                         LOADL_quick   ; inline operand = 12
  $B65E  7C                         ADD_qimm   ; inline operand = 12
  $B65F  B3                         PUSHL
  $B660  E9 32 D8 04                CALL_abs_imm1          $D832 (sub_word_floored) {native}, $04
  $B664  0C                         LOADL_quick   ; inline operand = 12
  $B665  7C                         ADD_qimm   ; inline operand = 12
  $B666  B0                         DEREF
  $B667  D7 71 B6                   JUMPT_abs              $B671
  $B66A  0C                         LOADL_quick   ; inline operand = 12
  $B66B  8F 10                      BYTE_ADD_imm1          +16
  $B66D  B3                         PUSHL
  $B66E  89 64                      BYTE_LOADL_imm1        +100
  $B670  D4                         BYTE_POPSTORE
 >$B671  CF                         RETURN

; ============================================================
; sub $B672   (frame_off=-12, body @ $B677)
; ============================================================
  $B677  0D                         LOADL_quick   ; inline operand = 13
  $B678  1D                         LOADR_quick   ; inline operand = 13
  $B679  B5                         MULT
  $B67A  29                         STORE_quick   ; inline operand = 9
  $B67B  B3                         PUSHL
  $B67C  0C                         LOADL_quick   ; inline operand = 12
  $B67D  1C                         LOADR_quick   ; inline operand = 12
  $B67E  B5                         MULT
  $B67F  2A                         STORE_quick   ; inline operand = 10
  $B680  B4                         POPR
  $B681  BB                         ADD
  $B682  28                         STORE_quick   ; inline operand = 8
  $B683  0C                         LOADL_quick   ; inline operand = 12
  $B684  53                         LOADR_qimm   ; inline operand = 3
  $B685  B5                         MULT
  $B686  B3                         PUSHL
  $B687  0D                         LOADL_quick   ; inline operand = 13
  $B688  B4                         POPR
  $B689  B8                         UDIV
  $B68A  D0                         INC
  $B68B  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B68E  0D                         LOADL_quick   ; inline operand = 13
  $B68F  53                         LOADR_qimm   ; inline operand = 3
  $B690  B5                         MULT
  $B691  B3                         PUSHL
  $B692  0C                         LOADL_quick   ; inline operand = 12
  $B693  B4                         POPR
  $B694  B8                         UDIV
  $B695  D0                         INC
  $B696  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B699  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $B69C  26                         STORE_quick   ; inline operand = 6
  $B69D  06                         LOADL_quick   ; inline operand = 6
  $B69E  74                         ADD_qimm   ; inline operand = 4
  $B69F  D6 AE B6                   JUMP_abs               $B6AE
 >$B6A2  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B6A5  B3                         PUSHL
  $B6A6  38                         PUSH_quick   ; inline operand = 8
  $B6A7  39                         PUSH_quick   ; inline operand = 9
  $B6A8  3B                         PUSH_quick   ; inline operand = 11
  $B6A9  E9 F7 B5 08                CALL_abs_imm1          $B5F7 (apply_battle_casualties_one) {bytecode}, $08
  $B6AD  0B                         LOADL_quick   ; inline operand = 11
 >$B6AE  B0                         DEREF
  $B6AF  2B                         STORE_quick   ; inline operand = 11
  $B6B0  0B                         LOADL_quick   ; inline operand = 11
  $B6B1  D7 A2 B6                   JUMPT_abs              $B6A2
  $B6B4  06                         LOADL_quick   ; inline operand = 6
  $B6B5  79                         ADD_qimm   ; inline operand = 9
  $B6B6  26                         STORE_quick   ; inline operand = 6
  $B6B7  06                         LOADL_quick   ; inline operand = 6
  $B6B8  74                         ADD_qimm   ; inline operand = 4
  $B6B9  D6 C8 B6                   JUMP_abs               $B6C8
 >$B6BC  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B6BF  B3                         PUSHL
  $B6C0  38                         PUSH_quick   ; inline operand = 8
  $B6C1  39                         PUSH_quick   ; inline operand = 9
  $B6C2  3B                         PUSH_quick   ; inline operand = 11
  $B6C3  E9 F7 B5 08                CALL_abs_imm1          $B5F7 (apply_battle_casualties_one) {bytecode}, $08
  $B6C7  0B                         LOADL_quick   ; inline operand = 11
 >$B6C8  B0                         DEREF
  $B6C9  2B                         STORE_quick   ; inline operand = 11
  $B6CA  0B                         LOADL_quick   ; inline operand = 11
  $B6CB  D7 BC B6                   JUMPT_abs              $B6BC
  $B6CE  06                         LOADL_quick   ; inline operand = 6
  $B6CF  79                         ADD_qimm   ; inline operand = 9
  $B6D0  26                         STORE_quick   ; inline operand = 6
  $B6D1  06                         LOADL_quick   ; inline operand = 6
  $B6D2  74                         ADD_qimm   ; inline operand = 4
  $B6D3  D6 E2 B6                   JUMP_abs               $B6E2
 >$B6D6  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B6D9  B3                         PUSHL
  $B6DA  38                         PUSH_quick   ; inline operand = 8
  $B6DB  3A                         PUSH_quick   ; inline operand = 10
  $B6DC  3B                         PUSH_quick   ; inline operand = 11
  $B6DD  E9 F7 B5 08                CALL_abs_imm1          $B5F7 (apply_battle_casualties_one) {bytecode}, $08
  $B6E1  0B                         LOADL_quick   ; inline operand = 11
 >$B6E2  B0                         DEREF
  $B6E3  2B                         STORE_quick   ; inline operand = 11
  $B6E4  0B                         LOADL_quick   ; inline operand = 11
  $B6E5  D7 D6 B6                   JUMPT_abs              $B6D6
  $B6E8  06                         LOADL_quick   ; inline operand = 6
  $B6E9  79                         ADD_qimm   ; inline operand = 9
  $B6EA  26                         STORE_quick   ; inline operand = 6
  $B6EB  06                         LOADL_quick   ; inline operand = 6
  $B6EC  74                         ADD_qimm   ; inline operand = 4
  $B6ED  D6 FC B6                   JUMP_abs               $B6FC
 >$B6F0  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B6F3  B3                         PUSHL
  $B6F4  38                         PUSH_quick   ; inline operand = 8
  $B6F5  3A                         PUSH_quick   ; inline operand = 10
  $B6F6  3B                         PUSH_quick   ; inline operand = 11
  $B6F7  E9 F7 B5 08                CALL_abs_imm1          $B5F7 (apply_battle_casualties_one) {bytecode}, $08
  $B6FB  0B                         LOADL_quick   ; inline operand = 11
 >$B6FC  B0                         DEREF
  $B6FD  2B                         STORE_quick   ; inline operand = 11
  $B6FE  0B                         LOADL_quick   ; inline operand = 11
  $B6FF  D7 F0 B6                   JUMPT_abs              $B6F0
  $B702  CF                         RETURN

; ============================================================
; sub $B703   (frame_off=-8, body @ $B708)
; ============================================================
  $B708  A0 0B 00                   BYTE_LOADL_far         $000B
  $B70B  D2                         LSHIFT1
  $B70C  B3                         PUSHL
  $B70D  8E F5 B9                   PUSH_imm2              $B9F5
  $B710  8E E2 00                   PUSH_imm2              $00E2
  $B713  62                         PUSH_qimm   ; inline operand = 2
  $B714  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B718  B7 0E                      LONG                   $0E
  $B71A  FC                         UNK
  $B71B  FF                         UNK
  $B71C  A0 0B 00                   BYTE_LOADL_far         $000B
  $B71F  D7 3F B7                   JUMPT_abs              $B73F
  $B722  A4 F7 7B                   LOADL_abs              $7BF7 (retreat_prov)
  $B725  72                         ADD_qimm   ; inline operand = 2
  $B726  B0                         DEREF
  $B727  B3                         PUSHL
  $B728  8E C6 B9                   PUSH_imm2              $B9C6
  $B72B  8E E2 00                   PUSH_imm2              $00E2
  $B72E  62                         PUSH_qimm   ; inline operand = 2
  $B72F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B733  B7 1A                      LONG                   $1A
  $B735  B7 0C                      LONG                   $0C
  $B737  FC                         UNK
  $B738  FF                         UNK
  $B739  B7 03                      LONG                   $03
  $B73B  B7 0E                      LONG                   $0E
  $B73D  FC                         UNK
  $B73E  FF                         UNK
 >$B73F  B7 0C                      LONG                   $0C
  $B741  FC                         UNK
  $B742  FF                         UNK
  $B743  B7 19 06 00 00 00          LONG                   $19 $06 $00 $00 $00
  $B749  B7 2E                      LONG                   $2E
  $B74B  B7 19 05 00 00 00          LONG                   $19 $05 $00 $00 $00
  $B751  B7 03                      LONG                   $03
  $B753  B7 0E                      LONG                   $0E
  $B755  F8                         UNK
  $B756  FF                         UNK
  $B757  A0 0B 00                   BYTE_LOADL_far         $000B
  $B75A  D2                         LSHIFT1
  $B75B  D2                         LSHIFT1
  $B75C  8C 1D 7C                   LOADR_imm2             $7C1D
  $B75F  BB                         ADD
  $B760  B7 16                      LONG                   $16
  $B762  B7 14                      LONG                   $14
  $B764  B7 0C                      LONG                   $0C
  $B766  F8                         UNK
  $B767  FF                         UNK
  $B768  B7 15                      LONG                   $15
  $B76A  B7 0A                      LONG                   $0A
  $B76C  D8 7E B7                   JUMPF_abs              $B77E
  $B76F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B772  D2                         LSHIFT1
  $B773  D2                         LSHIFT1
  $B774  8C 1D 7C                   LOADR_imm2             $7C1D
  $B777  BB                         ADD
  $B778  B7 16                      LONG                   $16
  $B77A  B7 0E                      LONG                   $0E
  $B77C  F8                         UNK
  $B77D  FF                         UNK
 >$B77E  B7 0F                      LONG                   $0F
  $B780  F8                         UNK
  $B781  FF                         UNK
  $B782  A0 0B 00                   BYTE_LOADL_far         $000B
  $B785  D2                         LSHIFT1
  $B786  D2                         LSHIFT1
  $B787  8C 1D 7C                   LOADR_imm2             $7C1D
  $B78A  BB                         ADD
  $B78B  B7 15                      LONG                   $15
  $B78D  B3                         PUSHL
  $B78E  B7 16                      LONG                   $16
  $B790  B7 04                      LONG                   $04
  $B792  B7 17                      LONG                   $17
  $B794  B7 19 00 00 00 00          LONG                   $19 $00 $00 $00 $00
  $B79A  B7 06                      LONG                   $06
  $B79C  CF                         RETURN

; ============================================================
; sub $B79D   (frame_off=-3, body @ $B7A2)
; ============================================================
  $B7A2  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B7A5  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B7A9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B7AC  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B7AF  72                         ADD_qimm   ; inline operand = 2
  $B7B0  D6 D2 B7                   JUMP_abs               $B7D2
 >$B7B3  0B                         LOADL_quick   ; inline operand = 11
  $B7B4  72                         ADD_qimm   ; inline operand = 2
  $B7B5  D3                         BYTE_DEREF
  $B7B6  52                         LOADR_qimm   ; inline operand = 2
  $B7B7  DA                         AND
  $B7B8  D8 D1 B7                   JUMPF_abs              $B7D1
  $B7BB  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B7BE  B3                         PUSHL
  $B7BF  0B                         LOADL_quick   ; inline operand = 11
  $B7C0  7A                         ADD_qimm   ; inline operand = 10
  $B7C1  D3                         BYTE_DEREF
  $B7C2  B4                         POPR
  $B7C3  C0                         CMPEQ
  $B7C4  D8 D1 B7                   JUMPF_abs              $B7D1
  $B7C7  0B                         LOADL_quick   ; inline operand = 11
  $B7C8  72                         ADD_qimm   ; inline operand = 2
  $B7C9  D3                         BYTE_DEREF
  $B7CA  54                         LOADR_qimm   ; inline operand = 4
  $B7CB  DA                         AND
  $B7CC  D7 D1 B7                   JUMPT_abs              $B7D1
  $B7CF  0B                         LOADL_quick   ; inline operand = 11
  $B7D0  CF                         RETURN
 >$B7D1  0B                         LOADL_quick   ; inline operand = 11
 >$B7D2  B0                         DEREF
  $B7D3  2B                         STORE_quick   ; inline operand = 11
  $B7D4  0B                         LOADL_quick   ; inline operand = 11
  $B7D5  D7 B3 B7                   JUMPT_abs              $B7B3
  $B7D8  40                         LOADL_qimm   ; inline operand = 0
  $B7D9  CF                         RETURN

; ============================================================
; sub $B7DA   (frame_off=-1, body @ $B7DF)
; ============================================================
  $B7DF  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B7E2  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B7E5  40                         LOADL_qimm   ; inline operand = 0
  $B7E6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B7E9  D6 11 B8                   JUMP_abs               $B811
 >$B7EC  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B7EF  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B7F3  D7 FF B7                   JUMPT_abs              $B7FF
  $B7F6  AC 9D B7                   CALL_abs               $B79D (find_drafted_officer) {bytecode}
  $B7F9  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $B7FC  D7 1A B8                   JUMPT_abs              $B81A
 >$B7FF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B802  D0                         INC
  $B803  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B806  D1                         DEC
  $B807  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B80A  8F 19                      BYTE_ADD_imm1          +25
  $B80C  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B80F  8F E7                      BYTE_ADD_imm1          -25
 >$B811  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B814  8B 29                      BYTE_LOADR_imm1        +41
  $B816  C6                         UCMPLT
  $B817  D7 EC B7                   JUMPT_abs              $B7EC
 >$B81A  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B81D  D7 22 B8                   JUMPT_abs              $B822
  $B820  40                         LOADL_qimm   ; inline operand = 0
  $B821  CF                         RETURN
 >$B822  48                         LOADL_qimm   ; inline operand = 8
  $B823  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $B826  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B829  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $B82C  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B82F  72                         ADD_qimm   ; inline operand = 2
  $B830  D3                         BYTE_DEREF
  $B831  52                         LOADR_qimm   ; inline operand = 2
  $B832  DA                         AND
  $B833  D8 4C B8                   JUMPF_abs              $B84C
  $B836  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B839  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B83D  B3                         PUSHL
  $B83E  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B841  7A                         ADD_qimm   ; inline operand = 10
  $B842  D3                         BYTE_DEREF
  $B843  B4                         POPR
  $B844  C0                         CMPEQ
  $B845  D8 4C B8                   JUMPF_abs              $B84C
  $B848  40                         LOADL_qimm   ; inline operand = 0
  $B849  D6 4D B8                   JUMP_abs               $B84D
 >$B84C  41                         LOADL_qimm   ; inline operand = 1
 >$B84D  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $B850  AC 31 B2                   CALL_abs               $B231 (run_command_march) {bytecode}
  $B853  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B856  51                         LOADR_qimm   ; inline operand = 1
  $B857  C7                         UCMPLE
  $B858  D8 6D B8                   JUMPF_abs              $B86D
  $B85B  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $B85E  D8 6D B8                   JUMPF_abs              $B86D
  $B861  8E FD 00                   PUSH_imm2              $00FD
  $B864  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B867  72                         ADD_qimm   ; inline operand = 2
  $B868  B4                         POPR
  $B869  B3                         PUSHL
  $B86A  D3                         BYTE_DEREF
  $B86B  DA                         AND
  $B86C  D4                         BYTE_POPSTORE
 >$B86D  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $B870  D8 75 B8                   JUMPF_abs              $B875
  $B873  41                         LOADL_qimm   ; inline operand = 1
  $B874  CF                         RETURN
 >$B875  AC A0 9D                   CALL_abs               $9DA0 {native}
  $B878  CF                         RETURN

; ============================================================
; sub $B879   (frame_off=-4, body @ $B87E)
; ============================================================
  $B87E  AC 66 A1                   CALL_abs               $A166 (ai_find_search_target) {bytecode}
  $B881  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $B884  D7 89 B8                   JUMPT_abs              $B889
  $B887  40                         LOADL_qimm   ; inline operand = 0
  $B888  CF                         RETURN
 >$B889  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B88C  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B890  D8 A4 B8                   JUMPF_abs              $B8A4
  $B893  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B896  75                         ADD_qimm   ; inline operand = 5
  $B897  D3                         BYTE_DEREF
  $B898  B3                         PUSHL
  $B899  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B89D  D8 A4 B8                   JUMPF_abs              $B8A4
  $B8A0  40                         LOADL_qimm   ; inline operand = 0
  $B8A1  D6 E3 B8                   JUMP_abs               $B8E3
 >$B8A4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B8A7  8F 17                      BYTE_ADD_imm1          +23
  $B8A9  D3                         BYTE_DEREF
  $B8AA  D8 BE B8                   JUMPF_abs              $B8BE
  $B8AD  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B8B0  75                         ADD_qimm   ; inline operand = 5
  $B8B1  D3                         BYTE_DEREF
  $B8B2  B3                         PUSHL
  $B8B3  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B8B7  D8 BE B8                   JUMPF_abs              $B8BE
  $B8BA  41                         LOADL_qimm   ; inline operand = 1
  $B8BB  D6 E3 B8                   JUMP_abs               $B8E3
 >$B8BE  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B8C1  78                         ADD_qimm   ; inline operand = 8
  $B8C2  B0                         DEREF
  $B8C3  8C F4 01                   LOADR_imm2             $01F4
  $B8C6  C8                         UCMPGT
  $B8C7  D8 E2 B8                   JUMPF_abs              $B8E2
  $B8CA  6A                         PUSH_qimm   ; inline operand = 10
  $B8CB  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B8CF  D8 E2 B8                   JUMPF_abs              $B8E2
  $B8D2  42                         LOADL_qimm   ; inline operand = 2
  $B8D3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B8D6  89 64                      BYTE_LOADL_imm1        +100
  $B8D8  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $B8DB  40                         LOADL_qimm   ; inline operand = 0
  $B8DC  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $B8DF  D6 E6 B8                   JUMP_abs               $B8E6
 >$B8E2  43                         LOADL_qimm   ; inline operand = 3
 >$B8E3  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$B8E6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8E9  B3                         PUSHL
  $B8EA  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B8ED  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B8F0  E9 C7 87 06                CALL_abs_imm1          $87C7 (score_officer_loyalty) {native}, $06
  $B8F4  B3                         PUSHL
  $B8F5  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B8F9  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B8FC  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B8FF  74                         ADD_qimm   ; inline operand = 4
  $B900  B0                         DEREF
  $B901  D8 15 B9                   JUMPF_abs              $B915
  $B904  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B907  D7 15 B9                   JUMPT_abs              $B915
  $B90A  8D 50                      BYTE_PUSH_imm1         +80
  $B90C  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B910  D8 15 B9                   JUMPF_abs              $B915
  $B913  40                         LOADL_qimm   ; inline operand = 0
  $B914  CF                         RETURN
 >$B915  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $B918  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B91C  4A                         LOADL_qimm   ; inline operand = 10
  $B91D  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $B920  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $B923  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $B926  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B929  A9 48 7D                   BYTE_STORE_abs         $7D48 (reward_type)
  $B92C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B92F  D8 36 B9                   JUMPF_abs              $B936
  $B932  40                         LOADL_qimm   ; inline operand = 0
  $B933  D6 37 B9                   JUMP_abs               $B937
 >$B936  41                         LOADL_qimm   ; inline operand = 1
 >$B937  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $B93A  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B93D  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B941  2B                         STORE_quick   ; inline operand = 11
  $B942  AC 31 B2                   CALL_abs               $B231 (run_command_march) {bytecode}
  $B945  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B948  53                         LOADR_qimm   ; inline operand = 3
  $B949  C1                         CMPNE
  $B94A  D8 DC B9                   JUMPF_abs              $B9DC
  $B94D  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B950  52                         LOADR_qimm   ; inline operand = 2
  $B951  C1                         CMPNE
  $B952  D8 7C B9                   JUMPF_abs              $B97C
  $B955  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B958  51                         LOADR_qimm   ; inline operand = 1
  $B959  C0                         CMPEQ
  $B95A  D8 69 B9                   JUMPF_abs              $B969
  $B95D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B960  8F 17                      BYTE_ADD_imm1          +23
  $B962  B3                         PUSHL
  $B963  D3                         BYTE_DEREF
  $B964  D1                         DEC
  $B965  D4                         BYTE_POPSTORE
  $B966  D6 7C B9                   JUMP_abs               $B97C
 >$B969  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $B96C  52                         LOADR_qimm   ; inline operand = 2
  $B96D  C0                         CMPEQ
  $B96E  D8 7C B9                   JUMPF_abs              $B97C
  $B971  8D 64                      BYTE_PUSH_imm1         +100
  $B973  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B976  78                         ADD_qimm   ; inline operand = 8
  $B977  B4                         POPR
  $B978  B3                         PUSHL
  $B979  B0                         DEREF
  $B97A  BC                         SUB
  $B97B  B1                         POPSTORE
 >$B97C  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B97F  52                         LOADR_qimm   ; inline operand = 2
  $B980  C6                         UCMPLT
  $B981  D8 DC B9                   JUMPF_abs              $B9DC
  $B984  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $B987  D7 DC B9                   JUMPT_abs              $B9DC
  $B98A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B98D  60                         PUSH_qimm   ; inline operand = 0
  $B98E  0B                         LOADL_quick   ; inline operand = 11
  $B98F  B0                         DEREF
  $B990  B3                         PUSHL
  $B991  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B995  B3                         PUSHL
  $B996  3B                         PUSH_quick   ; inline operand = 11
  $B997  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B99B  D8 A2 B9                   JUMPF_abs              $B9A2
  $B99E  40                         LOADL_qimm   ; inline operand = 0
  $B99F  D6 A3 B9                   JUMP_abs               $B9A3
 >$B9A2  41                         LOADL_qimm   ; inline operand = 1
 >$B9A3  D2                         LSHIFT1
  $B9A4  8C F5 BD                   LOADR_imm2             $BDF5
  $B9A7  BB                         ADD
  $B9A8  B0                         DEREF
  $B9A9  B3                         PUSHL
  $B9AA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B9AE  60                         PUSH_qimm   ; inline operand = 0
  $B9AF  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B9B2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B9B6  B3                         PUSHL
  $B9B7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B9BB  60                         PUSH_qimm   ; inline operand = 0
  $B9BC  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B9BF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B9C3  B3                         PUSHL
  $B9C4  8E 24 BE                   PUSH_imm2              $BE24 (msg_has_joined)
  $B9C7  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B9CB  3B                         PUSH_quick   ; inline operand = 11
  $B9CC  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B9D0  D8 D9 B9                   JUMPF_abs              $B9D9
  $B9D3  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $B9D6  D6 DC B9                   JUMP_abs               $B9DC
 >$B9D9  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$B9DC  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $B9DF  D8 E4 B9                   JUMPF_abs              $B9E4
  $B9E2  41                         LOADL_qimm   ; inline operand = 1
  $B9E3  CF                         RETURN
 >$B9E4  AC A0 9D                   CALL_abs               $9DA0 {native}
  $B9E7  CF                         RETURN

; ============================================================
; sub $B9E8   (frame_off=-2, body @ $B9ED)
; ============================================================
  $B9ED  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $B9F0  D9 03 00 00 00 01 BA 02 00 12 BA 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$BA01 2=>$BA12 3=>$BAD9 default=>$BAE0
 >$BA01  8E 33 BE                   PUSH_imm2              $BE33
  $BA04  8E 7A 7D                   PUSH_imm2              $7D7A
  $BA07  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $BA0B  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $BA0E  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$BA11  CF                         RETURN
 >$BA12  8E 54 BE                   PUSH_imm2              $BE54
  $BA15  8E 7A 7D                   PUSH_imm2              $7D7A
  $BA18  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $BA1C  AA 3A 7D                   PUSH_abs               $7D3A (target_prov_idx)
  $BA1F  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $BA23  D8 2C BA                   JUMPF_abs              $BA2C
  $BA26  8E 83 BE                   PUSH_imm2              $BE83
  $BA29  D6 C9 BA                   JUMP_abs               $BAC9
 >$BA2C  AA 3A 7D                   PUSH_abs               $7D3A (target_prov_idx)
  $BA2F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BA32  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $BA36  D8 BA BA                   JUMPF_abs              $BABA
  $BA39  A4 3A 7D                   LOADL_abs              $7D3A (target_prov_idx)
  $BA3C  A6 34 7D                   LOADR_abs              $7D34 (cmd_target)
  $BA3F  C0                         CMPEQ
  $BA40  D8 B4 BA                   JUMPF_abs              $BAB4
  $BA43  8E 30 75                   PUSH_imm2              $7530
  $BA46  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $BA49  8E 1B 7C                   PUSH_imm2              $7C1B
  $BA4C  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $BA50  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $BA53  B7 26                      LONG                   $26
  $BA55  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $BA5B  B7 01                      LONG                   $01
  $BA5D  B7 1A                      LONG                   $1A
  $BA5F  B7 10                      LONG                   $10
  $BA61  21                         STORE_quick   ; inline operand = 1
  $BA62  7C                         ADD_qimm   ; inline operand = 12
  $BA63  B7 03                      LONG                   $03
  $BA65  B7 12                      LONG                   $12
  $BA67  21                         STORE_quick   ; inline operand = 1
  $BA68  7C                         ADD_qimm   ; inline operand = 12
  $BA69  B7 10                      LONG                   $10
  $BA6B  21                         STORE_quick   ; inline operand = 1
  $BA6C  7C                         ADD_qimm   ; inline operand = 12
  $BA6D  B7 19 C0 C6 2D 00          LONG                   $19 $C0 $C6 $2D $00
  $BA73  B7 0A                      LONG                   $0A
  $BA75  D8 82 BA                   JUMPF_abs              $BA82
  $BA78  B7 18 C0 C6 2D 00          LONG                   $18 $C0 $C6 $2D $00
  $BA7E  B7 12                      LONG                   $12
  $BA80  21                         STORE_quick   ; inline operand = 1
  $BA81  7C                         ADD_qimm   ; inline operand = 12
 >$BA82  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $BA85  2B                         STORE_quick   ; inline operand = 11
  $BA86  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $BA89  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $BA8C  61                         PUSH_qimm   ; inline operand = 1
  $BA8D  8E 78 AE                   PUSH_imm2              $AE78
  $BA90  8E F0 00                   PUSH_imm2              $00F0
  $BA93  62                         PUSH_qimm   ; inline operand = 2
  $BA94  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BA98  0B                         LOADL_quick   ; inline operand = 11
  $BA99  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $BA9C  60                         PUSH_qimm   ; inline operand = 0
  $BA9D  A4 07 7C                   LOADL_abs              $7C07 (conquest_target_prov)
  $BAA0  B0                         DEREF
  $BAA1  B3                         PUSHL
  $BAA2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $BAA6  B3                         PUSHL
  $BAA7  8E 7A 7D                   PUSH_imm2              $7D7A
  $BAAA  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $BAAE  8E 94 BE                   PUSH_imm2              $BE94
  $BAB1  D6 C9 BA                   JUMP_abs               $BAC9
 >$BAB4  8E 9B BE                   PUSH_imm2              $BE9B
  $BAB7  D6 C9 BA                   JUMP_abs               $BAC9
 >$BABA  60                         PUSH_qimm   ; inline operand = 0
  $BABB  AA 3A 7D                   PUSH_abs               $7D3A (target_prov_idx)
  $BABE  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $BAC2  B0                         DEREF
  $BAC3  B3                         PUSHL
  $BAC4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $BAC8  B3                         PUSHL
 >$BAC9  8E 7A 7D                   PUSH_imm2              $7D7A
  $BACC  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $BAD0  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $BAD3  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $BAD6  D6 11 BA                   JUMP_abs               $BA11
 >$BAD9  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BADC  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
 >$BAE0  AC 60 B3                   CALL_abs               $B360 (draw_attack_result) {bytecode}
  $BAE3  D6 11 BA                   JUMP_abs               $BA11

; ============================================================
; sub $BAE6   (frame_off=-4, body @ $BAEB)
; ============================================================
  $BAEB  40                         LOADL_qimm   ; inline operand = 0
  $BAEC  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $BAEF  40                         LOADL_qimm   ; inline operand = 0
  $BAF0  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $BAF3  3C                         PUSH_quick   ; inline operand = 12
  $BAF4  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $BAF8  D8 48 BB                   JUMPF_abs              $BB48
  $BAFB  3C                         PUSH_quick   ; inline operand = 12
  $BAFC  8E 90 A6                   PUSH_imm2              $A690
  $BAFF  8E E0 00                   PUSH_imm2              $00E0
  $BB02  62                         PUSH_qimm   ; inline operand = 2
  $BB03  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $BB07  0C                         LOADL_quick   ; inline operand = 12
  $BB08  78                         ADD_qimm   ; inline operand = 8
  $BB09  B0                         DEREF
  $BB0A  B3                         PUSHL
  $BB0B  8A 30 75                   LOADL_imm2             $7530
  $BB0E  B4                         POPR
  $BB0F  BC                         SUB
  $BB10  A6 19 7C                   LOADR_abs              $7C19 (battle_troop_counts)
  $BB13  BC                         SUB
  $BB14  B3                         PUSHL
  $BB15  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB18  78                         ADD_qimm   ; inline operand = 8
  $BB19  B0                         DEREF
  $BB1A  B3                         PUSHL
  $BB1B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BB1F  2B                         STORE_quick   ; inline operand = 11
  $BB20  B7 10                      LONG                   $10
  $BB22  1D                         LOADR_quick   ; inline operand = 13
  $BB23  7C                         ADD_qimm   ; inline operand = 12
  $BB24  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $BB2A  B7 02                      LONG                   $02
  $BB2C  B7 27                      LONG                   $27
  $BB2E  B3                         PUSHL
  $BB2F  0C                         LOADL_quick   ; inline operand = 12
  $BB30  7A                         ADD_qimm   ; inline operand = 10
  $BB31  B0                         DEREF
  $BB32  B3                         PUSHL
  $BB33  8A 30 75                   LOADL_imm2             $7530
  $BB36  B4                         POPR
  $BB37  BC                         SUB
  $BB38  B4                         POPR
  $BB39  BC                         SUB
  $BB3A  B3                         PUSHL
  $BB3B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $BB3E  7A                         ADD_qimm   ; inline operand = 10
  $BB3F  B0                         DEREF
  $BB40  B3                         PUSHL
  $BB41  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $BB45  D6 53 BB                   JUMP_abs               $BB53
 >$BB48  3C                         PUSH_quick   ; inline operand = 12
  $BB49  E9 D1 95 02                CALL_abs_imm1          $95D1 (calc_town_dev_cap) {native}, $02
  $BB4D  2B                         STORE_quick   ; inline operand = 11
  $BB4E  3C                         PUSH_quick   ; inline operand = 12
  $BB4F  E9 EB 95 02                CALL_abs_imm1          $95EB (calc_flood_dev_cap) {native}, $02
 >$BB53  2A                         STORE_quick   ; inline operand = 10
  $BB54  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $BB57  0B                         LOADL_quick   ; inline operand = 11
  $BB58  50                         LOADR_qimm   ; inline operand = 0
  $BB59  C8                         UCMPGT
  $BB5A  D8 74 BB                   JUMPF_abs              $BB74
  $BB5D  3B                         PUSH_quick   ; inline operand = 11
  $BB5E  60                         PUSH_qimm   ; inline operand = 0
  $BB5F  8E AC BE                   PUSH_imm2              $BEAC (msg_take_how_much_gold)
  $BB62  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $BB66  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $BB69  A4 44 7D                   LOADL_abs              $7D44 (develop_town_amt)
  $BB6C  8B FF                      BYTE_LOADR_imm1        -1
  $BB6E  C0                         CMPEQ
  $BB6F  D8 74 BB                   JUMPF_abs              $BB74
  $BB72  40                         LOADL_qimm   ; inline operand = 0
  $BB73  CF                         RETURN
 >$BB74  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $BB77  0A                         LOADL_quick   ; inline operand = 10
  $BB78  50                         LOADR_qimm   ; inline operand = 0
  $BB79  C8                         UCMPGT
  $BB7A  D8 94 BB                   JUMPF_abs              $BB94
  $BB7D  3A                         PUSH_quick   ; inline operand = 10
  $BB7E  60                         PUSH_qimm   ; inline operand = 0
  $BB7F  8E C1 BE                   PUSH_imm2              $BEC1 (msg_take_how_much_rice)
  $BB82  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $BB86  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $BB89  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $BB8C  8B FF                      BYTE_LOADR_imm1        -1
  $BB8E  C0                         CMPEQ
  $BB8F  D8 94 BB                   JUMPF_abs              $BB94
  $BB92  40                         LOADL_qimm   ; inline operand = 0
  $BB93  CF                         RETURN
 >$BB94  41                         LOADL_qimm   ; inline operand = 1
  $BB95  CF                         RETURN

; ============================================================
; sub $BB96   (frame_off=+0, body @ $BB9B)
; ============================================================
  $BB9B  41                         LOADL_qimm   ; inline operand = 1
  $BB9C  A9 51 7D                   BYTE_STORE_abs         $7D51 (coop_side)
  $BB9F  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $BBA2  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $BBA6  D8 B5 BB                   JUMPF_abs              $BBB5
  $BBA9  8E BB AA                   PUSH_imm2              $AABB
  $BBAC  8E E2 00                   PUSH_imm2              $00E2
  $BBAF  62                         PUSH_qimm   ; inline operand = 2
  $BBB0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $BBB4  CF                         RETURN
 >$BBB5  40                         LOADL_qimm   ; inline operand = 0
  $BBB6  A9 50 7D                   BYTE_STORE_abs         $7D50
  $BBB9  60                         PUSH_qimm   ; inline operand = 0
  $BBBA  8D 24                      BYTE_PUSH_imm1         +36
  $BBBC  8E F5 7B                   PUSH_imm2              $7BF5 (battle_side_records)
  $BBBF  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $BBC3  60                         PUSH_qimm   ; inline operand = 0
  $BBC4  8D 47                      BYTE_PUSH_imm1         +71
  $BBC6  8E 19 7C                   PUSH_imm2              $7C19 (battle_troop_counts)
  $BBC9  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $BBCD  45                         LOADL_qimm   ; inline operand = 5
  $BBCE  CF                         RETURN

