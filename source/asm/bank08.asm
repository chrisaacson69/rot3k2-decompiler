VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 8
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 8: found 52 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  A0 0D 00                   BYTE_LOADL_far         $000D
  $800B  A9 09 7D                   BYTE_STORE_abs         $7D09 (battle_phase)
  $800E  A0 0B 00                   BYTE_LOADL_far         $000B
  $8011  B3                         PUSHL
  $8012  62                         PUSH_qimm   ; inline operand = 2
  $8013  62                         PUSH_qimm   ; inline operand = 2
  $8014  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8018  CF                         RETURN

; ============================================================
; sub $8019   (frame_off=+0, body @ $801E)
; ============================================================
  $801E  0C                         LOADL_quick   ; inline operand = 12
  $801F  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8022  BC                         SUB
  $8023  8B 19                      BYTE_LOADR_imm1        +25
  $8025  B8                         UDIV
  $8026  D0                         INC
  $8027  B3                         PUSHL
  $8028  A0 0D 00                   BYTE_LOADL_far         $000D
  $802B  B3                         PUSHL
  $802C  A0 0F 00                   BYTE_LOADL_far         $000F
  $802F  5D                         LOADR_qimm   ; inline operand = 13
  $8030  B5                         MULT
  $8031  B4                         POPR
  $8032  BB                         ADD
  $8033  8C 90 7E                   LOADR_imm2             $7E90
  $8036  BB                         ADD
  $8037  D3                         BYTE_DEREF
  $8038  B4                         POPR
  $8039  C1                         CMPNE
  $803A  D7 57 80                   JUMPT_abs              $8057
  $803D  A0 0D 00                   BYTE_LOADL_far         $000D
  $8040  B3                         PUSHL
  $8041  A0 0F 00                   BYTE_LOADL_far         $000F
  $8044  5D                         LOADR_qimm   ; inline operand = 13
  $8045  B5                         MULT
  $8046  B4                         POPR
  $8047  BB                         ADD
  $8048  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $804B  BB                         ADD
  $804C  D3                         BYTE_DEREF
  $804D  8B 2F                      BYTE_LOADR_imm1        +47
  $804F  DA                         AND
  $8050  D7 57 80                   JUMPT_abs              $8057
  $8053  40                         LOADL_qimm   ; inline operand = 0
  $8054  D6 58 80                   JUMP_abs               $8058
 >$8057  41                         LOADL_qimm   ; inline operand = 1
 >$8058  CF                         RETURN

; ============================================================
; sub $8059   (frame_off=-1, body @ $805E)
; ============================================================
  $805E  A0 0F 00                   BYTE_LOADL_far         $000F
  $8061  51                         LOADR_qimm   ; inline operand = 1
  $8062  DA                         AND
  $8063  51                         LOADR_qimm   ; inline operand = 1
  $8064  C0                         CMPEQ
  $8065  D8 90 80                   JUMPF_abs              $8090
  $8068  A0 0F 00                   BYTE_LOADL_far         $000F
  $806B  51                         LOADR_qimm   ; inline operand = 1
  $806C  C0                         CMPEQ
  $806D  D8 7E 80                   JUMPF_abs              $807E
  $8070  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $8073  51                         LOADR_qimm   ; inline operand = 1
  $8074  DA                         AND
  $8075  51                         LOADR_qimm   ; inline operand = 1
  $8076  C0                         CMPEQ
  $8077  D8 8A 80                   JUMPF_abs              $808A
  $807A  43                         LOADL_qimm   ; inline operand = 3
  $807B  D6 8D 80                   JUMP_abs               $808D
 >$807E  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $8081  51                         LOADR_qimm   ; inline operand = 1
  $8082  C8                         UCMPGT
  $8083  D8 8A 80                   JUMPF_abs              $808A
  $8086  41                         LOADL_qimm   ; inline operand = 1
  $8087  D6 8D 80                   JUMP_abs               $808D
 >$808A  A0 0F 00                   BYTE_LOADL_far         $000F
 >$808D  A2 0F 00                   BYTE_STORE_far         $000F
 >$8090  A0 0F 00                   BYTE_LOADL_far         $000F
  $8093  B3                         PUSHL
  $8094  41                         LOADL_qimm   ; inline operand = 1
  $8095  B4                         POPR
  $8096  BD                         LSHIFT
  $8097  B3                         PUSHL
  $8098  A0 0B 00                   BYTE_LOADL_far         $000B
  $809B  B3                         PUSHL
  $809C  A0 0D 00                   BYTE_LOADL_far         $000D
  $809F  5D                         LOADR_qimm   ; inline operand = 13
  $80A0  B5                         MULT
  $80A1  B4                         POPR
  $80A2  BB                         ADD
  $80A3  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $80A6  BB                         ADD
  $80A7  B4                         POPR
  $80A8  B3                         PUSHL
  $80A9  D3                         BYTE_DEREF
  $80AA  DB                         OR
  $80AB  D4                         BYTE_POPSTORE
  $80AC  CF                         RETURN

; ============================================================
; sub $80AD   (frame_off=+0, body @ $80B2)
; ============================================================
  $80B2  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $80B5  8F 11                      BYTE_ADD_imm1          +17
  $80B7  D3                         BYTE_DEREF
  $80B8  56                         LOADR_qimm   ; inline operand = 6
  $80B9  C6                         UCMPLT
  $80BA  D8 C8 80                   JUMPF_abs              $80C8
  $80BD  61                         PUSH_qimm   ; inline operand = 1
  $80BE  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $80C1  8F 11                      BYTE_ADD_imm1          +17
  $80C3  B4                         POPR
  $80C4  B3                         PUSHL
  $80C5  D3                         BYTE_DEREF
  $80C6  BB                         ADD
  $80C7  D4                         BYTE_POPSTORE
 >$80C8  A0 0B 00                   BYTE_LOADL_far         $000B
  $80CB  D8 1B 81                   JUMPF_abs              $811B
  $80CE  62                         PUSH_qimm   ; inline operand = 2
  $80CF  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $80D2  D1                         DEC
  $80D3  D2                         LSHIFT1
  $80D4  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $80D7  BB                         ADD
  $80D8  D3                         BYTE_DEREF
  $80D9  75                         ADD_qimm   ; inline operand = 5
  $80DA  B3                         PUSHL
  $80DB  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $80DE  D1                         DEC
  $80DF  D2                         LSHIFT1
  $80E0  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $80E3  BB                         ADD
  $80E4  D3                         BYTE_DEREF
  $80E5  73                         ADD_qimm   ; inline operand = 3
  $80E6  B3                         PUSHL
  $80E7  8E 6F AB                   PUSH_imm2              $AB6F
  $80EA  8E E0 00                   PUSH_imm2              $00E0
  $80ED  62                         PUSH_qimm   ; inline operand = 2
  $80EE  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $80F2  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $80F5  8F 11                      BYTE_ADD_imm1          +17
  $80F7  D3                         BYTE_DEREF
  $80F8  B3                         PUSHL
  $80F9  8E 74 9A                   PUSH_imm2              $9A74 (msg_mobili_ty_now)
  $80FC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8100  61                         PUSH_qimm   ; inline operand = 1
  $8101  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $8105  8E FD AB                   PUSH_imm2              $ABFD
  $8108  8E E0 00                   PUSH_imm2              $00E0
  $810B  62                         PUSH_qimm   ; inline operand = 2
  $810C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8110  8E FD AB                   PUSH_imm2              $ABFD
  $8113  8E E0 00                   PUSH_imm2              $00E0
  $8116  62                         PUSH_qimm   ; inline operand = 2
  $8117  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$811B  41                         LOADL_qimm   ; inline operand = 1
  $811C  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $811F  CF                         RETURN

; ============================================================
; sub $8120   (frame_off=-4, body @ $8125)
; ============================================================
  $8125  D6 EF 81                   JUMP_abs               $81EF
 >$8128  0C                         LOADL_quick   ; inline operand = 12
  $8129  A8 2C 7D                   STORE_abs              $7D2C (battle_active_unit)
  $812C  0C                         LOADL_quick   ; inline operand = 12
  $812D  B0                         DEREF
  $812E  A8 2E 7D                   STORE_abs              $7D2E (menu_state)
  $8131  3C                         PUSH_quick   ; inline operand = 12
  $8132  E9 AF 99 02                CALL_abs_imm1          $99AF {native}, $02
  $8136  0C                         LOADL_quick   ; inline operand = 12
  $8137  8F 12                      BYTE_ADD_imm1          +18
  $8139  D3                         BYTE_DEREF
  $813A  54                         LOADR_qimm   ; inline operand = 4
  $813B  BE                         URSHIFT
  $813C  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $813F  0C                         LOADL_quick   ; inline operand = 12
  $8140  8F 12                      BYTE_ADD_imm1          +18
  $8142  D3                         BYTE_DEREF
  $8143  5F                         LOADR_qimm   ; inline operand = 15
  $8144  DA                         AND
  $8145  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $8148  8E 49 AC                   PUSH_imm2              $AC49
  $814B  8E EE 00                   PUSH_imm2              $00EE
  $814E  62                         PUSH_qimm   ; inline operand = 2
  $814F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8153  3C                         PUSH_quick   ; inline operand = 12
  $8154  8E 89 AC                   PUSH_imm2              $AC89
  $8157  8E EE 00                   PUSH_imm2              $00EE
  $815A  62                         PUSH_qimm   ; inline operand = 2
  $815B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $815F  61                         PUSH_qimm   ; inline operand = 1
  $8160  8E 14 B0                   PUSH_imm2              $B014
  $8163  8E EE 00                   PUSH_imm2              $00EE
  $8166  62                         PUSH_qimm   ; inline operand = 2
  $8167  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $816B  61                         PUSH_qimm   ; inline operand = 1
  $816C  66                         PUSH_qimm   ; inline operand = 6
  $816D  61                         PUSH_qimm   ; inline operand = 1
  $816E  60                         PUSH_qimm   ; inline operand = 0
  $816F  60                         PUSH_qimm   ; inline operand = 0
  $8170  60                         PUSH_qimm   ; inline operand = 0
  $8171  66                         PUSH_qimm   ; inline operand = 6
  $8172  8E 95 9A                   PUSH_imm2              $9A95
  $8175  E9 1F D4 10                CALL_abs_imm1          $D41F (menu_grid_select_in_window) {bytecode}, $10
  $8179  2B                         STORE_quick   ; inline operand = 11
  $817A  0B                         LOADL_quick   ; inline operand = 11
  $817B  D5 01 00 08 00 EF 81 92 81 EF 81 A9 ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 65535=>$8192 0=>$81EF 1=>$81A9 2=>$81A9 3=>$81A9 4=>$81A9 5=>$81A9 6=>$819B default=>$81EF
 >$8192  8E AB B0                   PUSH_imm2              $B0AB
  $8195  8E EE 00                   PUSH_imm2              $00EE
  $8198  D6 EA 81                   JUMP_abs               $81EA
 >$819B  61                         PUSH_qimm   ; inline operand = 1
  $819C  E9 AD 80 02                CALL_abs_imm1          $80AD (register_unit_attack) {bytecode}, $02
  $81A0  A4 2E 7D                   LOADL_abs              $7D2E (menu_state)
  $81A3  2C                         STORE_quick   ; inline operand = 12
  $81A4  D6 C0 81                   JUMP_abs               $81C0
 >$81A7  41                         LOADL_qimm   ; inline operand = 1
  $81A8  CF                         RETURN
 >$81A9  0B                         LOADL_quick   ; inline operand = 11
  $81AA  D1                         DEC
  $81AB  2B                         STORE_quick   ; inline operand = 11
  $81AC  0B                         LOADL_quick   ; inline operand = 11
  $81AD  D2                         LSHIFT1
  $81AE  8C 8A 9A                   LOADR_imm2             $9A8A
  $81B1  BB                         ADD
  $81B2  D3                         BYTE_DEREF
  $81B3  B3                         PUSHL
  $81B4  0B                         LOADL_quick   ; inline operand = 11
  $81B5  D2                         LSHIFT1
  $81B6  8C 89 9A                   LOADR_imm2             $9A89
  $81B9  BB                         ADD
  $81BA  D3                         BYTE_DEREF
  $81BB  B3                         PUSHL
  $81BC  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
 >$81C0  60                         PUSH_qimm   ; inline operand = 0
  $81C1  8E 14 B0                   PUSH_imm2              $B014
  $81C4  8E EE 00                   PUSH_imm2              $00EE
  $81C7  62                         PUSH_qimm   ; inline operand = 2
  $81C8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $81CC  A5 1D 7D                   BYTE_LOADL_abs         $7D1D
  $81CF  D8 E0 81                   JUMPF_abs              $81E0
  $81D2  AC 04 85                   CALL_abs               $8504 (post_command_check) {bytecode}
  $81D5  D7 A7 81                   JUMPT_abs              $81A7
  $81D8  A4 2E 7D                   LOADL_abs              $7D2E (menu_state)
  $81DB  2C                         STORE_quick   ; inline operand = 12
  $81DC  40                         LOADL_qimm   ; inline operand = 0
  $81DD  A9 1D 7D                   BYTE_STORE_abs         $7D1D
 >$81E0  0C                         LOADL_quick   ; inline operand = 12
  $81E1  D7 EF 81                   JUMPT_abs              $81EF
  $81E4  8E FD AB                   PUSH_imm2              $ABFD
  $81E7  8E E0 00                   PUSH_imm2              $00E0
 >$81EA  62                         PUSH_qimm   ; inline operand = 2
  $81EB  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$81EF  0C                         LOADL_quick   ; inline operand = 12
  $81F0  D7 28 81                   JUMPT_abs              $8128
  $81F3  40                         LOADL_qimm   ; inline operand = 0
  $81F4  CF                         RETURN

; ============================================================
; sub $81F5   (frame_off=+0, body @ $81FA)
; ============================================================
  $81FA  0C                         LOADL_quick   ; inline operand = 12
  $81FB  8F 10                      BYTE_ADD_imm1          +16
  $81FD  D3                         BYTE_DEREF
  $81FE  8B 10                      BYTE_LOADR_imm1        +16
  $8200  DA                         AND
  $8201  CF                         RETURN

; ============================================================
; sub $8202   (frame_off=-5, body @ $8207)
; ============================================================
  $8207  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $820A  2B                         STORE_quick   ; inline operand = 11
  $820B  D6 94 82                   JUMP_abs               $8294
 >$820E  8E 88 BA                   PUSH_imm2              $BA88
  $8211  8E EE 00                   PUSH_imm2              $00EE
  $8214  62                         PUSH_qimm   ; inline operand = 2
  $8215  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8219  40                         LOADL_qimm   ; inline operand = 0
  $821A  A2 FB FF                   BYTE_STORE_far         $FFFB
  $821D  0B                         LOADL_quick   ; inline operand = 11
  $821E  2A                         STORE_quick   ; inline operand = 10
  $821F  D6 6C 82                   JUMP_abs               $826C
 >$8222  3A                         PUSH_quick   ; inline operand = 10
  $8223  E9 41 92 02                CALL_abs_imm1          $9241 (is_unit_town_active) {bytecode}, $02
  $8227  D8 3E 82                   JUMPF_abs              $823E
  $822A  0A                         LOADL_quick   ; inline operand = 10
  $822B  78                         ADD_qimm   ; inline operand = 8
  $822C  D3                         BYTE_DEREF
  $822D  D7 3E 82                   JUMPT_abs              $823E
  $8230  0A                         LOADL_quick   ; inline operand = 10
  $8231  74                         ADD_qimm   ; inline operand = 4
  $8232  B0                         DEREF
  $8233  B3                         PUSHL
  $8234  E9 20 81 02                CALL_abs_imm1          $8120 (unit_command_menu) {bytecode}, $02
  $8238  D8 5F 82                   JUMPF_abs              $825F
  $823B  D6 74 82                   JUMP_abs               $8274
 >$823E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8241  A9 33 7F                   BYTE_STORE_abs         $7F33
  $8244  8E E9 00                   PUSH_imm2              $00E9
  $8247  62                         PUSH_qimm   ; inline operand = 2
  $8248  62                         PUSH_qimm   ; inline operand = 2
  $8249  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $824D  60                         PUSH_qimm   ; inline operand = 0
  $824E  8E 14 B0                   PUSH_imm2              $B014
  $8251  8E EE 00                   PUSH_imm2              $00EE
  $8254  62                         PUSH_qimm   ; inline operand = 2
  $8255  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8259  A5 34 7F                   BYTE_LOADL_abs         $7F34
  $825C  D7 74 82                   JUMPT_abs              $8274
 >$825F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8262  D0                         INC
  $8263  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8266  D1                         DEC
  $8267  0A                         LOADL_quick   ; inline operand = 10
  $8268  79                         ADD_qimm   ; inline operand = 9
  $8269  2A                         STORE_quick   ; inline operand = 10
  $826A  8F F7                      BYTE_ADD_imm1          -9
 >$826C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $826F  54                         LOADR_qimm   ; inline operand = 4
  $8270  C6                         UCMPLT
  $8271  D7 22 82                   JUMPT_abs              $8222
 >$8274  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8277  8C FF 00                   LOADR_imm2             $00FF
  $827A  C0                         CMPEQ
  $827B  D8 81 82                   JUMPF_abs              $8281
  $827E  AC BF 88                   CALL_abs               $88BF (run_battle_daily_events) {bytecode}
 >$8281  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8284  8C FF 00                   LOADR_imm2             $00FF
  $8287  C1                         CMPNE
  $8288  D8 8D 82                   JUMPF_abs              $828D
  $828B  40                         LOADL_qimm   ; inline operand = 0
  $828C  CF                         RETURN
 >$828D  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $8290  D0                         INC
  $8291  A9 1C 7D                   BYTE_STORE_abs         $7D1C (ai_battle_target)
 >$8294  A5 1C 7D                   BYTE_LOADL_abs         $7D1C (ai_battle_target)
  $8297  8B 1F                      BYTE_LOADR_imm1        +31
  $8299  C6                         UCMPLT
  $829A  D7 0E 82                   JUMPT_abs              $820E
  $829D  41                         LOADL_qimm   ; inline operand = 1
  $829E  CF                         RETURN

; ============================================================
; sub $829F   (frame_off=+0, body @ $82A4)
; ============================================================
  $82A4  8E 9E 9A                   PUSH_imm2              $9A9E
  $82A7  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $82AB  8E 96 9A                   PUSH_imm2              $9A96
  $82AE  65                         PUSH_qimm   ; inline operand = 5
  $82AF  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $82B3  8E 0F BB                   PUSH_imm2              $BB0F
  $82B6  8E EE 00                   PUSH_imm2              $00EE
  $82B9  62                         PUSH_qimm   ; inline operand = 2
  $82BA  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $82BE  8A FF 00                   LOADL_imm2             $00FF
  $82C1  A9 08 7D                   BYTE_STORE_abs         $7D08
  $82C4  60                         PUSH_qimm   ; inline operand = 0
  $82C5  8E EC 00                   PUSH_imm2              $00EC
  $82C8  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
  $82CC  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $82CF  E9 F5 81 02                CALL_abs_imm1          $81F5 (is_field16_bit4) {bytecode}, $02
  $82D3  D7 DE 82                   JUMPT_abs              $82DE
  $82D6  63                         PUSH_qimm   ; inline operand = 3
  $82D7  8E EB 00                   PUSH_imm2              $00EB
  $82DA  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
 >$82DE  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $82E1  8C FF 00                   LOADR_imm2             $00FF
  $82E4  C0                         CMPEQ
  $82E5  D8 F5 82                   JUMPF_abs              $82F5
  $82E8  AC 02 82                   CALL_abs               $8202 (run_battle_ai_units) {bytecode}
  $82EB  D8 F5 82                   JUMPF_abs              $82F5
  $82EE  62                         PUSH_qimm   ; inline operand = 2
  $82EF  8E EA 00                   PUSH_imm2              $00EA
  $82F2  D6 F9 82                   JUMP_abs               $82F9
 >$82F5  62                         PUSH_qimm   ; inline operand = 2
  $82F6  8E EB 00                   PUSH_imm2              $00EB
 >$82F9  E9 03 80 04                CALL_abs_imm1          $8003 (battle_dispatch_cmd) {bytecode}, $04
  $82FD  8E E8 B8                   PUSH_imm2              $B8E8
  $8300  8E EE 00                   PUSH_imm2              $00EE
  $8303  62                         PUSH_qimm   ; inline operand = 2
  $8304  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8308  8E FD AB                   PUSH_imm2              $ABFD
  $830B  8E E0 00                   PUSH_imm2              $00E0
  $830E  62                         PUSH_qimm   ; inline operand = 2
  $830F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8313  CF                         RETURN

; ============================================================
; sub $8314   (frame_off=-3, body @ $8319)
; ============================================================
  $8319  0C                         LOADL_quick   ; inline operand = 12
  $831A  7C                         ADD_qimm   ; inline operand = 12
  $831B  B0                         DEREF
  $831C  8B 64                      BYTE_LOADR_imm1        +100
  $831E  C6                         UCMPLT
  $831F  D8 37 83                   JUMPF_abs              $8337
  $8322  A5 63 7F                   BYTE_LOADL_abs         $7F63
  $8325  D8 30 83                   JUMPF_abs              $8330
  $8328  41                         LOADL_qimm   ; inline operand = 1
  $8329  A9 62 7F                   BYTE_STORE_abs         $7F62
  $832C  40                         LOADL_qimm   ; inline operand = 0
  $832D  A9 63 7F                   BYTE_STORE_abs         $7F63
 >$8330  3C                         PUSH_quick   ; inline operand = 12
  $8331  E9 61 87 02                CALL_abs_imm1          $8761 (unit_flee_battle) {bytecode}, $02
  $8335  41                         LOADL_qimm   ; inline operand = 1
  $8336  CF                         RETURN
 >$8337  A0 0D 00                   BYTE_LOADL_far         $000D
  $833A  D8 41 83                   JUMPF_abs              $8341
  $833D  45                         LOADL_qimm   ; inline operand = 5
  $833E  D6 43 83                   JUMP_abs               $8343
 >$8341  89 1E                      BYTE_LOADL_imm1        +30
 >$8343  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8346  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8349  B3                         PUSHL
  $834A  0C                         LOADL_quick   ; inline operand = 12
  $834B  7C                         ADD_qimm   ; inline operand = 12
  $834C  B0                         DEREF
  $834D  B3                         PUSHL
  $834E  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8352  B3                         PUSHL
  $8353  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8357  85 FD                      STORE_near             $FD
  $8359  3C                         PUSH_quick   ; inline operand = 12
  $835A  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $835E  B3                         PUSHL
  $835F  87 FD                      PUSH_near              $FD
  $8361  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8365  B3                         PUSHL
  $8366  3C                         PUSH_quick   ; inline operand = 12
  $8367  E9 20 90 04                CALL_abs_imm1          $9020 (reduce_unit_troops) {bytecode}, $04
  $836B  87 FD                      PUSH_near              $FD
  $836D  0C                         LOADL_quick   ; inline operand = 12
  $836E  7C                         ADD_qimm   ; inline operand = 12
  $836F  B4                         POPR
  $8370  B3                         PUSHL
  $8371  B0                         DEREF
  $8372  BC                         SUB
  $8373  B1                         POPSTORE
  $8374  3C                         PUSH_quick   ; inline operand = 12
  $8375  8E B2 AD                   PUSH_imm2              $ADB2
  $8378  8E EE 00                   PUSH_imm2              $00EE
  $837B  62                         PUSH_qimm   ; inline operand = 2
  $837C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8380  40                         LOADL_qimm   ; inline operand = 0
  $8381  CF                         RETURN

; ============================================================
; sub $8382   (frame_off=-16, body @ $8387)
; ============================================================
  $8387  8E FD AB                   PUSH_imm2              $ABFD
  $838A  8E E0 00                   PUSH_imm2              $00E0
  $838D  62                         PUSH_qimm   ; inline operand = 2
  $838E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8392  A0 11 00                   BYTE_LOADL_far         $0011
  $8395  B3                         PUSHL
  $8396  A0 0F 00                   BYTE_LOADL_far         $000F
  $8399  B3                         PUSHL
  $839A  A0 0D 00                   BYTE_LOADL_far         $000D
  $839D  B3                         PUSHL
  $839E  A0 0B 00                   BYTE_LOADL_far         $000B
  $83A1  B3                         PUSHL
  $83A2  E9 75 8B 08                CALL_abs_imm1          $8B75 (animate_attack_focus) {bytecode}, $08
  $83A6  A0 0D 00                   BYTE_LOADL_far         $000D
  $83A9  B3                         PUSHL
  $83AA  A0 0B 00                   BYTE_LOADL_far         $000B
  $83AD  B3                         PUSHL
  $83AE  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $83B2  2B                         STORE_quick   ; inline operand = 11
  $83B3  A0 11 00                   BYTE_LOADL_far         $0011
  $83B6  B3                         PUSHL
  $83B7  A0 0F 00                   BYTE_LOADL_far         $000F
  $83BA  B3                         PUSHL
  $83BB  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $83BF  2A                         STORE_quick   ; inline operand = 10
  $83C0  3A                         PUSH_quick   ; inline operand = 10
  $83C1  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {bytecode}, $02
  $83C5  D8 D6 83                   JUMPF_abs              $83D6
  $83C8  3B                         PUSH_quick   ; inline operand = 11
  $83C9  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {bytecode}, $02
  $83CD  D7 D6 83                   JUMPT_abs              $83D6
  $83D0  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $83D3  D6 D7 83                   JUMP_abs               $83D7
 >$83D6  41                         LOADL_qimm   ; inline operand = 1
 >$83D7  25                         STORE_quick   ; inline operand = 5
  $83D8  8D 7F                      BYTE_PUSH_imm1         +127
  $83DA  A0 0F 00                   BYTE_LOADL_far         $000F
  $83DD  B3                         PUSHL
  $83DE  A0 11 00                   BYTE_LOADL_far         $0011
  $83E1  5D                         LOADR_qimm   ; inline operand = 13
  $83E2  B5                         MULT
  $83E3  B4                         POPR
  $83E4  BB                         ADD
  $83E5  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $83E8  BB                         ADD
  $83E9  B4                         POPR
  $83EA  B3                         PUSHL
  $83EB  D3                         BYTE_DEREF
  $83EC  DA                         AND
  $83ED  D4                         BYTE_POPSTORE
  $83EE  A0 0B 00                   BYTE_LOADL_far         $000B
  $83F1  B3                         PUSHL
  $83F2  A0 0D 00                   BYTE_LOADL_far         $000D
  $83F5  5D                         LOADR_qimm   ; inline operand = 13
  $83F6  B5                         MULT
  $83F7  B4                         POPR
  $83F8  BB                         ADD
  $83F9  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $83FC  BB                         ADD
  $83FD  D3                         BYTE_DEREF
  $83FE  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $8401  3B                         PUSH_quick   ; inline operand = 11
  $8402  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {bytecode}, $02
  $8406  29                         STORE_quick   ; inline operand = 9
  $8407  3A                         PUSH_quick   ; inline operand = 10
  $8408  E9 1E 91 02                CALL_abs_imm1          $911E (unit_combat_rating) {bytecode}, $02
  $840C  28                         STORE_quick   ; inline operand = 8
  $840D  0B                         LOADL_quick   ; inline operand = 11
  $840E  74                         ADD_qimm   ; inline operand = 4
  $840F  D3                         BYTE_DEREF
  $8410  8B 59                      BYTE_LOADR_imm1        +89
  $8412  C8                         UCMPGT
  $8413  D8 1A 84                   JUMPF_abs              $841A
  $8416  40                         LOADL_qimm   ; inline operand = 0
  $8417  D6 29 84                   JUMP_abs               $8429
 >$841A  3A                         PUSH_quick   ; inline operand = 10
  $841B  35                         PUSH_quick   ; inline operand = 5
  $841C  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $841F  B3                         PUSHL
  $8420  38                         PUSH_quick   ; inline operand = 8
  $8421  39                         PUSH_quick   ; inline operand = 9
  $8422  E9 55 91 0A                CALL_abs_imm1          $9155 (calc_melee_damage) {bytecode}, $0A
  $8426  CB                         MINUS
  $8427  53                         LOADR_qimm   ; inline operand = 3
  $8428  B5                         MULT
 >$8429  27                         STORE_quick   ; inline operand = 7
  $842A  3B                         PUSH_quick   ; inline operand = 11
  $842B  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $842F  B3                         PUSHL
  $8430  37                         PUSH_quick   ; inline operand = 7
  $8431  0B                         LOADL_quick   ; inline operand = 11
  $8432  7C                         ADD_qimm   ; inline operand = 12
  $8433  B0                         DEREF
  $8434  B3                         PUSHL
  $8435  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $8439  B3                         PUSHL
  $843A  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $843E  26                         STORE_quick   ; inline operand = 6
  $843F  36                         PUSH_quick   ; inline operand = 6
  $8440  3B                         PUSH_quick   ; inline operand = 11
  $8441  E9 20 90 04                CALL_abs_imm1          $9020 (reduce_unit_troops) {bytecode}, $04
  $8445  0B                         LOADL_quick   ; inline operand = 11
  $8446  7C                         ADD_qimm   ; inline operand = 12
  $8447  B0                         DEREF
  $8448  17                         LOADR_quick   ; inline operand = 7
  $8449  C6                         UCMPLT
  $844A  D8 62 84                   JUMPF_abs              $8462
  $844D  41                         LOADL_qimm   ; inline operand = 1
  $844E  A9 0C 7D                   BYTE_STORE_abs         $7D0C (battle_action_type)
  $8451  60                         PUSH_qimm   ; inline operand = 0
  $8452  61                         PUSH_qimm   ; inline operand = 1
  $8453  3A                         PUSH_quick   ; inline operand = 10
  $8454  3B                         PUSH_quick   ; inline operand = 11
  $8455  E9 B8 8C 08                CALL_abs_imm1          $8CB8 (eliminate_unit) {bytecode}, $08
  $8459  60                         PUSH_qimm   ; inline operand = 0
  $845A  3A                         PUSH_quick   ; inline operand = 10
  $845B  3B                         PUSH_quick   ; inline operand = 11
  $845C  E9 5B 8D 06                CALL_abs_imm1          $8D5B (announce_unit_result) {bytecode}, $06
  $8460  41                         LOADL_qimm   ; inline operand = 1
  $8461  CF                         RETURN
 >$8462  37                         PUSH_quick   ; inline operand = 7
  $8463  0B                         LOADL_quick   ; inline operand = 11
  $8464  7C                         ADD_qimm   ; inline operand = 12
  $8465  B4                         POPR
  $8466  B3                         PUSHL
  $8467  B0                         DEREF
  $8468  BC                         SUB
  $8469  B1                         POPSTORE
  $846A  3B                         PUSH_quick   ; inline operand = 11
  $846B  8E B2 AD                   PUSH_imm2              $ADB2
  $846E  8E EE 00                   PUSH_imm2              $00EE
  $8471  62                         PUSH_qimm   ; inline operand = 2
  $8472  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8476  40                         LOADL_qimm   ; inline operand = 0
  $8477  CF                         RETURN

; ============================================================
; sub $8478   (frame_off=-6, body @ $847D)
; ============================================================
  $847D  40                         LOADL_qimm   ; inline operand = 0
  $847E  D6 F8 84                   JUMP_abs               $84F8
 >$8481  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8484  B3                         PUSHL
  $8485  A0 0B 00                   BYTE_LOADL_far         $000B
  $8488  53                         LOADR_qimm   ; inline operand = 3
  $8489  B5                         MULT
  $848A  B4                         POPR
  $848B  BB                         ADD
  $848C  8C A2 9A                   LOADR_imm2             $9AA2
  $848F  BB                         ADD
  $8490  D3                         BYTE_DEREF
  $8491  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8494  A0 0D 00                   BYTE_LOADL_far         $000D
  $8497  A2 FD FF                   BYTE_STORE_far         $FFFD
  $849A  A0 0F 00                   BYTE_LOADL_far         $000F
  $849D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $84A0  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $84A3  B3                         PUSHL
  $84A4  DE FC FF                   LEAL_far               $FFFC
  $84A7  B3                         PUSHL
  $84A8  DE FD FF                   LEAL_far               $FFFD
  $84AB  B3                         PUSHL
  $84AC  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $84B0  D8 F4 84                   JUMPF_abs              $84F4
  $84B3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $84B6  B3                         PUSHL
  $84B7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84BA  B3                         PUSHL
  $84BB  A0 0F 00                   BYTE_LOADL_far         $000F
  $84BE  B3                         PUSHL
  $84BF  A0 0D 00                   BYTE_LOADL_far         $000D
  $84C2  B3                         PUSHL
  $84C3  E9 4F 92 08                CALL_abs_imm1          $924F (is_valid_move_cell) {bytecode}, $08
  $84C7  D8 F4 84                   JUMPF_abs              $84F4
  $84CA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $84CD  B3                         PUSHL
  $84CE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84D1  B3                         PUSHL
  $84D2  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $84D6  2B                         STORE_quick   ; inline operand = 11
  $84D7  0B                         LOADL_quick   ; inline operand = 11
  $84D8  1F                         LOADR_quick   ; inline operand = 15
  $84D9  C1                         CMPNE
  $84DA  D8 F4 84                   JUMPF_abs              $84F4
  $84DD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $84E0  B3                         PUSHL
  $84E1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84E4  B3                         PUSHL
  $84E5  A0 0F 00                   BYTE_LOADL_far         $000F
  $84E8  B3                         PUSHL
  $84E9  A0 0D 00                   BYTE_LOADL_far         $000D
  $84EC  B3                         PUSHL
  $84ED  E9 82 83 08                CALL_abs_imm1          $8382 (resolve_melee_attack) {bytecode}, $08
  $84F1  D7 03 85                   JUMPT_abs              $8503
 >$84F4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $84F7  D0                         INC
 >$84F8  A2 FB FF                   BYTE_STORE_far         $FFFB
  $84FB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $84FE  53                         LOADR_qimm   ; inline operand = 3
  $84FF  C6                         UCMPLT
  $8500  D7 81 84                   JUMPT_abs              $8481
 >$8503  CF                         RETURN

; ============================================================
; sub $8504   (frame_off=+0, body @ $8509)
; ============================================================
  $8509  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $850C  8C FF 00                   LOADR_imm2             $00FF
  $850F  C0                         CMPEQ
  $8510  D8 2E 85                   JUMPF_abs              $852E
  $8513  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $8516  E9 E0 87 02                CALL_abs_imm1          $87E0 (check_unit_auto_retreat) {bytecode}, $02
  $851A  8E F5 B5                   PUSH_imm2              $B5F5
  $851D  8E EE 00                   PUSH_imm2              $00EE
  $8520  62                         PUSH_qimm   ; inline operand = 2
  $8521  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8525  D8 2E 85                   JUMPF_abs              $852E
  $8528  63                         PUSH_qimm   ; inline operand = 3
  $8529  61                         PUSH_qimm   ; inline operand = 1
  $852A  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {bytecode}, $04
 >$852E  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8531  8C FF 00                   LOADR_imm2             $00FF
  $8534  C1                         CMPNE
  $8535  CF                         RETURN

; ============================================================
; sub $8536   (frame_off=-8, body @ $853B)
; ============================================================
  $853B  A0 0F 00                   BYTE_LOADL_far         $000F
  $853E  D2                         LSHIFT1
  $853F  D2                         LSHIFT1
  $8540  8C B4 9A                   LOADR_imm2             $9AB4
  $8543  BB                         ADD
  $8544  D6 06 86                   JUMP_abs               $8606
 >$8547  A0 0B 00                   BYTE_LOADL_far         $000B
  $854A  A2 FB FF                   BYTE_STORE_far         $FFFB
  $854D  A0 0D 00                   BYTE_LOADL_far         $000D
  $8550  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8553  0B                         LOADL_quick   ; inline operand = 11
  $8554  D3                         BYTE_DEREF
  $8555  D1                         DEC
  $8556  B3                         PUSHL
  $8557  DE FA FF                   LEAL_far               $FFFA
  $855A  B3                         PUSHL
  $855B  DE FB FF                   LEAL_far               $FFFB
  $855E  B3                         PUSHL
  $855F  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $8563  D8 04 86                   JUMPF_abs              $8604
  $8566  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8569  B3                         PUSHL
  $856A  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $856D  5D                         LOADR_qimm   ; inline operand = 13
  $856E  B5                         MULT
  $856F  B4                         POPR
  $8570  BB                         ADD
  $8571  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8574  BB                         ADD
  $8575  D3                         BYTE_DEREF
  $8576  8B 20                      BYTE_LOADR_imm1        +32
  $8578  DA                         AND
  $8579  D7 04 86                   JUMPT_abs              $8604
  $857C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $857F  B3                         PUSHL
  $8580  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8583  5D                         LOADR_qimm   ; inline operand = 13
  $8584  B5                         MULT
  $8585  B4                         POPR
  $8586  BB                         ADD
  $8587  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $858A  BB                         ADD
  $858B  D3                         BYTE_DEREF
  $858C  56                         LOADR_qimm   ; inline operand = 6
  $858D  C0                         CMPEQ
  $858E  D7 04 86                   JUMPT_abs              $8604
  $8591  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8594  B3                         PUSHL
  $8595  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8598  5D                         LOADR_qimm   ; inline operand = 13
  $8599  B5                         MULT
  $859A  B4                         POPR
  $859B  BB                         ADD
  $859C  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $859F  BB                         ADD
  $85A0  D3                         BYTE_DEREF
  $85A1  A2 FD FF                   BYTE_STORE_far         $FFFD
  $85A4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $85A7  B3                         PUSHL
  $85A8  E9 67 90 02                CALL_abs_imm1          $9067 (terrain_attack_base) {bytecode}, $02
  $85AC  A2 FC FF                   BYTE_STORE_far         $FFFC
  $85AF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $85B2  B3                         PUSHL
  $85B3  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $85B6  5D                         LOADR_qimm   ; inline operand = 13
  $85B7  B5                         MULT
  $85B8  B4                         POPR
  $85B9  BB                         ADD
  $85BA  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $85BD  BB                         ADD
  $85BE  D3                         BYTE_DEREF
  $85BF  5F                         LOADR_qimm   ; inline operand = 15
  $85C0  DA                         AND
  $85C1  D8 D7 85                   JUMPF_abs              $85D7
  $85C4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $85C7  B3                         PUSHL
  $85C8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $85CB  B3                         PUSHL
  $85CC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85CF  B3                         PUSHL
  $85D0  E9 8F 90 06                CALL_abs_imm1          $908F (calc_attack_strength) {bytecode}, $06
  $85D4  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$85D7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85DA  B3                         PUSHL
  $85DB  8D 64                      BYTE_PUSH_imm1         +100
  $85DD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $85E1  B4                         POPR
  $85E2  C6                         UCMPLT
  $85E3  D8 EA 85                   JUMPF_abs              $85EA
  $85E6  41                         LOADL_qimm   ; inline operand = 1
  $85E7  D6 EB 85                   JUMP_abs               $85EB
 >$85EA  40                         LOADL_qimm   ; inline operand = 0
 >$85EB  D8 04 86                   JUMPF_abs              $8604
  $85EE  8D 40                      BYTE_PUSH_imm1         +64
  $85F0  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $85F3  B3                         PUSHL
  $85F4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $85F7  5D                         LOADR_qimm   ; inline operand = 13
  $85F8  B5                         MULT
  $85F9  B4                         POPR
  $85FA  BB                         ADD
  $85FB  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $85FE  BB                         ADD
  $85FF  B4                         POPR
  $8600  B3                         PUSHL
  $8601  D3                         BYTE_DEREF
  $8602  DB                         OR
  $8603  D4                         BYTE_POPSTORE
 >$8604  0B                         LOADL_quick   ; inline operand = 11
  $8605  D0                         INC
 >$8606  2B                         STORE_quick   ; inline operand = 11
  $8607  0B                         LOADL_quick   ; inline operand = 11
  $8608  D3                         BYTE_DEREF
  $8609  D7 47 85                   JUMPT_abs              $8547
  $860C  CF                         RETURN

; ============================================================
; sub $860D   (frame_off=-4, body @ $8612)
; ============================================================
  $8612  40                         LOADL_qimm   ; inline operand = 0
  $8613  D6 CC 86                   JUMP_abs               $86CC
 >$8616  40                         LOADL_qimm   ; inline operand = 0
  $8617  D6 BD 86                   JUMP_abs               $86BD
 >$861A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $861D  B3                         PUSHL
  $861E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8621  5D                         LOADR_qimm   ; inline operand = 13
  $8622  B5                         MULT
  $8623  B4                         POPR
  $8624  BB                         ADD
  $8625  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8628  BB                         ADD
  $8629  D3                         BYTE_DEREF
  $862A  8B 20                      BYTE_LOADR_imm1        +32
  $862C  DA                         AND
  $862D  D8 46 86                   JUMPF_abs              $8646
  $8630  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8633  B3                         PUSHL
  $8634  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8637  B3                         PUSHL
  $8638  8E 0D B6                   PUSH_imm2              $B60D
  $863B  8E EE 00                   PUSH_imm2              $00EE
  $863E  62                         PUSH_qimm   ; inline operand = 2
  $863F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8643  D6 B9 86                   JUMP_abs               $86B9
 >$8646  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8649  B3                         PUSHL
  $864A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $864D  5D                         LOADR_qimm   ; inline operand = 13
  $864E  B5                         MULT
  $864F  B4                         POPR
  $8650  BB                         ADD
  $8651  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8654  BB                         ADD
  $8655  D3                         BYTE_DEREF
  $8656  8B 40                      BYTE_LOADR_imm1        +64
  $8658  DA                         AND
  $8659  D8 B9 86                   JUMPF_abs              $86B9
  $865C  8D 20                      BYTE_PUSH_imm1         +32
  $865E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8661  B3                         PUSHL
  $8662  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8665  5D                         LOADR_qimm   ; inline operand = 13
  $8666  B5                         MULT
  $8667  B4                         POPR
  $8668  BB                         ADD
  $8669  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $866C  BB                         ADD
  $866D  B4                         POPR
  $866E  B3                         PUSHL
  $866F  D3                         BYTE_DEREF
  $8670  DB                         OR
  $8671  D4                         BYTE_POPSTORE
  $8672  8E BF 00                   PUSH_imm2              $00BF
  $8675  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8678  B3                         PUSHL
  $8679  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $867C  5D                         LOADR_qimm   ; inline operand = 13
  $867D  B5                         MULT
  $867E  B4                         POPR
  $867F  BB                         ADD
  $8680  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8683  BB                         ADD
  $8684  B4                         POPR
  $8685  B3                         PUSHL
  $8686  D3                         BYTE_DEREF
  $8687  DA                         AND
  $8688  D4                         BYTE_POPSTORE
  $8689  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $868C  B3                         PUSHL
  $868D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8690  B3                         PUSHL
  $8691  8E D5 AE                   PUSH_imm2              $AED5
  $8694  8E EE 00                   PUSH_imm2              $00EE
  $8697  62                         PUSH_qimm   ; inline operand = 2
  $8698  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $869C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $869F  B3                         PUSHL
  $86A0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86A3  B3                         PUSHL
  $86A4  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $86A8  2A                         STORE_quick   ; inline operand = 10
  $86A9  0A                         LOADL_quick   ; inline operand = 10
  $86AA  D8 B9 86                   JUMPF_abs              $86B9
  $86AD  3A                         PUSH_quick   ; inline operand = 10
  $86AE  8E B2 AD                   PUSH_imm2              $ADB2
  $86B1  8E EE 00                   PUSH_imm2              $00EE
  $86B4  62                         PUSH_qimm   ; inline operand = 2
  $86B5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$86B9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86BC  D0                         INC
 >$86BD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $86C0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86C3  5D                         LOADR_qimm   ; inline operand = 13
  $86C4  C6                         UCMPLT
  $86C5  D7 1A 86                   JUMPT_abs              $861A
  $86C8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86CB  D0                         INC
 >$86CC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $86CF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86D2  5C                         LOADR_qimm   ; inline operand = 12
  $86D3  C6                         UCMPLT
  $86D4  D7 16 86                   JUMPT_abs              $8616
  $86D7  CF                         RETURN

; ============================================================
; sub $86D8   (frame_off=-2, body @ $86DD)
; ============================================================
  $86DD  A5 25 7C                   BYTE_LOADL_abs         $7C25 (hazard_param_a)
  $86E0  53                         LOADR_qimm   ; inline operand = 3
  $86E1  C0                         CMPEQ
  $86E2  D8 F3 86                   JUMPF_abs              $86F3
  $86E5  8E 5B B6                   PUSH_imm2              $B65B
  $86E8  8E EE 00                   PUSH_imm2              $00EE
  $86EB  62                         PUSH_qimm   ; inline operand = 2
  $86EC  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $86F0  D6 60 87                   JUMP_abs               $8760
 >$86F3  40                         LOADL_qimm   ; inline operand = 0
  $86F4  D6 52 87                   JUMP_abs               $8752
 >$86F7  40                         LOADL_qimm   ; inline operand = 0
  $86F8  D6 43 87                   JUMP_abs               $8743
 >$86FB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86FE  B3                         PUSHL
  $86FF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8702  5D                         LOADR_qimm   ; inline operand = 13
  $8703  B5                         MULT
  $8704  B4                         POPR
  $8705  BB                         ADD
  $8706  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8709  BB                         ADD
  $870A  D3                         BYTE_DEREF
  $870B  8B 20                      BYTE_LOADR_imm1        +32
  $870D  DA                         AND
  $870E  D8 3F 87                   JUMPF_abs              $873F
  $8711  A5 26 7C                   BYTE_LOADL_abs         $7C26 (hazard_param_b)
  $8714  56                         LOADR_qimm   ; inline operand = 6
  $8715  C0                         CMPEQ
  $8716  D8 2F 87                   JUMPF_abs              $872F
  $8719  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $871C  B3                         PUSHL
  $871D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8720  B3                         PUSHL
  $8721  8E 0D B6                   PUSH_imm2              $B60D
  $8724  8E EE 00                   PUSH_imm2              $00EE
  $8727  62                         PUSH_qimm   ; inline operand = 2
  $8728  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $872C  D6 3F 87                   JUMP_abs               $873F
 >$872F  A5 26 7C                   BYTE_LOADL_abs         $7C26 (hazard_param_b)
  $8732  B3                         PUSHL
  $8733  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8736  B3                         PUSHL
  $8737  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $873A  B3                         PUSHL
  $873B  E9 36 85 06                CALL_abs_imm1          $8536 (spread_fire) {bytecode}, $06
 >$873F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8742  D0                         INC
 >$8743  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8746  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8749  5D                         LOADR_qimm   ; inline operand = 13
  $874A  C6                         UCMPLT
  $874B  D7 FB 86                   JUMPT_abs              $86FB
  $874E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8751  D0                         INC
 >$8752  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8755  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8758  5C                         LOADR_qimm   ; inline operand = 12
  $8759  C6                         UCMPLT
  $875A  D7 F7 86                   JUMPT_abs              $86F7
  $875D  AC 0D 86                   CALL_abs               $860D (process_fire_phase) {bytecode}
 >$8760  CF                         RETURN

; ============================================================
; sub $8761   (frame_off=-5, body @ $8766)
; ============================================================
  $8766  41                         LOADL_qimm   ; inline operand = 1
  $8767  A9 62 7F                   BYTE_STORE_abs         $7F62
  $876A  3C                         PUSH_quick   ; inline operand = 12
  $876B  8E 2B A8                   PUSH_imm2              $A82B
  $876E  8E F4 00                   PUSH_imm2              $00F4
  $8771  62                         PUSH_qimm   ; inline operand = 2
  $8772  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8776  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8779  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $877C  53                         LOADR_qimm   ; inline operand = 3
  $877D  DA                         AND
  $877E  D8 85 87                   JUMPF_abs              $8785
  $8781  42                         LOADL_qimm   ; inline operand = 2
  $8782  D6 86 87                   JUMP_abs               $8786
 >$8785  40                         LOADL_qimm   ; inline operand = 0
 >$8786  59                         LOADR_qimm   ; inline operand = 9
  $8787  B5                         MULT
  $8788  8C F9 7B                   LOADR_imm2             $7BF9
  $878B  BB                         ADD
  $878C  B0                         DEREF
  $878D  85 FD                      STORE_near             $FD
  $878F  0C                         LOADL_quick   ; inline operand = 12
  $8790  8F 13                      BYTE_ADD_imm1          +19
  $8792  B0                         DEREF
  $8793  85 FB                      STORE_near             $FB
  $8795  61                         PUSH_qimm   ; inline operand = 1
  $8796  61                         PUSH_qimm   ; inline operand = 1
  $8797  87 FD                      PUSH_near              $FD
  $8799  3C                         PUSH_quick   ; inline operand = 12
  $879A  E9 B8 8C 08                CALL_abs_imm1          $8CB8 (eliminate_unit) {bytecode}, $08
  $879E  0C                         LOADL_quick   ; inline operand = 12
  $879F  8F 13                      BYTE_ADD_imm1          +19
  $87A1  B3                         PUSHL
  $87A2  81 FB                      LOADL_near             $FB
  $87A4  B1                         POPSTORE
  $87A5  81 FB                      LOADL_near             $FB
  $87A7  A8 98 7C                   STORE_abs              $7C98
  $87AA  8E AA A5                   PUSH_imm2              $A5AA
  $87AD  8E F4 00                   PUSH_imm2              $00F4
  $87B0  62                         PUSH_qimm   ; inline operand = 2
  $87B1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $87B5  61                         PUSH_qimm   ; inline operand = 1
  $87B6  3C                         PUSH_quick   ; inline operand = 12
  $87B7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $87BB  B3                         PUSHL
  $87BC  8E CC 9A                   PUSH_imm2              $9ACC
  $87BF  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $87C3  8E D0 9A                   PUSH_imm2              $9AD0 (msg_burned_to_death)
  $87C6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $87CA  AC BE 8A                   CALL_abs               $8ABE (battle_wait_blink) {bytecode}
  $87CD  0C                         LOADL_quick   ; inline operand = 12
  $87CE  8F 13                      BYTE_ADD_imm1          +19
  $87D0  B3                         PUSHL
  $87D1  89 FF                      BYTE_LOADL_imm1        -1
  $87D3  B1                         POPSTORE
  $87D4  8E FD AB                   PUSH_imm2              $ABFD
  $87D7  8E E0 00                   PUSH_imm2              $00E0
  $87DA  62                         PUSH_qimm   ; inline operand = 2
  $87DB  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $87DF  CF                         RETURN

; ============================================================
; sub $87E0   (frame_off=-2, body @ $87E5)
; ============================================================
  $87E5  0C                         LOADL_quick   ; inline operand = 12
  $87E6  D7 EA 87                   JUMPT_abs              $87EA
  $87E9  CF                         RETURN
 >$87EA  0C                         LOADL_quick   ; inline operand = 12
  $87EB  8F 12                      BYTE_ADD_imm1          +18
  $87ED  D3                         BYTE_DEREF
  $87EE  54                         LOADR_qimm   ; inline operand = 4
  $87EF  BE                         URSHIFT
  $87F0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $87F3  0C                         LOADL_quick   ; inline operand = 12
  $87F4  8F 12                      BYTE_ADD_imm1          +18
  $87F6  D3                         BYTE_DEREF
  $87F7  5F                         LOADR_qimm   ; inline operand = 15
  $87F8  DA                         AND
  $87F9  A2 FE FF                   BYTE_STORE_far         $FFFE
  $87FC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $87FF  B3                         PUSHL
  $8800  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8803  5D                         LOADR_qimm   ; inline operand = 13
  $8804  B5                         MULT
  $8805  B4                         POPR
  $8806  BB                         ADD
  $8807  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $880A  BB                         ADD
  $880B  D3                         BYTE_DEREF
  $880C  8B 20                      BYTE_LOADR_imm1        +32
  $880E  DA                         AND
  $880F  D8 2C 88                   JUMPF_abs              $882C
  $8812  0C                         LOADL_quick   ; inline operand = 12
  $8813  A6 0B 7C                   LOADR_abs              $7C0B (ai_path_cursor)
  $8816  C0                         CMPEQ
  $8817  D8 26 88                   JUMPF_abs              $8826
  $881A  61                         PUSH_qimm   ; inline operand = 1
  $881B  8E F4 B6                   PUSH_imm2              $B6F4
  $881E  8E EE 00                   PUSH_imm2              $00EE
  $8821  62                         PUSH_qimm   ; inline operand = 2
  $8822  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$8826  60                         PUSH_qimm   ; inline operand = 0
  $8827  3C                         PUSH_quick   ; inline operand = 12
  $8828  E9 14 83 04                CALL_abs_imm1          $8314 (unit_take_casualty) {bytecode}, $04
 >$882C  CF                         RETURN

; ============================================================
; sub $882D   (frame_off=-6, body @ $8832)
; ============================================================
  $8832  A0 0B 00                   BYTE_LOADL_far         $000B
  $8835  59                         LOADR_qimm   ; inline operand = 9
  $8836  B5                         MULT
  $8837  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $883A  BB                         ADD
  $883B  2B                         STORE_quick   ; inline operand = 11
  $883C  A0 0B 00                   BYTE_LOADL_far         $000B
  $883F  51                         LOADR_qimm   ; inline operand = 1
  $8840  DA                         AND
  $8841  51                         LOADR_qimm   ; inline operand = 1
  $8842  C0                         CMPEQ
  $8843  D7 4C 88                   JUMPT_abs              $884C
  $8846  0B                         LOADL_quick   ; inline operand = 11
  $8847  74                         ADD_qimm   ; inline operand = 4
  $8848  B0                         DEREF
  $8849  D7 4D 88                   JUMPT_abs              $884D
 >$884C  CF                         RETURN
 >$884D  0B                         LOADL_quick   ; inline operand = 11
  $884E  74                         ADD_qimm   ; inline operand = 4
  $884F  B0                         DEREF
  $8850  B0                         DEREF
  $8851  D6 B9 88                   JUMP_abs               $88B9
 >$8854  0A                         LOADL_quick   ; inline operand = 10
  $8855  B0                         DEREF
  $8856  29                         STORE_quick   ; inline operand = 9
  $8857  0A                         LOADL_quick   ; inline operand = 10
  $8858  72                         ADD_qimm   ; inline operand = 2
  $8859  D3                         BYTE_DEREF
  $885A  54                         LOADR_qimm   ; inline operand = 4
  $885B  DA                         AND
  $885C  D7 B8 88                   JUMPT_abs              $88B8
  $885F  0A                         LOADL_quick   ; inline operand = 10
  $8860  73                         ADD_qimm   ; inline operand = 3
  $8861  D3                         BYTE_DEREF
  $8862  8C F0 00                   LOADR_imm2             $00F0
  $8865  DA                         AND
  $8866  D7 B8 88                   JUMPT_abs              $88B8
  $8869  0A                         LOADL_quick   ; inline operand = 10
  $886A  78                         ADD_qimm   ; inline operand = 8
  $886B  D3                         BYTE_DEREF
  $886C  8B 31                      BYTE_LOADR_imm1        +49
  $886E  C8                         UCMPGT
  $886F  D7 B8 88                   JUMPT_abs              $88B8
  $8872  3A                         PUSH_quick   ; inline operand = 10
  $8873  8E 57 B9                   PUSH_imm2              $B957
  $8876  8E EE 00                   PUSH_imm2              $00EE
  $8879  62                         PUSH_qimm   ; inline operand = 2
  $887A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $887E  D8 B8 88                   JUMPF_abs              $88B8
  $8881  8E AA A5                   PUSH_imm2              $A5AA
  $8884  8E F4 00                   PUSH_imm2              $00F4
  $8887  62                         PUSH_qimm   ; inline operand = 2
  $8888  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $888C  3A                         PUSH_quick   ; inline operand = 10
  $888D  E9 E5 8D 02                CALL_abs_imm1          $8DE5 (unit_defect) {bytecode}, $02
  $8891  6A                         PUSH_qimm   ; inline operand = 10
  $8892  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8896  8F 5A                      BYTE_ADD_imm1          +90
  $8898  B3                         PUSHL
  $8899  A0 0B 00                   BYTE_LOADL_far         $000B
  $889C  D7 A3 88                   JUMPT_abs              $88A3
  $889F  42                         LOADL_qimm   ; inline operand = 2
  $88A0  D6 A4 88                   JUMP_abs               $88A4
 >$88A3  40                         LOADL_qimm   ; inline operand = 0
 >$88A4  59                         LOADR_qimm   ; inline operand = 9
  $88A5  B5                         MULT
  $88A6  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $88A9  BB                         ADD
  $88AA  B0                         DEREF
  $88AB  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $88AE  BC                         SUB
  $88AF  8B 22                      BYTE_LOADR_imm1        +34
  $88B1  B8                         UDIV
  $88B2  B3                         PUSHL
  $88B3  3A                         PUSH_quick   ; inline operand = 10
  $88B4  E9 85 8D 06                CALL_abs_imm1          $8D85 (set_unit_target_province) {bytecode}, $06
 >$88B8  09                         LOADL_quick   ; inline operand = 9
 >$88B9  2A                         STORE_quick   ; inline operand = 10
  $88BA  0A                         LOADL_quick   ; inline operand = 10
  $88BB  D7 54 88                   JUMPT_abs              $8854
  $88BE  CF                         RETURN

; ============================================================
; sub $88BF   (frame_off=-2, body @ $88C4)
; ============================================================
  $88C4  40                         LOADL_qimm   ; inline operand = 0
  $88C5  D6 4B 89                   JUMP_abs               $894B
 >$88C8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88CB  B3                         PUSHL
  $88CC  E9 2D 88 02                CALL_abs_imm1          $882D (scan_side_for_desertion) {bytecode}, $02
  $88D0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88D3  51                         LOADR_qimm   ; inline operand = 1
  $88D4  C0                         CMPEQ
  $88D5  D8 DC 88                   JUMPF_abs              $88DC
  $88D8  41                         LOADL_qimm   ; inline operand = 1
  $88D9  D6 DE 88                   JUMP_abs               $88DE
 >$88DC  89 20                      BYTE_LOADL_imm1        +32
 >$88DE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $88E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88E4  51                         LOADR_qimm   ; inline operand = 1
  $88E5  DA                         AND
  $88E6  51                         LOADR_qimm   ; inline operand = 1
  $88E7  C0                         CMPEQ
  $88E8  D8 47 89                   JUMPF_abs              $8947
  $88EB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88EE  B3                         PUSHL
  $88EF  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $88F2  B4                         POPR
  $88F3  DA                         AND
  $88F4  D7 47 89                   JUMPT_abs              $8947
  $88F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88FA  59                         LOADR_qimm   ; inline operand = 9
  $88FB  B5                         MULT
  $88FC  8C F9 7B                   LOADR_imm2             $7BF9
  $88FF  BB                         ADD
  $8900  B0                         DEREF
  $8901  D8 47 89                   JUMPF_abs              $8947
  $8904  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8907  59                         LOADR_qimm   ; inline operand = 9
  $8908  B5                         MULT
  $8909  8C F9 7B                   LOADR_imm2             $7BF9
  $890C  BB                         ADD
  $890D  B0                         DEREF
  $890E  B3                         PUSHL
  $890F  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {bytecode}, $02
  $8913  D7 47 89                   JUMPT_abs              $8947
  $8916  8D 64                      BYTE_PUSH_imm1         +100
  $8918  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $891C  8B 1E                      BYTE_LOADR_imm1        +30
  $891E  C6                         UCMPLT
  $891F  D8 26 89                   JUMPF_abs              $8926
  $8922  41                         LOADL_qimm   ; inline operand = 1
  $8923  D6 27 89                   JUMP_abs               $8927
 >$8926  40                         LOADL_qimm   ; inline operand = 0
 >$8927  D8 47 89                   JUMPF_abs              $8947
  $892A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $892D  B3                         PUSHL
  $892E  8E BB B2                   PUSH_imm2              $B2BB
  $8931  8E EE 00                   PUSH_imm2              $00EE
  $8934  62                         PUSH_qimm   ; inline operand = 2
  $8935  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8939  D8 47 89                   JUMPF_abs              $8947
  $893C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $893F  CD                         SWAP
  $8940  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $8943  DB                         OR
  $8944  A9 5F 7C                   BYTE_STORE_abs         $7C5F
 >$8947  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $894A  D0                         INC
 >$894B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $894E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8951  54                         LOADR_qimm   ; inline operand = 4
  $8952  C6                         UCMPLT
  $8953  D7 C8 88                   JUMPT_abs              $88C8
  $8956  8E 47 B8                   PUSH_imm2              $B847
  $8959  8E EE 00                   PUSH_imm2              $00EE
  $895C  62                         PUSH_qimm   ; inline operand = 2
  $895D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8961  8D 64                      BYTE_PUSH_imm1         +100
  $8963  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8967  8B 28                      BYTE_LOADR_imm1        +40
  $8969  C6                         UCMPLT
  $896A  D8 71 89                   JUMPF_abs              $8971
  $896D  41                         LOADL_qimm   ; inline operand = 1
  $896E  D6 72 89                   JUMP_abs               $8972
 >$8971  40                         LOADL_qimm   ; inline operand = 0
 >$8972  D8 80 89                   JUMPF_abs              $8980
  $8975  8E 73 B5                   PUSH_imm2              $B573
  $8978  8E EE 00                   PUSH_imm2              $00EE
  $897B  62                         PUSH_qimm   ; inline operand = 2
  $897C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$8980  AC D8 86                   CALL_abs               $86D8 (process_battle_hazards) {bytecode}
  $8983  8E 74 B7                   PUSH_imm2              $B774
  $8986  8E EE 00                   PUSH_imm2              $00EE
  $8989  62                         PUSH_qimm   ; inline operand = 2
  $898A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $898E  CF                         RETURN

; ============================================================
; sub $898F   (frame_off=-3, body @ $8994)
; ============================================================
  $8994  3C                         PUSH_quick   ; inline operand = 12
  $8995  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $8999  A2 FF FF                   BYTE_STORE_far         $FFFF
  $899C  3D                         PUSH_quick   ; inline operand = 13
  $899D  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $89A1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $89A4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89A7  51                         LOADR_qimm   ; inline operand = 1
  $89A8  DA                         AND
  $89A9  D8 B6 89                   JUMPF_abs              $89B6
  $89AC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $89AF  51                         LOADR_qimm   ; inline operand = 1
  $89B0  DA                         AND
  $89B1  51                         LOADR_qimm   ; inline operand = 1
  $89B2  C0                         CMPEQ
  $89B3  D8 B8 89                   JUMPF_abs              $89B8
 >$89B6  40                         LOADL_qimm   ; inline operand = 0
  $89B7  CF                         RETURN
 >$89B8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89BB  51                         LOADR_qimm   ; inline operand = 1
  $89BC  C0                         CMPEQ
  $89BD  D8 C4 89                   JUMPF_abs              $89C4
  $89C0  42                         LOADL_qimm   ; inline operand = 2
  $89C1  D6 C5 89                   JUMP_abs               $89C5
 >$89C4  48                         LOADL_qimm   ; inline operand = 8
 >$89C5  A2 FD FF                   BYTE_STORE_far         $FFFD
  $89C8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $89CB  B3                         PUSHL
  $89CC  A5 5F 7C                   BYTE_LOADL_abs         $7C5F
  $89CF  B4                         POPR
  $89D0  DA                         AND
  $89D1  D8 D6 89                   JUMPF_abs              $89D6
  $89D4  40                         LOADL_qimm   ; inline operand = 0
  $89D5  CF                         RETURN
 >$89D6  41                         LOADL_qimm   ; inline operand = 1
  $89D7  CF                         RETURN

; ============================================================
; sub $89D8   (frame_off=-9, body @ $89DD)
; ============================================================
  $89DD  A0 0F 00                   BYTE_LOADL_far         $000F
  $89E0  D8 BD 8A                   JUMPF_abs              $8ABD
  $89E3  8E FD AB                   PUSH_imm2              $ABFD
  $89E6  8E E0 00                   PUSH_imm2              $00E0
  $89E9  62                         PUSH_qimm   ; inline operand = 2
  $89EA  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $89EE  A0 0B 00                   BYTE_LOADL_far         $000B
  $89F1  51                         LOADR_qimm   ; inline operand = 1
  $89F2  C0                         CMPEQ
  $89F3  D8 FA 89                   JUMPF_abs              $89FA
  $89F6  48                         LOADL_qimm   ; inline operand = 8
  $89F7  D6 FB 89                   JUMP_abs               $89FB
 >$89FA  42                         LOADL_qimm   ; inline operand = 2
 >$89FB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $89FE  A0 0B 00                   BYTE_LOADL_far         $000B
  $8A01  59                         LOADR_qimm   ; inline operand = 9
  $8A02  B5                         MULT
  $8A03  8C F9 7B                   LOADR_imm2             $7BF9
  $8A06  BB                         ADD
  $8A07  D6 5B 8A                   JUMP_abs               $8A5B
 >$8A0A  81 FB                      LOADL_near             $FB
  $8A0C  8F 12                      BYTE_ADD_imm1          +18
  $8A0E  D3                         BYTE_DEREF
  $8A0F  54                         LOADR_qimm   ; inline operand = 4
  $8A10  BE                         URSHIFT
  $8A11  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8A14  81 FB                      LOADL_near             $FB
  $8A16  8F 12                      BYTE_ADD_imm1          +18
  $8A18  D3                         BYTE_DEREF
  $8A19  5F                         LOADR_qimm   ; inline operand = 15
  $8A1A  DA                         AND
  $8A1B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8A1E  8E F0 00                   PUSH_imm2              $00F0
  $8A21  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A24  B3                         PUSHL
  $8A25  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8A28  5D                         LOADR_qimm   ; inline operand = 13
  $8A29  B5                         MULT
  $8A2A  B4                         POPR
  $8A2B  BB                         ADD
  $8A2C  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8A2F  BB                         ADD
  $8A30  B4                         POPR
  $8A31  B3                         PUSHL
  $8A32  D3                         BYTE_DEREF
  $8A33  DA                         AND
  $8A34  D4                         BYTE_POPSTORE
  $8A35  A3 FF FF                   BYTE_PUSH_far          $FFFF
  $8A38  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A3B  B3                         PUSHL
  $8A3C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8A3F  5D                         LOADR_qimm   ; inline operand = 13
  $8A40  B5                         MULT
  $8A41  B4                         POPR
  $8A42  BB                         ADD
  $8A43  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8A46  BB                         ADD
  $8A47  B4                         POPR
  $8A48  B3                         PUSHL
  $8A49  D3                         BYTE_DEREF
  $8A4A  DB                         OR
  $8A4B  D4                         BYTE_POPSTORE
  $8A4C  87 FB                      PUSH_near              $FB
  $8A4E  8E B2 AD                   PUSH_imm2              $ADB2
  $8A51  8E EE 00                   PUSH_imm2              $00EE
  $8A54  62                         PUSH_qimm   ; inline operand = 2
  $8A55  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8A59  81 FB                      LOADL_near             $FB
 >$8A5B  B0                         DEREF
  $8A5C  85 FB                      STORE_near             $FB
  $8A5E  81 FB                      LOADL_near             $FB
  $8A60  D7 0A 8A                   JUMPT_abs              $8A0A
  $8A63  8E AA A5                   PUSH_imm2              $A5AA
  $8A66  8E F4 00                   PUSH_imm2              $00F4
  $8A69  62                         PUSH_qimm   ; inline operand = 2
  $8A6A  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8A6E  61                         PUSH_qimm   ; inline operand = 1
  $8A6F  A0 0B 00                   BYTE_LOADL_far         $000B
  $8A72  59                         LOADR_qimm   ; inline operand = 9
  $8A73  B5                         MULT
  $8A74  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $8A77  BB                         ADD
  $8A78  B0                         DEREF
  $8A79  85 F9                      STORE_near             $F9
  $8A7B  B0                         DEREF
  $8A7C  B3                         PUSHL
  $8A7D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A81  B3                         PUSHL
  $8A82  8E E0 9A                   PUSH_imm2              $9AE0
  $8A85  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8A89  8E E6 9A                   PUSH_imm2              $9AE6 (msg_army_has_betrayed)
  $8A8C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8A90  61                         PUSH_qimm   ; inline operand = 1
  $8A91  A0 0D 00                   BYTE_LOADL_far         $000D
  $8A94  59                         LOADR_qimm   ; inline operand = 9
  $8A95  B5                         MULT
  $8A96  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $8A99  BB                         ADD
  $8A9A  B0                         DEREF
  $8A9B  85 F7                      STORE_near             $F7
  $8A9D  B0                         DEREF
  $8A9E  B3                         PUSHL
  $8A9F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8AA3  B3                         PUSHL
  $8AA4  8E F9 9A                   PUSH_imm2              $9AF9 (msg_s_army)
  $8AA7  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8AAB  AC BE 8A                   CALL_abs               $8ABE (battle_wait_blink) {bytecode}
  $8AAE  87 F7                      PUSH_near              $F7
  $8AB0  87 F9                      PUSH_near              $F9
  $8AB2  8E 3F B4                   PUSH_imm2              $B43F
  $8AB5  8E EE 00                   PUSH_imm2              $00EE
  $8AB8  62                         PUSH_qimm   ; inline operand = 2
  $8AB9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$8ABD  CF                         RETURN

; ============================================================
; sub $8ABE   (frame_off=+0, body @ $8AC3)
; ============================================================
  $8AC3  61                         PUSH_qimm   ; inline operand = 1
  $8AC4  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $8AC8  CF                         RETURN

; ============================================================
; sub $8AC9   (frame_off=-5, body @ $8ACE)
; ============================================================
  $8ACE  A5 1A 7D                   BYTE_LOADL_abs         $7D1A (battle_cursor_col)
  $8AD1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8AD4  A5 1B 7D                   BYTE_LOADL_abs         $7D1B (battle_cursor_row)
  $8AD7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8ADA  DE FD FF                   LEAL_far               $FFFD
  $8ADD  B3                         PUSHL
  $8ADE  DE FE FF                   LEAL_far               $FFFE
  $8AE1  B3                         PUSHL
  $8AE2  8E BC AE                   PUSH_imm2              $AEBC
  $8AE5  8E EE 00                   PUSH_imm2              $00EE
  $8AE8  62                         PUSH_qimm   ; inline operand = 2
  $8AE9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8AED  40                         LOADL_qimm   ; inline operand = 0
  $8AEE  D6 43 8B                   JUMP_abs               $8B43
 >$8AF1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8AF4  53                         LOADR_qimm   ; inline operand = 3
  $8AF5  BD                         LSHIFT
  $8AF6  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8AF9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8AFC  53                         LOADR_qimm   ; inline operand = 3
  $8AFD  BD                         LSHIFT
  $8AFE  8F FB                      BYTE_ADD_imm1          -5
  $8B00  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8B03  8E E0 00                   PUSH_imm2              $00E0
  $8B06  60                         PUSH_qimm   ; inline operand = 0
  $8B07  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8B0A  B3                         PUSHL
  $8B0B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8B0E  B3                         PUSHL
  $8B0F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B12  8F 20                      BYTE_ADD_imm1          +32
  $8B14  B3                         PUSHL
  $8B15  69                         PUSH_qimm   ; inline operand = 9
  $8B16  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $8B1A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B1D  51                         LOADR_qimm   ; inline operand = 1
  $8B1E  DA                         AND
  $8B1F  D8 29 8B                   JUMPF_abs              $8B29
  $8B22  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B25  D1                         DEC
  $8B26  D6 2D 8B                   JUMP_abs               $8B2D
 >$8B29  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B2C  D0                         INC
 >$8B2D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8B30  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B33  51                         LOADR_qimm   ; inline operand = 1
  $8B34  C0                         CMPEQ
  $8B35  D8 3F 8B                   JUMPF_abs              $8B3F
  $8B38  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8B3B  D0                         INC
  $8B3C  A2 FD FF                   BYTE_STORE_far         $FFFD
 >$8B3F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B42  D0                         INC
 >$8B43  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B46  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B49  54                         LOADR_qimm   ; inline operand = 4
  $8B4A  C6                         UCMPLT
  $8B4B  D7 F1 8A                   JUMPT_abs              $8AF1
  $8B4E  CF                         RETURN

; ============================================================
; sub $8B4F   (frame_off=-2, body @ $8B54)
; ============================================================
  $8B54  AC C9 8A                   CALL_abs               $8AC9 (draw_unit_cursor) {bytecode}
  $8B57  6E                         PUSH_qimm   ; inline operand = 14
  $8B58  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8B5C  40                         LOADL_qimm   ; inline operand = 0
  $8B5D  2B                         STORE_quick   ; inline operand = 11
 >$8B5E  61                         PUSH_qimm   ; inline operand = 1
  $8B5F  63                         PUSH_qimm   ; inline operand = 3
  $8B60  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $8B64  64                         PUSH_qimm   ; inline operand = 4
  $8B65  8D 20                      BYTE_PUSH_imm1         +32
  $8B67  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $8B6B  0B                         LOADL_quick   ; inline operand = 11
  $8B6C  D0                         INC
  $8B6D  2B                         STORE_quick   ; inline operand = 11
  $8B6E  0B                         LOADL_quick   ; inline operand = 11
  $8B6F  55                         LOADR_qimm   ; inline operand = 5
  $8B70  C2                         SCMPLT
  $8B71  D7 5E 8B                   JUMPT_abs              $8B5E
  $8B74  CF                         RETURN

; ============================================================
; sub $8B75   (frame_off=-3, body @ $8B7A)
; ============================================================
  $8B7A  60                         PUSH_qimm   ; inline operand = 0
  $8B7B  8E 14 B0                   PUSH_imm2              $B014
  $8B7E  8E EE 00                   PUSH_imm2              $00EE
  $8B81  62                         PUSH_qimm   ; inline operand = 2
  $8B82  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8B86  40                         LOADL_qimm   ; inline operand = 0
  $8B87  D6 CA 8B                   JUMP_abs               $8BCA
 >$8B8A  41                         LOADL_qimm   ; inline operand = 1
  $8B8B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8B8E  40                         LOADL_qimm   ; inline operand = 0
  $8B8F  D6 BB 8B                   JUMP_abs               $8BBB
 >$8B92  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8B95  D8 A4 8B                   JUMPF_abs              $8BA4
  $8B98  A0 0B 00                   BYTE_LOADL_far         $000B
  $8B9B  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $8B9E  A0 0D 00                   BYTE_LOADL_far         $000D
  $8BA1  D6 AD 8B                   JUMP_abs               $8BAD
 >$8BA4  A0 0F 00                   BYTE_LOADL_far         $000F
  $8BA7  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $8BAA  A0 11 00                   BYTE_LOADL_far         $0011
 >$8BAD  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $8BB0  AC 4F 8B                   CALL_abs               $8B4F (play_attack_anim) {bytecode}
  $8BB3  40                         LOADL_qimm   ; inline operand = 0
  $8BB4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8BB7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8BBA  D0                         INC
 >$8BBB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8BBE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8BC1  52                         LOADR_qimm   ; inline operand = 2
  $8BC2  C6                         UCMPLT
  $8BC3  D7 92 8B                   JUMPT_abs              $8B92
  $8BC6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8BC9  D0                         INC
 >$8BCA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8BCD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8BD0  52                         LOADR_qimm   ; inline operand = 2
  $8BD1  C6                         UCMPLT
  $8BD2  D7 8A 8B                   JUMPT_abs              $8B8A
  $8BD5  A0 0B 00                   BYTE_LOADL_far         $000B
  $8BD8  A9 1A 7D                   BYTE_STORE_abs         $7D1A (battle_cursor_col)
  $8BDB  A0 0D 00                   BYTE_LOADL_far         $000D
  $8BDE  A9 1B 7D                   BYTE_STORE_abs         $7D1B (battle_cursor_row)
  $8BE1  CF                         RETURN

; ============================================================
; sub $8BE2   (frame_off=+0, body @ $8BE7)
; ============================================================
  $8BE7  A0 0B 00                   BYTE_LOADL_far         $000B
  $8BEA  A9 0B 7D                   BYTE_STORE_abs         $7D0B
  $8BED  A0 0D 00                   BYTE_LOADL_far         $000D
  $8BF0  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $8BF3  CF                         RETURN

; ============================================================
; sub $8BF4   (frame_off=-6, body @ $8BF9)
; ============================================================
  $8BF9  3C                         PUSH_quick   ; inline operand = 12
  $8BFA  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $8BFE  59                         LOADR_qimm   ; inline operand = 9
  $8BFF  B5                         MULT
  $8C00  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $8C03  BB                         ADD
  $8C04  29                         STORE_quick   ; inline operand = 9
  $8C05  0C                         LOADL_quick   ; inline operand = 12
  $8C06  B0                         DEREF
  $8C07  2B                         STORE_quick   ; inline operand = 11
  $8C08  3C                         PUSH_quick   ; inline operand = 12
  $8C09  09                         LOADL_quick   ; inline operand = 9
  $8C0A  74                         ADD_qimm   ; inline operand = 4
  $8C0B  B0                         DEREF
  $8C0C  B3                         PUSHL
  $8C0D  8E C7 BA                   PUSH_imm2              $BAC7
  $8C10  8E E0 00                   PUSH_imm2              $00E0
  $8C13  62                         PUSH_qimm   ; inline operand = 2
  $8C14  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8C18  2A                         STORE_quick   ; inline operand = 10
  $8C19  0C                         LOADL_quick   ; inline operand = 12
  $8C1A  A6 2C 7D                   LOADR_abs              $7D2C (battle_active_unit)
  $8C1D  C0                         CMPEQ
  $8C1E  D8 25 8C                   JUMPF_abs              $8C25
  $8C21  40                         LOADL_qimm   ; inline operand = 0
  $8C22  A8 2C 7D                   STORE_abs              $7D2C (battle_active_unit)
 >$8C25  0C                         LOADL_quick   ; inline operand = 12
  $8C26  A6 2E 7D                   LOADR_abs              $7D2E (menu_state)
  $8C29  C0                         CMPEQ
  $8C2A  D8 31 8C                   JUMPF_abs              $8C31
  $8C2D  0B                         LOADL_quick   ; inline operand = 11
  $8C2E  A8 2E 7D                   STORE_abs              $7D2E (menu_state)
 >$8C31  0B                         LOADL_quick   ; inline operand = 11
  $8C32  D7 75 8C                   JUMPT_abs              $8C75
  $8C35  0A                         LOADL_quick   ; inline operand = 10
  $8C36  D7 71 8C                   JUMPT_abs              $8C71
  $8C39  09                         LOADL_quick   ; inline operand = 9
  $8C3A  74                         ADD_qimm   ; inline operand = 4
  $8C3B  B3                         PUSHL
  $8C3C  40                         LOADL_qimm   ; inline operand = 0
  $8C3D  B1                         POPSTORE
  $8C3E  A0 0D 00                   BYTE_LOADL_far         $000D
  $8C41  51                         LOADR_qimm   ; inline operand = 1
  $8C42  C0                         CMPEQ
  $8C43  D8 56 8C                   JUMPF_abs              $8C56
  $8C46  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8C49  8C FF 00                   LOADR_imm2             $00FF
  $8C4C  C0                         CMPEQ
  $8C4D  D8 56 8C                   JUMPF_abs              $8C56
  $8C50  62                         PUSH_qimm   ; inline operand = 2
  $8C51  61                         PUSH_qimm   ; inline operand = 1
  $8C52  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {bytecode}, $04
 >$8C56  A0 0D 00                   BYTE_LOADL_far         $000D
  $8C59  54                         LOADR_qimm   ; inline operand = 4
  $8C5A  C0                         CMPEQ
  $8C5B  D8 B7 8C                   JUMPF_abs              $8CB7
  $8C5E  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8C61  8C FF 00                   LOADR_imm2             $00FF
  $8C64  C0                         CMPEQ
  $8C65  D8 B7 8C                   JUMPF_abs              $8CB7
  $8C68  66                         PUSH_qimm   ; inline operand = 6
  $8C69  60                         PUSH_qimm   ; inline operand = 0
  $8C6A  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {bytecode}, $04
  $8C6E  D6 B7 8C                   JUMP_abs               $8CB7
 >$8C71  3A                         PUSH_quick   ; inline operand = 10
  $8C72  D6 B5 8C                   JUMP_abs               $8CB5
 >$8C75  0A                         LOADL_quick   ; inline operand = 10
  $8C76  D7 B1 8C                   JUMPT_abs              $8CB1
  $8C79  09                         LOADL_quick   ; inline operand = 9
  $8C7A  74                         ADD_qimm   ; inline operand = 4
  $8C7B  B3                         PUSHL
  $8C7C  0B                         LOADL_quick   ; inline operand = 11
  $8C7D  B1                         POPSTORE
  $8C7E  A0 0D 00                   BYTE_LOADL_far         $000D
  $8C81  51                         LOADR_qimm   ; inline operand = 1
  $8C82  C0                         CMPEQ
  $8C83  D8 96 8C                   JUMPF_abs              $8C96
  $8C86  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8C89  8C FF 00                   LOADR_imm2             $00FF
  $8C8C  C0                         CMPEQ
  $8C8D  D8 96 8C                   JUMPF_abs              $8C96
  $8C90  61                         PUSH_qimm   ; inline operand = 1
  $8C91  61                         PUSH_qimm   ; inline operand = 1
  $8C92  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {bytecode}, $04
 >$8C96  A0 0D 00                   BYTE_LOADL_far         $000D
  $8C99  54                         LOADR_qimm   ; inline operand = 4
  $8C9A  C0                         CMPEQ
  $8C9B  D8 B4 8C                   JUMPF_abs              $8CB4
  $8C9E  A5 0B 7D                   BYTE_LOADL_abs         $7D0B
  $8CA1  8C FF 00                   LOADR_imm2             $00FF
  $8CA4  C0                         CMPEQ
  $8CA5  D8 B4 8C                   JUMPF_abs              $8CB4
  $8CA8  65                         PUSH_qimm   ; inline operand = 5
  $8CA9  60                         PUSH_qimm   ; inline operand = 0
  $8CAA  E9 E2 8B 04                CALL_abs_imm1          $8BE2 (set_battle_result) {bytecode}, $04
  $8CAE  D6 B4 8C                   JUMP_abs               $8CB4
 >$8CB1  3A                         PUSH_quick   ; inline operand = 10
  $8CB2  0B                         LOADL_quick   ; inline operand = 11
  $8CB3  B1                         POPSTORE
 >$8CB4  3C                         PUSH_quick   ; inline operand = 12
 >$8CB5  40                         LOADL_qimm   ; inline operand = 0
  $8CB6  B1                         POPSTORE
 >$8CB7  CF                         RETURN

; ============================================================
; sub $8CB8   (frame_off=-2, body @ $8CBD)
; ============================================================
  $8CBD  A0 0F 00                   BYTE_LOADL_far         $000F
  $8CC0  D8 D4 8C                   JUMPF_abs              $8CD4
  $8CC3  0C                         LOADL_quick   ; inline operand = 12
  $8CC4  8F 10                      BYTE_ADD_imm1          +16
  $8CC6  B3                         PUSHL
  $8CC7  89 64                      BYTE_LOADL_imm1        +100
  $8CC9  D4                         BYTE_POPSTORE
  $8CCA  0C                         LOADL_quick   ; inline operand = 12
  $8CCB  7C                         ADD_qimm   ; inline operand = 12
  $8CCC  B3                         PUSHL
  $8CCD  40                         LOADL_qimm   ; inline operand = 0
  $8CCE  B1                         POPSTORE
  $8CCF  0C                         LOADL_quick   ; inline operand = 12
  $8CD0  7E                         ADD_qimm   ; inline operand = 14
  $8CD1  B3                         PUSHL
  $8CD2  40                         LOADL_qimm   ; inline operand = 0
  $8CD3  B1                         POPSTORE
 >$8CD4  3C                         PUSH_quick   ; inline operand = 12
  $8CD5  8E 2B A8                   PUSH_imm2              $A82B
  $8CD8  8E F4 00                   PUSH_imm2              $00F4
  $8CDB  62                         PUSH_qimm   ; inline operand = 2
  $8CDC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8CE0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8CE3  3D                         PUSH_quick   ; inline operand = 13
  $8CE4  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $8CE8  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8CEB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8CEE  B3                         PUSHL
  $8CEF  3C                         PUSH_quick   ; inline operand = 12
  $8CF0  E9 F4 8B 04                CALL_abs_imm1          $8BF4 (remove_unit_from_battle) {bytecode}, $04
  $8CF4  A0 11 00                   BYTE_LOADL_far         $0011
  $8CF7  D8 10 8D                   JUMPF_abs              $8D10
  $8CFA  3C                         PUSH_quick   ; inline operand = 12
  $8CFB  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8CFF  D8 2D 8D                   JUMPF_abs              $8D2D
  $8D02  8E 80 00                   PUSH_imm2              $0080
  $8D05  3C                         PUSH_quick   ; inline operand = 12
  $8D06  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8D0A  77                         ADD_qimm   ; inline operand = 7
  $8D0B  B4                         POPR
  $8D0C  B3                         PUSHL
  $8D0D  D3                         BYTE_DEREF
  $8D0E  DB                         OR
  $8D0F  D4                         BYTE_POPSTORE
 >$8D10  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8D13  B3                         PUSHL
  $8D14  3C                         PUSH_quick   ; inline operand = 12
  $8D15  8E A5 B4                   PUSH_imm2              $B4A5
  $8D18  8E EE 00                   PUSH_imm2              $00EE
  $8D1B  62                         PUSH_qimm   ; inline operand = 2
  $8D1C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8D20  3C                         PUSH_quick   ; inline operand = 12
  $8D21  8E 4A B5                   PUSH_imm2              $B54A
  $8D24  8E EE 00                   PUSH_imm2              $00EE
  $8D27  62                         PUSH_qimm   ; inline operand = 2
  $8D28  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8D2C  CF                         RETURN
 >$8D2D  3C                         PUSH_quick   ; inline operand = 12
  $8D2E  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8D32  74                         ADD_qimm   ; inline operand = 4
  $8D33  B0                         DEREF
  $8D34  1C                         LOADR_quick   ; inline operand = 12
  $8D35  C0                         CMPEQ
  $8D36  D8 42 8D                   JUMPF_abs              $8D42
  $8D39  3C                         PUSH_quick   ; inline operand = 12
  $8D3A  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8D3E  74                         ADD_qimm   ; inline operand = 4
  $8D3F  B3                         PUSHL
  $8D40  40                         LOADL_qimm   ; inline operand = 0
  $8D41  B1                         POPSTORE
 >$8D42  3C                         PUSH_quick   ; inline operand = 12
  $8D43  8E AB AA                   PUSH_imm2              $AAAB
  $8D46  8E E0 00                   PUSH_imm2              $00E0
  $8D49  62                         PUSH_qimm   ; inline operand = 2
  $8D4A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8D4E  3C                         PUSH_quick   ; inline operand = 12
  $8D4F  8E 4A B5                   PUSH_imm2              $B54A
  $8D52  8E EE 00                   PUSH_imm2              $00EE
  $8D55  62                         PUSH_qimm   ; inline operand = 2
  $8D56  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8D5A  CF                         RETURN

; ============================================================
; sub $8D5B   (frame_off=-1, body @ $8D60)
; ============================================================
  $8D60  3D                         PUSH_quick   ; inline operand = 13
  $8D61  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {bytecode}, $02
  $8D65  D8 6C 8D                   JUMPF_abs              $8D6C
  $8D68  40                         LOADL_qimm   ; inline operand = 0
  $8D69  D6 6D 8D                   JUMP_abs               $8D6D
 >$8D6C  41                         LOADL_qimm   ; inline operand = 1
 >$8D6D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8D70  A0 0F 00                   BYTE_LOADL_far         $000F
  $8D73  B3                         PUSHL
  $8D74  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8D77  B3                         PUSHL
  $8D78  3C                         PUSH_quick   ; inline operand = 12
  $8D79  8E 4D BB                   PUSH_imm2              $BB4D
  $8D7C  8E EE 00                   PUSH_imm2              $00EE
  $8D7F  62                         PUSH_qimm   ; inline operand = 2
  $8D80  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8D84  CF                         RETURN

; ============================================================
; sub $8D85   (frame_off=+0, body @ $8D8A)
; ============================================================
  $8D8A  0C                         LOADL_quick   ; inline operand = 12
  $8D8B  77                         ADD_qimm   ; inline operand = 7
  $8D8C  B3                         PUSHL
  $8D8D  A0 0D 00                   BYTE_LOADL_far         $000D
  $8D90  D4                         BYTE_POPSTORE
  $8D91  0C                         LOADL_quick   ; inline operand = 12
  $8D92  79                         ADD_qimm   ; inline operand = 9
  $8D93  B3                         PUSHL
  $8D94  41                         LOADL_qimm   ; inline operand = 1
  $8D95  D4                         BYTE_POPSTORE
  $8D96  0C                         LOADL_quick   ; inline operand = 12
  $8D97  78                         ADD_qimm   ; inline operand = 8
  $8D98  B3                         PUSHL
  $8D99  A0 0F 00                   BYTE_LOADL_far         $000F
  $8D9C  D4                         BYTE_POPSTORE
  $8D9D  3C                         PUSH_quick   ; inline operand = 12
  $8D9E  8E E2 A6                   PUSH_imm2              $A6E2
  $8DA1  8E E0 00                   PUSH_imm2              $00E0
  $8DA4  62                         PUSH_qimm   ; inline operand = 2
  $8DA5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8DA9  CF                         RETURN

; ============================================================
; sub $8DAA   (frame_off=-4, body @ $8DAF)
; ============================================================
  $8DAF  A0 0D 00                   BYTE_LOADL_far         $000D
  $8DB2  53                         LOADR_qimm   ; inline operand = 3
  $8DB3  DA                         AND
  $8DB4  D8 BD 8D                   JUMPF_abs              $8DBD
  $8DB7  8A 07 7C                   LOADL_imm2             $7C07 (conquest_target_prov)
  $8DBA  D6 C0 8D                   JUMP_abs               $8DC0
 >$8DBD  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
 >$8DC0  2B                         STORE_quick   ; inline operand = 11
  $8DC1  0B                         LOADL_quick   ; inline operand = 11
  $8DC2  74                         ADD_qimm   ; inline operand = 4
  $8DC3  B0                         DEREF
  $8DC4  B3                         PUSHL
  $8DC5  8E 89 BA                   PUSH_imm2              $BA89
  $8DC8  8E E0 00                   PUSH_imm2              $00E0
  $8DCB  62                         PUSH_qimm   ; inline operand = 2
  $8DCC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8DD0  2A                         STORE_quick   ; inline operand = 10
  $8DD1  3A                         PUSH_quick   ; inline operand = 10
  $8DD2  0C                         LOADL_quick   ; inline operand = 12
  $8DD3  B1                         POPSTORE
  $8DD4  3C                         PUSH_quick   ; inline operand = 12
  $8DD5  40                         LOADL_qimm   ; inline operand = 0
  $8DD6  B1                         POPSTORE
  $8DD7  0C                         LOADL_quick   ; inline operand = 12
  $8DD8  77                         ADD_qimm   ; inline operand = 7
  $8DD9  B3                         PUSHL
  $8DDA  0B                         LOADL_quick   ; inline operand = 11
  $8DDB  B0                         DEREF
  $8DDC  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8DDF  BC                         SUB
  $8DE0  8B 22                      BYTE_LOADR_imm1        +34
  $8DE2  B8                         UDIV
  $8DE3  D4                         BYTE_POPSTORE
  $8DE4  CF                         RETURN

; ============================================================
; sub $8DE5   (frame_off=-3, body @ $8DEA)
; ============================================================
  $8DEA  3C                         PUSH_quick   ; inline operand = 12
  $8DEB  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8DEF  74                         ADD_qimm   ; inline operand = 4
  $8DF0  B0                         DEREF
  $8DF1  1C                         LOADR_quick   ; inline operand = 12
  $8DF2  C0                         CMPEQ
  $8DF3  D8 FF 8D                   JUMPF_abs              $8DFF
  $8DF6  3C                         PUSH_quick   ; inline operand = 12
  $8DF7  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8DFB  74                         ADD_qimm   ; inline operand = 4
  $8DFC  B3                         PUSHL
  $8DFD  40                         LOADL_qimm   ; inline operand = 0
  $8DFE  B1                         POPSTORE
 >$8DFF  0C                         LOADL_quick   ; inline operand = 12
  $8E00  8F 12                      BYTE_ADD_imm1          +18
  $8E02  D3                         BYTE_DEREF
  $8E03  54                         LOADR_qimm   ; inline operand = 4
  $8E04  BE                         URSHIFT
  $8E05  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8E08  0C                         LOADL_quick   ; inline operand = 12
  $8E09  8F 12                      BYTE_ADD_imm1          +18
  $8E0B  D3                         BYTE_DEREF
  $8E0C  5F                         LOADR_qimm   ; inline operand = 15
  $8E0D  DA                         AND
  $8E0E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8E11  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E14  B3                         PUSHL
  $8E15  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8E18  5D                         LOADR_qimm   ; inline operand = 13
  $8E19  B5                         MULT
  $8E1A  B4                         POPR
  $8E1B  BB                         ADD
  $8E1C  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8E1F  BB                         ADD
  $8E20  D3                         BYTE_DEREF
  $8E21  5F                         LOADR_qimm   ; inline operand = 15
  $8E22  DA                         AND
  $8E23  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8E26  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8E29  B3                         PUSHL
  $8E2A  3C                         PUSH_quick   ; inline operand = 12
  $8E2B  E9 F4 8B 04                CALL_abs_imm1          $8BF4 (remove_unit_from_battle) {bytecode}, $04
  $8E2F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8E32  B3                         PUSHL
  $8E33  3C                         PUSH_quick   ; inline operand = 12
  $8E34  E9 AA 8D 04                CALL_abs_imm1          $8DAA (append_unit_to_pool) {bytecode}, $04
  $8E38  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8E3B  53                         LOADR_qimm   ; inline operand = 3
  $8E3C  DA                         AND
  $8E3D  D8 44 8E                   JUMPF_abs              $8E44
  $8E40  44                         LOADL_qimm   ; inline operand = 4
  $8E41  D6 45 8E                   JUMP_abs               $8E45
 >$8E44  41                         LOADL_qimm   ; inline operand = 1
 >$8E45  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8E48  8E F0 00                   PUSH_imm2              $00F0
  $8E4B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E4E  B3                         PUSHL
  $8E4F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8E52  5D                         LOADR_qimm   ; inline operand = 13
  $8E53  B5                         MULT
  $8E54  B4                         POPR
  $8E55  BB                         ADD
  $8E56  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8E59  BB                         ADD
  $8E5A  B4                         POPR
  $8E5B  B3                         PUSHL
  $8E5C  D3                         BYTE_DEREF
  $8E5D  DA                         AND
  $8E5E  D4                         BYTE_POPSTORE
  $8E5F  A3 FD FF                   BYTE_PUSH_far          $FFFD
  $8E62  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E65  B3                         PUSHL
  $8E66  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8E69  5D                         LOADR_qimm   ; inline operand = 13
  $8E6A  B5                         MULT
  $8E6B  B4                         POPR
  $8E6C  BB                         ADD
  $8E6D  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8E70  BB                         ADD
  $8E71  B4                         POPR
  $8E72  B3                         PUSHL
  $8E73  D3                         BYTE_DEREF
  $8E74  DB                         OR
  $8E75  D4                         BYTE_POPSTORE
  $8E76  63                         PUSH_qimm   ; inline operand = 3
  $8E77  60                         PUSH_qimm   ; inline operand = 0
  $8E78  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8E7C  61                         PUSH_qimm   ; inline operand = 1
  $8E7D  3C                         PUSH_quick   ; inline operand = 12
  $8E7E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8E82  B3                         PUSHL
  $8E83  8E 04 9B                   PUSH_imm2              $9B04
  $8E86  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8E8A  8E 08 9B                   PUSH_imm2              $9B08 (msg_switched_sides_w)
  $8E8D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8E91  8E FD AB                   PUSH_imm2              $ABFD
  $8E94  8E E0 00                   PUSH_imm2              $00E0
  $8E97  62                         PUSH_qimm   ; inline operand = 2
  $8E98  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8E9C  3C                         PUSH_quick   ; inline operand = 12
  $8E9D  8E B2 AD                   PUSH_imm2              $ADB2
  $8EA0  8E EE 00                   PUSH_imm2              $00EE
  $8EA3  62                         PUSH_qimm   ; inline operand = 2
  $8EA4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8EA8  AC BE 8A                   CALL_abs               $8ABE (battle_wait_blink) {bytecode}
  $8EAB  CF                         RETURN

; ============================================================
; sub $8EAC   (frame_off=-7, body @ $8EB1)
; ============================================================
  $8EB1  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $8EB4  85 F9                      STORE_near             $F9
  $8EB6  8E 2A B3                   PUSH_imm2              $B32A
  $8EB9  8E F0 00                   PUSH_imm2              $00F0
  $8EBC  62                         PUSH_qimm   ; inline operand = 2
  $8EBD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8EC1  40                         LOADL_qimm   ; inline operand = 0
  $8EC2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8EC5  40                         LOADL_qimm   ; inline operand = 0
  $8EC6  D6 31 8F                   JUMP_abs               $8F31
 >$8EC9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8ECC  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $8ECF  BB                         ADD
  $8ED0  D3                         BYTE_DEREF
  $8ED1  B3                         PUSHL
  $8ED2  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $8ED5  8E CD A8                   PUSH_imm2              $A8CD
  $8ED8  8E E0 00                   PUSH_imm2              $00E0
  $8EDB  62                         PUSH_qimm   ; inline operand = 2
  $8EDC  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8EE0  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8EE3  8C FF 00                   LOADR_imm2             $00FF
  $8EE6  C1                         CMPNE
  $8EE7  D8 2D 8F                   JUMPF_abs              $8F2D
  $8EEA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8EED  8B 19                      BYTE_LOADR_imm1        +25
  $8EEF  B5                         MULT
  $8EF0  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8EF3  BB                         ADD
  $8EF4  85 FB                      STORE_near             $FB
  $8EF6  87 FB                      PUSH_near              $FB
  $8EF8  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8EFC  D7 03 8F                   JUMPT_abs              $8F03
  $8EFF  41                         LOADL_qimm   ; inline operand = 1
  $8F00  D6 04 8F                   JUMP_abs               $8F04
 >$8F03  40                         LOADL_qimm   ; inline operand = 0
 >$8F04  D7 1B 8F                   JUMPT_abs              $8F1B
  $8F07  81 FB                      LOADL_near             $FB
  $8F09  72                         ADD_qimm   ; inline operand = 2
  $8F0A  B0                         DEREF
  $8F0B  B3                         PUSHL
  $8F0C  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8F10  B3                         PUSHL
  $8F11  3C                         PUSH_quick   ; inline operand = 12
  $8F12  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8F16  B4                         POPR
  $8F17  C0                         CMPEQ
  $8F18  D8 2D 8F                   JUMPF_abs              $8F2D
 >$8F1B  81 F9                      LOADL_near             $F9
  $8F1D  72                         ADD_qimm   ; inline operand = 2
  $8F1E  85 F9                      STORE_near             $F9
  $8F20  8F FE                      BYTE_ADD_imm1          -2
  $8F22  B3                         PUSHL
  $8F23  81 FB                      LOADL_near             $FB
  $8F25  B1                         POPSTORE
  $8F26  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F29  D0                         INC
  $8F2A  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8F2D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F30  D0                         INC
 >$8F31  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8F34  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8F37  56                         LOADR_qimm   ; inline operand = 6
  $8F38  C6                         UCMPLT
  $8F39  D7 C9 8E                   JUMPT_abs              $8EC9
  $8F3C  87 F9                      PUSH_near              $F9
  $8F3E  40                         LOADL_qimm   ; inline operand = 0
  $8F3F  B1                         POPSTORE
  $8F40  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F43  A9 5F 7F                   BYTE_STORE_abs         $7F5F
  $8F46  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F49  50                         LOADR_qimm   ; inline operand = 0
  $8F4A  C0                         CMPEQ
  $8F4B  CF                         RETURN

; ============================================================
; sub $8F4C   (frame_off=+0, body @ $8F51)
; ============================================================
  $8F51  62                         PUSH_qimm   ; inline operand = 2
  $8F52  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $8F55  D1                         DEC
  $8F56  D2                         LSHIFT1
  $8F57  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $8F5A  BB                         ADD
  $8F5B  D3                         BYTE_DEREF
  $8F5C  75                         ADD_qimm   ; inline operand = 5
  $8F5D  B3                         PUSHL
  $8F5E  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $8F61  D1                         DEC
  $8F62  D2                         LSHIFT1
  $8F63  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $8F66  BB                         ADD
  $8F67  D3                         BYTE_DEREF
  $8F68  73                         ADD_qimm   ; inline operand = 3
  $8F69  B3                         PUSHL
  $8F6A  8E 6F AB                   PUSH_imm2              $AB6F
  $8F6D  8E E0 00                   PUSH_imm2              $00E0
  $8F70  62                         PUSH_qimm   ; inline operand = 2
  $8F71  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8F75  3C                         PUSH_quick   ; inline operand = 12
  $8F76  8E 19 9B                   PUSH_imm2              $9B19
  $8F79  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8F7D  8E FD AB                   PUSH_imm2              $ABFD
  $8F80  8E E0 00                   PUSH_imm2              $00E0
  $8F83  62                         PUSH_qimm   ; inline operand = 2
  $8F84  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8F88  CF                         RETURN

; ============================================================
; sub $8F89   (frame_off=-2, body @ $8F8E)
; ============================================================
  $8F8E  0C                         LOADL_quick   ; inline operand = 12
  $8F8F  72                         ADD_qimm   ; inline operand = 2
  $8F90  D6 A6 8F                   JUMP_abs               $8FA6
 >$8F93  0B                         LOADL_quick   ; inline operand = 11
  $8F94  73                         ADD_qimm   ; inline operand = 3
  $8F95  D3                         BYTE_DEREF
  $8F96  5F                         LOADR_qimm   ; inline operand = 15
  $8F97  DA                         AND
  $8F98  D8 9F 8F                   JUMPF_abs              $8F9F
  $8F9B  40                         LOADL_qimm   ; inline operand = 0
  $8F9C  D6 A0 8F                   JUMP_abs               $8FA0
 >$8F9F  41                         LOADL_qimm   ; inline operand = 1
 >$8FA0  D8 A5 8F                   JUMPF_abs              $8FA5
  $8FA3  41                         LOADL_qimm   ; inline operand = 1
  $8FA4  CF                         RETURN
 >$8FA5  0B                         LOADL_quick   ; inline operand = 11
 >$8FA6  B0                         DEREF
  $8FA7  2B                         STORE_quick   ; inline operand = 11
  $8FA8  0B                         LOADL_quick   ; inline operand = 11
  $8FA9  D7 93 8F                   JUMPT_abs              $8F93
  $8FAC  40                         LOADL_qimm   ; inline operand = 0
  $8FAD  CF                         RETURN

; ============================================================
; sub $8FAE   (frame_off=-4, body @ $8FB3)
; ============================================================
  $8FB3  40                         LOADL_qimm   ; inline operand = 0
  $8FB4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8FB7  40                         LOADL_qimm   ; inline operand = 0
  $8FB8  D6 11 90                   JUMP_abs               $9011
 >$8FBB  A0 0F 00                   BYTE_LOADL_far         $000F
  $8FBE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8FC1  A0 11 00                   BYTE_LOADL_far         $0011
  $8FC4  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8FC7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8FCA  B3                         PUSHL
  $8FCB  DE FC FF                   LEAL_far               $FFFC
  $8FCE  B3                         PUSHL
  $8FCF  DE FD FF                   LEAL_far               $FFFD
  $8FD2  B3                         PUSHL
  $8FD3  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $8FD7  D8 0D 90                   JUMPF_abs              $900D
  $8FDA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8FDD  B3                         PUSHL
  $8FDE  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8FE1  5D                         LOADR_qimm   ; inline operand = 13
  $8FE2  B5                         MULT
  $8FE3  B4                         POPR
  $8FE4  BB                         ADD
  $8FE5  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $8FE8  BB                         ADD
  $8FE9  D3                         BYTE_DEREF
  $8FEA  5F                         LOADR_qimm   ; inline operand = 15
  $8FEB  DA                         AND
  $8FEC  D8 0D 90                   JUMPF_abs              $900D
  $8FEF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8FF2  B3                         PUSHL
  $8FF3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8FF6  B3                         PUSHL
  $8FF7  A0 0D 00                   BYTE_LOADL_far         $000D
  $8FFA  B3                         PUSHL
  $8FFB  A0 0B 00                   BYTE_LOADL_far         $000B
  $8FFE  B3                         PUSHL
  $8FFF  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $9003  D7 0D 90                   JUMPT_abs              $900D
  $9006  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9009  D0                         INC
  $900A  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$900D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9010  D0                         INC
 >$9011  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9014  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9017  56                         LOADR_qimm   ; inline operand = 6
  $9018  C6                         UCMPLT
  $9019  D7 BB 8F                   JUMPT_abs              $8FBB
  $901C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $901F  CF                         RETURN

; ============================================================
; sub $9020   (frame_off=+0, body @ $9025)
; ============================================================
  $9025  3D                         PUSH_quick   ; inline operand = 13
  $9026  0C                         LOADL_quick   ; inline operand = 12
  $9027  7E                         ADD_qimm   ; inline operand = 14
  $9028  B0                         DEREF
  $9029  B3                         PUSHL
  $902A  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $902E  B3                         PUSHL
  $902F  0C                         LOADL_quick   ; inline operand = 12
  $9030  7E                         ADD_qimm   ; inline operand = 14
  $9031  B4                         POPR
  $9032  B3                         PUSHL
  $9033  B0                         DEREF
  $9034  BC                         SUB
  $9035  B1                         POPSTORE
  $9036  CF                         RETURN

; ============================================================
; sub $9037   (frame_off=-2, body @ $903C)
; ============================================================
  $903C  3D                         PUSH_quick   ; inline operand = 13
  $903D  0C                         LOADL_quick   ; inline operand = 12
  $903E  7C                         ADD_qimm   ; inline operand = 12
  $903F  B0                         DEREF
  $9040  B3                         PUSHL
  $9041  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $9045  2B                         STORE_quick   ; inline operand = 11
  $9046  3C                         PUSH_quick   ; inline operand = 12
  $9047  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $904B  B3                         PUSHL
  $904C  0C                         LOADL_quick   ; inline operand = 12
  $904D  7C                         ADD_qimm   ; inline operand = 12
  $904E  B0                         DEREF
  $904F  B3                         PUSHL
  $9050  3B                         PUSH_quick   ; inline operand = 11
  $9051  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $9055  B3                         PUSHL
  $9056  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $905A  B3                         PUSHL
  $905B  3C                         PUSH_quick   ; inline operand = 12
  $905C  E9 20 90 04                CALL_abs_imm1          $9020 (reduce_unit_troops) {bytecode}, $04
  $9060  CF                         RETURN

; ============================================================
; sub $9061   (frame_off=+0, body @ $9066)
; ============================================================
  $9066  CF                         RETURN

; ============================================================
; sub $9067   (frame_off=-1, body @ $906C)
; ============================================================
  $906C  A0 0B 00                   BYTE_LOADL_far         $000B
  $906F  8C 1E 9B                   LOADR_imm2             $9B1E
  $9072  BB                         ADD
  $9073  D3                         BYTE_DEREF
  $9074  B3                         PUSHL
  $9075  A0 0B 00                   BYTE_LOADL_far         $000B
  $9078  54                         LOADR_qimm   ; inline operand = 4
  $9079  C0                         CMPEQ
  $907A  D8 81 90                   JUMPF_abs              $9081
  $907D  40                         LOADL_qimm   ; inline operand = 0
  $907E  D6 86 90                   JUMP_abs               $9086
 >$9081  6A                         PUSH_qimm   ; inline operand = 10
  $9082  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
 >$9086  B4                         POPR
  $9087  BB                         ADD
  $9088  A2 FF FF                   BYTE_STORE_far         $FFFF
  $908B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $908E  CF                         RETURN

; ============================================================
; sub $908F   (frame_off=-7, body @ $9094)
; ============================================================
  $9094  A0 0F 00                   BYTE_LOADL_far         $000F
  $9097  B3                         PUSHL
  $9098  A0 0D 00                   BYTE_LOADL_far         $000D
  $909B  B3                         PUSHL
  $909C  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $90A0  2A                         STORE_quick   ; inline operand = 10
  $90A1  0A                         LOADL_quick   ; inline operand = 10
  $90A2  D8 AB 90                   JUMPF_abs              $90AB
  $90A5  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $90A8  D7 C1 90                   JUMPT_abs              $90C1
 >$90AB  A0 0D 00                   BYTE_LOADL_far         $000D
  $90AE  B3                         PUSHL
  $90AF  A0 0F 00                   BYTE_LOADL_far         $000F
  $90B2  5D                         LOADR_qimm   ; inline operand = 13
  $90B3  B5                         MULT
  $90B4  B4                         POPR
  $90B5  BB                         ADD
  $90B6  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $90B9  BB                         ADD
  $90BA  D3                         BYTE_DEREF
  $90BB  B3                         PUSHL
  $90BC  E9 67 90 02                CALL_abs_imm1          $9067 (terrain_attack_base) {bytecode}, $02
  $90C0  CF                         RETURN
 >$90C1  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $90C4  74                         ADD_qimm   ; inline operand = 4
  $90C5  D3                         BYTE_DEREF
  $90C6  A2 FA FF                   BYTE_STORE_far         $FFFA
  $90C9  0A                         LOADL_quick   ; inline operand = 10
  $90CA  74                         ADD_qimm   ; inline operand = 4
  $90CB  D3                         BYTE_DEREF
  $90CC  A2 FB FF                   BYTE_STORE_far         $FFFB
  $90CF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $90D2  B3                         PUSHL
  $90D3  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $90D6  B4                         POPR
  $90D7  C6                         UCMPLT
  $90D8  D8 DF 90                   JUMPF_abs              $90DF
  $90DB  40                         LOADL_qimm   ; inline operand = 0
  $90DC  D6 E8 90                   JUMP_abs               $90E8
 >$90DF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $90E2  B3                         PUSHL
  $90E3  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $90E6  B4                         POPR
  $90E7  BC                         SUB
 >$90E8  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $90EB  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $90EE  B3                         PUSHL
  $90EF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $90F3  51                         LOADR_qimm   ; inline operand = 1
  $90F4  BE                         URSHIFT
  $90F5  B3                         PUSHL
  $90F6  A0 0B 00                   BYTE_LOADL_far         $000B
  $90F9  B3                         PUSHL
  $90FA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $90FD  B3                         PUSHL
  $90FE  89 65                      BYTE_LOADL_imm1        +101
  $9100  B4                         POPR
  $9101  BC                         SUB
  $9102  B4                         POPR
  $9103  B5                         MULT
  $9104  8B 64                      BYTE_LOADR_imm1        +100
  $9106  B8                         UDIV
  $9107  B4                         POPR
  $9108  BB                         ADD
  $9109  2B                         STORE_quick   ; inline operand = 11
  $910A  A0 0B 00                   BYTE_LOADL_far         $000B
  $910D  D7 16 91                   JUMPT_abs              $9116
  $9110  A0 0B 00                   BYTE_LOADL_far         $000B
  $9113  D6 1D 91                   JUMP_abs               $911D
 >$9116  8D 64                      BYTE_PUSH_imm1         +100
  $9118  3B                         PUSH_quick   ; inline operand = 11
  $9119  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
 >$911D  CF                         RETURN

; ============================================================
; sub $911E   (frame_off=-8, body @ $9123)
; ============================================================
  $9123  40                         LOADL_qimm   ; inline operand = 0
  $9124  2B                         STORE_quick   ; inline operand = 11
  $9125  0C                         LOADL_quick   ; inline operand = 12
  $9126  D8 53 91                   JUMPF_abs              $9153
  $9129  0C                         LOADL_quick   ; inline operand = 12
  $912A  8F 10                      BYTE_ADD_imm1          +16
  $912C  D3                         BYTE_DEREF
  $912D  2A                         STORE_quick   ; inline operand = 10
  $912E  3C                         PUSH_quick   ; inline operand = 12
  $912F  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $9133  29                         STORE_quick   ; inline operand = 9
  $9134  0C                         LOADL_quick   ; inline operand = 12
  $9135  75                         ADD_qimm   ; inline operand = 5
  $9136  D3                         BYTE_DEREF
  $9137  28                         STORE_quick   ; inline operand = 8
  $9138  61                         PUSH_qimm   ; inline operand = 1
  $9139  3C                         PUSH_quick   ; inline operand = 12
  $913A  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $913E  8C A3 00                   LOADR_imm2             $00A3
  $9141  C0                         CMPEQ
  $9142  D8 4B 91                   JUMPF_abs              $914B
  $9145  89 14                      BYTE_LOADL_imm1        +20
  $9147  CD                         SWAP
  $9148  08                         LOADL_quick   ; inline operand = 8
  $9149  BB                         ADD
  $914A  28                         STORE_quick   ; inline operand = 8
 >$914B  08                         LOADL_quick   ; inline operand = 8
  $914C  53                         LOADR_qimm   ; inline operand = 3
  $914D  B5                         MULT
  $914E  1A                         LOADR_quick   ; inline operand = 10
  $914F  BB                         ADD
  $9150  19                         LOADR_quick   ; inline operand = 9
  $9151  BB                         ADD
  $9152  2B                         STORE_quick   ; inline operand = 11
 >$9153  0B                         LOADL_quick   ; inline operand = 11
  $9154  CF                         RETURN

; ============================================================
; sub $9155   (frame_off=-5, body @ $915A)
; ============================================================
  $915A  81 13                      LOADL_near             $13
  $915C  7C                         ADD_qimm   ; inline operand = 12
  $915D  B0                         DEREF
  $915E  2A                         STORE_quick   ; inline operand = 10
  $915F  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $9162  D8 94 91                   JUMPF_abs              $9194
  $9165  A4 2A 7D                   LOADL_abs              $7D2A (battle_target_unit)
  $9168  8F 12                      BYTE_ADD_imm1          +18
  $916A  D3                         BYTE_DEREF
  $916B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $916E  81 13                      LOADL_near             $13
  $9170  A6 2A 7D                   LOADR_abs              $7D2A (battle_target_unit)
  $9173  C0                         CMPEQ
  $9174  D8 94 91                   JUMPF_abs              $9194
  $9177  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $917A  54                         LOADR_qimm   ; inline operand = 4
  $917B  BE                         URSHIFT
  $917C  B3                         PUSHL
  $917D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $9180  5F                         LOADR_qimm   ; inline operand = 15
  $9181  DA                         AND
  $9182  5D                         LOADR_qimm   ; inline operand = 13
  $9183  B5                         MULT
  $9184  B4                         POPR
  $9185  BB                         ADD
  $9186  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $9189  BB                         ADD
  $918A  D3                         BYTE_DEREF
  $918B  56                         LOADR_qimm   ; inline operand = 6
  $918C  C0                         CMPEQ
  $918D  D8 94 91                   JUMPF_abs              $9194
  $9190  47                         LOADL_qimm   ; inline operand = 7
  $9191  A2 0F 00                   BYTE_STORE_far         $000F
 >$9194  A0 0F 00                   BYTE_LOADL_far         $000F
  $9197  D2                         LSHIFT1
  $9198  8C 25 9B                   LOADR_imm2             $9B25
  $919B  BB                         ADD
  $919C  B0                         DEREF
  $919D  B3                         PUSHL
  $919E  8E 2C 01                   PUSH_imm2              $012C
  $91A1  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $91A5  B3                         PUSHL
  $91A6  3A                         PUSH_quick   ; inline operand = 10
  $91A7  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $91AB  B3                         PUSHL
  $91AC  0C                         LOADL_quick   ; inline operand = 12
  $91AD  1D                         LOADR_quick   ; inline operand = 13
  $91AE  BC                         SUB
  $91AF  B4                         POPR
  $91B0  BC                         SUB
  $91B1  5A                         LOADR_qimm   ; inline operand = 10
  $91B2  B5                         MULT
  $91B3  B4                         POPR
  $91B4  B6                         SDIV
  $91B5  1F                         LOADR_quick   ; inline operand = 15
  $91B6  B6                         SDIV
  $91B7  2B                         STORE_quick   ; inline operand = 11
  $91B8  0B                         LOADL_quick   ; inline operand = 11
  $91B9  50                         LOADR_qimm   ; inline operand = 0
  $91BA  C5                         SCMPGE
  $91BB  D8 C9 91                   JUMPF_abs              $91C9
  $91BE  8D 1E                      BYTE_PUSH_imm1         +30
  $91C0  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $91C4  D0                         INC
  $91C5  CB                         MINUS
  $91C6  D6 CA 91                   JUMP_abs               $91CA
 >$91C9  0B                         LOADL_quick   ; inline operand = 11
 >$91CA  CF                         RETURN

; ============================================================
; sub $91CB   (frame_off=+0, body @ $91D0)
; ============================================================
  $91D0  8E F0 00                   PUSH_imm2              $00F0
  $91D3  A0 0F 00                   BYTE_LOADL_far         $000F
  $91D6  B3                         PUSHL
  $91D7  A0 11 00                   BYTE_LOADL_far         $0011
  $91DA  5D                         LOADR_qimm   ; inline operand = 13
  $91DB  B5                         MULT
  $91DC  B4                         POPR
  $91DD  BB                         ADD
  $91DE  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $91E1  BB                         ADD
  $91E2  B4                         POPR
  $91E3  B3                         PUSHL
  $91E4  D3                         BYTE_DEREF
  $91E5  DA                         AND
  $91E6  D4                         BYTE_POPSTORE
  $91E7  A0 0B 00                   BYTE_LOADL_far         $000B
  $91EA  B3                         PUSHL
  $91EB  A0 0D 00                   BYTE_LOADL_far         $000D
  $91EE  5D                         LOADR_qimm   ; inline operand = 13
  $91EF  B5                         MULT
  $91F0  B4                         POPR
  $91F1  BB                         ADD
  $91F2  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $91F5  BB                         ADD
  $91F6  D3                         BYTE_DEREF
  $91F7  5F                         LOADR_qimm   ; inline operand = 15
  $91F8  DA                         AND
  $91F9  B3                         PUSHL
  $91FA  A0 0F 00                   BYTE_LOADL_far         $000F
  $91FD  B3                         PUSHL
  $91FE  A0 11 00                   BYTE_LOADL_far         $0011
  $9201  5D                         LOADR_qimm   ; inline operand = 13
  $9202  B5                         MULT
  $9203  B4                         POPR
  $9204  BB                         ADD
  $9205  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $9208  BB                         ADD
  $9209  B4                         POPR
  $920A  B3                         PUSHL
  $920B  D3                         BYTE_DEREF
  $920C  DB                         OR
  $920D  D4                         BYTE_POPSTORE
  $920E  8D 20                      BYTE_PUSH_imm1         +32
  $9210  A0 0B 00                   BYTE_LOADL_far         $000B
  $9213  B3                         PUSHL
  $9214  A0 0D 00                   BYTE_LOADL_far         $000D
  $9217  5D                         LOADR_qimm   ; inline operand = 13
  $9218  B5                         MULT
  $9219  B4                         POPR
  $921A  BB                         ADD
  $921B  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $921E  BB                         ADD
  $921F  B4                         POPR
  $9220  B3                         PUSHL
  $9221  D3                         BYTE_DEREF
  $9222  DA                         AND
  $9223  D4                         BYTE_POPSTORE
  $9224  CF                         RETURN

; ============================================================
; sub $9225   (frame_off=+0, body @ $922A)
; ============================================================
  $922A  0C                         LOADL_quick   ; inline operand = 12
  $922B  D8 3B 92                   JUMPF_abs              $923B
  $922E  3C                         PUSH_quick   ; inline operand = 12
  $922F  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9233  B3                         PUSHL
  $9234  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $9238  D7 3F 92                   JUMPT_abs              $923F
 >$923B  40                         LOADL_qimm   ; inline operand = 0
  $923C  D6 40 92                   JUMP_abs               $9240
 >$923F  41                         LOADL_qimm   ; inline operand = 1
 >$9240  CF                         RETURN

; ============================================================
; sub $9241   (frame_off=+0, body @ $9246)
; ============================================================
  $9246  0C                         LOADL_quick   ; inline operand = 12
  $9247  74                         ADD_qimm   ; inline operand = 4
  $9248  B0                         DEREF
  $9249  B3                         PUSHL
  $924A  E9 25 92 02                CALL_abs_imm1          $9225 (is_unit_active) {bytecode}, $02
  $924E  CF                         RETURN

; ============================================================
; sub $924F   (frame_off=+0, body @ $9254)
; ============================================================
  $9254  A0 0F 00                   BYTE_LOADL_far         $000F
  $9257  B3                         PUSHL
  $9258  A0 11 00                   BYTE_LOADL_far         $0011
  $925B  5D                         LOADR_qimm   ; inline operand = 13
  $925C  B5                         MULT
  $925D  B4                         POPR
  $925E  BB                         ADD
  $925F  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $9262  BB                         ADD
  $9263  D3                         BYTE_DEREF
  $9264  51                         LOADR_qimm   ; inline operand = 1
  $9265  C0                         CMPEQ
  $9266  D8 95 92                   JUMPF_abs              $9295
  $9269  A0 0F 00                   BYTE_LOADL_far         $000F
  $926C  B3                         PUSHL
  $926D  A0 11 00                   BYTE_LOADL_far         $0011
  $9270  5D                         LOADR_qimm   ; inline operand = 13
  $9271  B5                         MULT
  $9272  B4                         POPR
  $9273  BB                         ADD
  $9274  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $9277  BB                         ADD
  $9278  D3                         BYTE_DEREF
  $9279  5F                         LOADR_qimm   ; inline operand = 15
  $927A  DA                         AND
  $927B  D8 95 92                   JUMPF_abs              $9295
  $927E  A0 11 00                   BYTE_LOADL_far         $0011
  $9281  B3                         PUSHL
  $9282  A0 0F 00                   BYTE_LOADL_far         $000F
  $9285  B3                         PUSHL
  $9286  A0 0D 00                   BYTE_LOADL_far         $000D
  $9289  B3                         PUSHL
  $928A  A0 0B 00                   BYTE_LOADL_far         $000B
  $928D  B3                         PUSHL
  $928E  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $9292  D8 99 92                   JUMPF_abs              $9299
 >$9295  40                         LOADL_qimm   ; inline operand = 0
  $9296  D6 9A 92                   JUMP_abs               $929A
 >$9299  41                         LOADL_qimm   ; inline operand = 1
 >$929A  CF                         RETURN

; ============================================================
; sub $929B   (frame_off=-2, body @ $92A0)
; ============================================================
  $92A0  3C                         PUSH_quick   ; inline operand = 12
  $92A1  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $92A5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $92A8  3D                         PUSH_quick   ; inline operand = 13
  $92A9  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $92AD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $92B0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $92B3  B3                         PUSHL
  $92B4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92B7  B4                         POPR
  $92B8  C0                         CMPEQ
  $92B9  D8 BE 92                   JUMPF_abs              $92BE
  $92BC  40                         LOADL_qimm   ; inline operand = 0
  $92BD  CF                         RETURN
 >$92BE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92C1  51                         LOADR_qimm   ; inline operand = 1
  $92C2  DA                         AND
  $92C3  51                         LOADR_qimm   ; inline operand = 1
  $92C4  C0                         CMPEQ
  $92C5  D8 E6 92                   JUMPF_abs              $92E6
  $92C8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $92CB  51                         LOADR_qimm   ; inline operand = 1
  $92CC  DA                         AND
  $92CD  51                         LOADR_qimm   ; inline operand = 1
  $92CE  C0                         CMPEQ
  $92CF  D8 E6 92                   JUMPF_abs              $92E6
  $92D2  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $92D5  D8 E4 92                   JUMPF_abs              $92E4
  $92D8  A5 5E 7F                   BYTE_LOADL_abs         $7F5E
  $92DB  53                         LOADR_qimm   ; inline operand = 3
  $92DC  C0                         CMPEQ
  $92DD  D7 E4 92                   JUMPT_abs              $92E4
  $92E0  40                         LOADL_qimm   ; inline operand = 0
  $92E1  D6 E5 92                   JUMP_abs               $92E5
 >$92E4  41                         LOADL_qimm   ; inline operand = 1
 >$92E5  CF                         RETURN
 >$92E6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92E9  51                         LOADR_qimm   ; inline operand = 1
  $92EA  DA                         AND
  $92EB  D7 F9 92                   JUMPT_abs              $92F9
  $92EE  3D                         PUSH_quick   ; inline operand = 13
  $92EF  3C                         PUSH_quick   ; inline operand = 12
  $92F0  E9 FB 92 04                CALL_abs_imm1          $92FB (are_units_allied) {bytecode}, $04
  $92F4  D8 F9 92                   JUMPF_abs              $92F9
  $92F7  40                         LOADL_qimm   ; inline operand = 0
  $92F8  CF                         RETURN
 >$92F9  41                         LOADL_qimm   ; inline operand = 1
  $92FA  CF                         RETURN

; ============================================================
; sub $92FB   (frame_off=-3, body @ $9300)
; ============================================================
  $9300  3C                         PUSH_quick   ; inline operand = 12
  $9301  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $9305  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9308  3D                         PUSH_quick   ; inline operand = 13
  $9309  E9 6C 99 02                CALL_abs_imm1          $996C {native}, $02
  $930D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9310  40                         LOADL_qimm   ; inline operand = 0
  $9311  D6 33 93                   JUMP_abs               $9333
 >$9314  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9317  B3                         PUSHL
  $9318  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $931B  B3                         PUSHL
  $931C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $931F  53                         LOADR_qimm   ; inline operand = 3
  $9320  B5                         MULT
  $9321  B4                         POPR
  $9322  BB                         ADD
  $9323  8C 1E 7D                   LOADR_imm2             $7D1E (coop_formation)
  $9326  BB                         ADD
  $9327  D3                         BYTE_DEREF
  $9328  B4                         POPR
  $9329  C0                         CMPEQ
  $932A  D8 2F 93                   JUMPF_abs              $932F
  $932D  41                         LOADL_qimm   ; inline operand = 1
  $932E  CF                         RETURN
 >$932F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9332  D0                         INC
 >$9333  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9336  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9339  53                         LOADR_qimm   ; inline operand = 3
  $933A  C6                         UCMPLT
  $933B  D7 14 93                   JUMPT_abs              $9314
  $933E  40                         LOADL_qimm   ; inline operand = 0
  $933F  CF                         RETURN

; ============================================================
; sub $9340   (frame_off=-2, body @ $9345)
; ============================================================
  $9345  0C                         LOADL_quick   ; inline operand = 12
  $9346  8F 12                      BYTE_ADD_imm1          +18
  $9348  D3                         BYTE_DEREF
  $9349  54                         LOADR_qimm   ; inline operand = 4
  $934A  BE                         URSHIFT
  $934B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $934E  0C                         LOADL_quick   ; inline operand = 12
  $934F  8F 12                      BYTE_ADD_imm1          +18
  $9351  D3                         BYTE_DEREF
  $9352  5F                         LOADR_qimm   ; inline operand = 15
  $9353  DA                         AND
  $9354  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9357  0C                         LOADL_quick   ; inline operand = 12
  $9358  8F 12                      BYTE_ADD_imm1          +18
  $935A  B3                         PUSHL
  $935B  A0 0F 00                   BYTE_LOADL_far         $000F
  $935E  B3                         PUSHL
  $935F  A0 0D 00                   BYTE_LOADL_far         $000D
  $9362  54                         LOADR_qimm   ; inline operand = 4
  $9363  BD                         LSHIFT
  $9364  B4                         POPR
  $9365  DB                         OR
  $9366  D4                         BYTE_POPSTORE
  $9367  A0 0F 00                   BYTE_LOADL_far         $000F
  $936A  B3                         PUSHL
  $936B  A0 0D 00                   BYTE_LOADL_far         $000D
  $936E  B3                         PUSHL
  $936F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9372  B3                         PUSHL
  $9373  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9376  B3                         PUSHL
  $9377  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {bytecode}, $08
  $937B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $937E  B3                         PUSHL
  $937F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9382  B3                         PUSHL
  $9383  8E D5 AE                   PUSH_imm2              $AED5
  $9386  8E EE 00                   PUSH_imm2              $00EE
  $9389  62                         PUSH_qimm   ; inline operand = 2
  $938A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $938E  3C                         PUSH_quick   ; inline operand = 12
  $938F  8E B2 AD                   PUSH_imm2              $ADB2
  $9392  8E EE 00                   PUSH_imm2              $00EE
  $9395  62                         PUSH_qimm   ; inline operand = 2
  $9396  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $939A  61                         PUSH_qimm   ; inline operand = 1
  $939B  E9 26 D1 02                CALL_abs_imm1          $D126 (wait_for_button) {bytecode}, $02
  $939F  CF                         RETURN

; ============================================================
; sub $93A0   (frame_off=-5, body @ $93A5)
; ============================================================
  $93A5  40                         LOADL_qimm   ; inline operand = 0
  $93A6  D6 D0 94                   JUMP_abs               $94D0
 >$93A9  A0 0B 00                   BYTE_LOADL_far         $000B
  $93AC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $93AF  A0 0D 00                   BYTE_LOADL_far         $000D
  $93B2  A2 FD FF                   BYTE_STORE_far         $FFFD
  $93B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $93B8  B3                         PUSHL
  $93B9  DE FD FF                   LEAL_far               $FFFD
  $93BC  B3                         PUSHL
  $93BD  DE FE FF                   LEAL_far               $FFFE
  $93C0  B3                         PUSHL
  $93C1  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $93C5  D8 CC 94                   JUMPF_abs              $94CC
  $93C8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $93CB  B3                         PUSHL
  $93CC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $93CF  5D                         LOADR_qimm   ; inline operand = 13
  $93D0  B5                         MULT
  $93D1  B4                         POPR
  $93D2  BB                         ADD
  $93D3  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $93D6  BB                         ADD
  $93D7  D3                         BYTE_DEREF
  $93D8  56                         LOADR_qimm   ; inline operand = 6
  $93D9  C0                         CMPEQ
  $93DA  D7 CC 94                   JUMPT_abs              $94CC
  $93DD  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $93E0  B3                         PUSHL
  $93E1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $93E4  5D                         LOADR_qimm   ; inline operand = 13
  $93E5  B5                         MULT
  $93E6  B4                         POPR
  $93E7  BB                         ADD
  $93E8  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $93EB  BB                         ADD
  $93EC  D3                         BYTE_DEREF
  $93ED  5F                         LOADR_qimm   ; inline operand = 15
  $93EE  DA                         AND
  $93EF  D8 CC 94                   JUMPF_abs              $94CC
  $93F2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $93F5  B3                         PUSHL
  $93F6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $93F9  B3                         PUSHL
  $93FA  A0 11 00                   BYTE_LOADL_far         $0011
  $93FD  B3                         PUSHL
  $93FE  A0 0F 00                   BYTE_LOADL_far         $000F
  $9401  B3                         PUSHL
  $9402  E9 1E 9A 08                CALL_abs_imm1          $9A1E {native}, $08
  $9406  D7 CC 94                   JUMPT_abs              $94CC
  $9409  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $940C  B3                         PUSHL
  $940D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9410  B3                         PUSHL
  $9411  E9 57 98 04                CALL_abs_imm1          $9857 {native}, $04
  $9415  85 FB                      STORE_near             $FB
  $9417  A4 2C 7D                   LOADL_abs              $7D2C (battle_active_unit)
  $941A  74                         ADD_qimm   ; inline operand = 4
  $941B  D3                         BYTE_DEREF
  $941C  B3                         PUSHL
  $941D  81 FB                      LOADL_near             $FB
  $941F  74                         ADD_qimm   ; inline operand = 4
  $9420  D3                         BYTE_DEREF
  $9421  B4                         POPR
  $9422  C6                         UCMPLT
  $9423  D8 CC 94                   JUMPF_abs              $94CC
  $9426  8D 64                      BYTE_PUSH_imm1         +100
  $9428  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $942C  8B 32                      BYTE_LOADR_imm1        +50
  $942E  C6                         UCMPLT
  $942F  D8 36 94                   JUMPF_abs              $9436
  $9432  41                         LOADL_qimm   ; inline operand = 1
  $9433  D6 37 94                   JUMP_abs               $9437
 >$9436  40                         LOADL_qimm   ; inline operand = 0
 >$9437  D8 CC 94                   JUMPF_abs              $94CC
  $943A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $943D  B3                         PUSHL
  $943E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9441  B3                         PUSHL
  $9442  8E D5 AE                   PUSH_imm2              $AED5
  $9445  8E EE 00                   PUSH_imm2              $00EE
  $9448  62                         PUSH_qimm   ; inline operand = 2
  $9449  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $944D  A0 0D 00                   BYTE_LOADL_far         $000D
  $9450  B3                         PUSHL
  $9451  A0 0B 00                   BYTE_LOADL_far         $000B
  $9454  B3                         PUSHL
  $9455  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9458  B3                         PUSHL
  $9459  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $945C  B3                         PUSHL
  $945D  E9 CB 91 08                CALL_abs_imm1          $91CB (move_unit_grid_flags) {bytecode}, $08
  $9461  81 FB                      LOADL_near             $FB
  $9463  8F 12                      BYTE_ADD_imm1          +18
  $9465  B3                         PUSHL
  $9466  A0 0D 00                   BYTE_LOADL_far         $000D
  $9469  B3                         PUSHL
  $946A  A0 0B 00                   BYTE_LOADL_far         $000B
  $946D  54                         LOADR_qimm   ; inline operand = 4
  $946E  BD                         LSHIFT
  $946F  B4                         POPR
  $9470  DB                         OR
  $9471  D4                         BYTE_POPSTORE
  $9472  A0 0B 00                   BYTE_LOADL_far         $000B
  $9475  B3                         PUSHL
  $9476  A0 0D 00                   BYTE_LOADL_far         $000D
  $9479  5D                         LOADR_qimm   ; inline operand = 13
  $947A  B5                         MULT
  $947B  B4                         POPR
  $947C  BB                         ADD
  $947D  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $9480  BB                         ADD
  $9481  D3                         BYTE_DEREF
  $9482  8B 20                      BYTE_LOADR_imm1        +32
  $9484  DA                         AND
  $9485  D8 93 94                   JUMPF_abs              $9493
  $9488  61                         PUSH_qimm   ; inline operand = 1
  $9489  87 FB                      PUSH_near              $FB
  $948B  E9 14 83 04                CALL_abs_imm1          $8314 (unit_take_casualty) {bytecode}, $04
  $948F  D8 A0 94                   JUMPF_abs              $94A0
  $9492  CF                         RETURN
 >$9493  87 FB                      PUSH_near              $FB
  $9495  8E B2 AD                   PUSH_imm2              $ADB2
  $9498  8E EE 00                   PUSH_imm2              $00EE
  $949B  62                         PUSH_qimm   ; inline operand = 2
  $949C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$94A0  AA 2C 7D                   PUSH_abs               $7D2C (battle_active_unit)
  $94A3  A0 0D 00                   BYTE_LOADL_far         $000D
  $94A6  B3                         PUSHL
  $94A7  A0 0B 00                   BYTE_LOADL_far         $000B
  $94AA  B3                         PUSHL
  $94AB  A0 0D 00                   BYTE_LOADL_far         $000D
  $94AE  B3                         PUSHL
  $94AF  A0 0B 00                   BYTE_LOADL_far         $000B
  $94B2  B3                         PUSHL
  $94B3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $94B6  B3                         PUSHL
  $94B7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $94BA  B3                         PUSHL
  $94BB  8E 82 B3                   PUSH_imm2              $B382
  $94BE  8E EE 00                   PUSH_imm2              $00EE
  $94C1  62                         PUSH_qimm   ; inline operand = 2
  $94C2  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $94C6  B3                         PUSHL
  $94C7  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {bytecode}, $08
  $94CB  CF                         RETURN
 >$94CC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $94CF  D0                         INC
 >$94D0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $94D3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $94D6  56                         LOADR_qimm   ; inline operand = 6
  $94D7  C6                         UCMPLT
  $94D8  D7 A9 93                   JUMPT_abs              $93A9
  $94DB  CF                         RETURN

; ============================================================
; sub $94DC   (frame_off=-7, body @ $94E1)
; ============================================================
  $94E1  0C                         LOADL_quick   ; inline operand = 12
  $94E2  8F 12                      BYTE_ADD_imm1          +18
  $94E4  D3                         BYTE_DEREF
  $94E5  54                         LOADR_qimm   ; inline operand = 4
  $94E6  BE                         URSHIFT
  $94E7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $94EA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $94ED  0C                         LOADL_quick   ; inline operand = 12
  $94EE  8F 12                      BYTE_ADD_imm1          +18
  $94F0  D3                         BYTE_DEREF
  $94F1  5F                         LOADR_qimm   ; inline operand = 15
  $94F2  DA                         AND
  $94F3  A2 FC FF                   BYTE_STORE_far         $FFFC
  $94F6  A2 FE FF                   BYTE_STORE_far         $FFFE
  $94F9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $94FC  B3                         PUSHL
  $94FD  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9500  5D                         LOADR_qimm   ; inline operand = 13
  $9501  B5                         MULT
  $9502  B4                         POPR
  $9503  BB                         ADD
  $9504  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $9507  BB                         ADD
  $9508  D3                         BYTE_DEREF
  $9509  56                         LOADR_qimm   ; inline operand = 6
  $950A  C0                         CMPEQ
  $950B  D8 16 95                   JUMPF_abs              $9516
 >$950E  40                         LOADL_qimm   ; inline operand = 0
  $950F  D6 3D 95                   JUMP_abs               $953D
 >$9512  40                         LOADL_qimm   ; inline operand = 0
  $9513  D6 47 95                   JUMP_abs               $9547
 >$9516  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9519  B3                         PUSHL
  $951A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $951D  5D                         LOADR_qimm   ; inline operand = 13
  $951E  B5                         MULT
  $951F  B4                         POPR
  $9520  BB                         ADD
  $9521  8C F4 7D                   LOADR_imm2             $7DF4 (battle_grid_flags)
  $9524  BB                         ADD
  $9525  D3                         BYTE_DEREF
  $9526  8B 20                      BYTE_LOADR_imm1        +32
  $9528  DA                         AND
  $9529  D8 0E 95                   JUMPF_abs              $950E
  $952C  61                         PUSH_qimm   ; inline operand = 1
  $952D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9530  B3                         PUSHL
  $9531  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9534  B3                         PUSHL
  $9535  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $9539  D8 0E 95                   JUMPF_abs              $950E
  $953C  41                         LOADL_qimm   ; inline operand = 1
 >$953D  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9540  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9543  D7 12 95                   JUMPT_abs              $9512
  $9546  41                         LOADL_qimm   ; inline operand = 1
 >$9547  A2 FA FF                   BYTE_STORE_far         $FFFA
  $954A  A0 0D 00                   BYTE_LOADL_far         $000D
  $954D  B3                         PUSHL
  $954E  DE FC FF                   LEAL_far               $FFFC
  $9551  B3                         PUSHL
  $9552  DE FD FF                   LEAL_far               $FFFD
  $9555  B3                         PUSHL
  $9556  E9 FF 95 06                CALL_abs_imm1          $95FF {native}, $06
  $955A  0C                         LOADL_quick   ; inline operand = 12
  $955B  8F 11                      BYTE_ADD_imm1          +17
  $955D  D3                         BYTE_DEREF
  $955E  B3                         PUSHL
  $955F  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9562  B3                         PUSHL
  $9563  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9566  B3                         PUSHL
  $9567  8E BC A8                   PUSH_imm2              $A8BC
  $956A  8E F4 00                   PUSH_imm2              $00F4
  $956D  62                         PUSH_qimm   ; inline operand = 2
  $956E  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9572  D8 77 95                   JUMPF_abs              $9577
  $9575  40                         LOADL_qimm   ; inline operand = 0
  $9576  CF                         RETURN
 >$9577  A0 0F 00                   BYTE_LOADL_far         $000F
  $957A  D7 8D 95                   JUMPT_abs              $958D
  $957D  61                         PUSH_qimm   ; inline operand = 1
  $957E  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $9581  B3                         PUSHL
  $9582  8E 29 B2                   PUSH_imm2              $B229
  $9585  8E EE 00                   PUSH_imm2              $00EE
  $9588  62                         PUSH_qimm   ; inline operand = 2
  $9589  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$958D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9590  B3                         PUSHL
  $9591  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9594  5D                         LOADR_qimm   ; inline operand = 13
  $9595  B5                         MULT
  $9596  B4                         POPR
  $9597  BB                         ADD
  $9598  8C 58 7D                   LOADR_imm2             $7D58 (battle_grid_terrain)
  $959B  BB                         ADD
  $959C  D3                         BYTE_DEREF
  $959D  8C 36 9B                   LOADR_imm2             $9B36
  $95A0  BB                         ADD
  $95A1  D3                         BYTE_DEREF
  $95A2  A2 FB FF                   BYTE_STORE_far         $FFFB
  $95A5  A3 FB FF                   BYTE_PUSH_far          $FFFB
  $95A8  0C                         LOADL_quick   ; inline operand = 12
  $95A9  8F 11                      BYTE_ADD_imm1          +17
  $95AB  B4                         POPR
  $95AC  B3                         PUSHL
  $95AD  D3                         BYTE_DEREF
  $95AE  BC                         SUB
  $95AF  D4                         BYTE_POPSTORE
  $95B0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $95B3  B3                         PUSHL
  $95B4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $95B7  B3                         PUSHL
  $95B8  3C                         PUSH_quick   ; inline operand = 12
  $95B9  E9 40 93 06                CALL_abs_imm1          $9340 (move_unit_to_cell) {bytecode}, $06
  $95BD  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $95C0  D8 D7 95                   JUMPF_abs              $95D7
  $95C3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $95C6  B3                         PUSHL
  $95C7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $95CA  B3                         PUSHL
  $95CB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $95CE  B3                         PUSHL
  $95CF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $95D2  B3                         PUSHL
  $95D3  E9 A0 93 08                CALL_abs_imm1          $93A0 (ai_pursue_enemy) {bytecode}, $08
 >$95D7  60                         PUSH_qimm   ; inline operand = 0
  $95D8  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $95DB  B3                         PUSHL
  $95DC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $95DF  B3                         PUSHL
  $95E0  E9 CA 97 06                CALL_abs_imm1          $97CA {native}, $06
  $95E4  D8 FA 95                   JUMPF_abs              $95FA
  $95E7  3C                         PUSH_quick   ; inline operand = 12
  $95E8  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $95EB  B3                         PUSHL
  $95EC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $95EF  B3                         PUSHL
  $95F0  A0 0D 00                   BYTE_LOADL_far         $000D
  $95F3  B3                         PUSHL
  $95F4  E9 78 84 08                CALL_abs_imm1          $8478 (attack_adjacent_enemy) {bytecode}, $08
  $95F8  40                         LOADL_qimm   ; inline operand = 0
  $95F9  CF                         RETURN
 >$95FA  41                         LOADL_qimm   ; inline operand = 1
  $95FB  A9 1D 7D                   BYTE_STORE_abs         $7D1D
  $95FE  CF                         RETURN

