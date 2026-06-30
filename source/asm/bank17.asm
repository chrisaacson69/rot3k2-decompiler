VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 17
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 17: found 67 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  61                         PUSH_qimm   ; inline operand = 1
  $8009  8E 7A A5                   PUSH_imm2              $A57A
  $800C  8E E0 00                   PUSH_imm2              $00E0
  $800F  62                         PUSH_qimm   ; inline operand = 2
  $8010  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8014  CF                         RETURN

; ============================================================
; sub $8015   (frame_off=+0, body @ $801A)
; ============================================================
  $801A  3E                         PUSH_quick   ; inline operand = 14
  $801B  3D                         PUSH_quick   ; inline operand = 13
  $801C  3C                         PUSH_quick   ; inline operand = 12
  $801D  8E 4E A2                   PUSH_imm2              $A24E
  $8020  8E E0 00                   PUSH_imm2              $00E0
  $8023  62                         PUSH_qimm   ; inline operand = 2
  $8024  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8028  CF                         RETURN

; ============================================================
; sub $8029   (frame_off=+0, body @ $802E)
; ============================================================
  $802E  A0 0F 00                   BYTE_LOADL_far         $000F
  $8031  B3                         PUSHL
  $8032  A0 0D 00                   BYTE_LOADL_far         $000D
  $8035  B3                         PUSHL
  $8036  A0 0B 00                   BYTE_LOADL_far         $000B
  $8039  B3                         PUSHL
  $803A  8E 6F AB                   PUSH_imm2              $AB6F
  $803D  8E E0 00                   PUSH_imm2              $00E0
  $8040  62                         PUSH_qimm   ; inline operand = 2
  $8041  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8045  CF                         RETURN

; ============================================================
; sub $8046   (frame_off=-1, body @ $804B)
; ============================================================
  $804B  40                         LOADL_qimm   ; inline operand = 0
  $804C  D6 67 80                   JUMP_abs               $8067
 >$804F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8052  8C 10 7D                   LOADR_imm2             $7D10 (deploy_state)
  $8055  BB                         ADD
  $8056  B3                         PUSHL
  $8057  43                         LOADL_qimm   ; inline operand = 3
  $8058  D4                         BYTE_POPSTORE
  $8059  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $805C  8C 04 7D                   LOADR_imm2             $7D04
  $805F  BB                         ADD
  $8060  B3                         PUSHL
  $8061  40                         LOADL_qimm   ; inline operand = 0
  $8062  D4                         BYTE_POPSTORE
  $8063  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8066  D0                         INC
 >$8067  A2 FF FF                   BYTE_STORE_far         $FFFF
  $806A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $806D  5C                         LOADR_qimm   ; inline operand = 12
  $806E  C6                         UCMPLT
  $806F  D7 4F 80                   JUMPT_abs              $804F
  $8072  CF                         RETURN

; ============================================================
; sub $8073   (frame_off=-1, body @ $8078)
; ============================================================
  $8078  45                         LOADL_qimm   ; inline operand = 5
  $8079  A9 46 78                   BYTE_STORE_abs         $7846 (msg_speed)
  $807C  40                         LOADL_qimm   ; inline operand = 0
  $807D  D6 90 80                   JUMP_abs               $8090
 >$8080  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8083  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $8086  BB                         ADD
  $8087  B3                         PUSHL
  $8088  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $808B  D4                         BYTE_POPSTORE
  $808C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $808F  D0                         INC
 >$8090  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8093  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8096  56                         LOADR_qimm   ; inline operand = 6
  $8097  C6                         UCMPLT
  $8098  D7 80 80                   JUMPT_abs              $8080
  $809B  CF                         RETURN

; ============================================================
; sub $809C   (frame_off=+0, body @ $80A1)
; ============================================================
  $80A1  AC 73 80                   CALL_abs               $8073 (init_skill_order) {bytecode}
  $80A4  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $80A7  40                         LOADL_qimm   ; inline operand = 0
  $80A8  A9 05 60                   BYTE_STORE_abs         $6005 (scenario)
  $80AB  40                         LOADL_qimm   ; inline operand = 0
  $80AC  A9 02 7D                   BYTE_STORE_abs         $7D02 (input_amount)
  $80AF  AC 46 80                   CALL_abs               $8046 (init_player_slots) {bytecode}
  $80B2  CF                         RETURN

; ============================================================
; sub $80B3   (frame_off=+0, body @ $80B8)
; ============================================================
  $80B8  8E A8 A4                   PUSH_imm2              $A4A8
  $80BB  8E E0 00                   PUSH_imm2              $00E0
  $80BE  62                         PUSH_qimm   ; inline operand = 2
  $80BF  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $80C3  CF                         RETURN

; ============================================================
; sub $80C4   (frame_off=-1, body @ $80C9)
; ============================================================
  $80C9  40                         LOADL_qimm   ; inline operand = 0
  $80CA  D6 0A 81                   JUMP_abs               $810A
 >$80CD  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $80D0  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $80D3  BB                         ADD
  $80D4  D3                         BYTE_DEREF
  $80D5  B3                         PUSHL
  $80D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80D9  8C 04 7D                   LOADR_imm2             $7D04
  $80DC  BB                         ADD
  $80DD  D3                         BYTE_DEREF
  $80DE  B4                         POPR
  $80DF  C0                         CMPEQ
  $80E0  D8 F4 80                   JUMPF_abs              $80F4
  $80E3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80E6  D0                         INC
  $80E7  A9 06 78                   BYTE_STORE_abs         $7806
  $80EA  A5 09 60                   BYTE_LOADL_abs         $6009 (active_officer_count)
  $80ED  D0                         INC
  $80EE  A9 09 60                   BYTE_STORE_abs         $6009 (active_officer_count)
  $80F1  D6 06 81                   JUMP_abs               $8106
 >$80F4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80F7  8C 04 7D                   LOADR_imm2             $7D04
  $80FA  BB                         ADD
  $80FB  D3                         BYTE_DEREF
  $80FC  8C F6 77                   LOADR_imm2             $77F6
  $80FF  BB                         ADD
  $8100  B3                         PUSHL
  $8101  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8104  D0                         INC
  $8105  D4                         BYTE_POPSTORE
 >$8106  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8109  D0                         INC
 >$810A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $810D  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $8110  B3                         PUSHL
  $8111  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8114  B4                         POPR
  $8115  C6                         UCMPLT
  $8116  D7 CD 80                   JUMPT_abs              $80CD
  $8119  CF                         RETURN

; ============================================================
; sub $811A   (frame_off=-7, body @ $811F)
; ============================================================
  $811F  8A AA 71                   LOADL_imm2             $71AA
  $8122  2A                         STORE_quick   ; inline operand = 10
  $8123  0A                         LOADL_quick   ; inline operand = 10
  $8124  8F 13                      BYTE_ADD_imm1          +19
  $8126  B0                         DEREF
  $8127  8B FF                      BYTE_LOADR_imm1        -1
  $8129  C0                         CMPEQ
  $812A  D8 33 81                   JUMPF_abs              $8133
  $812D  3A                         PUSH_quick   ; inline operand = 10
  $812E  40                         LOADL_qimm   ; inline operand = 0
  $812F  B1                         POPSTORE
  $8130  D6 37 81                   JUMP_abs               $8137
 >$8133  40                         LOADL_qimm   ; inline operand = 0
  $8134  A8 F5 77                   STORE_abs              $77F5 (free_officer_pool)
 >$8137  8A BF 71                   LOADL_imm2             $71BF
  $813A  2A                         STORE_quick   ; inline operand = 10
  $813B  3A                         PUSH_quick   ; inline operand = 10
  $813C  40                         LOADL_qimm   ; inline operand = 0
  $813D  B1                         POPSTORE
  $813E  A5 3A 7D                   BYTE_LOADL_abs         $7D3A (target_prov_idx)
  $8141  8B 19                      BYTE_LOADR_imm1        +25
  $8143  B5                         MULT
  $8144  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8147  BB                         ADD
  $8148  29                         STORE_quick   ; inline operand = 9
  $8149  39                         PUSH_quick   ; inline operand = 9
  $814A  40                         LOADL_qimm   ; inline operand = 0
  $814B  B1                         POPSTORE
  $814C  8A D2 73                   LOADL_imm2             $73D2
  $814F  2B                         STORE_quick   ; inline operand = 11
  $8150  3B                         PUSH_quick   ; inline operand = 11
  $8151  0A                         LOADL_quick   ; inline operand = 10
  $8152  B1                         POPSTORE
  $8153  0B                         LOADL_quick   ; inline operand = 11
  $8154  72                         ADD_qimm   ; inline operand = 2
  $8155  B3                         PUSHL
  $8156  09                         LOADL_quick   ; inline operand = 9
  $8157  B1                         POPSTORE
  $8158  09                         LOADL_quick   ; inline operand = 9
  $8159  7E                         ADD_qimm   ; inline operand = 14
  $815A  B3                         PUSHL
  $815B  4F                         LOADL_qimm   ; inline operand = 15
  $815C  D4                         BYTE_POPSTORE
  $815D  09                         LOADL_quick   ; inline operand = 9
  $815E  72                         ADD_qimm   ; inline operand = 2
  $815F  B3                         PUSHL
  $8160  0A                         LOADL_quick   ; inline operand = 10
  $8161  B1                         POPSTORE
  $8162  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $8165  8E 23 60                   PUSH_imm2              $6023
  $8168  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $816C  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $816F  8E 2A 60                   PUSH_imm2              $602A
  $8172  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $8176  A5 49 7D                   BYTE_LOADL_abs         $7D49
  $8179  B3                         PUSHL
  $817A  A5 4A 7D                   BYTE_LOADL_abs         $7D4A (cmd_aux_ruler)
  $817D  B4                         POPR
  $817E  B5                         MULT
  $817F  8B 65                      BYTE_LOADR_imm1        +101
  $8181  BA                         UMOD
  $8182  A9 1D 60                   BYTE_STORE_abs         $601D
  $8185  40                         LOADL_qimm   ; inline operand = 0
  $8186  D6 AE 81                   JUMP_abs               $81AE
 >$8189  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $818C  8C 1A 60                   LOADR_imm2             $601A
  $818F  BB                         ADD
  $8190  B3                         PUSHL
  $8191  8D 15                      BYTE_PUSH_imm1         +21
  $8193  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $8197  8F 50                      BYTE_ADD_imm1          +80
  $8199  D4                         BYTE_POPSTORE
  $819A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $819D  1A                         LOADR_quick   ; inline operand = 10
  $819E  BB                         ADD
  $819F  74                         ADD_qimm   ; inline operand = 4
  $81A0  B3                         PUSHL
  $81A1  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $81A4  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $81A7  BB                         ADD
  $81A8  D3                         BYTE_DEREF
  $81A9  D4                         BYTE_POPSTORE
  $81AA  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $81AD  D0                         INC
 >$81AE  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $81B1  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $81B4  53                         LOADR_qimm   ; inline operand = 3
  $81B5  C6                         UCMPLT
  $81B6  D7 89 81                   JUMPT_abs              $8189
  $81B9  0A                         LOADL_quick   ; inline operand = 10
  $81BA  77                         ADD_qimm   ; inline operand = 7
  $81BB  B3                         PUSHL
  $81BC  4F                         LOADL_qimm   ; inline operand = 15
  $81BD  D4                         BYTE_POPSTORE
  $81BE  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $81C1  B3                         PUSHL
  $81C2  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $81C5  B4                         POPR
  $81C6  BC                         SUB
  $81C7  72                         ADD_qimm   ; inline operand = 2
  $81C8  A9 20 60                   BYTE_STORE_abs         $6020
  $81CB  0A                         LOADL_quick   ; inline operand = 10
  $81CC  7C                         ADD_qimm   ; inline operand = 12
  $81CD  B3                         PUSHL
  $81CE  89 64                      BYTE_LOADL_imm1        +100
  $81D0  B1                         POPSTORE
  $81D1  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $81D4  A8 21 60                   STORE_abs              $6021
  $81D7  0A                         LOADL_quick   ; inline operand = 10
  $81D8  7E                         ADD_qimm   ; inline operand = 14
  $81D9  B3                         PUSHL
  $81DA  8A 88 13                   LOADL_imm2             $1388
  $81DD  B1                         POPSTORE
  $81DE  0A                         LOADL_quick   ; inline operand = 10
  $81DF  8F 10                      BYTE_ADD_imm1          +16
  $81E1  B3                         PUSHL
  $81E2  89 32                      BYTE_LOADL_imm1        +50
  $81E4  D4                         BYTE_POPSTORE
  $81E5  0B                         LOADL_quick   ; inline operand = 11
  $81E6  76                         ADD_qimm   ; inline operand = 6
  $81E7  B3                         PUSHL
  $81E8  89 32                      BYTE_LOADL_imm1        +50
  $81EA  D4                         BYTE_POPSTORE
  $81EB  09                         LOADL_quick   ; inline operand = 9
  $81EC  78                         ADD_qimm   ; inline operand = 8
  $81ED  B3                         PUSHL
  $81EE  8A D0 07                   LOADL_imm2             $07D0
  $81F1  B1                         POPSTORE
  $81F2  09                         LOADL_quick   ; inline operand = 9
  $81F3  7A                         ADD_qimm   ; inline operand = 10
  $81F4  B3                         PUSHL
  $81F5  8A C8 00                   LOADL_imm2             $00C8
  $81F8  B1                         POPSTORE
  $81F9  09                         LOADL_quick   ; inline operand = 9
  $81FA  8F 15                      BYTE_ADD_imm1          +21
  $81FC  B3                         PUSHL
  $81FD  89 41                      BYTE_LOADL_imm1        +65
  $81FF  D4                         BYTE_POPSTORE
  $8200  0A                         LOADL_quick   ; inline operand = 10
  $8201  8F 13                      BYTE_ADD_imm1          +19
  $8203  B3                         PUSHL
  $8204  89 FE                      BYTE_LOADL_imm1        -2
  $8206  B1                         POPSTORE
  $8207  CF                         RETURN

; ============================================================
; sub $8208   (frame_off=-2, body @ $820D)
; ============================================================
  $820D  40                         LOADL_qimm   ; inline operand = 0
  $820E  D6 2D 82                   JUMP_abs               $822D
 >$8211  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8214  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $8217  BB                         ADD
  $8218  D3                         BYTE_DEREF
  $8219  B3                         PUSHL
  $821A  0B                         LOADL_quick   ; inline operand = 11
  $821B  8C 04 7D                   LOADR_imm2             $7D04
  $821E  BB                         ADD
  $821F  D3                         BYTE_DEREF
  $8220  B4                         POPR
  $8221  C0                         CMPEQ
  $8222  D8 2B 82                   JUMPF_abs              $822B
  $8225  AC 1A 81                   CALL_abs               $811A (create_custom_ruler) {bytecode}
  $8228  D6 38 82                   JUMP_abs               $8238
 >$822B  0B                         LOADL_quick   ; inline operand = 11
  $822C  D0                         INC
 >$822D  2B                         STORE_quick   ; inline operand = 11
  $822E  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $8231  B3                         PUSHL
  $8232  0B                         LOADL_quick   ; inline operand = 11
  $8233  B4                         POPR
  $8234  C6                         UCMPLT
  $8235  D7 11 82                   JUMPT_abs              $8211
 >$8238  CF                         RETURN

; ============================================================
; sub $8239   (frame_off=-6, body @ $823E)
; ============================================================
  $823E  8A BF 71                   LOADL_imm2             $71BF
  $8241  29                         STORE_quick   ; inline operand = 9
  $8242  09                         LOADL_quick   ; inline operand = 9
  $8243  8F 13                      BYTE_ADD_imm1          +19
  $8245  B0                         DEREF
  $8246  2B                         STORE_quick   ; inline operand = 11
  $8247  09                         LOADL_quick   ; inline operand = 9
  $8248  8F 13                      BYTE_ADD_imm1          +19
  $824A  B3                         PUSHL
  $824B  A0 0B 00                   BYTE_LOADL_far         $000B
  $824E  B3                         PUSHL
  $824F  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $8252  B4                         POPR
  $8253  BB                         ADD
  $8254  D2                         LSHIFT1
  $8255  8C 12 BF                   LOADR_imm2             $BF12
  $8258  BB                         ADD
  $8259  B0                         DEREF
  $825A  B1                         POPSTORE
  $825B  A0 0B 00                   BYTE_LOADL_far         $000B
  $825E  8C 10 7D                   LOADR_imm2             $7D10 (deploy_state)
  $8261  BB                         ADD
  $8262  D3                         BYTE_DEREF
  $8263  51                         LOADR_qimm   ; inline operand = 1
  $8264  C0                         CMPEQ
  $8265  D8 6C 82                   JUMPF_abs              $826C
  $8268  41                         LOADL_qimm   ; inline operand = 1
  $8269  D6 6D 82                   JUMP_abs               $826D
 >$826C  40                         LOADL_qimm   ; inline operand = 0
 >$826D  B3                         PUSHL
  $826E  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $8272  09                         LOADL_quick   ; inline operand = 9
  $8273  8F 13                      BYTE_ADD_imm1          +19
  $8275  B0                         DEREF
  $8276  8B FE                      BYTE_LOADR_imm1        -2
  $8278  C0                         CMPEQ
  $8279  D8 97 82                   JUMPF_abs              $8297
  $827C  3E                         PUSH_quick   ; inline operand = 14
  $827D  3D                         PUSH_quick   ; inline operand = 13
  $827E  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8282  8E 34 9C                   PUSH_imm2              $9C34 (msg_new)
  $8285  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8289  0E                         LOADL_quick   ; inline operand = 14
  $828A  D0                         INC
  $828B  B3                         PUSHL
  $828C  3D                         PUSH_quick   ; inline operand = 13
  $828D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8291  8E 38 9C                   PUSH_imm2              $9C38
  $8294  D6 B7 82                   JUMP_abs               $82B7
 >$8297  3E                         PUSH_quick   ; inline operand = 14
  $8298  3D                         PUSH_quick   ; inline operand = 13
  $8299  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $829D  62                         PUSH_qimm   ; inline operand = 2
  $829E  39                         PUSH_quick   ; inline operand = 9
  $829F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $82A3  B3                         PUSHL
  $82A4  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $82A8  0E                         LOADL_quick   ; inline operand = 14
  $82A9  D0                         INC
  $82AA  B3                         PUSHL
  $82AB  3D                         PUSH_quick   ; inline operand = 13
  $82AC  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $82B0  63                         PUSH_qimm   ; inline operand = 3
  $82B1  39                         PUSH_quick   ; inline operand = 9
  $82B2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $82B6  B3                         PUSHL
 >$82B7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $82BB  60                         PUSH_qimm   ; inline operand = 0
  $82BC  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $82C0  09                         LOADL_quick   ; inline operand = 9
  $82C1  8F 13                      BYTE_ADD_imm1          +19
  $82C3  B3                         PUSHL
  $82C4  0B                         LOADL_quick   ; inline operand = 11
  $82C5  B1                         POPSTORE
  $82C6  CF                         RETURN

; ============================================================
; sub $82C7   (frame_off=-6, body @ $82CC)
; ============================================================
  $82CC  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $82CF  A0 0B 00                   BYTE_LOADL_far         $000B
  $82D2  D1                         DEC
  $82D3  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$82D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82D9  53                         LOADR_qimm   ; inline operand = 3
  $82DA  B9                         SMOD
  $82DB  59                         LOADR_qimm   ; inline operand = 9
  $82DC  B5                         MULT
  $82DD  75                         ADD_qimm   ; inline operand = 5
  $82DE  85 FD                      STORE_near             $FD
  $82E0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82E3  53                         LOADR_qimm   ; inline operand = 3
  $82E4  B8                         UDIV
  $82E5  52                         LOADR_qimm   ; inline operand = 2
  $82E6  B9                         SMOD
  $82E7  D2                         LSHIFT1
  $82E8  8F 17                      BYTE_ADD_imm1          +23
  $82EA  85 FB                      STORE_near             $FB
  $82EC  87 FB                      PUSH_near              $FB
  $82EE  87 FD                      PUSH_near              $FD
  $82F0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82F3  B3                         PUSHL
  $82F4  E9 39 82 06                CALL_abs_imm1          $8239 (draw_player_slot) {bytecode}, $06
  $82F8  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $82FB  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $82FE  BB                         ADD
  $82FF  D3                         BYTE_DEREF
  $8300  D1                         DEC
  $8301  B3                         PUSHL
  $8302  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8305  B4                         POPR
  $8306  C6                         UCMPLT
  $8307  D8 2D 83                   JUMPF_abs              $832D
  $830A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $830D  8C 0A 60                   LOADR_imm2             $600A
  $8310  BB                         ADD
  $8311  D3                         BYTE_DEREF
  $8312  5F                         LOADR_qimm   ; inline operand = 15
  $8313  DA                         AND
  $8314  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8317  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $831A  B3                         PUSHL
  $831B  87 FB                      PUSH_near              $FB
  $831D  81 FD                      LOADL_near             $FD
  $831F  8F FE                      BYTE_ADD_imm1          -2
  $8321  B3                         PUSHL
  $8322  8E FE B2                   PUSH_imm2              $B2FE
  $8325  8E F0 00                   PUSH_imm2              $00F0
  $8328  62                         PUSH_qimm   ; inline operand = 2
  $8329  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
 >$832D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8330  D0                         INC
  $8331  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8334  A0 0D 00                   BYTE_LOADL_far         $000D
  $8337  B3                         PUSHL
  $8338  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $833B  B4                         POPR
  $833C  C9                         UCMPGE
  $833D  D7 48 83                   JUMPT_abs              $8348
  $8340  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8343  56                         LOADR_qimm   ; inline operand = 6
  $8344  BA                         UMOD
  $8345  D7 D6 82                   JUMPT_abs              $82D6
 >$8348  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $834B  CF                         RETURN

; ============================================================
; sub $834C   (frame_off=-2, body @ $8351)
; ============================================================
 >$8351  AC C4 91                   CALL_abs               $91C4 (confirm_begin) {bytecode}
  $8354  D8 5B 83                   JUMPF_abs              $835B
  $8357  8A FF 00                   LOADL_imm2             $00FF
  $835A  CF                         RETURN
 >$835B  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $835E  44                         LOADL_qimm   ; inline operand = 4
  $835F  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $8362  8D 17                      BYTE_PUSH_imm1         +23
  $8364  64                         PUSH_qimm   ; inline operand = 4
  $8365  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8369  8E 3E 9C                   PUSH_imm2              $9C3E (msg_1_scenario_4_wars_2)
  $836C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8370  42                         LOADL_qimm   ; inline operand = 2
  $8371  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $8374  8D 16                      BYTE_PUSH_imm1         +22
  $8376  63                         PUSH_qimm   ; inline operand = 3
  $8377  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $837B  61                         PUSH_qimm   ; inline operand = 1
  $837C  63                         PUSH_qimm   ; inline operand = 3
  $837D  61                         PUSH_qimm   ; inline operand = 1
  $837E  6D                         PUSH_qimm   ; inline operand = 13
  $837F  8D 17                      BYTE_PUSH_imm1         +23
  $8381  63                         PUSH_qimm   ; inline operand = 3
  $8382  64                         PUSH_qimm   ; inline operand = 4
  $8383  8E 62 9C                   PUSH_imm2              $9C62 (msg_change_what)
  $8386  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $838A  2B                         STORE_quick   ; inline operand = 11
  $838B  0B                         LOADL_quick   ; inline operand = 11
  $838C  8B FF                      BYTE_LOADR_imm1        -1
  $838E  C1                         CMPNE
  $838F  D8 51 83                   JUMPF_abs              $8351
  $8392  0B                         LOADL_quick   ; inline operand = 11
  $8393  CF                         RETURN

; ============================================================
; sub $8394   (frame_off=-4, body @ $8399)
; ============================================================
  $8399  AC 46 80                   CALL_abs               $8046 (init_player_slots) {bytecode}
  $839C  AC B3 80                   CALL_abs               $80B3 (redraw_map_w) {bytecode}
  $839F  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $83A2  8E 6F 9C                   PUSH_imm2              $9C6F (msg_how_many_players)
  $83A5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $83A9  A4 8C 7C                   LOADL_abs              $7C8C (cursor_x_save)
  $83AC  2A                         STORE_quick   ; inline operand = 10
 >$83AD  0A                         LOADL_quick   ; inline operand = 10
  $83AE  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $83B1  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $83B4  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $83B7  BB                         ADD
  $83B8  D3                         BYTE_DEREF
  $83B9  B3                         PUSHL
  $83BA  60                         PUSH_qimm   ; inline operand = 0
  $83BB  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $83BF  2B                         STORE_quick   ; inline operand = 11
  $83C0  0B                         LOADL_quick   ; inline operand = 11
  $83C1  8B FF                      BYTE_LOADR_imm1        -1
  $83C3  C1                         CMPNE
  $83C4  D8 AD 83                   JUMPF_abs              $83AD
  $83C7  0B                         LOADL_quick   ; inline operand = 11
  $83C8  A9 02 7D                   BYTE_STORE_abs         $7D02 (input_amount)
  $83CB  CF                         RETURN

; ============================================================
; sub $83CC   (frame_off=-7, body @ $83D1)
; ============================================================
  $83D1  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $83D4  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $83D7  BB                         ADD
  $83D8  D3                         BYTE_DEREF
  $83D9  B3                         PUSHL
  $83DA  A0 0B 00                   BYTE_LOADL_far         $000B
  $83DD  B4                         POPR
  $83DE  C1                         CMPNE
  $83DF  D8 89 84                   JUMPF_abs              $8489
  $83E2  63                         PUSH_qimm   ; inline operand = 3
  $83E3  6B                         PUSH_qimm   ; inline operand = 11
  $83E4  8D 10                      BYTE_PUSH_imm1         +16
  $83E6  E9 29 80 06                CALL_abs_imm1          $8029 (open_window_w) {bytecode}, $06
  $83EA  A0 0B 00                   BYTE_LOADL_far         $000B
  $83ED  D1                         DEC
  $83EE  8B 22                      BYTE_LOADR_imm1        +34
  $83F0  B5                         MULT
  $83F1  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $83F4  BB                         ADD
  $83F5  B0                         DEREF
  $83F6  2B                         STORE_quick   ; inline operand = 11
  $83F7  61                         PUSH_qimm   ; inline operand = 1
  $83F8  3B                         PUSH_quick   ; inline operand = 11
  $83F9  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $83FD  2A                         STORE_quick   ; inline operand = 10
  $83FE  3A                         PUSH_quick   ; inline operand = 10
  $83FF  6C                         PUSH_qimm   ; inline operand = 12
  $8400  8D 11                      BYTE_PUSH_imm1         +17
  $8402  E9 15 80 06                CALL_abs_imm1          $8015 (draw_portrait_w) {bytecode}, $06
  $8406  40                         LOADL_qimm   ; inline operand = 0
  $8407  85 F9                      STORE_near             $F9
 >$8409  81 F9                      LOADL_near             $F9
  $840B  D2                         LSHIFT1
  $840C  7C                         ADD_qimm   ; inline operand = 12
  $840D  B3                         PUSHL
  $840E  8D 16                      BYTE_PUSH_imm1         +22
  $8410  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8414  81 F9                      LOADL_near             $F9
  $8416  D2                         LSHIFT1
  $8417  8C 80 9C                   LOADR_imm2             $9C80
  $841A  BB                         ADD
  $841B  B0                         DEREF
  $841C  B3                         PUSHL
  $841D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8421  81 F9                      LOADL_near             $F9
  $8423  D0                         INC
  $8424  85 F9                      STORE_near             $F9
  $8426  81 F9                      LOADL_near             $F9
  $8428  53                         LOADR_qimm   ; inline operand = 3
  $8429  C2                         SCMPLT
  $842A  D7 09 84                   JUMPT_abs              $8409
  $842D  6D                         PUSH_qimm   ; inline operand = 13
  $842E  8D 18                      BYTE_PUSH_imm1         +24
  $8430  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8434  0B                         LOADL_quick   ; inline operand = 11
  $8435  74                         ADD_qimm   ; inline operand = 4
  $8436  D3                         BYTE_DEREF
  $8437  B3                         PUSHL
  $8438  8E 96 9C                   PUSH_imm2              $9C96
  $843B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $843F  6F                         PUSH_qimm   ; inline operand = 15
  $8440  8D 18                      BYTE_PUSH_imm1         +24
  $8442  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8446  0B                         LOADL_quick   ; inline operand = 11
  $8447  75                         ADD_qimm   ; inline operand = 5
  $8448  D3                         BYTE_DEREF
  $8449  B3                         PUSHL
  $844A  8E 9A 9C                   PUSH_imm2              $9C9A
  $844D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8451  8D 11                      BYTE_PUSH_imm1         +17
  $8453  8D 18                      BYTE_PUSH_imm1         +24
  $8455  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8459  0B                         LOADL_quick   ; inline operand = 11
  $845A  76                         ADD_qimm   ; inline operand = 6
  $845B  D3                         BYTE_DEREF
  $845C  B3                         PUSHL
  $845D  8E 9E 9C                   PUSH_imm2              $9C9E
  $8460  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8464  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8467  60                         PUSH_qimm   ; inline operand = 0
  $8468  3B                         PUSH_quick   ; inline operand = 11
  $8469  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $846D  B3                         PUSHL
  $846E  8E A2 9C                   PUSH_imm2              $9CA2
  $8471  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $8475  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $8478  A2 FB FF                   BYTE_STORE_far         $FFFB
  $847B  8E FD AB                   PUSH_imm2              $ABFD
  $847E  8E E0 00                   PUSH_imm2              $00E0
  $8481  62                         PUSH_qimm   ; inline operand = 2
  $8482  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8486  D6 99 84                   JUMP_abs               $8499
 >$8489  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $848C  8E A9 9C                   PUSH_imm2              $9CA9 (msg_new_ruler_ok)
  $848F  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8493  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $8496  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$8499  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $849C  CF                         RETURN

; ============================================================
; sub $849D   (frame_off=-2, body @ $84A2)
; ============================================================
  $84A2  41                         LOADL_qimm   ; inline operand = 1
  $84A3  A2 FE FF                   BYTE_STORE_far         $FFFE
  $84A6  40                         LOADL_qimm   ; inline operand = 0
  $84A7  D6 CB 84                   JUMP_abs               $84CB
 >$84AA  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $84AD  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $84B0  BB                         ADD
  $84B1  D3                         BYTE_DEREF
  $84B2  B3                         PUSHL
  $84B3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $84B6  8C 04 7D                   LOADR_imm2             $7D04
  $84B9  BB                         ADD
  $84BA  D3                         BYTE_DEREF
  $84BB  B4                         POPR
  $84BC  C0                         CMPEQ
  $84BD  D8 C7 84                   JUMPF_abs              $84C7
  $84C0  40                         LOADL_qimm   ; inline operand = 0
  $84C1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $84C4  D6 DA 84                   JUMP_abs               $84DA
 >$84C7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $84CA  D0                         INC
 >$84CB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $84CE  A0 0B 00                   BYTE_LOADL_far         $000B
  $84D1  B3                         PUSHL
  $84D2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $84D5  B4                         POPR
  $84D6  C6                         UCMPLT
  $84D7  D7 AA 84                   JUMPT_abs              $84AA
 >$84DA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $84DD  CF                         RETURN

; ============================================================
; sub $84DE   (frame_off=-7, body @ $84E3)
; ============================================================
  $84E3  A0 0B 00                   BYTE_LOADL_far         $000B
  $84E6  B3                         PUSHL
  $84E7  E9 9D 84 02                CALL_abs_imm1          $849D (all_players_assigned) {bytecode}, $02
  $84EB  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $84EE  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $84F1  2B                         STORE_quick   ; inline operand = 11
  $84F2  40                         LOADL_qimm   ; inline operand = 0
  $84F3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $84F6  D6 7D 85                   JUMP_abs               $857D
 >$84F9  0B                         LOADL_quick   ; inline operand = 11
  $84FA  7E                         ADD_qimm   ; inline operand = 14
  $84FB  D3                         BYTE_DEREF
  $84FC  A2 FB FF                   BYTE_STORE_far         $FFFB
  $84FF  8C FF 00                   LOADR_imm2             $00FF
  $8502  C1                         CMPNE
  $8503  D8 4C 85                   JUMPF_abs              $854C
  $8506  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8509  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $850C  BB                         ADD
  $850D  D3                         BYTE_DEREF
  $850E  D1                         DEC
  $850F  B3                         PUSHL
  $8510  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8513  B4                         POPR
  $8514  C9                         UCMPGE
  $8515  D8 1C 85                   JUMPF_abs              $851C
 >$8518  40                         LOADL_qimm   ; inline operand = 0
  $8519  D6 4F 85                   JUMP_abs               $854F
 >$851C  41                         LOADL_qimm   ; inline operand = 1
  $851D  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8520  40                         LOADL_qimm   ; inline operand = 0
  $8521  D6 3A 85                   JUMP_abs               $853A
 >$8524  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8527  B3                         PUSHL
  $8528  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $852B  8C 04 7D                   LOADR_imm2             $7D04
  $852E  BB                         ADD
  $852F  D3                         BYTE_DEREF
  $8530  D1                         DEC
  $8531  B4                         POPR
  $8532  C0                         CMPEQ
  $8533  D7 18 85                   JUMPT_abs              $8518
  $8536  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8539  D0                         INC
 >$853A  A2 FC FF                   BYTE_STORE_far         $FFFC
  $853D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8540  B3                         PUSHL
  $8541  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8544  B4                         POPR
  $8545  C6                         UCMPLT
  $8546  D7 24 85                   JUMPT_abs              $8524
  $8549  D6 52 85                   JUMP_abs               $8552
 >$854C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
 >$854F  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$8552  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8555  D8 64 85                   JUMPF_abs              $8564
  $8558  8D 40                      BYTE_PUSH_imm1         +64
  $855A  0B                         LOADL_quick   ; inline operand = 11
  $855B  8F 11                      BYTE_ADD_imm1          +17
  $855D  B4                         POPR
  $855E  B3                         PUSHL
  $855F  D3                         BYTE_DEREF
  $8560  DB                         OR
  $8561  D6 6E 85                   JUMP_abs               $856E
 >$8564  8E BF 00                   PUSH_imm2              $00BF
  $8567  0B                         LOADL_quick   ; inline operand = 11
  $8568  8F 11                      BYTE_ADD_imm1          +17
  $856A  B4                         POPR
  $856B  B3                         PUSHL
  $856C  D3                         BYTE_DEREF
  $856D  DA                         AND
 >$856E  D4                         BYTE_POPSTORE
  $856F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8572  D0                         INC
  $8573  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8576  D1                         DEC
  $8577  0B                         LOADL_quick   ; inline operand = 11
  $8578  8F 19                      BYTE_ADD_imm1          +25
  $857A  2B                         STORE_quick   ; inline operand = 11
  $857B  8F E7                      BYTE_ADD_imm1          -25
 >$857D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8580  8B 29                      BYTE_LOADR_imm1        +41
  $8582  C6                         UCMPLT
  $8583  D7 F9 84                   JUMPT_abs              $84F9
  $8586  CF                         RETURN

; ============================================================
; sub $8587   (frame_off=-11, body @ $858C)
; ============================================================
  $858C  AC 94 83                   CALL_abs               $8394 (prompt_player_count) {bytecode}
  $858F  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $8592  D7 96 85                   JUMPT_abs              $8596
  $8595  CF                         RETURN
 >$8596  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8599  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $859C  BB                         ADD
  $859D  D3                         BYTE_DEREF
  $859E  A2 FC FF                   BYTE_STORE_far         $FFFC
  $85A1  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85A4  56                         LOADR_qimm   ; inline operand = 6
  $85A5  C8                         UCMPGT
  $85A6  D8 AD 85                   JUMPF_abs              $85AD
  $85A9  40                         LOADL_qimm   ; inline operand = 0
  $85AA  D6 AE 85                   JUMP_abs               $85AE
 >$85AD  41                         LOADL_qimm   ; inline operand = 1
 >$85AE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $85B1  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $85B4  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $85B7  BB                         ADD
  $85B8  D3                         BYTE_DEREF
  $85B9  B3                         PUSHL
  $85BA  61                         PUSH_qimm   ; inline operand = 1
  $85BB  E9 C7 82 04                CALL_abs_imm1          $82C7 (draw_player_grid) {bytecode}, $04
  $85BF  A2 FD FF                   BYTE_STORE_far         $FFFD
  $85C2  41                         LOADL_qimm   ; inline operand = 1
  $85C3  A2 FE FF                   BYTE_STORE_far         $FFFE
  $85C6  41                         LOADL_qimm   ; inline operand = 1
  $85C7  A2 FB FF                   BYTE_STORE_far         $FFFB
  $85CA  D6 D3 86                   JUMP_abs               $86D3
 >$85CD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85D0  B3                         PUSHL
  $85D1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $85D4  B4                         POPR
  $85D5  C0                         CMPEQ
  $85D6  D8 DD 85                   JUMPF_abs              $85DD
  $85D9  41                         LOADL_qimm   ; inline operand = 1
  $85DA  D6 E1 85                   JUMP_abs               $85E1
 >$85DD  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $85E0  D0                         INC
 >$85E1  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$85E4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85E7  B3                         PUSHL
  $85E8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $85EB  B3                         PUSHL
  $85EC  E9 C7 82 04                CALL_abs_imm1          $82C7 (draw_player_grid) {bytecode}, $04
  $85F0  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$85F3  8D 15                      BYTE_PUSH_imm1         +21
  $85F5  62                         PUSH_qimm   ; inline operand = 2
  $85F6  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $85FA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $85FD  B3                         PUSHL
  $85FE  8E B7 9C                   PUSH_imm2              $9CB7 (msg_player_rule_which_province)
  $8601  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8605  8D 16                      BYTE_PUSH_imm1         +22
  $8607  62                         PUSH_qimm   ; inline operand = 2
  $8608  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $860C  8E D5 9C                   PUSH_imm2              $9CD5 (msg_b_change)
  $860F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8613  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8616  D1                         DEC
  $8617  B3                         PUSHL
  $8618  E9 DE 84 02                CALL_abs_imm1          $84DE (finalize_province_owners) {bytecode}, $02
  $861C  61                         PUSH_qimm   ; inline operand = 1
  $861D  8E A5 B8                   PUSH_imm2              $B8A5
  $8620  8E E0 00                   PUSH_imm2              $00E0
  $8623  62                         PUSH_qimm   ; inline operand = 2
  $8624  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8628  85 F7                      STORE_near             $F7
  $862A  85 F5                      STORE_near             $F5
  $862C  81 F7                      LOADL_near             $F7
  $862E  D9 01 00 FF FF CD 85 37 86 SWITCH_noncontig       count=1   ; .table 1 (key,target) + default (noncontiguous); SWITCH 65535=>$85CD default=>$8637
 >$8637  81 F7                      LOADL_near             $F7
  $8639  D1                         DEC
  $863A  8B 19                      BYTE_LOADR_imm1        +25
  $863C  B5                         MULT
  $863D  8C 02 74                   LOADR_imm2             $7402
  $8640  BB                         ADD
  $8641  D3                         BYTE_DEREF
  $8642  85 F7                      STORE_near             $F7
  $8644  81 F7                      LOADL_near             $F7
  $8646  8C FF 00                   LOADR_imm2             $00FF
  $8649  C0                         CMPEQ
  $864A  D8 60 86                   JUMPF_abs              $8660
  $864D  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8650  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $8653  BB                         ADD
  $8654  D3                         BYTE_DEREF
  $8655  85 F7                      STORE_near             $F7
  $8657  81 F5                      LOADL_near             $F5
  $8659  D1                         DEC
  $865A  A9 3A 7D                   BYTE_STORE_abs         $7D3A (target_prov_idx)
  $865D  D6 65 86                   JUMP_abs               $8665
 >$8660  81 F7                      LOADL_near             $F7
  $8662  D0                         INC
  $8663  85 F7                      STORE_near             $F7
 >$8665  41                         LOADL_qimm   ; inline operand = 1
  $8666  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8669  40                         LOADL_qimm   ; inline operand = 0
  $866A  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $866D  D6 8E 86                   JUMP_abs               $868E
 >$8670  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8673  8C 03 7D                   LOADR_imm2             $7D03
  $8676  BB                         ADD
  $8677  D3                         BYTE_DEREF
  $8678  B3                         PUSHL
  $8679  81 F7                      LOADL_near             $F7
  $867B  B4                         POPR
  $867C  C0                         CMPEQ
  $867D  D8 87 86                   JUMPF_abs              $8687
  $8680  41                         LOADL_qimm   ; inline operand = 1
  $8681  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8684  D6 9A 86                   JUMP_abs               $869A
 >$8687  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $868A  D0                         INC
  $868B  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$868E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8691  B3                         PUSHL
  $8692  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8695  B4                         POPR
  $8696  C6                         UCMPLT
  $8697  D7 70 86                   JUMPT_abs              $8670
 >$869A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $869D  D7 F3 85                   JUMPT_abs              $85F3
  $86A0  87 F7                      PUSH_near              $F7
  $86A2  E9 CC 83 02                CALL_abs_imm1          $83CC (draw_ruler_select) {bytecode}, $02
  $86A6  D8 E4 85                   JUMPF_abs              $85E4
  $86A9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86AC  8C 03 7D                   LOADR_imm2             $7D03
  $86AF  BB                         ADD
  $86B0  B3                         PUSHL
  $86B1  81 F7                      LOADL_near             $F7
  $86B3  D4                         BYTE_POPSTORE
  $86B4  81 F7                      LOADL_near             $F7
  $86B6  8C 0F 7D                   LOADR_imm2             $7D0F (deploy_cursor)
  $86B9  BB                         ADD
  $86BA  B3                         PUSHL
  $86BB  41                         LOADL_qimm   ; inline operand = 1
  $86BC  D4                         BYTE_POPSTORE
  $86BD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $86C0  B3                         PUSHL
  $86C1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $86C4  B3                         PUSHL
  $86C5  E9 C7 82 04                CALL_abs_imm1          $82C7 (draw_player_grid) {bytecode}, $04
  $86C9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $86CC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86CF  D0                         INC
  $86D0  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$86D3  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $86D6  B3                         PUSHL
  $86D7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86DA  B4                         POPR
  $86DB  C7                         UCMPLE
  $86DC  D7 F3 85                   JUMPT_abs              $85F3
  $86DF  8E 8D A4                   PUSH_imm2              $A48D
  $86E2  8E E0 00                   PUSH_imm2              $00E0
  $86E5  62                         PUSH_qimm   ; inline operand = 2
  $86E6  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $86EA  40                         LOADL_qimm   ; inline operand = 0
  $86EB  D6 0B 87                   JUMP_abs               $870B
 >$86EE  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $86F1  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $86F4  BB                         ADD
  $86F5  D3                         BYTE_DEREF
  $86F6  B3                         PUSHL
  $86F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86FA  8C 04 7D                   LOADR_imm2             $7D04
  $86FD  BB                         ADD
  $86FE  D3                         BYTE_DEREF
  $86FF  B4                         POPR
  $8700  C0                         CMPEQ
  $8701  D8 07 87                   JUMPF_abs              $8707
  $8704  AC 26 8F                   CALL_abs               $8F26 (run_custom_ruler_creation) {bytecode}
 >$8707  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $870A  D0                         INC
 >$870B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $870E  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $8711  B3                         PUSHL
  $8712  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8715  B4                         POPR
  $8716  C6                         UCMPLT
  $8717  D7 EE 86                   JUMPT_abs              $86EE
  $871A  CF                         RETURN

; ============================================================
; sub $871B   (frame_off=-3, body @ $8720)
; ============================================================
  $8720  0C                         LOADL_quick   ; inline operand = 12
  $8721  D3                         BYTE_DEREF
  $8722  8B 19                      BYTE_LOADR_imm1        +25
  $8724  B5                         MULT
  $8725  8C F6 73                   LOADR_imm2             $73F6
  $8728  BB                         ADD
  $8729  D6 57 87                   JUMP_abs               $8757
 >$872C  0C                         LOADL_quick   ; inline operand = 12
  $872D  D0                         INC
  $872E  B0                         DEREF
  $872F  B3                         PUSHL
  $8730  0B                         LOADL_quick   ; inline operand = 11
  $8731  8F 13                      BYTE_ADD_imm1          +19
  $8733  B0                         DEREF
  $8734  B4                         POPR
  $8735  C0                         CMPEQ
  $8736  D8 56 87                   JUMPF_abs              $8756
  $8739  0C                         LOADL_quick   ; inline operand = 12
  $873A  73                         ADD_qimm   ; inline operand = 3
  $873B  D3                         BYTE_DEREF
  $873C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $873F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8742  B3                         PUSHL
  $8743  0B                         LOADL_quick   ; inline operand = 11
  $8744  7C                         ADD_qimm   ; inline operand = 12
  $8745  B4                         POPR
  $8746  B3                         PUSHL
  $8747  B0                         DEREF
  $8748  B5                         MULT
  $8749  B1                         POPSTORE
  $874A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $874D  B3                         PUSHL
  $874E  0B                         LOADL_quick   ; inline operand = 11
  $874F  7E                         ADD_qimm   ; inline operand = 14
  $8750  B4                         POPR
  $8751  B3                         PUSHL
  $8752  B0                         DEREF
  $8753  B5                         MULT
  $8754  B1                         POPSTORE
  $8755  CF                         RETURN
 >$8756  0B                         LOADL_quick   ; inline operand = 11
 >$8757  B0                         DEREF
  $8758  2B                         STORE_quick   ; inline operand = 11
  $8759  0B                         LOADL_quick   ; inline operand = 11
  $875A  D7 2C 87                   JUMPT_abs              $872C
  $875D  CF                         RETURN

; ============================================================
; sub $875E   (frame_off=-5, body @ $8763)
; ============================================================
  $8763  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8766  52                         LOADR_qimm   ; inline operand = 2
  $8767  C6                         UCMPLT
  $8768  D8 B3 87                   JUMPF_abs              $87B3
  $876B  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $876E  D7 75 87                   JUMPT_abs              $8775
  $8771  40                         LOADL_qimm   ; inline operand = 0
  $8772  D6 9C 87                   JUMP_abs               $879C
 >$8775  4A                         LOADL_qimm   ; inline operand = 10
  $8776  D6 9C 87                   JUMP_abs               $879C
 >$8779  64                         PUSH_qimm   ; inline operand = 4
  $877A  DE FC FF                   LEAL_far               $FFFC
  $877D  B3                         PUSHL
  $877E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8781  D2                         LSHIFT1
  $8782  D2                         LSHIFT1
  $8783  8C 36 BB                   LOADR_imm2             $BB36
  $8786  BB                         ADD
  $8787  B3                         PUSHL
  $8788  8E F8 00                   PUSH_imm2              $00F8
  $878B  62                         PUSH_qimm   ; inline operand = 2
  $878C  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $8790  DE FC FF                   LEAL_far               $FFFC
  $8793  B3                         PUSHL
  $8794  E9 1B 87 02                CALL_abs_imm1          $871B (apply_scenario_modifier) {bytecode}, $02
  $8798  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $879B  D0                         INC
 >$879C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $879F  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $87A2  D7 A9 87                   JUMPT_abs              $87A9
  $87A5  4A                         LOADL_qimm   ; inline operand = 10
  $87A6  D6 AA 87                   JUMP_abs               $87AA
 >$87A9  4E                         LOADL_qimm   ; inline operand = 14
 >$87AA  B3                         PUSHL
  $87AB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $87AE  B4                         POPR
  $87AF  C6                         UCMPLT
  $87B0  D7 79 87                   JUMPT_abs              $8779
 >$87B3  CF                         RETURN

; ============================================================
; sub $87B4   (frame_off=-4, body @ $87B9)
; ============================================================
  $87B9  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $87BC  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $87BF  40                         LOADL_qimm   ; inline operand = 0
  $87C0  2A                         STORE_quick   ; inline operand = 10
 >$87C1  60                         PUSH_qimm   ; inline operand = 0
  $87C2  3A                         PUSH_quick   ; inline operand = 10
  $87C3  8E 6C B2                   PUSH_imm2              $B26C
  $87C6  8E F0 00                   PUSH_imm2              $00F0
  $87C9  62                         PUSH_qimm   ; inline operand = 2
  $87CA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $87CE  0A                         LOADL_quick   ; inline operand = 10
  $87CF  D0                         INC
  $87D0  2A                         STORE_quick   ; inline operand = 10
  $87D1  0A                         LOADL_quick   ; inline operand = 10
  $87D2  56                         LOADR_qimm   ; inline operand = 6
  $87D3  C6                         UCMPLT
  $87D4  D7 C1 87                   JUMPT_abs              $87C1
  $87D7  8D 16                      BYTE_PUSH_imm1         +22
  $87D9  65                         PUSH_qimm   ; inline operand = 5
  $87DA  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $87DE  60                         PUSH_qimm   ; inline operand = 0
  $87DF  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $87E3  8E E0 9C                   PUSH_imm2              $9CE0 (msg_7_load_saved_game)
  $87E6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$87EA  60                         PUSH_qimm   ; inline operand = 0
  $87EB  60                         PUSH_qimm   ; inline operand = 0
  $87EC  63                         PUSH_qimm   ; inline operand = 3
  $87ED  8D 14                      BYTE_PUSH_imm1         +20
  $87EF  8D 18                      BYTE_PUSH_imm1         +24
  $87F1  66                         PUSH_qimm   ; inline operand = 6
  $87F2  67                         PUSH_qimm   ; inline operand = 7
  $87F3  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $87F7  8D 19                      BYTE_PUSH_imm1         +25
  $87F9  67                         PUSH_qimm   ; inline operand = 7
  $87FA  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $87FE  60                         PUSH_qimm   ; inline operand = 0
  $87FF  67                         PUSH_qimm   ; inline operand = 7
  $8800  63                         PUSH_qimm   ; inline operand = 3
  $8801  60                         PUSH_qimm   ; inline operand = 0
  $8802  64                         PUSH_qimm   ; inline operand = 4
  $8803  63                         PUSH_qimm   ; inline operand = 3
  $8804  67                         PUSH_qimm   ; inline operand = 7
  $8805  8E F2 9C                   PUSH_imm2              $9CF2 (msg_select_which)
  $8808  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $880C  2B                         STORE_quick   ; inline operand = 11
  $880D  0B                         LOADL_quick   ; inline operand = 11
  $880E  50                         LOADR_qimm   ; inline operand = 0
  $880F  C8                         UCMPGT
  $8810  D8 59 88                   JUMPF_abs              $8859
  $8813  0B                         LOADL_quick   ; inline operand = 11
  $8814  57                         LOADR_qimm   ; inline operand = 7
  $8815  C6                         UCMPLT
  $8816  D8 59 88                   JUMPF_abs              $8859
  $8819  0B                         LOADL_quick   ; inline operand = 11
  $881A  D1                         DEC
  $881B  A9 05 60                   BYTE_STORE_abs         $6005 (scenario)
  $881E  40                         LOADL_qimm   ; inline operand = 0
  $881F  2A                         STORE_quick   ; inline operand = 10
  $8820  A9 1C 7D                   BYTE_STORE_abs         $7D1C (ai_battle_target)
  $8823  D6 37 88                   JUMP_abs               $8837
 >$8826  0A                         LOADL_quick   ; inline operand = 10
  $8827  8C 0C BF                   LOADR_imm2             $BF0C (scenario_ruler_data)
  $882A  BB                         ADD
  $882B  D3                         BYTE_DEREF
  $882C  CD                         SWAP
  $882D  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $8830  BB                         ADD
  $8831  A9 1C 7D                   BYTE_STORE_abs         $7D1C (ai_battle_target)
  $8834  0A                         LOADL_quick   ; inline operand = 10
  $8835  D0                         INC
  $8836  2A                         STORE_quick   ; inline operand = 10
 >$8837  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $883A  B3                         PUSHL
  $883B  0A                         LOADL_quick   ; inline operand = 10
  $883C  B4                         POPR
  $883D  C6                         UCMPLT
  $883E  D7 26 88                   JUMPT_abs              $8826
  $8841  62                         PUSH_qimm   ; inline operand = 2
  $8842  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $8845  B3                         PUSHL
  $8846  8E 6C B2                   PUSH_imm2              $B26C
  $8849  8E F0 00                   PUSH_imm2              $00F0
  $884C  62                         PUSH_qimm   ; inline operand = 2
  $884D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8851  AC 2F 98                   CALL_abs               $982F (load_scenario_data) {bytecode}
  $8854  AC 5E 87                   CALL_abs               $875E (apply_scenario_balance) {bytecode}
  $8857  41                         LOADL_qimm   ; inline operand = 1
  $8858  CF                         RETURN
 >$8859  0B                         LOADL_quick   ; inline operand = 11
  $885A  57                         LOADR_qimm   ; inline operand = 7
  $885B  C0                         CMPEQ
  $885C  D8 EA 87                   JUMPF_abs              $87EA
  $885F  40                         LOADL_qimm   ; inline operand = 0
  $8860  CF                         RETURN

; ============================================================
; sub $8861   (frame_off=-8, body @ $8866)
; ============================================================
  $8866  A5 3A 7D                   BYTE_LOADL_abs         $7D3A (target_prov_idx)
  $8869  8B 19                      BYTE_LOADR_imm1        +25
  $886B  B5                         MULT
  $886C  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $886F  BB                         ADD
  $8870  2B                         STORE_quick   ; inline operand = 11
  $8871  60                         PUSH_qimm   ; inline operand = 0
  $8872  3B                         PUSH_quick   ; inline operand = 11
  $8873  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $8877  2A                         STORE_quick   ; inline operand = 10
  $8878  61                         PUSH_qimm   ; inline operand = 1
  $8879  3B                         PUSH_quick   ; inline operand = 11
  $887A  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $887E  29                         STORE_quick   ; inline operand = 9
  $887F  8E AD 00                   PUSH_imm2              $00AD
  $8882  67                         PUSH_qimm   ; inline operand = 7
  $8883  61                         PUSH_qimm   ; inline operand = 1
  $8884  61                         PUSH_qimm   ; inline operand = 1
  $8885  39                         PUSH_quick   ; inline operand = 9
  $8886  3A                         PUSH_quick   ; inline operand = 10
  $8887  67                         PUSH_qimm   ; inline operand = 7
  $8888  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $888C  CF                         RETURN

; ============================================================
; sub $888D   (frame_off=-2, body @ $8892)
; ============================================================
  $8892  40                         LOADL_qimm   ; inline operand = 0
  $8893  D6 39 89                   JUMP_abs               $8939
 >$8896  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8899  53                         LOADR_qimm   ; inline operand = 3
  $889A  C0                         CMPEQ
  $889B  D8 DC 88                   JUMPF_abs              $88DC
  $889E  AC 4C 83                   CALL_abs               $834C (confirm_scenario_menu) {bytecode}
  $88A1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $88A4  D9 04 00 00 00 BB 88 01 00 B9 88 04 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 0=>$88BB 1=>$88B9 4=>$88C9 255=>$88BB default=>$88D4
 >$88B9  40                         LOADL_qimm   ; inline operand = 0
  $88BA  CF                         RETURN
 >$88BB  AC 08 82                   CALL_abs               $8208 (setup_custom_ruler) {bytecode}
  $88BE  AC C4 80                   CALL_abs               $80C4 (assign_players_to_rulers) {bytecode}
  $88C1  AC 07 93                   CALL_abs               $9307 (place_scenario_rulers) {bytecode}
  $88C4  AC 03 BE                   CALL_abs               $BE03 {native}
  $88C7  41                         LOADL_qimm   ; inline operand = 1
  $88C8  CF                         RETURN
 >$88C9  62                         PUSH_qimm   ; inline operand = 2
  $88CA  6F                         PUSH_qimm   ; inline operand = 15
  $88CB  8D 13                      BYTE_PUSH_imm1         +19
  $88CD  E9 29 80 06                CALL_abs_imm1          $8029 (open_window_w) {bytecode}, $06
  $88D1  AC D7 91                   CALL_abs               $91D7 (draw_difficulty) {bytecode}
 >$88D4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88D7  8F FE                      BYTE_ADD_imm1          -2
  $88D9  D6 39 89                   JUMP_abs               $8939
 >$88DC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88DF  51                         LOADR_qimm   ; inline operand = 1
  $88E0  C0                         CMPEQ
  $88E1  D8 FA 88                   JUMPF_abs              $88FA
  $88E4  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $88E7  B3                         PUSHL
  $88E8  E9 9D 84 02                CALL_abs_imm1          $849D (all_players_assigned) {bytecode}, $02
  $88EC  D7 F2 88                   JUMPT_abs              $88F2
  $88EF  AC 61 88                   CALL_abs               $8861 (draw_custom_start_cursor) {bytecode}
 >$88F2  62                         PUSH_qimm   ; inline operand = 2
  $88F3  6F                         PUSH_qimm   ; inline operand = 15
  $88F4  8D 13                      BYTE_PUSH_imm1         +19
  $88F6  E9 29 80 06                CALL_abs_imm1          $8029 (open_window_w) {bytecode}, $06
 >$88FA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88FD  D2                         LSHIFT1
  $88FE  8C 00 9D                   LOADR_imm2             $9D00
  $8901  BB                         ADD
  $8902  B0                         DEREF
  $8903  DD                         CALLPTR
  $8904  8E 06 9D                   PUSH_imm2              $9D06
  $8907  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $890B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $890E  52                         LOADR_qimm   ; inline operand = 2
  $890F  C0                         CMPEQ
  $8910  D8 1E 89                   JUMPF_abs              $891E
  $8913  8E FD AB                   PUSH_imm2              $ABFD
  $8916  8E E0 00                   PUSH_imm2              $00E0
  $8919  62                         PUSH_qimm   ; inline operand = 2
  $891A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$891E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8921  D7 35 89                   JUMPT_abs              $8935
  $8924  A5 02 7D                   BYTE_LOADL_abs         $7D02 (input_amount)
  $8927  D7 35 89                   JUMPT_abs              $8935
  $892A  AC 68 93                   CALL_abs               $9368 (reset_setup_state) {bytecode}
  $892D  AC 07 93                   CALL_abs               $9307 (place_scenario_rulers) {bytecode}
  $8930  AC 03 BE                   CALL_abs               $BE03 {native}
  $8933  41                         LOADL_qimm   ; inline operand = 1
  $8934  CF                         RETURN
 >$8935  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8938  D0                         INC
 >$8939  A2 FF FF                   BYTE_STORE_far         $FFFF
  $893C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $893F  53                         LOADR_qimm   ; inline operand = 3
  $8940  C7                         UCMPLE
  $8941  D7 96 88                   JUMPT_abs              $8896
  $8944  CF                         RETURN

; ============================================================
; sub $8945   (frame_off=-2, body @ $894A)
; ============================================================
  $894A  62                         PUSH_qimm   ; inline operand = 2
  $894B  64                         PUSH_qimm   ; inline operand = 4
  $894C  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $8950  2B                         STORE_quick   ; inline operand = 11
  $8951  8E E9 00                   PUSH_imm2              $00E9
  $8954  62                         PUSH_qimm   ; inline operand = 2
  $8955  63                         PUSH_qimm   ; inline operand = 3
  $8956  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $895A  40                         LOADL_qimm   ; inline operand = 0
  $895B  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $895E  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $8961  AC 9C 80                   CALL_abs               $809C (init_newgame_state) {bytecode}
  $8964  60                         PUSH_qimm   ; inline operand = 0
  $8965  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $8969  61                         PUSH_qimm   ; inline operand = 1
  $896A  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $896E  61                         PUSH_qimm   ; inline operand = 1
  $896F  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$8973  AC B4 87                   CALL_abs               $87B4 (scenario_select) {bytecode}
  $8976  D8 B5 89                   JUMPF_abs              $89B5
  $8979  AC 8D 88                   CALL_abs               $888D (run_setup_phases) {bytecode}
  $897C  D8 73 89                   JUMPF_abs              $8973
 >$897F  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $8982  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8985  8E 09 9D                   PUSH_imm2              $9D09 (msg_now_let_s_start_a)
  $8988  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $898C  8E F5 00                   PUSH_imm2              $00F5
  $898F  8E FC B5                   PUSH_imm2              $B5FC
  $8992  8E 04 B4                   PUSH_imm2              $B404
  $8995  8D 12                      BYTE_PUSH_imm1         +18
  $8997  8D 1C                      BYTE_PUSH_imm1         +28
  $8999  63                         PUSH_qimm   ; inline operand = 3
  $899A  62                         PUSH_qimm   ; inline operand = 2
  $899B  68                         PUSH_qimm   ; inline operand = 8
  $899C  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $89A0  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $89A3  62                         PUSH_qimm   ; inline operand = 2
  $89A4  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $89A8  61                         PUSH_qimm   ; inline operand = 1
  $89A9  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $89AD  3B                         PUSH_quick   ; inline operand = 11
  $89AE  62                         PUSH_qimm   ; inline operand = 2
  $89AF  63                         PUSH_qimm   ; inline operand = 3
  $89B0  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $89B4  CF                         RETURN
 >$89B5  AC 80 94                   CALL_abs               $9480 (load_saved_game) {bytecode}
  $89B8  D8 73 89                   JUMPF_abs              $8973
  $89BB  8E 6B A5                   PUSH_imm2              $A56B
  $89BE  8E E0 00                   PUSH_imm2              $00E0
  $89C1  62                         PUSH_qimm   ; inline operand = 2
  $89C2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $89C6  D6 7F 89                   JUMP_abs               $897F

; ============================================================
; sub $89C9   (frame_off=+0, body @ $89CE)
; ============================================================
  $89CE  60                         PUSH_qimm   ; inline operand = 0
  $89CF  60                         PUSH_qimm   ; inline operand = 0
  $89D0  65                         PUSH_qimm   ; inline operand = 5
  $89D1  8D 17                      BYTE_PUSH_imm1         +23
  $89D3  8D 15                      BYTE_PUSH_imm1         +21
  $89D5  67                         PUSH_qimm   ; inline operand = 7
  $89D6  67                         PUSH_qimm   ; inline operand = 7
  $89D7  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $89DB  8D 16                      BYTE_PUSH_imm1         +22
  $89DD  67                         PUSH_qimm   ; inline operand = 7
  $89DE  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $89E2  8E 34 9D                   PUSH_imm2              $9D34
  $89E5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $89E9  CF                         RETURN

; ============================================================
; sub $89EA   (frame_off=-4, body @ $89EF)
; ============================================================
  $89EF  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $89F2  8E 38 9D                   PUSH_imm2              $9D38 (msg_enter_month_born)
  $89F5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $89F9  A4 8C 7C                   LOADL_abs              $7C8C (cursor_x_save)
  $89FC  2A                         STORE_quick   ; inline operand = 10
 >$89FD  0A                         LOADL_quick   ; inline operand = 10
  $89FE  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $8A01  6C                         PUSH_qimm   ; inline operand = 12
  $8A02  61                         PUSH_qimm   ; inline operand = 1
  $8A03  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $8A07  2B                         STORE_quick   ; inline operand = 11
  $8A08  0B                         LOADL_quick   ; inline operand = 11
  $8A09  8B FF                      BYTE_LOADR_imm1        -1
  $8A0B  C1                         CMPNE
  $8A0C  D8 FD 89                   JUMPF_abs              $89FD
  $8A0F  0B                         LOADL_quick   ; inline operand = 11
  $8A10  A9 4A 7D                   BYTE_STORE_abs         $7D4A (cmd_aux_ruler)
  $8A13  A5 4A 7D                   BYTE_LOADL_abs         $7D4A (cmd_aux_ruler)
  $8A16  B3                         PUSHL
  $8A17  E9 EA 93 02                CALL_abs_imm1          $93EA (draw_birth_month) {bytecode}, $02
  $8A1B  CF                         RETURN

; ============================================================
; sub $8A1C   (frame_off=-4, body @ $8A21)
; ============================================================
  $8A21  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8A24  8E 49 9D                   PUSH_imm2              $9D49 (msg_enter_day_born)
  $8A27  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8A2B  A4 8C 7C                   LOADL_abs              $7C8C (cursor_x_save)
  $8A2E  2A                         STORE_quick   ; inline operand = 10
 >$8A2F  0A                         LOADL_quick   ; inline operand = 10
  $8A30  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $8A33  8D 1F                      BYTE_PUSH_imm1         +31
  $8A35  61                         PUSH_qimm   ; inline operand = 1
  $8A36  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $8A3A  2B                         STORE_quick   ; inline operand = 11
  $8A3B  0B                         LOADL_quick   ; inline operand = 11
  $8A3C  8B FF                      BYTE_LOADR_imm1        -1
  $8A3E  C1                         CMPNE
  $8A3F  D8 2F 8A                   JUMPF_abs              $8A2F
  $8A42  0B                         LOADL_quick   ; inline operand = 11
  $8A43  A9 49 7D                   BYTE_STORE_abs         $7D49
  $8A46  A5 49 7D                   BYTE_LOADL_abs         $7D49
  $8A49  B3                         PUSHL
  $8A4A  E9 09 94 02                CALL_abs_imm1          $9409 (draw_birth_day) {bytecode}, $02
  $8A4E  CF                         RETURN

; ============================================================
; sub $8A4F   (frame_off=-4, body @ $8A54)
; ============================================================
  $8A54  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8A57  8E 58 9D                   PUSH_imm2              $9D58
  $8A5A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8A5E  A4 8C 7C                   LOADL_abs              $7C8C (cursor_x_save)
  $8A61  2A                         STORE_quick   ; inline operand = 10
 >$8A62  0A                         LOADL_quick   ; inline operand = 10
  $8A63  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $8A66  8D 63                      BYTE_PUSH_imm1         +99
  $8A68  61                         PUSH_qimm   ; inline operand = 1
  $8A69  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $8A6D  2B                         STORE_quick   ; inline operand = 11
  $8A6E  0B                         LOADL_quick   ; inline operand = 11
  $8A6F  8B FF                      BYTE_LOADR_imm1        -1
  $8A71  C1                         CMPNE
  $8A72  D8 62 8A                   JUMPF_abs              $8A62
  $8A75  0B                         LOADL_quick   ; inline operand = 11
  $8A76  A9 4E 7D                   BYTE_STORE_abs         $7D4E
  $8A79  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $8A7C  B3                         PUSHL
  $8A7D  E9 21 94 02                CALL_abs_imm1          $9421 (draw_birth_year) {bytecode}, $02
  $8A81  CF                         RETURN

; ============================================================
; sub $8A82   (frame_off=-2, body @ $8A87)
; ============================================================
  $8A87  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8A8A  AA 24 9D                   PUSH_abs               $9D24
  $8A8D  AA 22 9D                   PUSH_abs               $9D22
  $8A90  8E 62 9D                   PUSH_imm2              $9D62
  $8A93  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $8A97  8D 17                      BYTE_PUSH_imm1         +23
  $8A99  63                         PUSH_qimm   ; inline operand = 3
  $8A9A  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8A9E  60                         PUSH_qimm   ; inline operand = 0
  $8A9F  61                         PUSH_qimm   ; inline operand = 1
  $8AA0  60                         PUSH_qimm   ; inline operand = 0
  $8AA1  69                         PUSH_qimm   ; inline operand = 9
  $8AA2  8D 16                      BYTE_PUSH_imm1         +22
  $8AA4  63                         PUSH_qimm   ; inline operand = 3
  $8AA5  62                         PUSH_qimm   ; inline operand = 2
  $8AA6  8E 6D 9D                   PUSH_imm2              $9D6D (msg_enter_gender)
  $8AA9  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $8AAD  2B                         STORE_quick   ; inline operand = 11
  $8AAE  0B                         LOADL_quick   ; inline operand = 11
  $8AAF  A9 50 7D                   BYTE_STORE_abs         $7D50
  $8AB2  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $8AB5  B3                         PUSHL
  $8AB6  E9 39 94 02                CALL_abs_imm1          $9439 (draw_sex_label) {bytecode}, $02
  $8ABA  CF                         RETURN

; ============================================================
; sub $8ABB   (frame_off=+0, body @ $8AC0)
; ============================================================
  $8AC0  6D                         PUSH_qimm   ; inline operand = 13
  $8AC1  A0 0B 00                   BYTE_LOADL_far         $000B
  $8AC4  D2                         LSHIFT1
  $8AC5  D2                         LSHIFT1
  $8AC6  8F 13                      BYTE_ADD_imm1          +19
  $8AC8  B3                         PUSHL
  $8AC9  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8ACD  A0 0B 00                   BYTE_LOADL_far         $000B
  $8AD0  D2                         LSHIFT1
  $8AD1  8C 7A 9D                   LOADR_imm2             $9D7A
  $8AD4  BB                         ADD
  $8AD5  B0                         DEREF
  $8AD6  B3                         PUSHL
  $8AD7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8ADB  A0 0D 00                   BYTE_LOADL_far         $000D
  $8ADE  B3                         PUSHL
  $8ADF  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $8AE3  6E                         PUSH_qimm   ; inline operand = 14
  $8AE4  A0 0B 00                   BYTE_LOADL_far         $000B
  $8AE7  D2                         LSHIFT1
  $8AE8  D2                         LSHIFT1
  $8AE9  8F 13                      BYTE_ADD_imm1          +19
  $8AEB  B3                         PUSHL
  $8AEC  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8AF0  A0 0B 00                   BYTE_LOADL_far         $000B
  $8AF3  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8AF6  BB                         ADD
  $8AF7  D3                         BYTE_DEREF
  $8AF8  B3                         PUSHL
  $8AF9  8E 8C 9D                   PUSH_imm2              $9D8C
  $8AFC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8B00  60                         PUSH_qimm   ; inline operand = 0
  $8B01  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $8B05  CF                         RETURN

; ============================================================
; sub $8B06   (frame_off=+0, body @ $8B0B)
; ============================================================
  $8B0B  60                         PUSH_qimm   ; inline operand = 0
  $8B0C  A0 0D 00                   BYTE_LOADL_far         $000D
  $8B0F  B3                         PUSHL
  $8B10  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8B14  63                         PUSH_qimm   ; inline operand = 3
  $8B15  A0 0B 00                   BYTE_LOADL_far         $000B
  $8B18  B3                         PUSHL
  $8B19  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8B1D  CF                         RETURN

; ============================================================
; sub $8B1E   (frame_off=+0, body @ $8B23)
; ============================================================
  $8B23  60                         PUSH_qimm   ; inline operand = 0
  $8B24  60                         PUSH_qimm   ; inline operand = 0
  $8B25  61                         PUSH_qimm   ; inline operand = 1
  $8B26  8D 11                      BYTE_PUSH_imm1         +17
  $8B28  8D 1A                      BYTE_PUSH_imm1         +26
  $8B2A  67                         PUSH_qimm   ; inline operand = 7
  $8B2B  67                         PUSH_qimm   ; inline operand = 7
  $8B2C  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8B30  CF                         RETURN

; ============================================================
; sub $8B31   (frame_off=-8, body @ $8B36)
; ============================================================
  $8B36  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $8B39  B3                         PUSHL
  $8B3A  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $8B3D  B3                         PUSHL
  $8B3E  E9 A6 93 04                CALL_abs_imm1          $93A6 (classify_ruler_traits) {bytecode}, $04
  $8B42  A9 51 7D                   BYTE_STORE_abs         $7D51 (coop_side)
  $8B45  40                         LOADL_qimm   ; inline operand = 0
  $8B46  29                         STORE_quick   ; inline operand = 9
  $8B47  89 32                      BYTE_LOADL_imm1        +50
  $8B49  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B4C  40                         LOADL_qimm   ; inline operand = 0
  $8B4D  D6 81 8B                   JUMP_abs               $8B81
 >$8B50  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B53  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8B56  BB                         ADD
  $8B57  B3                         PUSHL
  $8B58  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B5B  B3                         PUSHL
  $8B5C  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8B5F  53                         LOADR_qimm   ; inline operand = 3
  $8B60  B5                         MULT
  $8B61  B4                         POPR
  $8B62  BB                         ADD
  $8B63  8C 7E BF                   LOADR_imm2             $BF7E (ruler_stat_table)
  $8B66  BB                         ADD
  $8B67  D3                         BYTE_DEREF
  $8B68  D4                         BYTE_POPSTORE
  $8B69  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B6C  D7 73 8B                   JUMPT_abs              $8B73
  $8B6F  43                         LOADL_qimm   ; inline operand = 3
  $8B70  D6 74 8B                   JUMP_abs               $8B74
 >$8B73  40                         LOADL_qimm   ; inline operand = 0
 >$8B74  B3                         PUSHL
  $8B75  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B78  B3                         PUSHL
  $8B79  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8B7D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B80  D0                         INC
 >$8B81  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8B84  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B87  53                         LOADR_qimm   ; inline operand = 3
  $8B88  C6                         UCMPLT
  $8B89  D7 50 8B                   JUMPT_abs              $8B50
  $8B8C  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8B8F  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $8B92  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $8B95  8E 90 9D                   PUSH_imm2              $9D90
  $8B98  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $8B9C  8D 19                      BYTE_PUSH_imm1         +25
  $8B9E  66                         PUSH_qimm   ; inline operand = 6
  $8B9F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8BA3  8E B0 9D                   PUSH_imm2              $9DB0 (msg_bonus_50_key_pad)
  $8BA6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$8BAA  60                         PUSH_qimm   ; inline operand = 0
  $8BAB  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $8BAF  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8BB2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8BB5  D9 06 00 01 00 D2 8B 02 00 39 8C 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$8BD2 2=>$8C39 16=>$8C6C 32=>$8CA2 64=>$8CDD 128=>$8CF6 default=>$8BAA
 >$8BD2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8BD5  B3                         PUSHL
  $8BD6  09                         LOADL_quick   ; inline operand = 9
  $8BD7  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8BDA  BB                         ADD
  $8BDB  D3                         BYTE_DEREF
  $8BDC  B4                         POPR
  $8BDD  BB                         ADD
  $8BDE  28                         STORE_quick   ; inline operand = 8
  $8BDF  09                         LOADL_quick   ; inline operand = 9
  $8BE0  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8BE3  BB                         ADD
  $8BE4  B3                         PUSHL
  $8BE5  08                         LOADL_quick   ; inline operand = 8
  $8BE6  8B 64                      BYTE_LOADR_imm1        +100
  $8BE8  C4                         SCMPGT
  $8BE9  D8 F1 8B                   JUMPF_abs              $8BF1
  $8BEC  89 64                      BYTE_LOADL_imm1        +100
  $8BEE  D6 F2 8B                   JUMP_abs               $8BF2
 >$8BF1  08                         LOADL_quick   ; inline operand = 8
 >$8BF2  D4                         BYTE_POPSTORE
  $8BF3  08                         LOADL_quick   ; inline operand = 8
  $8BF4  8B 64                      BYTE_LOADR_imm1        +100
  $8BF6  C4                         SCMPGT
  $8BF7  D8 00 8C                   JUMPF_abs              $8C00
  $8BFA  08                         LOADL_quick   ; inline operand = 8
  $8BFB  8F 9C                      BYTE_ADD_imm1          -100
  $8BFD  D6 01 8C                   JUMP_abs               $8C01
 >$8C00  40                         LOADL_qimm   ; inline operand = 0
 >$8C01  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8C04  63                         PUSH_qimm   ; inline operand = 3
  $8C05  39                         PUSH_quick   ; inline operand = 9
  $8C06  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8C0A  8D 19                      BYTE_PUSH_imm1         +25
  $8C0C  6D                         PUSH_qimm   ; inline operand = 13
  $8C0D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8C11  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C14  B3                         PUSHL
  $8C15  8E C5 9D                   PUSH_imm2              $9DC5
  $8C18  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8C1C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C1F  D7 AA 8B                   JUMPT_abs              $8BAA
  $8C22  8D 1A                      BYTE_PUSH_imm1         +26
  $8C24  67                         PUSH_qimm   ; inline operand = 7
  $8C25  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8C29  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $8C2C  D8 0B 8D                   JUMPF_abs              $8D0B
  $8C2F  60                         PUSH_qimm   ; inline operand = 0
  $8C30  39                         PUSH_quick   ; inline operand = 9
  $8C31  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8C35  AC 1E 8B                   CALL_abs               $8B1E (draw_stat_footer) {bytecode}
  $8C38  CF                         RETURN
 >$8C39  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8C3C  53                         LOADR_qimm   ; inline operand = 3
  $8C3D  B5                         MULT
  $8C3E  19                         LOADR_quick   ; inline operand = 9
  $8C3F  BB                         ADD
  $8C40  8C 7E BF                   LOADR_imm2             $BF7E (ruler_stat_table)
  $8C43  BB                         ADD
  $8C44  D3                         BYTE_DEREF
  $8C45  B3                         PUSHL
  $8C46  09                         LOADL_quick   ; inline operand = 9
  $8C47  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8C4A  BB                         ADD
  $8C4B  D3                         BYTE_DEREF
  $8C4C  B4                         POPR
  $8C4D  BC                         SUB
  $8C4E  CD                         SWAP
  $8C4F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C52  BB                         ADD
  $8C53  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8C56  09                         LOADL_quick   ; inline operand = 9
  $8C57  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8C5A  BB                         ADD
  $8C5B  B3                         PUSHL
  $8C5C  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8C5F  53                         LOADR_qimm   ; inline operand = 3
  $8C60  B5                         MULT
  $8C61  19                         LOADR_quick   ; inline operand = 9
  $8C62  BB                         ADD
  $8C63  8C 7E BF                   LOADR_imm2             $BF7E (ruler_stat_table)
  $8C66  BB                         ADD
  $8C67  D3                         BYTE_DEREF
  $8C68  D4                         BYTE_POPSTORE
  $8C69  D6 04 8C                   JUMP_abs               $8C04
 >$8C6C  09                         LOADL_quick   ; inline operand = 9
  $8C6D  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8C70  BB                         ADD
  $8C71  D3                         BYTE_DEREF
  $8C72  B3                         PUSHL
  $8C73  E9 48 BE 02                CALL_abs_imm1          $BE48 {native}, $02
  $8C77  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8C7A  09                         LOADL_quick   ; inline operand = 9
  $8C7B  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8C7E  BB                         ADD
  $8C7F  D3                         BYTE_DEREF
  $8C80  B3                         PUSHL
  $8C81  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C84  B4                         POPR
  $8C85  C1                         CMPNE
  $8C86  D8 04 8C                   JUMPF_abs              $8C04
  $8C89  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C8C  50                         LOADR_qimm   ; inline operand = 0
  $8C8D  C8                         UCMPGT
  $8C8E  D8 04 8C                   JUMPF_abs              $8C04
  $8C91  09                         LOADL_quick   ; inline operand = 9
  $8C92  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8C95  BB                         ADD
  $8C96  B3                         PUSHL
  $8C97  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C9A  D4                         BYTE_POPSTORE
  $8C9B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C9E  D1                         DEC
  $8C9F  D6 01 8C                   JUMP_abs               $8C01
 >$8CA2  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8CA5  53                         LOADR_qimm   ; inline operand = 3
  $8CA6  B5                         MULT
  $8CA7  19                         LOADR_quick   ; inline operand = 9
  $8CA8  BB                         ADD
  $8CA9  8C 7E BF                   LOADR_imm2             $BF7E (ruler_stat_table)
  $8CAC  BB                         ADD
  $8CAD  D3                         BYTE_DEREF
  $8CAE  B3                         PUSHL
  $8CAF  09                         LOADL_quick   ; inline operand = 9
  $8CB0  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8CB3  BB                         ADD
  $8CB4  D3                         BYTE_DEREF
  $8CB5  B3                         PUSHL
  $8CB6  E9 61 BE 04                CALL_abs_imm1          $BE61 {native}, $04
  $8CBA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8CBD  09                         LOADL_quick   ; inline operand = 9
  $8CBE  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8CC1  BB                         ADD
  $8CC2  D3                         BYTE_DEREF
  $8CC3  B3                         PUSHL
  $8CC4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8CC7  B4                         POPR
  $8CC8  C1                         CMPNE
  $8CC9  D8 04 8C                   JUMPF_abs              $8C04
  $8CCC  09                         LOADL_quick   ; inline operand = 9
  $8CCD  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8CD0  BB                         ADD
  $8CD1  B3                         PUSHL
  $8CD2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8CD5  D4                         BYTE_POPSTORE
  $8CD6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8CD9  D0                         INC
  $8CDA  D6 01 8C                   JUMP_abs               $8C01
 >$8CDD  09                         LOADL_quick   ; inline operand = 9
  $8CDE  D7 EC 8C                   JUMPT_abs              $8CEC
  $8CE1  42                         LOADL_qimm   ; inline operand = 2
  $8CE2  29                         STORE_quick   ; inline operand = 9
  $8CE3  60                         PUSH_qimm   ; inline operand = 0
  $8CE4  62                         PUSH_qimm   ; inline operand = 2
 >$8CE5  E9 06 8B 04                CALL_abs_imm1          $8B06 (draw_stat_rows) {bytecode}, $04
  $8CE9  D6 AA 8B                   JUMP_abs               $8BAA
 >$8CEC  09                         LOADL_quick   ; inline operand = 9
  $8CED  D1                         DEC
  $8CEE  29                         STORE_quick   ; inline operand = 9
  $8CEF  09                         LOADL_quick   ; inline operand = 9
  $8CF0  D0                         INC
 >$8CF1  B3                         PUSHL
  $8CF2  39                         PUSH_quick   ; inline operand = 9
  $8CF3  D6 E5 8C                   JUMP_abs               $8CE5
 >$8CF6  09                         LOADL_quick   ; inline operand = 9
  $8CF7  52                         LOADR_qimm   ; inline operand = 2
  $8CF8  C0                         CMPEQ
  $8CF9  D8 03 8D                   JUMPF_abs              $8D03
  $8CFC  40                         LOADL_qimm   ; inline operand = 0
  $8CFD  29                         STORE_quick   ; inline operand = 9
  $8CFE  62                         PUSH_qimm   ; inline operand = 2
  $8CFF  60                         PUSH_qimm   ; inline operand = 0
  $8D00  D6 E5 8C                   JUMP_abs               $8CE5
 >$8D03  09                         LOADL_quick   ; inline operand = 9
  $8D04  D0                         INC
  $8D05  29                         STORE_quick   ; inline operand = 9
  $8D06  09                         LOADL_quick   ; inline operand = 9
  $8D07  D1                         DEC
  $8D08  D6 F1 8C                   JUMP_abs               $8CF1
 >$8D0B  40                         LOADL_qimm   ; inline operand = 0
  $8D0C  D6 42 8D                   JUMP_abs               $8D42
 >$8D0F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D12  8C 4B 7D                   LOADR_imm2             $7D4B (ruler_stat_buffer)
  $8D15  BB                         ADD
  $8D16  B3                         PUSHL
  $8D17  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D1A  B3                         PUSHL
  $8D1B  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8D1E  53                         LOADR_qimm   ; inline operand = 3
  $8D1F  B5                         MULT
  $8D20  B4                         POPR
  $8D21  BB                         ADD
  $8D22  8C 7E BF                   LOADR_imm2             $BF7E (ruler_stat_table)
  $8D25  BB                         ADD
  $8D26  D3                         BYTE_DEREF
  $8D27  D4                         BYTE_POPSTORE
  $8D28  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D2B  19                         LOADR_quick   ; inline operand = 9
  $8D2C  C0                         CMPEQ
  $8D2D  D8 34 8D                   JUMPF_abs              $8D34
  $8D30  43                         LOADL_qimm   ; inline operand = 3
  $8D31  D6 35 8D                   JUMP_abs               $8D35
 >$8D34  40                         LOADL_qimm   ; inline operand = 0
 >$8D35  B3                         PUSHL
  $8D36  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D39  B3                         PUSHL
  $8D3A  E9 BB 8A 04                CALL_abs_imm1          $8ABB (draw_stat_row) {bytecode}, $04
  $8D3E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D41  D0                         INC
 >$8D42  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8D45  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D48  53                         LOADR_qimm   ; inline operand = 3
  $8D49  C6                         UCMPLT
  $8D4A  D7 0F 8D                   JUMPT_abs              $8D0F
  $8D4D  89 32                      BYTE_LOADL_imm1        +50
  $8D4F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8D52  8D 19                      BYTE_PUSH_imm1         +25
  $8D54  6D                         PUSH_qimm   ; inline operand = 13
  $8D55  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8D59  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8D5C  B3                         PUSHL
  $8D5D  8E C9 9D                   PUSH_imm2              $9DC9
  $8D60  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8D64  AC 1E 8B                   CALL_abs               $8B1E (draw_stat_footer) {bytecode}
  $8D67  D6 AA 8B                   JUMP_abs               $8BAA

; ============================================================
; sub $8D6A   (frame_off=-4, body @ $8D6F)
; ============================================================
  $8D6F  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8D72  2B                         STORE_quick   ; inline operand = 11
  $8D73  40                         LOADL_qimm   ; inline operand = 0
  $8D74  2A                         STORE_quick   ; inline operand = 10
  $8D75  D6 A3 8D                   JUMP_abs               $8DA3
 >$8D78  0B                         LOADL_quick   ; inline operand = 11
  $8D79  7E                         ADD_qimm   ; inline operand = 14
  $8D7A  D3                         BYTE_DEREF
  $8D7B  8C FF 00                   LOADR_imm2             $00FF
  $8D7E  C0                         CMPEQ
  $8D7F  D8 8E 8D                   JUMPF_abs              $8D8E
  $8D82  8D 40                      BYTE_PUSH_imm1         +64
  $8D84  0B                         LOADL_quick   ; inline operand = 11
  $8D85  8F 11                      BYTE_ADD_imm1          +17
  $8D87  B4                         POPR
  $8D88  B3                         PUSHL
  $8D89  D3                         BYTE_DEREF
  $8D8A  DB                         OR
  $8D8B  D6 98 8D                   JUMP_abs               $8D98
 >$8D8E  8E BF 00                   PUSH_imm2              $00BF
  $8D91  0B                         LOADL_quick   ; inline operand = 11
  $8D92  8F 11                      BYTE_ADD_imm1          +17
  $8D94  B4                         POPR
  $8D95  B3                         PUSHL
  $8D96  D3                         BYTE_DEREF
  $8D97  DA                         AND
 >$8D98  D4                         BYTE_POPSTORE
  $8D99  0A                         LOADL_quick   ; inline operand = 10
  $8D9A  D0                         INC
  $8D9B  2A                         STORE_quick   ; inline operand = 10
  $8D9C  D1                         DEC
  $8D9D  0B                         LOADL_quick   ; inline operand = 11
  $8D9E  8F 19                      BYTE_ADD_imm1          +25
  $8DA0  2B                         STORE_quick   ; inline operand = 11
  $8DA1  8F E7                      BYTE_ADD_imm1          -25
 >$8DA3  0A                         LOADL_quick   ; inline operand = 10
  $8DA4  8B 29                      BYTE_LOADR_imm1        +41
  $8DA6  C6                         UCMPLT
  $8DA7  D7 78 8D                   JUMPT_abs              $8D78
  $8DAA  CF                         RETURN

; ============================================================
; sub $8DAB   (frame_off=-2, body @ $8DB0)
; ============================================================
  $8DB0  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $8DB3  8D 10                      BYTE_PUSH_imm1         +16
  $8DB5  60                         PUSH_qimm   ; inline operand = 0
  $8DB6  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $8DBA  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $8DBD  8D 1E                      BYTE_PUSH_imm1         +30
  $8DBF  8D 20                      BYTE_PUSH_imm1         +32
  $8DC1  60                         PUSH_qimm   ; inline operand = 0
  $8DC2  60                         PUSH_qimm   ; inline operand = 0
  $8DC3  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $8DC7  60                         PUSH_qimm   ; inline operand = 0
  $8DC8  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $8DCC  AC B3 80                   CALL_abs               $80B3 (redraw_map_w) {bytecode}
  $8DCF  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8DD2  8E CD 9D                   PUSH_imm2              $9DCD (msg_rule_which_province)
  $8DD5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8DD9  AC 6A 8D                   CALL_abs               $8D6A (clear_province_highlights) {bytecode}
  $8DDC  60                         PUSH_qimm   ; inline operand = 0
  $8DDD  8E A5 B8                   PUSH_imm2              $B8A5
  $8DE0  8E E0 00                   PUSH_imm2              $00E0
  $8DE3  62                         PUSH_qimm   ; inline operand = 2
  $8DE4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8DE8  2B                         STORE_quick   ; inline operand = 11
  $8DE9  8E 8D A4                   PUSH_imm2              $A48D
  $8DEC  8E E0 00                   PUSH_imm2              $00E0
  $8DEF  62                         PUSH_qimm   ; inline operand = 2
  $8DF0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8DF4  0B                         LOADL_quick   ; inline operand = 11
  $8DF5  D1                         DEC
  $8DF6  A9 3A 7D                   BYTE_STORE_abs         $7D3A (target_prov_idx)
  $8DF9  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8DFC  8D 10                      BYTE_PUSH_imm1         +16
  $8DFE  60                         PUSH_qimm   ; inline operand = 0
  $8DFF  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $8E03  61                         PUSH_qimm   ; inline operand = 1
  $8E04  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $8E08  8D 1E                      BYTE_PUSH_imm1         +30
  $8E0A  8D 20                      BYTE_PUSH_imm1         +32
  $8E0C  60                         PUSH_qimm   ; inline operand = 0
  $8E0D  60                         PUSH_qimm   ; inline operand = 0
  $8E0E  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $8E12  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $8E15  8D 10                      BYTE_PUSH_imm1         +16
  $8E17  60                         PUSH_qimm   ; inline operand = 0
  $8E18  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $8E1C  A5 3A 7D                   BYTE_LOADL_abs         $7D3A (target_prov_idx)
  $8E1F  D0                         INC
  $8E20  B3                         PUSHL
  $8E21  E9 58 94 02                CALL_abs_imm1          $9458 (draw_ruler_face) {bytecode}, $02
  $8E25  CF                         RETURN

; ============================================================
; sub $8E26   (frame_off=+0, body @ $8E2B)
; ============================================================
  $8E2B  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $8E2E  51                         LOADR_qimm   ; inline operand = 1
  $8E2F  C0                         CMPEQ
  $8E30  D8 37 8E                   JUMPF_abs              $8E37
  $8E33  40                         LOADL_qimm   ; inline operand = 0
  $8E34  D6 38 8E                   JUMP_abs               $8E38
 >$8E37  46                         LOADL_qimm   ; inline operand = 6
 >$8E38  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $8E3B  A5 4C 7D                   BYTE_LOADL_abs         $7D4C (cmd_subtarget)
  $8E3E  B3                         PUSHL
  $8E3F  A5 4B 7D                   BYTE_LOADL_abs         $7D4B (ruler_stat_buffer)
  $8E42  B4                         POPR
  $8E43  C8                         UCMPGT
  $8E44  D8 4B 8E                   JUMPF_abs              $8E4B
  $8E47  43                         LOADL_qimm   ; inline operand = 3
  $8E48  D6 4C 8E                   JUMP_abs               $8E4C
 >$8E4B  40                         LOADL_qimm   ; inline operand = 0
 >$8E4C  CD                         SWAP
  $8E4D  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $8E50  BB                         ADD
  $8E51  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $8E54  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $8E57  51                         LOADR_qimm   ; inline operand = 1
  $8E58  BE                         URSHIFT
  $8E59  CD                         SWAP
  $8E5A  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $8E5D  BB                         ADD
  $8E5E  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $8E61  8A D9 00                   LOADL_imm2             $00D9
  $8E64  CD                         SWAP
  $8E65  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $8E68  BB                         ADD
  $8E69  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
  $8E6C  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $8E6F  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $8E72  B3                         PUSHL
  $8E73  8D 15                      BYTE_PUSH_imm1         +21
  $8E75  62                         PUSH_qimm   ; inline operand = 2
  $8E76  E9 15 80 06                CALL_abs_imm1          $8015 (draw_portrait_w) {bytecode}, $06
  $8E7A  CF                         RETURN

; ============================================================
; sub $8E7B   (frame_off=+0, body @ $8E80)
; ============================================================
  $8E80  AC EA 89                   CALL_abs               $89EA (prompt_birth_month) {bytecode}
  $8E83  AC 1C 8A                   CALL_abs               $8A1C (prompt_birth_day) {bytecode}
  $8E86  AC 4F 8A                   CALL_abs               $8A4F (prompt_birth_year) {bytecode}
  $8E89  CF                         RETURN

; ============================================================
; sub $8E8A   (frame_off=+0, body @ $8E8F)
; ============================================================
  $8E8F  AC 31 8B                   CALL_abs               $8B31 (allocate_ruler_stats) {bytecode}
  $8E92  AC 26 8E                   CALL_abs               $8E26 (compute_ruler_face) {bytecode}
  $8E95  A5 3A 7D                   BYTE_LOADL_abs         $7D3A (target_prov_idx)
  $8E98  D0                         INC
  $8E99  B3                         PUSHL
  $8E9A  E9 58 94 02                CALL_abs_imm1          $9458 (draw_ruler_face) {bytecode}, $02
  $8E9E  CF                         RETURN

; ============================================================
; sub $8E9F   (frame_off=-2, body @ $8EA4)
; ============================================================
 >$8EA4  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $8EA7  8E E2 9D                   PUSH_imm2              $9DE2 (msg_everything_ok)
  $8EAA  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8EAE  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $8EB1  D8 B5 8E                   JUMPF_abs              $8EB5
  $8EB4  CF                         RETURN
 >$8EB5  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $8EB8  61                         PUSH_qimm   ; inline operand = 1
  $8EB9  65                         PUSH_qimm   ; inline operand = 5
  $8EBA  62                         PUSH_qimm   ; inline operand = 2
  $8EBB  60                         PUSH_qimm   ; inline operand = 0
  $8EBC  68                         PUSH_qimm   ; inline operand = 8
  $8EBD  63                         PUSH_qimm   ; inline operand = 3
  $8EBE  65                         PUSH_qimm   ; inline operand = 5
  $8EBF  8E F1 9D                   PUSH_imm2              $9DF1 (msg_change_what_9df1)
  $8EC2  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $8EC6  2B                         STORE_quick   ; inline operand = 11
  $8EC7  0B                         LOADL_quick   ; inline operand = 11
  $8EC8  D5 FF FF 05 00 A4 8E D9 8E DF 8E E2 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 1=>$8ED9 2=>$8EDF 3=>$8EE2 4=>$8EE5 5=>$8EEB default=>$8EA4
 >$8ED9  AC 51 91                   CALL_abs               $9151 (enter_ruler_name) {bytecode}
  $8EDC  D6 A4 8E                   JUMP_abs               $8EA4
 >$8EDF  AC 7B 8E                   CALL_abs               $8E7B (prompt_birthdate) {bytecode}
 >$8EE2  AC 82 8A                   CALL_abs               $8A82 (prompt_ruler_sex) {bytecode}
 >$8EE5  AC 8A 8E                   CALL_abs               $8E8A (finalize_custom_ruler) {bytecode}
  $8EE8  D6 A4 8E                   JUMP_abs               $8EA4
 >$8EEB  AC AB 8D                   CALL_abs               $8DAB (pick_start_province) {bytecode}
  $8EEE  D6 A4 8E                   JUMP_abs               $8EA4

; ============================================================
; sub $8EF1   (frame_off=+0, body @ $8EF6)
; ============================================================
  $8EF6  65                         PUSH_qimm   ; inline operand = 5
  $8EF7  66                         PUSH_qimm   ; inline operand = 6
  $8EF8  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8EFC  8E FE 9D                   PUSH_imm2              $9DFE
  $8EFF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8F03  8E 05 9E                   PUSH_imm2              $9E05 (msg_new_ruler_data)
  $8F06  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8F0A  8E 16 9E                   PUSH_imm2              $9E16
  $8F0D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8F11  68                         PUSH_qimm   ; inline operand = 8
  $8F12  64                         PUSH_qimm   ; inline operand = 4
  $8F13  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8F17  8E 1A 9E                   PUSH_imm2              $9E1A (msg_1_name_2_birthdate_age)
  $8F1A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8F1E  8E 73 9E                   PUSH_imm2              $9E73
  $8F21  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8F25  CF                         RETURN

; ============================================================
; sub $8F26   (frame_off=+0, body @ $8F2B)
; ============================================================
  $8F2B  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $8F2E  8D 10                      BYTE_PUSH_imm1         +16
  $8F30  60                         PUSH_qimm   ; inline operand = 0
  $8F31  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $8F35  61                         PUSH_qimm   ; inline operand = 1
  $8F36  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $8F3A  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8F3D  AC F1 8E                   CALL_abs               $8EF1 (draw_custom_intro) {bytecode}
  $8F40  A5 3A 7D                   BYTE_LOADL_abs         $7D3A (target_prov_idx)
  $8F43  D0                         INC
  $8F44  B3                         PUSHL
  $8F45  E9 58 94 02                CALL_abs_imm1          $9458 (draw_ruler_face) {bytecode}, $02
  $8F49  8D 10                      BYTE_PUSH_imm1         +16
  $8F4B  60                         PUSH_qimm   ; inline operand = 0
  $8F4C  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $8F50  AC 51 91                   CALL_abs               $9151 (enter_ruler_name) {bytecode}
  $8F53  AC 7B 8E                   CALL_abs               $8E7B (prompt_birthdate) {bytecode}
  $8F56  AC 82 8A                   CALL_abs               $8A82 (prompt_ruler_sex) {bytecode}
  $8F59  AC 31 8B                   CALL_abs               $8B31 (allocate_ruler_stats) {bytecode}
  $8F5C  AC 26 8E                   CALL_abs               $8E26 (compute_ruler_face) {bytecode}
  $8F5F  AC 9F 8E                   CALL_abs               $8E9F (custom_ruler_menu) {bytecode}
  $8F62  8D 10                      BYTE_PUSH_imm1         +16
  $8F64  60                         PUSH_qimm   ; inline operand = 0
  $8F65  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $8F69  60                         PUSH_qimm   ; inline operand = 0
  $8F6A  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $8F6E  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8F71  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $8F74  AC B3 80                   CALL_abs               $80B3 (redraw_map_w) {bytecode}
  $8F77  8D 10                      BYTE_PUSH_imm1         +16
  $8F79  60                         PUSH_qimm   ; inline operand = 0
  $8F7A  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $8F7E  CF                         RETURN

; ============================================================
; sub $8F7F   (frame_off=+0, body @ $8F84)
; ============================================================
  $8F84  60                         PUSH_qimm   ; inline operand = 0
  $8F85  67                         PUSH_qimm   ; inline operand = 7
  $8F86  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $8F89  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8F8D  60                         PUSH_qimm   ; inline operand = 0
  $8F8E  67                         PUSH_qimm   ; inline operand = 7
  $8F8F  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $8F92  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8F96  60                         PUSH_qimm   ; inline operand = 0
  $8F97  67                         PUSH_qimm   ; inline operand = 7
  $8F98  8E 60 7D                   PUSH_imm2              $7D60
  $8F9B  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8F9F  40                         LOADL_qimm   ; inline operand = 0
  $8FA0  A9 00 7D                   BYTE_STORE_abs         $7D00
  $8FA3  60                         PUSH_qimm   ; inline operand = 0
  $8FA4  60                         PUSH_qimm   ; inline operand = 0
  $8FA5  61                         PUSH_qimm   ; inline operand = 1
  $8FA6  6E                         PUSH_qimm   ; inline operand = 14
  $8FA7  68                         PUSH_qimm   ; inline operand = 8
  $8FA8  6E                         PUSH_qimm   ; inline operand = 14
  $8FA9  67                         PUSH_qimm   ; inline operand = 7
  $8FAA  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8FAE  CF                         RETURN

; ============================================================
; sub $8FAF   (frame_off=-5, body @ $8FB4)
; ============================================================
  $8FB4  A5 00 7D                   BYTE_LOADL_abs         $7D00
  $8FB7  D8 BF 8F                   JUMPF_abs              $8FBF
  $8FBA  89 15                      BYTE_LOADL_imm1        +21
  $8FBC  D6 C0 8F                   JUMP_abs               $8FC0
 >$8FBF  4E                         LOADL_qimm   ; inline operand = 14
 >$8FC0  2A                         STORE_quick   ; inline operand = 10
  $8FC1  40                         LOADL_qimm   ; inline operand = 0
  $8FC2  2B                         STORE_quick   ; inline operand = 11
  $8FC3  41                         LOADL_qimm   ; inline operand = 1
  $8FC4  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8FC7  D6 F8 8F                   JUMP_abs               $8FF8
 >$8FCA  0B                         LOADL_quick   ; inline operand = 11
  $8FCB  8C 60 7D                   LOADR_imm2             $7D60
  $8FCE  BB                         ADD
  $8FCF  D3                         BYTE_DEREF
  $8FD0  D7 D7 8F                   JUMPT_abs              $8FD7
  $8FD3  40                         LOADL_qimm   ; inline operand = 0
  $8FD4  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$8FD7  60                         PUSH_qimm   ; inline operand = 0
  $8FD8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8FDB  D8 E7 8F                   JUMPF_abs              $8FE7
  $8FDE  0B                         LOADL_quick   ; inline operand = 11
  $8FDF  8C 60 7D                   LOADR_imm2             $7D60
  $8FE2  BB                         ADD
  $8FE3  D3                         BYTE_DEREF
  $8FE4  D6 E8 8F                   JUMP_abs               $8FE8
 >$8FE7  40                         LOADL_qimm   ; inline operand = 0
 >$8FE8  B3                         PUSHL
  $8FE9  61                         PUSH_qimm   ; inline operand = 1
  $8FEA  61                         PUSH_qimm   ; inline operand = 1
  $8FEB  68                         PUSH_qimm   ; inline operand = 8
  $8FEC  0A                         LOADL_quick   ; inline operand = 10
  $8FED  1B                         LOADR_quick   ; inline operand = 11
  $8FEE  BB                         ADD
  $8FEF  B3                         PUSHL
  $8FF0  67                         PUSH_qimm   ; inline operand = 7
  $8FF1  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8FF5  0B                         LOADL_quick   ; inline operand = 11
  $8FF6  D0                         INC
  $8FF7  2B                         STORE_quick   ; inline operand = 11
 >$8FF8  0B                         LOADL_quick   ; inline operand = 11
  $8FF9  56                         LOADR_qimm   ; inline operand = 6
  $8FFA  C2                         SCMPLT
  $8FFB  D7 CA 8F                   JUMPT_abs              $8FCA
  $8FFE  CF                         RETURN

; ============================================================
; sub $8FFF   (frame_off=-13, body @ $9004)
; ============================================================
  $9004  AC C9 89                   CALL_abs               $89C9 (draw_setup_window) {bytecode}
  $9007  AC 7F 8F                   CALL_abs               $8F7F (init_name_entry) {bytecode}
  $900A  40                         LOADL_qimm   ; inline operand = 0
  $900B  2B                         STORE_quick   ; inline operand = 11
 >$900C  40                         LOADL_qimm   ; inline operand = 0
  $900D  2A                         STORE_quick   ; inline operand = 10
 >$900E  40                         LOADL_qimm   ; inline operand = 0
  $900F  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $9012  D6 20 91                   JUMP_abs               $9120
 >$9015  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $9018  D7 47 90                   JUMPT_abs              $9047
  $901B  8D 16                      BYTE_PUSH_imm1         +22
  $901D  67                         PUSH_qimm   ; inline operand = 7
  $901E  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $9022  8E 86 9E                   PUSH_imm2              $9E86 (msg_enter)
  $9025  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9029  A5 00 7D                   BYTE_LOADL_abs         $7D00
  $902C  D7 35 90                   JUMPT_abs              $9035
  $902F  8E 8D 9E                   PUSH_imm2              $9E8D
  $9032  D6 38 90                   JUMP_abs               $9038
 >$9035  8E 93 9E                   PUSH_imm2              $9E93
 >$9038  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $903C  8E 9A 9E                   PUSH_imm2              $9E9A (msg_name)
  $903F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9043  41                         LOADL_qimm   ; inline operand = 1
  $9044  A2 F3 FF                   BYTE_STORE_far         $FFF3
 >$9047  AC AF 8F                   CALL_abs               $8FAF (draw_entered_name) {bytecode}
  $904A  61                         PUSH_qimm   ; inline operand = 1
  $904B  64                         PUSH_qimm   ; inline operand = 4
  $904C  62                         PUSH_qimm   ; inline operand = 2
  $904D  62                         PUSH_qimm   ; inline operand = 2
  $904E  6B                         PUSH_qimm   ; inline operand = 11
  $904F  67                         PUSH_qimm   ; inline operand = 7
  $9050  8D 20                      BYTE_PUSH_imm1         +32
  $9052  8E A1 9E                   PUSH_imm2              $9EA1
  $9055  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $9059  29                         STORE_quick   ; inline operand = 9
  $905A  8B FF                      BYTE_LOADR_imm1        -1
  $905C  C0                         CMPEQ
  $905D  D8 6A 90                   JUMPF_abs              $906A
  $9060  AC 7F 8F                   CALL_abs               $8F7F (init_name_entry) {bytecode}
  $9063  40                         LOADL_qimm   ; inline operand = 0
  $9064  2A                         STORE_quick   ; inline operand = 10
  $9065  40                         LOADL_qimm   ; inline operand = 0
  $9066  2B                         STORE_quick   ; inline operand = 11
  $9067  D6 0E 90                   JUMP_abs               $900E
 >$906A  09                         LOADL_quick   ; inline operand = 9
  $906B  8B 20                      BYTE_LOADR_imm1        +32
  $906D  C0                         CMPEQ
  $906E  D8 C1 90                   JUMPF_abs              $90C1
  $9071  0B                         LOADL_quick   ; inline operand = 11
  $9072  D7 8F 90                   JUMPT_abs              $908F
  $9075  0A                         LOADL_quick   ; inline operand = 10
  $9076  D7 8F 90                   JUMPT_abs              $908F
  $9079  8E A2 9E                   PUSH_imm2              $9EA2
  $907C  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $907F  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $9083  8E A6 9E                   PUSH_imm2              $9EA6
  $9086  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $9089  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $908D  41                         LOADL_qimm   ; inline operand = 1
  $908E  CF                         RETURN
 >$908F  0B                         LOADL_quick   ; inline operand = 11
  $9090  D7 B5 90                   JUMPT_abs              $90B5
  $9093  8E 60 7D                   PUSH_imm2              $7D60
  $9096  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $9099  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $909D  60                         PUSH_qimm   ; inline operand = 0
  $909E  67                         PUSH_qimm   ; inline operand = 7
  $909F  8E 60 7D                   PUSH_imm2              $7D60
  $90A2  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $90A6  40                         LOADL_qimm   ; inline operand = 0
  $90A7  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $90AA  41                         LOADL_qimm   ; inline operand = 1
  $90AB  A9 00 7D                   BYTE_STORE_abs         $7D00
  $90AE  0B                         LOADL_quick   ; inline operand = 11
  $90AF  D0                         INC
  $90B0  2B                         STORE_quick   ; inline operand = 11
  $90B1  40                         LOADL_qimm   ; inline operand = 0
  $90B2  D6 1F 91                   JUMP_abs               $911F
 >$90B5  8E 60 7D                   PUSH_imm2              $7D60
  $90B8  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $90BB  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $90BF  40                         LOADL_qimm   ; inline operand = 0
  $90C0  CF                         RETURN
 >$90C1  09                         LOADL_quick   ; inline operand = 9
  $90C2  D1                         DEC
  $90C3  29                         STORE_quick   ; inline operand = 9
  $90C4  09                         LOADL_quick   ; inline operand = 9
  $90C5  52                         LOADR_qimm   ; inline operand = 2
  $90C6  BE                         URSHIFT
  $90C7  8C 7A 9E                   LOADR_imm2             $9E7A
  $90CA  BB                         ADD
  $90CB  D3                         BYTE_DEREF
  $90CC  28                         STORE_quick   ; inline operand = 8
  $90CD  09                         LOADL_quick   ; inline operand = 9
  $90CE  53                         LOADR_qimm   ; inline operand = 3
  $90CF  DA                         AND
  $90D0  8C 82 9E                   LOADR_imm2             $9E82
  $90D3  BB                         ADD
  $90D4  D3                         BYTE_DEREF
  $90D5  27                         STORE_quick   ; inline operand = 7
  $90D6  8E FF 00                   PUSH_imm2              $00FF
  $90D9  DE F4 FF                   LEAL_far               $FFF4
  $90DC  B3                         PUSHL
  $90DD  DE F5 FF                   LEAL_far               $FFF5
  $90E0  B3                         PUSHL
  $90E1  61                         PUSH_qimm   ; inline operand = 1
  $90E2  61                         PUSH_qimm   ; inline operand = 1
  $90E3  37                         PUSH_quick   ; inline operand = 7
  $90E4  38                         PUSH_quick   ; inline operand = 8
  $90E5  8D 18                      BYTE_PUSH_imm1         +24
  $90E7  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $90EB  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $90EE  8C E2 00                   LOADR_imm2             $00E2
  $90F1  C0                         CMPEQ
  $90F2  D8 0B 91                   JUMPF_abs              $910B
  $90F5  0A                         LOADL_quick   ; inline operand = 10
  $90F6  D8 FE 90                   JUMPF_abs              $90FE
  $90F9  0A                         LOADL_quick   ; inline operand = 10
  $90FA  D1                         DEC
  $90FB  D6 FF 90                   JUMP_abs               $90FF
 >$90FE  40                         LOADL_qimm   ; inline operand = 0
 >$90FF  2A                         STORE_quick   ; inline operand = 10
  $9100  0A                         LOADL_quick   ; inline operand = 10
  $9101  8C 60 7D                   LOADR_imm2             $7D60
  $9104  BB                         ADD
  $9105  B3                         PUSHL
  $9106  40                         LOADL_qimm   ; inline operand = 0
  $9107  D4                         BYTE_POPSTORE
  $9108  D6 20 91                   JUMP_abs               $9120
 >$910B  0A                         LOADL_quick   ; inline operand = 10
  $910C  8C 60 7D                   LOADR_imm2             $7D60
  $910F  BB                         ADD
  $9110  B3                         PUSHL
  $9111  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $9114  D4                         BYTE_POPSTORE
  $9115  0A                         LOADL_quick   ; inline operand = 10
  $9116  8C 61 7D                   LOADR_imm2             $7D61
  $9119  BB                         ADD
  $911A  B3                         PUSHL
  $911B  40                         LOADL_qimm   ; inline operand = 0
  $911C  D4                         BYTE_POPSTORE
  $911D  0A                         LOADL_quick   ; inline operand = 10
  $911E  D0                         INC
 >$911F  2A                         STORE_quick   ; inline operand = 10
 >$9120  0A                         LOADL_quick   ; inline operand = 10
  $9121  56                         LOADR_qimm   ; inline operand = 6
  $9122  C2                         SCMPLT
  $9123  D7 15 90                   JUMPT_abs              $9015
  $9126  AC AF 8F                   CALL_abs               $8FAF (draw_entered_name) {bytecode}
  $9129  8E 60 7D                   PUSH_imm2              $7D60
  $912C  0B                         LOADL_quick   ; inline operand = 11
  $912D  D7 36 91                   JUMPT_abs              $9136
  $9130  8A 3B 7D                   LOADL_imm2             $7D3B (ruler_name_buffer)
  $9133  D6 39 91                   JUMP_abs               $9139
 >$9136  8A 42 7D                   LOADL_imm2             $7D42 (cmd_target_officer)
 >$9139  B3                         PUSHL
  $913A  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $913E  40                         LOADL_qimm   ; inline operand = 0
  $913F  A9 60 7D                   BYTE_STORE_abs         $7D60
  $9142  0B                         LOADL_quick   ; inline operand = 11
  $9143  D0                         INC
  $9144  2B                         STORE_quick   ; inline operand = 11
  $9145  41                         LOADL_qimm   ; inline operand = 1
  $9146  A9 00 7D                   BYTE_STORE_abs         $7D00
  $9149  0B                         LOADL_quick   ; inline operand = 11
  $914A  52                         LOADR_qimm   ; inline operand = 2
  $914B  C2                         SCMPLT
  $914C  D7 0C 90                   JUMPT_abs              $900C
  $914F  40                         LOADL_qimm   ; inline operand = 0
  $9150  CF                         RETURN

; ============================================================
; sub $9151   (frame_off=-2, body @ $9156)
; ============================================================
  $9156  60                         PUSH_qimm   ; inline operand = 0
  $9157  69                         PUSH_qimm   ; inline operand = 9
  $9158  65                         PUSH_qimm   ; inline operand = 5
  $9159  8E 6F AB                   PUSH_imm2              $AB6F
  $915C  8E E0 00                   PUSH_imm2              $00E0
  $915F  62                         PUSH_qimm   ; inline operand = 2
  $9160  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9164  AC 7D BE                   CALL_abs               $BE7D {native}
  $9167  AC FF 8F                   CALL_abs               $8FFF (name_entry_input) {bytecode}
  $916A  D7 7B 91                   JUMPT_abs              $917B
  $916D  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $9170  E9 F3 BE 02                CALL_abs_imm1          $BEF3 {native}, $02
  $9174  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $9177  E9 F3 BE 02                CALL_abs_imm1          $BEF3 {native}, $02
 >$917B  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $917E  E9 79 E1 02                CALL_abs_imm1          $E179 (strlen) {bytecode}, $02
  $9182  B3                         PUSHL
  $9183  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $9186  E9 79 E1 02                CALL_abs_imm1          $E179 (strlen) {bytecode}, $02
  $918A  B4                         POPR
  $918B  BB                         ADD
  $918C  D0                         INC
  $918D  2B                         STORE_quick   ; inline operand = 11
  $918E  68                         PUSH_qimm   ; inline operand = 8
  $918F  6E                         PUSH_qimm   ; inline operand = 14
  $9190  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $9194  8E 3B 7D                   PUSH_imm2              $7D3B (ruler_name_buffer)
  $9197  8E AC 9E                   PUSH_imm2              $9EAC
  $919A  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $919E  8E 42 7D                   PUSH_imm2              $7D42 (cmd_target_officer)
  $91A1  8E AF 9E                   PUSH_imm2              $9EAF
  $91A4  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $91A8  60                         PUSH_qimm   ; inline operand = 0
  $91A9  60                         PUSH_qimm   ; inline operand = 0
  $91AA  61                         PUSH_qimm   ; inline operand = 1
  $91AB  4D                         LOADL_qimm   ; inline operand = 13
  $91AC  1B                         LOADR_quick   ; inline operand = 11
  $91AD  BC                         SUB
  $91AE  B3                         PUSHL
  $91AF  68                         PUSH_qimm   ; inline operand = 8
  $91B0  0B                         LOADL_quick   ; inline operand = 11
  $91B1  7E                         ADD_qimm   ; inline operand = 14
  $91B2  B3                         PUSHL
  $91B3  67                         PUSH_qimm   ; inline operand = 7
  $91B4  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $91B8  8E FD AB                   PUSH_imm2              $ABFD
  $91BB  8E E0 00                   PUSH_imm2              $00E0
  $91BE  62                         PUSH_qimm   ; inline operand = 2
  $91BF  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $91C3  CF                         RETURN

; ============================================================
; sub $91C4   (frame_off=+0, body @ $91C9)
; ============================================================
  $91C9  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $91CC  8E BF 9E                   PUSH_imm2              $9EBF (msg_everything)
  $91CF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $91D3  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $91D6  CF                         RETURN

; ============================================================
; sub $91D7   (frame_off=+0, body @ $91DC)
; ============================================================
  $91DC  8D 10                      BYTE_PUSH_imm1         +16
  $91DE  8D 14                      BYTE_PUSH_imm1         +20
  $91E0  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $91E4  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $91E7  B3                         PUSHL
  $91E8  8E CB 9E                   PUSH_imm2              $9ECB (msg_level)
  $91EB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $91EF  CF                         RETURN

; ============================================================
; sub $91F0   (frame_off=-4, body @ $91F5)
; ============================================================
  $91F5  41                         LOADL_qimm   ; inline operand = 1
  $91F6  2B                         STORE_quick   ; inline operand = 11
  $91F7  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $91FA  8E D4 9E                   PUSH_imm2              $9ED4 (msg_select_game_level)
  $91FD  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9201  A4 8C 7C                   LOADL_abs              $7C8C (cursor_x_save)
  $9204  2A                         STORE_quick   ; inline operand = 10
 >$9205  0A                         LOADL_quick   ; inline operand = 10
  $9206  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $9209  63                         PUSH_qimm   ; inline operand = 3
  $920A  61                         PUSH_qimm   ; inline operand = 1
  $920B  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $920F  2B                         STORE_quick   ; inline operand = 11
  $9210  0B                         LOADL_quick   ; inline operand = 11
  $9211  8B FF                      BYTE_LOADR_imm1        -1
  $9213  C1                         CMPNE
  $9214  D8 05 92                   JUMPF_abs              $9205
  $9217  0B                         LOADL_quick   ; inline operand = 11
  $9218  A9 44 78                   BYTE_STORE_abs         $7844 (difficulty)
  $921B  AC D7 91                   CALL_abs               $91D7 (draw_difficulty) {bytecode}
  $921E  CF                         RETURN

; ============================================================
; sub $921F   (frame_off=+0, body @ $9224)
; ============================================================
  $9224  8D 12                      BYTE_PUSH_imm1         +18
  $9226  8D 14                      BYTE_PUSH_imm1         +20
  $9228  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $922C  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $922F  58                         LOADR_qimm   ; inline operand = 8
  $9230  DA                         AND
  $9231  D8 38 92                   JUMPF_abs              $9238
  $9234  40                         LOADL_qimm   ; inline operand = 0
  $9235  D6 39 92                   JUMP_abs               $9239
 >$9238  41                         LOADL_qimm   ; inline operand = 1
 >$9239  D2                         LSHIFT1
  $923A  8C B4 9E                   LOADR_imm2             $9EB4
  $923D  BB                         ADD
  $923E  B0                         DEREF
  $923F  B3                         PUSHL
  $9240  8E E6 9E                   PUSH_imm2              $9EE6
  $9243  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9247  CF                         RETURN

; ============================================================
; sub $9248   (frame_off=+0, body @ $924D)
; ============================================================
  $924D  AC 03 80                   CALL_abs               $8003 (draw_setup_banner) {bytecode}
  $9250  8E F1 9E                   PUSH_imm2              $9EF1 (msg_view_other_wars)
  $9253  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9257  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $925A  D8 66 92                   JUMPF_abs              $9266
  $925D  48                         LOADL_qimm   ; inline operand = 8
  $925E  CD                         SWAP
  $925F  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $9262  DB                         OR
  $9263  D6 6E 92                   JUMP_abs               $926E
 >$9266  8A F7 00                   LOADL_imm2             $00F7
  $9269  CD                         SWAP
  $926A  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $926D  DA                         AND
 >$926E  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $9271  AC 1F 92                   CALL_abs               $921F (draw_event_setting) {bytecode}
  $9274  CF                         RETURN

; ============================================================
; sub $9275   (frame_off=-4, body @ $927A)
; ============================================================
  $927A  0C                         LOADL_quick   ; inline operand = 12
  $927B  72                         ADD_qimm   ; inline operand = 2
  $927C  D6 CE 92                   JUMP_abs               $92CE
 >$927F  8E D0 07                   PUSH_imm2              $07D0
  $9282  0B                         LOADL_quick   ; inline operand = 11
  $9283  78                         ADD_qimm   ; inline operand = 8
  $9284  B4                         POPR
  $9285  B3                         PUSHL
  $9286  B0                         DEREF
  $9287  BB                         ADD
  $9288  B1                         POPSTORE
  $9289  8E C8 00                   PUSH_imm2              $00C8
  $928C  0B                         LOADL_quick   ; inline operand = 11
  $928D  7A                         ADD_qimm   ; inline operand = 10
  $928E  B4                         POPR
  $928F  B3                         PUSHL
  $9290  B0                         DEREF
  $9291  BB                         ADD
  $9292  B1                         POPSTORE
  $9293  0B                         LOADL_quick   ; inline operand = 11
  $9294  8F 15                      BYTE_ADD_imm1          +21
  $9296  B3                         PUSHL
  $9297  8D 15                      BYTE_PUSH_imm1         +21
  $9299  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $929D  8F 41                      BYTE_ADD_imm1          +65
  $929F  D4                         BYTE_POPSTORE
  $92A0  0B                         LOADL_quick   ; inline operand = 11
  $92A1  8F 14                      BYTE_ADD_imm1          +20
  $92A3  B3                         PUSHL
  $92A4  8D 15                      BYTE_PUSH_imm1         +21
  $92A6  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $92AA  8F 41                      BYTE_ADD_imm1          +65
  $92AC  D4                         BYTE_POPSTORE
  $92AD  0B                         LOADL_quick   ; inline operand = 11
  $92AE  8F 16                      BYTE_ADD_imm1          +22
  $92B0  B3                         PUSHL
  $92B1  8D 15                      BYTE_PUSH_imm1         +21
  $92B3  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $92B7  8F 41                      BYTE_ADD_imm1          +65
  $92B9  D4                         BYTE_POPSTORE
  $92BA  0B                         LOADL_quick   ; inline operand = 11
  $92BB  72                         ADD_qimm   ; inline operand = 2
  $92BC  D6 C7 92                   JUMP_abs               $92C7
 >$92BF  0A                         LOADL_quick   ; inline operand = 10
  $92C0  8F 10                      BYTE_ADD_imm1          +16
  $92C2  B3                         PUSHL
  $92C3  89 50                      BYTE_LOADL_imm1        +80
  $92C5  D4                         BYTE_POPSTORE
  $92C6  0A                         LOADL_quick   ; inline operand = 10
 >$92C7  B0                         DEREF
  $92C8  2A                         STORE_quick   ; inline operand = 10
  $92C9  0A                         LOADL_quick   ; inline operand = 10
  $92CA  D7 BF 92                   JUMPT_abs              $92BF
  $92CD  0B                         LOADL_quick   ; inline operand = 11
 >$92CE  B0                         DEREF
  $92CF  2B                         STORE_quick   ; inline operand = 11
  $92D0  0B                         LOADL_quick   ; inline operand = 11
  $92D1  D7 7F 92                   JUMPT_abs              $927F
  $92D4  CF                         RETURN

; ============================================================
; sub $92D5   (frame_off=-3, body @ $92DA)
; ============================================================
  $92DA  40                         LOADL_qimm   ; inline operand = 0
  $92DB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $92DE  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $92E1  2B                         STORE_quick   ; inline operand = 11
  $92E2  D6 FD 92                   JUMP_abs               $92FD
 >$92E5  8D 30                      BYTE_PUSH_imm1         +48
  $92E7  0B                         LOADL_quick   ; inline operand = 11
  $92E8  8F 11                      BYTE_ADD_imm1          +17
  $92EA  B4                         POPR
  $92EB  B3                         PUSHL
  $92EC  D3                         BYTE_DEREF
  $92ED  DB                         OR
  $92EE  D4                         BYTE_POPSTORE
  $92EF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $92F2  D0                         INC
  $92F3  A2 FD FF                   BYTE_STORE_far         $FFFD
  $92F6  D1                         DEC
  $92F7  0B                         LOADL_quick   ; inline operand = 11
  $92F8  8F 19                      BYTE_ADD_imm1          +25
  $92FA  2B                         STORE_quick   ; inline operand = 11
  $92FB  8F E7                      BYTE_ADD_imm1          -25
 >$92FD  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9300  8B 29                      BYTE_LOADR_imm1        +41
  $9302  C6                         UCMPLT
  $9303  D7 E5 92                   JUMPT_abs              $92E5
  $9306  CF                         RETURN

; ============================================================
; sub $9307   (frame_off=-27, body @ $930C)
; ============================================================
  $930C  AC D5 92                   CALL_abs               $92D5 (set_all_provinces_flag) {bytecode}
  $930F  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $9312  D2                         LSHIFT1
  $9313  D1                         DEC
  $9314  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9317  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $931A  59                         LOADR_qimm   ; inline operand = 9
  $931B  B5                         MULT
  $931C  8C 01 9F                   LOADR_imm2             $9F01
  $931F  BB                         ADD
  $9320  21                         STORE_quick   ; inline operand = 1
  $9321  40                         LOADL_qimm   ; inline operand = 0
  $9322  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9325  D6 5B 93                   JUMP_abs               $935B
 >$9328  01                         LOADL_quick   ; inline operand = 1
  $9329  D3                         BYTE_DEREF
  $932A  8C FF 00                   LOADR_imm2             $00FF
  $932D  C0                         CMPEQ
  $932E  D7 67 93                   JUMPT_abs              $9367
  $9331  01                         LOADL_quick   ; inline operand = 1
  $9332  D3                         BYTE_DEREF
  $9333  8B 22                      BYTE_LOADR_imm1        +34
  $9335  B5                         MULT
  $9336  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9339  BB                         ADD
  $933A  85 E5                      STORE_near             $E5
  $933C  81 E5                      LOADL_near             $E5
  $933E  B0                         DEREF
  $933F  D8 58 93                   JUMPF_abs              $9358
  $9342  87 E5                      PUSH_near              $E5
  $9344  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $9348  D7 58 93                   JUMPT_abs              $9358
  $934B  87 E5                      PUSH_near              $E5
  $934D  E9 75 92 02                CALL_abs_imm1          $9275 (boost_custom_province) {bytecode}, $02
  $9351  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9354  D0                         INC
  $9355  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$9358  01                         LOADL_quick   ; inline operand = 1
  $9359  D0                         INC
  $935A  21                         STORE_quick   ; inline operand = 1
 >$935B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $935E  B3                         PUSHL
  $935F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9362  B4                         POPR
  $9363  C6                         UCMPLT
  $9364  D7 28 93                   JUMPT_abs              $9328
 >$9367  CF                         RETURN

; ============================================================
; sub $9368   (frame_off=-1, body @ $936D)
; ============================================================
  $936D  40                         LOADL_qimm   ; inline operand = 0
  $936E  D6 89 93                   JUMP_abs               $9389
 >$9371  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9374  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $9377  BB                         ADD
  $9378  B3                         PUSHL
  $9379  40                         LOADL_qimm   ; inline operand = 0
  $937A  D4                         BYTE_POPSTORE
  $937B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $937E  8C 04 7D                   LOADR_imm2             $7D04
  $9381  BB                         ADD
  $9382  B3                         PUSHL
  $9383  40                         LOADL_qimm   ; inline operand = 0
  $9384  D4                         BYTE_POPSTORE
  $9385  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9388  D0                         INC
 >$9389  A2 FF FF                   BYTE_STORE_far         $FFFF
  $938C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $938F  5C                         LOADR_qimm   ; inline operand = 12
  $9390  C6                         UCMPLT
  $9391  D7 71 93                   JUMPT_abs              $9371
  $9394  40                         LOADL_qimm   ; inline operand = 0
  $9395  A9 02 7D                   BYTE_STORE_abs         $7D02 (input_amount)
  $9398  42                         LOADL_qimm   ; inline operand = 2
  $9399  A9 44 78                   BYTE_STORE_abs         $7844 (difficulty)
  $939C  48                         LOADL_qimm   ; inline operand = 8
  $939D  CD                         SWAP
  $939E  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $93A1  DB                         OR
  $93A2  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $93A5  CF                         RETURN

; ============================================================
; sub $93A6   (frame_off=+0, body @ $93AB)
; ============================================================
  $93AB  A0 0B 00                   BYTE_LOADL_far         $000B
  $93AE  8B 14                      BYTE_LOADR_imm1        +20
  $93B0  C7                         UCMPLE
  $93B1  D8 C0 93                   JUMPF_abs              $93C0
  $93B4  A0 0D 00                   BYTE_LOADL_far         $000D
  $93B7  51                         LOADR_qimm   ; inline operand = 1
  $93B8  C0                         CMPEQ
  $93B9  D8 BE 93                   JUMPF_abs              $93BE
  $93BC  40                         LOADL_qimm   ; inline operand = 0
  $93BD  CF                         RETURN
 >$93BE  41                         LOADL_qimm   ; inline operand = 1
  $93BF  CF                         RETURN
 >$93C0  A0 0B 00                   BYTE_LOADL_far         $000B
  $93C3  8B 14                      BYTE_LOADR_imm1        +20
  $93C5  C8                         UCMPGT
  $93C6  D8 DE 93                   JUMPF_abs              $93DE
  $93C9  A0 0B 00                   BYTE_LOADL_far         $000B
  $93CC  8B 28                      BYTE_LOADR_imm1        +40
  $93CE  C7                         UCMPLE
  $93CF  D8 DE 93                   JUMPF_abs              $93DE
  $93D2  A0 0D 00                   BYTE_LOADL_far         $000D
  $93D5  51                         LOADR_qimm   ; inline operand = 1
  $93D6  C0                         CMPEQ
  $93D7  D8 DC 93                   JUMPF_abs              $93DC
  $93DA  42                         LOADL_qimm   ; inline operand = 2
  $93DB  CF                         RETURN
 >$93DC  43                         LOADL_qimm   ; inline operand = 3
  $93DD  CF                         RETURN
 >$93DE  A0 0D 00                   BYTE_LOADL_far         $000D
  $93E1  51                         LOADR_qimm   ; inline operand = 1
  $93E2  C0                         CMPEQ
  $93E3  D8 E8 93                   JUMPF_abs              $93E8
  $93E6  44                         LOADL_qimm   ; inline operand = 4
  $93E7  CF                         RETURN
 >$93E8  45                         LOADL_qimm   ; inline operand = 5
  $93E9  CF                         RETURN

; ============================================================
; sub $93EA   (frame_off=+0, body @ $93EF)
; ============================================================
  $93EF  6A                         PUSH_qimm   ; inline operand = 10
  $93F0  8D 13                      BYTE_PUSH_imm1         +19
  $93F2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $93F6  A0 0B 00                   BYTE_LOADL_far         $000B
  $93F9  D1                         DEC
  $93FA  D2                         LSHIFT1
  $93FB  8C 38 9F                   LOADR_imm2             $9F38
  $93FE  BB                         ADD
  $93FF  B0                         DEREF
  $9400  B3                         PUSHL
  $9401  8E 80 9F                   PUSH_imm2              $9F80
  $9404  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9408  CF                         RETURN

; ============================================================
; sub $9409   (frame_off=+0, body @ $940E)
; ============================================================
  $940E  6A                         PUSH_qimm   ; inline operand = 10
  $940F  8D 17                      BYTE_PUSH_imm1         +23
  $9411  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $9415  A0 0B 00                   BYTE_LOADL_far         $000B
  $9418  B3                         PUSHL
  $9419  8E 84 9F                   PUSH_imm2              $9F84
  $941C  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9420  CF                         RETURN

; ============================================================
; sub $9421   (frame_off=+0, body @ $9426)
; ============================================================
  $9426  6B                         PUSH_qimm   ; inline operand = 11
  $9427  8D 13                      BYTE_PUSH_imm1         +19
  $9429  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $942D  A0 0B 00                   BYTE_LOADL_far         $000B
  $9430  B3                         PUSHL
  $9431  8E 88 9F                   PUSH_imm2              $9F88
  $9434  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9438  CF                         RETURN

; ============================================================
; sub $9439   (frame_off=+0, body @ $943E)
; ============================================================
  $943E  6C                         PUSH_qimm   ; inline operand = 12
  $943F  8D 10                      BYTE_PUSH_imm1         +16
  $9441  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $9445  A0 0B 00                   BYTE_LOADL_far         $000B
  $9448  D1                         DEC
  $9449  D2                         LSHIFT1
  $944A  8C 22 9D                   LOADR_imm2             $9D22
  $944D  BB                         ADD
  $944E  B0                         DEREF
  $944F  B3                         PUSHL
  $9450  8E 8C 9F                   PUSH_imm2              $9F8C
  $9453  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9457  CF                         RETURN

; ============================================================
; sub $9458   (frame_off=-2, body @ $945D)
; ============================================================
  $945D  60                         PUSH_qimm   ; inline operand = 0
  $945E  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $9462  8D 10                      BYTE_PUSH_imm1         +16
  $9464  8D 17                      BYTE_PUSH_imm1         +23
  $9466  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $946A  A0 0B 00                   BYTE_LOADL_far         $000B
  $946D  B3                         PUSHL
  $946E  8E 8F 9F                   PUSH_imm2              $9F8F
  $9471  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9475  A0 0B 00                   BYTE_LOADL_far         $000B
  $9478  D1                         DEC
  $9479  B3                         PUSHL
  $947A  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $947E  2B                         STORE_quick   ; inline operand = 11
  $947F  CF                         RETURN

; ============================================================
; sub $9480   (frame_off=-4, body @ $9485)
; ============================================================
  $9485  8A 58 78                   LOADL_imm2             $7858
  $9488  8C 04 60                   LOADR_imm2             $6004
  $948B  BC                         SUB
  $948C  D0                         INC
  $948D  B3                         PUSHL
  $948E  8E 04 60                   PUSH_imm2              $6004
  $9491  8E 04 80                   PUSH_imm2              $8004
  $9494  63                         PUSH_qimm   ; inline operand = 3
  $9495  61                         PUSH_qimm   ; inline operand = 1
  $9496  61                         PUSH_qimm   ; inline operand = 1
  $9497  8E 03 AD                   PUSH_imm2              $AD03
  $949A  8E F0 00                   PUSH_imm2              $00F0
  $949D  62                         PUSH_qimm   ; inline operand = 2
  $949E  E9 12 F4 12                CALL_abs_imm1          $F412 (call_in_bank) {native}, $12
  $94A2  2B                         STORE_quick   ; inline operand = 11
  $94A3  60                         PUSH_qimm   ; inline operand = 0
  $94A4  60                         PUSH_qimm   ; inline operand = 0
  $94A5  63                         PUSH_qimm   ; inline operand = 3
  $94A6  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $94AA  8A AC 7D                   LOADL_imm2             $7DAC
  $94AD  8C 04 60                   LOADR_imm2             $6004
  $94B0  BC                         SUB
  $94B1  D0                         INC
  $94B2  B3                         PUSHL
  $94B3  8E 04 60                   PUSH_imm2              $6004
  $94B6  8E 04 80                   PUSH_imm2              $8004
  $94B9  62                         PUSH_qimm   ; inline operand = 2
  $94BA  61                         PUSH_qimm   ; inline operand = 1
  $94BB  61                         PUSH_qimm   ; inline operand = 1
  $94BC  8E 03 AD                   PUSH_imm2              $AD03
  $94BF  8E F0 00                   PUSH_imm2              $00F0
  $94C2  62                         PUSH_qimm   ; inline operand = 2
  $94C3  E9 12 F4 12                CALL_abs_imm1          $F412 (call_in_bank) {native}, $12
  $94C7  2A                         STORE_quick   ; inline operand = 10
  $94C8  61                         PUSH_qimm   ; inline operand = 1
  $94C9  60                         PUSH_qimm   ; inline operand = 0
  $94CA  63                         PUSH_qimm   ; inline operand = 3
  $94CB  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $94CF  60                         PUSH_qimm   ; inline operand = 0
  $94D0  60                         PUSH_qimm   ; inline operand = 0
  $94D1  61                         PUSH_qimm   ; inline operand = 1
  $94D2  6F                         PUSH_qimm   ; inline operand = 15
  $94D3  8D 19                      BYTE_PUSH_imm1         +25
  $94D5  67                         PUSH_qimm   ; inline operand = 7
  $94D6  67                         PUSH_qimm   ; inline operand = 7
  $94D7  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $94DB  8D 19                      BYTE_PUSH_imm1         +25
  $94DD  67                         PUSH_qimm   ; inline operand = 7
  $94DE  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $94E2  0B                         LOADL_quick   ; inline operand = 11
  $94E3  D8 EA 94                   JUMPF_abs              $94EA
  $94E6  0A                         LOADL_quick   ; inline operand = 10
  $94E7  D7 F3 94                   JUMPT_abs              $94F3
 >$94EA  8E 96 9F                   PUSH_imm2              $9F96 (msg_unable_to_load_data)
  $94ED  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $94F1  40                         LOADL_qimm   ; inline operand = 0
  $94F2  CF                         RETURN
 >$94F3  0B                         LOADL_quick   ; inline operand = 11
  $94F4  51                         LOADR_qimm   ; inline operand = 1
  $94F5  C0                         CMPEQ
  $94F6  D7 FF 94                   JUMPT_abs              $94FF
  $94F9  0A                         LOADL_quick   ; inline operand = 10
  $94FA  51                         LOADR_qimm   ; inline operand = 1
  $94FB  C0                         CMPEQ
  $94FC  D8 08 95                   JUMPF_abs              $9508
 >$94FF  8E AA 9F                   PUSH_imm2              $9FAA (msg_game_is_not_saved_w)
  $9502  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $9506  40                         LOADL_qimm   ; inline operand = 0
  $9507  CF                         RETURN
 >$9508  8E BE 9F                   PUSH_imm2              $9FBE (msg_game_is_loaded)
  $950B  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $950F  41                         LOADL_qimm   ; inline operand = 1
  $9510  CF                         RETURN

; ============================================================
; sub $9511   (frame_off=+0, body @ $9516)
; ============================================================
  $9516  40                         LOADL_qimm   ; inline operand = 0
  $9517  A9 04 60                   BYTE_STORE_abs         $6004
  $951A  8D 14                      BYTE_PUSH_imm1         +20
  $951C  8E 06 60                   PUSH_imm2              $6006 (cur_year)
  $951F  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $9522  8B 14                      BYTE_LOADR_imm1        +20
  $9524  B5                         MULT
  $9525  8C 04 A0                   LOADR_imm2             $A004
  $9528  BB                         ADD
  $9529  B3                         PUSHL
  $952A  8E F8 00                   PUSH_imm2              $00F8
  $952D  62                         PUSH_qimm   ; inline operand = 2
  $952E  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9532  CF                         RETURN

; ============================================================
; sub $9533   (frame_off=-2, body @ $9538)
; ============================================================
  $9538  40                         LOADL_qimm   ; inline operand = 0
  $9539  2B                         STORE_quick   ; inline operand = 11
 >$953A  0B                         LOADL_quick   ; inline operand = 11
  $953B  8C 1A 60                   LOADR_imm2             $601A
  $953E  BB                         ADD
  $953F  B3                         PUSHL
  $9540  40                         LOADL_qimm   ; inline operand = 0
  $9541  D4                         BYTE_POPSTORE
  $9542  0B                         LOADL_quick   ; inline operand = 11
  $9543  D0                         INC
  $9544  2B                         STORE_quick   ; inline operand = 11
  $9545  0B                         LOADL_quick   ; inline operand = 11
  $9546  53                         LOADR_qimm   ; inline operand = 3
  $9547  C6                         UCMPLT
  $9548  D7 3A 95                   JUMPT_abs              $953A
  $954B  40                         LOADL_qimm   ; inline operand = 0
  $954C  A9 1D 60                   BYTE_STORE_abs         $601D
  $954F  40                         LOADL_qimm   ; inline operand = 0
  $9550  A8 1E 60                   STORE_abs              $601E
  $9553  40                         LOADL_qimm   ; inline operand = 0
  $9554  A9 20 60                   BYTE_STORE_abs         $6020
  $9557  40                         LOADL_qimm   ; inline operand = 0
  $9558  A8 21 60                   STORE_abs              $6021
  $955B  CF                         RETURN

; ============================================================
; sub $955C   (frame_off=+0, body @ $9561)
; ============================================================
  $9561  8A 58 78                   LOADL_imm2             $7858
  $9564  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $9567  BC                         SUB
  $9568  D0                         INC
  $9569  B3                         PUSHL
  $956A  8E F7 77                   PUSH_imm2              $77F7 (adjacency_table)
  $956D  8E 7C A0                   PUSH_imm2              $A07C
  $9570  8E F8 00                   PUSH_imm2              $00F8
  $9573  62                         PUSH_qimm   ; inline operand = 2
  $9574  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9578  CF                         RETURN

; ============================================================
; sub $9579   (frame_off=-4, body @ $957E)
; ============================================================
  $957E  40                         LOADL_qimm   ; inline operand = 0
  $957F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9582  8A D4 71                   LOADL_imm2             $71D4 (ruler_array)
  $9585  2A                         STORE_quick   ; inline operand = 10
  $9586  D6 1D 96                   JUMP_abs               $961D
 >$9589  3A                         PUSH_quick   ; inline operand = 10
  $958A  40                         LOADL_qimm   ; inline operand = 0
  $958B  B1                         POPSTORE
  $958C  0A                         LOADL_quick   ; inline operand = 10
  $958D  72                         ADD_qimm   ; inline operand = 2
  $958E  B3                         PUSHL
  $958F  40                         LOADL_qimm   ; inline operand = 0
  $9590  B1                         POPSTORE
  $9591  0A                         LOADL_quick   ; inline operand = 10
  $9592  74                         ADD_qimm   ; inline operand = 4
  $9593  B3                         PUSHL
  $9594  40                         LOADL_qimm   ; inline operand = 0
  $9595  B1                         POPSTORE
  $9596  0A                         LOADL_quick   ; inline operand = 10
  $9597  76                         ADD_qimm   ; inline operand = 6
  $9598  B3                         PUSHL
  $9599  89 32                      BYTE_LOADL_imm1        +50
  $959B  D4                         BYTE_POPSTORE
  $959C  0A                         LOADL_quick   ; inline operand = 10
  $959D  77                         ADD_qimm   ; inline operand = 7
  $959E  B3                         PUSHL
  $959F  40                         LOADL_qimm   ; inline operand = 0
  $95A0  D4                         BYTE_POPSTORE
  $95A1  0A                         LOADL_quick   ; inline operand = 10
  $95A2  78                         ADD_qimm   ; inline operand = 8
  $95A3  B3                         PUSHL
  $95A4  8A FF 00                   LOADL_imm2             $00FF
  $95A7  D4                         BYTE_POPSTORE
  $95A8  61                         PUSH_qimm   ; inline operand = 1
  $95A9  0A                         LOADL_quick   ; inline operand = 10
  $95AA  79                         ADD_qimm   ; inline operand = 9
  $95AB  B3                         PUSHL
  $95AC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $95AF  B3                         PUSHL
  $95B0  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $95B3  54                         LOADR_qimm   ; inline operand = 4
  $95B4  BD                         LSHIFT
  $95B5  B4                         POPR
  $95B6  BB                         ADD
  $95B7  8C DE A0                   LOADR_imm2             $A0DE
  $95BA  BB                         ADD
  $95BB  B3                         PUSHL
  $95BC  8E F8 00                   PUSH_imm2              $00F8
  $95BF  62                         PUSH_qimm   ; inline operand = 2
  $95C0  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $95C4  0A                         LOADL_quick   ; inline operand = 10
  $95C5  7A                         ADD_qimm   ; inline operand = 10
  $95C6  B3                         PUSHL
  $95C7  40                         LOADL_qimm   ; inline operand = 0
  $95C8  B1                         POPSTORE
  $95C9  0A                         LOADL_quick   ; inline operand = 10
  $95CA  7C                         ADD_qimm   ; inline operand = 12
  $95CB  B3                         PUSHL
  $95CC  40                         LOADL_qimm   ; inline operand = 0
  $95CD  B1                         POPSTORE
  $95CE  40                         LOADL_qimm   ; inline operand = 0
  $95CF  A2 FE FF                   BYTE_STORE_far         $FFFE
  $95D2  D6 E6 95                   JUMP_abs               $95E6
 >$95D5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $95D8  1A                         LOADR_quick   ; inline operand = 10
  $95D9  BB                         ADD
  $95DA  7E                         ADD_qimm   ; inline operand = 14
  $95DB  B3                         PUSHL
  $95DC  89 32                      BYTE_LOADL_imm1        +50
  $95DE  D4                         BYTE_POPSTORE
  $95DF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $95E2  D0                         INC
  $95E3  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$95E6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $95E9  8B 10                      BYTE_LOADR_imm1        +16
  $95EB  C6                         UCMPLT
  $95EC  D7 D5 95                   JUMPT_abs              $95D5
  $95EF  0A                         LOADL_quick   ; inline operand = 10
  $95F0  8F 1E                      BYTE_ADD_imm1          +30
  $95F2  B3                         PUSHL
  $95F3  8A FF 00                   LOADL_imm2             $00FF
  $95F6  D4                         BYTE_POPSTORE
  $95F7  0A                         LOADL_quick   ; inline operand = 10
  $95F8  8F 1F                      BYTE_ADD_imm1          +31
  $95FA  B3                         PUSHL
  $95FB  8A FF 00                   LOADL_imm2             $00FF
  $95FE  D4                         BYTE_POPSTORE
  $95FF  0A                         LOADL_quick   ; inline operand = 10
  $9600  8F 20                      BYTE_ADD_imm1          +32
  $9602  B3                         PUSHL
  $9603  8A FF 00                   LOADL_imm2             $00FF
  $9606  D4                         BYTE_POPSTORE
  $9607  0A                         LOADL_quick   ; inline operand = 10
  $9608  8F 21                      BYTE_ADD_imm1          +33
  $960A  B3                         PUSHL
  $960B  8A FF 00                   LOADL_imm2             $00FF
  $960E  D4                         BYTE_POPSTORE
  $960F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9612  D0                         INC
  $9613  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9616  D1                         DEC
  $9617  0A                         LOADL_quick   ; inline operand = 10
  $9618  8F 22                      BYTE_ADD_imm1          +34
  $961A  2A                         STORE_quick   ; inline operand = 10
  $961B  8F DE                      BYTE_ADD_imm1          -34
 >$961D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9620  8B 10                      BYTE_LOADR_imm1        +16
  $9622  C6                         UCMPLT
  $9623  D7 89 95                   JUMPT_abs              $9589
  $9626  CF                         RETURN

; ============================================================
; sub $9627   (frame_off=-41, body @ $962C)
; ============================================================
  $962C  AC EA 99                   CALL_abs               $99EA {native}
  $962F  62                         PUSH_qimm   ; inline operand = 2
  $9630  DE FE FF                   LEAL_far               $FFFE
  $9633  B3                         PUSHL
  $9634  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $9637  D2                         LSHIFT1
  $9638  D2                         LSHIFT1
  $9639  8C 04 A0                   LOADR_imm2             $A004
  $963C  BB                         ADD
  $963D  B3                         PUSHL
  $963E  8E FB 00                   PUSH_imm2              $00FB
  $9641  62                         PUSH_qimm   ; inline operand = 2
  $9642  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9646  40                         LOADL_qimm   ; inline operand = 0
  $9647  2A                         STORE_quick   ; inline operand = 10
  $9648  8A 31 60                   LOADL_imm2             $6031 (officer_array)
  $964B  85 D7                      STORE_near             $D7
  $964D  D6 CB 97                   JUMP_abs               $97CB
 >$9650  63                         PUSH_qimm   ; inline operand = 3
  $9651  81 D7                      LOADL_near             $D7
  $9653  74                         ADD_qimm   ; inline operand = 4
  $9654  B3                         PUSHL
  $9655  0B                         LOADL_quick   ; inline operand = 11
  $9656  53                         LOADR_qimm   ; inline operand = 3
  $9657  B5                         MULT
  $9658  8C A4 B4                   LOADR_imm2             $B4A4
  $965B  BB                         ADD
  $965C  B3                         PUSHL
  $965D  8E F9 00                   PUSH_imm2              $00F9
  $9660  62                         PUSH_qimm   ; inline operand = 2
  $9661  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9665  81 D7                      LOADL_near             $D7
  $9667  8F 13                      BYTE_ADD_imm1          +19
  $9669  B3                         PUSHL
  $966A  0B                         LOADL_quick   ; inline operand = 11
  $966B  B1                         POPSTORE
  $966C  8D 16                      BYTE_PUSH_imm1         +22
  $966E  DE DB FF                   LEAL_far               $FFDB
  $9671  B3                         PUSHL
  $9672  0B                         LOADL_quick   ; inline operand = 11
  $9673  8B 16                      BYTE_LOADR_imm1        +22
  $9675  B5                         MULT
  $9676  8C 1C A0                   LOADR_imm2             $A01C
  $9679  BB                         ADD
  $967A  B3                         PUSHL
  $967B  8E FB 00                   PUSH_imm2              $00FB
  $967E  62                         PUSH_qimm   ; inline operand = 2
  $967F  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9683  61                         PUSH_qimm   ; inline operand = 1
  $9684  DE F1 FF                   LEAL_far               $FFF1
  $9687  B3                         PUSHL
  $9688  81 E3                      LOADL_near             $E3
  $968A  56                         LOADR_qimm   ; inline operand = 6
  $968B  B5                         MULT
  $968C  B3                         PUSHL
  $968D  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $9690  B4                         POPR
  $9691  BB                         ADD
  $9692  8C 04 A0                   LOADR_imm2             $A004
  $9695  BB                         ADD
  $9696  B3                         PUSHL
  $9697  8E F9 00                   PUSH_imm2              $00F9
  $969A  62                         PUSH_qimm   ; inline operand = 2
  $969B  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $969F  DE E5 FF                   LEAL_far               $FFE5
  $96A2  B3                         PUSHL
  $96A3  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $96A6  D2                         LSHIFT1
  $96A7  B4                         POPR
  $96A8  BB                         ADD
  $96A9  B0                         DEREF
  $96AA  26                         STORE_quick   ; inline operand = 6
  $96AB  DE DD FF                   LEAL_far               $FFDD
  $96AE  B3                         PUSHL
  $96AF  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $96B2  B4                         POPR
  $96B3  BB                         ADD
  $96B4  D3                         BYTE_DEREF
  $96B5  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $96B8  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $96BB  8B 19                      BYTE_LOADR_imm1        +25
  $96BD  B5                         MULT
  $96BE  8C 02 74                   LOADR_imm2             $7402
  $96C1  BB                         ADD
  $96C2  D3                         BYTE_DEREF
  $96C3  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $96C6  06                         LOADL_quick   ; inline operand = 6
  $96C7  8C 00 02                   LOADR_imm2             $0200
  $96CA  DA                         AND
  $96CB  59                         LOADR_qimm   ; inline operand = 9
  $96CC  BE                         URSHIFT
  $96CD  2A                         STORE_quick   ; inline operand = 10
  $96CE  06                         LOADL_quick   ; inline operand = 6
  $96CF  8C 00 0C                   LOADR_imm2             $0C00
  $96D2  DA                         AND
  $96D3  5A                         LOADR_qimm   ; inline operand = 10
  $96D4  BE                         URSHIFT
  $96D5  29                         STORE_quick   ; inline operand = 9
  $96D6  06                         LOADL_quick   ; inline operand = 6
  $96D7  8C 00 30                   LOADR_imm2             $3000
  $96DA  DA                         AND
  $96DB  5C                         LOADR_qimm   ; inline operand = 12
  $96DC  BE                         URSHIFT
  $96DD  28                         STORE_quick   ; inline operand = 8
  $96DE  06                         LOADL_quick   ; inline operand = 6
  $96DF  8C 00 C0                   LOADR_imm2             $C000
  $96E2  DA                         AND
  $96E3  5E                         LOADR_qimm   ; inline operand = 14
  $96E4  BE                         URSHIFT
  $96E5  27                         STORE_quick   ; inline operand = 7
  $96E6  09                         LOADL_quick   ; inline operand = 9
  $96E7  51                         LOADR_qimm   ; inline operand = 1
  $96E8  DA                         AND
  $96E9  D8 31 97                   JUMPF_abs              $9731
  $96EC  08                         LOADL_quick   ; inline operand = 8
  $96ED  51                         LOADR_qimm   ; inline operand = 1
  $96EE  C0                         CMPEQ
  $96EF  D8 23 97                   JUMPF_abs              $9723
  $96F2  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $96F5  8B 19                      BYTE_LOADR_imm1        +25
  $96F7  B5                         MULT
  $96F8  8C F6 73                   LOADR_imm2             $73F6
  $96FB  BB                         ADD
  $96FC  B3                         PUSHL
  $96FD  81 D7                      LOADL_near             $D7
  $96FF  B1                         POPSTORE
  $9700  07                         LOADL_quick   ; inline operand = 7
  $9701  52                         LOADR_qimm   ; inline operand = 2
  $9702  C0                         CMPEQ
  $9703  D8 20 97                   JUMPF_abs              $9720
  $9706  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $9709  8B 22                      BYTE_LOADR_imm1        +34
  $970B  B5                         MULT
  $970C  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $970F  BB                         ADD
  $9710  B3                         PUSHL
  $9711  81 D7                      LOADL_near             $D7
  $9713  B1                         POPSTORE
  $9714  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $9717  B3                         PUSHL
  $9718  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $971B  B3                         PUSHL
  $971C  E9 11 9B 04                CALL_abs_imm1          $9B11 {native}, $04
 >$9720  D6 31 97                   JUMP_abs               $9731
 >$9723  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $9726  8B 19                      BYTE_LOADR_imm1        +25
  $9728  B5                         MULT
  $9729  8C FA 73                   LOADR_imm2             $73FA
  $972C  BB                         ADD
  $972D  B3                         PUSHL
  $972E  81 D7                      LOADL_near             $D7
  $9730  B1                         POPSTORE
 >$9731  07                         LOADL_quick   ; inline operand = 7
  $9732  51                         LOADR_qimm   ; inline operand = 1
  $9733  C0                         CMPEQ
  $9734  D8 45 97                   JUMPF_abs              $9745
  $9737  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $973A  8B 22                      BYTE_LOADR_imm1        +34
  $973C  B5                         MULT
  $973D  8C D8 71                   LOADR_imm2             $71D8
  $9740  BB                         ADD
  $9741  B3                         PUSHL
  $9742  81 D7                      LOADL_near             $D7
  $9744  B1                         POPSTORE
 >$9745  08                         LOADL_quick   ; inline operand = 8
  $9746  52                         LOADR_qimm   ; inline operand = 2
  $9747  C1                         CMPNE
  $9748  D8 A5 97                   JUMPF_abs              $97A5
  $974B  81 D7                      LOADL_near             $D7
  $974D  77                         ADD_qimm   ; inline operand = 7
  $974E  B3                         PUSHL
  $974F  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $9752  D4                         BYTE_POPSTORE
  $9753  07                         LOADL_quick   ; inline operand = 7
  $9754  52                         LOADR_qimm   ; inline operand = 2
  $9755  C0                         CMPEQ
  $9756  D8 6B 97                   JUMPF_abs              $976B
  $9759  81 D7                      LOADL_near             $D7
  $975B  7C                         ADD_qimm   ; inline operand = 12
  $975C  B3                         PUSHL
  $975D  89 64                      BYTE_LOADL_imm1        +100
  $975F  B1                         POPSTORE
  $9760  81 D7                      LOADL_near             $D7
  $9762  7E                         ADD_qimm   ; inline operand = 14
  $9763  B3                         PUSHL
  $9764  8A E8 03                   LOADL_imm2             $03E8
  $9767  B1                         POPSTORE
  $9768  D6 9E 97                   JUMP_abs               $979E
 >$976B  08                         LOADL_quick   ; inline operand = 8
  $976C  51                         LOADR_qimm   ; inline operand = 1
  $976D  C0                         CMPEQ
  $976E  D8 83 97                   JUMPF_abs              $9783
  $9771  81 D7                      LOADL_near             $D7
  $9773  7C                         ADD_qimm   ; inline operand = 12
  $9774  B3                         PUSHL
  $9775  89 32                      BYTE_LOADL_imm1        +50
  $9777  B1                         POPSTORE
  $9778  81 D7                      LOADL_near             $D7
  $977A  7E                         ADD_qimm   ; inline operand = 14
  $977B  B3                         PUSHL
  $977C  8A F4 01                   LOADL_imm2             $01F4
  $977F  B1                         POPSTORE
  $9780  D6 90 97                   JUMP_abs               $9790
 >$9783  81 D7                      LOADL_near             $D7
  $9785  7C                         ADD_qimm   ; inline operand = 12
  $9786  B3                         PUSHL
  $9787  4A                         LOADL_qimm   ; inline operand = 10
  $9788  B1                         POPSTORE
  $9789  81 D7                      LOADL_near             $D7
  $978B  7E                         ADD_qimm   ; inline operand = 14
  $978C  B3                         PUSHL
  $978D  89 64                      BYTE_LOADL_imm1        +100
  $978F  B1                         POPSTORE
 >$9790  81 D7                      LOADL_near             $D7
  $9792  78                         ADD_qimm   ; inline operand = 8
  $9793  B3                         PUSHL
  $9794  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $9797  D4                         BYTE_POPSTORE
  $9798  81 D7                      LOADL_near             $D7
  $979A  79                         ADD_qimm   ; inline operand = 9
  $979B  B3                         PUSHL
  $979C  41                         LOADL_qimm   ; inline operand = 1
  $979D  D4                         BYTE_POPSTORE
 >$979E  81 D7                      LOADL_near             $D7
  $97A0  8F 10                      BYTE_ADD_imm1          +16
  $97A2  B3                         PUSHL
  $97A3  4A                         LOADL_qimm   ; inline operand = 10
  $97A4  D4                         BYTE_POPSTORE
 >$97A5  09                         LOADL_quick   ; inline operand = 9
  $97A6  52                         LOADR_qimm   ; inline operand = 2
  $97A7  DA                         AND
  $97A8  D8 B2 97                   JUMPF_abs              $97B2
  $97AB  87 D7                      PUSH_near              $D7
  $97AD  40                         LOADL_qimm   ; inline operand = 0
  $97AE  B1                         POPSTORE
  $97AF  D6 B9 97                   JUMP_abs               $97B9
 >$97B2  87 D7                      PUSH_near              $D7
  $97B4  81 D7                      LOADL_near             $D7
  $97B6  8F 15                      BYTE_ADD_imm1          +21
  $97B8  B1                         POPSTORE
 >$97B9  0A                         LOADL_quick   ; inline operand = 10
  $97BA  51                         LOADR_qimm   ; inline operand = 1
  $97BB  C1                         CMPNE
  $97BC  D8 C5 97                   JUMPF_abs              $97C5
  $97BF  06                         LOADL_quick   ; inline operand = 6
  $97C0  8C FF 01                   LOADR_imm2             $01FF
  $97C3  DA                         AND
  $97C4  2B                         STORE_quick   ; inline operand = 11
 >$97C5  81 D7                      LOADL_near             $D7
  $97C7  8F 15                      BYTE_ADD_imm1          +21
  $97C9  85 D7                      STORE_near             $D7
 >$97CB  0A                         LOADL_quick   ; inline operand = 10
  $97CC  D8 50 96                   JUMPF_abs              $9650
  $97CF  81 D7                      LOADL_near             $D7
  $97D1  A8 F5 77                   STORE_abs              $77F5 (free_officer_pool)
  $97D4  62                         PUSH_qimm   ; inline operand = 2
  $97D5  DE FE FF                   LEAL_far               $FFFE
  $97D8  B3                         PUSHL
  $97D9  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $97DC  D2                         LSHIFT1
  $97DD  D2                         LSHIFT1
  $97DE  8C 06 A0                   LOADR_imm2             $A006
  $97E1  BB                         ADD
  $97E2  B3                         PUSHL
  $97E3  8E FB 00                   PUSH_imm2              $00FB
  $97E6  62                         PUSH_qimm   ; inline operand = 2
  $97E7  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $97EB  8D 16                      BYTE_PUSH_imm1         +22
  $97ED  DE DB FF                   LEAL_far               $FFDB
  $97F0  B3                         PUSHL
  $97F1  0B                         LOADL_quick   ; inline operand = 11
  $97F2  8B 16                      BYTE_LOADR_imm1        +22
  $97F4  B5                         MULT
  $97F5  8C 1C A0                   LOADR_imm2             $A01C
  $97F8  BB                         ADD
  $97F9  B3                         PUSHL
  $97FA  8E FB 00                   PUSH_imm2              $00FB
  $97FD  62                         PUSH_qimm   ; inline operand = 2
  $97FE  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9802  A0 DB FF                   BYTE_LOADL_far         $FFDB
  $9805  A9 47 78                   BYTE_STORE_abs         $7847
  $9808  A0 DC FF                   BYTE_LOADL_far         $FFDC
  $980B  A9 48 78                   BYTE_STORE_abs         $7848
  $980E  DE DD FF                   LEAL_far               $FFDD
  $9811  B3                         PUSHL
  $9812  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $9815  B4                         POPR
  $9816  BB                         ADD
  $9817  D3                         BYTE_DEREF
  $9818  A9 49 78                   BYTE_STORE_abs         $7849
  $981B  81 E3                      LOADL_near             $E3
  $981D  A8 4A 78                   STORE_abs              $784A
  $9820  DE E5 FF                   LEAL_far               $FFE5
  $9823  B3                         PUSHL
  $9824  A5 05 60                   BYTE_LOADL_abs         $6005 (scenario)
  $9827  D2                         LSHIFT1
  $9828  B4                         POPR
  $9829  BB                         ADD
  $982A  B0                         DEREF
  $982B  A8 4C 78                   STORE_abs              $784C
  $982E  CF                         RETURN

; ============================================================
; sub $982F   (frame_off=+0, body @ $9834)
; ============================================================
  $9834  AC 11 95                   CALL_abs               $9511 (load_scenario_header) {bytecode}
  $9837  AC 33 95                   CALL_abs               $9533 (clear_custom_fields) {bytecode}
  $983A  AC 5C 95                   CALL_abs               $955C (load_adjacency_table) {bytecode}
  $983D  AC 79 95                   CALL_abs               $9579 (init_ruler_records) {bytecode}
  $9840  AC 47 98                   CALL_abs               $9847 {native}
  $9843  AC 27 96                   CALL_abs               $9627 (load_scenario_officers) {bytecode}
  $9846  CF                         RETURN

