VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 15
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 15: found 71 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=-1, body @ $8008)
; ============================================================
  $8008  62                         PUSH_qimm   ; inline operand = 2
  $8009  64                         PUSH_qimm   ; inline operand = 4
  $800A  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $800E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8011  8E F0 00                   PUSH_imm2              $00F0
  $8014  62                         PUSH_qimm   ; inline operand = 2
  $8015  63                         PUSH_qimm   ; inline operand = 3
  $8016  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $801A  A5 5D 78                   BYTE_LOADL_abs         $785D (screen_state)
  $801D  54                         LOADR_qimm   ; inline operand = 4
  $801E  C0                         CMPEQ
  $801F  D8 28 80                   JUMPF_abs              $8028
  $8022  AC DB 88                   CALL_abs               $88DB (process_conquest) {bytecode}
  $8025  D6 2B 80                   JUMP_abs               $802B
 >$8028  AC B8 A2                   CALL_abs               $A2B8 {native}
 >$802B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $802E  B3                         PUSHL
  $802F  62                         PUSH_qimm   ; inline operand = 2
  $8030  63                         PUSH_qimm   ; inline operand = 3
  $8031  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8035  CF                         RETURN

; ============================================================
; sub $8036   (frame_off=-8, body @ $803B)
; ============================================================
  $803B  40                         LOADL_qimm   ; inline operand = 0
  $803C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $803F  0C                         LOADL_quick   ; inline operand = 12
  $8040  B0                         DEREF
  $8041  D8 81 80                   JUMPF_abs              $8081
  $8044  0C                         LOADL_quick   ; inline operand = 12
  $8045  72                         ADD_qimm   ; inline operand = 2
  $8046  B0                         DEREF
  $8047  D8 81 80                   JUMPF_abs              $8081
  $804A  0C                         LOADL_quick   ; inline operand = 12
  $804B  72                         ADD_qimm   ; inline operand = 2
  $804C  B0                         DEREF
  $804D  B3                         PUSHL
  $804E  0C                         LOADL_quick   ; inline operand = 12
  $804F  B0                         DEREF
  $8050  B3                         PUSHL
  $8051  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $8055  2A                         STORE_quick   ; inline operand = 10
  $8056  D7 63 80                   JUMPT_abs              $8063
  $8059  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $805C  2A                         STORE_quick   ; inline operand = 10
  $805D  8A 84 A7                   LOADL_imm2             $A784
  $8060  D6 80 80                   JUMP_abs               $8080
 >$8063  3A                         PUSH_quick   ; inline operand = 10
  $8064  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8068  D7 6F 80                   JUMPT_abs              $806F
  $806B  41                         LOADL_qimm   ; inline operand = 1
  $806C  D6 70 80                   JUMP_abs               $8070
 >$806F  40                         LOADL_qimm   ; inline operand = 0
 >$8070  D8 7D 80                   JUMPF_abs              $807D
  $8073  A5 00 7E                   BYTE_LOADL_abs         $7E00 (conquest_is_player)
  $8076  D8 7D 80                   JUMPF_abs              $807D
  $8079  41                         LOADL_qimm   ; inline operand = 1
  $807A  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$807D  8A 33 AA                   LOADL_imm2             $AA33
 >$8080  28                         STORE_quick   ; inline operand = 8
 >$8081  40                         LOADL_qimm   ; inline operand = 0
  $8082  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8085  D6 C2 80                   JUMP_abs               $80C2
 >$8088  0D                         LOADL_quick   ; inline operand = 13
  $8089  B0                         DEREF
  $808A  29                         STORE_quick   ; inline operand = 9
  $808B  08                         LOADL_quick   ; inline operand = 8
  $808C  8C 33 AA                   LOADR_imm2             $AA33
  $808F  C0                         CMPEQ
  $8090  D8 AE 80                   JUMPF_abs              $80AE
  $8093  0A                         LOADL_quick   ; inline operand = 10
  $8094  7F                         ADD_qimm   ; inline operand = 15
  $8095  D3                         BYTE_DEREF
  $8096  8C FF 00                   LOADR_imm2             $00FF
  $8099  C1                         CMPNE
  $809A  D8 A1 80                   JUMPF_abs              $80A1
  $809D  41                         LOADL_qimm   ; inline operand = 1
  $809E  D6 A2 80                   JUMP_abs               $80A2
 >$80A1  40                         LOADL_qimm   ; inline operand = 0
 >$80A2  D7 AE 80                   JUMPT_abs              $80AE
  $80A5  8D 64                      BYTE_PUSH_imm1         +100
  $80A7  0D                         LOADL_quick   ; inline operand = 13
  $80A8  7C                         ADD_qimm   ; inline operand = 12
  $80A9  B4                         POPR
  $80AA  B3                         PUSHL
  $80AB  B0                         DEREF
  $80AC  B8                         UDIV
  $80AD  B1                         POPSTORE
 >$80AE  3D                         PUSH_quick   ; inline operand = 13
  $80AF  3A                         PUSH_quick   ; inline operand = 10
  $80B0  38                         PUSH_quick   ; inline operand = 8
  $80B1  8E E0 00                   PUSH_imm2              $00E0
  $80B4  62                         PUSH_qimm   ; inline operand = 2
  $80B5  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $80B9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $80BC  D0                         INC
  $80BD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $80C0  09                         LOADL_quick   ; inline operand = 9
  $80C1  2D                         STORE_quick   ; inline operand = 13
 >$80C2  0D                         LOADL_quick   ; inline operand = 13
  $80C3  D7 88 80                   JUMPT_abs              $8088
  $80C6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80C9  D8 D8 80                   JUMPF_abs              $80D8
  $80CC  3A                         PUSH_quick   ; inline operand = 10
  $80CD  8E 2C A4                   PUSH_imm2              $A42C
  $80D0  8E E0 00                   PUSH_imm2              $00E0
  $80D3  62                         PUSH_qimm   ; inline operand = 2
  $80D4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$80D8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $80DB  CF                         RETURN

; ============================================================
; sub $80DC   (frame_off=-4, body @ $80E1)
; ============================================================
  $80E1  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $80E4  74                         ADD_qimm   ; inline operand = 4
  $80E5  B0                         DEREF
  $80E6  2A                         STORE_quick   ; inline operand = 10
  $80E7  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $80EA  72                         ADD_qimm   ; inline operand = 2
  $80EB  B0                         DEREF
  $80EC  D8 1D 81                   JUMPF_abs              $811D
  $80EF  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $80F2  72                         ADD_qimm   ; inline operand = 2
  $80F3  B0                         DEREF
  $80F4  B3                         PUSHL
  $80F5  8E 89 BA                   PUSH_imm2              $BA89
  $80F8  8E E0 00                   PUSH_imm2              $00E0
  $80FB  62                         PUSH_qimm   ; inline operand = 2
  $80FC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8100  2B                         STORE_quick   ; inline operand = 11
  $8101  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8104  72                         ADD_qimm   ; inline operand = 2
  $8105  B0                         DEREF
  $8106  B3                         PUSHL
  $8107  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $810B  D8 12 81                   JUMPF_abs              $8112
  $810E  3B                         PUSH_quick   ; inline operand = 11
  $810F  D6 22 81                   JUMP_abs               $8122
 >$8112  3B                         PUSH_quick   ; inline operand = 11
  $8113  0A                         LOADL_quick   ; inline operand = 10
  $8114  B0                         DEREF
  $8115  B1                         POPSTORE
  $8116  3A                         PUSH_quick   ; inline operand = 10
  $8117  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $811A  72                         ADD_qimm   ; inline operand = 2
  $811B  B0                         DEREF
  $811C  B1                         POPSTORE
 >$811D  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8120  72                         ADD_qimm   ; inline operand = 2
  $8121  B3                         PUSHL
 >$8122  0A                         LOADL_quick   ; inline operand = 10
  $8123  B1                         POPSTORE
  $8124  CF                         RETURN

; ============================================================
; sub $8125   (frame_off=-2, body @ $812A)
; ============================================================
  $812A  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $812D  72                         ADD_qimm   ; inline operand = 2
  $812E  B0                         DEREF
  $812F  B3                         PUSHL
  $8130  8E 89 BA                   PUSH_imm2              $BA89
  $8133  8E E0 00                   PUSH_imm2              $00E0
  $8136  62                         PUSH_qimm   ; inline operand = 2
  $8137  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $813B  2B                         STORE_quick   ; inline operand = 11
  $813C  3C                         PUSH_quick   ; inline operand = 12
  $813D  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8141  D8 57 81                   JUMPF_abs              $8157
  $8144  3B                         PUSH_quick   ; inline operand = 11
  $8145  0C                         LOADL_quick   ; inline operand = 12
  $8146  B0                         DEREF
  $8147  B1                         POPSTORE
  $8148  3C                         PUSH_quick   ; inline operand = 12
  $8149  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $814C  72                         ADD_qimm   ; inline operand = 2
  $814D  B0                         DEREF
  $814E  B1                         POPSTORE
  $814F  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8152  72                         ADD_qimm   ; inline operand = 2
  $8153  B3                         PUSHL
  $8154  D6 58 81                   JUMP_abs               $8158
 >$8157  3B                         PUSH_quick   ; inline operand = 11
 >$8158  0C                         LOADL_quick   ; inline operand = 12
  $8159  B1                         POPSTORE
  $815A  CF                         RETURN

; ============================================================
; sub $815B   (frame_off=-2, body @ $8160)
; ============================================================
  $8160  40                         LOADL_qimm   ; inline operand = 0
  $8161  D6 92 81                   JUMP_abs               $8192
 >$8164  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8167  D2                         LSHIFT1
  $8168  B3                         PUSHL
  $8169  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $816C  5C                         LOADR_qimm   ; inline operand = 12
  $816D  B5                         MULT
  $816E  B4                         POPR
  $816F  BB                         ADD
  $8170  8C 2D 7C                   LOADR_imm2             $7C2D (grid_cell_array)
  $8173  BB                         ADD
  $8174  B0                         DEREF
  $8175  D8 8E 81                   JUMPF_abs              $818E
  $8178  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $817B  D2                         LSHIFT1
  $817C  B3                         PUSHL
  $817D  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $8180  5C                         LOADR_qimm   ; inline operand = 12
  $8181  B5                         MULT
  $8182  B4                         POPR
  $8183  BB                         ADD
  $8184  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $8187  BB                         ADD
  $8188  B0                         DEREF
  $8189  B3                         PUSHL
  $818A  E9 25 81 02                CALL_abs_imm1          $8125 (prepend_officer) {bytecode}, $02
 >$818E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8191  D0                         INC
 >$8192  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8195  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8198  56                         LOADR_qimm   ; inline operand = 6
  $8199  C6                         UCMPLT
  $819A  D7 64 81                   JUMPT_abs              $8164
  $819D  CF                         RETURN

; ============================================================
; sub $819E   (frame_off=-2, body @ $81A3)
; ============================================================
  $81A3  AC DC 80                   CALL_abs               $80DC (move_captives_to_province) {bytecode}
  $81A6  AC 5B 81                   CALL_abs               $815B (return_grid_units) {bytecode}
  $81A9  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $81AC  72                         ADD_qimm   ; inline operand = 2
  $81AD  D6 BA 81                   JUMP_abs               $81BA
 >$81B0  8D 64                      BYTE_PUSH_imm1         +100
  $81B2  0B                         LOADL_quick   ; inline operand = 11
  $81B3  7C                         ADD_qimm   ; inline operand = 12
  $81B4  B4                         POPR
  $81B5  B3                         PUSHL
  $81B6  B0                         DEREF
  $81B7  B8                         UDIV
  $81B8  B1                         POPSTORE
  $81B9  0B                         LOADL_quick   ; inline operand = 11
 >$81BA  B0                         DEREF
  $81BB  2B                         STORE_quick   ; inline operand = 11
  $81BC  0B                         LOADL_quick   ; inline operand = 11
  $81BD  D7 B0 81                   JUMPT_abs              $81B0
  $81C0  CF                         RETURN

; ============================================================
; sub $81C1   (frame_off=-6, body @ $81C6)
; ============================================================
  $81C6  0C                         LOADL_quick   ; inline operand = 12
  $81C7  B0                         DEREF
  $81C8  2B                         STORE_quick   ; inline operand = 11
  $81C9  3C                         PUSH_quick   ; inline operand = 12
  $81CA  0D                         LOADL_quick   ; inline operand = 13
  $81CB  76                         ADD_qimm   ; inline operand = 6
  $81CC  B0                         DEREF
  $81CD  B3                         PUSHL
  $81CE  8E C7 BA                   PUSH_imm2              $BAC7
  $81D1  8E E0 00                   PUSH_imm2              $00E0
  $81D4  62                         PUSH_qimm   ; inline operand = 2
  $81D5  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $81D9  2A                         STORE_quick   ; inline operand = 10
  $81DA  0A                         LOADL_quick   ; inline operand = 10
  $81DB  D7 E4 81                   JUMPT_abs              $81E4
  $81DE  0D                         LOADL_quick   ; inline operand = 13
  $81DF  76                         ADD_qimm   ; inline operand = 6
  $81E0  B3                         PUSHL
  $81E1  D6 E5 81                   JUMP_abs               $81E5
 >$81E4  3A                         PUSH_quick   ; inline operand = 10
 >$81E5  0B                         LOADL_quick   ; inline operand = 11
  $81E6  B1                         POPSTORE
  $81E7  CF                         RETURN

; ============================================================
; sub $81E8   (frame_off=+0, body @ $81ED)
; ============================================================
  $81ED  3C                         PUSH_quick   ; inline operand = 12
  $81EE  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $81F2  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $81F5  C0                         CMPEQ
  $81F6  D8 0F 82                   JUMPF_abs              $820F
  $81F9  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $81FC  74                         ADD_qimm   ; inline operand = 4
  $81FD  B0                         DEREF
  $81FE  D7 08 82                   JUMPT_abs              $8208
  $8201  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8204  74                         ADD_qimm   ; inline operand = 4
  $8205  D6 46 82                   JUMP_abs               $8246
 >$8208  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $820B  74                         ADD_qimm   ; inline operand = 4
  $820C  D6 39 82                   JUMP_abs               $8239
 >$820F  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8212  76                         ADD_qimm   ; inline operand = 6
  $8213  B0                         DEREF
  $8214  D7 1E 82                   JUMPT_abs              $821E
  $8217  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $821A  76                         ADD_qimm   ; inline operand = 6
  $821B  D6 46 82                   JUMP_abs               $8246
 >$821E  3C                         PUSH_quick   ; inline operand = 12
  $821F  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8223  D8 35 82                   JUMPF_abs              $8235
  $8226  3C                         PUSH_quick   ; inline operand = 12
  $8227  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $822A  76                         ADD_qimm   ; inline operand = 6
  $822B  B0                         DEREF
  $822C  B1                         POPSTORE
  $822D  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8230  76                         ADD_qimm   ; inline operand = 6
  $8231  B3                         PUSHL
  $8232  0C                         LOADL_quick   ; inline operand = 12
  $8233  B1                         POPSTORE
  $8234  CF                         RETURN
 >$8235  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8238  76                         ADD_qimm   ; inline operand = 6
 >$8239  B0                         DEREF
  $823A  B3                         PUSHL
  $823B  8E 89 BA                   PUSH_imm2              $BA89
  $823E  8E E0 00                   PUSH_imm2              $00E0
  $8241  62                         PUSH_qimm   ; inline operand = 2
  $8242  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$8246  B3                         PUSHL
  $8247  0C                         LOADL_quick   ; inline operand = 12
  $8248  B1                         POPSTORE
  $8249  3C                         PUSH_quick   ; inline operand = 12
  $824A  40                         LOADL_qimm   ; inline operand = 0
  $824B  B1                         POPSTORE
  $824C  CF                         RETURN

; ============================================================
; sub $824D   (frame_off=-4, body @ $8252)
; ============================================================
  $8252  0C                         LOADL_quick   ; inline operand = 12
  $8253  D7 57 82                   JUMPT_abs              $8257
  $8256  CF                         RETURN
 >$8257  0C                         LOADL_quick   ; inline operand = 12
  $8258  76                         ADD_qimm   ; inline operand = 6
  $8259  B0                         DEREF
  $825A  D6 6C 82                   JUMP_abs               $826C
 >$825D  0B                         LOADL_quick   ; inline operand = 11
  $825E  B0                         DEREF
  $825F  2A                         STORE_quick   ; inline operand = 10
  $8260  3C                         PUSH_quick   ; inline operand = 12
  $8261  3B                         PUSH_quick   ; inline operand = 11
  $8262  E9 C1 81 04                CALL_abs_imm1          $81C1 (relink_rice_record_15) {bytecode}, $04
  $8266  3B                         PUSH_quick   ; inline operand = 11
  $8267  E9 E8 81 02                CALL_abs_imm1          $81E8 (bucket_officer) {bytecode}, $02
  $826B  0A                         LOADL_quick   ; inline operand = 10
 >$826C  2B                         STORE_quick   ; inline operand = 11
  $826D  0B                         LOADL_quick   ; inline operand = 11
  $826E  D7 5D 82                   JUMPT_abs              $825D
  $8271  CF                         RETURN

; ============================================================
; sub $8272   (frame_off=-6, body @ $8277)
; ============================================================
  $8277  0C                         LOADL_quick   ; inline operand = 12
  $8278  72                         ADD_qimm   ; inline operand = 2
  $8279  B0                         DEREF
  $827A  D7 7E 82                   JUMPT_abs              $827E
  $827D  CF                         RETURN
 >$827E  0C                         LOADL_quick   ; inline operand = 12
  $827F  74                         ADD_qimm   ; inline operand = 4
  $8280  B0                         DEREF
  $8281  D7 88 82                   JUMPT_abs              $8288
  $8284  40                         LOADL_qimm   ; inline operand = 0
  $8285  D6 97 82                   JUMP_abs               $8297
 >$8288  0C                         LOADL_quick   ; inline operand = 12
  $8289  74                         ADD_qimm   ; inline operand = 4
  $828A  B0                         DEREF
  $828B  B3                         PUSHL
  $828C  8E 89 BA                   PUSH_imm2              $BA89
  $828F  8E E0 00                   PUSH_imm2              $00E0
  $8292  62                         PUSH_qimm   ; inline operand = 2
  $8293  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$8297  2B                         STORE_quick   ; inline operand = 11
  $8298  0D                         LOADL_quick   ; inline operand = 13
  $8299  76                         ADD_qimm   ; inline operand = 6
  $829A  B0                         DEREF
  $829B  D6 C6 82                   JUMP_abs               $82C6
 >$829E  0A                         LOADL_quick   ; inline operand = 10
  $829F  B0                         DEREF
  $82A0  29                         STORE_quick   ; inline operand = 9
  $82A1  0C                         LOADL_quick   ; inline operand = 12
  $82A2  B0                         DEREF
  $82A3  B3                         PUSHL
  $82A4  3A                         PUSH_quick   ; inline operand = 10
  $82A5  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $82A9  B4                         POPR
  $82AA  C0                         CMPEQ
  $82AB  D8 C5 82                   JUMPF_abs              $82C5
  $82AE  0B                         LOADL_quick   ; inline operand = 11
  $82AF  D7 BA 82                   JUMPT_abs              $82BA
  $82B2  0C                         LOADL_quick   ; inline operand = 12
  $82B3  74                         ADD_qimm   ; inline operand = 4
  $82B4  B3                         PUSHL
  $82B5  0A                         LOADL_quick   ; inline operand = 10
  $82B6  B1                         POPSTORE
  $82B7  D6 BE 82                   JUMP_abs               $82BE
 >$82BA  3B                         PUSH_quick   ; inline operand = 11
  $82BB  0A                         LOADL_quick   ; inline operand = 10
  $82BC  B1                         POPSTORE
  $82BD  0A                         LOADL_quick   ; inline operand = 10
 >$82BE  2B                         STORE_quick   ; inline operand = 11
  $82BF  3D                         PUSH_quick   ; inline operand = 13
  $82C0  3A                         PUSH_quick   ; inline operand = 10
  $82C1  E9 C1 81 04                CALL_abs_imm1          $81C1 (relink_rice_record_15) {bytecode}, $04
 >$82C5  09                         LOADL_quick   ; inline operand = 9
 >$82C6  2A                         STORE_quick   ; inline operand = 10
  $82C7  0A                         LOADL_quick   ; inline operand = 10
  $82C8  D7 9E 82                   JUMPT_abs              $829E
  $82CB  0B                         LOADL_quick   ; inline operand = 11
  $82CC  D8 D2 82                   JUMPF_abs              $82D2
  $82CF  3B                         PUSH_quick   ; inline operand = 11
  $82D0  40                         LOADL_qimm   ; inline operand = 0
  $82D1  B1                         POPSTORE
 >$82D2  CF                         RETURN

; ============================================================
; sub $82D3   (frame_off=-1, body @ $82D8)
; ============================================================
  $82D8  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $82DB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $82DE  4A                         LOADL_qimm   ; inline operand = 10
  $82DF  CD                         SWAP
  $82E0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82E3  DA                         AND
  $82E4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $82E7  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $82EA  51                         LOADR_qimm   ; inline operand = 1
  $82EB  C0                         CMPEQ
  $82EC  D8 FB 82                   JUMPF_abs              $82FB
  $82EF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82F2  58                         LOADR_qimm   ; inline operand = 8
  $82F3  DA                         AND
  $82F4  D8 15 83                   JUMPF_abs              $8315
  $82F7  41                         LOADL_qimm   ; inline operand = 1
  $82F8  D6 0D 83                   JUMP_abs               $830D
 >$82FB  41                         LOADL_qimm   ; inline operand = 1
  $82FC  CD                         SWAP
  $82FD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8300  BE                         URSHIFT
  $8301  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8304  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8307  54                         LOADR_qimm   ; inline operand = 4
  $8308  DA                         AND
  $8309  D8 15 83                   JUMPF_abs              $8315
  $830C  42                         LOADL_qimm   ; inline operand = 2
 >$830D  CD                         SWAP
  $830E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8311  DB                         OR
  $8312  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8315  43                         LOADL_qimm   ; inline operand = 3
  $8316  CD                         SWAP
  $8317  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $831A  DA                         AND
  $831B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $831E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8321  A9 5F 7C                   BYTE_STORE_abs         $7C5F
  $8324  CF                         RETURN

; ============================================================
; sub $8325   (frame_off=-4, body @ $832A)
; ============================================================
  $832A  40                         LOADL_qimm   ; inline operand = 0
  $832B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $832E  AC D3 82                   CALL_abs               $82D3 (compute_conquest_mode) {bytecode}
  $8331  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $8334  D5 00 00 04 00 9A 83 43 83 F0 83 2F ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$8343 1=>$83F0 2=>$842F 3=>$8495 default=>$839A
 >$8343  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8346  2B                         STORE_quick   ; inline operand = 11
  $8347  40                         LOADL_qimm   ; inline operand = 0
  $8348  A2 FD FF                   BYTE_STORE_far         $FFFD
  $834B  D6 6A 83                   JUMP_abs               $836A
 >$834E  3B                         PUSH_quick   ; inline operand = 11
  $834F  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8352  79                         ADD_qimm   ; inline operand = 9
  $8353  B3                         PUSHL
  $8354  E9 72 82 04                CALL_abs_imm1          $8272 (extract_faction_officers) {bytecode}, $04
  $8358  3B                         PUSH_quick   ; inline operand = 11
  $8359  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $835D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8360  D0                         INC
  $8361  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8364  D1                         DEC
  $8365  0B                         LOADL_quick   ; inline operand = 11
  $8366  79                         ADD_qimm   ; inline operand = 9
  $8367  2B                         STORE_quick   ; inline operand = 11
  $8368  8F F7                      BYTE_ADD_imm1          -9
 >$836A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $836D  52                         LOADR_qimm   ; inline operand = 2
  $836E  C6                         UCMPLT
  $836F  D7 4E 83                   JUMPT_abs              $834E
  $8372  AC 9E 81                   CALL_abs               $819E (consolidate_province_officers) {bytecode}
  $8375  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8378  79                         ADD_qimm   ; inline operand = 9
  $8379  2B                         STORE_quick   ; inline operand = 11
  $837A  0B                         LOADL_quick   ; inline operand = 11
  $837B  72                         ADD_qimm   ; inline operand = 2
  $837C  B0                         DEREF
  $837D  D8 8C 83                   JUMPF_abs              $838C
  $8380  0B                         LOADL_quick   ; inline operand = 11
  $8381  74                         ADD_qimm   ; inline operand = 4
  $8382  B0                         DEREF
  $8383  B3                         PUSHL
  $8384  3B                         PUSH_quick   ; inline operand = 11
  $8385  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $8389  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$838C  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $838F  76                         ADD_qimm   ; inline operand = 6
 >$8390  B3                         PUSHL
  $8391  40                         LOADL_qimm   ; inline operand = 0
  $8392  B1                         POPSTORE
  $8393  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
 >$8396  7F                         ADD_qimm   ; inline operand = 15
 >$8397  B3                         PUSHL
  $8398  40                         LOADL_qimm   ; inline operand = 0
  $8399  B1                         POPSTORE
 >$839A  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $839D  51                         LOADR_qimm   ; inline operand = 1
  $839E  C0                         CMPEQ
  $839F  D7 C8 83                   JUMPT_abs              $83C8
  $83A2  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $83A5  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $83A8  8E CE A9                   PUSH_imm2              $A9CE
  $83AB  8E E0 00                   PUSH_imm2              $00E0
  $83AE  62                         PUSH_qimm   ; inline operand = 2
  $83AF  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $83B3  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $83B6  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $83B9  8E 5B A9                   PUSH_imm2              $A95B
  $83BC  8E E0 00                   PUSH_imm2              $00E0
  $83BF  62                         PUSH_qimm   ; inline operand = 2
  $83C0  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$83C4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $83C7  CF                         RETURN
 >$83C8  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $83CB  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $83CE  8E 5B A9                   PUSH_imm2              $A95B
  $83D1  8E E0 00                   PUSH_imm2              $00E0
  $83D4  62                         PUSH_qimm   ; inline operand = 2
  $83D5  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $83D9  A5 00 7E                   BYTE_LOADL_abs         $7E00 (conquest_is_player)
  $83DC  D8 C4 83                   JUMPF_abs              $83C4
  $83DF  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $83E2  8E 2C A4                   PUSH_imm2              $A42C
  $83E5  8E E0 00                   PUSH_imm2              $00E0
  $83E8  62                         PUSH_qimm   ; inline operand = 2
  $83E9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $83ED  D6 C4 83                   JUMP_abs               $83C4
 >$83F0  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $83F3  79                         ADD_qimm   ; inline operand = 9
  $83F4  B3                         PUSHL
  $83F5  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $83F9  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $83FC  2B                         STORE_quick   ; inline operand = 11
  $83FD  40                         LOADL_qimm   ; inline operand = 0
  $83FE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8401  D6 16 84                   JUMP_abs               $8416
 >$8404  3B                         PUSH_quick   ; inline operand = 11
  $8405  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $8409  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $840C  D0                         INC
  $840D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8410  D1                         DEC
  $8411  0B                         LOADL_quick   ; inline operand = 11
  $8412  79                         ADD_qimm   ; inline operand = 9
  $8413  2B                         STORE_quick   ; inline operand = 11
  $8414  8F F7                      BYTE_ADD_imm1          -9
 >$8416  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8419  52                         LOADR_qimm   ; inline operand = 2
  $841A  C6                         UCMPLT
  $841B  D7 04 84                   JUMPT_abs              $8404
  $841E  AC 9E 81                   CALL_abs               $819E (consolidate_province_officers) {bytecode}
  $8421  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8424  76                         ADD_qimm   ; inline operand = 6
  $8425  B3                         PUSHL
  $8426  40                         LOADL_qimm   ; inline operand = 0
  $8427  B1                         POPSTORE
  $8428  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $842B  7F                         ADD_qimm   ; inline operand = 15
  $842C  D6 90 83                   JUMP_abs               $8390
 >$842F  AA 0A 7E                   PUSH_abs               $7E0A (defender_bucket)
  $8432  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8435  79                         ADD_qimm   ; inline operand = 9
  $8436  B3                         PUSHL
  $8437  E9 72 82 04                CALL_abs_imm1          $8272 (extract_faction_officers) {bytecode}, $04
  $843B  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $843E  2B                         STORE_quick   ; inline operand = 11
  $843F  40                         LOADL_qimm   ; inline operand = 0
  $8440  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8443  D6 62 84                   JUMP_abs               $8462
 >$8446  3B                         PUSH_quick   ; inline operand = 11
  $8447  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $844A  79                         ADD_qimm   ; inline operand = 9
  $844B  B3                         PUSHL
  $844C  E9 72 82 04                CALL_abs_imm1          $8272 (extract_faction_officers) {bytecode}, $04
  $8450  3B                         PUSH_quick   ; inline operand = 11
  $8451  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $8455  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8458  D0                         INC
  $8459  A2 FD FF                   BYTE_STORE_far         $FFFD
  $845C  D1                         DEC
  $845D  0B                         LOADL_quick   ; inline operand = 11
  $845E  79                         ADD_qimm   ; inline operand = 9
  $845F  2B                         STORE_quick   ; inline operand = 11
  $8460  8F F7                      BYTE_ADD_imm1          -9
 >$8462  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8465  52                         LOADR_qimm   ; inline operand = 2
  $8466  C6                         UCMPLT
  $8467  D7 46 84                   JUMPT_abs              $8446
  $846A  AC 9E 81                   CALL_abs               $819E (consolidate_province_officers) {bytecode}
  $846D  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8470  7D                         ADD_qimm   ; inline operand = 13
  $8471  B0                         DEREF
  $8472  B3                         PUSHL
  $8473  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8476  79                         ADD_qimm   ; inline operand = 9
  $8477  B3                         PUSHL
  $8478  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $847C  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $847F  7D                         ADD_qimm   ; inline operand = 13
  $8480  B0                         DEREF
  $8481  B3                         PUSHL
  $8482  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8485  79                         ADD_qimm   ; inline operand = 9
  $8486  B3                         PUSHL
  $8487  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $848B  A2 FC FF                   BYTE_STORE_far         $FFFC
  $848E  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8491  76                         ADD_qimm   ; inline operand = 6
  $8492  D6 97 83                   JUMP_abs               $8397
 >$8495  AA 0A 7E                   PUSH_abs               $7E0A (defender_bucket)
  $8498  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $849B  79                         ADD_qimm   ; inline operand = 9
  $849C  B3                         PUSHL
  $849D  E9 72 82 04                CALL_abs_imm1          $8272 (extract_faction_officers) {bytecode}, $04
  $84A1  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $84A4  2B                         STORE_quick   ; inline operand = 11
  $84A5  40                         LOADL_qimm   ; inline operand = 0
  $84A6  A2 FD FF                   BYTE_STORE_far         $FFFD
  $84A9  D6 BE 84                   JUMP_abs               $84BE
 >$84AC  3B                         PUSH_quick   ; inline operand = 11
  $84AD  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $84B1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84B4  D0                         INC
  $84B5  A2 FD FF                   BYTE_STORE_far         $FFFD
  $84B8  D1                         DEC
  $84B9  0B                         LOADL_quick   ; inline operand = 11
  $84BA  79                         ADD_qimm   ; inline operand = 9
  $84BB  2B                         STORE_quick   ; inline operand = 11
  $84BC  8F F7                      BYTE_ADD_imm1          -9
 >$84BE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84C1  52                         LOADR_qimm   ; inline operand = 2
  $84C2  C6                         UCMPLT
  $84C3  D7 AC 84                   JUMPT_abs              $84AC
  $84C6  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $84C9  79                         ADD_qimm   ; inline operand = 9
  $84CA  B3                         PUSHL
  $84CB  E9 4D 82 02                CALL_abs_imm1          $824D (distribute_officers) {bytecode}, $02
  $84CF  AC 9E 81                   CALL_abs               $819E (consolidate_province_officers) {bytecode}
  $84D2  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $84D5  7D                         ADD_qimm   ; inline operand = 13
  $84D6  B0                         DEREF
  $84D7  B3                         PUSHL
  $84D8  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $84DB  79                         ADD_qimm   ; inline operand = 9
  $84DC  B3                         PUSHL
  $84DD  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $84E1  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $84E4  76                         ADD_qimm   ; inline operand = 6
  $84E5  B3                         PUSHL
  $84E6  40                         LOADL_qimm   ; inline operand = 0
  $84E7  B1                         POPSTORE
  $84E8  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $84EB  D6 96 83                   JUMP_abs               $8396

; ============================================================
; sub $84EE   (frame_off=-4, body @ $84F3)
; ============================================================
  $84F3  8A 44 A5                   LOADL_imm2             $A544
  $84F6  2A                         STORE_quick   ; inline operand = 10
  $84F7  0C                         LOADL_quick   ; inline operand = 12
  $84F8  B0                         DEREF
  $84F9  2B                         STORE_quick   ; inline operand = 11
  $84FA  D8 15 85                   JUMPF_abs              $8515
  $84FD  3A                         PUSH_quick   ; inline operand = 10
  $84FE  8E 0E 7E                   PUSH_imm2              $7E0E
  $8501  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8505  60                         PUSH_qimm   ; inline operand = 0
  $8506  0B                         LOADL_quick   ; inline operand = 11
  $8507  B0                         DEREF
  $8508  B3                         PUSHL
  $8509  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $850D  B3                         PUSHL
  $850E  8E 0E 7E                   PUSH_imm2              $7E0E
  $8511  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$8515  CF                         RETURN

; ============================================================
; sub $8516   (frame_off=-4, body @ $851B)
; ============================================================
  $851B  8A 4A A5                   LOADL_imm2             $A54A
  $851E  2A                         STORE_quick   ; inline operand = 10
  $851F  0C                         LOADL_quick   ; inline operand = 12
  $8520  B0                         DEREF
  $8521  2B                         STORE_quick   ; inline operand = 11
  $8522  D8 3D 85                   JUMPF_abs              $853D
  $8525  3A                         PUSH_quick   ; inline operand = 10
  $8526  8E 0E 7E                   PUSH_imm2              $7E0E
  $8529  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $852D  60                         PUSH_qimm   ; inline operand = 0
  $852E  0B                         LOADL_quick   ; inline operand = 11
  $852F  B0                         DEREF
  $8530  B3                         PUSHL
  $8531  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8535  B3                         PUSHL
  $8536  8E 0E 7E                   PUSH_imm2              $7E0E
  $8539  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$853D  CF                         RETURN

; ============================================================
; sub $853E   (frame_off=+0, body @ $8543)
; ============================================================
  $8543  60                         PUSH_qimm   ; inline operand = 0
  $8544  60                         PUSH_qimm   ; inline operand = 0
  $8545  66                         PUSH_qimm   ; inline operand = 6
  $8546  8D 1C                      BYTE_PUSH_imm1         +28
  $8548  8D 15                      BYTE_PUSH_imm1         +21
  $854A  62                         PUSH_qimm   ; inline operand = 2
  $854B  67                         PUSH_qimm   ; inline operand = 7
  $854C  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8550  8E 4D A5                   PUSH_imm2              $A54D
  $8553  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8557  CF                         RETURN

; ============================================================
; sub $8558   (frame_off=-8, body @ $855D)
; ============================================================
  $855D  40                         LOADL_qimm   ; inline operand = 0
  $855E  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8561  0C                         LOADL_quick   ; inline operand = 12
  $8562  B0                         DEREF
  $8563  2B                         STORE_quick   ; inline operand = 11
  $8564  0B                         LOADL_quick   ; inline operand = 11
  $8565  B0                         DEREF
  $8566  8F 13                      BYTE_ADD_imm1          +19
  $8568  B0                         DEREF
  $8569  8B FF                      BYTE_LOADR_imm1        -1
  $856B  C0                         CMPEQ
  $856C  D8 7C 85                   JUMPF_abs              $857C
  $856F  0B                         LOADL_quick   ; inline operand = 11
  $8570  B0                         DEREF
  $8571  8F 13                      BYTE_ADD_imm1          +19
  $8573  B3                         PUSHL
  $8574  A4 98 7C                   LOADL_abs              $7C98
  $8577  B1                         POPSTORE
  $8578  41                         LOADL_qimm   ; inline operand = 1
  $8579  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$857C  60                         PUSH_qimm   ; inline operand = 0
  $857D  0B                         LOADL_quick   ; inline operand = 11
  $857E  B0                         DEREF
  $857F  B3                         PUSHL
  $8580  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8584  29                         STORE_quick   ; inline operand = 9
  $8585  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8588  D8 93 85                   JUMPF_abs              $8593
  $858B  0B                         LOADL_quick   ; inline operand = 11
  $858C  B0                         DEREF
  $858D  8F 13                      BYTE_ADD_imm1          +19
  $858F  B3                         PUSHL
  $8590  89 FF                      BYTE_LOADL_imm1        -1
  $8592  B1                         POPSTORE
 >$8593  39                         PUSH_quick   ; inline operand = 9
  $8594  8E 0E 7E                   PUSH_imm2              $7E0E
  $8597  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $859B  8E 0E 7E                   PUSH_imm2              $7E0E
  $859E  E9 79 E1 02                CALL_abs_imm1          $E179 (strlen) {bytecode}, $02
  $85A2  51                         LOADR_qimm   ; inline operand = 1
  $85A3  BE                         URSHIFT
  $85A4  B3                         PUSHL
  $85A5  89 10                      BYTE_LOADL_imm1        +16
  $85A7  B4                         POPR
  $85A8  BC                         SUB
  $85A9  28                         STORE_quick   ; inline operand = 8
  $85AA  0B                         LOADL_quick   ; inline operand = 11
  $85AB  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $85AE  C0                         CMPEQ
  $85AF  D8 B6 85                   JUMPF_abs              $85B6
  $85B2  41                         LOADL_qimm   ; inline operand = 1
  $85B3  D6 B7 85                   JUMP_abs               $85B7
 >$85B6  40                         LOADL_qimm   ; inline operand = 0
 >$85B7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $85BA  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $85BD  D5 00 00 04 00 D3 85 CC 85 09 86 1C ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$85CC 1=>$8609 2=>$861C 3=>$8631 default=>$85D3
 >$85CC  0C                         LOADL_quick   ; inline operand = 12
 >$85CD  79                         ADD_qimm   ; inline operand = 9
  $85CE  B3                         PUSHL
  $85CF  E9 EE 84 02                CALL_abs_imm1          $84EE (format_officer_name1) {bytecode}, $02
 >$85D3  A5 00 7E                   BYTE_LOADL_abs         $7E00 (conquest_is_player)
  $85D6  D7 F9 85                   JUMPT_abs              $85F9
  $85D9  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $85DC  08                         LOADL_quick   ; inline operand = 8
  $85DD  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $85E0  6C                         PUSH_qimm   ; inline operand = 12
  $85E1  38                         PUSH_quick   ; inline operand = 8
  $85E2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $85E6  8E 0E 7E                   PUSH_imm2              $7E0E
  $85E9  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $85ED  0B                         LOADL_quick   ; inline operand = 11
  $85EE  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $85F1  C0                         CMPEQ
  $85F2  D8 3C 86                   JUMPF_abs              $863C
  $85F5  4C                         LOADL_qimm   ; inline operand = 12
  $85F6  D6 3D 86                   JUMP_abs               $863D
 >$85F9  AC 3E 85                   CALL_abs               $853E (draw_conquest_window) {bytecode}
  $85FC  8E 0E 7E                   PUSH_imm2              $7E0E
  $85FF  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8603  8E 81 A5                   PUSH_imm2              $A581
  $8606  D6 43 86                   JUMP_abs               $8643
 >$8609  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $860C  D7 D3 85                   JUMPT_abs              $85D3
  $860F  0C                         LOADL_quick   ; inline operand = 12
  $8610  79                         ADD_qimm   ; inline operand = 9
  $8611  B3                         PUSHL
  $8612  E9 16 85 02                CALL_abs_imm1          $8516 (format_officer_name2) {bytecode}, $02
 >$8616  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8619  D6 CD 85                   JUMP_abs               $85CD
 >$861C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $861F  51                         LOADR_qimm   ; inline operand = 1
  $8620  C0                         CMPEQ
  $8621  D8 D3 85                   JUMPF_abs              $85D3
  $8624  0C                         LOADL_quick   ; inline operand = 12
  $8625  79                         ADD_qimm   ; inline operand = 9
  $8626  B3                         PUSHL
  $8627  E9 16 85 02                CALL_abs_imm1          $8516 (format_officer_name2) {bytecode}, $02
 >$862B  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $862E  D6 CD 85                   JUMP_abs               $85CD
 >$8631  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8634  51                         LOADR_qimm   ; inline operand = 1
  $8635  C0                         CMPEQ
  $8636  D8 16 86                   JUMPF_abs              $8616
  $8639  D6 2B 86                   JUMP_abs               $862B
 >$863C  42                         LOADL_qimm   ; inline operand = 2
 >$863D  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $8640  8E 84 A5                   PUSH_imm2              $A584
 >$8643  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8647  0B                         LOADL_quick   ; inline operand = 11
  $8648  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $864B  C0                         CMPEQ
  $864C  D8 55 86                   JUMPF_abs              $8655
  $864F  AA 55 A5                   PUSH_abs               $A555
  $8652  D6 58 86                   JUMP_abs               $8658
 >$8655  AA 57 A5                   PUSH_abs               $A557
 >$8658  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $865C  8D 1E                      BYTE_PUSH_imm1         +30
  $865E  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $8662  A5 00 7E                   BYTE_LOADL_abs         $7E00 (conquest_is_player)
  $8665  D8 6B 86                   JUMPF_abs              $866B
  $8668  AC 3E 85                   CALL_abs               $853E (draw_conquest_window) {bytecode}
 >$866B  CF                         RETURN

; ============================================================
; sub $866C   (frame_off=-6, body @ $8671)
; ============================================================
  $8671  40                         LOADL_qimm   ; inline operand = 0
  $8672  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8675  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $8678  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $867C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $867F  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $8682  B0                         DEREF
  $8683  8F 13                      BYTE_ADD_imm1          +19
  $8685  B0                         DEREF
  $8686  8B FF                      BYTE_LOADR_imm1        -1
  $8688  C0                         CMPEQ
  $8689  D8 9B 86                   JUMPF_abs              $869B
  $868C  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $868F  B0                         DEREF
  $8690  8F 13                      BYTE_ADD_imm1          +19
  $8692  B3                         PUSHL
  $8693  A4 98 7C                   LOADL_abs              $7C98
  $8696  B1                         POPSTORE
  $8697  41                         LOADL_qimm   ; inline operand = 1
  $8698  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$869B  60                         PUSH_qimm   ; inline operand = 0
  $869C  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $869F  B0                         DEREF
  $86A0  B3                         PUSHL
  $86A1  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $86A5  2A                         STORE_quick   ; inline operand = 10
  $86A6  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $86A9  53                         LOADR_qimm   ; inline operand = 3
  $86AA  C1                         CMPNE
  $86AB  D7 B4 86                   JUMPT_abs              $86B4
  $86AE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86B1  D7 BC 86                   JUMPT_abs              $86BC
 >$86B4  3A                         PUSH_quick   ; inline operand = 10
  $86B5  8E 0E 7E                   PUSH_imm2              $7E0E
  $86B8  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
 >$86BC  8E 0E 7E                   PUSH_imm2              $7E0E
  $86BF  E9 79 E1 02                CALL_abs_imm1          $E179 (strlen) {bytecode}, $02
  $86C3  51                         LOADR_qimm   ; inline operand = 1
  $86C4  BE                         URSHIFT
  $86C5  B3                         PUSHL
  $86C6  89 10                      BYTE_LOADL_imm1        +16
  $86C8  B4                         POPR
  $86C9  BC                         SUB
  $86CA  29                         STORE_quick   ; inline operand = 9
  $86CB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86CE  D8 DF 86                   JUMPF_abs              $86DF
  $86D1  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $86D4  B0                         DEREF
  $86D5  8F 13                      BYTE_ADD_imm1          +19
  $86D7  B0                         DEREF
  $86D8  8B FF                      BYTE_LOADR_imm1        -1
  $86DA  C0                         CMPEQ
  $86DB  40                         LOADL_qimm   ; inline operand = 0
  $86DC  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$86DF  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $86E2  D5 00 00 07 00 08 87 F7 86 1F 87 8C ... SWITCH_contig          limit=7   ; .table 7 word targets (contiguous); SWITCH 0=>$86F7 1=>$871F 2=>$878C 3=>$87AE 4=>$86F7 5=>$871F 6=>$878C default=>$8708
 >$86F7  8E 87 A5                   PUSH_imm2              $A587
  $86FA  8E 0E 7E                   PUSH_imm2              $7E0E
  $86FD  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8701  09                         LOADL_quick   ; inline operand = 9
  $8702  D1                         DEC
  $8703  29                         STORE_quick   ; inline operand = 9
  $8704  48                         LOADL_qimm   ; inline operand = 8
 >$8705  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
 >$8708  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $870B  6C                         PUSH_qimm   ; inline operand = 12
  $870C  39                         PUSH_quick   ; inline operand = 9
  $870D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8711  8E 0E 7E                   PUSH_imm2              $7E0E
  $8714  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8718  8D 1E                      BYTE_PUSH_imm1         +30
  $871A  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $871E  CF                         RETURN
 >$871F  8E 9B A5                   PUSH_imm2              $A59B
  $8722  8E 0E 7E                   PUSH_imm2              $7E0E
  $8725  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8729  09                         LOADL_quick   ; inline operand = 9
  $872A  D1                         DEC
  $872B  29                         STORE_quick   ; inline operand = 9
  $872C  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $872F  B0                         DEREF
  $8730  B3                         PUSHL
  $8731  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8734  76                         ADD_qimm   ; inline operand = 6
  $8735  B0                         DEREF
  $8736  B4                         POPR
  $8737  C0                         CMPEQ
  $8738  D8 4C 87                   JUMPF_abs              $874C
  $873B  8E 9F A5                   PUSH_imm2              $A59F
  $873E  8E 0E 7E                   PUSH_imm2              $7E0E
  $8741  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8745  47                         LOADL_qimm   ; inline operand = 7
  $8746  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $8749  D6 68 87                   JUMP_abs               $8768
 >$874C  45                         LOADL_qimm   ; inline operand = 5
  $874D  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $8750  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $8753  51                         LOADR_qimm   ; inline operand = 1
  $8754  C0                         CMPEQ
  $8755  D8 5E 87                   JUMPF_abs              $875E
  $8758  8E A5 A5                   PUSH_imm2              $A5A5
  $875B  D6 61 87                   JUMP_abs               $8761
 >$875E  8E AF A5                   PUSH_imm2              $A5AF
 >$8761  8E 0E 7E                   PUSH_imm2              $7E0E
  $8764  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$8768  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $876B  D8 7B 87                   JUMPF_abs              $877B
  $876E  8E B9 A5                   PUSH_imm2              $A5B9
  $8771  8E 0E 7E                   PUSH_imm2              $7E0E
  $8774  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8778  D6 08 87                   JUMP_abs               $8708
 >$877B  8E C7 A5                   PUSH_imm2              $A5C7
  $877E  8E 0E 7E                   PUSH_imm2              $7E0E
  $8781  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8785  A4 90 7C                   LOADL_abs              $7C90 (cursor_x)
  $8788  74                         ADD_qimm   ; inline operand = 4
  $8789  D6 05 87                   JUMP_abs               $8705
 >$878C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $878F  D8 A0 87                   JUMPF_abs              $87A0
  $8792  8E CD A5                   PUSH_imm2              $A5CD
  $8795  8E 0E 7E                   PUSH_imm2              $7E0E
  $8798  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$879C  45                         LOADL_qimm   ; inline operand = 5
  $879D  D6 05 87                   JUMP_abs               $8705
 >$87A0  8E E6 A5                   PUSH_imm2              $A5E6
  $87A3  8E 0E 7E                   PUSH_imm2              $7E0E
  $87A6  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $87AA  4B                         LOADL_qimm   ; inline operand = 11
  $87AB  D6 05 87                   JUMP_abs               $8705
 >$87AE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $87B1  D8 C3 87                   JUMPF_abs              $87C3
  $87B4  8E F3 A5                   PUSH_imm2              $A5F3
  $87B7  8E 0E 7E                   PUSH_imm2              $7E0E
  $87BA  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $87BE  46                         LOADL_qimm   ; inline operand = 6
  $87BF  29                         STORE_quick   ; inline operand = 9
  $87C0  D6 08 87                   JUMP_abs               $8708
 >$87C3  8E 09 A6                   PUSH_imm2              $A609
  $87C6  8E 0E 7E                   PUSH_imm2              $7E0E
  $87C9  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $87CD  09                         LOADL_quick   ; inline operand = 9
  $87CE  8F FB                      BYTE_ADD_imm1          -5
  $87D0  29                         STORE_quick   ; inline operand = 9
  $87D1  D6 9C 87                   JUMP_abs               $879C

; ============================================================
; sub $87D4   (frame_off=-13, body @ $87D9)
; ============================================================
  $87D9  8A 07 7C                   LOADL_imm2             $7C07 (conquest_target_prov)
  $87DC  85 FD                      STORE_near             $FD
  $87DE  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $87E1  85 FB                      STORE_near             $FB
  $87E3  A4 07 7C                   LOADL_abs              $7C07 (conquest_target_prov)
  $87E6  85 F7                      STORE_near             $F7
  $87E8  A4 F5 7B                   LOADL_abs              $7BF5 (battle_side_records)
  $87EB  85 F5                      STORE_near             $F5
  $87ED  87 F7                      PUSH_near              $F7
  $87EF  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $87F3  D7 08 88                   JUMPT_abs              $8808
  $87F6  87 F5                      PUSH_near              $F5
  $87F8  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $87FC  D8 08 88                   JUMPF_abs              $8808
  $87FF  81 FB                      LOADL_near             $FB
  $8801  85 F9                      STORE_near             $F9
  $8803  81 F5                      LOADL_near             $F5
  $8805  D6 0E 88                   JUMP_abs               $880E
 >$8808  81 FD                      LOADL_near             $FD
  $880A  85 F9                      STORE_near             $F9
  $880C  81 F7                      LOADL_near             $F7
 >$880E  85 F3                      STORE_near             $F3
  $8810  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $8813  54                         LOADR_qimm   ; inline operand = 4
  $8814  C6                         UCMPLT
  $8815  D8 30 88                   JUMPF_abs              $8830
  $8818  81 F7                      LOADL_near             $F7
  $881A  A8 02 7E                   STORE_abs              $7E02 (conquest_attacker)
  $881D  81 F5                      LOADL_near             $F5
  $881F  A8 04 7E                   STORE_abs              $7E04 (conquest_defender)
  $8822  41                         LOADL_qimm   ; inline operand = 1
  $8823  A9 06 7E                   BYTE_STORE_abs         $7E06 (conquest_side_flag)
  $8826  81 FD                      LOADL_near             $FD
  $8828  A8 08 7E                   STORE_abs              $7E08 (attacker_bucket)
  $882B  81 FB                      LOADL_near             $FB
  $882D  D6 45 88                   JUMP_abs               $8845
 >$8830  81 F5                      LOADL_near             $F5
  $8832  A8 02 7E                   STORE_abs              $7E02 (conquest_attacker)
  $8835  81 F7                      LOADL_near             $F7
  $8837  A8 04 7E                   STORE_abs              $7E04 (conquest_defender)
  $883A  40                         LOADL_qimm   ; inline operand = 0
  $883B  A9 06 7E                   BYTE_STORE_abs         $7E06 (conquest_side_flag)
  $883E  81 FB                      LOADL_near             $FB
  $8840  A8 08 7E                   STORE_abs              $7E08 (attacker_bucket)
  $8843  81 FD                      LOADL_near             $FD
 >$8845  A8 0A 7E                   STORE_abs              $7E0A (defender_bucket)
  $8848  AC 7C 8B                   CALL_abs               $8B7C (detach_conquered_officer) {bytecode}
  $884B  AC 25 83                   CALL_abs               $8325 (merge_officers_by_mode) {bytecode}
  $884E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8851  81 F9                      LOADL_near             $F9
  $8853  B0                         DEREF
  $8854  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $8857  C0                         CMPEQ
  $8858  D8 5F 88                   JUMPF_abs              $885F
  $885B  6F                         PUSH_qimm   ; inline operand = 15
  $885C  D6 61 88                   JUMP_abs               $8861
 >$885F  8D 10                      BYTE_PUSH_imm1         +16
 >$8861  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $8865  60                         PUSH_qimm   ; inline operand = 0
  $8866  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $886A  A5 00 7E                   BYTE_LOADL_abs         $7E00 (conquest_is_player)
  $886D  D8 85 88                   JUMPF_abs              $8885
  $8870  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $8873  87 F9                      PUSH_near              $F9
  $8875  E9 58 85 02                CALL_abs_imm1          $8558 (draw_commander_name) {bytecode}, $02
 >$8879  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $887C  D7 79 88                   JUMPT_abs              $8879
  $887F  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $8882  D6 B8 88                   JUMP_abs               $88B8
 >$8885  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8888  60                         PUSH_qimm   ; inline operand = 0
  $8889  60                         PUSH_qimm   ; inline operand = 0
  $888A  60                         PUSH_qimm   ; inline operand = 0
  $888B  60                         PUSH_qimm   ; inline operand = 0
  $888C  8D 12                      BYTE_PUSH_imm1         +18
  $888E  E9 E6 EE 0A                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0A
  $8892  40                         LOADL_qimm   ; inline operand = 0
  $8893  A9 8A 7C                   BYTE_STORE_abs         $7C8A
  $8896  60                         PUSH_qimm   ; inline operand = 0
  $8897  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $889B  AC 6C 86                   CALL_abs               $866C (draw_conquest_result) {bytecode}
  $889E  87 F9                      PUSH_near              $F9
  $88A0  E9 58 85 02                CALL_abs_imm1          $8558 (draw_commander_name) {bytecode}, $02
 >$88A4  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $88A7  D7 A4 88                   JUMPT_abs              $88A4
  $88AA  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $88AD  8E 6B A5                   PUSH_imm2              $A56B
  $88B0  8E E0 00                   PUSH_imm2              $00E0
  $88B3  62                         PUSH_qimm   ; inline operand = 2
  $88B4  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$88B8  67                         PUSH_qimm   ; inline operand = 7
  $88B9  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $88BD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88C0  CF                         RETURN

; ============================================================
; sub $88C1   (frame_off=+0, body @ $88C6)
; ============================================================
  $88C6  40                         LOADL_qimm   ; inline operand = 0
  $88C7  A8 02 7E                   STORE_abs              $7E02 (conquest_attacker)
  $88CA  40                         LOADL_qimm   ; inline operand = 0
  $88CB  A8 04 7E                   STORE_abs              $7E04 (conquest_defender)
  $88CE  40                         LOADL_qimm   ; inline operand = 0
  $88CF  A9 06 7E                   BYTE_STORE_abs         $7E06 (conquest_side_flag)
  $88D2  40                         LOADL_qimm   ; inline operand = 0
  $88D3  A8 08 7E                   STORE_abs              $7E08 (attacker_bucket)
  $88D6  40                         LOADL_qimm   ; inline operand = 0
  $88D7  A8 0A 7E                   STORE_abs              $7E0A (defender_bucket)
  $88DA  CF                         RETURN

; ============================================================
; sub $88DB   (frame_off=-1, body @ $88E0)
; ============================================================
  $88E0  AC C1 88                   CALL_abs               $88C1 (clear_conquest_state) {bytecode}
  $88E3  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $88E6  8C 80 00                   LOADR_imm2             $0080
  $88E9  DA                         AND
  $88EA  A9 00 7E                   BYTE_STORE_abs         $7E00 (conquest_is_player)
  $88ED  D8 FA 88                   JUMPF_abs              $88FA
  $88F0  89 7F                      BYTE_LOADL_imm1        +127
  $88F2  CD                         SWAP
  $88F3  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (battle_outcome)
  $88F6  DA                         AND
  $88F7  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
 >$88FA  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $88FD  7F                         ADD_qimm   ; inline operand = 15
  $88FE  B3                         PUSHL
  $88FF  8A FF 00                   LOADL_imm2             $00FF
  $8902  D4                         BYTE_POPSTORE
  $8903  AC D4 87                   CALL_abs               $87D4 (setup_conquest_sides) {bytecode}
  $8906  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8909  AC CB 97                   CALL_abs               $97CB (process_captives) {bytecode}
  $890C  AC F7 92                   CALL_abs               $92F7 (transfer_captured_commander) {bytecode}
  $890F  AC 60 8D                   CALL_abs               $8D60 (redistribute_captured_units) {bytecode}
  $8912  CD                         SWAP
  $8913  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8916  BB                         ADD
  $8917  A2 FF FF                   BYTE_STORE_far         $FFFF
  $891A  AC DB 8C                   CALL_abs               $8CDB (reset_province_postbattle) {bytecode}
  $891D  AC 90 92                   CALL_abs               $9290 (reward_coop_allies) {bytecode}
  $8920  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8923  D8 2E 89                   JUMPF_abs              $892E
  $8926  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8929  B3                         PUSHL
  $892A  E9 F3 8B 02                CALL_abs_imm1          $8BF3 (transfer_spoils) {bytecode}, $02
 >$892E  A4 02 7E                   LOADL_abs              $7E02 (conquest_attacker)
  $8931  A6 07 7C                   LOADR_abs              $7C07 (conquest_target_prov)
  $8934  C0                         CMPEQ
  $8935  D8 4C 89                   JUMPF_abs              $894C
  $8938  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $893B  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $893F  D8 4C 89                   JUMPF_abs              $894C
  $8942  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $8945  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $8948  E9 7B 9D 04                CALL_abs_imm1          $9D7B (maybe_surrender_event) {bytecode}, $04
 >$894C  8E FD AB                   PUSH_imm2              $ABFD
  $894F  8E E0 00                   PUSH_imm2              $00E0
  $8952  62                         PUSH_qimm   ; inline operand = 2
  $8953  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8957  8E 2D A6                   PUSH_imm2              $A62D
  $895A  65                         PUSH_qimm   ; inline operand = 5
  $895B  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $895F  CF                         RETURN

; ============================================================
; sub $8960   (frame_off=-10, body @ $8965)
; ============================================================
  $8965  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $8968  2B                         STORE_quick   ; inline operand = 11
  $8969  60                         PUSH_qimm   ; inline operand = 0
  $896A  3C                         PUSH_quick   ; inline operand = 12
  $896B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $896F  29                         STORE_quick   ; inline operand = 9
  $8970  0B                         LOADL_quick   ; inline operand = 11
  $8971  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8974  BC                         SUB
  $8975  8B 22                      BYTE_LOADR_imm1        +34
  $8977  B8                         UDIV
  $8978  A2 FC FF                   BYTE_STORE_far         $FFFC
  $897B  3C                         PUSH_quick   ; inline operand = 12
  $897C  8E D5 A6                   PUSH_imm2              $A6D5
  $897F  8E E0 00                   PUSH_imm2              $00E0
  $8982  62                         PUSH_qimm   ; inline operand = 2
  $8983  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8987  0B                         LOADL_quick   ; inline operand = 11
  $8988  B0                         DEREF
  $8989  D8 AA 89                   JUMPF_abs              $89AA
  $898C  0D                         LOADL_quick   ; inline operand = 13
  $898D  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8990  BC                         SUB
  $8991  8B 22                      BYTE_LOADR_imm1        +34
  $8993  B8                         UDIV
  $8994  1B                         LOADR_quick   ; inline operand = 11
  $8995  BB                         ADD
  $8996  7E                         ADD_qimm   ; inline operand = 14
  $8997  B3                         PUSHL
  $8998  89 64                      BYTE_LOADL_imm1        +100
  $899A  D4                         BYTE_POPSTORE
  $899B  0B                         LOADL_quick   ; inline operand = 11
  $899C  79                         ADD_qimm   ; inline operand = 9
  $899D  B3                         PUSHL
  $899E  0D                         LOADL_quick   ; inline operand = 13
  $899F  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $89A2  BC                         SUB
  $89A3  8B 22                      BYTE_LOADR_imm1        +34
  $89A5  B8                         UDIV
  $89A6  D4                         BYTE_POPSTORE
  $89A7  D6 AD 89                   JUMP_abs               $89AD
 >$89AA  AC 63 91                   CALL_abs               $9163 (transfer_eliminated_holdings) {bytecode}
 >$89AD  CF                         RETURN

; ============================================================
; sub $89AE   (frame_off=-2, body @ $89B3)
; ============================================================
  $89B3  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $89B6  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $89B9  BC                         SUB
  $89BA  8B 19                      BYTE_LOADR_imm1        +25
  $89BC  B8                         UDIV
  $89BD  D0                         INC
  $89BE  B3                         PUSHL
  $89BF  60                         PUSH_qimm   ; inline operand = 0
  $89C0  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $89C3  E9 CC C2 04                CALL_abs_imm1          $C2CC (draw_record_icon) {bytecode}, $04
  $89C7  B3                         PUSHL
  $89C8  8E 36 A6                   PUSH_imm2              $A636
  $89CB  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $89CF  61                         PUSH_qimm   ; inline operand = 1
  $89D0  0C                         LOADL_quick   ; inline operand = 12
  $89D1  B0                         DEREF
  $89D2  2B                         STORE_quick   ; inline operand = 11
  $89D3  B3                         PUSHL
  $89D4  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $89D8  B3                         PUSHL
  $89D9  6C                         PUSH_qimm   ; inline operand = 12
  $89DA  8D 46                      BYTE_PUSH_imm1         +70
  $89DC  8E 4E A2                   PUSH_imm2              $A24E
  $89DF  8E E0 00                   PUSH_imm2              $00E0
  $89E2  62                         PUSH_qimm   ; inline operand = 2
  $89E3  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $89E7  8D 28                      BYTE_PUSH_imm1         +40
  $89E9  8D 26                      BYTE_PUSH_imm1         +38
  $89EB  E9 D6 C3 04                CALL_abs_imm1          $C3D6 (set_cursor_xy_signed) {bytecode}, $04
  $89EF  8E 4A A6                   PUSH_imm2              $A64A
  $89F2  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $89F6  0C                         LOADL_quick   ; inline operand = 12
  $89F7  A6 02 7E                   LOADR_abs              $7E02 (conquest_attacker)
  $89FA  C0                         CMPEQ
  $89FB  D8 04 8A                   JUMPF_abs              $8A04
  $89FE  8E 4F A6                   PUSH_imm2              $A64F
  $8A01  D6 07 8A                   JUMP_abs               $8A07
 >$8A04  8E 53 A6                   PUSH_imm2              $A653
 >$8A07  E9 9D C6 02                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $02
  $8A0B  60                         PUSH_qimm   ; inline operand = 0
  $8A0C  3B                         PUSH_quick   ; inline operand = 11
  $8A0D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A11  B3                         PUSHL
  $8A12  8E 59 A6                   PUSH_imm2              $A659
  $8A15  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $8A19  8E 62 A6                   PUSH_imm2              $A662
  $8A1C  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8A20  61                         PUSH_qimm   ; inline operand = 1
  $8A21  3B                         PUSH_quick   ; inline operand = 11
  $8A22  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A26  B3                         PUSHL
  $8A27  8E 67 A6                   PUSH_imm2              $A667
  $8A2A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8A2E  8E 6E A6                   PUSH_imm2              $A66E
  $8A31  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8A35  CF                         RETURN

; ============================================================
; sub $8A36   (frame_off=-30, body @ $8A3B)
; ============================================================
  $8A3B  61                         PUSH_qimm   ; inline operand = 1
  $8A3C  3C                         PUSH_quick   ; inline operand = 12
  $8A3D  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8A41  B3                         PUSHL
  $8A42  69                         PUSH_qimm   ; inline operand = 9
  $8A43  67                         PUSH_qimm   ; inline operand = 7
  $8A44  8E 4E A2                   PUSH_imm2              $A24E
  $8A47  8E E0 00                   PUSH_imm2              $00E0
  $8A4A  62                         PUSH_qimm   ; inline operand = 2
  $8A4B  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8A4F  67                         PUSH_qimm   ; inline operand = 7
  $8A50  60                         PUSH_qimm   ; inline operand = 0
  $8A51  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8A55  62                         PUSH_qimm   ; inline operand = 2
  $8A56  3C                         PUSH_quick   ; inline operand = 12
  $8A57  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A5B  B3                         PUSHL
  $8A5C  8E 76 A6                   PUSH_imm2              $A676
  $8A5F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8A63  68                         PUSH_qimm   ; inline operand = 8
  $8A64  60                         PUSH_qimm   ; inline operand = 0
  $8A65  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8A69  63                         PUSH_qimm   ; inline operand = 3
  $8A6A  3C                         PUSH_quick   ; inline operand = 12
  $8A6B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A6F  B3                         PUSHL
  $8A70  8E 7B A6                   PUSH_imm2              $A67B
  $8A73  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8A77  3C                         PUSH_quick   ; inline operand = 12
  $8A78  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8A7C  D8 96 8A                   JUMPF_abs              $8A96
  $8A7F  60                         PUSH_qimm   ; inline operand = 0
  $8A80  60                         PUSH_qimm   ; inline operand = 0
  $8A81  62                         PUSH_qimm   ; inline operand = 2
  $8A82  6F                         PUSH_qimm   ; inline operand = 15
  $8A83  69                         PUSH_qimm   ; inline operand = 9
  $8A84  6C                         PUSH_qimm   ; inline operand = 12
  $8A85  67                         PUSH_qimm   ; inline operand = 7
  $8A86  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8A8A  60                         PUSH_qimm   ; inline operand = 0
  $8A8B  66                         PUSH_qimm   ; inline operand = 6
  $8A8C  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8A90  8E 80 A6                   PUSH_imm2              $A680
  $8A93  D6 DA 8A                   JUMP_abs               $8ADA
 >$8A96  0C                         LOADL_quick   ; inline operand = 12
  $8A97  77                         ADD_qimm   ; inline operand = 7
  $8A98  D3                         BYTE_DEREF
  $8A99  8C FF 00                   LOADR_imm2             $00FF
  $8A9C  C0                         CMPEQ
  $8A9D  D7 DE 8A                   JUMPT_abs              $8ADE
  $8AA0  60                         PUSH_qimm   ; inline operand = 0
  $8AA1  65                         PUSH_qimm   ; inline operand = 5
  $8AA2  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8AA6  60                         PUSH_qimm   ; inline operand = 0
  $8AA7  3C                         PUSH_quick   ; inline operand = 12
  $8AA8  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8AAC  B0                         DEREF
  $8AAD  B3                         PUSHL
  $8AAE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8AB2  B3                         PUSHL
  $8AB3  DE E2 FF                   LEAL_far               $FFE2
  $8AB6  B3                         PUSHL
  $8AB7  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $8ABB  8E 86 A6                   PUSH_imm2              $A686
  $8ABE  DE E2 FF                   LEAL_far               $FFE2
  $8AC1  B3                         PUSHL
  $8AC2  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8AC6  DE E2 FF                   LEAL_far               $FFE2
  $8AC9  B3                         PUSHL
  $8ACA  8E 89 A6                   PUSH_imm2              $A689
  $8ACD  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8AD1  61                         PUSH_qimm   ; inline operand = 1
  $8AD2  65                         PUSH_qimm   ; inline operand = 5
  $8AD3  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8AD7  8E 8F A6                   PUSH_imm2              $A68F
 >$8ADA  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$8ADE  6B                         PUSH_qimm   ; inline operand = 11
  $8ADF  6F                         PUSH_qimm   ; inline operand = 15
  $8AE0  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8AE4  0C                         LOADL_quick   ; inline operand = 12
  $8AE5  76                         ADD_qimm   ; inline operand = 6
  $8AE6  D3                         BYTE_DEREF
  $8AE7  B3                         PUSHL
  $8AE8  0C                         LOADL_quick   ; inline operand = 12
  $8AE9  75                         ADD_qimm   ; inline operand = 5
  $8AEA  D3                         BYTE_DEREF
  $8AEB  B3                         PUSHL
  $8AEC  0C                         LOADL_quick   ; inline operand = 12
  $8AED  74                         ADD_qimm   ; inline operand = 4
  $8AEE  D3                         BYTE_DEREF
  $8AEF  B3                         PUSHL
  $8AF0  0C                         LOADL_quick   ; inline operand = 12
  $8AF1  7C                         ADD_qimm   ; inline operand = 12
  $8AF2  B0                         DEREF
  $8AF3  B3                         PUSHL
  $8AF4  61                         PUSH_qimm   ; inline operand = 1
  $8AF5  3C                         PUSH_quick   ; inline operand = 12
  $8AF6  E9 C1 C0 04                CALL_abs_imm1          $C0C1 (get_entity_namefield_b847) {bytecode}, $04
  $8AFA  B3                         PUSHL
  $8AFB  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $8AFE  B4                         POPR
  $8AFF  BC                         SUB
  $8B00  D0                         INC
  $8B01  B3                         PUSHL
  $8B02  8E 98 A6                   PUSH_imm2              $A698 (msg_r_age_soldr_int_war)
  $8B05  E9 8C C6 0C                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $0C
  $8B09  CF                         RETURN

; ============================================================
; sub $8B0A   (frame_off=-2, body @ $8B0F)
; ============================================================
  $8B0F  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8B12  76                         ADD_qimm   ; inline operand = 6
  $8B13  B0                         DEREF
  $8B14  D7 1F 8B                   JUMPT_abs              $8B1F
  $8B17  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8B1A  76                         ADD_qimm   ; inline operand = 6
  $8B1B  B3                         PUSHL
  $8B1C  D6 32 8B                   JUMP_abs               $8B32
 >$8B1F  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8B22  76                         ADD_qimm   ; inline operand = 6
  $8B23  B0                         DEREF
  $8B24  B3                         PUSHL
  $8B25  8E 89 BA                   PUSH_imm2              $BA89
  $8B28  8E E0 00                   PUSH_imm2              $00E0
  $8B2B  62                         PUSH_qimm   ; inline operand = 2
  $8B2C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8B30  2B                         STORE_quick   ; inline operand = 11
  $8B31  3B                         PUSH_quick   ; inline operand = 11
 >$8B32  0C                         LOADL_quick   ; inline operand = 12
  $8B33  B1                         POPSTORE
  $8B34  CF                         RETURN

; ============================================================
; sub $8B35   (frame_off=-1, body @ $8B3A)
; ============================================================
  $8B3A  40                         LOADL_qimm   ; inline operand = 0
  $8B3B  D6 70 8B                   JUMP_abs               $8B70
 >$8B3E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B41  D2                         LSHIFT1
  $8B42  B3                         PUSHL
  $8B43  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $8B46  51                         LOADR_qimm   ; inline operand = 1
  $8B47  DC                         XOR
  $8B48  5C                         LOADR_qimm   ; inline operand = 12
  $8B49  B5                         MULT
  $8B4A  B4                         POPR
  $8B4B  BB                         ADD
  $8B4C  8C 2D 7C                   LOADR_imm2             $7C2D (grid_cell_array)
  $8B4F  BB                         ADD
  $8B50  B0                         DEREF
  $8B51  D8 6C 8B                   JUMPF_abs              $8B6C
  $8B54  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B57  D2                         LSHIFT1
  $8B58  B3                         PUSHL
  $8B59  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $8B5C  51                         LOADR_qimm   ; inline operand = 1
  $8B5D  DC                         XOR
  $8B5E  5C                         LOADR_qimm   ; inline operand = 12
  $8B5F  B5                         MULT
  $8B60  B4                         POPR
  $8B61  BB                         ADD
  $8B62  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $8B65  BB                         ADD
  $8B66  B0                         DEREF
  $8B67  B3                         PUSHL
  $8B68  E9 0A 8B 02                CALL_abs_imm1          $8B0A (append_to_defender_bucket) {bytecode}, $02
 >$8B6C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B6F  D0                         INC
 >$8B70  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B73  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B76  56                         LOADR_qimm   ; inline operand = 6
  $8B77  C6                         UCMPLT
  $8B78  D7 3E 8B                   JUMPT_abs              $8B3E
  $8B7B  CF                         RETURN

; ============================================================
; sub $8B7C   (frame_off=-4, body @ $8B81)
; ============================================================
  $8B81  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $8B84  D7 88 8B                   JUMPT_abs              $8B88
  $8B87  CF                         RETURN
 >$8B88  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8B8B  72                         ADD_qimm   ; inline operand = 2
  $8B8C  B0                         DEREF
  $8B8D  2B                         STORE_quick   ; inline operand = 11
  $8B8E  D8 D3 8B                   JUMPF_abs              $8BD3
  $8B91  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8B94  76                         ADD_qimm   ; inline operand = 6
  $8B95  B0                         DEREF
  $8B96  D7 A1 8B                   JUMPT_abs              $8BA1
 >$8B99  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8B9C  76                         ADD_qimm   ; inline operand = 6
  $8B9D  B3                         PUSHL
  $8B9E  D6 CA 8B                   JUMP_abs               $8BCA
 >$8BA1  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8BA4  76                         ADD_qimm   ; inline operand = 6
  $8BA5  B0                         DEREF
  $8BA6  B3                         PUSHL
  $8BA7  8E 89 BA                   PUSH_imm2              $BA89
  $8BAA  8E E0 00                   PUSH_imm2              $00E0
  $8BAD  62                         PUSH_qimm   ; inline operand = 2
  $8BAE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8BB2  2A                         STORE_quick   ; inline operand = 10
  $8BB3  3B                         PUSH_quick   ; inline operand = 11
  $8BB4  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8BB8  D8 C9 8B                   JUMPF_abs              $8BC9
  $8BBB  3A                         PUSH_quick   ; inline operand = 10
  $8BBC  0B                         LOADL_quick   ; inline operand = 11
  $8BBD  B0                         DEREF
  $8BBE  B1                         POPSTORE
  $8BBF  3B                         PUSH_quick   ; inline operand = 11
  $8BC0  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8BC3  76                         ADD_qimm   ; inline operand = 6
  $8BC4  B0                         DEREF
  $8BC5  B1                         POPSTORE
  $8BC6  D6 99 8B                   JUMP_abs               $8B99
 >$8BC9  3A                         PUSH_quick   ; inline operand = 10
 >$8BCA  0B                         LOADL_quick   ; inline operand = 11
  $8BCB  B1                         POPSTORE
  $8BCC  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8BCF  72                         ADD_qimm   ; inline operand = 2
  $8BD0  B3                         PUSHL
  $8BD1  40                         LOADL_qimm   ; inline operand = 0
  $8BD2  B1                         POPSTORE
 >$8BD3  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $8BD6  AA 04 7E                   PUSH_abs               $7E04 (conquest_defender)
  $8BD9  8E CE A9                   PUSH_imm2              $A9CE
  $8BDC  8E E0 00                   PUSH_imm2              $00E0
  $8BDF  62                         PUSH_qimm   ; inline operand = 2
  $8BE0  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8BE4  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $8BE7  8E 9D A9                   PUSH_imm2              $A99D
  $8BEA  8E E0 00                   PUSH_imm2              $00E0
  $8BED  62                         PUSH_qimm   ; inline operand = 2
  $8BEE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8BF2  CF                         RETURN

; ============================================================
; sub $8BF3   (frame_off=-8, body @ $8BF8)
; ============================================================
  $8BF8  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $8BFB  79                         ADD_qimm   ; inline operand = 9
  $8BFC  B0                         DEREF
  $8BFD  28                         STORE_quick   ; inline operand = 8
  $8BFE  08                         LOADL_quick   ; inline operand = 8
  $8BFF  72                         ADD_qimm   ; inline operand = 2
  $8C00  B0                         DEREF
  $8C01  29                         STORE_quick   ; inline operand = 9
  $8C02  09                         LOADL_quick   ; inline operand = 9
  $8C03  D8 DA 8C                   JUMPF_abs              $8CDA
  $8C06  6A                         PUSH_qimm   ; inline operand = 10
  $8C07  A0 0B 00                   BYTE_LOADL_far         $000B
  $8C0A  B3                         PUSHL
  $8C0B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8C0E  78                         ADD_qimm   ; inline operand = 8
  $8C0F  B0                         DEREF
  $8C10  B3                         PUSHL
  $8C11  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $8C15  2B                         STORE_quick   ; inline operand = 11
  $8C16  8E 30 75                   PUSH_imm2              $7530
  $8C19  3B                         PUSH_quick   ; inline operand = 11
  $8C1A  09                         LOADL_quick   ; inline operand = 9
  $8C1B  78                         ADD_qimm   ; inline operand = 8
  $8C1C  B3                         PUSHL
  $8C1D  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $8C21  3B                         PUSH_quick   ; inline operand = 11
  $8C22  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8C25  78                         ADD_qimm   ; inline operand = 8
  $8C26  B4                         POPR
  $8C27  B3                         PUSHL
  $8C28  B0                         DEREF
  $8C29  BC                         SUB
  $8C2A  B1                         POPSTORE
  $8C2B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8C2E  7A                         ADD_qimm   ; inline operand = 10
  $8C2F  B0                         DEREF
  $8C30  B3                         PUSHL
  $8C31  A0 0B 00                   BYTE_LOADL_far         $000B
  $8C34  B4                         POPR
  $8C35  B5                         MULT
  $8C36  5A                         LOADR_qimm   ; inline operand = 10
  $8C37  B8                         UDIV
  $8C38  2A                         STORE_quick   ; inline operand = 10
  $8C39  3A                         PUSH_quick   ; inline operand = 10
  $8C3A  09                         LOADL_quick   ; inline operand = 9
  $8C3B  7A                         ADD_qimm   ; inline operand = 10
  $8C3C  B4                         POPR
  $8C3D  B3                         PUSHL
  $8C3E  B0                         DEREF
  $8C3F  BB                         ADD
  $8C40  B1                         POPSTORE
  $8C41  09                         LOADL_quick   ; inline operand = 9
  $8C42  7A                         ADD_qimm   ; inline operand = 10
  $8C43  B0                         DEREF
  $8C44  8C 30 75                   LOADR_imm2             $7530
  $8C47  C8                         UCMPGT
  $8C48  D8 52 8C                   JUMPF_abs              $8C52
  $8C4B  09                         LOADL_quick   ; inline operand = 9
  $8C4C  7A                         ADD_qimm   ; inline operand = 10
  $8C4D  B3                         PUSHL
  $8C4E  8A 30 75                   LOADL_imm2             $7530
  $8C51  B1                         POPSTORE
 >$8C52  3A                         PUSH_quick   ; inline operand = 10
  $8C53  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8C56  7A                         ADD_qimm   ; inline operand = 10
  $8C57  B4                         POPR
  $8C58  B3                         PUSHL
  $8C59  B0                         DEREF
  $8C5A  BC                         SUB
  $8C5B  B1                         POPSTORE
  $8C5C  8D 64                      BYTE_PUSH_imm1         +100
  $8C5E  A0 0B 00                   BYTE_LOADL_far         $000B
  $8C61  D2                         LSHIFT1
  $8C62  B3                         PUSHL
  $8C63  08                         LOADL_quick   ; inline operand = 8
  $8C64  76                         ADD_qimm   ; inline operand = 6
  $8C65  B3                         PUSHL
  $8C66  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $8C6A  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $8C6D  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $8C70  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $8C74  D8 9A 8C                   JUMPF_abs              $8C9A
  $8C77  60                         PUSH_qimm   ; inline operand = 0
  $8C78  08                         LOADL_quick   ; inline operand = 8
  $8C79  B0                         DEREF
  $8C7A  B3                         PUSHL
  $8C7B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8C7F  B3                         PUSHL
  $8C80  8E D5 A6                   PUSH_imm2              $A6D5
  $8C83  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8C87  3A                         PUSH_quick   ; inline operand = 10
  $8C88  3B                         PUSH_quick   ; inline operand = 11
  $8C89  8E E1 A6                   PUSH_imm2              $A6E1 (msg_gold_and_rice)
  $8C8C  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $8C90  8E F7 A6                   PUSH_imm2              $A6F7 (msg_as_thanks_for_their_cooperation)
  $8C93  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $8C97  D6 D4 8C                   JUMP_abs               $8CD4
 >$8C9A  60                         PUSH_qimm   ; inline operand = 0
  $8C9B  A4 02 7E                   LOADL_abs              $7E02 (conquest_attacker)
  $8C9E  B0                         DEREF
  $8C9F  B3                         PUSHL
  $8CA0  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8CA4  B3                         PUSHL
  $8CA5  8E 17 A7                   PUSH_imm2              $A717 (msg_gave)
  $8CA8  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8CAC  60                         PUSH_qimm   ; inline operand = 0
  $8CAD  08                         LOADL_quick   ; inline operand = 8
  $8CAE  B0                         DEREF
  $8CAF  B3                         PUSHL
  $8CB0  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8CB4  B3                         PUSHL
  $8CB5  38                         PUSH_quick   ; inline operand = 8
  $8CB6  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $8CBA  D8 C3 8C                   JUMPF_abs              $8CC3
  $8CBD  8A 20 A7                   LOADL_imm2             $A720
  $8CC0  D6 C6 8C                   JUMP_abs               $8CC6
 >$8CC3  8A 24 A7                   LOADL_imm2             $A724
 >$8CC6  B3                         PUSHL
  $8CC7  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8CCB  3A                         PUSH_quick   ; inline operand = 10
  $8CCC  3B                         PUSH_quick   ; inline operand = 11
  $8CCD  8E 28 A7                   PUSH_imm2              $A728 (msg_gold_and_rice_as_thanks)
  $8CD0  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
 >$8CD4  8D 14                      BYTE_PUSH_imm1         +20
  $8CD6  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
 >$8CDA  CF                         RETURN

; ============================================================
; sub $8CDB   (frame_off=+0, body @ $8CE0)
; ============================================================
  $8CE0  8E 8B 00                   PUSH_imm2              $008B
  $8CE3  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8CE6  8F 10                      BYTE_ADD_imm1          +16
  $8CE8  B4                         POPR
  $8CE9  B3                         PUSHL
  $8CEA  D3                         BYTE_DEREF
  $8CEB  DA                         AND
  $8CEC  D4                         BYTE_POPSTORE
  $8CED  8E C7 00                   PUSH_imm2              $00C7
  $8CF0  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8CF3  8F 11                      BYTE_ADD_imm1          +17
  $8CF5  B4                         POPR
  $8CF6  B3                         PUSHL
  $8CF7  D3                         BYTE_DEREF
  $8CF8  DA                         AND
  $8CF9  D4                         BYTE_POPSTORE
  $8CFA  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8CFD  8F 12                      BYTE_ADD_imm1          +18
  $8CFF  B3                         PUSHL
  $8D00  8A FF 00                   LOADL_imm2             $00FF
  $8D03  D4                         BYTE_POPSTORE
  $8D04  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D07  8F 13                      BYTE_ADD_imm1          +19
  $8D09  B3                         PUSHL
  $8D0A  8A FF 00                   LOADL_imm2             $00FF
  $8D0D  D4                         BYTE_POPSTORE
  $8D0E  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D11  78                         ADD_qimm   ; inline operand = 8
  $8D12  B3                         PUSHL
  $8D13  A4 1B 7C                   LOADL_abs              $7C1B
  $8D16  A6 19 7C                   LOADR_abs              $7C19 (battle_troop_counts)
  $8D19  BB                         ADD
  $8D1A  B1                         POPSTORE
  $8D1B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D1E  78                         ADD_qimm   ; inline operand = 8
  $8D1F  B0                         DEREF
  $8D20  8C 30 75                   LOADR_imm2             $7530
  $8D23  C8                         UCMPGT
  $8D24  D8 30 8D                   JUMPF_abs              $8D30
  $8D27  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D2A  78                         ADD_qimm   ; inline operand = 8
  $8D2B  B3                         PUSHL
  $8D2C  8A 30 75                   LOADL_imm2             $7530
  $8D2F  B1                         POPSTORE
 >$8D30  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D33  7A                         ADD_qimm   ; inline operand = 10
  $8D34  B3                         PUSHL
  $8D35  B7 10                      LONG                   $10
  $8D37  21                         STORE_quick   ; inline operand = 1
  $8D38  7C                         ADD_qimm   ; inline operand = 12
  $8D39  B7 11                      LONG                   $11
  $8D3B  1D                         LOADR_quick   ; inline operand = 13
  $8D3C  7C                         ADD_qimm   ; inline operand = 12
  $8D3D  B7 03                      LONG                   $03
  $8D3F  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $8D45  B7 02                      LONG                   $02
  $8D47  B7 27                      LONG                   $27
  $8D49  B1                         POPSTORE
  $8D4A  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D4D  7A                         ADD_qimm   ; inline operand = 10
  $8D4E  B0                         DEREF
  $8D4F  8C 30 75                   LOADR_imm2             $7530
  $8D52  C8                         UCMPGT
  $8D53  D8 5F 8D                   JUMPF_abs              $8D5F
  $8D56  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $8D59  7A                         ADD_qimm   ; inline operand = 10
  $8D5A  B3                         PUSHL
  $8D5B  8A 30 75                   LOADL_imm2             $7530
  $8D5E  B1                         POPSTORE
 >$8D5F  CF                         RETURN

; ============================================================
; sub $8D60   (frame_off=-8, body @ $8D65)
; ============================================================
  $8D65  40                         LOADL_qimm   ; inline operand = 0
  $8D66  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8D69  8A FE 7B                   LOADL_imm2             $7BFE
  $8D6C  2B                         STORE_quick   ; inline operand = 11
  $8D6D  40                         LOADL_qimm   ; inline operand = 0
  $8D6E  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8D71  D6 C2 8D                   JUMP_abs               $8DC2
 >$8D74  0B                         LOADL_quick   ; inline operand = 11
  $8D75  72                         ADD_qimm   ; inline operand = 2
  $8D76  B0                         DEREF
  $8D77  29                         STORE_quick   ; inline operand = 9
  $8D78  D8 B4 8D                   JUMPF_abs              $8DB4
  $8D7B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D7E  D2                         LSHIFT1
  $8D7F  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $8D82  BB                         ADD
  $8D83  B0                         DEREF
  $8D84  D8 B4 8D                   JUMPF_abs              $8DB4
  $8D87  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $8D8A  79                         ADD_qimm   ; inline operand = 9
  $8D8B  1B                         LOADR_quick   ; inline operand = 11
  $8D8C  C0                         CMPEQ
  $8D8D  D8 A2 8D                   JUMPF_abs              $8DA2
  $8D90  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D93  D2                         LSHIFT1
  $8D94  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $8D97  BB                         ADD
  $8D98  B0                         DEREF
  $8D99  B3                         PUSHL
  $8D9A  3B                         PUSH_quick   ; inline operand = 11
  $8D9B  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $8D9F  D6 B4 8D                   JUMP_abs               $8DB4
 >$8DA2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8DA5  D2                         LSHIFT1
  $8DA6  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $8DA9  BB                         ADD
  $8DAA  B0                         DEREF
  $8DAB  B3                         PUSHL
  $8DAC  3B                         PUSH_quick   ; inline operand = 11
  $8DAD  E9 36 80 04                CALL_abs_imm1          $8036 (merge_officer_list) {bytecode}, $04
  $8DB1  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$8DB4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8DB7  D0                         INC
  $8DB8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8DBB  D1                         DEC
  $8DBC  89 12                      BYTE_LOADL_imm1        +18
  $8DBE  CD                         SWAP
  $8DBF  0B                         LOADL_quick   ; inline operand = 11
  $8DC0  BB                         ADD
  $8DC1  2B                         STORE_quick   ; inline operand = 11
 >$8DC2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8DC5  52                         LOADR_qimm   ; inline operand = 2
  $8DC6  C6                         UCMPLT
  $8DC7  D7 74 8D                   JUMPT_abs              $8D74
  $8DCA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8DCD  CF                         RETURN

; ============================================================
; sub $8DCE   (frame_off=-2, body @ $8DD3)
; ============================================================
  $8DD3  0C                         LOADL_quick   ; inline operand = 12
  $8DD4  8F 12                      BYTE_ADD_imm1          +18
  $8DD6  D3                         BYTE_DEREF
  $8DD7  54                         LOADR_qimm   ; inline operand = 4
  $8DD8  BE                         URSHIFT
  $8DD9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8DDC  0C                         LOADL_quick   ; inline operand = 12
  $8DDD  8F 12                      BYTE_ADD_imm1          +18
  $8DDF  D3                         BYTE_DEREF
  $8DE0  5F                         LOADR_qimm   ; inline operand = 15
  $8DE1  DA                         AND
  $8DE2  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8DE5  8D 20                      BYTE_PUSH_imm1         +32
  $8DE7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8DEA  B3                         PUSHL
  $8DEB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8DEE  5D                         LOADR_qimm   ; inline operand = 13
  $8DEF  B5                         MULT
  $8DF0  B4                         POPR
  $8DF1  BB                         ADD
  $8DF2  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $8DF5  BB                         ADD
  $8DF6  B4                         POPR
  $8DF7  B3                         PUSHL
  $8DF8  D3                         BYTE_DEREF
  $8DF9  DA                         AND
  $8DFA  D4                         BYTE_POPSTORE
  $8DFB  0C                         LOADL_quick   ; inline operand = 12
  $8DFC  8F 12                      BYTE_ADD_imm1          +18
  $8DFE  B3                         PUSHL
  $8DFF  8A FF 00                   LOADL_imm2             $00FF
  $8E02  D4                         BYTE_POPSTORE
  $8E03  0C                         LOADL_quick   ; inline operand = 12
  $8E04  8F 11                      BYTE_ADD_imm1          +17
  $8E06  B3                         PUSHL
  $8E07  40                         LOADL_qimm   ; inline operand = 0
  $8E08  D4                         BYTE_POPSTORE
  $8E09  CF                         RETURN

; ============================================================
; sub $8E0A   (frame_off=-83, body @ $8E0F)
; ============================================================
  $8E0F  8D 4E                      BYTE_PUSH_imm1         +78
  $8E11  DE B2 FF                   LEAL_far               $FFB2
  $8E14  B3                         PUSHL
  $8E15  8E 63 78                   PUSH_imm2              $7863 (aftermath_grid)
  $8E18  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $8E1C  8A 63 78                   LOADL_imm2             $7863 (aftermath_grid)
  $8E1F  85 B0                      STORE_near             $B0
  $8E21  40                         LOADL_qimm   ; inline operand = 0
  $8E22  D6 93 8E                   JUMP_abs               $8E93
 >$8E25  40                         LOADL_qimm   ; inline operand = 0
  $8E26  A2 AE FF                   BYTE_STORE_far         $FFAE
  $8E29  D6 87 8E                   JUMP_abs               $8E87
 >$8E2C  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $8E2F  D7 41 8E                   JUMPT_abs              $8E41
  $8E32  DE B2 FF                   LEAL_far               $FFB2
  $8E35  B3                         PUSHL
  $8E36  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $8E39  B4                         POPR
  $8E3A  BB                         ADD
  $8E3B  D3                         BYTE_DEREF
  $8E3C  54                         LOADR_qimm   ; inline operand = 4
  $8E3D  BE                         URSHIFT
  $8E3E  D6 4D 8E                   JUMP_abs               $8E4D
 >$8E41  DE B2 FF                   LEAL_far               $FFB2
  $8E44  B3                         PUSHL
  $8E45  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $8E48  B4                         POPR
  $8E49  BB                         ADD
  $8E4A  D3                         BYTE_DEREF
  $8E4B  5F                         LOADR_qimm   ; inline operand = 15
  $8E4C  DA                         AND
 >$8E4D  A2 AD FF                   BYTE_STORE_far         $FFAD
  $8E50  A0 AD FF                   BYTE_LOADL_far         $FFAD
  $8E53  57                         LOADR_qimm   ; inline operand = 7
  $8E54  DA                         AND
  $8E55  D5 FF FF 04 00 B2 8E 64 8E A0 8E A6 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 1=>$8E64 2=>$8EA0 3=>$8EA6 4=>$8EAC default=>$8EB2
 >$8E64  87 B0                      PUSH_near              $B0
  $8E66  41                         LOADL_qimm   ; inline operand = 1
 >$8E67  D4                         BYTE_POPSTORE
  $8E68  A0 AD FF                   BYTE_LOADL_far         $FFAD
  $8E6B  58                         LOADR_qimm   ; inline operand = 8
  $8E6C  DA                         AND
  $8E6D  D8 79 8E                   JUMPF_abs              $8E79
  $8E70  8D 20                      BYTE_PUSH_imm1         +32
  $8E72  81 B0                      LOADL_near             $B0
  $8E74  B4                         POPR
  $8E75  B3                         PUSHL
  $8E76  D3                         BYTE_DEREF
  $8E77  DB                         OR
  $8E78  D4                         BYTE_POPSTORE
 >$8E79  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $8E7C  D0                         INC
  $8E7D  A2 AE FF                   BYTE_STORE_far         $FFAE
  $8E80  D1                         DEC
  $8E81  81 B0                      LOADL_near             $B0
  $8E83  D0                         INC
  $8E84  85 B0                      STORE_near             $B0
  $8E86  D1                         DEC
 >$8E87  A0 AE FF                   BYTE_LOADL_far         $FFAE
  $8E8A  52                         LOADR_qimm   ; inline operand = 2
  $8E8B  C6                         UCMPLT
  $8E8C  D7 2C 8E                   JUMPT_abs              $8E2C
  $8E8F  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $8E92  D0                         INC
 >$8E93  A2 AF FF                   BYTE_STORE_far         $FFAF
  $8E96  A0 AF FF                   BYTE_LOADL_far         $FFAF
  $8E99  8B 4E                      BYTE_LOADR_imm1        +78
  $8E9B  C6                         UCMPLT
  $8E9C  D7 25 8E                   JUMPT_abs              $8E25
  $8E9F  CF                         RETURN
 >$8EA0  87 B0                      PUSH_near              $B0
  $8EA2  42                         LOADL_qimm   ; inline operand = 2
  $8EA3  D6 67 8E                   JUMP_abs               $8E67
 >$8EA6  87 B0                      PUSH_near              $B0
  $8EA8  44                         LOADL_qimm   ; inline operand = 4
  $8EA9  D6 67 8E                   JUMP_abs               $8E67
 >$8EAC  87 B0                      PUSH_near              $B0
  $8EAE  48                         LOADL_qimm   ; inline operand = 8
  $8EAF  D6 67 8E                   JUMP_abs               $8E67
 >$8EB2  87 B0                      PUSH_near              $B0
  $8EB4  40                         LOADL_qimm   ; inline operand = 0
  $8EB5  D6 67 8E                   JUMP_abs               $8E67

; ============================================================
; sub $8EB8   (frame_off=-3, body @ $8EBD)
; ============================================================
  $8EBD  62                         PUSH_qimm   ; inline operand = 2
  $8EBE  64                         PUSH_qimm   ; inline operand = 4
  $8EBF  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $8EC3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8EC6  60                         PUSH_qimm   ; inline operand = 0
  $8EC7  62                         PUSH_qimm   ; inline operand = 2
  $8EC8  63                         PUSH_qimm   ; inline operand = 3
  $8EC9  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8ECD  0C                         LOADL_quick   ; inline operand = 12
  $8ECE  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8ED1  BC                         SUB
  $8ED2  8B 19                      BYTE_LOADR_imm1        +25
  $8ED4  B8                         UDIV
  $8ED5  8C B9 00                   LOADR_imm2             $00B9
  $8ED8  B5                         MULT
  $8ED9  8C 04 A0                   LOADR_imm2             $A004
  $8EDC  BB                         ADD
  $8EDD  2B                         STORE_quick   ; inline operand = 11
  $8EDE  8D 24                      BYTE_PUSH_imm1         +36
  $8EE0  8E 4A 7E                   PUSH_imm2              $7E4A
  $8EE3  3B                         PUSH_quick   ; inline operand = 11
  $8EE4  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $8EE8  8D 47                      BYTE_PUSH_imm1         +71
  $8EEA  8E 6E 7E                   PUSH_imm2              $7E6E
  $8EED  0B                         LOADL_quick   ; inline operand = 11
  $8EEE  8F 24                      BYTE_ADD_imm1          +36
  $8EF0  B3                         PUSHL
  $8EF1  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $8EF5  8D 4E                      BYTE_PUSH_imm1         +78
  $8EF7  8E 63 78                   PUSH_imm2              $7863 (aftermath_grid)
  $8EFA  0B                         LOADL_quick   ; inline operand = 11
  $8EFB  8F 6B                      BYTE_ADD_imm1          +107
  $8EFD  B3                         PUSHL
  $8EFE  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $8F02  AC 0A 8E                   CALL_abs               $8E0A (build_aftermath_grid) {bytecode}
  $8F05  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F08  B3                         PUSHL
  $8F09  62                         PUSH_qimm   ; inline operand = 2
  $8F0A  63                         PUSH_qimm   ; inline operand = 3
  $8F0B  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8F0F  CF                         RETURN

; ============================================================
; sub $8F10   (frame_off=+0, body @ $8F15)
; ============================================================
  $8F15  A0 0B 00                   BYTE_LOADL_far         $000B
  $8F18  B3                         PUSHL
  $8F19  A0 0D 00                   BYTE_LOADL_far         $000D
  $8F1C  5D                         LOADR_qimm   ; inline operand = 13
  $8F1D  B5                         MULT
  $8F1E  B4                         POPR
  $8F1F  BB                         ADD
  $8F20  8C 63 78                   LOADR_imm2             $7863 (aftermath_grid)
  $8F23  BB                         ADD
  $8F24  CF                         RETURN

; ============================================================
; sub $8F25   (frame_off=-8, body @ $8F2A)
; ============================================================
  $8F2A  40                         LOADL_qimm   ; inline operand = 0
  $8F2B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8F2E  8A 63 78                   LOADL_imm2             $7863 (aftermath_grid)
  $8F31  29                         STORE_quick   ; inline operand = 9
  $8F32  40                         LOADL_qimm   ; inline operand = 0
  $8F33  D6 A4 8F                   JUMP_abs               $8FA4
 >$8F36  40                         LOADL_qimm   ; inline operand = 0
  $8F37  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8F3A  D6 98 8F                   JUMP_abs               $8F98
 >$8F3D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8F40  B3                         PUSHL
  $8F41  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F44  B3                         PUSHL
  $8F45  E9 10 8F 04                CALL_abs_imm1          $8F10 (aftermath_cell_addr) {bytecode}, $04
  $8F49  28                         STORE_quick   ; inline operand = 8
  $8F4A  D3                         BYTE_DEREF
  $8F4B  5F                         LOADR_qimm   ; inline operand = 15
  $8F4C  DA                         AND
  $8F4D  D5 FF FF 08 00 CA 8F 64 8F BE 8F CA ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 1=>$8F64 2=>$8FBE 3=>$8FCA 4=>$8FC2 5=>$8FCA 6=>$8FCA 7=>$8FCA 8=>$8FC6 default=>$8FCA
 >$8F64  41                         LOADL_qimm   ; inline operand = 1
 >$8F65  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8F68  08                         LOADL_quick   ; inline operand = 8
  $8F69  D3                         BYTE_DEREF
  $8F6A  8B 20                      BYTE_LOADR_imm1        +32
  $8F6C  DA                         AND
  $8F6D  D8 79 8F                   JUMPF_abs              $8F79
  $8F70  48                         LOADL_qimm   ; inline operand = 8
  $8F71  CD                         SWAP
  $8F72  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F75  DB                         OR
  $8F76  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8F79  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8F7C  51                         LOADR_qimm   ; inline operand = 1
  $8F7D  DA                         AND
  $8F7E  D7 B0 8F                   JUMPT_abs              $8FB0
  $8F81  39                         PUSH_quick   ; inline operand = 9
  $8F82  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F85  54                         LOADR_qimm   ; inline operand = 4
  $8F86  BD                         LSHIFT
 >$8F87  D4                         BYTE_POPSTORE
  $8F88  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F8B  D0                         INC
  $8F8C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8F8F  D1                         DEC
  $8F90  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8F93  D0                         INC
  $8F94  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8F97  D1                         DEC
 >$8F98  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F9B  5D                         LOADR_qimm   ; inline operand = 13
  $8F9C  C6                         UCMPLT
  $8F9D  D7 3D 8F                   JUMPT_abs              $8F3D
  $8FA0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8FA3  D0                         INC
 >$8FA4  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8FA7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8FAA  5C                         LOADR_qimm   ; inline operand = 12
  $8FAB  C6                         UCMPLT
  $8FAC  D7 36 8F                   JUMPT_abs              $8F36
  $8FAF  CF                         RETURN
 >$8FB0  A3 FF FF                   BYTE_PUSH_far          $FFFF
  $8FB3  09                         LOADL_quick   ; inline operand = 9
  $8FB4  D0                         INC
  $8FB5  29                         STORE_quick   ; inline operand = 9
  $8FB6  D1                         DEC
  $8FB7  B4                         POPR
  $8FB8  B3                         PUSHL
  $8FB9  D3                         BYTE_DEREF
  $8FBA  DB                         OR
  $8FBB  D6 87 8F                   JUMP_abs               $8F87
 >$8FBE  42                         LOADL_qimm   ; inline operand = 2
  $8FBF  D6 65 8F                   JUMP_abs               $8F65
 >$8FC2  43                         LOADL_qimm   ; inline operand = 3
  $8FC3  D6 65 8F                   JUMP_abs               $8F65
 >$8FC6  44                         LOADL_qimm   ; inline operand = 4
  $8FC7  D6 65 8F                   JUMP_abs               $8F65
 >$8FCA  40                         LOADL_qimm   ; inline operand = 0
  $8FCB  D6 65 8F                   JUMP_abs               $8F65

; ============================================================
; sub $8FCE   (frame_off=-3, body @ $8FD3)
; ============================================================
  $8FD3  AC 25 8F                   CALL_abs               $8F25 (build_aftermath_passability) {bytecode}
  $8FD6  62                         PUSH_qimm   ; inline operand = 2
  $8FD7  64                         PUSH_qimm   ; inline operand = 4
  $8FD8  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $8FDC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8FDF  60                         PUSH_qimm   ; inline operand = 0
  $8FE0  62                         PUSH_qimm   ; inline operand = 2
  $8FE1  63                         PUSH_qimm   ; inline operand = 3
  $8FE2  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8FE6  0C                         LOADL_quick   ; inline operand = 12
  $8FE7  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8FEA  BC                         SUB
  $8FEB  8B 19                      BYTE_LOADR_imm1        +25
  $8FED  B8                         UDIV
  $8FEE  8C B9 00                   LOADR_imm2             $00B9
  $8FF1  B5                         MULT
  $8FF2  8C 04 A0                   LOADR_imm2             $A004
  $8FF5  BB                         ADD
  $8FF6  85 FD                      STORE_near             $FD
  $8FF8  8D 24                      BYTE_PUSH_imm1         +36
  $8FFA  87 FD                      PUSH_near              $FD
  $8FFC  8E 4A 7E                   PUSH_imm2              $7E4A
  $8FFF  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $9003  8D 47                      BYTE_PUSH_imm1         +71
  $9005  81 FD                      LOADL_near             $FD
  $9007  8F 24                      BYTE_ADD_imm1          +36
  $9009  B3                         PUSHL
  $900A  8E 6E 7E                   PUSH_imm2              $7E6E
  $900D  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $9011  8D 4E                      BYTE_PUSH_imm1         +78
  $9013  81 FD                      LOADL_near             $FD
  $9015  8F 6B                      BYTE_ADD_imm1          +107
  $9017  B3                         PUSHL
  $9018  8E 63 78                   PUSH_imm2              $7863 (aftermath_grid)
  $901B  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $901F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9022  B3                         PUSHL
  $9023  62                         PUSH_qimm   ; inline operand = 2
  $9024  63                         PUSH_qimm   ; inline operand = 3
  $9025  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $9029  CF                         RETURN

; ============================================================
; sub $902A   (frame_off=-9, body @ $902F)
; ============================================================
  $902F  40                         LOADL_qimm   ; inline operand = 0
  $9030  D6 5D 90                   JUMP_abs               $905D
 >$9033  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $9036  59                         LOADR_qimm   ; inline operand = 9
  $9037  B5                         MULT
  $9038  8C 50 7E                   LOADR_imm2             $7E50
  $903B  BB                         ADD
  $903C  D6 53 90                   JUMP_abs               $9053
 >$903F  3A                         PUSH_quick   ; inline operand = 10
  $9040  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9044  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $9047  C0                         CMPEQ
  $9048  D8 52 90                   JUMPF_abs              $9052
  $904B  0A                         LOADL_quick   ; inline operand = 10
  $904C  77                         ADD_qimm   ; inline operand = 7
  $904D  B3                         PUSHL
  $904E  8A FF 00                   LOADL_imm2             $00FF
  $9051  D4                         BYTE_POPSTORE
 >$9052  0A                         LOADL_quick   ; inline operand = 10
 >$9053  B0                         DEREF
  $9054  2A                         STORE_quick   ; inline operand = 10
  $9055  0A                         LOADL_quick   ; inline operand = 10
  $9056  D7 3F 90                   JUMPT_abs              $903F
  $9059  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $905C  D0                         INC
 >$905D  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $9060  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $9063  54                         LOADR_qimm   ; inline operand = 4
  $9064  C6                         UCMPLT
  $9065  D7 33 90                   JUMPT_abs              $9033
  $9068  A0 0B 00                   BYTE_LOADL_far         $000B
  $906B  D2                         LSHIFT1
  $906C  D0                         INC
  $906D  59                         LOADR_qimm   ; inline operand = 9
  $906E  B5                         MULT
  $906F  8C 4E 7E                   LOADR_imm2             $7E4E
  $9072  BB                         ADD
  $9073  B0                         DEREF
  $9074  D6 8D 90                   JUMP_abs               $908D
 >$9077  0A                         LOADL_quick   ; inline operand = 10
  $9078  B0                         DEREF
  $9079  2B                         STORE_quick   ; inline operand = 11
  $907A  3A                         PUSH_quick   ; inline operand = 10
  $907B  E9 CE 8D 02                CALL_abs_imm1          $8DCE (clear_unit_aftermath_cell) {bytecode}, $02
  $907F  3A                         PUSH_quick   ; inline operand = 10
  $9080  3D                         PUSH_quick   ; inline operand = 13
  $9081  8E 84 A7                   PUSH_imm2              $A784
  $9084  8E E0 00                   PUSH_imm2              $00E0
  $9087  62                         PUSH_qimm   ; inline operand = 2
  $9088  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $908C  0B                         LOADL_quick   ; inline operand = 11
 >$908D  2A                         STORE_quick   ; inline operand = 10
  $908E  0A                         LOADL_quick   ; inline operand = 10
  $908F  D7 77 90                   JUMPT_abs              $9077
  $9092  A0 0B 00                   BYTE_LOADL_far         $000B
  $9095  D2                         LSHIFT1
  $9096  8C 7C 7E                   LOADR_imm2             $7E7C
  $9099  BB                         ADD
  $909A  B0                         DEREF
  $909B  D6 AF 90                   JUMP_abs               $90AF
 >$909E  0A                         LOADL_quick   ; inline operand = 10
  $909F  B0                         DEREF
  $90A0  2B                         STORE_quick   ; inline operand = 11
  $90A1  3A                         PUSH_quick   ; inline operand = 10
  $90A2  3D                         PUSH_quick   ; inline operand = 13
  $90A3  8E 84 A7                   PUSH_imm2              $A784
  $90A6  8E E0 00                   PUSH_imm2              $00E0
  $90A9  62                         PUSH_qimm   ; inline operand = 2
  $90AA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $90AE  0B                         LOADL_quick   ; inline operand = 11
 >$90AF  2A                         STORE_quick   ; inline operand = 10
  $90B0  0A                         LOADL_quick   ; inline operand = 10
  $90B1  D7 9E 90                   JUMPT_abs              $909E
  $90B4  A0 0B 00                   BYTE_LOADL_far         $000B
  $90B7  D2                         LSHIFT1
  $90B8  D0                         INC
  $90B9  59                         LOADR_qimm   ; inline operand = 9
  $90BA  B5                         MULT
  $90BB  8C 4A 7E                   LOADR_imm2             $7E4A
  $90BE  BB                         ADD
  $90BF  B3                         PUSHL
  $90C0  40                         LOADL_qimm   ; inline operand = 0
  $90C1  B1                         POPSTORE
  $90C2  A0 0B 00                   BYTE_LOADL_far         $000B
  $90C5  D2                         LSHIFT1
  $90C6  D0                         INC
  $90C7  59                         LOADR_qimm   ; inline operand = 9
  $90C8  B5                         MULT
  $90C9  8C 4C 7E                   LOADR_imm2             $7E4C
  $90CC  BB                         ADD
  $90CD  B3                         PUSHL
  $90CE  40                         LOADL_qimm   ; inline operand = 0
  $90CF  B1                         POPSTORE
  $90D0  A0 0B 00                   BYTE_LOADL_far         $000B
  $90D3  D2                         LSHIFT1
  $90D4  D0                         INC
  $90D5  59                         LOADR_qimm   ; inline operand = 9
  $90D6  B5                         MULT
  $90D7  8C 4E 7E                   LOADR_imm2             $7E4E
  $90DA  BB                         ADD
  $90DB  B3                         PUSHL
  $90DC  40                         LOADL_qimm   ; inline operand = 0
  $90DD  B1                         POPSTORE
  $90DE  A0 0B 00                   BYTE_LOADL_far         $000B
  $90E1  D2                         LSHIFT1
  $90E2  8C 7C 7E                   LOADR_imm2             $7E7C
  $90E5  BB                         ADD
  $90E6  B3                         PUSHL
  $90E7  40                         LOADL_qimm   ; inline operand = 0
  $90E8  B1                         POPSTORE
  $90E9  A0 0B 00                   BYTE_LOADL_far         $000B
  $90EC  D8 19 91                   JUMPF_abs              $9119
  $90EF  A5 B4 7E                   BYTE_LOADL_abs         $7EB4
  $90F2  58                         LOADR_qimm   ; inline operand = 8
  $90F3  DA                         AND
  $90F4  D8 13 91                   JUMPF_abs              $9113
  $90F7  8A 4A 7E                   LOADL_imm2             $7E4A
  $90FA  28                         STORE_quick   ; inline operand = 8
  $90FB  8A F7 00                   LOADL_imm2             $00F7
  $90FE  D6 08 91                   JUMP_abs               $9108
 >$9101  8A 5C 7E                   LOADL_imm2             $7E5C
  $9104  28                         STORE_quick   ; inline operand = 8
  $9105  8A FD 00                   LOADL_imm2             $00FD
 >$9108  CD                         SWAP
  $9109  A5 B4 7E                   BYTE_LOADL_abs         $7EB4
  $910C  DA                         AND
  $910D  A9 B4 7E                   BYTE_STORE_abs         $7EB4
  $9110  D6 25 91                   JUMP_abs               $9125
 >$9113  8A 5C 7E                   LOADL_imm2             $7E5C
  $9116  D6 24 91                   JUMP_abs               $9124
 >$9119  A5 B4 7E                   BYTE_LOADL_abs         $7EB4
  $911C  52                         LOADR_qimm   ; inline operand = 2
  $911D  DA                         AND
  $911E  D7 01 91                   JUMPT_abs              $9101
  $9121  8A 4A 7E                   LOADL_imm2             $7E4A
 >$9124  28                         STORE_quick   ; inline operand = 8
 >$9125  A0 0B 00                   BYTE_LOADL_far         $000B
  $9128  D2                         LSHIFT1
  $9129  D0                         INC
  $912A  59                         LOADR_qimm   ; inline operand = 9
  $912B  B5                         MULT
  $912C  8C 50 7E                   LOADR_imm2             $7E50
  $912F  BB                         ADD
  $9130  B0                         DEREF
  $9131  2A                         STORE_quick   ; inline operand = 10
  $9132  D8 62 91                   JUMPF_abs              $9162
  $9135  08                         LOADL_quick   ; inline operand = 8
  $9136  76                         ADD_qimm   ; inline operand = 6
  $9137  B0                         DEREF
  $9138  D7 41 91                   JUMPT_abs              $9141
  $913B  08                         LOADL_quick   ; inline operand = 8
  $913C  76                         ADD_qimm   ; inline operand = 6
  $913D  B3                         PUSHL
  $913E  D6 52 91                   JUMP_abs               $9152
 >$9141  08                         LOADL_quick   ; inline operand = 8
  $9142  76                         ADD_qimm   ; inline operand = 6
  $9143  B0                         DEREF
  $9144  B3                         PUSHL
  $9145  8E 89 BA                   PUSH_imm2              $BA89
  $9148  8E E0 00                   PUSH_imm2              $00E0
  $914B  62                         PUSH_qimm   ; inline operand = 2
  $914C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9150  29                         STORE_quick   ; inline operand = 9
  $9151  39                         PUSH_quick   ; inline operand = 9
 >$9152  0A                         LOADL_quick   ; inline operand = 10
  $9153  B1                         POPSTORE
  $9154  A0 0B 00                   BYTE_LOADL_far         $000B
  $9157  D2                         LSHIFT1
  $9158  D0                         INC
  $9159  59                         LOADR_qimm   ; inline operand = 9
  $915A  B5                         MULT
  $915B  8C 50 7E                   LOADR_imm2             $7E50
  $915E  BB                         ADD
  $915F  B3                         PUSHL
  $9160  40                         LOADL_qimm   ; inline operand = 0
  $9161  B1                         POPSTORE
 >$9162  CF                         RETURN

; ============================================================
; sub $9163   (frame_off=-8, body @ $9168)
; ============================================================
  $9168  40                         LOADL_qimm   ; inline operand = 0
  $9169  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $916C  40                         LOADL_qimm   ; inline operand = 0
  $916D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9170  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $9173  85 FD                      STORE_near             $FD
  $9175  D6 F5 91                   JUMP_abs               $91F5
 >$9178  87 FD                      PUSH_near              $FD
  $917A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $917E  D7 85 91                   JUMPT_abs              $9185
  $9181  41                         LOADL_qimm   ; inline operand = 1
  $9182  D6 86 91                   JUMP_abs               $9186
 >$9185  40                         LOADL_qimm   ; inline operand = 0
 >$9186  D7 E5 91                   JUMPT_abs              $91E5
  $9189  87 FD                      PUSH_near              $FD
  $918B  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $918F  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $9192  C1                         CMPNE
  $9193  D8 E5 91                   JUMPF_abs              $91E5
  $9196  81 FD                      LOADL_near             $FD
  $9198  7F                         ADD_qimm   ; inline operand = 15
  $9199  D3                         BYTE_DEREF
  $919A  8C FF 00                   LOADR_imm2             $00FF
  $919D  C1                         CMPNE
  $919E  D8 A5 91                   JUMPF_abs              $91A5
  $91A1  41                         LOADL_qimm   ; inline operand = 1
  $91A2  D6 A6 91                   JUMP_abs               $91A6
 >$91A5  40                         LOADL_qimm   ; inline operand = 0
 >$91A6  D8 E5 91                   JUMPF_abs              $91E5
  $91A9  87 FD                      PUSH_near              $FD
  $91AB  E9 B8 8E 02                CALL_abs_imm1          $8EB8 (load_province_aftermath) {bytecode}, $02
  $91AF  A4 65 7E                   LOADL_abs              $7E65
  $91B2  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $91B5  C0                         CMPEQ
  $91B6  D8 C4 91                   JUMPF_abs              $91C4
  $91B9  87 FD                      PUSH_near              $FD
  $91BB  61                         PUSH_qimm   ; inline operand = 1
  $91BC  E9 2A 90 04                CALL_abs_imm1          $902A (clear_eliminated_ruler) {bytecode}, $04
  $91C0  41                         LOADL_qimm   ; inline operand = 1
  $91C1  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$91C4  A4 53 7E                   LOADL_abs              $7E53
  $91C7  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $91CA  C0                         CMPEQ
  $91CB  D8 D9 91                   JUMPF_abs              $91D9
  $91CE  87 FD                      PUSH_near              $FD
  $91D0  60                         PUSH_qimm   ; inline operand = 0
  $91D1  E9 2A 90 04                CALL_abs_imm1          $902A (clear_eliminated_ruler) {bytecode}, $04
  $91D5  41                         LOADL_qimm   ; inline operand = 1
  $91D6  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$91D9  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $91DC  D8 E5 91                   JUMPF_abs              $91E5
  $91DF  87 FD                      PUSH_near              $FD
  $91E1  E9 CE 8F 02                CALL_abs_imm1          $8FCE (save_province_aftermath) {bytecode}, $02
 >$91E5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $91E8  D0                         INC
  $91E9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $91EC  D1                         DEC
  $91ED  81 FD                      LOADL_near             $FD
  $91EF  8F 19                      BYTE_ADD_imm1          +25
  $91F1  85 FD                      STORE_near             $FD
  $91F3  8F E7                      BYTE_ADD_imm1          -25
 >$91F5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $91F8  8B 29                      BYTE_LOADR_imm1        +41
  $91FA  C6                         UCMPLT
  $91FB  D7 78 91                   JUMPT_abs              $9178
  $91FE  CF                         RETURN

; ============================================================
; sub $91FF   (frame_off=-7, body @ $9204)
; ============================================================
  $9204  40                         LOADL_qimm   ; inline operand = 0
  $9205  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9208  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $920B  85 FD                      STORE_near             $FD
  $920D  D6 69 92                   JUMP_abs               $9269
 >$9210  87 FD                      PUSH_near              $FD
  $9212  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9216  D7 1D 92                   JUMPT_abs              $921D
  $9219  41                         LOADL_qimm   ; inline operand = 1
  $921A  D6 1E 92                   JUMP_abs               $921E
 >$921D  40                         LOADL_qimm   ; inline operand = 0
 >$921E  D7 59 92                   JUMPT_abs              $9259
  $9221  87 FD                      PUSH_near              $FD
  $9223  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9227  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $922A  C0                         CMPEQ
  $922B  D8 43 92                   JUMPF_abs              $9243
  $922E  81 FD                      LOADL_near             $FD
  $9230  7F                         ADD_qimm   ; inline operand = 15
  $9231  D3                         BYTE_DEREF
  $9232  8C FF 00                   LOADR_imm2             $00FF
  $9235  C1                         CMPNE
  $9236  D8 3D 92                   JUMPF_abs              $923D
  $9239  41                         LOADL_qimm   ; inline operand = 1
  $923A  D6 3E 92                   JUMP_abs               $923E
 >$923D  40                         LOADL_qimm   ; inline operand = 0
 >$923E  D8 59 92                   JUMPF_abs              $9259
  $9241  41                         LOADL_qimm   ; inline operand = 1
  $9242  CF                         RETURN
 >$9243  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $9246  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9249  BC                         SUB
  $924A  8B 22                      BYTE_LOADR_imm1        +34
  $924C  B8                         UDIV
  $924D  B3                         PUSHL
  $924E  81 FD                      LOADL_near             $FD
  $9250  7F                         ADD_qimm   ; inline operand = 15
  $9251  D3                         BYTE_DEREF
  $9252  B4                         POPR
  $9253  C0                         CMPEQ
  $9254  D8 59 92                   JUMPF_abs              $9259
  $9257  41                         LOADL_qimm   ; inline operand = 1
  $9258  CF                         RETURN
 >$9259  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $925C  D0                         INC
  $925D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9260  D1                         DEC
  $9261  81 FD                      LOADL_near             $FD
  $9263  8F 19                      BYTE_ADD_imm1          +25
  $9265  85 FD                      STORE_near             $FD
  $9267  8F E7                      BYTE_ADD_imm1          -25
 >$9269  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $926C  8B 29                      BYTE_LOADR_imm1        +41
  $926E  C6                         UCMPLT
  $926F  D7 10 92                   JUMPT_abs              $9210
  $9272  40                         LOADL_qimm   ; inline operand = 0
  $9273  CF                         RETURN

; ============================================================
; sub $9274   (frame_off=+0, body @ $9279)
; ============================================================
  $9279  8D 64                      BYTE_PUSH_imm1         +100
  $927B  A0 0F 00                   BYTE_LOADL_far         $000F
  $927E  B3                         PUSHL
  $927F  0D                         LOADL_quick   ; inline operand = 13
  $9280  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9283  BC                         SUB
  $9284  8B 22                      BYTE_LOADR_imm1        +34
  $9286  B8                         UDIV
  $9287  1C                         LOADR_quick   ; inline operand = 12
  $9288  BB                         ADD
  $9289  7E                         ADD_qimm   ; inline operand = 14
  $928A  B3                         PUSHL
  $928B  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $928F  CF                         RETURN

; ============================================================
; sub $9290   (frame_off=-4, body @ $9295)
; ============================================================
  $9295  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $9298  D7 9C 92                   JUMPT_abs              $929C
  $929B  CF                         RETURN
 >$929C  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $929F  D9 03 00 01 00 B0 92 02 00 E5 92 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$92B0 2=>$92E5 3=>$92CB default=>$92CA
 >$92B0  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $92B3  79                         ADD_qimm   ; inline operand = 9
  $92B4  B0                         DEREF
  $92B5  2B                         STORE_quick   ; inline operand = 11
  $92B6  0B                         LOADL_quick   ; inline operand = 11
  $92B7  76                         ADD_qimm   ; inline operand = 6
  $92B8  2A                         STORE_quick   ; inline operand = 10
  $92B9  8D 28                      BYTE_PUSH_imm1         +40
  $92BB  3B                         PUSH_quick   ; inline operand = 11
  $92BC  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
 >$92BF  E9 74 92 06                CALL_abs_imm1          $9274 (set_affinity) {bytecode}, $06
  $92C3  8D 19                      BYTE_PUSH_imm1         +25
  $92C5  3A                         PUSH_quick   ; inline operand = 10
  $92C6  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
 >$92CA  CF                         RETURN
 >$92CB  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $92CE  79                         ADD_qimm   ; inline operand = 9
  $92CF  B0                         DEREF
  $92D0  2B                         STORE_quick   ; inline operand = 11
  $92D1  0B                         LOADL_quick   ; inline operand = 11
  $92D2  76                         ADD_qimm   ; inline operand = 6
  $92D3  2A                         STORE_quick   ; inline operand = 10
  $92D4  8D 28                      BYTE_PUSH_imm1         +40
  $92D6  3B                         PUSH_quick   ; inline operand = 11
  $92D7  AA 02 7E                   PUSH_abs               $7E02 (conquest_attacker)
  $92DA  E9 74 92 06                CALL_abs_imm1          $9274 (set_affinity) {bytecode}, $06
  $92DE  8D 19                      BYTE_PUSH_imm1         +25
  $92E0  3A                         PUSH_quick   ; inline operand = 10
  $92E1  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
 >$92E5  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $92E8  79                         ADD_qimm   ; inline operand = 9
  $92E9  B0                         DEREF
  $92EA  2B                         STORE_quick   ; inline operand = 11
  $92EB  0B                         LOADL_quick   ; inline operand = 11
  $92EC  76                         ADD_qimm   ; inline operand = 6
  $92ED  2A                         STORE_quick   ; inline operand = 10
  $92EE  8D 28                      BYTE_PUSH_imm1         +40
  $92F0  3B                         PUSH_quick   ; inline operand = 11
  $92F1  AA 04 7E                   PUSH_abs               $7E04 (conquest_defender)
  $92F4  D6 BF 92                   JUMP_abs               $92BF

; ============================================================
; sub $92F7   (frame_off=-6, body @ $92FC)
; ============================================================
  $92FC  A4 5D 7C                   LOADL_abs              $7C5D (captured_commander)
  $92FF  29                         STORE_quick   ; inline operand = 9
  $9300  A4 00 7C                   LOADL_abs              $7C00
  $9303  2A                         STORE_quick   ; inline operand = 10
  $9304  09                         LOADL_quick   ; inline operand = 9
  $9305  D7 09 93                   JUMPT_abs              $9309
  $9308  CF                         RETURN
 >$9309  A5 06 7E                   BYTE_LOADL_abs         $7E06 (conquest_side_flag)
  $930C  51                         LOADR_qimm   ; inline operand = 1
  $930D  C0                         CMPEQ
  $930E  D8 42 93                   JUMPF_abs              $9342
  $9311  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $9314  72                         ADD_qimm   ; inline operand = 2
  $9315  B0                         DEREF
  $9316  2B                         STORE_quick   ; inline operand = 11
  $9317  D7 22 93                   JUMPT_abs              $9322
  $931A  39                         PUSH_quick   ; inline operand = 9
  $931B  3A                         PUSH_quick   ; inline operand = 10
  $931C  8E 84 A7                   PUSH_imm2              $A784
  $931F  D6 52 93                   JUMP_abs               $9352
 >$9322  0B                         LOADL_quick   ; inline operand = 11
  $9323  7F                         ADD_qimm   ; inline operand = 15
  $9324  D3                         BYTE_DEREF
  $9325  8C FF 00                   LOADR_imm2             $00FF
  $9328  C1                         CMPNE
  $9329  D8 30 93                   JUMPF_abs              $9330
  $932C  41                         LOADL_qimm   ; inline operand = 1
  $932D  D6 31 93                   JUMP_abs               $9331
 >$9330  40                         LOADL_qimm   ; inline operand = 0
 >$9331  D7 3D 93                   JUMPT_abs              $933D
  $9334  8D 64                      BYTE_PUSH_imm1         +100
  $9336  09                         LOADL_quick   ; inline operand = 9
  $9337  7C                         ADD_qimm   ; inline operand = 12
  $9338  B4                         POPR
  $9339  B3                         PUSHL
  $933A  B0                         DEREF
  $933B  B8                         UDIV
  $933C  B1                         POPSTORE
 >$933D  39                         PUSH_quick   ; inline operand = 9
  $933E  3B                         PUSH_quick   ; inline operand = 11
  $933F  D6 4F 93                   JUMP_abs               $934F
 >$9342  8D 64                      BYTE_PUSH_imm1         +100
  $9344  09                         LOADL_quick   ; inline operand = 9
  $9345  7C                         ADD_qimm   ; inline operand = 12
  $9346  B4                         POPR
  $9347  B3                         PUSHL
  $9348  B0                         DEREF
  $9349  B8                         UDIV
  $934A  B1                         POPSTORE
  $934B  39                         PUSH_quick   ; inline operand = 9
  $934C  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
 >$934F  8E 33 AA                   PUSH_imm2              $AA33
 >$9352  8E E0 00                   PUSH_imm2              $00E0
  $9355  62                         PUSH_qimm   ; inline operand = 2
  $9356  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $935A  CF                         RETURN

; ============================================================
; sub $935B   (frame_off=-5, body @ $9360)
; ============================================================
  $9360  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $9363  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9366  BC                         SUB
  $9367  8B 22                      BYTE_LOADR_imm1        +34
  $9369  B8                         UDIV
  $936A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $936D  61                         PUSH_qimm   ; inline operand = 1
  $936E  8E F6 BA                   PUSH_imm2              $BAF6
  $9371  8E E0 00                   PUSH_imm2              $00E0
  $9374  62                         PUSH_qimm   ; inline operand = 2
  $9375  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9379  8A BF 7B                   LOADL_imm2             $7BBF (ruler_work_list)
  $937C  D6 A2 93                   JUMP_abs               $93A2
 >$937F  81 FB                      LOADL_near             $FB
  $9381  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $9384  C0                         CMPEQ
  $9385  D7 9F 93                   JUMPT_abs              $939F
  $9388  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $938B  B3                         PUSHL
  $938C  81 FB                      LOADL_near             $FB
  $938E  8F 1E                      BYTE_ADD_imm1          +30
  $9390  D3                         BYTE_DEREF
  $9391  B4                         POPR
  $9392  C0                         CMPEQ
  $9393  D8 9F 93                   JUMPF_abs              $939F
  $9396  81 FB                      LOADL_near             $FB
  $9398  8F 1E                      BYTE_ADD_imm1          +30
  $939A  B3                         PUSHL
  $939B  8A FF 00                   LOADL_imm2             $00FF
  $939E  D4                         BYTE_POPSTORE
 >$939F  81 FD                      LOADL_near             $FD
  $93A1  72                         ADD_qimm   ; inline operand = 2
 >$93A2  85 FD                      STORE_near             $FD
  $93A4  81 FD                      LOADL_near             $FD
  $93A6  B0                         DEREF
  $93A7  85 FB                      STORE_near             $FB
  $93A9  D7 7F 93                   JUMPT_abs              $937F
  $93AC  CF                         RETURN

; ============================================================
; sub $93AD   (frame_off=-6, body @ $93B2)
; ============================================================
  $93B2  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $93B5  72                         ADD_qimm   ; inline operand = 2
  $93B6  B0                         DEREF
  $93B7  2A                         STORE_quick   ; inline operand = 10
  $93B8  D7 EA 93                   JUMPT_abs              $93EA
  $93BB  CF                         RETURN
 >$93BC  39                         PUSH_quick   ; inline operand = 9
  $93BD  3B                         PUSH_quick   ; inline operand = 11
  $93BE  8E C1 AA                   PUSH_imm2              $AAC1
  $93C1  8E E0 00                   PUSH_imm2              $00E0
  $93C4  62                         PUSH_qimm   ; inline operand = 2
  $93C5  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $93C9  39                         PUSH_quick   ; inline operand = 9
  $93CA  3B                         PUSH_quick   ; inline operand = 11
  $93CB  8E 84 A7                   PUSH_imm2              $A784
  $93CE  8E E0 00                   PUSH_imm2              $00E0
  $93D1  62                         PUSH_qimm   ; inline operand = 2
  $93D2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$93D6  0B                         LOADL_quick   ; inline operand = 11
  $93D7  72                         ADD_qimm   ; inline operand = 2
  $93D8  B0                         DEREF
  $93D9  29                         STORE_quick   ; inline operand = 9
  $93DA  09                         LOADL_quick   ; inline operand = 9
  $93DB  D7 BC 93                   JUMPT_abs              $93BC
  $93DE  3B                         PUSH_quick   ; inline operand = 11
  $93DF  8E 9D A9                   PUSH_imm2              $A99D
  $93E2  8E E0 00                   PUSH_imm2              $00E0
  $93E5  62                         PUSH_qimm   ; inline operand = 2
  $93E6  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$93EA  0A                         LOADL_quick   ; inline operand = 10
  $93EB  B0                         DEREF
  $93EC  2B                         STORE_quick   ; inline operand = 11
  $93ED  0B                         LOADL_quick   ; inline operand = 11
  $93EE  D7 D6 93                   JUMPT_abs              $93D6
  $93F1  CF                         RETURN

; ============================================================
; sub $93F2   (frame_off=+0, body @ $93F7)
; ============================================================
  $93F7  0C                         LOADL_quick   ; inline operand = 12
  $93F8  7F                         ADD_qimm   ; inline operand = 15
  $93F9  D3                         BYTE_DEREF
  $93FA  8C FF 00                   LOADR_imm2             $00FF
  $93FD  C1                         CMPNE
  $93FE  D8 05 94                   JUMPF_abs              $9405
  $9401  41                         LOADL_qimm   ; inline operand = 1
  $9402  D6 06 94                   JUMP_abs               $9406
 >$9405  40                         LOADL_qimm   ; inline operand = 0
 >$9406  D8 12 94                   JUMPF_abs              $9412
  $9409  8D 64                      BYTE_PUSH_imm1         +100
  $940B  0D                         LOADL_quick   ; inline operand = 13
  $940C  7C                         ADD_qimm   ; inline operand = 12
  $940D  B4                         POPR
  $940E  B3                         PUSHL
  $940F  B0                         DEREF
  $9410  B5                         MULT
  $9411  B1                         POPSTORE
 >$9412  3D                         PUSH_quick   ; inline operand = 13
  $9413  3C                         PUSH_quick   ; inline operand = 12
  $9414  8E 33 AA                   PUSH_imm2              $AA33
  $9417  8E E0 00                   PUSH_imm2              $00E0
  $941A  62                         PUSH_qimm   ; inline operand = 2
  $941B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $941F  CF                         RETURN

; ============================================================
; sub $9420   (frame_off=-5, body @ $9425)
; ============================================================
  $9425  40                         LOADL_qimm   ; inline operand = 0
  $9426  D6 AC 94                   JUMP_abs               $94AC
 >$9429  40                         LOADL_qimm   ; inline operand = 0
  $942A  D6 9D 94                   JUMP_abs               $949D
 >$942D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9430  B3                         PUSHL
  $9431  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $9434  8E CD A8                   PUSH_imm2              $A8CD
  $9437  8E E0 00                   PUSH_imm2              $00E0
  $943A  62                         PUSH_qimm   ; inline operand = 2
  $943B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $943F  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9442  8C FF 00                   LOADR_imm2             $00FF
  $9445  C1                         CMPNE
  $9446  D8 99 94                   JUMPF_abs              $9499
  $9449  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $944C  8B 19                      BYTE_LOADR_imm1        +25
  $944E  B5                         MULT
  $944F  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9452  BB                         ADD
  $9453  85 FB                      STORE_near             $FB
  $9455  87 FB                      PUSH_near              $FB
  $9457  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $945B  1C                         LOADR_quick   ; inline operand = 12
  $945C  C0                         CMPEQ
  $945D  D8 7F 94                   JUMPF_abs              $947F
  $9460  81 FB                      LOADL_near             $FB
  $9462  7F                         ADD_qimm   ; inline operand = 15
  $9463  D3                         BYTE_DEREF
  $9464  8C FF 00                   LOADR_imm2             $00FF
  $9467  C1                         CMPNE
  $9468  D8 6F 94                   JUMPF_abs              $946F
  $946B  41                         LOADL_qimm   ; inline operand = 1
  $946C  D6 70 94                   JUMP_abs               $9470
 >$946F  40                         LOADL_qimm   ; inline operand = 0
 >$9470  D8 7C 94                   JUMPF_abs              $947C
  $9473  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9476  D8 99 94                   JUMPF_abs              $9499
  $9479  81 FB                      LOADL_near             $FB
  $947B  CF                         RETURN
 >$947C  81 FB                      LOADL_near             $FB
  $947E  CF                         RETURN
 >$947F  87 FB                      PUSH_near              $FB
  $9481  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9485  D7 8C 94                   JUMPT_abs              $948C
  $9488  41                         LOADL_qimm   ; inline operand = 1
  $9489  D6 8D 94                   JUMP_abs               $948D
 >$948C  40                         LOADL_qimm   ; inline operand = 0
 >$948D  D8 99 94                   JUMPF_abs              $9499
  $9490  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9493  D8 99 94                   JUMPF_abs              $9499
  $9496  81 FB                      LOADL_near             $FB
  $9498  CF                         RETURN
 >$9499  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $949C  D0                         INC
 >$949D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $94A0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $94A3  56                         LOADR_qimm   ; inline operand = 6
  $94A4  C6                         UCMPLT
  $94A5  D7 2D 94                   JUMPT_abs              $942D
  $94A8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $94AB  D0                         INC
 >$94AC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $94AF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $94B2  52                         LOADR_qimm   ; inline operand = 2
  $94B3  C6                         UCMPLT
  $94B4  D7 29 94                   JUMPT_abs              $9429
  $94B7  40                         LOADL_qimm   ; inline operand = 0
  $94B8  CF                         RETURN

; ============================================================
; sub $94B9   (frame_off=-2, body @ $94BE)
; ============================================================
  $94BE  3D                         PUSH_quick   ; inline operand = 13
  $94BF  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $94C3  D7 CA 94                   JUMPT_abs              $94CA
  $94C6  41                         LOADL_qimm   ; inline operand = 1
  $94C7  D6 CB 94                   JUMP_abs               $94CB
 >$94CA  40                         LOADL_qimm   ; inline operand = 0
 >$94CB  D7 D8 94                   JUMPT_abs              $94D8
  $94CE  3D                         PUSH_quick   ; inline operand = 13
  $94CF  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $94D3  1C                         LOADR_quick   ; inline operand = 12
  $94D4  C0                         CMPEQ
  $94D5  D8 DA 94                   JUMPF_abs              $94DA
 >$94D8  0D                         LOADL_quick   ; inline operand = 13
  $94D9  CF                         RETURN
 >$94DA  3C                         PUSH_quick   ; inline operand = 12
  $94DB  E9 20 94 02                CALL_abs_imm1          $9420 (find_loyal_officer) {bytecode}, $02
  $94DF  2B                         STORE_quick   ; inline operand = 11
  $94E0  D8 E5 94                   JUMPF_abs              $94E5
  $94E3  0B                         LOADL_quick   ; inline operand = 11
  $94E4  CF                         RETURN
 >$94E5  0C                         LOADL_quick   ; inline operand = 12
  $94E6  72                         ADD_qimm   ; inline operand = 2
  $94E7  B0                         DEREF
  $94E8  CF                         RETURN

; ============================================================
; sub $94E9   (frame_off=-2, body @ $94EE)
; ============================================================
  $94EE  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $94F1  72                         ADD_qimm   ; inline operand = 2
  $94F2  B0                         DEREF
  $94F3  B3                         PUSHL
  $94F4  AA 04 7E                   PUSH_abs               $7E04 (conquest_defender)
  $94F7  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $94FB  2B                         STORE_quick   ; inline operand = 11
  $94FC  D7 01 95                   JUMPT_abs              $9501
  $94FF  41                         LOADL_qimm   ; inline operand = 1
  $9500  CF                         RETURN
 >$9501  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9504  60                         PUSH_qimm   ; inline operand = 0
  $9505  3C                         PUSH_quick   ; inline operand = 12
  $9506  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $950A  B3                         PUSHL
  $950B  8E 50 A7                   PUSH_imm2              $A750 (msg_was_set_free)
  $950E  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9512  8E FB 00                   PUSH_imm2              $00FB
  $9515  0B                         LOADL_quick   ; inline operand = 11
  $9516  8F 10                      BYTE_ADD_imm1          +16
  $9518  B4                         POPR
  $9519  B3                         PUSHL
  $951A  D3                         BYTE_DEREF
  $951B  DA                         AND
  $951C  D4                         BYTE_POPSTORE
  $951D  3C                         PUSH_quick   ; inline operand = 12
  $951E  3B                         PUSH_quick   ; inline operand = 11
  $951F  E9 F2 93 04                CALL_abs_imm1          $93F2 (relink_rescale_loyalty) {bytecode}, $04
  $9523  6A                         PUSH_qimm   ; inline operand = 10
  $9524  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $9528  40                         LOADL_qimm   ; inline operand = 0
  $9529  CF                         RETURN

; ============================================================
; sub $952A   (frame_off=-8, body @ $952F)
; ============================================================
  $952F  0C                         LOADL_quick   ; inline operand = 12
  $9530  77                         ADD_qimm   ; inline operand = 7
  $9531  D3                         BYTE_DEREF
  $9532  8C FF 00                   LOADR_imm2             $00FF
  $9535  C0                         CMPEQ
  $9536  D8 49 95                   JUMPF_abs              $9549
  $9539  3C                         PUSH_quick   ; inline operand = 12
  $953A  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $953D  8E 84 A7                   PUSH_imm2              $A784
  $9540  8E E0 00                   PUSH_imm2              $00E0
  $9543  62                         PUSH_qimm   ; inline operand = 2
  $9544  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9548  CF                         RETURN
 >$9549  3C                         PUSH_quick   ; inline operand = 12
  $954A  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $954E  28                         STORE_quick   ; inline operand = 8
  $954F  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $9552  B0                         DEREF
  $9553  18                         LOADR_quick   ; inline operand = 8
  $9554  C0                         CMPEQ
  $9555  D8 5E 95                   JUMPF_abs              $955E
  $9558  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $955B  D6 73 95                   JUMP_abs               $9573
 >$955E  A4 0A 7E                   LOADL_abs              $7E0A (defender_bucket)
  $9561  79                         ADD_qimm   ; inline operand = 9
  $9562  29                         STORE_quick   ; inline operand = 9
  $9563  09                         LOADL_quick   ; inline operand = 9
  $9564  B0                         DEREF
  $9565  18                         LOADR_quick   ; inline operand = 8
  $9566  C0                         CMPEQ
  $9567  D7 72 95                   JUMPT_abs              $9572
  $956A  A4 08 7E                   LOADL_abs              $7E08 (attacker_bucket)
  $956D  79                         ADD_qimm   ; inline operand = 9
  $956E  29                         STORE_quick   ; inline operand = 9
  $956F  09                         LOADL_quick   ; inline operand = 9
  $9570  B0                         DEREF
  $9571  28                         STORE_quick   ; inline operand = 8
 >$9572  09                         LOADL_quick   ; inline operand = 9
 >$9573  72                         ADD_qimm   ; inline operand = 2
  $9574  B0                         DEREF
  $9575  2A                         STORE_quick   ; inline operand = 10
  $9576  3A                         PUSH_quick   ; inline operand = 10
  $9577  38                         PUSH_quick   ; inline operand = 8
  $9578  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $957C  2B                         STORE_quick   ; inline operand = 11
  $957D  D7 92 95                   JUMPT_abs              $9592
  $9580  3C                         PUSH_quick   ; inline operand = 12
  $9581  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $9584  8E 84 A7                   PUSH_imm2              $A784
  $9587  8E E0 00                   PUSH_imm2              $00E0
  $958A  62                         PUSH_qimm   ; inline operand = 2
  $958B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $958F  D6 98 95                   JUMP_abs               $9598
 >$9592  3C                         PUSH_quick   ; inline operand = 12
  $9593  3B                         PUSH_quick   ; inline operand = 11
  $9594  E9 F2 93 04                CALL_abs_imm1          $93F2 (relink_rescale_loyalty) {bytecode}, $04
 >$9598  CF                         RETURN

; ============================================================
; sub $9599   (frame_off=+0, body @ $959E)
; ============================================================
  $959E  0C                         LOADL_quick   ; inline operand = 12
  $959F  B0                         DEREF
  $95A0  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $95A3  BC                         SUB
  $95A4  8B 22                      BYTE_LOADR_imm1        +34
  $95A6  B8                         UDIV
  $95A7  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $95AA  BB                         ADD
  $95AB  D3                         BYTE_DEREF
  $95AC  50                         LOADR_qimm   ; inline operand = 0
  $95AD  C8                         UCMPGT
  $95AE  D8 B7 95                   JUMPF_abs              $95B7
  $95B1  0C                         LOADL_quick   ; inline operand = 12
  $95B2  78                         ADD_qimm   ; inline operand = 8
  $95B3  D3                         BYTE_DEREF
  $95B4  D8 BB 95                   JUMPF_abs              $95BB
 >$95B7  40                         LOADL_qimm   ; inline operand = 0
  $95B8  D6 BC 95                   JUMP_abs               $95BC
 >$95BB  41                         LOADL_qimm   ; inline operand = 1
 >$95BC  CF                         RETURN

; ============================================================
; sub $95BD   (frame_off=-6, body @ $95C2)
; ============================================================
  $95C2  0D                         LOADL_quick   ; inline operand = 13
  $95C3  A6 08 7E                   LOADR_abs              $7E08 (attacker_bucket)
  $95C6  C1                         CMPNE
  $95C7  D8 EB 95                   JUMPF_abs              $95EB
  $95CA  0D                         LOADL_quick   ; inline operand = 13
  $95CB  72                         ADD_qimm   ; inline operand = 2
  $95CC  B0                         DEREF
  $95CD  2A                         STORE_quick   ; inline operand = 10
  $95CE  0D                         LOADL_quick   ; inline operand = 13
  $95CF  B0                         DEREF
  $95D0  29                         STORE_quick   ; inline operand = 9
  $95D1  3A                         PUSH_quick   ; inline operand = 10
  $95D2  39                         PUSH_quick   ; inline operand = 9
  $95D3  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $95D7  2B                         STORE_quick   ; inline operand = 11
  $95D8  D7 F3 95                   JUMPT_abs              $95F3
  $95DB  3C                         PUSH_quick   ; inline operand = 12
  $95DC  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $95DF  8E 84 A7                   PUSH_imm2              $A784
  $95E2  8E E0 00                   PUSH_imm2              $00E0
  $95E5  62                         PUSH_qimm   ; inline operand = 2
  $95E6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $95EA  CF                         RETURN
 >$95EB  A4 02 7E                   LOADL_abs              $7E02 (conquest_attacker)
  $95EE  29                         STORE_quick   ; inline operand = 9
  $95EF  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $95F2  2B                         STORE_quick   ; inline operand = 11
 >$95F3  0C                         LOADL_quick   ; inline operand = 12
  $95F4  77                         ADD_qimm   ; inline operand = 7
  $95F5  D3                         BYTE_DEREF
  $95F6  8C FF 00                   LOADR_imm2             $00FF
  $95F9  C1                         CMPNE
  $95FA  D8 12 96                   JUMPF_abs              $9612
  $95FD  3C                         PUSH_quick   ; inline operand = 12
  $95FE  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9602  74                         ADD_qimm   ; inline operand = 4
  $9603  B0                         DEREF
  $9604  1C                         LOADR_quick   ; inline operand = 12
  $9605  C0                         CMPEQ
  $9606  D8 12 96                   JUMPF_abs              $9612
  $9609  3C                         PUSH_quick   ; inline operand = 12
  $960A  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $960E  74                         ADD_qimm   ; inline operand = 4
  $960F  B3                         PUSHL
  $9610  40                         LOADL_qimm   ; inline operand = 0
  $9611  B1                         POPSTORE
 >$9612  0C                         LOADL_quick   ; inline operand = 12
  $9613  77                         ADD_qimm   ; inline operand = 7
  $9614  B3                         PUSHL
  $9615  09                         LOADL_quick   ; inline operand = 9
  $9616  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9619  BC                         SUB
  $961A  8B 22                      BYTE_LOADR_imm1        +34
  $961C  B8                         UDIV
  $961D  D4                         BYTE_POPSTORE
  $961E  39                         PUSH_quick   ; inline operand = 9
  $961F  3C                         PUSH_quick   ; inline operand = 12
  $9620  8E F5 A7                   PUSH_imm2              $A7F5
  $9623  8E E0 00                   PUSH_imm2              $00E0
  $9626  62                         PUSH_qimm   ; inline operand = 2
  $9627  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $962B  3C                         PUSH_quick   ; inline operand = 12
  $962C  3B                         PUSH_quick   ; inline operand = 11
  $962D  8E 33 AA                   PUSH_imm2              $AA33
  $9630  8E E0 00                   PUSH_imm2              $00E0
  $9633  62                         PUSH_qimm   ; inline operand = 2
  $9634  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9638  CF                         RETURN

; ============================================================
; sub $9639   (frame_off=-2, body @ $963E)
; ============================================================
  $963E  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $9641  3D                         PUSH_quick   ; inline operand = 13
  $9642  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9646  B3                         PUSHL
  $9647  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $964B  D7 50 96                   JUMPT_abs              $9650
  $964E  41                         LOADL_qimm   ; inline operand = 1
  $964F  CF                         RETURN
 >$9650  0C                         LOADL_quick   ; inline operand = 12
  $9651  B0                         DEREF
  $9652  2B                         STORE_quick   ; inline operand = 11
  $9653  0D                         LOADL_quick   ; inline operand = 13
  $9654  76                         ADD_qimm   ; inline operand = 6
  $9655  D3                         BYTE_DEREF
  $9656  B3                         PUSHL
  $9657  A4 04 7E                   LOADL_abs              $7E04 (conquest_defender)
  $965A  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $965D  BC                         SUB
  $965E  8B 22                      BYTE_LOADR_imm1        +34
  $9660  B8                         UDIV
  $9661  1B                         LOADR_quick   ; inline operand = 11
  $9662  BB                         ADD
  $9663  7E                         ADD_qimm   ; inline operand = 14
  $9664  D3                         BYTE_DEREF
  $9665  B3                         PUSHL
  $9666  89 64                      BYTE_LOADL_imm1        +100
  $9668  B4                         POPR
  $9669  BC                         SUB
  $966A  B4                         POPR
  $966B  BB                         ADD
  $966C  51                         LOADR_qimm   ; inline operand = 1
  $966D  BE                         URSHIFT
  $966E  B3                         PUSHL
  $966F  8D 64                      BYTE_PUSH_imm1         +100
  $9671  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9675  B4                         POPR
  $9676  C6                         UCMPLT
  $9677  D8 7E 96                   JUMPF_abs              $967E
  $967A  41                         LOADL_qimm   ; inline operand = 1
  $967B  D6 7F 96                   JUMP_abs               $967F
 >$967E  40                         LOADL_qimm   ; inline operand = 0
 >$967F  D8 A2 96                   JUMPF_abs              $96A2
  $9682  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $9685  8C C8 00                   LOADR_imm2             $00C8
  $9688  C6                         UCMPLT
  $9689  D8 A2 96                   JUMPF_abs              $96A2
  $968C  8D 32                      BYTE_PUSH_imm1         +50
  $968E  0B                         LOADL_quick   ; inline operand = 11
  $968F  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9692  BC                         SUB
  $9693  8B 22                      BYTE_LOADR_imm1        +34
  $9695  B8                         UDIV
  $9696  A6 04 7E                   LOADR_abs              $7E04 (conquest_defender)
  $9699  BB                         ADD
  $969A  7E                         ADD_qimm   ; inline operand = 14
  $969B  B3                         PUSHL
  $969C  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $96A0  40                         LOADL_qimm   ; inline operand = 0
  $96A1  CF                         RETURN
 >$96A2  41                         LOADL_qimm   ; inline operand = 1
  $96A3  CF                         RETURN

; ============================================================
; sub $96A4   (frame_off=-2, body @ $96A9)
; ============================================================
  $96A9  8D 64                      BYTE_PUSH_imm1         +100
  $96AB  0D                         LOADL_quick   ; inline operand = 13
  $96AC  7C                         ADD_qimm   ; inline operand = 12
  $96AD  B4                         POPR
  $96AE  B3                         PUSHL
  $96AF  B0                         DEREF
  $96B0  B8                         UDIV
  $96B1  B1                         POPSTORE
  $96B2  3D                         PUSH_quick   ; inline operand = 13
  $96B3  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $96B7  77                         ADD_qimm   ; inline operand = 7
  $96B8  D3                         BYTE_DEREF
  $96B9  8C 80 00                   LOADR_imm2             $0080
  $96BC  DA                         AND
  $96BD  D8 C2 96                   JUMPF_abs              $96C2
  $96C0  41                         LOADL_qimm   ; inline operand = 1
  $96C1  CF                         RETURN
 >$96C2  3C                         PUSH_quick   ; inline operand = 12
  $96C3  E9 99 95 02                CALL_abs_imm1          $9599 (is_rebel_province_officer) {bytecode}, $02
  $96C7  D7 DB 96                   JUMPT_abs              $96DB
  $96CA  3D                         PUSH_quick   ; inline operand = 13
  $96CB  3C                         PUSH_quick   ; inline operand = 12
  $96CC  E9 39 96 04                CALL_abs_imm1          $9639 (roll_officer_recruit) {bytecode}, $04
  $96D0  D8 D5 96                   JUMPF_abs              $96D5
  $96D3  41                         LOADL_qimm   ; inline operand = 1
  $96D4  CF                         RETURN
 >$96D5  3D                         PUSH_quick   ; inline operand = 13
  $96D6  E9 E9 94 02                CALL_abs_imm1          $94E9 (handle_released_officer) {bytecode}, $02
  $96DA  CF                         RETURN
 >$96DB  A5 0C 7E                   BYTE_LOADL_abs         $7E0C
  $96DE  D7 EF 96                   JUMPT_abs              $96EF
  $96E1  60                         PUSH_qimm   ; inline operand = 0
  $96E2  68                         PUSH_qimm   ; inline operand = 8
  $96E3  66                         PUSH_qimm   ; inline operand = 6
  $96E4  8E 6F AB                   PUSH_imm2              $AB6F
  $96E7  8E E0 00                   PUSH_imm2              $00E0
  $96EA  62                         PUSH_qimm   ; inline operand = 2
  $96EB  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$96EF  3D                         PUSH_quick   ; inline operand = 13
  $96F0  E9 36 8A 02                CALL_abs_imm1          $8A36 (draw_officer_card) {bytecode}, $02
  $96F4  60                         PUSH_qimm   ; inline operand = 0
  $96F5  8E 7A A5                   PUSH_imm2              $A57A
  $96F8  8E E0 00                   PUSH_imm2              $00E0
  $96FB  62                         PUSH_qimm   ; inline operand = 2
  $96FC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9700  60                         PUSH_qimm   ; inline operand = 0
  $9701  60                         PUSH_qimm   ; inline operand = 0
  $9702  63                         PUSH_qimm   ; inline operand = 3
  $9703  6C                         PUSH_qimm   ; inline operand = 12
  $9704  8D 10                      BYTE_PUSH_imm1         +16
  $9706  6E                         PUSH_qimm   ; inline operand = 14
  $9707  67                         PUSH_qimm   ; inline operand = 7
  $9708  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $970C  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $970F  3D                         PUSH_quick   ; inline operand = 13
  $9710  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9714  B3                         PUSHL
  $9715  E9 B9 94 04                CALL_abs_imm1          $94B9 (find_officer_liege) {bytecode}, $04
  $9719  D8 79 97                   JUMPF_abs              $9779
  $971C  60                         PUSH_qimm   ; inline operand = 0
  $971D  0C                         LOADL_quick   ; inline operand = 12
  $971E  B0                         DEREF
  $971F  B0                         DEREF
  $9720  B3                         PUSHL
  $9721  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9725  B3                         PUSHL
  $9726  8E 60 A7                   PUSH_imm2              $A760 (msg_master)
  $9729  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $972D  60                         PUSH_qimm   ; inline operand = 0
  $972E  3D                         PUSH_quick   ; inline operand = 13
  $972F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9733  B3                         PUSHL
  $9734  8E 6B A7                   PUSH_imm2              $A76B (msg_do_what_with)
  $9737  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $973B  68                         PUSH_qimm   ; inline operand = 8
  $973C  69                         PUSH_qimm   ; inline operand = 9
  $973D  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $9741  8E 7D A7                   PUSH_imm2              $A77D (msg_1_release)
  $9744  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9748  69                         PUSH_qimm   ; inline operand = 9
  $9749  69                         PUSH_qimm   ; inline operand = 9
  $974A  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $974E  8E 87 A7                   PUSH_imm2              $A787 (msg_2_behead)
  $9751  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9755  60                         PUSH_qimm   ; inline operand = 0
  $9756  62                         PUSH_qimm   ; inline operand = 2
  $9757  61                         PUSH_qimm   ; inline operand = 1
  $9758  60                         PUSH_qimm   ; inline operand = 0
  $9759  68                         PUSH_qimm   ; inline operand = 8
  $975A  68                         PUSH_qimm   ; inline operand = 8
  $975B  62                         PUSH_qimm   ; inline operand = 2
  $975C  8E 90 A7                   PUSH_imm2              $A790
  $975F  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
 >$9763  2B                         STORE_quick   ; inline operand = 11
  $9764  0B                         LOADL_quick   ; inline operand = 11
  $9765  8B FF                      BYTE_LOADR_imm1        -1
  $9767  C1                         CMPNE
  $9768  D8 EF 96                   JUMPF_abs              $96EF
  $976B  0B                         LOADL_quick   ; inline operand = 11
  $976C  51                         LOADR_qimm   ; inline operand = 1
  $976D  C0                         CMPEQ
  $976E  D7 73 97                   JUMPT_abs              $9773
  $9771  41                         LOADL_qimm   ; inline operand = 1
  $9772  CF                         RETURN
 >$9773  3D                         PUSH_quick   ; inline operand = 13
  $9774  E9 E9 94 02                CALL_abs_imm1          $94E9 (handle_released_officer) {bytecode}, $02
  $9778  CF                         RETURN
 >$9779  60                         PUSH_qimm   ; inline operand = 0
  $977A  0C                         LOADL_quick   ; inline operand = 12
  $977B  B0                         DEREF
  $977C  B0                         DEREF
  $977D  B3                         PUSHL
  $977E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9782  B3                         PUSHL
  $9783  8E 91 A7                   PUSH_imm2              $A791 (msg_master_a791)
  $9786  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $978A  60                         PUSH_qimm   ; inline operand = 0
  $978B  3D                         PUSH_quick   ; inline operand = 13
  $978C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9790  B3                         PUSHL
  $9791  8E 9C A7                   PUSH_imm2              $A79C (msg_do_what_with_a79c)
  $9794  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9798  68                         PUSH_qimm   ; inline operand = 8
  $9799  69                         PUSH_qimm   ; inline operand = 9
  $979A  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $979E  8E AE A7                   PUSH_imm2              $A7AE (msg_1_behead)
  $97A1  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $97A5  60                         PUSH_qimm   ; inline operand = 0
  $97A6  61                         PUSH_qimm   ; inline operand = 1
  $97A7  61                         PUSH_qimm   ; inline operand = 1
  $97A8  60                         PUSH_qimm   ; inline operand = 0
  $97A9  68                         PUSH_qimm   ; inline operand = 8
  $97AA  68                         PUSH_qimm   ; inline operand = 8
  $97AB  61                         PUSH_qimm   ; inline operand = 1
  $97AC  8E B7 A7                   PUSH_imm2              $A7B7
  $97AF  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $97B3  2B                         STORE_quick   ; inline operand = 11
  $97B4  0B                         LOADL_quick   ; inline operand = 11
  $97B5  D0                         INC
  $97B6  D6 63 97                   JUMP_abs               $9763

; ============================================================
; sub $97B9   (frame_off=+0, body @ $97BE)
; ============================================================
  $97BE  0C                         LOADL_quick   ; inline operand = 12
  $97BF  74                         ADD_qimm   ; inline operand = 4
  $97C0  D3                         BYTE_DEREF
  $97C1  B3                         PUSHL
  $97C2  0C                         LOADL_quick   ; inline operand = 12
  $97C3  75                         ADD_qimm   ; inline operand = 5
  $97C4  D3                         BYTE_DEREF
  $97C5  B4                         POPR
  $97C6  BB                         ADD
  $97C7  8B 46                      BYTE_LOADR_imm1        +70
  $97C9  C6                         UCMPLT
  $97CA  CF                         RETURN

; ============================================================
; sub $97CB   (frame_off=-21, body @ $97D0)
; ============================================================
  $97D0  40                         LOADL_qimm   ; inline operand = 0
  $97D1  A9 0C 7E                   BYTE_STORE_abs         $7E0C
  $97D4  40                         LOADL_qimm   ; inline operand = 0
  $97D5  2A                         STORE_quick   ; inline operand = 10
  $97D6  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $97D9  24                         STORE_quick   ; inline operand = 4
  $97DA  40                         LOADL_qimm   ; inline operand = 0
  $97DB  A2 ED FF                   BYTE_STORE_far         $FFED
  $97DE  D6 7A 98                   JUMP_abs               $987A
 >$97E1  04                         LOADL_quick   ; inline operand = 4
  $97E2  A6 0A 7E                   LOADR_abs              $7E0A (defender_bucket)
  $97E5  C0                         CMPEQ
  $97E6  D7 6D 98                   JUMPT_abs              $986D
  $97E9  04                         LOADL_quick   ; inline operand = 4
  $97EA  76                         ADD_qimm   ; inline operand = 6
  $97EB  B0                         DEREF
  $97EC  2B                         STORE_quick   ; inline operand = 11
  $97ED  D8 6D 98                   JUMPF_abs              $986D
  $97F0  3B                         PUSH_quick   ; inline operand = 11
  $97F1  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $97F5  D8 02 98                   JUMPF_abs              $9802
  $97F8  0B                         LOADL_quick   ; inline operand = 11
  $97F9  2A                         STORE_quick   ; inline operand = 10
  $97FA  04                         LOADL_quick   ; inline operand = 4
  $97FB  23                         STORE_quick   ; inline operand = 3
  $97FC  04                         LOADL_quick   ; inline operand = 4
  $97FD  B0                         DEREF
  $97FE  28                         STORE_quick   ; inline operand = 8
  $97FF  0B                         LOADL_quick   ; inline operand = 11
  $9800  B0                         DEREF
  $9801  2B                         STORE_quick   ; inline operand = 11
 >$9802  34                         PUSH_quick   ; inline operand = 4
  $9803  E9 99 95 02                CALL_abs_imm1          $9599 (is_rebel_province_officer) {bytecode}, $02
  $9807  D8 69 98                   JUMPF_abs              $9869
  $980A  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $980D  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
  $9811  04                         LOADL_quick   ; inline operand = 4
  $9812  B0                         DEREF
  $9813  27                         STORE_quick   ; inline operand = 7
  $9814  D6 69 98                   JUMP_abs               $9869
 >$9817  8D 64                      BYTE_PUSH_imm1         +100
  $9819  0B                         LOADL_quick   ; inline operand = 11
  $981A  7C                         ADD_qimm   ; inline operand = 12
  $981B  B4                         POPR
  $981C  B3                         PUSHL
  $981D  B0                         DEREF
  $981E  B8                         UDIV
  $981F  B1                         POPSTORE
  $9820  0B                         LOADL_quick   ; inline operand = 11
  $9821  B0                         DEREF
  $9822  29                         STORE_quick   ; inline operand = 9
  $9823  04                         LOADL_quick   ; inline operand = 4
  $9824  B0                         DEREF
  $9825  B3                         PUSHL
  $9826  3B                         PUSH_quick   ; inline operand = 11
  $9827  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $982B  B4                         POPR
  $982C  C0                         CMPEQ
  $982D  D8 CB 98                   JUMPF_abs              $98CB
  $9830  04                         LOADL_quick   ; inline operand = 4
  $9831  72                         ADD_qimm   ; inline operand = 2
  $9832  B0                         DEREF
  $9833  A6 F2 7B                   LOADR_abs              $7BF2 (work_record)
  $9836  C1                         CMPNE
  $9837  D8 57 98                   JUMPF_abs              $9857
  $983A  04                         LOADL_quick   ; inline operand = 4
  $983B  72                         ADD_qimm   ; inline operand = 2
  $983C  B0                         DEREF
  $983D  7F                         ADD_qimm   ; inline operand = 15
  $983E  D3                         BYTE_DEREF
  $983F  8C FF 00                   LOADR_imm2             $00FF
  $9842  C1                         CMPNE
  $9843  D8 4A 98                   JUMPF_abs              $984A
  $9846  41                         LOADL_qimm   ; inline operand = 1
  $9847  D6 4B 98                   JUMP_abs               $984B
 >$984A  40                         LOADL_qimm   ; inline operand = 0
 >$984B  D8 57 98                   JUMPF_abs              $9857
  $984E  8D 64                      BYTE_PUSH_imm1         +100
  $9850  0B                         LOADL_quick   ; inline operand = 11
  $9851  7C                         ADD_qimm   ; inline operand = 12
  $9852  B4                         POPR
  $9853  B3                         PUSHL
  $9854  B0                         DEREF
  $9855  B5                         MULT
  $9856  B1                         POPSTORE
 >$9857  3B                         PUSH_quick   ; inline operand = 11
  $9858  04                         LOADL_quick   ; inline operand = 4
  $9859  72                         ADD_qimm   ; inline operand = 2
  $985A  B0                         DEREF
  $985B  B3                         PUSHL
  $985C  8E 33 AA                   PUSH_imm2              $AA33
  $985F  8E E0 00                   PUSH_imm2              $00E0
  $9862  62                         PUSH_qimm   ; inline operand = 2
  $9863  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$9867  09                         LOADL_quick   ; inline operand = 9
  $9868  2B                         STORE_quick   ; inline operand = 11
 >$9869  0B                         LOADL_quick   ; inline operand = 11
  $986A  D7 17 98                   JUMPT_abs              $9817
 >$986D  A0 ED FF                   BYTE_LOADL_far         $FFED
  $9870  D0                         INC
  $9871  A2 ED FF                   BYTE_STORE_far         $FFED
  $9874  D1                         DEC
  $9875  04                         LOADL_quick   ; inline operand = 4
  $9876  79                         ADD_qimm   ; inline operand = 9
  $9877  24                         STORE_quick   ; inline operand = 4
  $9878  8F F7                      BYTE_ADD_imm1          -9
 >$987A  A0 ED FF                   BYTE_LOADL_far         $FFED
  $987D  54                         LOADR_qimm   ; inline operand = 4
  $987E  C6                         UCMPLT
  $987F  D7 E1 97                   JUMPT_abs              $97E1
  $9882  0A                         LOADL_quick   ; inline operand = 10
  $9883  D8 AE 98                   JUMPF_abs              $98AE
  $9886  07                         LOADL_quick   ; inline operand = 7
  $9887  18                         LOADR_quick   ; inline operand = 8
  $9888  C1                         CMPNE
  $9889  D8 94 98                   JUMPF_abs              $9894
  $988C  33                         PUSH_quick   ; inline operand = 3
  $988D  E9 99 95 02                CALL_abs_imm1          $9599 (is_rebel_province_officer) {bytecode}, $02
  $9891  D8 94 98                   JUMPF_abs              $9894
 >$9894  3A                         PUSH_quick   ; inline operand = 10
  $9895  33                         PUSH_quick   ; inline operand = 3
  $9896  E9 A4 96 04                CALL_abs_imm1          $96A4 (handle_captured_officer) {bytecode}, $04
  $989A  D8 AE 98                   JUMPF_abs              $98AE
  $989D  8E FD AB                   PUSH_imm2              $ABFD
  $98A0  8E E0 00                   PUSH_imm2              $00E0
  $98A3  62                         PUSH_qimm   ; inline operand = 2
  $98A4  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $98A8  38                         PUSH_quick   ; inline operand = 8
  $98A9  3A                         PUSH_quick   ; inline operand = 10
  $98AA  E9 60 89 04                CALL_abs_imm1          $8960 (set_province_governor) {bytecode}, $04
 >$98AE  8E FD AB                   PUSH_imm2              $ABFD
  $98B1  8E E0 00                   PUSH_imm2              $00E0
  $98B4  62                         PUSH_qimm   ; inline operand = 2
  $98B5  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $98B9  8A F0 00                   LOADL_imm2             $00F0
  $98BC  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $98BF  8E A8 A4                   PUSH_imm2              $A4A8
  $98C2  8E E0 00                   PUSH_imm2              $00E0
  $98C5  62                         PUSH_qimm   ; inline operand = 2
  $98C6  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $98CA  CF                         RETURN
 >$98CB  34                         PUSH_quick   ; inline operand = 4
  $98CC  E9 99 95 02                CALL_abs_imm1          $9599 (is_rebel_province_officer) {bytecode}, $02
  $98D0  D7 FF 98                   JUMPT_abs              $98FF
  $98D3  3B                         PUSH_quick   ; inline operand = 11
  $98D4  E9 B9 97 02                CALL_abs_imm1          $97B9 (is_officer_weak) {bytecode}, $02
  $98D8  D8 DF 98                   JUMPF_abs              $98DF
  $98DB  43                         LOADL_qimm   ; inline operand = 3
  $98DC  D6 E0 98                   JUMP_abs               $98E0
 >$98DF  41                         LOADL_qimm   ; inline operand = 1
 >$98E0  25                         STORE_quick   ; inline operand = 5
 >$98E1  60                         PUSH_qimm   ; inline operand = 0
  $98E2  8E 7A A5                   PUSH_imm2              $A57A
  $98E5  8E E0 00                   PUSH_imm2              $00E0
  $98E8  62                         PUSH_qimm   ; inline operand = 2
  $98E9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $98ED  05                         LOADL_quick   ; inline operand = 5
  $98EE  D9 03 00 01 00 87 99 02 00 90 99 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$9987 2=>$9990 3=>$9998 default=>$9867
 >$98FF  A5 0C 7E                   BYTE_LOADL_abs         $7E0C
  $9902  D7 17 99                   JUMPT_abs              $9917
  $9905  60                         PUSH_qimm   ; inline operand = 0
  $9906  68                         PUSH_qimm   ; inline operand = 8
  $9907  66                         PUSH_qimm   ; inline operand = 6
  $9908  8E 6F AB                   PUSH_imm2              $AB6F
  $990B  8E E0 00                   PUSH_imm2              $00E0
  $990E  62                         PUSH_qimm   ; inline operand = 2
  $990F  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9913  41                         LOADL_qimm   ; inline operand = 1
  $9914  A9 0C 7E                   BYTE_STORE_abs         $7E0C
 >$9917  3B                         PUSH_quick   ; inline operand = 11
  $9918  E9 36 8A 02                CALL_abs_imm1          $8A36 (draw_officer_card) {bytecode}, $02
 >$991C  60                         PUSH_qimm   ; inline operand = 0
  $991D  8E 7A A5                   PUSH_imm2              $A57A
  $9920  8E E0 00                   PUSH_imm2              $00E0
  $9923  62                         PUSH_qimm   ; inline operand = 2
  $9924  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9928  60                         PUSH_qimm   ; inline operand = 0
  $9929  04                         LOADL_quick   ; inline operand = 4
  $992A  B0                         DEREF
  $992B  B0                         DEREF
  $992C  B3                         PUSHL
  $992D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9931  B3                         PUSHL
  $9932  8E B8 A7                   PUSH_imm2              $A7B8 (msg_master_a7b8)
  $9935  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9939  60                         PUSH_qimm   ; inline operand = 0
  $993A  3B                         PUSH_quick   ; inline operand = 11
  $993B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $993F  B3                         PUSHL
  $9940  8E C3 A7                   PUSH_imm2              $A7C3
  $9943  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9947  67                         PUSH_qimm   ; inline operand = 7
  $9948  69                         PUSH_qimm   ; inline operand = 9
  $9949  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $994D  8E D5 A7                   PUSH_imm2              $A7D5 (msg_1_recruit)
  $9950  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9954  68                         PUSH_qimm   ; inline operand = 8
  $9955  69                         PUSH_qimm   ; inline operand = 9
  $9956  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $995A  8E DF A7                   PUSH_imm2              $A7DF (msg_2_release)
  $995D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9961  69                         PUSH_qimm   ; inline operand = 9
  $9962  69                         PUSH_qimm   ; inline operand = 9
  $9963  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $9967  8E E9 A7                   PUSH_imm2              $A7E9
  $996A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $996E  60                         PUSH_qimm   ; inline operand = 0
  $996F  63                         PUSH_qimm   ; inline operand = 3
  $9970  61                         PUSH_qimm   ; inline operand = 1
  $9971  60                         PUSH_qimm   ; inline operand = 0
  $9972  67                         PUSH_qimm   ; inline operand = 7
  $9973  68                         PUSH_qimm   ; inline operand = 8
  $9974  63                         PUSH_qimm   ; inline operand = 3
  $9975  8E F2 A7                   PUSH_imm2              $A7F2
  $9978  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $997C  25                         STORE_quick   ; inline operand = 5
  $997D  05                         LOADL_quick   ; inline operand = 5
  $997E  8B FF                      BYTE_LOADR_imm1        -1
  $9980  C1                         CMPNE
  $9981  D8 1C 99                   JUMPF_abs              $991C
  $9984  D6 E1 98                   JUMP_abs               $98E1
 >$9987  34                         PUSH_quick   ; inline operand = 4
  $9988  3B                         PUSH_quick   ; inline operand = 11
  $9989  E9 BD 95 04                CALL_abs_imm1          $95BD (relink_under_faction) {bytecode}, $04
  $998D  D6 67 98                   JUMP_abs               $9867
 >$9990  3B                         PUSH_quick   ; inline operand = 11
  $9991  E9 2A 95 02                CALL_abs_imm1          $952A (reassign_captured_officer) {bytecode}, $02
  $9995  D6 67 98                   JUMP_abs               $9867
 >$9998  3B                         PUSH_quick   ; inline operand = 11
  $9999  8E AB AA                   PUSH_imm2              $AAAB
  $999C  8E E0 00                   PUSH_imm2              $00E0
  $999F  62                         PUSH_qimm   ; inline operand = 2
  $99A0  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $99A4  D6 67 98                   JUMP_abs               $9867

; ============================================================
; sub $99A7   (frame_off=-3, body @ $99AC)
; ============================================================
  $99AC  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $99AF  2B                         STORE_quick   ; inline operand = 11
  $99B0  40                         LOADL_qimm   ; inline operand = 0
  $99B1  A2 FD FF                   BYTE_STORE_far         $FFFD
  $99B4  D6 EC 99                   JUMP_abs               $99EC
 >$99B7  0B                         LOADL_quick   ; inline operand = 11
  $99B8  72                         ADD_qimm   ; inline operand = 2
  $99B9  B0                         DEREF
  $99BA  D8 D3 99                   JUMPF_abs              $99D3
  $99BD  3B                         PUSH_quick   ; inline operand = 11
  $99BE  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $99C2  1C                         LOADR_quick   ; inline operand = 12
  $99C3  C0                         CMPEQ
  $99C4  D8 D3 99                   JUMPF_abs              $99D3
  $99C7  8D 40                      BYTE_PUSH_imm1         +64
  $99C9  0B                         LOADL_quick   ; inline operand = 11
  $99CA  8F 11                      BYTE_ADD_imm1          +17
  $99CC  B4                         POPR
  $99CD  B3                         PUSHL
  $99CE  D3                         BYTE_DEREF
  $99CF  DB                         OR
  $99D0  D6 DD 99                   JUMP_abs               $99DD
 >$99D3  8E BF 00                   PUSH_imm2              $00BF
  $99D6  0B                         LOADL_quick   ; inline operand = 11
  $99D7  8F 11                      BYTE_ADD_imm1          +17
  $99D9  B4                         POPR
  $99DA  B3                         PUSHL
  $99DB  D3                         BYTE_DEREF
  $99DC  DA                         AND
 >$99DD  D4                         BYTE_POPSTORE
  $99DE  0B                         LOADL_quick   ; inline operand = 11
  $99DF  8F 19                      BYTE_ADD_imm1          +25
  $99E1  2B                         STORE_quick   ; inline operand = 11
  $99E2  8F E7                      BYTE_ADD_imm1          -25
  $99E4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $99E7  D0                         INC
  $99E8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $99EB  D1                         DEC
 >$99EC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $99EF  8B 29                      BYTE_LOADR_imm1        +41
  $99F1  C6                         UCMPLT
  $99F2  D7 B7 99                   JUMPT_abs              $99B7
  $99F5  CF                         RETURN

; ============================================================
; sub $99F6   (frame_off=-4, body @ $99FB)
; ============================================================
  $99FB  62                         PUSH_qimm   ; inline operand = 2
  $99FC  8E 7A A5                   PUSH_imm2              $A57A
  $99FF  8E E0 00                   PUSH_imm2              $00E0
  $9A02  62                         PUSH_qimm   ; inline operand = 2
  $9A03  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9A07  8E 94 A9                   PUSH_imm2              $A994 (msg_send_where)
  $9A0A  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $9A0E  3C                         PUSH_quick   ; inline operand = 12
  $9A0F  E9 A7 99 02                CALL_abs_imm1          $99A7 (clear_ruler_highlights) {bytecode}, $02
  $9A13  60                         PUSH_qimm   ; inline operand = 0
  $9A14  8E A5 B8                   PUSH_imm2              $B8A5
  $9A17  8E E0 00                   PUSH_imm2              $00E0
  $9A1A  62                         PUSH_qimm   ; inline operand = 2
  $9A1B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9A1F  2A                         STORE_quick   ; inline operand = 10
  $9A20  0A                         LOADL_quick   ; inline operand = 10
  $9A21  D1                         DEC
  $9A22  8B 19                      BYTE_LOADR_imm1        +25
  $9A24  B5                         MULT
  $9A25  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9A28  BB                         ADD
  $9A29  CF                         RETURN

; ============================================================
; sub $9A2A   (frame_off=+0, body @ $9A2F)
; ============================================================
  $9A2F  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $9A32  51                         LOADR_qimm   ; inline operand = 1
  $9A33  DA                         AND
  $9A34  D8 3D 9A                   JUMPF_abs              $9A3D
  $9A37  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $9A3A  D6 42 9A                   JUMP_abs               $9A42
 >$9A3D  61                         PUSH_qimm   ; inline operand = 1
  $9A3E  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$9A42  CF                         RETURN

; ============================================================
; sub $9A43   (frame_off=+0, body @ $9A48)
; ============================================================
  $9A48  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9A4B  A0 0D 00                   BYTE_LOADL_far         $000D
  $9A4E  D2                         LSHIFT1
  $9A4F  8C A0 A9                   LOADR_imm2             $A9A0
  $9A52  BB                         ADD
  $9A53  B0                         DEREF
  $9A54  B3                         PUSHL
  $9A55  60                         PUSH_qimm   ; inline operand = 0
  $9A56  3C                         PUSH_quick   ; inline operand = 12
  $9A57  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9A5B  B3                         PUSHL
  $9A5C  8E EF A9                   PUSH_imm2              $A9EF (msg_n_out_in_province)
  $9A5F  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $9A63  A0 0D 00                   BYTE_LOADL_far         $000D
  $9A66  53                         LOADR_qimm   ; inline operand = 3
  $9A67  C6                         UCMPLT
  $9A68  D8 85 9A                   JUMPF_abs              $9A85
  $9A6B  A0 0F 00                   BYTE_LOADL_far         $000F
  $9A6E  B3                         PUSHL
  $9A6F  8E F5 A9                   PUSH_imm2              $A9F5 (msg_increased_by)
  $9A72  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9A76  3C                         PUSH_quick   ; inline operand = 12
  $9A77  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $9A7B  D7 85 9A                   JUMPT_abs              $9A85
  $9A7E  8E 06 AA                   PUSH_imm2              $AA06 (msg_loyalty_has_reached_its_maximum)
  $9A81  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$9A85  AC 2A 9A                   CALL_abs               $9A2A (confirm_or_blink) {bytecode}
  $9A88  CF                         RETURN

; ============================================================
; sub $9A89   (frame_off=+0, body @ $9A8E)
; ============================================================
  $9A8E  A3 0D 00                   BYTE_PUSH_far          $000D
  $9A91  A0 0F 00                   BYTE_LOADL_far         $000F
  $9A94  1C                         LOADR_quick   ; inline operand = 12
  $9A95  BB                         ADD
  $9A96  74                         ADD_qimm   ; inline operand = 4
  $9A97  B4                         POPR
  $9A98  B3                         PUSHL
  $9A99  D3                         BYTE_DEREF
  $9A9A  BB                         ADD
  $9A9B  D4                         BYTE_POPSTORE
  $9A9C  A0 0F 00                   BYTE_LOADL_far         $000F
  $9A9F  1C                         LOADR_quick   ; inline operand = 12
  $9AA0  BB                         ADD
  $9AA1  74                         ADD_qimm   ; inline operand = 4
  $9AA2  D3                         BYTE_DEREF
  $9AA3  8B 64                      BYTE_LOADR_imm1        +100
  $9AA5  C8                         UCMPGT
  $9AA6  D8 B3 9A                   JUMPF_abs              $9AB3
  $9AA9  A0 0F 00                   BYTE_LOADL_far         $000F
  $9AAC  1C                         LOADR_quick   ; inline operand = 12
  $9AAD  BB                         ADD
  $9AAE  74                         ADD_qimm   ; inline operand = 4
  $9AAF  B3                         PUSHL
  $9AB0  89 64                      BYTE_LOADL_imm1        +100
  $9AB2  D4                         BYTE_POPSTORE
 >$9AB3  CF                         RETURN

; ============================================================
; sub $9AB4   (frame_off=-6, body @ $9AB9)
; ============================================================
  $9AB9  A0 0F 00                   BYTE_LOADL_far         $000F
  $9ABC  D5 00 00 04 00 CF 9A CB 9A 42 9B 46 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$9ACB 1=>$9B42 2=>$9B46 3=>$9B4A default=>$9ACF
 >$9ACB  41                         LOADL_qimm   ; inline operand = 1
 >$9ACC  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$9ACF  3C                         PUSH_quick   ; inline operand = 12
  $9AD0  E9 F6 99 02                CALL_abs_imm1          $99F6 (pick_province_for_officer) {bytecode}, $02
  $9AD4  2A                         STORE_quick   ; inline operand = 10
  $9AD5  40                         LOADL_qimm   ; inline operand = 0
  $9AD6  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $9AD9  8D 1E                      BYTE_PUSH_imm1         +30
  $9ADB  60                         PUSH_qimm   ; inline operand = 0
  $9ADC  60                         PUSH_qimm   ; inline operand = 0
  $9ADD  61                         PUSH_qimm   ; inline operand = 1
  $9ADE  3A                         PUSH_quick   ; inline operand = 10
  $9ADF  8E 75 BB                   PUSH_imm2              $BB75
  $9AE2  8E E0 00                   PUSH_imm2              $00E0
  $9AE5  62                         PUSH_qimm   ; inline operand = 2
  $9AE6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9AEA  B3                         PUSHL
  $9AEB  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $9AEE  B3                         PUSHL
  $9AEF  8E 56 B3                   PUSH_imm2              $B356
  $9AF2  8E E0 00                   PUSH_imm2              $00E0
  $9AF5  62                         PUSH_qimm   ; inline operand = 2
  $9AF6  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $9AFA  2B                         STORE_quick   ; inline operand = 11
  $9AFB  D8 4E 9B                   JUMPF_abs              $9B4E
  $9AFE  62                         PUSH_qimm   ; inline operand = 2
  $9AFF  8E 7A A5                   PUSH_imm2              $A57A
  $9B02  8E E0 00                   PUSH_imm2              $00E0
  $9B05  62                         PUSH_qimm   ; inline operand = 2
  $9B06  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9B0A  60                         PUSH_qimm   ; inline operand = 0
  $9B0B  3B                         PUSH_quick   ; inline operand = 11
  $9B0C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9B10  B3                         PUSHL
  $9B11  8E 27 AA                   PUSH_imm2              $AA27
  $9B14  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9B18  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $9B1B  D8 4E 9B                   JUMPF_abs              $9B4E
  $9B1E  0B                         LOADL_quick   ; inline operand = 11
  $9B1F  78                         ADD_qimm   ; inline operand = 8
  $9B20  B3                         PUSHL
  $9B21  89 64                      BYTE_LOADL_imm1        +100
  $9B23  D4                         BYTE_POPSTORE
  $9B24  0D                         LOADL_quick   ; inline operand = 13
  $9B25  D0                         INC
  $9B26  D3                         BYTE_DEREF
  $9B27  B3                         PUSHL
  $9B28  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9B2C  75                         ADD_qimm   ; inline operand = 5
  $9B2D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $9B30  A0 0F 00                   BYTE_LOADL_far         $000F
  $9B33  D5 00 00 04 00 69 9B 5C 9B 5C 9B 5C ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$9B5C 1=>$9B5C 2=>$9B5C 3=>$9B77 default=>$9B69
 >$9B42  42                         LOADL_qimm   ; inline operand = 2
  $9B43  D6 CC 9A                   JUMP_abs               $9ACC
 >$9B46  43                         LOADL_qimm   ; inline operand = 3
  $9B47  D6 CC 9A                   JUMP_abs               $9ACC
 >$9B4A  45                         LOADL_qimm   ; inline operand = 5
  $9B4B  D6 CC 9A                   JUMP_abs               $9ACC
 >$9B4E  8E A8 A4                   PUSH_imm2              $A4A8
  $9B51  8E E0 00                   PUSH_imm2              $00E0
  $9B54  62                         PUSH_qimm   ; inline operand = 2
  $9B55  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $9B59  D6 CF 9A                   JUMP_abs               $9ACF
 >$9B5C  A0 0F 00                   BYTE_LOADL_far         $000F
  $9B5F  B3                         PUSHL
  $9B60  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $9B63  B3                         PUSHL
  $9B64  3B                         PUSH_quick   ; inline operand = 11
  $9B65  E9 89 9A 06                CALL_abs_imm1          $9A89 (add_stat_bonus) {bytecode}, $06
 >$9B69  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $9B6C  B3                         PUSHL
  $9B6D  A0 0F 00                   BYTE_LOADL_far         $000F
  $9B70  B3                         PUSHL
  $9B71  3B                         PUSH_quick   ; inline operand = 11
  $9B72  E9 43 9A 06                CALL_abs_imm1          $9A43 (draw_reward_msg) {bytecode}, $06
  $9B76  CF                         RETURN
 >$9B77  8D 40                      BYTE_PUSH_imm1         +64
  $9B79  0B                         LOADL_quick   ; inline operand = 11
  $9B7A  72                         ADD_qimm   ; inline operand = 2
  $9B7B  B4                         POPR
  $9B7C  B3                         PUSHL
  $9B7D  D3                         BYTE_DEREF
  $9B7E  DB                         OR
  $9B7F  D4                         BYTE_POPSTORE
  $9B80  D6 69 9B                   JUMP_abs               $9B69

; ============================================================
; sub $9B83   (frame_off=+0, body @ $9B88)
; ============================================================
  $9B88  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9B8B  8D 40                      BYTE_PUSH_imm1         +64
  $9B8D  0C                         LOADL_quick   ; inline operand = 12
  $9B8E  77                         ADD_qimm   ; inline operand = 7
  $9B8F  B4                         POPR
  $9B90  B3                         PUSHL
  $9B91  D3                         BYTE_DEREF
  $9B92  DB                         OR
  $9B93  D4                         BYTE_POPSTORE
  $9B94  8E 2D AA                   PUSH_imm2              $AA2D (msg_we_will_no_longer_fear)
  $9B97  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $9B9B  AC 2A 9A                   CALL_abs               $9A2A (confirm_or_blink) {bytecode}
  $9B9E  CF                         RETURN

; ============================================================
; sub $9B9F   (frame_off=+0, body @ $9BA4)
; ============================================================
  $9BA4  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9BA7  0C                         LOADL_quick   ; inline operand = 12
  $9BA8  76                         ADD_qimm   ; inline operand = 6
  $9BA9  B3                         PUSHL
  $9BAA  89 64                      BYTE_LOADL_imm1        +100
  $9BAC  D4                         BYTE_POPSTORE
  $9BAD  0C                         LOADL_quick   ; inline operand = 12
  $9BAE  B0                         DEREF
  $9BAF  76                         ADD_qimm   ; inline operand = 6
  $9BB0  B3                         PUSHL
  $9BB1  89 64                      BYTE_LOADL_imm1        +100
  $9BB3  D4                         BYTE_POPSTORE
  $9BB4  8E 4E AA                   PUSH_imm2              $AA4E
  $9BB7  E9 9D C6 02                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $02
  $9BBB  AC 2A 9A                   CALL_abs               $9A2A (confirm_or_blink) {bytecode}
  $9BBE  CF                         RETURN

; ============================================================
; sub $9BBF   (frame_off=-3, body @ $9BC4)
; ============================================================
 >$9BC4  8D 10                      BYTE_PUSH_imm1         +16
  $9BC6  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9BCA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9BCD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9BD0  B3                         PUSHL
  $9BD1  41                         LOADL_qimm   ; inline operand = 1
  $9BD2  B4                         POPR
  $9BD3  BD                         LSHIFT
  $9BD4  A6 4E 78                   LOADR_abs              $784E
  $9BD7  DA                         AND
  $9BD8  D8 C4 9B                   JUMPF_abs              $9BC4
  $9BDB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9BDE  CF                         RETURN

; ============================================================
; sub $9BDF   (frame_off=-10, body @ $9BE4)
; ============================================================
  $9BE4  62                         PUSH_qimm   ; inline operand = 2
  $9BE5  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $9BE9  8E 79 AA                   PUSH_imm2              $AA79
  $9BEC  65                         PUSH_qimm   ; inline operand = 5
  $9BED  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $9BF1  89 1C                      BYTE_LOADL_imm1        +28
  $9BF3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9BF6  0C                         LOADL_quick   ; inline operand = 12
  $9BF7  8C F4 A7                   LOADR_imm2             $A7F4
  $9BFA  BC                         SUB
  $9BFB  8B 1A                      BYTE_LOADR_imm1        +26
  $9BFD  B8                         UDIV
  $9BFE  5E                         LOADR_qimm   ; inline operand = 14
  $9BFF  C1                         CMPNE
  $9C00  D8 08 9C                   JUMPF_abs              $9C08
  $9C03  0C                         LOADL_quick   ; inline operand = 12
  $9C04  D3                         BYTE_DEREF
  $9C05  D6 09 9C                   JUMP_abs               $9C09
 >$9C08  40                         LOADL_qimm   ; inline operand = 0
 >$9C09  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $9C0C  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9C0F  55                         LOADR_qimm   ; inline operand = 5
  $9C10  C0                         CMPEQ
  $9C11  D8 1B 9C                   JUMPF_abs              $9C1B
  $9C14  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9C17  D1                         DEC
  $9C18  A2 F8 FF                   BYTE_STORE_far         $FFF8
 >$9C1B  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9C1E  8B 23                      BYTE_LOADR_imm1        +35
  $9C20  B5                         MULT
  $9C21  8C BE BD                   LOADR_imm2             $BDBE
  $9C24  BB                         ADD
  $9C25  85 FB                      STORE_near             $FB
  $9C27  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9C2A  8B 23                      BYTE_LOADR_imm1        +35
  $9C2C  B5                         MULT
  $9C2D  8C 6D BE                   LOADR_imm2             $BE6D
  $9C30  BB                         ADD
  $9C31  85 F9                      STORE_near             $F9
  $9C33  4A                         LOADL_qimm   ; inline operand = 10
  $9C34  D6 9C 9C                   JUMP_abs               $9C9C
 >$9C37  4C                         LOADL_qimm   ; inline operand = 12
  $9C38  D6 8C 9C                   JUMP_abs               $9C8C
 >$9C3B  61                         PUSH_qimm   ; inline operand = 1
  $9C3C  DE F7 FF                   LEAL_far               $FFF7
  $9C3F  B3                         PUSHL
  $9C40  87 FB                      PUSH_near              $FB
  $9C42  8E F5 00                   PUSH_imm2              $00F5
  $9C45  62                         PUSH_qimm   ; inline operand = 2
  $9C46  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9C4A  61                         PUSH_qimm   ; inline operand = 1
  $9C4B  DE F6 FF                   LEAL_far               $FFF6
  $9C4E  B3                         PUSHL
  $9C4F  87 F9                      PUSH_near              $F9
  $9C51  8E F5 00                   PUSH_imm2              $00F5
  $9C54  62                         PUSH_qimm   ; inline operand = 2
  $9C55  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9C59  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $9C5C  B3                         PUSHL
  $9C5D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $9C60  B3                         PUSHL
  $9C61  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9C64  53                         LOADR_qimm   ; inline operand = 3
  $9C65  BD                         LSHIFT
  $9C66  D1                         DEC
  $9C67  B3                         PUSHL
  $9C68  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C6B  53                         LOADR_qimm   ; inline operand = 3
  $9C6C  BD                         LSHIFT
  $9C6D  B3                         PUSHL
  $9C6E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9C71  B3                         PUSHL
  $9C72  69                         PUSH_qimm   ; inline operand = 9
  $9C73  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $9C77  81 FB                      LOADL_near             $FB
  $9C79  D0                         INC
  $9C7A  85 FB                      STORE_near             $FB
  $9C7C  81 F9                      LOADL_near             $F9
  $9C7E  D0                         INC
  $9C7F  85 F9                      STORE_near             $F9
  $9C81  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9C84  D0                         INC
  $9C85  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9C88  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C8B  D0                         INC
 >$9C8C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9C8F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C92  8B 13                      BYTE_LOADR_imm1        +19
  $9C94  C6                         UCMPLT
  $9C95  D7 3B 9C                   JUMPT_abs              $9C3B
  $9C98  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9C9B  D0                         INC
 >$9C9C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9C9F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9CA2  5F                         LOADR_qimm   ; inline operand = 15
  $9CA3  C6                         UCMPLT
  $9CA4  D7 37 9C                   JUMPT_abs              $9C37
  $9CA7  CF                         RETURN

; ============================================================
; sub $9CA8   (frame_off=-4, body @ $9CAD)
; ============================================================
  $9CAD  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $9CB0  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
  $9CB4  60                         PUSH_qimm   ; inline operand = 0
  $9CB5  68                         PUSH_qimm   ; inline operand = 8
  $9CB6  66                         PUSH_qimm   ; inline operand = 6
  $9CB7  8E 6F AB                   PUSH_imm2              $AB6F
  $9CBA  8E E0 00                   PUSH_imm2              $00E0
  $9CBD  62                         PUSH_qimm   ; inline operand = 2
  $9CBE  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9CC2  AC BF 9B                   CALL_abs               $9BBF (pick_random_unrevealed_event) {bytecode}
  $9CC5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9CC8  8B 1A                      BYTE_LOADR_imm1        +26
  $9CCA  B5                         MULT
  $9CCB  8C F4 A7                   LOADR_imm2             $A7F4
  $9CCE  BB                         ADD
  $9CCF  2A                         STORE_quick   ; inline operand = 10
  $9CD0  6F                         PUSH_qimm   ; inline operand = 15
  $9CD1  67                         PUSH_qimm   ; inline operand = 7
  $9CD2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $9CD6  60                         PUSH_qimm   ; inline operand = 0
  $9CD7  0C                         LOADL_quick   ; inline operand = 12
  $9CD8  B0                         DEREF
  $9CD9  B3                         PUSHL
  $9CDA  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9CDE  B3                         PUSHL
  $9CDF  8E 81 AA                   PUSH_imm2              $AA81 (msg_master_we_ve_taken)
  $9CE2  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9CE6  0A                         LOADL_quick   ; inline operand = 10
  $9CE7  72                         ADD_qimm   ; inline operand = 2
  $9CE8  B3                         PUSHL
  $9CE9  8E 97 AA                   PUSH_imm2              $AA97 (msg_c1_c0_as_war_spoils)
  $9CEC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9CF0  3A                         PUSH_quick   ; inline operand = 10
  $9CF1  E9 DF 9B 02                CALL_abs_imm1          $9BDF (draw_event_illustration) {bytecode}, $02
  $9CF5  AC 2A 9A                   CALL_abs               $9A2A (confirm_or_blink) {bytecode}
  $9CF8  63                         PUSH_qimm   ; inline operand = 3
  $9CF9  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $9CFD  8D 23                      BYTE_PUSH_imm1         +35
  $9CFF  8D 1C                      BYTE_PUSH_imm1         +28
  $9D01  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $9D05  8E FD AB                   PUSH_imm2              $ABFD
  $9D08  8E E0 00                   PUSH_imm2              $00E0
  $9D0B  62                         PUSH_qimm   ; inline operand = 2
  $9D0C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $9D10  60                         PUSH_qimm   ; inline operand = 0
  $9D11  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $9D15  0A                         LOADL_quick   ; inline operand = 10
  $9D16  D3                         BYTE_DEREF
  $9D17  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9D1A  D5 00 00 06 00 37 9D 2D 9D 2D 9D 2D ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 0=>$9D2D 1=>$9D2D 2=>$9D2D 3=>$9D2D 4=>$9D48 5=>$9D50 default=>$9D37
 >$9D2D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9D30  B3                         PUSHL
  $9D31  3A                         PUSH_quick   ; inline operand = 10
  $9D32  3C                         PUSH_quick   ; inline operand = 12
  $9D33  E9 B4 9A 06                CALL_abs_imm1          $9AB4 (run_reward_ceremony) {bytecode}, $06
 >$9D37  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9D3A  B3                         PUSHL
  $9D3B  41                         LOADL_qimm   ; inline operand = 1
  $9D3C  B4                         POPR
  $9D3D  BD                         LSHIFT
  $9D3E  CC                         COMPL
  $9D3F  CD                         SWAP
  $9D40  A4 4E 78                   LOADL_abs              $784E
  $9D43  DA                         AND
  $9D44  A8 4E 78                   STORE_abs              $784E
  $9D47  CF                         RETURN
 >$9D48  3C                         PUSH_quick   ; inline operand = 12
  $9D49  E9 83 9B 02                CALL_abs_imm1          $9B83 (grant_special_status) {bytecode}, $02
  $9D4D  D6 37 9D                   JUMP_abs               $9D37
 >$9D50  3C                         PUSH_quick   ; inline operand = 12
  $9D51  E9 9F 9B 02                CALL_abs_imm1          $9B9F (maximize_officer_support) {bytecode}, $02
  $9D55  D6 37 9D                   JUMP_abs               $9D37

; ============================================================
; sub $9D58   (frame_off=-3, body @ $9D5D)
; ============================================================
  $9D5D  40                         LOADL_qimm   ; inline operand = 0
  $9D5E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9D61  0C                         LOADL_quick   ; inline operand = 12
  $9D62  72                         ADD_qimm   ; inline operand = 2
  $9D63  D6 6F 9D                   JUMP_abs               $9D6F
 >$9D66  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9D69  D0                         INC
  $9D6A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9D6D  81 FD                      LOADL_near             $FD
 >$9D6F  B0                         DEREF
  $9D70  85 FD                      STORE_near             $FD
  $9D72  81 FD                      LOADL_near             $FD
  $9D74  D7 66 9D                   JUMPT_abs              $9D66
  $9D77  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9D7A  CF                         RETURN

; ============================================================
; sub $9D7B   (frame_off=-2, body @ $9D80)
; ============================================================
  $9D80  A5 50 78                   BYTE_LOADL_abs         $7850 (unify_progress)
  $9D83  8B 10                      BYTE_LOADR_imm1        +16
  $9D85  C0                         CMPEQ
  $9D86  D8 8A 9D                   JUMPF_abs              $9D8A
  $9D89  CF                         RETURN
 >$9D8A  3C                         PUSH_quick   ; inline operand = 12
  $9D8B  E9 58 9D 02                CALL_abs_imm1          $9D58 (count_province_officers) {bytecode}, $02
  $9D8F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9D92  0D                         LOADL_quick   ; inline operand = 13
  $9D93  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9D96  BC                         SUB
  $9D97  8B 19                      BYTE_LOADR_imm1        +25
  $9D99  B8                         UDIV
  $9D9A  59                         LOADR_qimm   ; inline operand = 9
  $9D9B  C0                         CMPEQ
  $9D9C  D8 A3 9D                   JUMPF_abs              $9DA3
  $9D9F  42                         LOADL_qimm   ; inline operand = 2
  $9DA0  D6 BC 9D                   JUMP_abs               $9DBC
 >$9DA3  A5 50 78                   BYTE_LOADL_abs         $7850 (unify_progress)
  $9DA6  56                         LOADR_qimm   ; inline operand = 6
  $9DA7  B5                         MULT
  $9DA8  74                         ADD_qimm   ; inline operand = 4
  $9DA9  B3                         PUSHL
  $9DAA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9DAD  B4                         POPR
  $9DAE  C9                         UCMPGE
  $9DAF  D8 BB 9D                   JUMPF_abs              $9DBB
  $9DB2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9DB5  D1                         DEC
  $9DB6  53                         LOADR_qimm   ; inline operand = 3
  $9DB7  BA                         UMOD
  $9DB8  D6 BC 9D                   JUMP_abs               $9DBC
 >$9DBB  43                         LOADL_qimm   ; inline operand = 3
 >$9DBC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9DBF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9DC2  8C AE AA                   LOADR_imm2             $AAAE
  $9DC5  BB                         ADD
  $9DC6  D3                         BYTE_DEREF
  $9DC7  B3                         PUSHL
  $9DC8  8D 64                      BYTE_PUSH_imm1         +100
  $9DCA  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9DCE  B4                         POPR
  $9DCF  C6                         UCMPLT
  $9DD0  D8 D7 9D                   JUMPF_abs              $9DD7
  $9DD3  41                         LOADL_qimm   ; inline operand = 1
  $9DD4  D6 D8 9D                   JUMP_abs               $9DD8
 >$9DD7  40                         LOADL_qimm   ; inline operand = 0
 >$9DD8  D8 E7 9D                   JUMPF_abs              $9DE7
  $9DDB  3C                         PUSH_quick   ; inline operand = 12
  $9DDC  E9 A8 9C 02                CALL_abs_imm1          $9CA8 (run_special_event) {bytecode}, $02
  $9DE0  A5 50 78                   BYTE_LOADL_abs         $7850 (unify_progress)
  $9DE3  D0                         INC
  $9DE4  A9 50 78                   BYTE_STORE_abs         $7850 (unify_progress)
 >$9DE7  CF                         RETURN

; ============================================================
; sub $9DE8   (frame_off=-4, body @ $9DED)
; ============================================================
  $9DED  40                         LOADL_qimm   ; inline operand = 0
  $9DEE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9DF1  40                         LOADL_qimm   ; inline operand = 0
  $9DF2  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9DF5  40                         LOADL_qimm   ; inline operand = 0
  $9DF6  2A                         STORE_quick   ; inline operand = 10
  $9DF7  0C                         LOADL_quick   ; inline operand = 12
  $9DF8  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9DFB  BC                         SUB
  $9DFC  8B 22                      BYTE_LOADR_imm1        +34
  $9DFE  B8                         UDIV
  $9DFF  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9E02  8A 31 60                   LOADL_imm2             $6031 (officer_array)
  $9E05  2A                         STORE_quick   ; inline operand = 10
  $9E06  40                         LOADL_qimm   ; inline operand = 0
  $9E07  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9E0A  D6 42 9E                   JUMP_abs               $9E42
 >$9E0D  0A                         LOADL_quick   ; inline operand = 10
  $9E0E  8F 13                      BYTE_ADD_imm1          +19
  $9E10  B0                         DEREF
  $9E11  8B FF                      BYTE_LOADR_imm1        -1
  $9E13  C1                         CMPNE
  $9E14  D8 34 9E                   JUMPF_abs              $9E34
  $9E17  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9E1A  B3                         PUSHL
  $9E1B  0A                         LOADL_quick   ; inline operand = 10
  $9E1C  7A                         ADD_qimm   ; inline operand = 10
  $9E1D  D3                         BYTE_DEREF
  $9E1E  B4                         POPR
  $9E1F  C0                         CMPEQ
  $9E20  D8 34 9E                   JUMPF_abs              $9E34
  $9E23  8E D9 00                   PUSH_imm2              $00D9
  $9E26  0A                         LOADL_quick   ; inline operand = 10
  $9E27  72                         ADD_qimm   ; inline operand = 2
  $9E28  B4                         POPR
  $9E29  B3                         PUSHL
  $9E2A  D3                         BYTE_DEREF
  $9E2B  DA                         AND
  $9E2C  D4                         BYTE_POPSTORE
  $9E2D  0A                         LOADL_quick   ; inline operand = 10
  $9E2E  7A                         ADD_qimm   ; inline operand = 10
  $9E2F  B3                         PUSHL
  $9E30  8A FF 00                   LOADL_imm2             $00FF
  $9E33  D4                         BYTE_POPSTORE
 >$9E34  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9E37  D0                         INC
  $9E38  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9E3B  D1                         DEC
  $9E3C  0A                         LOADL_quick   ; inline operand = 10
  $9E3D  8F 15                      BYTE_ADD_imm1          +21
  $9E3F  2A                         STORE_quick   ; inline operand = 10
  $9E40  8F EB                      BYTE_ADD_imm1          -21
 >$9E42  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9E45  8C D7 00                   LOADR_imm2             $00D7
  $9E48  C6                         UCMPLT
  $9E49  D7 0D 9E                   JUMPT_abs              $9E0D
  $9E4C  CF                         RETURN

; ============================================================
; sub $9E4D   (frame_off=-7, body @ $9E52)
; ============================================================
  $9E52  40                         LOADL_qimm   ; inline operand = 0
  $9E53  2B                         STORE_quick   ; inline operand = 11
  $9E54  40                         LOADL_qimm   ; inline operand = 0
  $9E55  2A                         STORE_quick   ; inline operand = 10
  $9E56  40                         LOADL_qimm   ; inline operand = 0
  $9E57  29                         STORE_quick   ; inline operand = 9
  $9E58  40                         LOADL_qimm   ; inline operand = 0
  $9E59  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9E5C  3C                         PUSH_quick   ; inline operand = 12
  $9E5D  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $9E61  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9E64  0C                         LOADL_quick   ; inline operand = 12
  $9E65  72                         ADD_qimm   ; inline operand = 2
  $9E66  D6 1D 9F                   JUMP_abs               $9F1D
 >$9E69  09                         LOADL_quick   ; inline operand = 9
  $9E6A  7F                         ADD_qimm   ; inline operand = 15
  $9E6B  D3                         BYTE_DEREF
  $9E6C  8C FF 00                   LOADR_imm2             $00FF
  $9E6F  C1                         CMPNE
  $9E70  D8 77 9E                   JUMPF_abs              $9E77
  $9E73  41                         LOADL_qimm   ; inline operand = 1
  $9E74  D6 78 9E                   JUMP_abs               $9E78
 >$9E77  40                         LOADL_qimm   ; inline operand = 0
 >$9E78  D7 1C 9F                   JUMPT_abs              $9F1C
  $9E7B  09                         LOADL_quick   ; inline operand = 9
  $9E7C  72                         ADD_qimm   ; inline operand = 2
  $9E7D  B0                         DEREF
  $9E7E  2B                         STORE_quick   ; inline operand = 11
  $9E7F  3C                         PUSH_quick   ; inline operand = 12
  $9E80  3B                         PUSH_quick   ; inline operand = 11
  $9E81  8E C9 A7                   PUSH_imm2              $A7C9
  $9E84  8E E0 00                   PUSH_imm2              $00E0
  $9E87  62                         PUSH_qimm   ; inline operand = 2
  $9E88  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9E8C  0B                         LOADL_quick   ; inline operand = 11
  $9E8D  B0                         DEREF
  $9E8E  D6 17 9F                   JUMP_abs               $9F17
 >$9E91  0B                         LOADL_quick   ; inline operand = 11
  $9E92  B0                         DEREF
  $9E93  2A                         STORE_quick   ; inline operand = 10
  $9E94  3C                         PUSH_quick   ; inline operand = 12
  $9E95  3B                         PUSH_quick   ; inline operand = 11
  $9E96  8E C9 A7                   PUSH_imm2              $A7C9
  $9E99  8E E0 00                   PUSH_imm2              $00E0
  $9E9C  62                         PUSH_qimm   ; inline operand = 2
  $9E9D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9EA1  6A                         PUSH_qimm   ; inline operand = 10
  $9EA2  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9EA6  8F 14                      BYTE_ADD_imm1          +20
  $9EA8  B3                         PUSHL
  $9EA9  0B                         LOADL_quick   ; inline operand = 11
  $9EAA  78                         ADD_qimm   ; inline operand = 8
  $9EAB  D3                         BYTE_DEREF
  $9EAC  B4                         POPR
  $9EAD  C6                         UCMPLT
  $9EAE  D8 16 9F                   JUMPF_abs              $9F16
  $9EB1  3B                         PUSH_quick   ; inline operand = 11
  $9EB2  39                         PUSH_quick   ; inline operand = 9
  $9EB3  8E C1 AA                   PUSH_imm2              $AAC1
  $9EB6  8E E0 00                   PUSH_imm2              $00E0
  $9EB9  62                         PUSH_qimm   ; inline operand = 2
  $9EBA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9EBE  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9EC1  D8 F2 9E                   JUMPF_abs              $9EF2
  $9EC4  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9EC7  60                         PUSH_qimm   ; inline operand = 0
  $9EC8  0C                         LOADL_quick   ; inline operand = 12
  $9EC9  B0                         DEREF
  $9ECA  B3                         PUSHL
  $9ECB  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9ECF  B3                         PUSHL
  $9ED0  8E B2 AA                   PUSH_imm2              $AAB2 (msg_c1_master)
  $9ED3  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9ED7  09                         LOADL_quick   ; inline operand = 9
  $9ED8  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9EDB  BC                         SUB
  $9EDC  8B 19                      BYTE_LOADR_imm1        +25
  $9EDE  B8                         UDIV
  $9EDF  D0                         INC
  $9EE0  B3                         PUSHL
  $9EE1  60                         PUSH_qimm   ; inline operand = 0
  $9EE2  3B                         PUSH_quick   ; inline operand = 11
  $9EE3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9EE7  B3                         PUSHL
  $9EE8  8E C2 AA                   PUSH_imm2              $AAC2 (msg_of_province_has_become_a)
  $9EEB  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $9EEF  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$9EF2  3B                         PUSH_quick   ; inline operand = 11
  $9EF3  39                         PUSH_quick   ; inline operand = 9
  $9EF4  8E 09 A9                   PUSH_imm2              $A909
  $9EF7  8E E0 00                   PUSH_imm2              $00E0
  $9EFA  62                         PUSH_qimm   ; inline operand = 2
  $9EFB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9EFF  B3                         PUSHL
  $9F00  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9F04  D2                         LSHIFT1
  $9F05  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $9F08  BB                         ADD
  $9F09  B0                         DEREF
  $9F0A  B3                         PUSHL
  $9F0B  8E 84 A7                   PUSH_imm2              $A784
  $9F0E  8E E0 00                   PUSH_imm2              $00E0
  $9F11  62                         PUSH_qimm   ; inline operand = 2
  $9F12  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$9F16  0A                         LOADL_quick   ; inline operand = 10
 >$9F17  2B                         STORE_quick   ; inline operand = 11
  $9F18  0B                         LOADL_quick   ; inline operand = 11
  $9F19  D7 91 9E                   JUMPT_abs              $9E91
 >$9F1C  09                         LOADL_quick   ; inline operand = 9
 >$9F1D  B0                         DEREF
  $9F1E  29                         STORE_quick   ; inline operand = 9
  $9F1F  09                         LOADL_quick   ; inline operand = 9
  $9F20  D7 69 9E                   JUMPT_abs              $9E69
  $9F23  CF                         RETURN

; ============================================================
; sub $9F24   (frame_off=-8, body @ $9F29)
; ============================================================
  $9F29  40                         LOADL_qimm   ; inline operand = 0
  $9F2A  2B                         STORE_quick   ; inline operand = 11
  $9F2B  40                         LOADL_qimm   ; inline operand = 0
  $9F2C  2A                         STORE_quick   ; inline operand = 10
  $9F2D  40                         LOADL_qimm   ; inline operand = 0
  $9F2E  29                         STORE_quick   ; inline operand = 9
  $9F2F  40                         LOADL_qimm   ; inline operand = 0
  $9F30  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9F33  40                         LOADL_qimm   ; inline operand = 0
  $9F34  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $9F37  40                         LOADL_qimm   ; inline operand = 0
  $9F38  29                         STORE_quick   ; inline operand = 9
  $9F39  40                         LOADL_qimm   ; inline operand = 0
  $9F3A  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9F3D  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $9F40  D6 71 9F                   JUMP_abs               $9F71
 >$9F43  60                         PUSH_qimm   ; inline operand = 0
  $9F44  3C                         PUSH_quick   ; inline operand = 12
  $9F45  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9F49  B3                         PUSHL
  $9F4A  60                         PUSH_qimm   ; inline operand = 0
  $9F4B  3A                         PUSH_quick   ; inline operand = 10
  $9F4C  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9F50  B4                         POPR
  $9F51  DA                         AND
  $9F52  D8 6F 9F                   JUMPF_abs              $9F6F
  $9F55  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9F58  B3                         PUSHL
  $9F59  62                         PUSH_qimm   ; inline operand = 2
  $9F5A  3A                         PUSH_quick   ; inline operand = 10
  $9F5B  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $9F5F  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $9F62  B4                         POPR
  $9F63  C8                         UCMPGT
  $9F64  D8 6F 9F                   JUMPF_abs              $9F6F
  $9F67  0A                         LOADL_quick   ; inline operand = 10
  $9F68  29                         STORE_quick   ; inline operand = 9
  $9F69  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9F6C  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$9F6F  0B                         LOADL_quick   ; inline operand = 11
  $9F70  72                         ADD_qimm   ; inline operand = 2
 >$9F71  2B                         STORE_quick   ; inline operand = 11
  $9F72  0B                         LOADL_quick   ; inline operand = 11
  $9F73  B0                         DEREF
  $9F74  2A                         STORE_quick   ; inline operand = 10
  $9F75  D7 43 9F                   JUMPT_abs              $9F43
  $9F78  09                         LOADL_quick   ; inline operand = 9
  $9F79  D8 7E 9F                   JUMPF_abs              $9F7E
  $9F7C  09                         LOADL_quick   ; inline operand = 9
  $9F7D  CF                         RETURN
 >$9F7E  40                         LOADL_qimm   ; inline operand = 0
  $9F7F  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9F82  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $9F85  D6 BE 9F                   JUMP_abs               $9FBE
 >$9F88  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9F8B  B3                         PUSHL
  $9F8C  3C                         PUSH_quick   ; inline operand = 12
  $9F8D  3A                         PUSH_quick   ; inline operand = 10
  $9F8E  8E 98 B9                   PUSH_imm2              $B998
  $9F91  8E E0 00                   PUSH_imm2              $00E0
  $9F94  62                         PUSH_qimm   ; inline operand = 2
  $9F95  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9F99  51                         LOADR_qimm   ; inline operand = 1
  $9F9A  BE                         URSHIFT
  $9F9B  B3                         PUSHL
  $9F9C  3A                         PUSH_quick   ; inline operand = 10
  $9F9D  8E 98 B6                   PUSH_imm2              $B698
  $9FA0  8E E0 00                   PUSH_imm2              $00E0
  $9FA3  62                         PUSH_qimm   ; inline operand = 2
  $9FA4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9FA8  8F 32                      BYTE_ADD_imm1          +50
  $9FAA  B4                         POPR
  $9FAB  BC                         SUB
  $9FAC  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $9FAF  B4                         POPR
  $9FB0  C8                         UCMPGT
  $9FB1  D8 BC 9F                   JUMPF_abs              $9FBC
  $9FB4  0A                         LOADL_quick   ; inline operand = 10
  $9FB5  29                         STORE_quick   ; inline operand = 9
  $9FB6  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9FB9  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$9FBC  0B                         LOADL_quick   ; inline operand = 11
  $9FBD  72                         ADD_qimm   ; inline operand = 2
 >$9FBE  2B                         STORE_quick   ; inline operand = 11
  $9FBF  0B                         LOADL_quick   ; inline operand = 11
  $9FC0  B0                         DEREF
  $9FC1  2A                         STORE_quick   ; inline operand = 10
  $9FC2  D7 88 9F                   JUMPT_abs              $9F88
  $9FC5  09                         LOADL_quick   ; inline operand = 9
  $9FC6  CF                         RETURN

; ============================================================
; sub $9FC7   (frame_off=-3, body @ $9FCC)
; ============================================================
  $9FCC  40                         LOADL_qimm   ; inline operand = 0
  $9FCD  85 FD                      STORE_near             $FD
  $9FCF  40                         LOADL_qimm   ; inline operand = 0
  $9FD0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9FD3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9FD6  D2                         LSHIFT1
  $9FD7  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $9FDA  BB                         ADD
  $9FDB  B0                         DEREF
  $9FDC  1D                         LOADR_quick   ; inline operand = 13
  $9FDD  C0                         CMPEQ
  $9FDE  D8 0D A0                   JUMPF_abs              $A00D
  $9FE1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9FE4  8C B5 7E                   LOADR_imm2             $7EB5
  $9FE7  BB                         ADD
  $9FE8  D3                         BYTE_DEREF
  $9FE9  8B 19                      BYTE_LOADR_imm1        +25
  $9FEB  B5                         MULT
  $9FEC  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9FEF  BB                         ADD
  $9FF0  85 FD                      STORE_near             $FD
  $9FF2  8E FB 00                   PUSH_imm2              $00FB
  $9FF5  81 FD                      LOADL_near             $FD
  $9FF7  8F 10                      BYTE_ADD_imm1          +16
  $9FF9  B4                         POPR
  $9FFA  B3                         PUSHL
  $9FFB  D3                         BYTE_DEREF
  $9FFC  DA                         AND
  $9FFD  D4                         BYTE_POPSTORE
  $9FFE  81 FD                      LOADL_near             $FD

