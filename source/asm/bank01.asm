VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 1
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 1: found 86 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=-2, body @ $8008)
; ============================================================
  $8008  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $800B  8C F0 00                   LOADR_imm2             $00F0
  $800E  DA                         AND
  $800F  54                         LOADR_qimm   ; inline operand = 4
  $8010  BE                         URSHIFT
  $8011  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8014  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $8017  5F                         LOADR_qimm   ; inline operand = 15
  $8018  DA                         AND
  $8019  A2 FE FF                   BYTE_STORE_far         $FFFE
  $801C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $801F  52                         LOADR_qimm   ; inline operand = 2
  $8020  C0                         CMPEQ
  $8021  D8 32 80                   JUMPF_abs              $8032
  $8024  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8027  55                         LOADR_qimm   ; inline operand = 5
  $8028  C0                         CMPEQ
  $8029  D8 32 80                   JUMPF_abs              $8032
  $802C  8E E7 00                   PUSH_imm2              $00E7
  $802F  D6 51 80                   JUMP_abs               $8051
 >$8032  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8035  55                         LOADR_qimm   ; inline operand = 5
  $8036  C0                         CMPEQ
  $8037  D8 48 80                   JUMPF_abs              $8048
  $803A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $803D  55                         LOADR_qimm   ; inline operand = 5
  $803E  C0                         CMPEQ
  $803F  D8 48 80                   JUMPF_abs              $8048
  $8042  8E F5 00                   PUSH_imm2              $00F5
  $8045  D6 51 80                   JUMP_abs               $8051
 >$8048  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $804B  8C 4E 9E                   LOADR_imm2             $9E4E
  $804E  BB                         ADD
  $804F  D3                         BYTE_DEREF
  $8050  B3                         PUSHL
 >$8051  62                         PUSH_qimm   ; inline operand = 2
  $8052  62                         PUSH_qimm   ; inline operand = 2
  $8053  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8057  CF                         RETURN

; ============================================================
; sub $8058   (frame_off=-2, body @ $805D)
; ============================================================
  $805D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8060  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
  $8064  8A FF 00                   LOADL_imm2             $00FF
  $8067  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $806A  61                         PUSH_qimm   ; inline operand = 1
  $806B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $806E  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {bytecode}, $04
  $8072  8A FF 00                   LOADL_imm2             $00FF
  $8075  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8078  D6 52 81                   JUMP_abs               $8152
 >$807B  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $807E  74                         ADD_qimm   ; inline operand = 4
  $807F  B0                         DEREF
  $8080  2B                         STORE_quick   ; inline operand = 11
  $8081  D7 8A 80                   JUMPT_abs              $808A
  $8084  AC 12 97                   CALL_abs               $9712 (draw_small_window) {bytecode}
  $8087  D6 A4 80                   JUMP_abs               $80A4
 >$808A  AA 2F 78                   PUSH_abs               $782F (active_record)
  $808D  3B                         PUSH_quick   ; inline operand = 11
  $808E  E9 6A D5 04                CALL_abs_imm1          $D56A (list_contains) {bytecode}, $04
  $8092  D8 A4 80                   JUMPF_abs              $80A4
  $8095  8A 80 00                   LOADL_imm2             $0080
  $8098  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $809B  AC 03 80                   CALL_abs               $8003 (dispatch_command) {bytecode}
  $809E  8A FF 00                   LOADL_imm2             $00FF
  $80A1  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
 >$80A4  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {bytecode}
  $80A7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $80AA  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $80AD  BC                         SUB
  $80AE  8B 19                      BYTE_LOADR_imm1        +25
  $80B0  B8                         UDIV
  $80B1  D0                         INC
  $80B2  B3                         PUSHL
  $80B3  60                         PUSH_qimm   ; inline operand = 0
  $80B4  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $80B7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $80BB  B3                         PUSHL
  $80BC  8E 58 9E                   PUSH_imm2              $9E58 (msg_master_your_orders_for_province)
  $80BF  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $80C3  AC 8E 99                   CALL_abs               $998E (strategic_command_menu) {bytecode}
  $80C6  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $80C9  D9 01 00 FF 00 D2 80 F1 80 SWITCH_noncontig       count=1   ; .table 1 (key,target) + default (noncontiguous); SWITCH 255=>$80D2 default=>$80F1
 >$80D2  8E 65 AE                   PUSH_imm2              $AE65
  $80D5  8E F0 00                   PUSH_imm2              $00F0
  $80D8  62                         PUSH_qimm   ; inline operand = 2
  $80D9  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $80DD  D8 04 81                   JUMPF_abs              $8104
  $80E0  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {bytecode}
  $80E3  AA 2F 78                   PUSH_abs               $782F (active_record)
  $80E6  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {bytecode}, $02
  $80EA  D6 04 81                   JUMP_abs               $8104
 >$80ED  41                         LOADL_qimm   ; inline operand = 1
  $80EE  D6 29 81                   JUMP_abs               $8129
 >$80F1  AC 03 80                   CALL_abs               $8003 (dispatch_command) {bytecode}
  $80F4  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $80F7  8C 90 00                   LOADR_imm2             $0090
  $80FA  C0                         CMPEQ
  $80FB  D8 04 81                   JUMPF_abs              $8104
  $80FE  8A FF 00                   LOADL_imm2             $00FF
  $8101  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
 >$8104  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $8107  51                         LOADR_qimm   ; inline operand = 1
  $8108  DA                         AND
  $8109  D8 52 81                   JUMPF_abs              $8152
  $810C  AC E4 D1                   CALL_abs               $D1E4 (play_current_record_theme) {bytecode}
  $810F  AC 38 9C                   CALL_abs               $9C38 (invoke_end_turn) {bytecode}
  $8112  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $8115  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {bytecode}
  $8118  AC B4 E0                   CALL_abs               $E0B4 (os_enter_mode_232) {bytecode}
  $811B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $811E  8F 10                      BYTE_ADD_imm1          +16
  $8120  D3                         BYTE_DEREF
  $8121  8C 80 00                   LOADR_imm2             $0080
  $8124  DA                         AND
  $8125  D7 ED 80                   JUMPT_abs              $80ED
  $8128  40                         LOADL_qimm   ; inline operand = 0
 >$8129  D7 3A 81                   JUMPT_abs              $813A
  $812C  8A FF 00                   LOADL_imm2             $00FF
  $812F  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $8132  61                         PUSH_qimm   ; inline operand = 1
  $8133  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8136  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {bytecode}, $04
 >$813A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $813D  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $8140  8A FE 00                   LOADL_imm2             $00FE
  $8143  CD                         SWAP
  $8144  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $8147  DA                         AND
  $8148  A9 31 78                   BYTE_STORE_abs         $7831 (turn_phase_flags)
  $814B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $814E  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
 >$8152  A4 2F 78                   LOADL_abs              $782F (active_record)
  $8155  8F 10                      BYTE_ADD_imm1          +16
  $8157  D3                         BYTE_DEREF
  $8158  8C 80 00                   LOADR_imm2             $0080
  $815B  DA                         AND
  $815C  D8 63 81                   JUMPF_abs              $8163
  $815F  41                         LOADL_qimm   ; inline operand = 1
  $8160  D6 64 81                   JUMP_abs               $8164
 >$8163  40                         LOADL_qimm   ; inline operand = 0
 >$8164  D7 8D 81                   JUMPT_abs              $818D
  $8167  AA 2F 78                   PUSH_abs               $782F (active_record)
  $816A  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $816E  D7 75 81                   JUMPT_abs              $8175
  $8171  41                         LOADL_qimm   ; inline operand = 1
  $8172  D6 76 81                   JUMP_abs               $8176
 >$8175  40                         LOADL_qimm   ; inline operand = 0
 >$8176  D7 8D 81                   JUMPT_abs              $818D
  $8179  AC 59 8E                   CALL_abs               $8E59 (is_alliance_pending) {bytecode}
  $817C  D7 8D 81                   JUMPT_abs              $818D
  $817F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8182  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8186  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $8189  C0                         CMPEQ
  $818A  D7 7B 80                   JUMPT_abs              $807B
 >$818D  8A FF 00                   LOADL_imm2             $00FF
  $8190  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8193  CF                         RETURN

; ============================================================
; sub $8194   (frame_off=-10, body @ $8199)
; ============================================================
  $8199  8A 07 78                   LOADL_imm2             $7807 (province_turn_order)
  $819C  2B                         STORE_quick   ; inline operand = 11
  $819D  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $81A0  8B 20                      BYTE_LOADR_imm1        +32
  $81A2  DA                         AND
  $81A3  D8 BC 81                   JUMPF_abs              $81BC
  $81A6  A5 29 78                   BYTE_LOADL_abs         $7829
  $81A9  D2                         LSHIFT1
  $81AA  CD                         SWAP
  $81AB  0B                         LOADL_quick   ; inline operand = 11
  $81AC  BB                         ADD
  $81AD  2B                         STORE_quick   ; inline operand = 11
  $81AE  8A DF 00                   LOADL_imm2             $00DF
  $81B1  CD                         SWAP
  $81B2  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $81B5  DA                         AND
  $81B6  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $81B9  D6 83 82                   JUMP_abs               $8283
 >$81BC  40                         LOADL_qimm   ; inline operand = 0
  $81BD  A9 29 78                   BYTE_STORE_abs         $7829
  $81C0  D6 83 82                   JUMP_abs               $8283
 >$81C3  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $81C6  B0                         DEREF
  $81C7  D8 76 82                   JUMPF_abs              $8276
  $81CA  AC 59 8E                   CALL_abs               $8E59 (is_alliance_pending) {bytecode}
  $81CD  D8 DC 81                   JUMPF_abs              $81DC
  $81D0  8E FE 00                   PUSH_imm2              $00FE
  $81D3  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $81D6  77                         ADD_qimm   ; inline operand = 7
  $81D7  B4                         POPR
  $81D8  B3                         PUSHL
  $81D9  D3                         BYTE_DEREF
  $81DA  DA                         AND
  $81DB  D4                         BYTE_POPSTORE
 >$81DC  64                         PUSH_qimm   ; inline operand = 4
  $81DD  8E 7A A5                   PUSH_imm2              $A57A
  $81E0  8E E0 00                   PUSH_imm2              $00E0
  $81E3  62                         PUSH_qimm   ; inline operand = 2
  $81E4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $81E8  60                         PUSH_qimm   ; inline operand = 0
  $81E9  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $81EC  B0                         DEREF
  $81ED  B3                         PUSHL
  $81EE  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $81F2  B3                         PUSHL
  $81F3  A5 29 78                   BYTE_LOADL_abs         $7829
  $81F6  D0                         INC
  $81F7  B3                         PUSHL
  $81F8  8E 82 9E                   PUSH_imm2              $9E82 (msg_no_17s_now_plotting_strategy)
  $81FB  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $81FF  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $8202  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $8206  D8 0C 82                   JUMPF_abs              $820C
  $8209  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
 >$820C  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $820F  72                         ADD_qimm   ; inline operand = 2
  $8210  D6 54 82                   JUMP_abs               $8254
 >$8213  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8216  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $821A  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $821D  C1                         CMPNE
  $821E  D7 5E 82                   JUMPT_abs              $825E
  $8221  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8224  B0                         DEREF
  $8225  A8 2C 78                   STORE_abs              $782C (active_lord)
  $8228  A4 2F 78                   LOADL_abs              $782F (active_record)
  $822B  8F 10                      BYTE_ADD_imm1          +16
  $822D  D3                         BYTE_DEREF
  $822E  8C 80 00                   LOADR_imm2             $0080
  $8231  DA                         AND
  $8232  D8 39 82                   JUMPF_abs              $8239
  $8235  41                         LOADL_qimm   ; inline operand = 1
  $8236  D6 3A 82                   JUMP_abs               $823A
 >$8239  40                         LOADL_qimm   ; inline operand = 0
 >$823A  D7 51 82                   JUMPT_abs              $8251
  $823D  A4 2F 78                   LOADL_abs              $782F (active_record)
  $8240  7F                         ADD_qimm   ; inline operand = 15
  $8241  D3                         BYTE_DEREF
  $8242  8C FF 00                   LOADR_imm2             $00FF
  $8245  C1                         CMPNE
  $8246  D8 4D 82                   JUMPF_abs              $824D
  $8249  41                         LOADL_qimm   ; inline operand = 1
  $824A  D6 4E 82                   JUMP_abs               $824E
 >$824D  40                         LOADL_qimm   ; inline operand = 0
 >$824E  D8 8C 82                   JUMPF_abs              $828C
 >$8251  A4 2F 78                   LOADL_abs              $782F (active_record)
 >$8254  B0                         DEREF
  $8255  A8 2F 78                   STORE_abs              $782F (active_record)
  $8258  A4 2F 78                   LOADL_abs              $782F (active_record)
  $825B  D7 13 82                   JUMPT_abs              $8213
 >$825E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $8261  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $8265  D8 76 82                   JUMPF_abs              $8276
  $8268  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $826B  5F                         LOADR_qimm   ; inline operand = 15
  $826C  DA                         AND
  $826D  D8 73 82                   JUMPF_abs              $8273
  $8270  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
 >$8273  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {bytecode}
 >$8276  0B                         LOADL_quick   ; inline operand = 11
  $8277  72                         ADD_qimm   ; inline operand = 2
  $8278  2B                         STORE_quick   ; inline operand = 11
  $8279  8F FE                      BYTE_ADD_imm1          -2
  $827B  A5 29 78                   BYTE_LOADL_abs         $7829
  $827E  D0                         INC
  $827F  A9 29 78                   BYTE_STORE_abs         $7829
  $8282  D1                         DEC
 >$8283  0B                         LOADL_quick   ; inline operand = 11
  $8284  B0                         DEREF
  $8285  A8 2A 78                   STORE_abs              $782A (active_ruler)
  $8288  D7 C3 81                   JUMPT_abs              $81C3
  $828B  CF                         RETURN
 >$828C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $828F  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $8292  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $8295  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $8299  D8 B5 82                   JUMPF_abs              $82B5
  $829C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $829F  8F 10                      BYTE_ADD_imm1          +16
  $82A1  D3                         BYTE_DEREF
  $82A2  54                         LOADR_qimm   ; inline operand = 4
  $82A3  DA                         AND
  $82A4  D8 AB 82                   JUMPF_abs              $82AB
  $82A7  41                         LOADL_qimm   ; inline operand = 1
  $82A8  D6 AC 82                   JUMP_abs               $82AC
 >$82AB  40                         LOADL_qimm   ; inline operand = 0
 >$82AC  D7 B5 82                   JUMPT_abs              $82B5
  $82AF  AC 58 80                   CALL_abs               $8058 (run_player_province_turn) {bytecode}
  $82B2  D6 52 83                   JUMP_abs               $8352
 >$82B5  40                         LOADL_qimm   ; inline operand = 0
  $82B6  A2 FA FF                   BYTE_STORE_far         $FFFA
  $82B9  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $82BC  5F                         LOADR_qimm   ; inline operand = 15
  $82BD  DA                         AND
  $82BE  D7 0B 83                   JUMPT_abs              $830B
  $82C1  60                         PUSH_qimm   ; inline operand = 0
  $82C2  AA 2F 78                   PUSH_abs               $782F (active_record)
  $82C5  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $82C9  28                         STORE_quick   ; inline operand = 8
  $82CA  61                         PUSH_qimm   ; inline operand = 1
  $82CB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $82CE  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $82D2  27                         STORE_quick   ; inline operand = 7
  $82D3  8E FF 00                   PUSH_imm2              $00FF
  $82D6  DE FB FF                   LEAL_far               $FFFB
  $82D9  B3                         PUSHL
  $82DA  60                         PUSH_qimm   ; inline operand = 0
  $82DB  61                         PUSH_qimm   ; inline operand = 1
  $82DC  61                         PUSH_qimm   ; inline operand = 1
  $82DD  37                         PUSH_quick   ; inline operand = 7
  $82DE  08                         LOADL_quick   ; inline operand = 8
  $82DF  D1                         DEC
  $82E0  B3                         PUSHL
  $82E1  8D 18                      BYTE_PUSH_imm1         +24
  $82E3  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $82E7  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $82EA  8C C0 00                   LOADR_imm2             $00C0
  $82ED  DC                         XOR
  $82EE  A2 FC FF                   BYTE_STORE_far         $FFFC
  $82F1  8E FF 00                   PUSH_imm2              $00FF
  $82F4  DE FC FF                   LEAL_far               $FFFC
  $82F7  B3                         PUSHL
  $82F8  60                         PUSH_qimm   ; inline operand = 0
  $82F9  61                         PUSH_qimm   ; inline operand = 1
  $82FA  61                         PUSH_qimm   ; inline operand = 1
  $82FB  37                         PUSH_quick   ; inline operand = 7
  $82FC  08                         LOADL_quick   ; inline operand = 8
  $82FD  D1                         DEC
  $82FE  B3                         PUSHL
  $82FF  68                         PUSH_qimm   ; inline operand = 8
  $8300  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8304  41                         LOADL_qimm   ; inline operand = 1
  $8305  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8308  D6 16 83                   JUMP_abs               $8316
 >$830B  8E 3A AF                   PUSH_imm2              $AF3A
  $830E  8E F0 00                   PUSH_imm2              $00F0
  $8311  62                         PUSH_qimm   ; inline operand = 2
  $8312  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$8316  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $8319  A2 FD FF                   BYTE_STORE_far         $FFFD
  $831C  8A F0 00                   LOADL_imm2             $00F0
  $831F  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8322  8E E4 00                   PUSH_imm2              $00E4
  $8325  62                         PUSH_qimm   ; inline operand = 2
  $8326  62                         PUSH_qimm   ; inline operand = 2
  $8327  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $832B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $832E  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8331  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $8334  5F                         LOADR_qimm   ; inline operand = 15
  $8335  DA                         AND
  $8336  D7 52 83                   JUMPT_abs              $8352
  $8339  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $833C  D8 52 83                   JUMPF_abs              $8352
  $833F  8E FF 00                   PUSH_imm2              $00FF
  $8342  DE FB FF                   LEAL_far               $FFFB
  $8345  B3                         PUSHL
  $8346  60                         PUSH_qimm   ; inline operand = 0
  $8347  61                         PUSH_qimm   ; inline operand = 1
  $8348  61                         PUSH_qimm   ; inline operand = 1
  $8349  37                         PUSH_quick   ; inline operand = 7
  $834A  08                         LOADL_quick   ; inline operand = 8
  $834B  D1                         DEC
  $834C  B3                         PUSHL
  $834D  68                         PUSH_qimm   ; inline operand = 8
  $834E  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
 >$8352  40                         LOADL_qimm   ; inline operand = 0
  $8353  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $8356  AC 59 8E                   CALL_abs               $8E59 (is_alliance_pending) {bytecode}
  $8359  D8 6B 83                   JUMPF_abs              $836B
  $835C  8E FE 00                   PUSH_imm2              $00FE
  $835F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8362  77                         ADD_qimm   ; inline operand = 7
  $8363  B4                         POPR
  $8364  B3                         PUSHL
  $8365  D3                         BYTE_DEREF
  $8366  DA                         AND
  $8367  D4                         BYTE_POPSTORE
  $8368  D6 5E 82                   JUMP_abs               $825E
 >$836B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $836E  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8372  D7 79 83                   JUMPT_abs              $8379
  $8375  41                         LOADL_qimm   ; inline operand = 1
  $8376  D6 7A 83                   JUMP_abs               $837A
 >$8379  40                         LOADL_qimm   ; inline operand = 0
 >$837A  D7 88 83                   JUMPT_abs              $8388
  $837D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8380  77                         ADD_qimm   ; inline operand = 7
  $8381  D3                         BYTE_DEREF
  $8382  8B 10                      BYTE_LOADR_imm1        +16
  $8384  DA                         AND
  $8385  D8 51 82                   JUMPF_abs              $8251
 >$8388  8E EF 00                   PUSH_imm2              $00EF
  $838B  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $838E  77                         ADD_qimm   ; inline operand = 7
  $838F  B4                         POPR
  $8390  B3                         PUSHL
  $8391  D3                         BYTE_DEREF
  $8392  DA                         AND
  $8393  D4                         BYTE_POPSTORE
  $8394  D6 0C 82                   JUMP_abs               $820C

; ============================================================
; sub $8397   (frame_off=+0, body @ $839C)
; ============================================================
  $839C  AC 71 D3                   CALL_abs               $D371 (draw_date_header) {bytecode}
  $839F  AC 94 81                   CALL_abs               $8194 (run_turn_loop) {bytecode}
  $83A2  CF                         RETURN

; ============================================================
; sub $83A3   (frame_off=+0, body @ $83A8)
; ============================================================
  $83A8  0D                         LOADL_quick   ; inline operand = 13
  $83A9  50                         LOADR_qimm   ; inline operand = 0
  $83AA  C2                         SCMPLT
  $83AB  D8 B9 83                   JUMPF_abs              $83B9
  $83AE  0D                         LOADL_quick   ; inline operand = 13
  $83AF  CB                         MINUS
  $83B0  B3                         PUSHL
  $83B1  3C                         PUSH_quick   ; inline operand = 12
  $83B2  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $83B6  D6 C2 83                   JUMP_abs               $83C2
 >$83B9  8D 64                      BYTE_PUSH_imm1         +100
  $83BB  0D                         LOADL_quick   ; inline operand = 13
  $83BC  B3                         PUSHL
  $83BD  3C                         PUSH_quick   ; inline operand = 12
  $83BE  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$83C2  CF                         RETURN

; ============================================================
; sub $83C3   (frame_off=+0, body @ $83C8)
; ============================================================
  $83C8  3D                         PUSH_quick   ; inline operand = 13
  $83C9  0C                         LOADL_quick   ; inline operand = 12
  $83CA  76                         ADD_qimm   ; inline operand = 6
  $83CB  B3                         PUSHL
  $83CC  E9 A3 83 04                CALL_abs_imm1          $83A3 (adjust_stat) {bytecode}, $04
  $83D0  CF                         RETURN

; ============================================================
; sub $83D1   (frame_off=+0, body @ $83D6)
; ============================================================
  $83D6  3E                         PUSH_quick   ; inline operand = 14
  $83D7  0D                         LOADL_quick   ; inline operand = 13
  $83D8  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $83DB  BC                         SUB
  $83DC  8B 22                      BYTE_LOADR_imm1        +34
  $83DE  B8                         UDIV
  $83DF  1C                         LOADR_quick   ; inline operand = 12
  $83E0  BB                         ADD
  $83E1  7E                         ADD_qimm   ; inline operand = 14
  $83E2  B3                         PUSHL
  $83E3  E9 A3 83 04                CALL_abs_imm1          $83A3 (adjust_stat) {bytecode}, $04
  $83E7  CF                         RETURN

; ============================================================
; sub $83E8   (frame_off=-3, body @ $83ED)
; ============================================================
  $83ED  40                         LOADL_qimm   ; inline operand = 0
  $83EE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $83F1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $83F4  72                         ADD_qimm   ; inline operand = 2
  $83F5  D6 0A 84                   JUMP_abs               $840A
 >$83F8  87 FD                      PUSH_near              $FD
  $83FA  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $83FE  D8 08 84                   JUMPF_abs              $8408
  $8401  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8404  D0                         INC
  $8405  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8408  81 FD                      LOADL_near             $FD
 >$840A  B0                         DEREF
  $840B  85 FD                      STORE_near             $FD
  $840D  81 FD                      LOADL_near             $FD
  $840F  D7 F8 83                   JUMPT_abs              $83F8
  $8412  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8415  CF                         RETURN

; ============================================================
; sub $8416   (frame_off=+0, body @ $841B)
; ============================================================
  $841B  0C                         LOADL_quick   ; inline operand = 12
  $841C  74                         ADD_qimm   ; inline operand = 4
  $841D  B0                         DEREF
  $841E  D7 2D 84                   JUMPT_abs              $842D
  $8421  8D 50                      BYTE_PUSH_imm1         +80
  $8423  0C                         LOADL_quick   ; inline operand = 12
  $8424  B0                         DEREF
  $8425  74                         ADD_qimm   ; inline operand = 4
  $8426  D3                         BYTE_DEREF
  $8427  B3                         PUSHL
  $8428  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $842C  CF                         RETURN
 >$842D  0C                         LOADL_quick   ; inline operand = 12
  $842E  74                         ADD_qimm   ; inline operand = 4
  $842F  B0                         DEREF
  $8430  74                         ADD_qimm   ; inline operand = 4
  $8431  D3                         BYTE_DEREF
  $8432  CF                         RETURN

; ============================================================
; sub $8433   (frame_off=-1, body @ $8438)
; ============================================================
  $8438  8D 14                      BYTE_PUSH_imm1         +20
  $843A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $843E  B3                         PUSHL
  $843F  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $8442  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {bytecode}, $02
  $8446  B3                         PUSHL
  $8447  0E                         LOADL_quick   ; inline operand = 14
  $8448  74                         ADD_qimm   ; inline operand = 4
  $8449  D3                         BYTE_DEREF
  $844A  51                         LOADR_qimm   ; inline operand = 1
  $844B  BE                         URSHIFT
  $844C  B3                         PUSHL
  $844D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8450  76                         ADD_qimm   ; inline operand = 6
  $8451  D3                         BYTE_DEREF
  $8452  51                         LOADR_qimm   ; inline operand = 1
  $8453  BE                         URSHIFT
  $8454  B4                         POPR
  $8455  BB                         ADD
  $8456  B4                         POPR
  $8457  BB                         ADD
  $8458  51                         LOADR_qimm   ; inline operand = 1
  $8459  BE                         URSHIFT
  $845A  B4                         POPR
  $845B  BB                         ADD
  $845C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $845F  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $8462  53                         LOADR_qimm   ; inline operand = 3
  $8463  B5                         MULT
  $8464  B3                         PUSHL
  $8465  3C                         PUSH_quick   ; inline operand = 12
  $8466  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {bytecode}, $02
  $846A  B3                         PUSHL
  $846B  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $846E  74                         ADD_qimm   ; inline operand = 4
  $846F  D3                         BYTE_DEREF
  $8470  51                         LOADR_qimm   ; inline operand = 1
  $8471  BE                         URSHIFT
  $8472  B3                         PUSHL
  $8473  0D                         LOADL_quick   ; inline operand = 13
  $8474  78                         ADD_qimm   ; inline operand = 8
  $8475  D3                         BYTE_DEREF
  $8476  51                         LOADR_qimm   ; inline operand = 1
  $8477  BE                         URSHIFT
  $8478  B3                         PUSHL
  $8479  0C                         LOADL_quick   ; inline operand = 12
  $847A  76                         ADD_qimm   ; inline operand = 6
  $847B  D3                         BYTE_DEREF
  $847C  51                         LOADR_qimm   ; inline operand = 1
  $847D  BE                         URSHIFT
  $847E  B4                         POPR
  $847F  BB                         ADD
  $8480  B4                         POPR
  $8481  BB                         ADD
  $8482  B4                         POPR
  $8483  BB                         ADD
  $8484  53                         LOADR_qimm   ; inline operand = 3
  $8485  B8                         UDIV
  $8486  B4                         POPR
  $8487  BB                         ADD
  $8488  B3                         PUSHL
  $8489  DE FF FF                   LEAL_far               $FFFF
  $848C  B3                         PUSHL
  $848D  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $8491  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8494  CF                         RETURN

; ============================================================
; sub $8495   (frame_off=+0, body @ $849A)
; ============================================================
  $849A  3D                         PUSH_quick   ; inline operand = 13
  $849B  3C                         PUSH_quick   ; inline operand = 12
  $849C  8E 98 B9                   PUSH_imm2              $B998
  $849F  8E E0 00                   PUSH_imm2              $00E0
  $84A2  62                         PUSH_qimm   ; inline operand = 2
  $84A3  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $84A7  CF                         RETURN

; ============================================================
; sub $84A8   (frame_off=-1, body @ $84AD)
; ============================================================
  $84AD  8D 14                      BYTE_PUSH_imm1         +20
  $84AF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $84B3  B3                         PUSHL
  $84B4  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $84B7  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {bytecode}, $02
  $84BB  B3                         PUSHL
  $84BC  0E                         LOADL_quick   ; inline operand = 14
  $84BD  76                         ADD_qimm   ; inline operand = 6
  $84BE  D3                         BYTE_DEREF
  $84BF  B3                         PUSHL
  $84C0  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $84C3  76                         ADD_qimm   ; inline operand = 6
  $84C4  D3                         BYTE_DEREF
  $84C5  B3                         PUSHL
  $84C6  3D                         PUSH_quick   ; inline operand = 13
  $84C7  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $84CB  B0                         DEREF
  $84CC  B3                         PUSHL
  $84CD  3D                         PUSH_quick   ; inline operand = 13
  $84CE  E9 95 84 04                CALL_abs_imm1          $8495 (officer_diff) {bytecode}, $04
  $84D2  D2                         LSHIFT1
  $84D3  B4                         POPR
  $84D4  BB                         ADD
  $84D5  B4                         POPR
  $84D6  BB                         ADD
  $84D7  B4                         POPR
  $84D8  BB                         ADD
  $84D9  52                         LOADR_qimm   ; inline operand = 2
  $84DA  BE                         URSHIFT
  $84DB  B4                         POPR
  $84DC  BB                         ADD
  $84DD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $84E0  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $84E3  53                         LOADR_qimm   ; inline operand = 3
  $84E4  B5                         MULT
  $84E5  B3                         PUSHL
  $84E6  0C                         LOADL_quick   ; inline operand = 12
  $84E7  76                         ADD_qimm   ; inline operand = 6
  $84E8  D3                         BYTE_DEREF
  $84E9  B3                         PUSHL
  $84EA  0D                         LOADL_quick   ; inline operand = 13
  $84EB  78                         ADD_qimm   ; inline operand = 8
  $84EC  D3                         BYTE_DEREF
  $84ED  B3                         PUSHL
  $84EE  60                         PUSH_qimm   ; inline operand = 0
  $84EF  3D                         PUSH_quick   ; inline operand = 13
  $84F0  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $84F4  51                         LOADR_qimm   ; inline operand = 1
  $84F5  BE                         URSHIFT
  $84F6  B4                         POPR
  $84F7  BB                         ADD
  $84F8  B4                         POPR
  $84F9  BB                         ADD
  $84FA  53                         LOADR_qimm   ; inline operand = 3
  $84FB  B8                         UDIV
  $84FC  B4                         POPR
  $84FD  BB                         ADD
  $84FE  B3                         PUSHL
  $84FF  DE FF FF                   LEAL_far               $FFFF
  $8502  B3                         PUSHL
  $8503  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $8507  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $850A  CF                         RETURN

; ============================================================
; sub $850B   (frame_off=-1, body @ $8510)
; ============================================================
  $8510  A5 09 60                   BYTE_LOADL_abs         $6009 (active_officer_count)
  $8513  8B 10                      BYTE_LOADR_imm1        +16
  $8515  C9                         UCMPGE
  $8516  D7 21 85                   JUMPT_abs              $8521
  $8519  0D                         LOADL_quick   ; inline operand = 13
  $851A  72                         ADD_qimm   ; inline operand = 2
  $851B  D3                         BYTE_DEREF
  $851C  52                         LOADR_qimm   ; inline operand = 2
  $851D  DA                         AND
  $851E  D8 28 85                   JUMPF_abs              $8528
 >$8521  40                         LOADL_qimm   ; inline operand = 0
  $8522  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8525  D6 58 85                   JUMP_abs               $8558
 >$8528  62                         PUSH_qimm   ; inline operand = 2
  $8529  3D                         PUSH_quick   ; inline operand = 13
  $852A  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $852E  B3                         PUSHL
  $852F  0E                         LOADL_quick   ; inline operand = 14
  $8530  76                         ADD_qimm   ; inline operand = 6
  $8531  D3                         BYTE_DEREF
  $8532  55                         LOADR_qimm   ; inline operand = 5
  $8533  B8                         UDIV
  $8534  B4                         POPR
  $8535  BB                         ADD
  $8536  8F 64                      BYTE_ADD_imm1          +100
  $8538  A2 FF FF                   BYTE_STORE_far         $FFFF
  $853B  60                         PUSH_qimm   ; inline operand = 0
  $853C  3D                         PUSH_quick   ; inline operand = 13
  $853D  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $8541  B3                         PUSHL
  $8542  0D                         LOADL_quick   ; inline operand = 13
  $8543  78                         ADD_qimm   ; inline operand = 8
  $8544  D3                         BYTE_DEREF
  $8545  B3                         PUSHL
  $8546  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $8549  55                         LOADR_qimm   ; inline operand = 5
  $854A  B5                         MULT
  $854B  B4                         POPR
  $854C  BB                         ADD
  $854D  B4                         POPR
  $854E  BB                         ADD
  $854F  B3                         PUSHL
  $8550  DE FF FF                   LEAL_far               $FFFF
  $8553  B3                         PUSHL
  $8554  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
 >$8558  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $855B  CF                         RETURN

; ============================================================
; sub $855C   (frame_off=-1, body @ $8561)
; ============================================================
  $8561  8D 1E                      BYTE_PUSH_imm1         +30
  $8563  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8567  B3                         PUSHL
  $8568  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $856B  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {bytecode}, $02
  $856F  B3                         PUSHL
  $8570  0D                         LOADL_quick   ; inline operand = 13
  $8571  74                         ADD_qimm   ; inline operand = 4
  $8572  D3                         BYTE_DEREF
  $8573  B3                         PUSHL
  $8574  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8577  76                         ADD_qimm   ; inline operand = 6
  $8578  D3                         BYTE_DEREF
  $8579  B4                         POPR
  $857A  BB                         ADD
  $857B  51                         LOADR_qimm   ; inline operand = 1
  $857C  BE                         URSHIFT
  $857D  B4                         POPR
  $857E  BB                         ADD
  $857F  B4                         POPR
  $8580  BB                         ADD
  $8581  8F 19                      BYTE_ADD_imm1          +25
  $8583  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8586  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $8589  53                         LOADR_qimm   ; inline operand = 3
  $858A  B5                         MULT
  $858B  B3                         PUSHL
  $858C  3C                         PUSH_quick   ; inline operand = 12
  $858D  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {bytecode}, $02
  $8591  D2                         LSHIFT1
  $8592  B4                         POPR
  $8593  BB                         ADD
  $8594  B3                         PUSHL
  $8595  DE FF FF                   LEAL_far               $FFFF
  $8598  B3                         PUSHL
  $8599  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $859D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85A0  CF                         RETURN

; ============================================================
; sub $85A1   (frame_off=-1, body @ $85A6)
; ============================================================
  $85A6  0D                         LOADL_quick   ; inline operand = 13
  $85A7  76                         ADD_qimm   ; inline operand = 6
  $85A8  D3                         BYTE_DEREF
  $85A9  53                         LOADR_qimm   ; inline operand = 3
  $85AA  B8                         UDIV
  $85AB  B3                         PUSHL
  $85AC  0C                         LOADL_quick   ; inline operand = 12
  $85AD  B0                         DEREF
  $85AE  B3                         PUSHL
  $85AF  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $85B2  E9 95 84 04                CALL_abs_imm1          $8495 (officer_diff) {bytecode}, $04
  $85B6  51                         LOADR_qimm   ; inline operand = 1
  $85B7  BE                         URSHIFT
  $85B8  B3                         PUSHL
  $85B9  89 32                      BYTE_LOADL_imm1        +50
  $85BB  B4                         POPR
  $85BC  BC                         SUB
  $85BD  B3                         PUSHL
  $85BE  A4 2C 78                   LOADL_abs              $782C (active_lord)
  $85C1  76                         ADD_qimm   ; inline operand = 6
  $85C2  D3                         BYTE_DEREF
  $85C3  B3                         PUSHL
  $85C4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $85C7  76                         ADD_qimm   ; inline operand = 6
  $85C8  D3                         BYTE_DEREF
  $85C9  B4                         POPR
  $85CA  BB                         ADD
  $85CB  51                         LOADR_qimm   ; inline operand = 1
  $85CC  BE                         URSHIFT
  $85CD  B4                         POPR
  $85CE  BB                         ADD
  $85CF  B4                         POPR
  $85D0  BB                         ADD
  $85D1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $85D4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $85D7  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $85DA  BC                         SUB
  $85DB  8B 22                      BYTE_LOADR_imm1        +34
  $85DD  B8                         UDIV
  $85DE  1C                         LOADR_quick   ; inline operand = 12
  $85DF  BB                         ADD
  $85E0  7E                         ADD_qimm   ; inline operand = 14
  $85E1  D3                         BYTE_DEREF
  $85E2  B3                         PUSHL
  $85E3  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $85E6  55                         LOADR_qimm   ; inline operand = 5
  $85E7  B5                         MULT
  $85E8  B4                         POPR
  $85E9  BB                         ADD
  $85EA  B3                         PUSHL
  $85EB  DE FF FF                   LEAL_far               $FFFF
  $85EE  B3                         PUSHL
  $85EF  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $85F3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85F6  CF                         RETURN

; ============================================================
; sub $85F7   (frame_off=-1, body @ $85FC)
; ============================================================
  $85FC  61                         PUSH_qimm   ; inline operand = 1
  $85FD  3C                         PUSH_quick   ; inline operand = 12
  $85FE  E9 A1 96 04                CALL_abs_imm1          $96A1 (build_target_province_list) {bytecode}, $04
  $8602  D7 07 86                   JUMPT_abs              $8607
  $8605  40                         LOADL_qimm   ; inline operand = 0
  $8606  CF                         RETURN
 >$8607  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $860A  B3                         PUSHL
  $860B  44                         LOADL_qimm   ; inline operand = 4
  $860C  B4                         POPR
  $860D  BC                         SUB
  $860E  53                         LOADR_qimm   ; inline operand = 3
  $860F  B5                         MULT
  $8610  B3                         PUSHL
  $8611  A0 0F 00                   BYTE_LOADL_far         $000F
  $8614  B3                         PUSHL
  $8615  0C                         LOADL_quick   ; inline operand = 12
  $8616  B0                         DEREF
  $8617  B3                         PUSHL
  $8618  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $861C  B3                         PUSHL
  $861D  0D                         LOADL_quick   ; inline operand = 13
  $861E  76                         ADD_qimm   ; inline operand = 6
  $861F  D3                         BYTE_DEREF
  $8620  B3                         PUSHL
  $8621  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8624  76                         ADD_qimm   ; inline operand = 6
  $8625  D3                         BYTE_DEREF
  $8626  B3                         PUSHL
  $8627  0F                         LOADL_quick   ; inline operand = 15
  $8628  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $862B  BC                         SUB
  $862C  8B 22                      BYTE_LOADR_imm1        +34
  $862E  B8                         UDIV
  $862F  1C                         LOADR_quick   ; inline operand = 12
  $8630  BB                         ADD
  $8631  7E                         ADD_qimm   ; inline operand = 14
  $8632  D3                         BYTE_DEREF
  $8633  D2                         LSHIFT1
  $8634  B4                         POPR
  $8635  BB                         ADD
  $8636  B4                         POPR
  $8637  BB                         ADD
  $8638  B4                         POPR
  $8639  BB                         ADD
  $863A  53                         LOADR_qimm   ; inline operand = 3
  $863B  B8                         UDIV
  $863C  B4                         POPR
  $863D  BB                         ADD
  $863E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8641  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8644  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8647  BC                         SUB
  $8648  8B 22                      BYTE_LOADR_imm1        +34
  $864A  B8                         UDIV
  $864B  1C                         LOADR_quick   ; inline operand = 12
  $864C  BB                         ADD
  $864D  7E                         ADD_qimm   ; inline operand = 14
  $864E  D3                         BYTE_DEREF
  $864F  B3                         PUSHL
  $8650  DE FF FF                   LEAL_far               $FFFF
  $8653  B3                         PUSHL
  $8654  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $8658  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $865B  CF                         RETURN

; ============================================================
; sub $865C   (frame_off=+0, body @ $8661)
; ============================================================
  $8661  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $8664  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8668  B3                         PUSHL
  $8669  62                         PUSH_qimm   ; inline operand = 2
  $866A  3D                         PUSH_quick   ; inline operand = 13
  $866B  3C                         PUSH_quick   ; inline operand = 12
  $866C  E9 F7 85 08                CALL_abs_imm1          $85F7 (score_develop) {bytecode}, $08
  $8670  CF                         RETURN

; ============================================================
; sub $8671   (frame_off=-1, body @ $8676)
; ============================================================
  $8676  0C                         LOADL_quick   ; inline operand = 12
  $8677  A6 10 7C                   LOADR_abs              $7C10
  $867A  C0                         CMPEQ
  $867B  D8 82 86                   JUMPF_abs              $8682
  $867E  40                         LOADL_qimm   ; inline operand = 0
  $867F  D6 8C 86                   JUMP_abs               $868C
 >$8682  AA 07 7C                   PUSH_abs               $7C07 (conquest_target_prov)
  $8685  61                         PUSH_qimm   ; inline operand = 1
  $8686  3D                         PUSH_quick   ; inline operand = 13
  $8687  3C                         PUSH_quick   ; inline operand = 12
  $8688  E9 F7 85 08                CALL_abs_imm1          $85F7 (score_develop) {bytecode}, $08
 >$868C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $868F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8692  CF                         RETURN

; ============================================================
; sub $8693   (frame_off=-2, body @ $8698)
; ============================================================
  $8698  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $869B  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $869E  BC                         SUB
  $869F  8B 22                      BYTE_LOADR_imm1        +34
  $86A1  B8                         UDIV
  $86A2  A2 FE FF                   BYTE_STORE_far         $FFFE
  $86A5  0D                         LOADL_quick   ; inline operand = 13
  $86A6  76                         ADD_qimm   ; inline operand = 6
  $86A7  D3                         BYTE_DEREF
  $86A8  B3                         PUSHL
  $86A9  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $86AC  76                         ADD_qimm   ; inline operand = 6
  $86AD  D3                         BYTE_DEREF
  $86AE  B4                         POPR
  $86AF  BB                         ADD
  $86B0  51                         LOADR_qimm   ; inline operand = 1
  $86B1  BE                         URSHIFT
  $86B2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $86B5  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $86B8  55                         LOADR_qimm   ; inline operand = 5
  $86B9  B5                         MULT
  $86BA  B3                         PUSHL
  $86BB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86BE  1C                         LOADR_quick   ; inline operand = 12
  $86BF  BB                         ADD
  $86C0  7E                         ADD_qimm   ; inline operand = 14
  $86C1  D3                         BYTE_DEREF
  $86C2  53                         LOADR_qimm   ; inline operand = 3
  $86C3  B8                         UDIV
  $86C4  B4                         POPR
  $86C5  BB                         ADD
  $86C6  B3                         PUSHL
  $86C7  DE FF FF                   LEAL_far               $FFFF
  $86CA  B3                         PUSHL
  $86CB  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $86CF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86D2  B3                         PUSHL
  $86D3  0C                         LOADL_quick   ; inline operand = 12
  $86D4  78                         ADD_qimm   ; inline operand = 8
  $86D5  D3                         BYTE_DEREF
  $86D6  B4                         POPR
  $86D7  C0                         CMPEQ
  $86D8  D8 E4 86                   JUMPF_abs              $86E4
  $86DB  42                         LOADL_qimm   ; inline operand = 2
  $86DC  CD                         SWAP
  $86DD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86E0  B5                         MULT
  $86E1  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$86E4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $86E7  B3                         PUSHL
  $86E8  0C                         LOADL_quick   ; inline operand = 12
  $86E9  79                         ADD_qimm   ; inline operand = 9
  $86EA  D3                         BYTE_DEREF
  $86EB  B4                         POPR
  $86EC  C0                         CMPEQ
  $86ED  D8 F9 86                   JUMPF_abs              $86F9
  $86F0  43                         LOADL_qimm   ; inline operand = 3
  $86F1  CD                         SWAP
  $86F2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86F5  B8                         UDIV
  $86F6  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$86F9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86FC  CF                         RETURN

; ============================================================
; sub $86FD   (frame_off=-3, body @ $8702)
; ============================================================
  $8702  0C                         LOADL_quick   ; inline operand = 12
  $8703  76                         ADD_qimm   ; inline operand = 6
  $8704  B0                         DEREF
  $8705  2B                         STORE_quick   ; inline operand = 11
  $8706  40                         LOADL_qimm   ; inline operand = 0
  $8707  A2 FD FF                   BYTE_STORE_far         $FFFD
  $870A  D6 18 87                   JUMP_abs               $8718
 >$870D  0B                         LOADL_quick   ; inline operand = 11
  $870E  B0                         DEREF
  $870F  2B                         STORE_quick   ; inline operand = 11
  $8710  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8713  D0                         INC
  $8714  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8717  D1                         DEC
 >$8718  0B                         LOADL_quick   ; inline operand = 11
  $8719  D7 0D 87                   JUMPT_abs              $870D
  $871C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $871F  CF                         RETURN

; ============================================================
; sub $8720   (frame_off=-1, body @ $8725)
; ============================================================
  $8725  0D                         LOADL_quick   ; inline operand = 13
  $8726  76                         ADD_qimm   ; inline operand = 6
  $8727  D3                         BYTE_DEREF
  $8728  51                         LOADR_qimm   ; inline operand = 1
  $8729  BE                         URSHIFT
  $872A  B3                         PUSHL
  $872B  0D                         LOADL_quick   ; inline operand = 13
  $872C  74                         ADD_qimm   ; inline operand = 4
  $872D  D3                         BYTE_DEREF
  $872E  53                         LOADR_qimm   ; inline operand = 3
  $872F  B8                         UDIV
  $8730  B4                         POPR
  $8731  BB                         ADD
  $8732  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8735  8D 14                      BYTE_PUSH_imm1         +20
  $8737  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $873B  B3                         PUSHL
  $873C  DE FF FF                   LEAL_far               $FFFF
  $873F  B3                         PUSHL
  $8740  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $8744  0C                         LOADL_quick   ; inline operand = 12
  $8745  76                         ADD_qimm   ; inline operand = 6
  $8746  B0                         DEREF
  $8747  D7 4E 87                   JUMPT_abs              $874E
  $874A  40                         LOADL_qimm   ; inline operand = 0
  $874B  D6 51 87                   JUMP_abs               $8751
 >$874E  A0 FF FF                   BYTE_LOADL_far         $FFFF
 >$8751  CF                         RETURN

; ============================================================
; sub $8752   (frame_off=-4, body @ $8757)
; ============================================================
  $8757  0C                         LOADL_quick   ; inline operand = 12
  $8758  74                         ADD_qimm   ; inline operand = 4
  $8759  2B                         STORE_quick   ; inline operand = 11
  $875A  A0 0F 00                   BYTE_LOADL_far         $000F
  $875D  D9 03 00 00 00 6E 87 01 00 90 87 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$876E 1=>$8790 2=>$879E default=>$87BA
 >$876E  0B                         LOADL_quick   ; inline operand = 11
  $876F  72                         ADD_qimm   ; inline operand = 2
  $8770  D3                         BYTE_DEREF
  $8771  B3                         PUSHL
  $8772  0B                         LOADL_quick   ; inline operand = 11
  $8773  D3                         BYTE_DEREF
 >$8774  B4                         POPR
  $8775  BB                         ADD
 >$8776  2A                         STORE_quick   ; inline operand = 10
  $8777  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $877A  73                         ADD_qimm   ; inline operand = 3
  $877B  8B 32                      BYTE_LOADR_imm1        +50
  $877D  B5                         MULT
  $877E  B3                         PUSHL
  $877F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8782  76                         ADD_qimm   ; inline operand = 6
  $8783  D3                         BYTE_DEREF
  $8784  1A                         LOADR_quick   ; inline operand = 10
  $8785  BB                         ADD
  $8786  B3                         PUSHL
  $8787  A0 11 00                   BYTE_LOADL_far         $0011
  $878A  B3                         PUSHL
  $878B  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $878F  CF                         RETURN
 >$8790  0B                         LOADL_quick   ; inline operand = 11
  $8791  72                         ADD_qimm   ; inline operand = 2
  $8792  D3                         BYTE_DEREF
  $8793  B3                         PUSHL
  $8794  0B                         LOADL_quick   ; inline operand = 11
  $8795  D0                         INC
  $8796  D3                         BYTE_DEREF
  $8797  53                         LOADR_qimm   ; inline operand = 3
  $8798  B5                         MULT
 >$8799  B4                         POPR
  $879A  BC                         SUB
  $879B  D6 76 87                   JUMP_abs               $8776
 >$879E  0B                         LOADL_quick   ; inline operand = 11
  $879F  72                         ADD_qimm   ; inline operand = 2
  $87A0  D3                         BYTE_DEREF
  $87A1  B3                         PUSHL
  $87A2  62                         PUSH_qimm   ; inline operand = 2
  $87A3  3C                         PUSH_quick   ; inline operand = 12
  $87A4  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $87A8  B3                         PUSHL
  $87A9  60                         PUSH_qimm   ; inline operand = 0
  $87AA  3C                         PUSH_quick   ; inline operand = 12
  $87AB  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $87AF  B3                         PUSHL
  $87B0  89 64                      BYTE_LOADL_imm1        +100
  $87B2  B4                         POPR
  $87B3  BC                         SUB
  $87B4  D2                         LSHIFT1
  $87B5  B4                         POPR
  $87B6  BB                         ADD
  $87B7  D6 99 87                   JUMP_abs               $8799
 >$87BA  0D                         LOADL_quick   ; inline operand = 13
  $87BB  76                         ADD_qimm   ; inline operand = 6
  $87BC  D3                         BYTE_DEREF
  $87BD  B3                         PUSHL
  $87BE  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $87C1  76                         ADD_qimm   ; inline operand = 6
  $87C2  D3                         BYTE_DEREF
  $87C3  D2                         LSHIFT1
  $87C4  D6 74 87                   JUMP_abs               $8774

; ============================================================
; sub $87C7   (frame_off=-1, body @ $87CC)
; ============================================================
  $87CC  0C                         LOADL_quick   ; inline operand = 12
  $87CD  72                         ADD_qimm   ; inline operand = 2
  $87CE  D3                         BYTE_DEREF
  $87CF  52                         LOADR_qimm   ; inline operand = 2
  $87D0  DA                         AND
  $87D1  D8 F0 87                   JUMPF_abs              $87F0
  $87D4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $87D7  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $87DA  BC                         SUB
  $87DB  8B 22                      BYTE_LOADR_imm1        +34
  $87DD  B8                         UDIV
  $87DE  B3                         PUSHL
  $87DF  0C                         LOADL_quick   ; inline operand = 12
  $87E0  7A                         ADD_qimm   ; inline operand = 10
  $87E1  D3                         BYTE_DEREF
  $87E2  B4                         POPR
  $87E3  C0                         CMPEQ
  $87E4  D8 EC 87                   JUMPF_abs              $87EC
  $87E7  89 64                      BYTE_LOADL_imm1        +100
  $87E9  D6 3D 88                   JUMP_abs               $883D
 >$87EC  40                         LOADL_qimm   ; inline operand = 0
  $87ED  D6 3D 88                   JUMP_abs               $883D
 >$87F0  60                         PUSH_qimm   ; inline operand = 0
  $87F1  3C                         PUSH_quick   ; inline operand = 12
  $87F2  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $87F6  B3                         PUSHL
  $87F7  60                         PUSH_qimm   ; inline operand = 0
  $87F8  3C                         PUSH_quick   ; inline operand = 12
  $87F9  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $87FD  B0                         DEREF
  $87FE  B3                         PUSHL
  $87FF  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8803  B4                         POPR
  $8804  DA                         AND
  $8805  D7 11 88                   JUMPT_abs              $8811
  $8808  0C                         LOADL_quick   ; inline operand = 12
  $8809  78                         ADD_qimm   ; inline operand = 8
  $880A  D3                         BYTE_DEREF
  $880B  8B 64                      BYTE_LOADR_imm1        +100
  $880D  C0                         CMPEQ
  $880E  D8 15 88                   JUMPF_abs              $8815
 >$8811  40                         LOADL_qimm   ; inline operand = 0
  $8812  D6 28 88                   JUMP_abs               $8828
 >$8815  0C                         LOADL_quick   ; inline operand = 12
  $8816  78                         ADD_qimm   ; inline operand = 8
  $8817  D3                         BYTE_DEREF
  $8818  B3                         PUSHL
  $8819  89 64                      BYTE_LOADL_imm1        +100
  $881B  B4                         POPR
  $881C  BC                         SUB
  $881D  B3                         PUSHL
  $881E  A0 0F 00                   BYTE_LOADL_far         $000F
  $8821  B3                         PUSHL
  $8822  3D                         PUSH_quick   ; inline operand = 13
  $8823  3C                         PUSH_quick   ; inline operand = 12
  $8824  E9 52 87 08                CALL_abs_imm1          $8752 (calc_develop_amount) {bytecode}, $08
 >$8828  A2 FF FF                   BYTE_STORE_far         $FFFF
  $882B  3D                         PUSH_quick   ; inline operand = 13
  $882C  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $8830  D8 40 88                   JUMPF_abs              $8840
  $8833  8D 6E                      BYTE_PUSH_imm1         +110
  $8835  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8838  B3                         PUSHL
  $8839  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
 >$883D  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8840  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8843  CF                         RETURN

; ============================================================
; sub $8844   (frame_off=-1, body @ $8849)
; ============================================================
  $8849  6A                         PUSH_qimm   ; inline operand = 10
  $884A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $884E  B3                         PUSHL
  $884F  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $8852  3C                         PUSH_quick   ; inline operand = 12
  $8853  E9 95 84 04                CALL_abs_imm1          $8495 (officer_diff) {bytecode}, $04
  $8857  51                         LOADR_qimm   ; inline operand = 1
  $8858  BE                         URSHIFT
  $8859  B3                         PUSHL
  $885A  89 78                      BYTE_LOADL_imm1        +120
  $885C  B4                         POPR
  $885D  BC                         SUB
  $885E  B4                         POPR
  $885F  BC                         SUB
  $8860  B3                         PUSHL
  $8861  A0 0F 00                   BYTE_LOADL_far         $000F
  $8864  B3                         PUSHL
  $8865  3D                         PUSH_quick   ; inline operand = 13
  $8866  3C                         PUSH_quick   ; inline operand = 12
  $8867  E9 52 87 08                CALL_abs_imm1          $8752 (calc_develop_amount) {bytecode}, $08
  $886B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $886E  0C                         LOADL_quick   ; inline operand = 12
  $886F  72                         ADD_qimm   ; inline operand = 2
  $8870  D3                         BYTE_DEREF
  $8871  52                         LOADR_qimm   ; inline operand = 2
  $8872  DA                         AND
  $8873  D8 7F 88                   JUMPF_abs              $887F
  $8876  42                         LOADL_qimm   ; inline operand = 2
  $8877  CD                         SWAP
  $8878  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $887B  B5                         MULT
  $887C  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$887F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8882  CF                         RETURN

; ============================================================
; sub $8883   (frame_off=-2, body @ $8888)
; ============================================================
  $8888  A5 2F 7D                   BYTE_LOADL_abs         $7D2F
  $888B  D0                         INC
  $888C  A9 2F 7D                   BYTE_STORE_abs         $7D2F
  $888F  A5 2F 7D                   BYTE_LOADL_abs         $7D2F
  $8892  53                         LOADR_qimm   ; inline operand = 3
  $8893  BE                         URSHIFT
  $8894  53                         LOADR_qimm   ; inline operand = 3
  $8895  BA                         UMOD
  $8896  D2                         LSHIFT1
  $8897  D2                         LSHIFT1
  $8898  A2 FE FF                   BYTE_STORE_far         $FFFE
  $889B  A0 0F 00                   BYTE_LOADL_far         $000F
  $889E  D8 A6 88                   JUMPF_abs              $88A6
  $88A1  89 40                      BYTE_LOADL_imm1        +64
  $88A3  D6 A7 88                   JUMP_abs               $88A7
 >$88A6  40                         LOADL_qimm   ; inline operand = 0
 >$88A7  B3                         PUSHL
  $88A8  A5 F1 7B                   BYTE_LOADL_abs         $7BF1 (march_sprite_mode)
  $88AB  B4                         POPR
  $88AC  DB                         OR
  $88AD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $88B0  A0 11 00                   BYTE_LOADL_far         $0011
  $88B3  D8 CC 88                   JUMPF_abs              $88CC
  $88B6  A0 0F 00                   BYTE_LOADL_far         $000F
  $88B9  D8 C1 88                   JUMPF_abs              $88C1
  $88BC  89 6C                      BYTE_LOADL_imm1        +108
  $88BE  D6 C3 88                   JUMP_abs               $88C3
 >$88C1  89 6B                      BYTE_LOADL_imm1        +107
 >$88C3  B3                         PUSHL
  $88C4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88C7  B4                         POPR
  $88C8  BB                         ADD
  $88C9  D6 CD 88                   JUMP_abs               $88CD
 >$88CC  40                         LOADL_qimm   ; inline operand = 0
 >$88CD  B3                         PUSHL
  $88CE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88D1  B3                         PUSHL
  $88D2  A0 11 00                   BYTE_LOADL_far         $0011
  $88D5  D8 DE 88                   JUMPF_abs              $88DE
  $88D8  0D                         LOADL_quick   ; inline operand = 13
  $88D9  8F F8                      BYTE_ADD_imm1          -8
  $88DB  D6 E1 88                   JUMP_abs               $88E1
 >$88DE  8A F8 00                   LOADL_imm2             $00F8
 >$88E1  B3                         PUSHL
  $88E2  0C                         LOADL_quick   ; inline operand = 12
  $88E3  8F FC                      BYTE_ADD_imm1          -4
  $88E5  B3                         PUSHL
  $88E6  8D 3C                      BYTE_PUSH_imm1         +60
  $88E8  69                         PUSH_qimm   ; inline operand = 9
  $88E9  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $88ED  A0 11 00                   BYTE_LOADL_far         $0011
  $88F0  D8 09 89                   JUMPF_abs              $8909
  $88F3  A0 0F 00                   BYTE_LOADL_far         $000F
  $88F6  D8 FE 88                   JUMPF_abs              $88FE
  $88F9  89 6B                      BYTE_LOADL_imm1        +107
  $88FB  D6 00 89                   JUMP_abs               $8900
 >$88FE  89 6C                      BYTE_LOADL_imm1        +108
 >$8900  B3                         PUSHL
  $8901  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8904  B4                         POPR
  $8905  BB                         ADD
  $8906  D6 0A 89                   JUMP_abs               $890A
 >$8909  40                         LOADL_qimm   ; inline operand = 0
 >$890A  B3                         PUSHL
  $890B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $890E  B3                         PUSHL
  $890F  A0 11 00                   BYTE_LOADL_far         $0011
  $8912  D8 1B 89                   JUMPF_abs              $891B
  $8915  0D                         LOADL_quick   ; inline operand = 13
  $8916  8F F8                      BYTE_ADD_imm1          -8
  $8918  D6 1E 89                   JUMP_abs               $891E
 >$891B  8A F8 00                   LOADL_imm2             $00F8
 >$891E  B3                         PUSHL
  $891F  0C                         LOADL_quick   ; inline operand = 12
  $8920  74                         ADD_qimm   ; inline operand = 4
  $8921  B3                         PUSHL
  $8922  8D 3D                      BYTE_PUSH_imm1         +61
  $8924  69                         PUSH_qimm   ; inline operand = 9
  $8925  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $8929  A0 11 00                   BYTE_LOADL_far         $0011
  $892C  D8 45 89                   JUMPF_abs              $8945
  $892F  A0 0F 00                   BYTE_LOADL_far         $000F
  $8932  D8 3A 89                   JUMPF_abs              $893A
  $8935  89 6E                      BYTE_LOADL_imm1        +110
  $8937  D6 3C 89                   JUMP_abs               $893C
 >$893A  89 6D                      BYTE_LOADL_imm1        +109
 >$893C  B3                         PUSHL
  $893D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8940  B4                         POPR
  $8941  BB                         ADD
  $8942  D6 46 89                   JUMP_abs               $8946
 >$8945  40                         LOADL_qimm   ; inline operand = 0
 >$8946  B3                         PUSHL
  $8947  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $894A  B3                         PUSHL
  $894B  A0 11 00                   BYTE_LOADL_far         $0011
  $894E  D8 55 89                   JUMPF_abs              $8955
  $8951  0D                         LOADL_quick   ; inline operand = 13
  $8952  D6 58 89                   JUMP_abs               $8958
 >$8955  8A F8 00                   LOADL_imm2             $00F8
 >$8958  B3                         PUSHL
  $8959  0C                         LOADL_quick   ; inline operand = 12
  $895A  8F FC                      BYTE_ADD_imm1          -4
  $895C  B3                         PUSHL
  $895D  8D 3E                      BYTE_PUSH_imm1         +62
  $895F  69                         PUSH_qimm   ; inline operand = 9
  $8960  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $8964  A0 11 00                   BYTE_LOADL_far         $0011
  $8967  D8 80 89                   JUMPF_abs              $8980
  $896A  A0 0F 00                   BYTE_LOADL_far         $000F
  $896D  D8 75 89                   JUMPF_abs              $8975
  $8970  89 6D                      BYTE_LOADL_imm1        +109
  $8972  D6 77 89                   JUMP_abs               $8977
 >$8975  89 6E                      BYTE_LOADL_imm1        +110
 >$8977  B3                         PUSHL
  $8978  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $897B  B4                         POPR
  $897C  BB                         ADD
  $897D  D6 81 89                   JUMP_abs               $8981
 >$8980  40                         LOADL_qimm   ; inline operand = 0
 >$8981  B3                         PUSHL
  $8982  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8985  B3                         PUSHL
  $8986  A0 11 00                   BYTE_LOADL_far         $0011
  $8989  D8 90 89                   JUMPF_abs              $8990
  $898C  0D                         LOADL_quick   ; inline operand = 13
  $898D  D6 93 89                   JUMP_abs               $8993
 >$8990  8A F8 00                   LOADL_imm2             $00F8
 >$8993  B3                         PUSHL
  $8994  0C                         LOADL_quick   ; inline operand = 12
  $8995  74                         ADD_qimm   ; inline operand = 4
  $8996  B3                         PUSHL
  $8997  8D 3F                      BYTE_PUSH_imm1         +63
  $8999  69                         PUSH_qimm   ; inline operand = 9
  $899A  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $899E  CF                         RETURN

; ============================================================
; sub $899F   (frame_off=-1, body @ $89A4)
; ============================================================
  $89A4  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {bytecode}
  $89A7  61                         PUSH_qimm   ; inline operand = 1
  $89A8  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $89AC  0C                         LOADL_quick   ; inline operand = 12
  $89AD  8B 1E                      BYTE_LOADR_imm1        +30
  $89AF  C8                         UCMPGT
  $89B0  D8 C4 89                   JUMPF_abs              $89C4
  $89B3  0C                         LOADL_quick   ; inline operand = 12
  $89B4  8F E1                      BYTE_ADD_imm1          -31
  $89B6  D2                         LSHIFT1
  $89B7  8C 5F DE                   LOADR_imm2             $DE5F
  $89BA  BB                         ADD
  $89BB  B0                         DEREF
  $89BC  B3                         PUSHL
  $89BD  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $89C1  D6 EC 89                   JUMP_abs               $89EC
 >$89C4  62                         PUSH_qimm   ; inline operand = 2
  $89C5  64                         PUSH_qimm   ; inline operand = 4
  $89C6  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $89CA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $89CD  8E FA 00                   PUSH_imm2              $00FA
  $89D0  62                         PUSH_qimm   ; inline operand = 2
  $89D1  63                         PUSH_qimm   ; inline operand = 3
  $89D2  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $89D6  0C                         LOADL_quick   ; inline operand = 12
  $89D7  D2                         LSHIFT1
  $89D8  8C 3A B3                   LOADR_imm2             $B33A
  $89DB  BB                         ADD
  $89DC  B0                         DEREF
  $89DD  B3                         PUSHL
  $89DE  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $89E2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89E5  B3                         PUSHL
  $89E6  62                         PUSH_qimm   ; inline operand = 2
  $89E7  63                         PUSH_qimm   ; inline operand = 3
  $89E8  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
 >$89EC  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $89EF  CF                         RETURN

; ============================================================
; sub $89F0   (frame_off=+0, body @ $89F5)
; ============================================================
  $89F5  63                         PUSH_qimm   ; inline operand = 3
  $89F6  8E 7A A5                   PUSH_imm2              $A57A
  $89F9  8E E0 00                   PUSH_imm2              $00E0
  $89FC  62                         PUSH_qimm   ; inline operand = 2
  $89FD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8A01  8E 7A 7D                   PUSH_imm2              $7D7A
  $8A04  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8A08  CF                         RETURN

; ============================================================
; sub $8A09   (frame_off=+0, body @ $8A0E)
; ============================================================
  $8A0E  3C                         PUSH_quick   ; inline operand = 12
  $8A0F  8D 15                      BYTE_PUSH_imm1         +21
  $8A11  62                         PUSH_qimm   ; inline operand = 2
  $8A12  8E 4E A2                   PUSH_imm2              $A24E
  $8A15  8E E0 00                   PUSH_imm2              $00E0
  $8A18  62                         PUSH_qimm   ; inline operand = 2
  $8A19  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8A1D  AC F0 89                   CALL_abs               $89F0 (draw_msg_banner) {bytecode}
  $8A20  CF                         RETURN

; ============================================================
; sub $8A21   (frame_off=-93, body @ $8A26)
; ============================================================
  $8A26  62                         PUSH_qimm   ; inline operand = 2
  $8A27  DE A4 FF                   LEAL_far               $FFA4
  $8A2A  B3                         PUSHL
  $8A2B  A0 0B 00                   BYTE_LOADL_far         $000B
  $8A2E  D2                         LSHIFT1
  $8A2F  8C 04 AF                   LOADR_imm2             $AF04
  $8A32  BB                         ADD
  $8A33  B3                         PUSHL
  $8A34  8E F5 00                   PUSH_imm2              $00F5
  $8A37  62                         PUSH_qimm   ; inline operand = 2
  $8A38  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $8A3C  8D 55                      BYTE_PUSH_imm1         +85
  $8A3E  DE A6 FF                   LEAL_far               $FFA6
  $8A41  B3                         PUSHL
  $8A42  87 A4                      PUSH_near              $A4
  $8A44  8E F5 00                   PUSH_imm2              $00F5
  $8A47  62                         PUSH_qimm   ; inline operand = 2
  $8A48  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $8A4C  DE A6 FF                   LEAL_far               $FFA6
  $8A4F  B3                         PUSHL
  $8A50  8E 7A 7D                   PUSH_imm2              $7D7A
  $8A53  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8A57  CF                         RETURN

; ============================================================
; sub $8A58   (frame_off=+0, body @ $8A5D)
; ============================================================
  $8A5D  A5 4F 7D                   BYTE_LOADL_abs         $7D4F (portrait_drawn)
  $8A60  D7 7E 8A                   JUMPT_abs              $8A7E
  $8A63  61                         PUSH_qimm   ; inline operand = 1
  $8A64  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $8A67  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8A6B  B3                         PUSHL
  $8A6C  8D 15                      BYTE_PUSH_imm1         +21
  $8A6E  62                         PUSH_qimm   ; inline operand = 2
  $8A6F  8E 4E A2                   PUSH_imm2              $A24E
  $8A72  8E E0 00                   PUSH_imm2              $00E0
  $8A75  62                         PUSH_qimm   ; inline operand = 2
  $8A76  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8A7A  41                         LOADL_qimm   ; inline operand = 1
  $8A7B  A9 4F 7D                   BYTE_STORE_abs         $7D4F (portrait_drawn)
 >$8A7E  AC F0 89                   CALL_abs               $89F0 (draw_msg_banner) {bytecode}
  $8A81  CF                         RETURN

; ============================================================
; sub $8A82   (frame_off=+0, body @ $8A87)
; ============================================================
  $8A87  8E A6 9E                   PUSH_imm2              $9EA6
  $8A8A  8E 7A 7D                   PUSH_imm2              $7D7A
  $8A8D  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $8A91  60                         PUSH_qimm   ; inline operand = 0
  $8A92  3D                         PUSH_quick   ; inline operand = 13
  $8A93  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8A97  B0                         DEREF
  $8A98  B3                         PUSHL
  $8A99  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8A9D  B3                         PUSHL
  $8A9E  8E 7A 7D                   PUSH_imm2              $7D7A
  $8AA1  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8AA5  A0 0B 00                   BYTE_LOADL_far         $000B
  $8AA8  D1                         DEC
  $8AA9  D5 00 00 04 00 D7 8A B8 8A B8 8A B8 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$8AB8 1=>$8AB8 2=>$8AB8 3=>$8AD1 default=>$8AD7
 >$8AB8  A0 0B 00                   BYTE_LOADL_far         $000B
  $8ABB  D1                         DEC
  $8ABC  D2                         LSHIFT1
  $8ABD  8C A0 DE                   LOADR_imm2             $DEA0
  $8AC0  BB                         ADD
  $8AC1  B0                         DEREF
  $8AC2  B3                         PUSHL
 >$8AC3  8E 7A 7D                   PUSH_imm2              $7D7A
  $8AC6  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $8ACA  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {bytecode}
  $8ACD  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $8AD0  CF                         RETURN
 >$8AD1  AA A4 DE                   PUSH_abs               $DEA4
  $8AD4  D6 C3 8A                   JUMP_abs               $8AC3
 >$8AD7  CF                         RETURN

; ============================================================
; sub $8AD8   (frame_off=-1, body @ $8ADD)
; ============================================================
  $8ADD  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $8AE0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8AE3  8A C0 00                   LOADL_imm2             $00C0
  $8AE6  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8AE9  0C                         LOADL_quick   ; inline operand = 12
  $8AEA  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8AED  BC                         SUB
  $8AEE  8B 19                      BYTE_LOADR_imm1        +25
  $8AF0  B8                         UDIV
  $8AF1  B3                         PUSHL
  $8AF2  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $8AF5  B4                         POPR
  $8AF6  DB                         OR
  $8AF7  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8AFA  8E E6 00                   PUSH_imm2              $00E6
  $8AFD  62                         PUSH_qimm   ; inline operand = 2
  $8AFE  62                         PUSH_qimm   ; inline operand = 2
  $8AFF  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8B03  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B06  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $8B09  CF                         RETURN

; ============================================================
; sub $8B0A   (frame_off=-2, body @ $8B0F)
; ============================================================
  $8B0F  8E F5 B1                   PUSH_imm2              $B1F5
  $8B12  8E F0 00                   PUSH_imm2              $00F0
  $8B15  62                         PUSH_qimm   ; inline operand = 2
  $8B16  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8B1A  69                         PUSH_qimm   ; inline operand = 9
  $8B1B  62                         PUSH_qimm   ; inline operand = 2
  $8B1C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8B20  0C                         LOADL_quick   ; inline operand = 12
  $8B21  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8B24  BC                         SUB
  $8B25  8B 19                      BYTE_LOADR_imm1        +25
  $8B27  B8                         UDIV
  $8B28  D0                         INC
  $8B29  B3                         PUSHL
  $8B2A  60                         PUSH_qimm   ; inline operand = 0
  $8B2B  3C                         PUSH_quick   ; inline operand = 12
  $8B2C  E9 CC C2 04                CALL_abs_imm1          $C2CC (draw_record_icon) {bytecode}, $04
  $8B30  B3                         PUSHL
  $8B31  8E A8 9E                   PUSH_imm2              $9EA8 (msg_r_5s_zhou)
  $8B34  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $8B38  3C                         PUSH_quick   ; inline operand = 12
  $8B39  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8B3D  D7 44 8B                   JUMPT_abs              $8B44
  $8B40  41                         LOADL_qimm   ; inline operand = 1
  $8B41  D6 45 8B                   JUMP_abs               $8B45
 >$8B44  40                         LOADL_qimm   ; inline operand = 0
 >$8B45  D8 71 8B                   JUMPF_abs              $8B71
  $8B48  60                         PUSH_qimm   ; inline operand = 0
  $8B49  60                         PUSH_qimm   ; inline operand = 0
  $8B4A  66                         PUSH_qimm   ; inline operand = 6
  $8B4B  8D 16                      BYTE_PUSH_imm1         +22
  $8B4D  65                         PUSH_qimm   ; inline operand = 5
  $8B4E  69                         PUSH_qimm   ; inline operand = 9
  $8B4F  67                         PUSH_qimm   ; inline operand = 7
  $8B50  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8B54  66                         PUSH_qimm   ; inline operand = 6
  $8B55  6E                         PUSH_qimm   ; inline operand = 14
  $8B56  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8B5A  8E B9 9E                   PUSH_imm2              $9EB9 (msg_open)
  $8B5D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8B61  67                         PUSH_qimm   ; inline operand = 7
  $8B62  6E                         PUSH_qimm   ; inline operand = 14
  $8B63  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8B67  8E BE 9E                   PUSH_imm2              $9EBE (msg_territory)
  $8B6A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8B6E  D6 5A 8C                   JUMP_abs               $8C5A
 >$8B71  61                         PUSH_qimm   ; inline operand = 1
  $8B72  0C                         LOADL_quick   ; inline operand = 12
  $8B73  72                         ADD_qimm   ; inline operand = 2
  $8B74  B0                         DEREF
  $8B75  B3                         PUSHL
  $8B76  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8B7A  B3                         PUSHL
  $8B7B  65                         PUSH_qimm   ; inline operand = 5
  $8B7C  69                         PUSH_qimm   ; inline operand = 9
  $8B7D  8E 4E A2                   PUSH_imm2              $A24E
  $8B80  8E E0 00                   PUSH_imm2              $00E0
  $8B83  62                         PUSH_qimm   ; inline operand = 2
  $8B84  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8B88  65                         PUSH_qimm   ; inline operand = 5
  $8B89  6E                         PUSH_qimm   ; inline operand = 14
  $8B8A  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8B8E  8E C8 9E                   PUSH_imm2              $9EC8 (msg_ruler)
  $8B91  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $8B95  66                         PUSH_qimm   ; inline operand = 6
  $8B96  6F                         PUSH_qimm   ; inline operand = 15
  $8B97  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8B9B  62                         PUSH_qimm   ; inline operand = 2
  $8B9C  3C                         PUSH_quick   ; inline operand = 12
  $8B9D  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8BA1  B0                         DEREF
  $8BA2  2B                         STORE_quick   ; inline operand = 11
  $8BA3  B3                         PUSHL
  $8BA4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8BA8  B3                         PUSHL
  $8BA9  8E CE 9E                   PUSH_imm2              $9ECE
  $8BAC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8BB0  67                         PUSH_qimm   ; inline operand = 7
  $8BB1  6F                         PUSH_qimm   ; inline operand = 15
  $8BB2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8BB6  63                         PUSH_qimm   ; inline operand = 3
  $8BB7  3C                         PUSH_quick   ; inline operand = 12
  $8BB8  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8BBC  B0                         DEREF
  $8BBD  2B                         STORE_quick   ; inline operand = 11
  $8BBE  B3                         PUSHL
  $8BBF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8BC3  B3                         PUSHL
  $8BC4  8E D3 9E                   PUSH_imm2              $9ED3
  $8BC7  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8BCB  68                         PUSH_qimm   ; inline operand = 8
  $8BCC  6E                         PUSH_qimm   ; inline operand = 14
  $8BCD  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8BD1  8E D8 9E                   PUSH_imm2              $9ED8 (msg_governor)
  $8BD4  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $8BD8  69                         PUSH_qimm   ; inline operand = 9
  $8BD9  6F                         PUSH_qimm   ; inline operand = 15
  $8BDA  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8BDE  62                         PUSH_qimm   ; inline operand = 2
  $8BDF  0C                         LOADL_quick   ; inline operand = 12
  $8BE0  72                         ADD_qimm   ; inline operand = 2
  $8BE1  B0                         DEREF
  $8BE2  2B                         STORE_quick   ; inline operand = 11
  $8BE3  B3                         PUSHL
  $8BE4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8BE8  B3                         PUSHL
  $8BE9  8E E1 9E                   PUSH_imm2              $9EE1
  $8BEC  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8BF0  6A                         PUSH_qimm   ; inline operand = 10
  $8BF1  6F                         PUSH_qimm   ; inline operand = 15
  $8BF2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8BF6  63                         PUSH_qimm   ; inline operand = 3
  $8BF7  0C                         LOADL_quick   ; inline operand = 12
  $8BF8  72                         ADD_qimm   ; inline operand = 2
  $8BF9  B0                         DEREF
  $8BFA  2B                         STORE_quick   ; inline operand = 11
  $8BFB  B3                         PUSHL
  $8BFC  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8C00  B3                         PUSHL
  $8C01  8E E6 9E                   PUSH_imm2              $9EE6
  $8C04  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8C08  3C                         PUSH_quick   ; inline operand = 12
  $8C09  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8C0D  74                         ADD_qimm   ; inline operand = 4
  $8C0E  B0                         DEREF
  $8C0F  2B                         STORE_quick   ; inline operand = 11
  $8C10  D8 57 8C                   JUMPF_abs              $8C57
  $8C13  3C                         PUSH_quick   ; inline operand = 12
  $8C14  3B                         PUSH_quick   ; inline operand = 11
  $8C15  E9 6A D5 04                CALL_abs_imm1          $D56A (list_contains) {bytecode}, $04
  $8C19  D8 57 8C                   JUMPF_abs              $8C57
  $8C1C  65                         PUSH_qimm   ; inline operand = 5
  $8C1D  8D 16                      BYTE_PUSH_imm1         +22
  $8C1F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8C23  8E EB 9E                   PUSH_imm2              $9EEB (msg_advisor)
  $8C26  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $8C2A  66                         PUSH_qimm   ; inline operand = 6
  $8C2B  8D 17                      BYTE_PUSH_imm1         +23
  $8C2D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8C31  62                         PUSH_qimm   ; inline operand = 2
  $8C32  3B                         PUSH_quick   ; inline operand = 11
  $8C33  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8C37  B3                         PUSHL
  $8C38  8E F3 9E                   PUSH_imm2              $9EF3
  $8C3B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8C3F  67                         PUSH_qimm   ; inline operand = 7
  $8C40  8D 17                      BYTE_PUSH_imm1         +23
  $8C42  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8C46  63                         PUSH_qimm   ; inline operand = 3
  $8C47  3B                         PUSH_quick   ; inline operand = 11
  $8C48  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8C4C  B3                         PUSHL
  $8C4D  8E F8 9E                   PUSH_imm2              $9EF8
  $8C50  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8C54  D6 5A 8C                   JUMP_abs               $8C5A
 >$8C57  AC 12 97                   CALL_abs               $9712 (draw_small_window) {bytecode}
 >$8C5A  61                         PUSH_qimm   ; inline operand = 1
  $8C5B  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {bytecode}, $02
  $8C5F  CF                         RETURN

; ============================================================
; sub $8C60   (frame_off=-2, body @ $8C65)
; ============================================================
  $8C65  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {bytecode}
  $8C68  8E FD 9E                   PUSH_imm2              $9EFD
  $8C6B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8C6F  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $8C72  5F                         LOADR_qimm   ; inline operand = 15
  $8C73  DA                         AND
  $8C74  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8C77  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $8C7A  8C F0 00                   LOADR_imm2             $00F0
  $8C7D  DA                         AND
  $8C7E  54                         LOADR_qimm   ; inline operand = 4
  $8C7F  BE                         URSHIFT
  $8C80  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8C83  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C86  51                         LOADR_qimm   ; inline operand = 1
  $8C87  C1                         CMPNE
  $8C88  D8 95 8C                   JUMPF_abs              $8C95
  $8C8B  8D 10                      BYTE_PUSH_imm1         +16
  $8C8D  60                         PUSH_qimm   ; inline operand = 0
  $8C8E  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $8C92  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
 >$8C95  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C98  D7 A8 8C                   JUMPT_abs              $8CA8
  $8C9B  8D 18                      BYTE_PUSH_imm1         +24
  $8C9D  8D 1C                      BYTE_PUSH_imm1         +28
  $8C9F  63                         PUSH_qimm   ; inline operand = 3
  $8CA0  62                         PUSH_qimm   ; inline operand = 2
  $8CA1  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $8CA5  D6 BB 8C                   JUMP_abs               $8CBB
 >$8CA8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8CAB  51                         LOADR_qimm   ; inline operand = 1
  $8CAC  C1                         CMPNE
  $8CAD  D8 BB 8C                   JUMPF_abs              $8CBB
  $8CB0  8E 3B B2                   PUSH_imm2              $B23B
  $8CB3  8E F0 00                   PUSH_imm2              $00F0
  $8CB6  62                         PUSH_qimm   ; inline operand = 2
  $8CB7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$8CBB  A0 0D 00                   BYTE_LOADL_far         $000D
  $8CBE  D8 C6 8C                   JUMPF_abs              $8CC6
  $8CC1  3C                         PUSH_quick   ; inline operand = 12
  $8CC2  E9 0A 8B 02                CALL_abs_imm1          $8B0A (draw_province_panel) {bytecode}, $02
 >$8CC6  3C                         PUSH_quick   ; inline operand = 12
  $8CC7  E9 D8 8A 02                CALL_abs_imm1          $8AD8 (invoke_command_on_province) {bytecode}, $02
  $8CCB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8CCE  51                         LOADR_qimm   ; inline operand = 1
  $8CCF  C1                         CMPNE
  $8CD0  D8 DA 8C                   JUMPF_abs              $8CDA
  $8CD3  8D 10                      BYTE_PUSH_imm1         +16
  $8CD5  60                         PUSH_qimm   ; inline operand = 0
  $8CD6  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
 >$8CDA  8A F1 00                   LOADL_imm2             $00F1
  $8CDD  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $8CE0  8E 04 9F                   PUSH_imm2              $9F04
  $8CE3  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8CE7  CF                         RETURN

; ============================================================
; sub $8CE8   (frame_off=+0, body @ $8CED)
; ============================================================
  $8CED  61                         PUSH_qimm   ; inline operand = 1
  $8CEE  0C                         LOADL_quick   ; inline operand = 12
  $8CEF  72                         ADD_qimm   ; inline operand = 2
  $8CF0  B4                         POPR
  $8CF1  B3                         PUSHL
  $8CF2  D3                         BYTE_DEREF
  $8CF3  DB                         OR
  $8CF4  D4                         BYTE_POPSTORE
  $8CF5  CF                         RETURN

; ============================================================
; sub $8CF6   (frame_off=-4, body @ $8CFB)
; ============================================================
  $8CFB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8CFE  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8D02  74                         ADD_qimm   ; inline operand = 4
  $8D03  B0                         DEREF
  $8D04  2B                         STORE_quick   ; inline operand = 11
  $8D05  0B                         LOADL_quick   ; inline operand = 11
  $8D06  D8 14 8D                   JUMPF_abs              $8D14
  $8D09  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8D0C  3B                         PUSH_quick   ; inline operand = 11
  $8D0D  E9 6A D5 04                CALL_abs_imm1          $D56A (list_contains) {bytecode}, $04
  $8D11  D7 16 8D                   JUMPT_abs              $8D16
 >$8D14  41                         LOADL_qimm   ; inline operand = 1
  $8D15  CF                         RETURN
 >$8D16  0B                         LOADL_quick   ; inline operand = 11
  $8D17  74                         ADD_qimm   ; inline operand = 4
  $8D18  D3                         BYTE_DEREF
  $8D19  B3                         PUSHL
  $8D1A  89 64                      BYTE_LOADL_imm1        +100
  $8D1C  B4                         POPR
  $8D1D  BC                         SUB
  $8D1E  D2                         LSHIFT1
  $8D1F  B3                         PUSHL
  $8D20  8D 64                      BYTE_PUSH_imm1         +100
  $8D22  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8D26  B4                         POPR
  $8D27  C6                         UCMPLT
  $8D28  D8 2F 8D                   JUMPF_abs              $8D2F
  $8D2B  41                         LOADL_qimm   ; inline operand = 1
  $8D2C  D6 30 8D                   JUMP_abs               $8D30
 >$8D2F  40                         LOADL_qimm   ; inline operand = 0
 >$8D30  D8 5B 8D                   JUMPF_abs              $8D5B
  $8D33  A0 11 00                   BYTE_LOADL_far         $0011
  $8D36  D8 4D 8D                   JUMPF_abs              $8D4D
  $8D39  8D 64                      BYTE_PUSH_imm1         +100
  $8D3B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8D3F  8B 1E                      BYTE_LOADR_imm1        +30
  $8D41  C6                         UCMPLT
  $8D42  D8 49 8D                   JUMPF_abs              $8D49
  $8D45  41                         LOADL_qimm   ; inline operand = 1
  $8D46  D6 4A 8D                   JUMP_abs               $8D4A
 >$8D49  40                         LOADL_qimm   ; inline operand = 0
 >$8D4A  D8 5B 8D                   JUMPF_abs              $8D5B
 >$8D4D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8D50  D8 57 8D                   JUMPF_abs              $8D57
  $8D53  40                         LOADL_qimm   ; inline operand = 0
  $8D54  D6 58 8D                   JUMP_abs               $8D58
 >$8D57  41                         LOADL_qimm   ; inline operand = 1
 >$8D58  A2 0B 00                   BYTE_STORE_far         $000B
 >$8D5B  62                         PUSH_qimm   ; inline operand = 2
  $8D5C  64                         PUSH_qimm   ; inline operand = 4
  $8D5D  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $8D61  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8D64  8E F9 00                   PUSH_imm2              $00F9
  $8D67  62                         PUSH_qimm   ; inline operand = 2
  $8D68  63                         PUSH_qimm   ; inline operand = 3
  $8D69  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8D6D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8D70  D8 77 8D                   JUMPF_abs              $8D77
  $8D73  41                         LOADL_qimm   ; inline operand = 1
  $8D74  D6 78 8D                   JUMP_abs               $8D78
 >$8D77  40                         LOADL_qimm   ; inline operand = 0
 >$8D78  1D                         LOADR_quick   ; inline operand = 13
  $8D79  BB                         ADD
  $8D7A  D2                         LSHIFT1
  $8D7B  8C C4 B8                   LOADR_imm2             $B8C4
  $8D7E  BB                         ADD
  $8D7F  B0                         DEREF
  $8D80  B3                         PUSHL
  $8D81  8E 7A 7D                   PUSH_imm2              $7D7A
  $8D84  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $8D88  61                         PUSH_qimm   ; inline operand = 1
  $8D89  3B                         PUSH_quick   ; inline operand = 11
  $8D8A  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8D8E  B3                         PUSHL
  $8D8F  E9 09 8A 02                CALL_abs_imm1          $8A09 (draw_portrait_msg) {bytecode}, $02
  $8D93  61                         PUSH_qimm   ; inline operand = 1
  $8D94  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $8D98  64                         PUSH_qimm   ; inline operand = 4
  $8D99  68                         PUSH_qimm   ; inline operand = 8
  $8D9A  6A                         PUSH_qimm   ; inline operand = 10
  $8D9B  8E 6F AB                   PUSH_imm2              $AB6F
  $8D9E  8E E0 00                   PUSH_imm2              $00E0
  $8DA1  62                         PUSH_qimm   ; inline operand = 2
  $8DA2  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8DA6  60                         PUSH_qimm   ; inline operand = 0
  $8DA7  60                         PUSH_qimm   ; inline operand = 0
  $8DA8  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8DAC  8E 0C 9F                   PUSH_imm2              $9F0C
  $8DAF  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8DB3  0E                         LOADL_quick   ; inline operand = 14
  $8DB4  D2                         LSHIFT1
  $8DB5  8C C4 B8                   LOADR_imm2             $B8C4
  $8DB8  BB                         ADD
  $8DB9  B0                         DEREF
  $8DBA  B3                         PUSHL
  $8DBB  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8DBF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8DC2  B3                         PUSHL
  $8DC3  62                         PUSH_qimm   ; inline operand = 2
  $8DC4  63                         PUSH_qimm   ; inline operand = 3
  $8DC5  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8DC9  66                         PUSH_qimm   ; inline operand = 6
  $8DCA  60                         PUSH_qimm   ; inline operand = 0
  $8DCB  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $8DCF  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $8DD2  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8DD5  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {bytecode}
  $8DD8  8E 13 9F                   PUSH_imm2              $9F13
  $8DDB  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8DDF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8DE2  CF                         RETURN

; ============================================================
; sub $8DE3   (frame_off=+0, body @ $8DE8)
; ============================================================
  $8DE8  8E 80 00                   PUSH_imm2              $0080
  $8DEB  0C                         LOADL_quick   ; inline operand = 12
  $8DEC  8F 10                      BYTE_ADD_imm1          +16
  $8DEE  B4                         POPR
  $8DEF  B3                         PUSHL
  $8DF0  D3                         BYTE_DEREF
  $8DF1  DB                         OR
  $8DF2  D4                         BYTE_POPSTORE
  $8DF3  CF                         RETURN

; ============================================================
; sub $8DF4   (frame_off=-1, body @ $8DF9)
; ============================================================
  $8DF9  61                         PUSH_qimm   ; inline operand = 1
  $8DFA  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8DFD  8E 75 BB                   PUSH_imm2              $BB75
  $8E00  8E E0 00                   PUSH_imm2              $00E0
  $8E03  62                         PUSH_qimm   ; inline operand = 2
  $8E04  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8E08  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8E0B  52                         LOADR_qimm   ; inline operand = 2
  $8E0C  C7                         UCMPLE
  $8E0D  D8 11 8E                   JUMPF_abs              $8E11
  $8E10  CF                         RETURN
 >$8E11  41                         LOADL_qimm   ; inline operand = 1
  $8E12  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $8E15  61                         PUSH_qimm   ; inline operand = 1
  $8E16  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E19  B3                         PUSHL
  $8E1A  A0 0B 00                   BYTE_LOADL_far         $000B
  $8E1D  B3                         PUSHL
  $8E1E  8E D6 B1                   PUSH_imm2              $B1D6
  $8E21  8E E0 00                   PUSH_imm2              $00E0
  $8E24  62                         PUSH_qimm   ; inline operand = 2
  $8E25  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $8E29  CF                         RETURN

; ============================================================
; sub $8E2A   (frame_off=+0, body @ $8E2F)
; ============================================================
  $8E2F  0D                         LOADL_quick   ; inline operand = 13
  $8E30  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8E33  BC                         SUB
  $8E34  8B 22                      BYTE_LOADR_imm1        +34
  $8E36  B8                         UDIV
  $8E37  B3                         PUSHL
  $8E38  0C                         LOADL_quick   ; inline operand = 12
  $8E39  8F 21                      BYTE_ADD_imm1          +33
  $8E3B  D3                         BYTE_DEREF
  $8E3C  B4                         POPR
  $8E3D  C0                         CMPEQ
  $8E3E  D7 53 8E                   JUMPT_abs              $8E53
  $8E41  0C                         LOADL_quick   ; inline operand = 12
  $8E42  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8E45  BC                         SUB
  $8E46  8B 22                      BYTE_LOADR_imm1        +34
  $8E48  B8                         UDIV
  $8E49  B3                         PUSHL
  $8E4A  0D                         LOADL_quick   ; inline operand = 13
  $8E4B  8F 21                      BYTE_ADD_imm1          +33
  $8E4D  D3                         BYTE_DEREF
  $8E4E  B4                         POPR
  $8E4F  C0                         CMPEQ
  $8E50  D8 57 8E                   JUMPF_abs              $8E57
 >$8E53  41                         LOADL_qimm   ; inline operand = 1
  $8E54  D6 58 8E                   JUMP_abs               $8E58
 >$8E57  40                         LOADL_qimm   ; inline operand = 0
 >$8E58  CF                         RETURN

; ============================================================
; sub $8E59   (frame_off=+0, body @ $8E5E)
; ============================================================
  $8E5E  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8E61  77                         ADD_qimm   ; inline operand = 7
  $8E62  D3                         BYTE_DEREF
  $8E63  51                         LOADR_qimm   ; inline operand = 1
  $8E64  DA                         AND
  $8E65  D8 6C 8E                   JUMPF_abs              $8E6C
  $8E68  41                         LOADL_qimm   ; inline operand = 1
  $8E69  D6 6D 8E                   JUMP_abs               $8E6D
 >$8E6C  40                         LOADL_qimm   ; inline operand = 0
 >$8E6D  CF                         RETURN

; ============================================================
; sub $8E6E   (frame_off=-7, body @ $8E73)
; ============================================================
  $8E73  66                         PUSH_qimm   ; inline operand = 6
  $8E74  DE FA FF                   LEAL_far               $FFFA
  $8E77  B3                         PUSHL
  $8E78  0C                         LOADL_quick   ; inline operand = 12
  $8E79  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8E7C  BC                         SUB
  $8E7D  8B 19                      BYTE_LOADR_imm1        +25
  $8E7F  B8                         UDIV
  $8E80  56                         LOADR_qimm   ; inline operand = 6
  $8E81  B5                         MULT
  $8E82  8C 04 A0                   LOADR_imm2             $A004
  $8E85  BB                         ADD
  $8E86  B3                         PUSHL
  $8E87  8E F4 00                   PUSH_imm2              $00F4
  $8E8A  62                         PUSH_qimm   ; inline operand = 2
  $8E8B  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $8E8F  40                         LOADL_qimm   ; inline operand = 0
  $8E90  D6 AD 8E                   JUMP_abs               $8EAD
 >$8E93  DE FA FF                   LEAL_far               $FFFA
  $8E96  B3                         PUSHL
  $8E97  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8E9A  B4                         POPR
  $8E9B  BB                         ADD
  $8E9C  D3                         BYTE_DEREF
  $8E9D  B3                         PUSHL
  $8E9E  A0 0D 00                   BYTE_LOADL_far         $000D
  $8EA1  D0                         INC
  $8EA2  B4                         POPR
  $8EA3  C0                         CMPEQ
  $8EA4  D8 A9 8E                   JUMPF_abs              $8EA9
  $8EA7  41                         LOADL_qimm   ; inline operand = 1
  $8EA8  CF                         RETURN
 >$8EA9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8EAC  D0                         INC
 >$8EAD  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8EB0  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8EB3  56                         LOADR_qimm   ; inline operand = 6
  $8EB4  C6                         UCMPLT
  $8EB5  D7 93 8E                   JUMPT_abs              $8E93
  $8EB8  40                         LOADL_qimm   ; inline operand = 0
  $8EB9  CF                         RETURN

; ============================================================
; sub $8EBA   (frame_off=+0, body @ $8EBF)
; ============================================================
  $8EBF  3C                         PUSH_quick   ; inline operand = 12
  $8EC0  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8EC4  D7 CB 8E                   JUMPT_abs              $8ECB
  $8EC7  41                         LOADL_qimm   ; inline operand = 1
  $8EC8  D6 CC 8E                   JUMP_abs               $8ECC
 >$8ECB  40                         LOADL_qimm   ; inline operand = 0
 >$8ECC  D7 FB 8E                   JUMPT_abs              $8EFB
  $8ECF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8ED2  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8ED6  B3                         PUSHL
  $8ED7  3C                         PUSH_quick   ; inline operand = 12
  $8ED8  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8EDC  B4                         POPR
  $8EDD  C0                         CMPEQ
  $8EDE  D8 E5 8E                   JUMPF_abs              $8EE5
  $8EE1  41                         LOADL_qimm   ; inline operand = 1
  $8EE2  D6 E6 8E                   JUMP_abs               $8EE6
 >$8EE5  40                         LOADL_qimm   ; inline operand = 0
 >$8EE6  D7 FB 8E                   JUMPT_abs              $8EFB
  $8EE9  0C                         LOADL_quick   ; inline operand = 12
  $8EEA  7F                         ADD_qimm   ; inline operand = 15
  $8EEB  D3                         BYTE_DEREF
  $8EEC  8C FF 00                   LOADR_imm2             $00FF
  $8EEF  C1                         CMPNE
  $8EF0  D8 F7 8E                   JUMPF_abs              $8EF7
  $8EF3  41                         LOADL_qimm   ; inline operand = 1
  $8EF4  D6 F8 8E                   JUMP_abs               $8EF8
 >$8EF7  40                         LOADL_qimm   ; inline operand = 0
 >$8EF8  D8 FF 8E                   JUMPF_abs              $8EFF
 >$8EFB  40                         LOADL_qimm   ; inline operand = 0
  $8EFC  D6 00 8F                   JUMP_abs               $8F00
 >$8EFF  41                         LOADL_qimm   ; inline operand = 1
 >$8F00  CF                         RETURN

; ============================================================
; sub $8F01   (frame_off=+0, body @ $8F06)
; ============================================================
  $8F06  A4 2F 78                   LOADL_abs              $782F (active_record)
  $8F09  8F 11                      BYTE_ADD_imm1          +17
  $8F0B  D3                         BYTE_DEREF
  $8F0C  53                         LOADR_qimm   ; inline operand = 3
  $8F0D  DA                         AND
  $8F0E  D8 15 8F                   JUMPF_abs              $8F15
  $8F11  41                         LOADL_qimm   ; inline operand = 1
  $8F12  D6 16 8F                   JUMP_abs               $8F16
 >$8F15  40                         LOADL_qimm   ; inline operand = 0
 >$8F16  CF                         RETURN

; ============================================================
; sub $8F17   (frame_off=+0, body @ $8F1C)
; ============================================================
  $8F1C  AC 59 8E                   CALL_abs               $8E59 (is_alliance_pending) {bytecode}
  $8F1F  D7 34 8F                   JUMPT_abs              $8F34
  $8F22  AA 2F 78                   PUSH_abs               $782F (active_record)
  $8F25  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8F29  D7 30 8F                   JUMPT_abs              $8F30
  $8F2C  41                         LOADL_qimm   ; inline operand = 1
  $8F2D  D6 31 8F                   JUMP_abs               $8F31
 >$8F30  40                         LOADL_qimm   ; inline operand = 0
 >$8F31  D8 38 8F                   JUMPF_abs              $8F38
 >$8F34  41                         LOADL_qimm   ; inline operand = 1
  $8F35  D6 39 8F                   JUMP_abs               $8F39
 >$8F38  40                         LOADL_qimm   ; inline operand = 0
 >$8F39  CF                         RETURN

; ============================================================
; sub $8F3A   (frame_off=+0, body @ $8F3F)
; ============================================================
  $8F3F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8F42  8F 1E                      BYTE_ADD_imm1          +30
  $8F44  D3                         BYTE_DEREF
  $8F45  8C FF 00                   LOADR_imm2             $00FF
  $8F48  C1                         CMPNE
  $8F49  D8 87 8F                   JUMPF_abs              $8F87
  $8F4C  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8F4F  8F 20                      BYTE_ADD_imm1          +32
  $8F51  D3                         BYTE_DEREF
  $8F52  B3                         PUSHL
  $8F53  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8F56  8F 1F                      BYTE_ADD_imm1          +31
  $8F58  D3                         BYTE_DEREF
  $8F59  8B 19                      BYTE_LOADR_imm1        +25
  $8F5B  B5                         MULT
  $8F5C  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8F5F  BB                         ADD
  $8F60  B3                         PUSHL
  $8F61  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8F65  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8F68  BC                         SUB
  $8F69  8B 22                      BYTE_LOADR_imm1        +34
  $8F6B  B8                         UDIV
  $8F6C  B4                         POPR
  $8F6D  C1                         CMPNE
  $8F6E  D8 87 8F                   JUMPF_abs              $8F87
  $8F71  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8F74  8F 1E                      BYTE_ADD_imm1          +30
  $8F76  B3                         PUSHL
  $8F77  8A FF 00                   LOADL_imm2             $00FF
  $8F7A  D4                         BYTE_POPSTORE
  $8F7B  8E F7 00                   PUSH_imm2              $00F7
  $8F7E  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $8F81  77                         ADD_qimm   ; inline operand = 7
  $8F82  B4                         POPR
  $8F83  B3                         PUSHL
  $8F84  D3                         BYTE_DEREF
  $8F85  DA                         AND
  $8F86  D4                         BYTE_POPSTORE
 >$8F87  CF                         RETURN

; ============================================================
; sub $8F88   (frame_off=-3, body @ $8F8D)
; ============================================================
  $8F8D  40                         LOADL_qimm   ; inline operand = 0
  $8F8E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8F91  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8F94  85 FD                      STORE_near             $FD
  $8F96  D6 BE 8F                   JUMP_abs               $8FBE
 >$8F99  81 FD                      LOADL_near             $FD
  $8F9B  7F                         ADD_qimm   ; inline operand = 15
  $8F9C  D3                         BYTE_DEREF
  $8F9D  8C FF 00                   LOADR_imm2             $00FF
  $8FA0  C1                         CMPNE
  $8FA1  D8 A8 8F                   JUMPF_abs              $8FA8
  $8FA4  41                         LOADL_qimm   ; inline operand = 1
  $8FA5  D6 A9 8F                   JUMP_abs               $8FA9
 >$8FA8  40                         LOADL_qimm   ; inline operand = 0
 >$8FA9  D8 AE 8F                   JUMPF_abs              $8FAE
  $8FAC  40                         LOADL_qimm   ; inline operand = 0
  $8FAD  CF                         RETURN
 >$8FAE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8FB1  D0                         INC
  $8FB2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8FB5  D1                         DEC
  $8FB6  81 FD                      LOADL_near             $FD
  $8FB8  8F 19                      BYTE_ADD_imm1          +25
  $8FBA  85 FD                      STORE_near             $FD
  $8FBC  8F E7                      BYTE_ADD_imm1          -25
 >$8FBE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8FC1  8B 29                      BYTE_LOADR_imm1        +41
  $8FC3  C6                         UCMPLT
  $8FC4  D7 99 8F                   JUMPT_abs              $8F99
  $8FC7  41                         LOADL_qimm   ; inline operand = 1
  $8FC8  CF                         RETURN

; ============================================================
; sub $8FC9   (frame_off=-4, body @ $8FCE)
; ============================================================
  $8FCE  A4 2F 78                   LOADL_abs              $782F (active_record)
  $8FD1  8F 18                      BYTE_ADD_imm1          +24
  $8FD3  D3                         BYTE_DEREF
  $8FD4  D1                         DEC
  $8FD5  B7 26                      LONG                   $26
  $8FD7  B7 14                      LONG                   $14
  $8FD9  0C                         LOADL_quick   ; inline operand = 12
  $8FDA  B7 26                      LONG                   $26
  $8FDC  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $8FE2  B7 01                      LONG                   $01
  $8FE4  B7 15                      LONG                   $15
  $8FE6  B7 03                      LONG                   $03
  $8FE8  B7 0E                      LONG                   $0E
  $8FEA  FC                         UNK
  $8FEB  FF                         UNK
  $8FEC  A4 2F 78                   LOADL_abs              $782F (active_record)
  $8FEF  8F 18                      BYTE_ADD_imm1          +24
  $8FF1  D3                         BYTE_DEREF
  $8FF2  B7 26                      LONG                   $26
  $8FF4  B7 14                      LONG                   $14
  $8FF6  B7 0C                      LONG                   $0C
  $8FF8  FC                         UNK
  $8FF9  FF                         UNK
  $8FFA  B7 15                      LONG                   $15
  $8FFC  B7 02                      LONG                   $02
  $8FFE  B7 27                      LONG                   $27
  $9000  B3                         PUSHL
  $9001  A4 2F 78                   LOADL_abs              $782F (active_record)
  $9004  78                         ADD_qimm   ; inline operand = 8
  $9005  B4                         POPR
  $9006  B3                         PUSHL
  $9007  B0                         DEREF
  $9008  BC                         SUB
  $9009  B1                         POPSTORE
  $900A  3C                         PUSH_quick   ; inline operand = 12
  $900B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $900E  7A                         ADD_qimm   ; inline operand = 10
  $900F  B4                         POPR
  $9010  B3                         PUSHL
  $9011  B0                         DEREF
  $9012  BB                         ADD
  $9013  B1                         POPSTORE
  $9014  CF                         RETURN

; ============================================================
; sub $9015   (frame_off=+0, body @ $901A)
; ============================================================
  $901A  0C                         LOADL_quick   ; inline operand = 12
  $901B  78                         ADD_qimm   ; inline operand = 8
  $901C  D3                         BYTE_DEREF
  $901D  8B 64                      BYTE_LOADR_imm1        +100
  $901F  C0                         CMPEQ
  $9020  D8 25 90                   JUMPF_abs              $9025
  $9023  40                         LOADL_qimm   ; inline operand = 0
  $9024  CF                         RETURN
 >$9025  0D                         LOADL_quick   ; inline operand = 13
  $9026  D7 2C 90                   JUMPT_abs              $902C
  $9029  89 64                      BYTE_LOADL_imm1        +100
  $902B  2D                         STORE_quick   ; inline operand = 13
 >$902C  62                         PUSH_qimm   ; inline operand = 2
  $902D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9031  B3                         PUSHL
  $9032  A4 2F 78                   LOADL_abs              $782F (active_record)
  $9035  72                         ADD_qimm   ; inline operand = 2
  $9036  B0                         DEREF
  $9037  76                         ADD_qimm   ; inline operand = 6
  $9038  D3                         BYTE_DEREF
  $9039  1D                         LOADR_quick   ; inline operand = 13
  $903A  B5                         MULT
  $903B  8C 90 01                   LOADR_imm2             $0190
  $903E  B8                         UDIV
  $903F  B4                         POPR
  $9040  BB                         ADD
  $9041  CF                         RETURN

; ============================================================
; sub $9042   (frame_off=-1, body @ $9047)
; ============================================================
  $9047  0C                         LOADL_quick   ; inline operand = 12
  $9048  74                         ADD_qimm   ; inline operand = 4
  $9049  D3                         BYTE_DEREF
  $904A  B3                         PUSHL
  $904B  0C                         LOADL_quick   ; inline operand = 12
  $904C  76                         ADD_qimm   ; inline operand = 6
  $904D  D3                         BYTE_DEREF
  $904E  51                         LOADR_qimm   ; inline operand = 1
  $904F  BE                         URSHIFT
  $9050  B4                         POPR
  $9051  BB                         ADD
  $9052  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9055  A0 0F 00                   BYTE_LOADL_far         $000F
  $9058  51                         LOADR_qimm   ; inline operand = 1
  $9059  BE                         URSHIFT
  $905A  B3                         PUSHL
  $905B  89 64                      BYTE_LOADL_imm1        +100
  $905D  B4                         POPR
  $905E  BC                         SUB
  $905F  B3                         PUSHL
  $9060  3D                         PUSH_quick   ; inline operand = 13
  $9061  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $9065  2D                         STORE_quick   ; inline operand = 13
  $9066  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $9069  D0                         INC
  $906A  51                         LOADR_qimm   ; inline operand = 1
  $906B  BE                         URSHIFT
  $906C  B3                         PUSHL
  $906D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9070  1D                         LOADR_quick   ; inline operand = 13
  $9071  B5                         MULT
  $9072  B3                         PUSHL
  $9073  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $9077  B4                         POPR
  $9078  B8                         UDIV
  $9079  B3                         PUSHL
  $907A  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $907E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9081  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $9084  B3                         PUSHL
  $9085  DE FF FF                   LEAL_far               $FFFF
  $9088  B3                         PUSHL
  $9089  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $908D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9090  CF                         RETURN

; ============================================================
; sub $9091   (frame_off=+0, body @ $9096)
; ============================================================
  $9096  A4 2F 78                   LOADL_abs              $782F (active_record)
  $9099  8F 16                      BYTE_ADD_imm1          +22
  $909B  D3                         BYTE_DEREF
  $909C  8B 64                      BYTE_LOADR_imm1        +100
  $909E  C9                         UCMPGE
  $909F  D8 A4 90                   JUMPF_abs              $90A4
  $90A2  40                         LOADL_qimm   ; inline operand = 0
  $90A3  CF                         RETURN
 >$90A4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $90A7  8F 16                      BYTE_ADD_imm1          +22
  $90A9  D3                         BYTE_DEREF
  $90AA  B3                         PUSHL
  $90AB  3D                         PUSH_quick   ; inline operand = 13
  $90AC  3C                         PUSH_quick   ; inline operand = 12
  $90AD  E9 42 90 06                CALL_abs_imm1          $9042 (calc_action_amount) {bytecode}, $06
  $90B1  CF                         RETURN

; ============================================================
; sub $90B2   (frame_off=+0, body @ $90B7)
; ============================================================
  $90B7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $90BA  8F 14                      BYTE_ADD_imm1          +20
  $90BC  D3                         BYTE_DEREF
  $90BD  8B 64                      BYTE_LOADR_imm1        +100
  $90BF  C9                         UCMPGE
  $90C0  D8 C5 90                   JUMPF_abs              $90C5
  $90C3  40                         LOADL_qimm   ; inline operand = 0
  $90C4  CF                         RETURN
 >$90C5  A4 2F 78                   LOADL_abs              $782F (active_record)
  $90C8  8F 14                      BYTE_ADD_imm1          +20
  $90CA  D3                         BYTE_DEREF
  $90CB  B3                         PUSHL
  $90CC  3D                         PUSH_quick   ; inline operand = 13
  $90CD  3C                         PUSH_quick   ; inline operand = 12
  $90CE  E9 42 90 06                CALL_abs_imm1          $9042 (calc_action_amount) {bytecode}, $06
  $90D2  CF                         RETURN

; ============================================================
; sub $90D3   (frame_off=-2, body @ $90D8)
; ============================================================
  $90D8  0D                         LOADL_quick   ; inline operand = 13
  $90D9  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $90DC  BC                         SUB
  $90DD  8B 22                      BYTE_LOADR_imm1        +34
  $90DF  B8                         UDIV
  $90E0  A2 FF FF                   BYTE_STORE_far         $FFFF
  $90E3  0C                         LOADL_quick   ; inline operand = 12
  $90E4  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $90E7  BC                         SUB
  $90E8  8B 22                      BYTE_LOADR_imm1        +34
  $90EA  B8                         UDIV
  $90EB  A2 FE FF                   BYTE_STORE_far         $FFFE
  $90EE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $90F1  B3                         PUSHL
  $90F2  41                         LOADL_qimm   ; inline operand = 1
  $90F3  B4                         POPR
  $90F4  BD                         LSHIFT
  $90F5  CC                         COMPL
  $90F6  B3                         PUSHL
  $90F7  0D                         LOADL_quick   ; inline operand = 13
  $90F8  7A                         ADD_qimm   ; inline operand = 10
  $90F9  B4                         POPR
  $90FA  B3                         PUSHL
  $90FB  B0                         DEREF
  $90FC  DA                         AND
  $90FD  B1                         POPSTORE
  $90FE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9101  B3                         PUSHL
  $9102  41                         LOADL_qimm   ; inline operand = 1
  $9103  B4                         POPR
  $9104  BD                         LSHIFT
  $9105  CC                         COMPL
  $9106  B3                         PUSHL
  $9107  0C                         LOADL_quick   ; inline operand = 12
  $9108  7A                         ADD_qimm   ; inline operand = 10
  $9109  B4                         POPR
  $910A  B3                         PUSHL
  $910B  B0                         DEREF
  $910C  DA                         AND
  $910D  B1                         POPSTORE
  $910E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9111  B3                         PUSHL
  $9112  0D                         LOADL_quick   ; inline operand = 13
  $9113  8F 1E                      BYTE_ADD_imm1          +30
  $9115  D3                         BYTE_DEREF
  $9116  B4                         POPR
  $9117  C0                         CMPEQ
  $9118  D8 23 91                   JUMPF_abs              $9123
  $911B  0D                         LOADL_quick   ; inline operand = 13
  $911C  8F 1E                      BYTE_ADD_imm1          +30
  $911E  B3                         PUSHL
  $911F  8A FF 00                   LOADL_imm2             $00FF
  $9122  D4                         BYTE_POPSTORE
 >$9123  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9126  B3                         PUSHL
  $9127  0C                         LOADL_quick   ; inline operand = 12
  $9128  8F 1E                      BYTE_ADD_imm1          +30
  $912A  D3                         BYTE_DEREF
  $912B  B4                         POPR
  $912C  C0                         CMPEQ
  $912D  D8 38 91                   JUMPF_abs              $9138
  $9130  0C                         LOADL_quick   ; inline operand = 12
  $9131  8F 1E                      BYTE_ADD_imm1          +30
  $9133  B3                         PUSHL
  $9134  8A FF 00                   LOADL_imm2             $00FF
  $9137  D4                         BYTE_POPSTORE
 >$9138  8D 14                      BYTE_PUSH_imm1         +20
  $913A  3C                         PUSH_quick   ; inline operand = 12
  $913B  3D                         PUSH_quick   ; inline operand = 13
  $913C  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $9140  8D 14                      BYTE_PUSH_imm1         +20
  $9142  3D                         PUSH_quick   ; inline operand = 13
  $9143  3C                         PUSH_quick   ; inline operand = 12
  $9144  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $9148  A0 0F 00                   BYTE_LOADL_far         $000F
  $914B  D8 7C 91                   JUMPF_abs              $917C
  $914E  3D                         PUSH_quick   ; inline operand = 13
  $914F  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $9153  D8 7C 91                   JUMPF_abs              $917C
  $9156  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {bytecode}
  $9159  60                         PUSH_qimm   ; inline operand = 0
  $915A  0D                         LOADL_quick   ; inline operand = 13
  $915B  B0                         DEREF
  $915C  B3                         PUSHL
  $915D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9161  B3                         PUSHL
  $9162  8E 1A 9F                   PUSH_imm2              $9F1A (msg_master)
  $9165  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9169  60                         PUSH_qimm   ; inline operand = 0
  $916A  0C                         LOADL_quick   ; inline operand = 12
  $916B  B0                         DEREF
  $916C  B3                         PUSHL
  $916D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9171  B3                         PUSHL
  $9172  8E 26 9F                   PUSH_imm2              $9F26 (msg_has_broken_your_alliance)
  $9175  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9179  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$917C  CF                         RETURN

; ============================================================
; sub $917D   (frame_off=+0, body @ $9182)
; ============================================================
  $9182  8E 10 27                   PUSH_imm2              $2710
  $9185  0D                         LOADL_quick   ; inline operand = 13
  $9186  76                         ADD_qimm   ; inline operand = 6
  $9187  D3                         BYTE_DEREF
  $9188  8F 32                      BYTE_ADD_imm1          +50
  $918A  B3                         PUSHL
  $918B  3C                         PUSH_quick   ; inline operand = 12
  $918C  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $9190  CF                         RETURN

; ============================================================
; sub $9191   (frame_off=-1, body @ $9196)
; ============================================================
  $9196  8E 30 75                   PUSH_imm2              $7530
  $9199  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $919C  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $919F  72                         ADD_qimm   ; inline operand = 2
  $91A0  B0                         DEREF
  $91A1  78                         ADD_qimm   ; inline operand = 8
  $91A2  B3                         PUSHL
  $91A3  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $91A7  63                         PUSH_qimm   ; inline operand = 3
  $91A8  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $91AC  B3                         PUSHL
  $91AD  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $91B0  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $91B3  E9 7D 91 04                CALL_abs_imm1          $917D (calc_persuade_delta) {bytecode}, $04
  $91B7  B4                         POPR
  $91B8  BB                         ADD
  $91B9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $91BC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $91BF  CB                         MINUS
  $91C0  B3                         PUSHL
  $91C1  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $91C4  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $91C7  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $91CB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $91CE  CB                         MINUS
  $91CF  B3                         PUSHL
  $91D0  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $91D3  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $91D6  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $91DA  CF                         RETURN

; ============================================================
; sub $91DB   (frame_off=-2, body @ $91E0)
; ============================================================
  $91E0  0C                         LOADL_quick   ; inline operand = 12
  $91E1  79                         ADD_qimm   ; inline operand = 9
  $91E2  B3                         PUSHL
  $91E3  8A FF 00                   LOADL_imm2             $00FF
  $91E6  D4                         BYTE_POPSTORE
  $91E7  0C                         LOADL_quick   ; inline operand = 12
  $91E8  72                         ADD_qimm   ; inline operand = 2
  $91E9  D6 15 92                   JUMP_abs               $9215
 >$91EC  0B                         LOADL_quick   ; inline operand = 11
  $91ED  8F 13                      BYTE_ADD_imm1          +19
  $91EF  D3                         BYTE_DEREF
  $91F0  8C FF 00                   LOADR_imm2             $00FF
  $91F3  C1                         CMPNE
  $91F4  D8 14 92                   JUMPF_abs              $9214
  $91F7  0B                         LOADL_quick   ; inline operand = 11
  $91F8  8F 13                      BYTE_ADD_imm1          +19
  $91FA  D3                         BYTE_DEREF
  $91FB  8B 19                      BYTE_LOADR_imm1        +25
  $91FD  B5                         MULT
  $91FE  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9201  BB                         ADD
  $9202  B3                         PUSHL
  $9203  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9207  1D                         LOADR_quick   ; inline operand = 13
  $9208  C0                         CMPEQ
  $9209  D8 14 92                   JUMPF_abs              $9214
  $920C  0B                         LOADL_quick   ; inline operand = 11
  $920D  8F 13                      BYTE_ADD_imm1          +19
  $920F  B3                         PUSHL
  $9210  8A FF 00                   LOADL_imm2             $00FF
  $9213  D4                         BYTE_POPSTORE
 >$9214  0B                         LOADL_quick   ; inline operand = 11
 >$9215  B0                         DEREF
  $9216  2B                         STORE_quick   ; inline operand = 11
  $9217  0B                         LOADL_quick   ; inline operand = 11
  $9218  D7 EC 91                   JUMPT_abs              $91EC
  $921B  CF                         RETURN

; ============================================================
; sub $921C   (frame_off=-4, body @ $9221)
; ============================================================
  $9221  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $9224  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9227  BC                         SUB
  $9228  8B 22                      BYTE_LOADR_imm1        +34
  $922A  B8                         UDIV
  $922B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $922E  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $9231  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9234  BC                         SUB
  $9235  8B 22                      BYTE_LOADR_imm1        +34
  $9237  B8                         UDIV
  $9238  A2 FE FF                   BYTE_STORE_far         $FFFE
  $923B  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $923E  8F 21                      BYTE_ADD_imm1          +33
  $9240  B3                         PUSHL
  $9241  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9244  D4                         BYTE_POPSTORE
  $9245  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9248  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $924B  BB                         ADD
  $924C  7E                         ADD_qimm   ; inline operand = 14
  $924D  2A                         STORE_quick   ; inline operand = 10
  $924E  3A                         PUSH_quick   ; inline operand = 10
  $924F  6A                         PUSH_qimm   ; inline operand = 10
  $9250  0A                         LOADL_quick   ; inline operand = 10
  $9251  D3                         BYTE_DEREF
  $9252  B3                         PUSHL
  $9253  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $9257  D4                         BYTE_POPSTORE
  $9258  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $925B  A6 4C 7D                   LOADR_abs              $7D4C (cmd_subtarget)
  $925E  BB                         ADD
  $925F  7E                         ADD_qimm   ; inline operand = 14
  $9260  2A                         STORE_quick   ; inline operand = 10
  $9261  3A                         PUSH_quick   ; inline operand = 10
  $9262  6A                         PUSH_qimm   ; inline operand = 10
  $9263  0A                         LOADL_quick   ; inline operand = 10
  $9264  D3                         BYTE_DEREF
  $9265  B3                         PUSHL
  $9266  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $926A  D4                         BYTE_POPSTORE
  $926B  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $926E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $9271  E9 DB 91 04                CALL_abs_imm1          $91DB (clear_officer_liege_refs) {bytecode}, $04
  $9275  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $9278  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $927B  E9 DB 91 04                CALL_abs_imm1          $91DB (clear_officer_liege_refs) {bytecode}, $04
  $927F  CF                         RETURN

; ============================================================
; sub $9280   (frame_off=+0, body @ $9285)
; ============================================================
  $9285  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $9288  8F 1E                      BYTE_ADD_imm1          +30
  $928A  B3                         PUSHL
  $928B  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $928E  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9291  BC                         SUB
  $9292  8B 22                      BYTE_LOADR_imm1        +34
  $9294  B8                         UDIV
  $9295  D4                         BYTE_POPSTORE
  $9296  8E F7 00                   PUSH_imm2              $00F7
  $9299  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $929C  77                         ADD_qimm   ; inline operand = 7
  $929D  B4                         POPR
  $929E  B3                         PUSHL
  $929F  D3                         BYTE_DEREF
  $92A0  DA                         AND
  $92A1  D4                         BYTE_POPSTORE
  $92A2  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $92A5  8F 1F                      BYTE_ADD_imm1          +31
  $92A7  B3                         PUSHL
  $92A8  A4 3E 7D                   LOADL_abs              $7D3E (duel_champions)
  $92AB  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $92AE  BC                         SUB
  $92AF  8B 19                      BYTE_LOADR_imm1        +25
  $92B1  B8                         UDIV
  $92B2  D4                         BYTE_POPSTORE
  $92B3  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $92B6  8F 20                      BYTE_ADD_imm1          +32
  $92B8  B3                         PUSHL
  $92B9  AA 3E 7D                   PUSH_abs               $7D3E (duel_champions)
  $92BC  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $92C0  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $92C3  BC                         SUB
  $92C4  8B 22                      BYTE_LOADR_imm1        +34
  $92C6  B8                         UDIV
  $92C7  D4                         BYTE_POPSTORE
  $92C8  CF                         RETURN

; ============================================================
; sub $92C9   (frame_off=+0, body @ $92CE)
; ============================================================
  $92CE  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $92D1  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $92D4  BC                         SUB
  $92D5  8B 22                      BYTE_LOADR_imm1        +34
  $92D7  B8                         UDIV
  $92D8  B3                         PUSHL
  $92D9  41                         LOADL_qimm   ; inline operand = 1
  $92DA  B4                         POPR
  $92DB  BD                         LSHIFT
  $92DC  B3                         PUSHL
  $92DD  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $92E0  7A                         ADD_qimm   ; inline operand = 10
  $92E1  B4                         POPR
  $92E2  B3                         PUSHL
  $92E3  B0                         DEREF
  $92E4  DB                         OR
  $92E5  B1                         POPSTORE
  $92E6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $92E9  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $92EC  BC                         SUB
  $92ED  8B 22                      BYTE_LOADR_imm1        +34
  $92EF  B8                         UDIV
  $92F0  B3                         PUSHL
  $92F1  41                         LOADL_qimm   ; inline operand = 1
  $92F2  B4                         POPR
  $92F3  BD                         LSHIFT
  $92F4  B3                         PUSHL
  $92F5  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $92F8  7A                         ADD_qimm   ; inline operand = 10
  $92F9  B4                         POPR
  $92FA  B3                         PUSHL
  $92FB  B0                         DEREF
  $92FC  DB                         OR
  $92FD  B1                         POPSTORE
  $92FE  8D EC                      BYTE_PUSH_imm1         -20
  $9300  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $9303  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $9306  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $930A  8D EC                      BYTE_PUSH_imm1         -20
  $930C  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $930F  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $9312  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {bytecode}, $06
  $9316  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $9319  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $931C  E9 DB 91 04                CALL_abs_imm1          $91DB (clear_officer_liege_refs) {bytecode}, $04
  $9320  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $9323  AA 4C 7D                   PUSH_abs               $7D4C (cmd_subtarget)
  $9326  E9 DB 91 04                CALL_abs_imm1          $91DB (clear_officer_liege_refs) {bytecode}, $04
  $932A  CF                         RETURN

; ============================================================
; sub $932B   (frame_off=-4, body @ $9330)
; ============================================================
  $9330  3C                         PUSH_quick   ; inline operand = 12
  $9331  8E 09 A9                   PUSH_imm2              $A909
  $9334  8E E0 00                   PUSH_imm2              $00E0
  $9337  62                         PUSH_qimm   ; inline operand = 2
  $9338  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $933C  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $933F  D6 9A 93                   JUMP_abs               $939A
 >$9342  3B                         PUSH_quick   ; inline operand = 11
  $9343  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9347  D7 4E 93                   JUMPT_abs              $934E
  $934A  41                         LOADL_qimm   ; inline operand = 1
  $934B  D6 4F 93                   JUMP_abs               $934F
 >$934E  40                         LOADL_qimm   ; inline operand = 0
 >$934F  D7 98 93                   JUMPT_abs              $9398
  $9352  3B                         PUSH_quick   ; inline operand = 11
  $9353  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9357  B3                         PUSHL
  $9358  3C                         PUSH_quick   ; inline operand = 12
  $9359  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $935D  B4                         POPR
  $935E  C0                         CMPEQ
  $935F  D8 66 93                   JUMPF_abs              $9366
  $9362  41                         LOADL_qimm   ; inline operand = 1
  $9363  D6 67 93                   JUMP_abs               $9367
 >$9366  40                         LOADL_qimm   ; inline operand = 0
 >$9367  D8 98 93                   JUMPF_abs              $9398
  $936A  0B                         LOADL_quick   ; inline operand = 11
  $936B  7F                         ADD_qimm   ; inline operand = 15
  $936C  D3                         BYTE_DEREF
  $936D  8C FF 00                   LOADR_imm2             $00FF
  $9370  C1                         CMPNE
  $9371  D8 78 93                   JUMPF_abs              $9378
  $9374  41                         LOADL_qimm   ; inline operand = 1
  $9375  D6 79 93                   JUMP_abs               $9379
 >$9378  40                         LOADL_qimm   ; inline operand = 0
 >$9379  D7 98 93                   JUMPT_abs              $9398
  $937C  3D                         PUSH_quick   ; inline operand = 13
  $937D  3C                         PUSH_quick   ; inline operand = 12
  $937E  8E C1 AA                   PUSH_imm2              $AAC1
  $9381  8E E0 00                   PUSH_imm2              $00E0
  $9384  62                         PUSH_qimm   ; inline operand = 2
  $9385  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9389  3D                         PUSH_quick   ; inline operand = 13
  $938A  3B                         PUSH_quick   ; inline operand = 11
  $938B  8E 33 AA                   PUSH_imm2              $AA33
  $938E  8E E0 00                   PUSH_imm2              $00E0
  $9391  62                         PUSH_qimm   ; inline operand = 2
  $9392  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9396  41                         LOADL_qimm   ; inline operand = 1
  $9397  CF                         RETURN
 >$9398  0A                         LOADL_quick   ; inline operand = 10
  $9399  72                         ADD_qimm   ; inline operand = 2
 >$939A  2A                         STORE_quick   ; inline operand = 10
  $939B  0A                         LOADL_quick   ; inline operand = 10
  $939C  B0                         DEREF
  $939D  2B                         STORE_quick   ; inline operand = 11
  $939E  D7 42 93                   JUMPT_abs              $9342
  $93A1  40                         LOADL_qimm   ; inline operand = 0
  $93A2  CF                         RETURN

; ============================================================
; sub $93A3   (frame_off=-7, body @ $93A8)
; ============================================================
  $93A8  3D                         PUSH_quick   ; inline operand = 13
  $93A9  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $93AD  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $93B0  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $93B3  54                         LOADR_qimm   ; inline operand = 4
  $93B4  C0                         CMPEQ
  $93B5  D8 A6 94                   JUMPF_abs              $94A6
  $93B8  3D                         PUSH_quick   ; inline operand = 13
  $93B9  AA 2F 78                   PUSH_abs               $782F (active_record)
  $93BC  8E 70 A6                   PUSH_imm2              $A670
  $93BF  8E E0 00                   PUSH_imm2              $00E0
  $93C2  62                         PUSH_qimm   ; inline operand = 2
  $93C3  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $93C7  0D                         LOADL_quick   ; inline operand = 13
  $93C8  77                         ADD_qimm   ; inline operand = 7
  $93C9  B3                         PUSHL
  $93CA  0E                         LOADL_quick   ; inline operand = 14
  $93CB  77                         ADD_qimm   ; inline operand = 7
  $93CC  D3                         BYTE_DEREF
  $93CD  D4                         BYTE_POPSTORE
  $93CE  0D                         LOADL_quick   ; inline operand = 13
  $93CF  78                         ADD_qimm   ; inline operand = 8
  $93D0  B3                         PUSHL
  $93D1  89 28                      BYTE_LOADL_imm1        +40
  $93D3  D4                         BYTE_POPSTORE
  $93D4  3E                         PUSH_quick   ; inline operand = 14
  $93D5  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $93D9  B3                         PUSHL
  $93DA  3D                         PUSH_quick   ; inline operand = 13
  $93DB  8E C9 A7                   PUSH_imm2              $A7C9
  $93DE  8E E0 00                   PUSH_imm2              $00E0
  $93E1  62                         PUSH_qimm   ; inline operand = 2
  $93E2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $93E6  0D                         LOADL_quick   ; inline operand = 13
  $93E7  72                         ADD_qimm   ; inline operand = 2
  $93E8  D3                         BYTE_DEREF
  $93E9  52                         LOADR_qimm   ; inline operand = 2
  $93EA  DA                         AND
  $93EB  D8 87 94                   JUMPF_abs              $9487
  $93EE  0D                         LOADL_quick   ; inline operand = 13
  $93EF  7A                         ADD_qimm   ; inline operand = 10
  $93F0  D3                         BYTE_DEREF
  $93F1  8B 22                      BYTE_LOADR_imm1        +34
  $93F3  B5                         MULT
  $93F4  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $93F7  BB                         ADD
  $93F8  29                         STORE_quick   ; inline operand = 9
  $93F9  09                         LOADL_quick   ; inline operand = 9
  $93FA  A6 2A 78                   LOADR_abs              $782A (active_ruler)
  $93FD  C0                         CMPEQ
  $93FE  D8 16 94                   JUMPF_abs              $9416
  $9401  0D                         LOADL_quick   ; inline operand = 13
  $9402  78                         ADD_qimm   ; inline operand = 8
  $9403  B3                         PUSHL
  $9404  89 64                      BYTE_LOADL_imm1        +100
  $9406  D4                         BYTE_POPSTORE
  $9407  3D                         PUSH_quick   ; inline operand = 13
  $9408  8E E2 A6                   PUSH_imm2              $A6E2
  $940B  8E E0 00                   PUSH_imm2              $00E0
  $940E  62                         PUSH_qimm   ; inline operand = 2
  $940F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9413  D6 87 94                   JUMP_abs               $9487
 >$9416  60                         PUSH_qimm   ; inline operand = 0
  $9417  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $941A  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $941E  B3                         PUSHL
  $941F  60                         PUSH_qimm   ; inline operand = 0
  $9420  3D                         PUSH_quick   ; inline operand = 13
  $9421  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9425  B4                         POPR
  $9426  DA                         AND
  $9427  D7 61 94                   JUMPT_abs              $9461
  $942A  3D                         PUSH_quick   ; inline operand = 13
  $942B  09                         LOADL_quick   ; inline operand = 9
  $942C  B0                         DEREF
  $942D  B3                         PUSHL
  $942E  E9 95 84 04                CALL_abs_imm1          $8495 (officer_diff) {bytecode}, $04
  $9432  B3                         PUSHL
  $9433  3D                         PUSH_quick   ; inline operand = 13
  $9434  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $9437  E9 95 84 04                CALL_abs_imm1          $8495 (officer_diff) {bytecode}, $04
  $943B  B4                         POPR
  $943C  C6                         UCMPLT
  $943D  D8 6E 94                   JUMPF_abs              $946E
  $9440  60                         PUSH_qimm   ; inline operand = 0
  $9441  3D                         PUSH_quick   ; inline operand = 13
  $9442  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $9446  53                         LOADR_qimm   ; inline operand = 3
  $9447  B8                         UDIV
  $9448  B3                         PUSHL
  $9449  89 21                      BYTE_LOADL_imm1        +33
  $944B  B4                         POPR
  $944C  BC                         SUB
  $944D  B3                         PUSHL
  $944E  8D 64                      BYTE_PUSH_imm1         +100
  $9450  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9454  B4                         POPR
  $9455  C6                         UCMPLT
  $9456  D8 5D 94                   JUMPF_abs              $945D
  $9459  41                         LOADL_qimm   ; inline operand = 1
  $945A  D6 5E 94                   JUMP_abs               $945E
 >$945D  40                         LOADL_qimm   ; inline operand = 0
 >$945E  D8 6E 94                   JUMPF_abs              $946E
 >$9461  8E FD 00                   PUSH_imm2              $00FD
  $9464  0D                         LOADL_quick   ; inline operand = 13
  $9465  72                         ADD_qimm   ; inline operand = 2
  $9466  B4                         POPR
  $9467  B3                         PUSHL
  $9468  D3                         BYTE_DEREF
  $9469  DA                         AND
  $946A  D4                         BYTE_POPSTORE
  $946B  D6 87 94                   JUMP_abs               $9487
 >$946E  6A                         PUSH_qimm   ; inline operand = 10
  $946F  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9473  B3                         PUSHL
  $9474  89 5F                      BYTE_LOADL_imm1        +95
  $9476  B4                         POPR
  $9477  BC                         SUB
  $9478  B3                         PUSHL
  $9479  8D 14                      BYTE_PUSH_imm1         +20
  $947B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $947F  B3                         PUSHL
  $9480  0D                         LOADL_quick   ; inline operand = 13
  $9481  78                         ADD_qimm   ; inline operand = 8
  $9482  B3                         PUSHL
  $9483  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$9487  0D                         LOADL_quick   ; inline operand = 13
  $9488  79                         ADD_qimm   ; inline operand = 9
  $9489  B3                         PUSHL
  $948A  41                         LOADL_qimm   ; inline operand = 1
  $948B  D4                         BYTE_POPSTORE
  $948C  61                         PUSH_qimm   ; inline operand = 1
  $948D  0D                         LOADL_quick   ; inline operand = 13
  $948E  72                         ADD_qimm   ; inline operand = 2
  $948F  B4                         POPR
  $9490  B3                         PUSHL
  $9491  D3                         BYTE_DEREF
  $9492  DB                         OR
  $9493  D4                         BYTE_POPSTORE
  $9494  3D                         PUSH_quick   ; inline operand = 13
  $9495  AA 2F 78                   PUSH_abs               $782F (active_record)
  $9498  8E 33 AA                   PUSH_imm2              $AA33
  $949B  8E E0 00                   PUSH_imm2              $00E0
  $949E  62                         PUSH_qimm   ; inline operand = 2
  $949F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $94A3  D6 8A 95                   JUMP_abs               $958A
 >$94A6  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $94A9  51                         LOADR_qimm   ; inline operand = 1
  $94AA  C0                         CMPEQ
  $94AB  D8 28 95                   JUMPF_abs              $9528
  $94AE  0D                         LOADL_quick   ; inline operand = 13
  $94AF  B0                         DEREF
  $94B0  D6 FF 94                   JUMP_abs               $94FF
 >$94B3  0B                         LOADL_quick   ; inline operand = 11
  $94B4  B0                         DEREF
  $94B5  2A                         STORE_quick   ; inline operand = 10
  $94B6  63                         PUSH_qimm   ; inline operand = 3
  $94B7  3E                         PUSH_quick   ; inline operand = 14
  $94B8  3B                         PUSH_quick   ; inline operand = 11
  $94B9  E9 C7 87 06                CALL_abs_imm1          $87C7 (score_officer_loyalty) {bytecode}, $06
  $94BD  B3                         PUSHL
  $94BE  8D 64                      BYTE_PUSH_imm1         +100
  $94C0  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $94C4  B4                         POPR
  $94C5  C6                         UCMPLT
  $94C6  D8 CD 94                   JUMPF_abs              $94CD
  $94C9  41                         LOADL_qimm   ; inline operand = 1
  $94CA  D6 CE 94                   JUMP_abs               $94CE
 >$94CD  40                         LOADL_qimm   ; inline operand = 0
 >$94CE  D7 EF 94                   JUMPT_abs              $94EF
  $94D1  3B                         PUSH_quick   ; inline operand = 11
  $94D2  3C                         PUSH_quick   ; inline operand = 12
  $94D3  E9 2B 93 04                CALL_abs_imm1          $932B (relocate_officer_same_ruler) {bytecode}, $04
  $94D7  D7 FE 94                   JUMPT_abs              $94FE
  $94DA  3B                         PUSH_quick   ; inline operand = 11
  $94DB  3C                         PUSH_quick   ; inline operand = 12
  $94DC  8E C1 AA                   PUSH_imm2              $AAC1
  $94DF  8E E0 00                   PUSH_imm2              $00E0
  $94E2  62                         PUSH_qimm   ; inline operand = 2
  $94E3  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $94E7  3B                         PUSH_quick   ; inline operand = 11
  $94E8  3C                         PUSH_quick   ; inline operand = 12
  $94E9  8E 84 A7                   PUSH_imm2              $A784
  $94EC  D6 F6 94                   JUMP_abs               $94F6
 >$94EF  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $94F2  3B                         PUSH_quick   ; inline operand = 11
  $94F3  8E F5 A7                   PUSH_imm2              $A7F5
 >$94F6  8E E0 00                   PUSH_imm2              $00E0
  $94F9  62                         PUSH_qimm   ; inline operand = 2
  $94FA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
 >$94FE  0A                         LOADL_quick   ; inline operand = 10
 >$94FF  2B                         STORE_quick   ; inline operand = 11
  $9500  0B                         LOADL_quick   ; inline operand = 11
  $9501  D7 B3 94                   JUMPT_abs              $94B3
  $9504  3C                         PUSH_quick   ; inline operand = 12
  $9505  3C                         PUSH_quick   ; inline operand = 12
  $9506  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $950A  B3                         PUSHL
  $950B  8E CE A9                   PUSH_imm2              $A9CE
  $950E  8E E0 00                   PUSH_imm2              $00E0
  $9511  62                         PUSH_qimm   ; inline operand = 2
  $9512  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9516  3C                         PUSH_quick   ; inline operand = 12
  $9517  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $951A  8E 5B A9                   PUSH_imm2              $A95B
  $951D  8E E0 00                   PUSH_imm2              $00E0
  $9520  62                         PUSH_qimm   ; inline operand = 2
  $9521  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9525  D6 4C 95                   JUMP_abs               $954C
 >$9528  3D                         PUSH_quick   ; inline operand = 13
  $9529  3C                         PUSH_quick   ; inline operand = 12
  $952A  8E C1 AA                   PUSH_imm2              $AAC1
  $952D  8E E0 00                   PUSH_imm2              $00E0
  $9530  62                         PUSH_qimm   ; inline operand = 2
  $9531  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9535  3D                         PUSH_quick   ; inline operand = 13
  $9536  AA 2F 78                   PUSH_abs               $782F (active_record)
  $9539  8E 33 AA                   PUSH_imm2              $AA33
  $953C  8E E0 00                   PUSH_imm2              $00E0
  $953F  62                         PUSH_qimm   ; inline operand = 2
  $9540  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9544  61                         PUSH_qimm   ; inline operand = 1
  $9545  0D                         LOADL_quick   ; inline operand = 13
  $9546  72                         ADD_qimm   ; inline operand = 2
  $9547  B4                         POPR
  $9548  B3                         PUSHL
  $9549  D3                         BYTE_DEREF
  $954A  DB                         OR
  $954B  D4                         BYTE_POPSTORE
 >$954C  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $954F  3D                         PUSH_quick   ; inline operand = 13
  $9550  8E F5 A7                   PUSH_imm2              $A7F5
  $9553  8E E0 00                   PUSH_imm2              $00E0
  $9556  62                         PUSH_qimm   ; inline operand = 2
  $9557  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $955B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $955E  51                         LOADR_qimm   ; inline operand = 1
  $955F  C0                         CMPEQ
  $9560  D8 8A 95                   JUMPF_abs              $958A
  $9563  3C                         PUSH_quick   ; inline operand = 12
  $9564  8E 2C A4                   PUSH_imm2              $A42C
  $9567  8E E0 00                   PUSH_imm2              $00E0
  $956A  62                         PUSH_qimm   ; inline operand = 2
  $956B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $956F  8E FB 00                   PUSH_imm2              $00FB
  $9572  0C                         LOADL_quick   ; inline operand = 12
  $9573  8F 10                      BYTE_ADD_imm1          +16
  $9575  B4                         POPR
  $9576  B3                         PUSHL
  $9577  D3                         BYTE_DEREF
  $9578  DA                         AND
  $9579  D4                         BYTE_POPSTORE
  $957A  0C                         LOADL_quick   ; inline operand = 12
  $957B  8F 12                      BYTE_ADD_imm1          +18
  $957D  B3                         PUSHL
  $957E  8A FF 00                   LOADL_imm2             $00FF
  $9581  D4                         BYTE_POPSTORE
  $9582  0C                         LOADL_quick   ; inline operand = 12
  $9583  8F 13                      BYTE_ADD_imm1          +19
  $9585  B3                         PUSHL
  $9586  8A FF 00                   LOADL_imm2             $00FF
  $9589  D4                         BYTE_POPSTORE
 >$958A  CF                         RETURN

; ============================================================
; sub $958B   (frame_off=-4, body @ $9590)
; ============================================================
  $9590  40                         LOADL_qimm   ; inline operand = 0
  $9591  2B                         STORE_quick   ; inline operand = 11
  $9592  A4 2F 78                   LOADL_abs              $782F (active_record)
  $9595  72                         ADD_qimm   ; inline operand = 2
  $9596  D6 AF 95                   JUMP_abs               $95AF
 >$9599  0A                         LOADL_quick   ; inline operand = 10
  $959A  7C                         ADD_qimm   ; inline operand = 12
  $959B  B0                         DEREF
  $959C  8B 64                      BYTE_LOADR_imm1        +100
  $959E  C6                         UCMPLT
  $959F  D8 AE 95                   JUMPF_abs              $95AE
  $95A2  0A                         LOADL_quick   ; inline operand = 10
  $95A3  7C                         ADD_qimm   ; inline operand = 12
  $95A4  B0                         DEREF
  $95A5  B3                         PUSHL
  $95A6  89 64                      BYTE_LOADL_imm1        +100
  $95A8  B4                         POPR
  $95A9  BC                         SUB
  $95AA  CD                         SWAP
  $95AB  0B                         LOADL_quick   ; inline operand = 11
  $95AC  BB                         ADD
  $95AD  2B                         STORE_quick   ; inline operand = 11
 >$95AE  0A                         LOADL_quick   ; inline operand = 10
 >$95AF  B0                         DEREF
  $95B0  2A                         STORE_quick   ; inline operand = 10
  $95B1  0A                         LOADL_quick   ; inline operand = 10
  $95B2  D7 99 95                   JUMPT_abs              $9599
  $95B5  0B                         LOADL_quick   ; inline operand = 11
  $95B6  CF                         RETURN

; ============================================================
; sub $95B7   (frame_off=+0, body @ $95BC)
; ============================================================
  $95BC  AA 2F 78                   PUSH_abs               $782F (active_record)
  $95BF  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $95C3  D0                         INC
  $95C4  B3                         PUSHL
  $95C5  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $95C9  B3                         PUSHL
  $95CA  0C                         LOADL_quick   ; inline operand = 12
  $95CB  75                         ADD_qimm   ; inline operand = 5
  $95CC  D3                         BYTE_DEREF
  $95CD  D2                         LSHIFT1
  $95CE  B4                         POPR
  $95CF  B8                         UDIV
  $95D0  CF                         RETURN

; ============================================================
; sub $95D1   (frame_off=+0, body @ $95D6)
; ============================================================
  $95D6  0C                         LOADL_quick   ; inline operand = 12
  $95D7  78                         ADD_qimm   ; inline operand = 8
  $95D8  B0                         DEREF
  $95D9  B3                         PUSHL
  $95DA  8A 30 75                   LOADL_imm2             $7530
  $95DD  B4                         POPR
  $95DE  BC                         SUB
  $95DF  B3                         PUSHL
  $95E0  A4 2F 78                   LOADL_abs              $782F (active_record)
  $95E3  78                         ADD_qimm   ; inline operand = 8
  $95E4  B0                         DEREF
  $95E5  B3                         PUSHL
  $95E6  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $95EA  CF                         RETURN

; ============================================================
; sub $95EB   (frame_off=+0, body @ $95F0)
; ============================================================
  $95F0  0C                         LOADL_quick   ; inline operand = 12
  $95F1  7A                         ADD_qimm   ; inline operand = 10
  $95F2  B0                         DEREF
  $95F3  B3                         PUSHL
  $95F4  8A 30 75                   LOADL_imm2             $7530
  $95F7  B4                         POPR
  $95F8  BC                         SUB
  $95F9  B3                         PUSHL
  $95FA  A4 2F 78                   LOADL_abs              $782F (active_record)
  $95FD  7A                         ADD_qimm   ; inline operand = 10
  $95FE  B0                         DEREF
  $95FF  B3                         PUSHL
  $9600  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $9604  CF                         RETURN

; ============================================================
; sub $9605   (frame_off=+0, body @ $960A)
; ============================================================
  $960A  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $960D  0C                         LOADL_quick   ; inline operand = 12
  $960E  78                         ADD_qimm   ; inline operand = 8
  $960F  B4                         POPR
  $9610  B3                         PUSHL
  $9611  B0                         DEREF
  $9612  BC                         SUB
  $9613  B1                         POPSTORE
  $9614  AA 46 7D                   PUSH_abs               $7D46 (develop_flood_amt)
  $9617  0C                         LOADL_quick   ; inline operand = 12
  $9618  7A                         ADD_qimm   ; inline operand = 10
  $9619  B4                         POPR
  $961A  B3                         PUSHL
  $961B  B0                         DEREF
  $961C  BC                         SUB
  $961D  B1                         POPSTORE
  $961E  CF                         RETURN

; ============================================================
; sub $961F   (frame_off=+0, body @ $9624)
; ============================================================
  $9624  8E 30 75                   PUSH_imm2              $7530
  $9627  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $962A  0C                         LOADL_quick   ; inline operand = 12
  $962B  78                         ADD_qimm   ; inline operand = 8
  $962C  B3                         PUSHL
  $962D  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $9631  8E 30 75                   PUSH_imm2              $7530
  $9634  AA 46 7D                   PUSH_abs               $7D46 (develop_flood_amt)
  $9637  0C                         LOADL_quick   ; inline operand = 12
  $9638  7A                         ADD_qimm   ; inline operand = 10
  $9639  B3                         PUSHL
  $963A  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $963E  CF                         RETURN

; ============================================================
; sub $963F   (frame_off=-4, body @ $9644)
; ============================================================
  $9644  3C                         PUSH_quick   ; inline operand = 12
  $9645  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9649  2B                         STORE_quick   ; inline operand = 11
  $964A  0C                         LOADL_quick   ; inline operand = 12
  $964B  7F                         ADD_qimm   ; inline operand = 15
  $964C  D3                         BYTE_DEREF
  $964D  8C FF 00                   LOADR_imm2             $00FF
  $9650  C1                         CMPNE
  $9651  D8 58 96                   JUMPF_abs              $9658
  $9654  41                         LOADL_qimm   ; inline operand = 1
  $9655  D6 59 96                   JUMP_abs               $9659
 >$9658  40                         LOADL_qimm   ; inline operand = 0
 >$9659  D7 6F 96                   JUMPT_abs              $966F
  $965C  0C                         LOADL_quick   ; inline operand = 12
  $965D  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9660  BC                         SUB
  $9661  8B 19                      BYTE_LOADR_imm1        +25
  $9663  B8                         UDIV
  $9664  B3                         PUSHL
  $9665  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $9668  E9 6E 8E 04                CALL_abs_imm1          $8E6E (is_province_adjacent) {bytecode}, $04
  $966C  D7 71 96                   JUMPT_abs              $9671
 >$966F  40                         LOADL_qimm   ; inline operand = 0
  $9670  CF                         RETURN
 >$9671  0C                         LOADL_quick   ; inline operand = 12
  $9672  72                         ADD_qimm   ; inline operand = 2
  $9673  B0                         DEREF
  $9674  D6 99 96                   JUMP_abs               $9699
 >$9677  A0 0D 00                   BYTE_LOADL_far         $000D
  $967A  D8 86 96                   JUMPF_abs              $9686
  $967D  0A                         LOADL_quick   ; inline operand = 10
  $967E  7C                         ADD_qimm   ; inline operand = 12
  $967F  B0                         DEREF
  $9680  8B 1E                      BYTE_LOADR_imm1        +30
  $9682  C6                         UCMPLT
  $9683  D7 98 96                   JUMPT_abs              $9698
 >$9686  0A                         LOADL_quick   ; inline operand = 10
  $9687  73                         ADD_qimm   ; inline operand = 3
  $9688  D3                         BYTE_DEREF
  $9689  5F                         LOADR_qimm   ; inline operand = 15
  $968A  DA                         AND
  $968B  D8 92 96                   JUMPF_abs              $9692
  $968E  40                         LOADL_qimm   ; inline operand = 0
  $968F  D6 93 96                   JUMP_abs               $9693
 >$9692  41                         LOADL_qimm   ; inline operand = 1
 >$9693  D8 98 96                   JUMPF_abs              $9698
  $9696  41                         LOADL_qimm   ; inline operand = 1
  $9697  CF                         RETURN
 >$9698  0A                         LOADL_quick   ; inline operand = 10
 >$9699  B0                         DEREF
  $969A  2A                         STORE_quick   ; inline operand = 10
  $969B  0A                         LOADL_quick   ; inline operand = 10
  $969C  D7 77 96                   JUMPT_abs              $9677
  $969F  40                         LOADL_qimm   ; inline operand = 0
  $96A0  CF                         RETURN

; ============================================================
; sub $96A1   (frame_off=-5, body @ $96A6)
; ============================================================
  $96A6  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $96A9  85 FB                      STORE_near             $FB
  $96AB  40                         LOADL_qimm   ; inline operand = 0
  $96AC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $96AF  0C                         LOADL_quick   ; inline operand = 12
  $96B0  72                         ADD_qimm   ; inline operand = 2
  $96B1  D6 D5 96                   JUMP_abs               $96D5
 >$96B4  A0 0D 00                   BYTE_LOADL_far         $000D
  $96B7  B3                         PUSHL
  $96B8  87 FD                      PUSH_near              $FD
  $96BA  E9 3F 96 04                CALL_abs_imm1          $963F (is_valid_recruit_province) {bytecode}, $04
  $96BE  D8 D3 96                   JUMPF_abs              $96D3
  $96C1  81 FB                      LOADL_near             $FB
  $96C3  72                         ADD_qimm   ; inline operand = 2
  $96C4  85 FB                      STORE_near             $FB
  $96C6  8F FE                      BYTE_ADD_imm1          -2
  $96C8  B3                         PUSHL
  $96C9  81 FD                      LOADL_near             $FD
  $96CB  B1                         POPSTORE
  $96CC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $96CF  D0                         INC
  $96D0  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$96D3  81 FD                      LOADL_near             $FD
 >$96D5  B0                         DEREF
  $96D6  85 FD                      STORE_near             $FD
  $96D8  81 FD                      LOADL_near             $FD
  $96DA  D7 B4 96                   JUMPT_abs              $96B4
  $96DD  87 FB                      PUSH_near              $FB
  $96DF  40                         LOADL_qimm   ; inline operand = 0
  $96E0  B1                         POPSTORE
  $96E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $96E4  CF                         RETURN

; ============================================================
; sub $96E5   (frame_off=+0, body @ $96EA)
; ============================================================
  $96EA  62                         PUSH_qimm   ; inline operand = 2
  $96EB  8E 7A A5                   PUSH_imm2              $A57A
  $96EE  8E E0 00                   PUSH_imm2              $00E0
  $96F1  62                         PUSH_qimm   ; inline operand = 2
  $96F2  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $96F6  CF                         RETURN

; ============================================================
; sub $96F7   (frame_off=+0, body @ $96FC)
; ============================================================
  $96FC  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $96FF  D6 05 97                   JUMP_abs               $9705
 >$9702  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
 >$9705  8D 1E                      BYTE_PUSH_imm1         +30
  $9707  E9 81 C9 02                CALL_abs_imm1          $C981 (wait_frames_or_input) {bytecode}, $02
  $970B  D8 02 97                   JUMPF_abs              $9702
  $970E  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $9711  CF                         RETURN

; ============================================================
; sub $9712   (frame_off=+0, body @ $9717)
; ============================================================
  $9717  60                         PUSH_qimm   ; inline operand = 0
  $9718  60                         PUSH_qimm   ; inline operand = 0
  $9719  63                         PUSH_qimm   ; inline operand = 3
  $971A  68                         PUSH_qimm   ; inline operand = 8
  $971B  65                         PUSH_qimm   ; inline operand = 5
  $971C  8D 16                      BYTE_PUSH_imm1         +22
  $971E  67                         PUSH_qimm   ; inline operand = 7
  $971F  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $9723  CF                         RETURN

; ============================================================
; sub $9724   (frame_off=+0, body @ $9729)
; ============================================================
  $9729  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $972C  8D 10                      BYTE_PUSH_imm1         +16
  $972E  60                         PUSH_qimm   ; inline operand = 0
  $972F  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $9733  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $9736  60                         PUSH_qimm   ; inline operand = 0
  $9737  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $973B  CF                         RETURN

; ============================================================
; sub $973C   (frame_off=+0, body @ $9741)
; ============================================================
  $9741  0C                         LOADL_quick   ; inline operand = 12
  $9742  D7 4A 97                   JUMPT_abs              $974A
  $9745  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {bytecode}
  $9748  41                         LOADL_qimm   ; inline operand = 1
  $9749  CF                         RETURN
 >$974A  8E C0 AF                   PUSH_imm2              $AFC0
  $974D  8E E0 00                   PUSH_imm2              $00E0
  $9750  62                         PUSH_qimm   ; inline operand = 2
  $9751  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $9755  40                         LOADL_qimm   ; inline operand = 0
  $9756  CF                         RETURN

; ============================================================
; sub $9757   (frame_off=+0, body @ $975C)
; ============================================================
  $975C  AC E8 83                   CALL_abs               $83E8 (count_ruler_provinces) {bytecode}
  $975F  D7 77 97                   JUMPT_abs              $9777
  $9762  A0 0B 00                   BYTE_LOADL_far         $000B
  $9765  D8 70 97                   JUMPF_abs              $9770
  $9768  61                         PUSH_qimm   ; inline operand = 1
  $9769  AA 2F 78                   PUSH_abs               $782F (active_record)
  $976C  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {bytecode}, $04
 >$9770  61                         PUSH_qimm   ; inline operand = 1
  $9771  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {bytecode}, $02
  $9775  41                         LOADL_qimm   ; inline operand = 1
  $9776  CF                         RETURN
 >$9777  40                         LOADL_qimm   ; inline operand = 0
  $9778  CF                         RETURN

; ============================================================
; sub $9779   (frame_off=+0, body @ $977E)
; ============================================================
  $977E  8E A8 A4                   PUSH_imm2              $A4A8
  $9781  8E E0 00                   PUSH_imm2              $00E0
  $9784  62                         PUSH_qimm   ; inline operand = 2
  $9785  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $9789  CF                         RETURN

; ============================================================
; sub $978A   (frame_off=+0, body @ $978F)
; ============================================================
  $978F  A0 0B 00                   BYTE_LOADL_far         $000B
  $9792  B3                         PUSHL
  $9793  66                         PUSH_qimm   ; inline operand = 6
  $9794  69                         PUSH_qimm   ; inline operand = 9
  $9795  8D 17                      BYTE_PUSH_imm1         +23
  $9797  8E 15 B0                   PUSH_imm2              $B015
  $979A  8E E0 00                   PUSH_imm2              $00E0
  $979D  62                         PUSH_qimm   ; inline operand = 2
  $979E  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $97A2  CF                         RETURN

; ============================================================
; sub $97A3   (frame_off=+0, body @ $97A8)
; ============================================================
  $97A8  D6 B6 97                   JUMP_abs               $97B6
 >$97AB  8E FD AB                   PUSH_imm2              $ABFD
  $97AE  8E E0 00                   PUSH_imm2              $00E0
  $97B1  62                         PUSH_qimm   ; inline operand = 2
  $97B2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$97B6  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $97B9  D7 AB 97                   JUMPT_abs              $97AB
  $97BC  CF                         RETURN

; ============================================================
; sub $97BD   (frame_off=-4, body @ $97C2)
; ============================================================
  $97C2  8D 18                      BYTE_PUSH_imm1         +24
  $97C4  63                         PUSH_qimm   ; inline operand = 3
  $97C5  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $97C9  8E 42 9F                   PUSH_imm2              $9F42 (msg_reduce_soldiers_to_0)
  $97CC  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $97D0  8D 19                      BYTE_PUSH_imm1         +25
  $97D2  63                         PUSH_qimm   ; inline operand = 3
  $97D3  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $97D7  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $97DA  D7 DF 97                   JUMPT_abs              $97DF
  $97DD  41                         LOADL_qimm   ; inline operand = 1
  $97DE  CF                         RETURN
 >$97DF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $97E2  72                         ADD_qimm   ; inline operand = 2
  $97E3  D6 3E 98                   JUMP_abs               $983E
 >$97E6  0B                         LOADL_quick   ; inline operand = 11
  $97E7  7C                         ADD_qimm   ; inline operand = 12
  $97E8  B0                         DEREF
  $97E9  2A                         STORE_quick   ; inline operand = 10
  $97EA  0A                         LOADL_quick   ; inline operand = 10
  $97EB  B7 26                      LONG                   $26
  $97ED  B7 14                      LONG                   $14
  $97EF  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $97F2  B7 26                      LONG                   $26
  $97F4  B7 15                      LONG                   $15
  $97F6  B7 03                      LONG                   $03
  $97F8  B7 14                      LONG                   $14
  $97FA  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $97FD  B7 26                      LONG                   $26
  $97FF  B7 14                      LONG                   $14
  $9801  A5 04 7D                   BYTE_LOADL_abs         $7D04
  $9804  B7 26                      LONG                   $26
  $9806  B7 15                      LONG                   $15
  $9808  B7 01                      LONG                   $01
  $980A  B7 14                      LONG                   $14
  $980C  0A                         LOADL_quick   ; inline operand = 10
  $980D  B7 26                      LONG                   $26
  $980F  B7 14                      LONG                   $14
  $9811  0B                         LOADL_quick   ; inline operand = 11
  $9812  8F 10                      BYTE_ADD_imm1          +16
  $9814  D3                         BYTE_DEREF
  $9815  B7 26                      LONG                   $26
  $9817  B7 15                      LONG                   $15
  $9819  B7 01                      LONG                   $01
  $981B  B7 15                      LONG                   $15
  $981D  B7 03                      LONG                   $03
  $981F  B7 15                      LONG                   $15
  $9821  B7 2E                      LONG                   $2E
  $9823  B7 27                      LONG                   $27
  $9825  A9 04 7D                   BYTE_STORE_abs         $7D04
  $9828  0A                         LOADL_quick   ; inline operand = 10
  $9829  CD                         SWAP
  $982A  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $982D  BB                         ADD
  $982E  A8 02 7D                   STORE_abs              $7D02 (input_amount)
  $9831  0B                         LOADL_quick   ; inline operand = 11
  $9832  8F 10                      BYTE_ADD_imm1          +16
  $9834  B3                         PUSHL
  $9835  89 64                      BYTE_LOADL_imm1        +100
  $9837  D4                         BYTE_POPSTORE
  $9838  0B                         LOADL_quick   ; inline operand = 11
  $9839  7C                         ADD_qimm   ; inline operand = 12
  $983A  B3                         PUSHL
  $983B  40                         LOADL_qimm   ; inline operand = 0
  $983C  B1                         POPSTORE
  $983D  0B                         LOADL_quick   ; inline operand = 11
 >$983E  B0                         DEREF
  $983F  2B                         STORE_quick   ; inline operand = 11
  $9840  0B                         LOADL_quick   ; inline operand = 11
  $9841  D7 E6 97                   JUMPT_abs              $97E6
  $9844  40                         LOADL_qimm   ; inline operand = 0
  $9845  CF                         RETURN

; ============================================================
; sub $9846   (frame_off=-1, body @ $984B)
; ============================================================
  $984B  A0 0B 00                   BYTE_LOADL_far         $000B
  $984E  B3                         PUSHL
  $984F  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9852  B4                         POPR
  $9853  C7                         UCMPLE
  $9854  D8 82 98                   JUMPF_abs              $9882
  $9857  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $985A  B3                         PUSHL
  $985B  A0 0B 00                   BYTE_LOADL_far         $000B
  $985E  B4                         POPR
  $985F  BC                         SUB
  $9860  57                         LOADR_qimm   ; inline operand = 7
  $9861  B5                         MULT
  $9862  72                         ADD_qimm   ; inline operand = 2
  $9863  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9866  8E F5 00                   PUSH_imm2              $00F5
  $9869  8E 64 B8                   PUSH_imm2              $B864
  $986C  A0 0B 00                   BYTE_LOADL_far         $000B
  $986F  5E                         LOADR_qimm   ; inline operand = 14
  $9870  B5                         MULT
  $9871  8C F4 B7                   LOADR_imm2             $B7F4 (gauge_tile_data)
  $9874  BB                         ADD
  $9875  B3                         PUSHL
  $9876  62                         PUSH_qimm   ; inline operand = 2
  $9877  67                         PUSH_qimm   ; inline operand = 7
  $9878  63                         PUSH_qimm   ; inline operand = 3
  $9879  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $987C  B3                         PUSHL
  $987D  68                         PUSH_qimm   ; inline operand = 8
  $987E  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
 >$9882  CF                         RETURN

; ============================================================
; sub $9883   (frame_off=+0, body @ $9888)
; ============================================================
  $9888  A0 0D 00                   BYTE_LOADL_far         $000D
  $988B  B3                         PUSHL
  $988C  A0 0B 00                   BYTE_LOADL_far         $000B
  $988F  B4                         POPR
  $9890  C0                         CMPEQ
  $9891  D8 9A 98                   JUMPF_abs              $989A
  $9894  A0 0B 00                   BYTE_LOADL_far         $000B
  $9897  D6 BD 98                   JUMP_abs               $98BD
 >$989A  8E F5 00                   PUSH_imm2              $00F5
  $989D  8E 72 B8                   PUSH_imm2              $B872
  $98A0  60                         PUSH_qimm   ; inline operand = 0
  $98A1  62                         PUSH_qimm   ; inline operand = 2
  $98A2  67                         PUSH_qimm   ; inline operand = 7
  $98A3  63                         PUSH_qimm   ; inline operand = 3
  $98A4  A0 0B 00                   BYTE_LOADL_far         $000B
  $98A7  57                         LOADR_qimm   ; inline operand = 7
  $98A8  B5                         MULT
  $98A9  72                         ADD_qimm   ; inline operand = 2
  $98AA  B3                         PUSHL
  $98AB  68                         PUSH_qimm   ; inline operand = 8
  $98AC  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $98B0  A0 0D 00                   BYTE_LOADL_far         $000D
  $98B3  8C FF 00                   LOADR_imm2             $00FF
  $98B6  C1                         CMPNE
  $98B7  D8 C8 98                   JUMPF_abs              $98C8
  $98BA  A0 0D 00                   BYTE_LOADL_far         $000D
 >$98BD  B3                         PUSHL
  $98BE  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $98C1  B4                         POPR
  $98C2  BB                         ADD
  $98C3  B3                         PUSHL
  $98C4  E9 46 98 02                CALL_abs_imm1          $9846 (draw_gauge_segment) {bytecode}, $02
 >$98C8  CF                         RETURN

; ============================================================
; sub $98C9   (frame_off=-11, body @ $98CE)
; ============================================================
  $98CE  A0 0B 00                   BYTE_LOADL_far         $000B
  $98D1  B3                         PUSHL
  $98D2  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $98D5  B4                         POPR
  $98D6  BB                         ADD
  $98D7  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $98DA  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $98DD  8C 57 9F                   LOADR_imm2             $9F57
  $98E0  BB                         ADD
  $98E1  D3                         BYTE_DEREF
  $98E2  2A                         STORE_quick   ; inline operand = 10
  $98E3  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $98E6  8C 5F 9F                   LOADR_imm2             $9F5F
  $98E9  BB                         ADD
  $98EA  D3                         BYTE_DEREF
  $98EB  29                         STORE_quick   ; inline operand = 9
  $98EC  A0 0B 00                   BYTE_LOADL_far         $000B
  $98EF  57                         LOADR_qimm   ; inline operand = 7
  $98F0  B5                         MULT
  $98F1  B3                         PUSHL
  $98F2  A0 0B 00                   BYTE_LOADL_far         $000B
  $98F5  53                         LOADR_qimm   ; inline operand = 3
  $98F6  C0                         CMPEQ
  $98F7  D8 FE 98                   JUMPF_abs              $98FE
  $98FA  40                         LOADL_qimm   ; inline operand = 0
  $98FB  D6 FF 98                   JUMP_abs               $98FF
 >$98FE  42                         LOADL_qimm   ; inline operand = 2
 >$98FF  B4                         POPR
  $9900  BB                         ADD
  $9901  85 F7                      STORE_near             $F7
  $9903  3A                         PUSH_quick   ; inline operand = 10
  $9904  69                         PUSH_qimm   ; inline operand = 9
  $9905  65                         PUSH_qimm   ; inline operand = 5
  $9906  87 F7                      PUSH_near              $F7
  $9908  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $990C  41                         LOADL_qimm   ; inline operand = 1
  $990D  D6 43 99                   JUMP_abs               $9943
 >$9910  8E FA 00                   PUSH_imm2              $00FA
  $9913  0A                         LOADL_quick   ; inline operand = 10
  $9914  1B                         LOADR_quick   ; inline operand = 11
  $9915  BC                         SUB
  $9916  59                         LOADR_qimm   ; inline operand = 9
  $9917  B5                         MULT
  $9918  B3                         PUSHL
  $9919  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $991C  D2                         LSHIFT1
  $991D  8C 77 9F                   LOADR_imm2             $9F77
  $9920  BB                         ADD
  $9921  B0                         DEREF
  $9922  B4                         POPR
  $9923  BB                         ADD
  $9924  B3                         PUSHL
  $9925  0A                         LOADL_quick   ; inline operand = 10
  $9926  1B                         LOADR_quick   ; inline operand = 11
  $9927  BC                         SUB
  $9928  59                         LOADR_qimm   ; inline operand = 9
  $9929  B5                         MULT
  $992A  B3                         PUSHL
  $992B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $992E  D2                         LSHIFT1
  $992F  8C 67 9F                   LOADR_imm2             $9F67
  $9932  BB                         ADD
  $9933  B0                         DEREF
  $9934  B4                         POPR
  $9935  BB                         ADD
  $9936  B3                         PUSHL
  $9937  3B                         PUSH_quick   ; inline operand = 11
  $9938  69                         PUSH_qimm   ; inline operand = 9
  $9939  65                         PUSH_qimm   ; inline operand = 5
  $993A  87 F7                      PUSH_near              $F7
  $993C  68                         PUSH_qimm   ; inline operand = 8
  $993D  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $9941  0B                         LOADL_quick   ; inline operand = 11
  $9942  D0                         INC
 >$9943  2B                         STORE_quick   ; inline operand = 11
  $9944  0B                         LOADL_quick   ; inline operand = 11
  $9945  1A                         LOADR_quick   ; inline operand = 10
  $9946  C7                         UCMPLE
  $9947  D7 10 99                   JUMPT_abs              $9910
 >$994A  60                         PUSH_qimm   ; inline operand = 0
  $994B  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $994F  D7 4A 99                   JUMPT_abs              $994A
  $9952  61                         PUSH_qimm   ; inline operand = 1
  $9953  39                         PUSH_quick   ; inline operand = 9
  $9954  62                         PUSH_qimm   ; inline operand = 2
  $9955  60                         PUSH_qimm   ; inline operand = 0
  $9956  65                         PUSH_qimm   ; inline operand = 5
  $9957  87 F7                      PUSH_near              $F7
  $9959  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $995C  8C 57 9F                   LOADR_imm2             $9F57
  $995F  BB                         ADD
  $9960  D3                         BYTE_DEREF
  $9961  B3                         PUSHL
  $9962  8E 87 9F                   PUSH_imm2              $9F87
  $9965  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $9969  85 F5                      STORE_near             $F5
  $996B  3A                         PUSH_quick   ; inline operand = 10
  $996C  69                         PUSH_qimm   ; inline operand = 9
  $996D  65                         PUSH_qimm   ; inline operand = 5
  $996E  87 F7                      PUSH_near              $F7
  $9970  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $9974  81 F5                      LOADL_near             $F5
  $9976  8B FF                      BYTE_LOADR_imm1        -1
  $9978  C0                         CMPEQ
  $9979  D8 7E 99                   JUMPF_abs              $997E
  $997C  40                         LOADL_qimm   ; inline operand = 0
  $997D  CF                         RETURN
 >$997E  81 F5                      LOADL_near             $F5
  $9980  D1                         DEC
  $9981  B3                         PUSHL
  $9982  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9985  54                         LOADR_qimm   ; inline operand = 4
  $9986  BD                         LSHIFT
  $9987  B4                         POPR
  $9988  DB                         OR
  $9989  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $998C  41                         LOADL_qimm   ; inline operand = 1
  $998D  CF                         RETURN

; ============================================================
; sub $998E   (frame_off=-40, body @ $9993)
; ============================================================
  $9993  6E                         PUSH_qimm   ; inline operand = 14
  $9994  DE DC FF                   LEAL_far               $FFDC
  $9997  B3                         PUSHL
  $9998  8E 64 B8                   PUSH_imm2              $B864
  $999B  8E F5 00                   PUSH_imm2              $00F5
  $999E  62                         PUSH_qimm   ; inline operand = 2
  $999F  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $99A3  8A FF 00                   LOADL_imm2             $00FF
  $99A6  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $99A9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $99AC  28                         STORE_quick   ; inline operand = 8
  $99AD  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $99B0  53                         LOADR_qimm   ; inline operand = 3
  $99B1  DA                         AND
  $99B2  A9 2E 7D                   BYTE_STORE_abs         $7D2E (menu_state)
  $99B5  8A FF 00                   LOADL_imm2             $00FF
  $99B8  A2 FF FF                   BYTE_STORE_far         $FFFF
  $99BB  40                         LOADL_qimm   ; inline operand = 0
  $99BC  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$99BF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $99C2  D8 CD 99                   JUMPF_abs              $99CD
  $99C5  60                         PUSH_qimm   ; inline operand = 0
  $99C6  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {bytecode}, $02
  $99CA  D6 1E 9A                   JUMP_abs               $9A1E
 >$99CD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $99D0  B3                         PUSHL
  $99D1  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $99D4  B4                         POPR
  $99D5  C1                         CMPNE
  $99D6  D8 EB 99                   JUMPF_abs              $99EB
  $99D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $99DC  B3                         PUSHL
  $99DD  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $99E0  B3                         PUSHL
  $99E1  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
  $99E5  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $99E8  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$99EB  60                         PUSH_qimm   ; inline operand = 0
  $99EC  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $99EF  D8 F8 99                   JUMPF_abs              $99F8
  $99F2  8A E2 00                   LOADL_imm2             $00E2
  $99F5  D6 F9 99                   JUMP_abs               $99F9
 >$99F8  40                         LOADL_qimm   ; inline operand = 0
 >$99F9  B3                         PUSHL
  $99FA  61                         PUSH_qimm   ; inline operand = 1
  $99FB  61                         PUSH_qimm   ; inline operand = 1
  $99FC  63                         PUSH_qimm   ; inline operand = 3
  $99FD  61                         PUSH_qimm   ; inline operand = 1
  $99FE  67                         PUSH_qimm   ; inline operand = 7
  $99FF  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $9A03  60                         PUSH_qimm   ; inline operand = 0
  $9A04  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9A07  54                         LOADR_qimm   ; inline operand = 4
  $9A08  C0                         CMPEQ
  $9A09  D8 10 9A                   JUMPF_abs              $9A10
  $9A0C  40                         LOADL_qimm   ; inline operand = 0
  $9A0D  D6 13 9A                   JUMP_abs               $9A13
 >$9A10  8A E1 00                   LOADL_imm2             $00E1
 >$9A13  B3                         PUSHL
  $9A14  61                         PUSH_qimm   ; inline operand = 1
  $9A15  61                         PUSH_qimm   ; inline operand = 1
  $9A16  63                         PUSH_qimm   ; inline operand = 3
  $9A17  8D 1E                      BYTE_PUSH_imm1         +30
  $9A19  67                         PUSH_qimm   ; inline operand = 7
  $9A1A  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$9A1E  60                         PUSH_qimm   ; inline operand = 0
  $9A1F  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $9A23  2A                         STORE_quick   ; inline operand = 10
  $9A24  D8 1E 9A                   JUMPF_abs              $9A1E
  $9A27  0A                         LOADL_quick   ; inline operand = 10
  $9A28  D9 08 00 01 00 4D 9A 02 00 77 9A 04 ... SWITCH_noncontig       count=8   ; .table 8 (key,target) + default (noncontiguous); SWITCH 1=>$9A4D 2=>$9A77 4=>$9A89 6=>$9A89 16=>$9AAA 32=>$9AC2 64=>$9AD8 128=>$9B8B default=>$99BF
 >$9A4D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9A50  D8 5F 9A                   JUMPF_abs              $9A5F
  $9A53  61                         PUSH_qimm   ; inline operand = 1
  $9A54  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {bytecode}, $02
  $9A58  8A FF 00                   LOADL_imm2             $00FF
  $9A5B  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $9A5E  CF                         RETURN
 >$9A5F  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9A62  B3                         PUSHL
  $9A63  E9 C9 98 02                CALL_abs_imm1          $98C9 (subcommand_menu) {bytecode}, $02
  $9A67  D8 BF 99                   JUMPF_abs              $99BF
  $9A6A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9A6D  B3                         PUSHL
  $9A6E  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9A71  B3                         PUSHL
  $9A72  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
  $9A76  CF                         RETURN
 >$9A77  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {bytecode}
  $9A7A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {bytecode}
  $9A7D  AC F7 96                   CALL_abs               $96F7 (blink_wait_selection) {bytecode}
  $9A80  60                         PUSH_qimm   ; inline operand = 0
  $9A81  38                         PUSH_quick   ; inline operand = 8
  $9A82  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {bytecode}, $04
  $9A86  D6 BF 99                   JUMP_abs               $99BF
 >$9A89  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9A8C  D8 97 9A                   JUMPF_abs              $9A97
  $9A8F  61                         PUSH_qimm   ; inline operand = 1
  $9A90  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {bytecode}, $02
  $9A94  D6 A3 9A                   JUMP_abs               $9AA3
 >$9A97  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9A9A  B3                         PUSHL
  $9A9B  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9A9E  B3                         PUSHL
  $9A9F  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
 >$9AA3  8A 90 00                   LOADL_imm2             $0090
  $9AA6  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $9AA9  CF                         RETURN
 >$9AAA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9AAD  D8 BF 99                   JUMPF_abs              $99BF
  $9AB0  61                         PUSH_qimm   ; inline operand = 1
  $9AB1  E9 8A 97 02                CALL_abs_imm1          $978A (draw_confirm_box) {bytecode}, $02
  $9AB5  40                         LOADL_qimm   ; inline operand = 0
 >$9AB6  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$9AB9  8A FF 00                   LOADL_imm2             $00FF
  $9ABC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9ABF  D6 BF 99                   JUMP_abs               $99BF
 >$9AC2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9AC5  D7 BF 99                   JUMPT_abs              $99BF
  $9AC8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9ACB  B3                         PUSHL
  $9ACC  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9ACF  B3                         PUSHL
  $9AD0  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
  $9AD4  41                         LOADL_qimm   ; inline operand = 1
  $9AD5  D6 B6 9A                   JUMP_abs               $9AB6
 >$9AD8  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9ADB  D7 BF 99                   JUMPT_abs              $99BF
  $9ADE  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9AE1  D7 7C 9B                   JUMPT_abs              $9B7C
  $9AE4  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9AE7  D8 BF 99                   JUMPF_abs              $99BF
  $9AEA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9AED  B3                         PUSHL
  $9AEE  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9AF1  B3                         PUSHL
  $9AF2  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
  $9AF6  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9AF9  D1                         DEC
  $9AFA  A9 15 79                   BYTE_STORE_abs         $7915 (war_gauge_level)
  $9AFD  6E                         PUSH_qimm   ; inline operand = 14
  $9AFE  DE EA FF                   LEAL_far               $FFEA
  $9B01  B3                         PUSHL
  $9B02  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9B05  5E                         LOADR_qimm   ; inline operand = 14
  $9B06  B5                         MULT
  $9B07  8C F4 B7                   LOADR_imm2             $B7F4 (gauge_tile_data)
  $9B0A  BB                         ADD
  $9B0B  B3                         PUSHL
  $9B0C  8E F5 00                   PUSH_imm2              $00F5
  $9B0F  62                         PUSH_qimm   ; inline operand = 2
  $9B10  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9B14  47                         LOADL_qimm   ; inline operand = 7
  $9B15  29                         STORE_quick   ; inline operand = 9
 >$9B16  DE E9 FF                   LEAL_far               $FFE9
  $9B19  B3                         PUSHL
  $9B1A  09                         LOADL_quick   ; inline operand = 9
  $9B1B  B4                         POPR
  $9B1C  BB                         ADD
  $9B1D  D3                         BYTE_DEREF
  $9B1E  A2 DA FF                   BYTE_STORE_far         $FFDA
  $9B21  DE F0 FF                   LEAL_far               $FFF0
  $9B24  B3                         PUSHL
  $9B25  09                         LOADL_quick   ; inline operand = 9
  $9B26  B4                         POPR
  $9B27  BB                         ADD
  $9B28  D3                         BYTE_DEREF
  $9B29  A2 DB FF                   BYTE_STORE_far         $FFDB
  $9B2C  DE DB FF                   LEAL_far               $FFDB
  $9B2F  B3                         PUSHL
  $9B30  09                         LOADL_quick   ; inline operand = 9
  $9B31  B4                         POPR
  $9B32  BB                         ADD
  $9B33  D3                         BYTE_DEREF
  $9B34  A2 D8 FF                   BYTE_STORE_far         $FFD8
  $9B37  DE E2 FF                   LEAL_far               $FFE2
  $9B3A  B3                         PUSHL
  $9B3B  09                         LOADL_quick   ; inline operand = 9
  $9B3C  B4                         POPR
  $9B3D  BB                         ADD
  $9B3E  D3                         BYTE_DEREF
  $9B3F  A2 D9 FF                   BYTE_STORE_far         $FFD9
  $9B42  62                         PUSH_qimm   ; inline operand = 2
  $9B43  8D 1B                      BYTE_PUSH_imm1         +27
  $9B45  63                         PUSH_qimm   ; inline operand = 3
  $9B46  62                         PUSH_qimm   ; inline operand = 2
  $9B47  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $9B4B  62                         PUSH_qimm   ; inline operand = 2
  $9B4C  8D 1B                      BYTE_PUSH_imm1         +27
  $9B4E  63                         PUSH_qimm   ; inline operand = 3
  $9B4F  63                         PUSH_qimm   ; inline operand = 3
  $9B50  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $9B54  8E FF 00                   PUSH_imm2              $00FF
  $9B57  DE D8 FF                   LEAL_far               $FFD8
  $9B5A  B3                         PUSHL
  $9B5B  DE DA FF                   LEAL_far               $FFDA
  $9B5E  B3                         PUSHL
  $9B5F  62                         PUSH_qimm   ; inline operand = 2
  $9B60  61                         PUSH_qimm   ; inline operand = 1
  $9B61  63                         PUSH_qimm   ; inline operand = 3
  $9B62  62                         PUSH_qimm   ; inline operand = 2
  $9B63  68                         PUSH_qimm   ; inline operand = 8
  $9B64  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $9B68  09                         LOADL_quick   ; inline operand = 9
  $9B69  D1                         DEC
  $9B6A  29                         STORE_quick   ; inline operand = 9
  $9B6B  09                         LOADL_quick   ; inline operand = 9
  $9B6C  50                         LOADR_qimm   ; inline operand = 0
  $9B6D  C4                         SCMPGT
  $9B6E  D7 16 9B                   JUMPT_abs              $9B16
  $9B71  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
 >$9B74  B3                         PUSHL
  $9B75  E9 46 98 02                CALL_abs_imm1          $9846 (draw_gauge_segment) {bytecode}, $02
  $9B79  D6 B9 9A                   JUMP_abs               $9AB9
 >$9B7C  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9B7F  D1                         DEC
 >$9B80  A9 2E 7D                   BYTE_STORE_abs         $7D2E (menu_state)
  $9B83  6A                         PUSH_qimm   ; inline operand = 10
  $9B84  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $9B88  D6 BF 99                   JUMP_abs               $99BF
 >$9B8B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9B8E  D7 BF 99                   JUMPT_abs              $99BF
  $9B91  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9B94  53                         LOADR_qimm   ; inline operand = 3
  $9B95  C0                         CMPEQ
  $9B96  D8 31 9C                   JUMPF_abs              $9C31
  $9B99  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9B9C  54                         LOADR_qimm   ; inline operand = 4
  $9B9D  C6                         UCMPLT
  $9B9E  D8 BF 99                   JUMPF_abs              $99BF
  $9BA1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9BA4  B3                         PUSHL
  $9BA5  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9BA8  B3                         PUSHL
  $9BA9  E9 83 98 04                CALL_abs_imm1          $9883 (update_gauge) {bytecode}, $04
  $9BAD  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9BB0  D0                         INC
  $9BB1  A9 15 79                   BYTE_STORE_abs         $7915 (war_gauge_level)
  $9BB4  6E                         PUSH_qimm   ; inline operand = 14
  $9BB5  DE EA FF                   LEAL_far               $FFEA
  $9BB8  B3                         PUSHL
  $9BB9  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9BBC  73                         ADD_qimm   ; inline operand = 3
  $9BBD  5E                         LOADR_qimm   ; inline operand = 14
  $9BBE  B5                         MULT
  $9BBF  8C F4 B7                   LOADR_imm2             $B7F4 (gauge_tile_data)
  $9BC2  BB                         ADD
  $9BC3  B3                         PUSHL
  $9BC4  8E F5 00                   PUSH_imm2              $00F5
  $9BC7  62                         PUSH_qimm   ; inline operand = 2
  $9BC8  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $9BCC  40                         LOADL_qimm   ; inline operand = 0
  $9BCD  29                         STORE_quick   ; inline operand = 9
 >$9BCE  DE EA FF                   LEAL_far               $FFEA
  $9BD1  B3                         PUSHL
  $9BD2  09                         LOADL_quick   ; inline operand = 9
  $9BD3  B4                         POPR
  $9BD4  BB                         ADD
  $9BD5  D3                         BYTE_DEREF
  $9BD6  A2 DA FF                   BYTE_STORE_far         $FFDA
  $9BD9  DE F1 FF                   LEAL_far               $FFF1
  $9BDC  B3                         PUSHL
  $9BDD  09                         LOADL_quick   ; inline operand = 9
  $9BDE  B4                         POPR
  $9BDF  BB                         ADD
  $9BE0  D3                         BYTE_DEREF
  $9BE1  A2 DB FF                   BYTE_STORE_far         $FFDB
  $9BE4  DE DC FF                   LEAL_far               $FFDC
  $9BE7  B3                         PUSHL
  $9BE8  09                         LOADL_quick   ; inline operand = 9
  $9BE9  B4                         POPR
  $9BEA  BB                         ADD
  $9BEB  D3                         BYTE_DEREF
  $9BEC  A2 D8 FF                   BYTE_STORE_far         $FFD8
  $9BEF  DE E3 FF                   LEAL_far               $FFE3
  $9BF2  B3                         PUSHL
  $9BF3  09                         LOADL_quick   ; inline operand = 9
  $9BF4  B4                         POPR
  $9BF5  BB                         ADD
  $9BF6  D3                         BYTE_DEREF
  $9BF7  A2 D9 FF                   BYTE_STORE_far         $FFD9
  $9BFA  62                         PUSH_qimm   ; inline operand = 2
  $9BFB  8D 1B                      BYTE_PUSH_imm1         +27
  $9BFD  63                         PUSH_qimm   ; inline operand = 3
  $9BFE  63                         PUSH_qimm   ; inline operand = 3
  $9BFF  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $9C03  62                         PUSH_qimm   ; inline operand = 2
  $9C04  8D 1B                      BYTE_PUSH_imm1         +27
  $9C06  63                         PUSH_qimm   ; inline operand = 3
  $9C07  62                         PUSH_qimm   ; inline operand = 2
  $9C08  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $9C0C  8E FF 00                   PUSH_imm2              $00FF
  $9C0F  DE D8 FF                   LEAL_far               $FFD8
  $9C12  B3                         PUSHL
  $9C13  DE DA FF                   LEAL_far               $FFDA
  $9C16  B3                         PUSHL
  $9C17  62                         PUSH_qimm   ; inline operand = 2
  $9C18  61                         PUSH_qimm   ; inline operand = 1
  $9C19  63                         PUSH_qimm   ; inline operand = 3
  $9C1A  8D 1D                      BYTE_PUSH_imm1         +29
  $9C1C  68                         PUSH_qimm   ; inline operand = 8
  $9C1D  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $9C21  09                         LOADL_quick   ; inline operand = 9
  $9C22  D0                         INC
  $9C23  29                         STORE_quick   ; inline operand = 9
  $9C24  09                         LOADL_quick   ; inline operand = 9
  $9C25  57                         LOADR_qimm   ; inline operand = 7
  $9C26  C2                         SCMPLT
  $9C27  D7 CE 9B                   JUMPT_abs              $9BCE
  $9C2A  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $9C2D  73                         ADD_qimm   ; inline operand = 3
  $9C2E  D6 74 9B                   JUMP_abs               $9B74
 >$9C31  A5 2E 7D                   BYTE_LOADL_abs         $7D2E (menu_state)
  $9C34  D0                         INC
  $9C35  D6 80 9B                   JUMP_abs               $9B80

; ============================================================
; sub $9C38   (frame_off=-1, body @ $9C3D)
; ============================================================
  $9C3D  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $9C40  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9C43  8A E0 00                   LOADL_imm2             $00E0
  $9C46  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $9C49  8E E7 00                   PUSH_imm2              $00E7
  $9C4C  62                         PUSH_qimm   ; inline operand = 2
  $9C4D  62                         PUSH_qimm   ; inline operand = 2
  $9C4E  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $9C52  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C55  A9 2E 78                   BYTE_STORE_abs         $782E (cur_command)
  $9C58  CF                         RETURN

; ============================================================
; sub $9C59   (frame_off=+0, body @ $9C5E)
; ============================================================
  $9C5E  0C                         LOADL_quick   ; inline operand = 12
  $9C5F  53                         LOADR_qimm   ; inline operand = 3
  $9C60  BD                         LSHIFT
  $9C61  B3                         PUSHL
  $9C62  0D                         LOADL_quick   ; inline operand = 13
  $9C63  1C                         LOADR_quick   ; inline operand = 12
  $9C64  BC                         SUB
  $9C65  53                         LOADR_qimm   ; inline operand = 3
  $9C66  BD                         LSHIFT
  $9C67  1E                         LOADR_quick   ; inline operand = 14
  $9C68  B5                         MULT
  $9C69  A6 EF 7B                   LOADR_abs              $7BEF (march_step_count)
  $9C6C  B6                         SDIV
  $9C6D  B4                         POPR
  $9C6E  BB                         ADD
  $9C6F  CF                         RETURN

; ============================================================
; sub $9C70   (frame_off=+0, body @ $9C75)
; ============================================================
  $9C75  A0 0B 00                   BYTE_LOADL_far         $000B
  $9C78  D8 81 9C                   JUMPF_abs              $9C81
  $9C7B  8A 88 9F                   LOADL_imm2             $9F88
  $9C7E  D6 84 9C                   JUMP_abs               $9C84
 >$9C81  8A 90 9F                   LOADL_imm2             $9F90
 >$9C84  B3                         PUSHL
  $9C85  65                         PUSH_qimm   ; inline operand = 5
  $9C86  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $9C8A  CF                         RETURN

; ============================================================
; sub $9C8B   (frame_off=-7, body @ $9C90)
; ============================================================
  $9C90  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $9C93  5F                         LOADR_qimm   ; inline operand = 15
  $9C94  DA                         AND
  $9C95  51                         LOADR_qimm   ; inline operand = 1
  $9C96  C0                         CMPEQ
  $9C97  D8 A0 9C                   JUMPF_abs              $9CA0
  $9C9A  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $9C9D  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {bytecode}
 >$9CA0  61                         PUSH_qimm   ; inline operand = 1
  $9CA1  E9 70 9C 02                CALL_abs_imm1          $9C70 (set_march_sound) {bytecode}, $02
  $9CA5  8E 98 9F                   PUSH_imm2              $9F98
  $9CA8  8D 10                      BYTE_PUSH_imm1         +16
  $9CAA  8D 10                      BYTE_PUSH_imm1         +16
  $9CAC  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $9CB0  6E                         PUSH_qimm   ; inline operand = 14
  $9CB1  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $9CB5  60                         PUSH_qimm   ; inline operand = 0
  $9CB6  3D                         PUSH_quick   ; inline operand = 13
  $9CB7  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CBB  B3                         PUSHL
  $9CBC  60                         PUSH_qimm   ; inline operand = 0
  $9CBD  3C                         PUSH_quick   ; inline operand = 12
  $9CBE  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CC2  B4                         POPR
  $9CC3  C8                         UCMPGT
  $9CC4  D8 CB 9C                   JUMPF_abs              $9CCB
  $9CC7  40                         LOADL_qimm   ; inline operand = 0
  $9CC8  D6 CC 9C                   JUMP_abs               $9CCC
 >$9CCB  41                         LOADL_qimm   ; inline operand = 1
 >$9CCC  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9CCF  40                         LOADL_qimm   ; inline operand = 0
  $9CD0  D6 08 9D                   JUMP_abs               $9D08
 >$9CD3  3B                         PUSH_quick   ; inline operand = 11
  $9CD4  60                         PUSH_qimm   ; inline operand = 0
  $9CD5  3D                         PUSH_quick   ; inline operand = 13
  $9CD6  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CDA  B3                         PUSHL
  $9CDB  60                         PUSH_qimm   ; inline operand = 0
  $9CDC  3C                         PUSH_quick   ; inline operand = 12
  $9CDD  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CE1  B3                         PUSHL
  $9CE2  E9 59 9C 06                CALL_abs_imm1          $9C59 (lerp_march_pos) {bytecode}, $06
  $9CE6  2A                         STORE_quick   ; inline operand = 10
  $9CE7  3B                         PUSH_quick   ; inline operand = 11
  $9CE8  61                         PUSH_qimm   ; inline operand = 1
  $9CE9  3D                         PUSH_quick   ; inline operand = 13
  $9CEA  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CEE  B3                         PUSHL
  $9CEF  61                         PUSH_qimm   ; inline operand = 1
  $9CF0  3C                         PUSH_quick   ; inline operand = 12
  $9CF1  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $9CF5  B3                         PUSHL
  $9CF6  E9 59 9C 06                CALL_abs_imm1          $9C59 (lerp_march_pos) {bytecode}, $06
  $9CFA  29                         STORE_quick   ; inline operand = 9
  $9CFB  61                         PUSH_qimm   ; inline operand = 1
  $9CFC  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9CFF  B3                         PUSHL
  $9D00  39                         PUSH_quick   ; inline operand = 9
  $9D01  3A                         PUSH_quick   ; inline operand = 10
  $9D02  E9 83 88 08                CALL_abs_imm1          $8883 (draw_march_sprite) {bytecode}, $08
  $9D06  0B                         LOADL_quick   ; inline operand = 11
  $9D07  D0                         INC
 >$9D08  2B                         STORE_quick   ; inline operand = 11
  $9D09  0B                         LOADL_quick   ; inline operand = 11
  $9D0A  A6 EF 7B                   LOADR_abs              $7BEF (march_step_count)
  $9D0D  C2                         SCMPLT
  $9D0E  D7 D3 9C                   JUMPT_abs              $9CD3
  $9D11  60                         PUSH_qimm   ; inline operand = 0
  $9D12  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9D15  B3                         PUSHL
  $9D16  39                         PUSH_quick   ; inline operand = 9
  $9D17  3A                         PUSH_quick   ; inline operand = 10
  $9D18  E9 83 88 08                CALL_abs_imm1          $8883 (draw_march_sprite) {bytecode}, $08
  $9D1C  8E A8 9F                   PUSH_imm2              $9FA8
  $9D1F  8D 10                      BYTE_PUSH_imm1         +16
  $9D21  8D 10                      BYTE_PUSH_imm1         +16
  $9D23  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $9D27  6E                         PUSH_qimm   ; inline operand = 14
  $9D28  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $9D2C  60                         PUSH_qimm   ; inline operand = 0
  $9D2D  E9 70 9C 02                CALL_abs_imm1          $9C70 (set_march_sound) {bytecode}, $02
  $9D31  CF                         RETURN

