VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 21
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 21: found 22 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-4, body @ $A008)
; ============================================================
  $A008  41                         LOADL_qimm   ; inline operand = 1
  $A009  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A00C  41                         LOADL_qimm   ; inline operand = 1
  $A00D  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A010  8E FF 00                   PUSH_imm2              $00FF
  $A013  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A016  72                         ADD_qimm   ; inline operand = 2
  $A017  B0                         DEREF
  $A018  B3                         PUSHL
  $A019  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A01D  B3                         PUSHL
  $A01E  8E FF 00                   PUSH_imm2              $00FF
  $A021  64                         PUSH_qimm   ; inline operand = 4
  $A022  63                         PUSH_qimm   ; inline operand = 3
  $A023  61                         PUSH_qimm   ; inline operand = 1
  $A024  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A027  8E 75 BB                   PUSH_imm2              $BB75
  $A02A  8E E0 00                   PUSH_imm2              $00E0
  $A02D  62                         PUSH_qimm   ; inline operand = 2
  $A02E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A032  B3                         PUSHL
  $A033  60                         PUSH_qimm   ; inline operand = 0
  $A034  8E B0 B3                   PUSH_imm2              $B3B0
  $A037  8E E0 00                   PUSH_imm2              $00E0
  $A03A  62                         PUSH_qimm   ; inline operand = 2
  $A03B  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $A03F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A042  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A045  D7 4C A0                   JUMPT_abs              $A04C
  $A048  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A04B  CF                         RETURN
 >$A04C  8E C0 AF                   PUSH_imm2              $AFC0
  $A04F  8E E0 00                   PUSH_imm2              $00E0
  $A052  62                         PUSH_qimm   ; inline operand = 2
  $A053  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A057  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $A05A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A05D  3C                         PUSH_quick   ; inline operand = 12
  $A05E  E9 D1 95 02                CALL_abs_imm1          $95D1 (calc_town_dev_cap) {native}, $02
  $A062  B3                         PUSHL
  $A063  60                         PUSH_qimm   ; inline operand = 0
  $A064  8E FC A7                   PUSH_imm2              $A7FC (msg_take_how_much_gold)
  $A067  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A06B  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A06E  A4 44 7D                   LOADL_abs              $7D44 (develop_town_amt)
  $A071  8B FF                      BYTE_LOADR_imm1        -1
  $A073  C0                         CMPEQ
  $A074  D8 7B A0                   JUMPF_abs              $A07B
  $A077  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A07A  CF                         RETURN
 >$A07B  3C                         PUSH_quick   ; inline operand = 12
  $A07C  E9 EB 95 02                CALL_abs_imm1          $95EB (calc_flood_dev_cap) {native}, $02
  $A080  2A                         STORE_quick   ; inline operand = 10
  $A081  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A084  3A                         PUSH_quick   ; inline operand = 10
  $A085  60                         PUSH_qimm   ; inline operand = 0
  $A086  8E 11 A8                   PUSH_imm2              $A811 (msg_take_how_much_rice)
  $A089  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A08D  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A090  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $A093  8B FF                      BYTE_LOADR_imm1        -1
  $A095  C0                         CMPEQ
  $A096  D8 9D A0                   JUMPF_abs              $A09D
  $A099  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A09C  CF                         RETURN
 >$A09D  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A0A0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A0A3  B3                         PUSHL
  $A0A4  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A0A7  72                         ADD_qimm   ; inline operand = 2
  $A0A8  B0                         DEREF
  $A0A9  B3                         PUSHL
  $A0AA  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A0AE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A0B1  B4                         POPR
  $A0B2  C0                         CMPEQ
  $A0B3  D8 C7 A0                   JUMPF_abs              $A0C7
  $A0B6  8E 26 A8                   PUSH_imm2              $A826 (msg_abandon_this_province)
  $A0B9  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A0BD  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A0C0  D7 C7 A0                   JUMPT_abs              $A0C7
  $A0C3  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A0C6  CF                         RETURN
 >$A0C7  89 30                      BYTE_LOADL_imm1        +48
  $A0C9  A8 EF 7B                   STORE_abs              $7BEF (march_step_count)
  $A0CC  40                         LOADL_qimm   ; inline operand = 0
  $A0CD  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $A0D0  3C                         PUSH_quick   ; inline operand = 12
  $A0D1  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A0D4  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
  $A0D8  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A0DB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A0DE  B3                         PUSHL
  $A0DF  3C                         PUSH_quick   ; inline operand = 12
  $A0E0  8E D2 B5                   PUSH_imm2              $B5D2
  $A0E3  8E E2 00                   PUSH_imm2              $00E2
  $A0E6  62                         PUSH_qimm   ; inline operand = 2
  $A0E7  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A0EB  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A0EE  CF                         RETURN

; ============================================================
; sub $A0EF   (frame_off=-6, body @ $A0F4)
; ============================================================
  $A0F4  60                         PUSH_qimm   ; inline operand = 0
  $A0F5  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A0F9  D8 FD A0                   JUMPF_abs              $A0FD
  $A0FC  CF                         RETURN
 >$A0FD  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A100  29                         STORE_quick   ; inline operand = 9
  $A101  40                         LOADL_qimm   ; inline operand = 0
  $A102  2A                         STORE_quick   ; inline operand = 10
  $A103  D6 4E A1                   JUMP_abs               $A14E
 >$A106  0A                         LOADL_quick   ; inline operand = 10
  $A107  B3                         PUSHL
  $A108  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A10B  E9 6E 8E 04                CALL_abs_imm1          $8E6E (is_province_adjacent) {native}, $04
  $A10F  D8 39 A1                   JUMPF_abs              $A139
  $A112  39                         PUSH_quick   ; inline operand = 9
  $A113  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A117  D7 39 A1                   JUMPT_abs              $A139
  $A11A  39                         PUSH_quick   ; inline operand = 9
  $A11B  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A11F  D7 2D A1                   JUMPT_abs              $A12D
  $A122  39                         PUSH_quick   ; inline operand = 9
  $A123  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A126  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A12A  D8 39 A1                   JUMPF_abs              $A139
 >$A12D  8D 40                      BYTE_PUSH_imm1         +64
  $A12F  09                         LOADL_quick   ; inline operand = 9
  $A130  8F 11                      BYTE_ADD_imm1          +17
  $A132  B4                         POPR
  $A133  B3                         PUSHL
  $A134  D3                         BYTE_DEREF
  $A135  DB                         OR
  $A136  D6 43 A1                   JUMP_abs               $A143
 >$A139  8E BF 00                   PUSH_imm2              $00BF
  $A13C  09                         LOADL_quick   ; inline operand = 9
  $A13D  8F 11                      BYTE_ADD_imm1          +17
  $A13F  B4                         POPR
  $A140  B3                         PUSHL
  $A141  D3                         BYTE_DEREF
  $A142  DA                         AND
 >$A143  D4                         BYTE_POPSTORE
  $A144  0A                         LOADL_quick   ; inline operand = 10
  $A145  D0                         INC
  $A146  2A                         STORE_quick   ; inline operand = 10
  $A147  D1                         DEC
  $A148  09                         LOADL_quick   ; inline operand = 9
  $A149  8F 19                      BYTE_ADD_imm1          +25
  $A14B  29                         STORE_quick   ; inline operand = 9
  $A14C  8F E7                      BYTE_ADD_imm1          -25
 >$A14E  0A                         LOADL_quick   ; inline operand = 10
  $A14F  8B 29                      BYTE_LOADR_imm1        +41
  $A151  C6                         UCMPLT
  $A152  D7 06 A1                   JUMPT_abs              $A106
  $A155  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A158  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A15B  8E 3D A8                   PUSH_imm2              $A83D (msg_move_where)
  $A15E  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A162  61                         PUSH_qimm   ; inline operand = 1
  $A163  8E A5 B8                   PUSH_imm2              $B8A5
  $A166  8E E0 00                   PUSH_imm2              $00E0
  $A169  62                         PUSH_qimm   ; inline operand = 2
  $A16A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A16E  2B                         STORE_quick   ; inline operand = 11
  $A16F  0B                         LOADL_quick   ; inline operand = 11
  $A170  8B FF                      BYTE_LOADR_imm1        -1
  $A172  C0                         CMPEQ
  $A173  D8 7F A1                   JUMPF_abs              $A17F
  $A176  60                         PUSH_qimm   ; inline operand = 0
  $A177  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A17A  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A17E  CF                         RETURN
 >$A17F  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A182  0B                         LOADL_quick   ; inline operand = 11
  $A183  D1                         DEC
  $A184  2B                         STORE_quick   ; inline operand = 11
  $A185  0B                         LOADL_quick   ; inline operand = 11
  $A186  B3                         PUSHL
  $A187  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A18B  29                         STORE_quick   ; inline operand = 9
  $A18C  09                         LOADL_quick   ; inline operand = 9
  $A18D  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A190  0B                         LOADL_quick   ; inline operand = 11
  $A191  B3                         PUSHL
  $A192  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A196  B3                         PUSHL
  $A197  E9 03 A0 02                CALL_abs_imm1          $A003 (execute_develop_command) {bytecode}, $02
  $A19B  40                         LOADL_qimm   ; inline operand = 0
  $A19C  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A19F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1A2  E9 54 D5 02                CALL_abs_imm1          $D554 (is_field16_bit7) {bytecode}, $02
  $A1A6  D8 AF A1                   JUMPF_abs              $A1AF
  $A1A9  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A1AC  D6 B7 A1                   JUMP_abs               $A1B7
 >$A1AF  61                         PUSH_qimm   ; inline operand = 1
  $A1B0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1B3  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
 >$A1B7  CF                         RETURN

; ============================================================
; sub $A1B8   (frame_off=+0, body @ $A1BD)
; ============================================================
  $A1BD  3C                         PUSH_quick   ; inline operand = 12
  $A1BE  8E E6 BA                   PUSH_imm2              $BAE6
  $A1C1  8E E3 00                   PUSH_imm2              $00E3
  $A1C4  62                         PUSH_qimm   ; inline operand = 2
  $A1C5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A1C9  D7 CE A1                   JUMPT_abs              $A1CE
  $A1CC  41                         LOADL_qimm   ; inline operand = 1
  $A1CD  CF                         RETURN
 >$A1CE  A4 44 7D                   LOADL_abs              $7D44 (develop_town_amt)
  $A1D1  50                         LOADR_qimm   ; inline operand = 0
  $A1D2  C8                         UCMPGT
  $A1D3  D7 DE A1                   JUMPT_abs              $A1DE
  $A1D6  A4 46 7D                   LOADL_abs              $7D46 (develop_flood_amt)
  $A1D9  50                         LOADR_qimm   ; inline operand = 0
  $A1DA  C8                         UCMPGT
  $A1DB  D8 24 A2                   JUMPF_abs              $A224
 >$A1DE  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A1E1  8E 49 A8                   PUSH_imm2              $A849 (msg_send_goods)
  $A1E4  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A1E8  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A1EB  D8 24 A2                   JUMPF_abs              $A224
  $A1EE  3D                         PUSH_quick   ; inline operand = 13
  $A1EF  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A1F3  4C                         LOADL_qimm   ; inline operand = 12
  $A1F4  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A1F7  0D                         LOADL_quick   ; inline operand = 13
  $A1F8  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A1FB  0C                         LOADL_quick   ; inline operand = 12
  $A1FC  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A1FF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A202  E9 05 96 02                CALL_abs_imm1          $9605 (deduct_develop_spend) {native}, $02
  $A206  8E 31 B2                   PUSH_imm2              $B231
  $A209  8E E3 00                   PUSH_imm2              $00E3
  $A20C  62                         PUSH_qimm   ; inline operand = 2
  $A20D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A211  8E E8 B9                   PUSH_imm2              $B9E8
  $A214  8E E3 00                   PUSH_imm2              $00E3
  $A217  62                         PUSH_qimm   ; inline operand = 2
  $A218  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A21C  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A21F  D8 24 A2                   JUMPF_abs              $A224
  $A222  40                         LOADL_qimm   ; inline operand = 0
  $A223  CF                         RETURN
 >$A224  41                         LOADL_qimm   ; inline operand = 1
  $A225  CF                         RETURN

; ============================================================
; sub $A226   (frame_off=-9, body @ $A22B)
; ============================================================
  $A22B  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A22E  29                         STORE_quick   ; inline operand = 9
  $A22F  40                         LOADL_qimm   ; inline operand = 0
  $A230  2A                         STORE_quick   ; inline operand = 10
  $A231  D6 70 A2                   JUMP_abs               $A270
 >$A234  39                         PUSH_quick   ; inline operand = 9
  $A235  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A239  D7 4F A2                   JUMPT_abs              $A24F
  $A23C  09                         LOADL_quick   ; inline operand = 9
  $A23D  A6 2F 78                   LOADR_abs              $782F (active_record)
  $A240  C0                         CMPEQ
  $A241  D7 4F A2                   JUMPT_abs              $A24F
  $A244  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A247  39                         PUSH_quick   ; inline operand = 9
  $A248  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A24C  D7 5C A2                   JUMPT_abs              $A25C
 >$A24F  8E BF 00                   PUSH_imm2              $00BF
  $A252  09                         LOADL_quick   ; inline operand = 9
  $A253  8F 11                      BYTE_ADD_imm1          +17
  $A255  B4                         POPR
  $A256  B3                         PUSHL
  $A257  D3                         BYTE_DEREF
  $A258  DA                         AND
  $A259  D6 65 A2                   JUMP_abs               $A265
 >$A25C  8D 40                      BYTE_PUSH_imm1         +64
  $A25E  09                         LOADL_quick   ; inline operand = 9
  $A25F  8F 11                      BYTE_ADD_imm1          +17
  $A261  B4                         POPR
  $A262  B3                         PUSHL
  $A263  D3                         BYTE_DEREF
  $A264  DB                         OR
 >$A265  D4                         BYTE_POPSTORE
  $A266  0A                         LOADL_quick   ; inline operand = 10
  $A267  D0                         INC
  $A268  2A                         STORE_quick   ; inline operand = 10
  $A269  D1                         DEC
  $A26A  09                         LOADL_quick   ; inline operand = 9
  $A26B  8F 19                      BYTE_ADD_imm1          +25
  $A26D  29                         STORE_quick   ; inline operand = 9
  $A26E  8F E7                      BYTE_ADD_imm1          -25
 >$A270  0A                         LOADL_quick   ; inline operand = 10
  $A271  8B 29                      BYTE_LOADR_imm1        +41
  $A273  C6                         UCMPLT
  $A274  D7 34 A2                   JUMPT_abs              $A234
  $A277  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A27A  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A27D  8E 54 A8                   PUSH_imm2              $A854 (msg_send_where)
  $A280  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A284  61                         PUSH_qimm   ; inline operand = 1
  $A285  8E A5 B8                   PUSH_imm2              $B8A5
  $A288  8E E0 00                   PUSH_imm2              $00E0
  $A28B  62                         PUSH_qimm   ; inline operand = 2
  $A28C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A290  2B                         STORE_quick   ; inline operand = 11
  $A291  0B                         LOADL_quick   ; inline operand = 11
  $A292  8B FF                      BYTE_LOADR_imm1        -1
  $A294  C0                         CMPEQ
  $A295  D8 9A A2                   JUMPF_abs              $A29A
  $A298  41                         LOADL_qimm   ; inline operand = 1
  $A299  CF                         RETURN
 >$A29A  41                         LOADL_qimm   ; inline operand = 1
  $A29B  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A29E  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A2A1  0B                         LOADL_quick   ; inline operand = 11
  $A2A2  D1                         DEC
  $A2A3  B3                         PUSHL
  $A2A4  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A2A8  29                         STORE_quick   ; inline operand = 9
  $A2A9  41                         LOADL_qimm   ; inline operand = 1
  $A2AA  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A2AD  60                         PUSH_qimm   ; inline operand = 0
  $A2AE  60                         PUSH_qimm   ; inline operand = 0
  $A2AF  63                         PUSH_qimm   ; inline operand = 3
  $A2B0  61                         PUSH_qimm   ; inline operand = 1
  $A2B1  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A2B4  8E 75 BB                   PUSH_imm2              $BB75
  $A2B7  8E E0 00                   PUSH_imm2              $00E0
  $A2BA  62                         PUSH_qimm   ; inline operand = 2
  $A2BB  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A2BF  B3                         PUSHL
  $A2C0  62                         PUSH_qimm   ; inline operand = 2
  $A2C1  8E 56 B3                   PUSH_imm2              $B356
  $A2C4  8E E0 00                   PUSH_imm2              $00E0
  $A2C7  62                         PUSH_qimm   ; inline operand = 2
  $A2C8  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A2CC  28                         STORE_quick   ; inline operand = 8
  $A2CD  38                         PUSH_quick   ; inline operand = 8
  $A2CE  E9 3C 97 02                CALL_abs_imm1          $973C (toggle_fullscreen) {native}, $02
  $A2D2  D8 D7 A2                   JUMPF_abs              $A2D7
  $A2D5  41                         LOADL_qimm   ; inline operand = 1
  $A2D6  CF                         RETURN
 >$A2D7  09                         LOADL_quick   ; inline operand = 9
  $A2D8  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A2DB  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $A2DE  38                         PUSH_quick   ; inline operand = 8
  $A2DF  39                         PUSH_quick   ; inline operand = 9
  $A2E0  E9 B8 A1 04                CALL_abs_imm1          $A1B8 (execute_develop_dispatch) {bytecode}, $04
  $A2E4  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A2E7  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A2EA  40                         LOADL_qimm   ; inline operand = 0
  $A2EB  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A2EE  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A2F1  CF                         RETURN

; ============================================================
; sub $A2F2   (frame_off=-1, body @ $A2F7)
; ============================================================
  $A2F7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A2FA  78                         ADD_qimm   ; inline operand = 8
  $A2FB  B0                         DEREF
  $A2FC  D7 07 A3                   JUMPT_abs              $A307
  $A2FF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A302  7A                         ADD_qimm   ; inline operand = 10
  $A303  B0                         DEREF
  $A304  D8 10 A3                   JUMPF_abs              $A310
 >$A307  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A30A  72                         ADD_qimm   ; inline operand = 2
  $A30B  B0                         DEREF
  $A30C  B0                         DEREF
  $A30D  D7 16 A3                   JUMPT_abs              $A316
 >$A310  68                         PUSH_qimm   ; inline operand = 8
  $A311  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A315  CF                         RETURN
 >$A316  60                         PUSH_qimm   ; inline operand = 0
  $A317  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A31B  D8 1F A3                   JUMPF_abs              $A31F
  $A31E  CF                         RETURN
 >$A31F  AC 26 A2                   CALL_abs               $A226 (cmd_dispatch_officer) {bytecode}
  $A322  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A325  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A328  D8 36 A3                   JUMPF_abs              $A336
  $A32B  61                         PUSH_qimm   ; inline operand = 1
  $A32C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A32F  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A333  D6 39 A3                   JUMP_abs               $A339
 >$A336  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
 >$A339  CF                         RETURN

; ============================================================
; sub $A33A   (frame_off=+0, body @ $A33F)
; ============================================================
  $A33F  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A342  D8 46 A3                   JUMPF_abs              $A346
  $A345  CF                         RETURN
 >$A346  4F                         LOADL_qimm   ; inline operand = 15
  $A347  CD                         SWAP
  $A348  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A34B  DB                         OR
  $A34C  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A34F  61                         PUSH_qimm   ; inline operand = 1
  $A350  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A353  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A357  CF                         RETURN

; ============================================================
; sub $A358   (frame_off=-6, body @ $A35D)
; ============================================================
  $A35D  40                         LOADL_qimm   ; inline operand = 0
  $A35E  29                         STORE_quick   ; inline operand = 9
  $A35F  3C                         PUSH_quick   ; inline operand = 12
  $A360  8E 09 A9                   PUSH_imm2              $A909
  $A363  8E E0 00                   PUSH_imm2              $00E0
  $A366  62                         PUSH_qimm   ; inline operand = 2
  $A367  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A36B  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A36E  D6 97 A3                   JUMP_abs               $A397
 >$A371  3B                         PUSH_quick   ; inline operand = 11
  $A372  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A376  D7 95 A3                   JUMPT_abs              $A395
  $A379  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A37C  3B                         PUSH_quick   ; inline operand = 11
  $A37D  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A381  D8 95 A3                   JUMPF_abs              $A395
  $A384  3B                         PUSH_quick   ; inline operand = 11
  $A385  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A389  D7 95 A3                   JUMPT_abs              $A395
  $A38C  3B                         PUSH_quick   ; inline operand = 11
  $A38D  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A391  CD                         SWAP
  $A392  09                         LOADL_quick   ; inline operand = 9
  $A393  BB                         ADD
  $A394  29                         STORE_quick   ; inline operand = 9
 >$A395  0A                         LOADL_quick   ; inline operand = 10
  $A396  72                         ADD_qimm   ; inline operand = 2
 >$A397  2A                         STORE_quick   ; inline operand = 10
  $A398  0A                         LOADL_quick   ; inline operand = 10
  $A399  B0                         DEREF
  $A39A  2B                         STORE_quick   ; inline operand = 11
  $A39B  D7 71 A3                   JUMPT_abs              $A371
  $A39E  09                         LOADL_quick   ; inline operand = 9
  $A39F  56                         LOADR_qimm   ; inline operand = 6
  $A3A0  B8                         UDIV
  $A3A1  B3                         PUSHL
  $A3A2  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $A3A5  B3                         PUSHL
  $A3A6  44                         LOADL_qimm   ; inline operand = 4
  $A3A7  B4                         POPR
  $A3A8  BC                         SUB
  $A3A9  8C F4 01                   LOADR_imm2             $01F4
  $A3AC  B5                         MULT
  $A3AD  B3                         PUSHL
  $A3AE  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A3B2  CF                         RETURN

; ============================================================
; sub $A3B3   (frame_off=-10, body @ $A3B8)
; ============================================================
  $A3B8  0C                         LOADL_quick   ; inline operand = 12
  $A3B9  B0                         DEREF
  $A3BA  2A                         STORE_quick   ; inline operand = 10
  $A3BB  61                         PUSH_qimm   ; inline operand = 1
  $A3BC  3A                         PUSH_quick   ; inline operand = 10
  $A3BD  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $A3C1  29                         STORE_quick   ; inline operand = 9
  $A3C2  40                         LOADL_qimm   ; inline operand = 0
  $A3C3  D6 DA A3                   JUMP_abs               $A3DA
 >$A3C6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3C9  D2                         LSHIFT1
  $A3CA  8C 60 A8                   LOADR_imm2             $A860
  $A3CD  BB                         ADD
  $A3CE  B0                         DEREF
  $A3CF  19                         LOADR_quick   ; inline operand = 9
  $A3D0  C0                         CMPEQ
  $A3D1  D8 D6 A3                   JUMPF_abs              $A3D6
  $A3D4  40                         LOADL_qimm   ; inline operand = 0
  $A3D5  CF                         RETURN
 >$A3D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3D9  D0                         INC
 >$A3DA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A3DD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3E0  57                         LOADR_qimm   ; inline operand = 7
  $A3E1  C6                         UCMPLT
  $A3E2  D7 C6 A3                   JUMPT_abs              $A3C6
  $A3E5  AC 88 8F                   CALL_abs               $8F88 (check_all_one_ruler) {native}
  $A3E8  D7 ED A3                   JUMPT_abs              $A3ED
  $A3EB  40                         LOADL_qimm   ; inline operand = 0
  $A3EC  CF                         RETURN
 >$A3ED  0C                         LOADL_quick   ; inline operand = 12
  $A3EE  72                         ADD_qimm   ; inline operand = 2
  $A3EF  B0                         DEREF
  $A3F0  27                         STORE_quick   ; inline operand = 7
  $A3F1  B0                         DEREF
  $A3F2  D8 F7 A3                   JUMPF_abs              $A3F7
  $A3F5  40                         LOADL_qimm   ; inline operand = 0
  $A3F6  CF                         RETURN
 >$A3F7  0C                         LOADL_quick   ; inline operand = 12
  $A3F8  72                         ADD_qimm   ; inline operand = 2
  $A3F9  B0                         DEREF
  $A3FA  B3                         PUSHL
  $A3FB  8E 09 A9                   PUSH_imm2              $A909
  $A3FE  8E E0 00                   PUSH_imm2              $00E0
  $A401  62                         PUSH_qimm   ; inline operand = 2
  $A402  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A406  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A409  D6 1A A4                   JUMP_abs               $A41A
 >$A40C  08                         LOADL_quick   ; inline operand = 8
  $A40D  B0                         DEREF
  $A40E  B3                         PUSHL
  $A40F  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A413  D8 18 A4                   JUMPF_abs              $A418
  $A416  40                         LOADL_qimm   ; inline operand = 0
  $A417  CF                         RETURN
 >$A418  08                         LOADL_quick   ; inline operand = 8
  $A419  72                         ADD_qimm   ; inline operand = 2
 >$A41A  28                         STORE_quick   ; inline operand = 8
  $A41B  08                         LOADL_quick   ; inline operand = 8
  $A41C  B0                         DEREF
  $A41D  D7 0C A4                   JUMPT_abs              $A40C
  $A420  37                         PUSH_quick   ; inline operand = 7
  $A421  E9 58 A3 02                CALL_abs_imm1          $A358 (ai_calc_aid_amount) {bytecode}, $02
  $A425  B3                         PUSHL
  $A426  37                         PUSH_quick   ; inline operand = 7
  $A427  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $A42B  B4                         POPR
  $A42C  C8                         UCMPGT
  $A42D  D8 32 A4                   JUMPF_abs              $A432
  $A430  40                         LOADL_qimm   ; inline operand = 0
  $A431  CF                         RETURN
 >$A432  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A435  76                         ADD_qimm   ; inline operand = 6
  $A436  D3                         BYTE_DEREF
  $A437  53                         LOADR_qimm   ; inline operand = 3
  $A438  B8                         UDIV
  $A439  B3                         PUSHL
  $A43A  62                         PUSH_qimm   ; inline operand = 2
  $A43B  3A                         PUSH_quick   ; inline operand = 10
  $A43C  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $A440  B3                         PUSHL
  $A441  89 64                      BYTE_LOADL_imm1        +100
  $A443  B4                         POPR
  $A444  BC                         SUB
  $A445  B4                         POPR
  $A446  BB                         ADD
  $A447  CF                         RETURN

; ============================================================
; sub $A448   (frame_off=+0, body @ $A44D)
; ============================================================
  $A44D  41                         LOADL_qimm   ; inline operand = 1
  $A44E  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A451  41                         LOADL_qimm   ; inline operand = 1
  $A452  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A455  6A                         PUSH_qimm   ; inline operand = 10
  $A456  60                         PUSH_qimm   ; inline operand = 0
  $A457  63                         PUSH_qimm   ; inline operand = 3
  $A458  61                         PUSH_qimm   ; inline operand = 1
  $A459  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A45C  8E 75 BB                   PUSH_imm2              $BB75
  $A45F  8E E0 00                   PUSH_imm2              $00E0
  $A462  62                         PUSH_qimm   ; inline operand = 2
  $A463  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A467  B3                         PUSHL
  $A468  63                         PUSH_qimm   ; inline operand = 3
  $A469  8E 56 B3                   PUSH_imm2              $B356
  $A46C  8E E0 00                   PUSH_imm2              $00E0
  $A46F  62                         PUSH_qimm   ; inline operand = 2
  $A470  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A474  CF                         RETURN

; ============================================================
; sub $A475   (frame_off=-3, body @ $A47A)
; ============================================================
  $A47A  AC 48 A4                   CALL_abs               $A448 (select_envoy_officer) {bytecode}
  $A47D  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A480  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A483  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A486  D7 8A A4                   JUMPT_abs              $A48A
  $A489  CF                         RETURN
 >$A48A  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A48D  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A491  3C                         PUSH_quick   ; inline operand = 12
  $A492  E9 B3 A3 02                CALL_abs_imm1          $A3B3 (ai_score_audience) {bytecode}, $02
  $A496  B3                         PUSHL
  $A497  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A49B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A49E  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A4A1  60                         PUSH_qimm   ; inline operand = 0
  $A4A2  62                         PUSH_qimm   ; inline operand = 2
  $A4A3  6F                         PUSH_qimm   ; inline operand = 15
  $A4A4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4A7  B3                         PUSHL
  $A4A8  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A4AC  D7 B0 A4                   JUMPT_abs              $A4B0
  $A4AF  CF                         RETURN
 >$A4B0  60                         PUSH_qimm   ; inline operand = 0
  $A4B1  0C                         LOADL_quick   ; inline operand = 12
  $A4B2  B0                         DEREF
  $A4B3  B3                         PUSHL
  $A4B4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A4B8  85 FD                      STORE_near             $FD
  $A4BA  44                         LOADL_qimm   ; inline operand = 4
  $A4BB  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A4BE  0C                         LOADL_quick   ; inline operand = 12
  $A4BF  A8 40 7D                   STORE_abs              $7D40 (diplo_target_ruler)
  $A4C2  0C                         LOADL_quick   ; inline operand = 12
  $A4C3  72                         ADD_qimm   ; inline operand = 2
  $A4C4  B0                         DEREF
  $A4C5  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A4C8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4CB  D8 D2 A4                   JUMPF_abs              $A4D2
  $A4CE  40                         LOADL_qimm   ; inline operand = 0
  $A4CF  D6 D3 A4                   JUMP_abs               $A4D3
 >$A4D2  41                         LOADL_qimm   ; inline operand = 1
 >$A4D3  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A4D6  8E 31 B2                   PUSH_imm2              $B231
  $A4D9  8E E3 00                   PUSH_imm2              $00E3
  $A4DC  62                         PUSH_qimm   ; inline operand = 2
  $A4DD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A4E1  8E 60 B3                   PUSH_imm2              $B360
  $A4E4  8E E3 00                   PUSH_imm2              $00E3
  $A4E7  62                         PUSH_qimm   ; inline operand = 2
  $A4E8  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A4EC  D8 F0 A4                   JUMPF_abs              $A4F0
  $A4EF  CF                         RETURN
 >$A4F0  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A4F3  D9 02 00 00 00 00 A5 01 00 24 A5 4A ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A500 1=>$A524 default=>$A54A
 >$A500  8E 6E A8                   PUSH_imm2              $A86E
  $A503  8E 7A 7D                   PUSH_imm2              $7D7A
  $A506  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A50A  87 FD                      PUSH_near              $FD
  $A50C  8E 7A 7D                   PUSH_imm2              $7D7A
  $A50F  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A513  8E 7B A8                   PUSH_imm2              $A87B
  $A516  8E 7A 7D                   PUSH_imm2              $7D7A
  $A519  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A51D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A520  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A523  CF                         RETURN
 >$A524  8E 90 A8                   PUSH_imm2              $A890
  $A527  8E 7A 7D                   PUSH_imm2              $7D7A
  $A52A  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A52E  87 FD                      PUSH_near              $FD
  $A530  8E 7A 7D                   PUSH_imm2              $7D7A
  $A533  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A537  8E 92 A8                   PUSH_imm2              $A892
  $A53A  8E 7A 7D                   PUSH_imm2              $7D7A
  $A53D  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A541  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A544  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A547  D6 23 A5                   JUMP_abs               $A523
 >$A54A  8E 4F B3                   PUSH_imm2              $B34F
  $A54D  8E E3 00                   PUSH_imm2              $00E3
  $A550  62                         PUSH_qimm   ; inline operand = 2
  $A551  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A555  D6 23 A5                   JUMP_abs               $A523

; ============================================================
; sub $A558   (frame_off=-2, body @ $A55D)
; ============================================================
  $A55D  60                         PUSH_qimm   ; inline operand = 0
  $A55E  63                         PUSH_qimm   ; inline operand = 3
  $A55F  60                         PUSH_qimm   ; inline operand = 0
  $A560  8E 5C B3                   PUSH_imm2              $B35C
  $A563  8E E2 00                   PUSH_imm2              $00E2
  $A566  62                         PUSH_qimm   ; inline operand = 2
  $A567  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A56B  2B                         STORE_quick   ; inline operand = 11
  $A56C  0B                         LOADL_quick   ; inline operand = 11
  $A56D  D7 79 A5                   JUMPT_abs              $A579
  $A570  61                         PUSH_qimm   ; inline operand = 1
  $A571  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A574  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A578  CF                         RETURN
 >$A579  3B                         PUSH_quick   ; inline operand = 11
  $A57A  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A57E  D8 90 A5                   JUMPF_abs              $A590
  $A581  61                         PUSH_qimm   ; inline operand = 1
  $A582  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A585  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A589  8D 12                      BYTE_PUSH_imm1         +18
  $A58B  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A58F  CF                         RETURN
 >$A590  61                         PUSH_qimm   ; inline operand = 1
  $A591  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A595  D8 99 A5                   JUMPF_abs              $A599
  $A598  CF                         RETURN
 >$A599  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A59C  3B                         PUSH_quick   ; inline operand = 11
  $A59D  E9 75 A4 02                CALL_abs_imm1          $A475 (execute_audience) {bytecode}, $02
  $A5A1  AC 3A A3                   CALL_abs               $A33A (finish_command) {bytecode}
  $A5A4  CF                         RETURN

; ============================================================
; sub $A5A5   (frame_off=-3, body @ $A5AA)
; ============================================================
  $A5AA  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A5AD  8C F0 00                   LOADR_imm2             $00F0
  $A5B0  DA                         AND
  $A5B1  54                         LOADR_qimm   ; inline operand = 4
  $A5B2  BE                         URSHIFT
  $A5B3  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A5B6  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A5B9  5F                         LOADR_qimm   ; inline operand = 15
  $A5BA  DA                         AND
  $A5BB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A5BE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A5C1  D9 03 00 05 00 D2 A5 07 00 D7 A5 09 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 5=>$A5D2 7=>$A5D7 9=>$A5E3 default=>$A5D6
 >$A5D2  A4 B5 A8                   LOADL_abs              $A8B5
 >$A5D5  DD                         CALLPTR
 >$A5D6  CF                         RETURN
 >$A5D7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5DA  D2                         LSHIFT1
  $A5DB  8C B1 A8                   LOADR_imm2             $A8B1
  $A5DE  BB                         ADD
  $A5DF  B0                         DEREF
  $A5E0  D6 D5 A5                   JUMP_abs               $A5D5
 >$A5E3  AC C3 A7                   CALL_abs               $A7C3 (options_menu) {bytecode}
  $A5E6  CF                         RETURN

; ============================================================
; sub $A5E7   (frame_off=+0, body @ $A5EC)
; ============================================================
  $A5EC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A5EF  8E D6 A8                   PUSH_imm2              $A8D6 (msg_save_game)
  $A5F2  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A5F6  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A5F9  D8 1C A6                   JUMPF_abs              $A61C
  $A5FC  89 20                      BYTE_LOADL_imm1        +32
  $A5FE  CD                         SWAP
  $A5FF  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A602  DB                         OR
  $A603  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $A606  8E 7A B1                   PUSH_imm2              $B17A
  $A609  8E F0 00                   PUSH_imm2              $00F0
  $A60C  62                         PUSH_qimm   ; inline operand = 2
  $A60D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A611  8A DF 00                   LOADL_imm2             $00DF
  $A614  CD                         SWAP
  $A615  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A618  DA                         AND
  $A619  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
 >$A61C  AC 20 A6                   CALL_abs               $A620 (opt_quit_game) {bytecode}
  $A61F  CF                         RETURN

; ============================================================
; sub $A620   (frame_off=+0, body @ $A625)
; ============================================================
  $A625  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A628  8E E4 A8                   PUSH_imm2              $A8E4 (msg_quit_game)
  $A62B  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A62F  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A632  D7 37 A6                   JUMPT_abs              $A637
  $A635  40                         LOADL_qimm   ; inline operand = 0
  $A636  CF                         RETURN
 >$A637  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A63A  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A63D  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A640  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A643  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A647  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $A64A  BB                         ADD
  $A64B  B3                         PUSHL
  $A64C  40                         LOADL_qimm   ; inline operand = 0
  $A64D  D4                         BYTE_POPSTORE
  $A64E  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $A651  D8 A1 A6                   JUMPF_abs              $A6A1
  $A654  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A657  8E EE A8                   PUSH_imm2              $A8EE
  $A65A  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A65E  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A661  D7 A1 A6                   JUMPT_abs              $A6A1
  $A664  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $A667  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A66A  8E E0 A8                   PUSH_imm2              $A8E0
  $A66D  64                         PUSH_qimm   ; inline operand = 4
  $A66E  6C                         PUSH_qimm   ; inline operand = 12
  $A66F  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $A673  8E F3 00                   PUSH_imm2              $00F3
  $A676  8E 40 BD                   PUSH_imm2              $BD40
  $A679  8E 04 BD                   PUSH_imm2              $BD04
  $A67C  66                         PUSH_qimm   ; inline operand = 6
  $A67D  6A                         PUSH_qimm   ; inline operand = 10
  $A67E  6B                         PUSH_qimm   ; inline operand = 11
  $A67F  6B                         PUSH_qimm   ; inline operand = 11
  $A680  68                         PUSH_qimm   ; inline operand = 8
  $A681  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A685  8E F5 00                   PUSH_imm2              $00F5
  $A688  8E C8 A8                   PUSH_imm2              $A8C8
  $A68B  8E BA A8                   PUSH_imm2              $A8BA
  $A68E  61                         PUSH_qimm   ; inline operand = 1
  $A68F  6E                         PUSH_qimm   ; inline operand = 14
  $A690  8D 13                      BYTE_PUSH_imm1         +19
  $A692  69                         PUSH_qimm   ; inline operand = 9
  $A693  68                         PUSH_qimm   ; inline operand = 8
  $A694  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A698  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $A69B  AC 3C D6                   CALL_abs               $D63C (prg_ram_write_protect) {native}
 >$A69E  D6 9E A6                   JUMP_abs               $A69E
 >$A6A1  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A6A4  60                         PUSH_qimm   ; inline operand = 0
  $A6A5  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $A6A8  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A6AC  B3                         PUSHL
  $A6AD  8E 00 A9                   PUSH_imm2              $A900 (msg_from_now_on_the_computer)
  $A6B0  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A6B4  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A6B7  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $A6BB  41                         LOADL_qimm   ; inline operand = 1
  $A6BC  CF                         RETURN

; ============================================================
; sub $A6BD   (frame_off=-7, body @ $A6C2)
; ============================================================
  $A6C2  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A6C5  8E 29 A9                   PUSH_imm2              $A929 (msg_hex_war)
  $A6C8  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A6CC  8D 18                      BYTE_PUSH_imm1         +24
  $A6CE  68                         PUSH_qimm   ; inline operand = 8
  $A6CF  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A6D3  8E 31 A9                   PUSH_imm2              $A931 (msg_1_on_2_off)
  $A6D6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A6DA  61                         PUSH_qimm   ; inline operand = 1
  $A6DB  61                         PUSH_qimm   ; inline operand = 1
  $A6DC  60                         PUSH_qimm   ; inline operand = 0
  $A6DD  65                         PUSH_qimm   ; inline operand = 5
  $A6DE  8D 18                      BYTE_PUSH_imm1         +24
  $A6E0  67                         PUSH_qimm   ; inline operand = 7
  $A6E1  62                         PUSH_qimm   ; inline operand = 2
  $A6E2  8E 3C A9                   PUSH_imm2              $A93C
  $A6E5  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A6E9  2B                         STORE_quick   ; inline operand = 11
  $A6EA  0B                         LOADL_quick   ; inline operand = 11
  $A6EB  D9 02 00 01 00 F8 A6 02 00 03 A7 01 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$A6F8 2=>$A703 default=>$A701
 >$A6F8  48                         LOADL_qimm   ; inline operand = 8
  $A6F9  CD                         SWAP
  $A6FA  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A6FD  DB                         OR
 >$A6FE  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
 >$A701  40                         LOADL_qimm   ; inline operand = 0
  $A702  CF                         RETURN
 >$A703  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A706  85 F9                      STORE_near             $F9
  $A708  40                         LOADL_qimm   ; inline operand = 0
  $A709  2A                         STORE_quick   ; inline operand = 10
  $A70A  41                         LOADL_qimm   ; inline operand = 1
  $A70B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A70E  D6 35 A7                   JUMP_abs               $A735
 >$A711  87 F9                      PUSH_near              $F9
  $A713  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A717  D8 29 A7                   JUMPF_abs              $A729
  $A71A  40                         LOADL_qimm   ; inline operand = 0
  $A71B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A71E  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A721  8E 3D A9                   PUSH_imm2              $A93D
  $A724  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A728  CF                         RETURN
 >$A729  0A                         LOADL_quick   ; inline operand = 10
  $A72A  D0                         INC
  $A72B  2A                         STORE_quick   ; inline operand = 10
  $A72C  D1                         DEC
  $A72D  81 F9                      LOADL_near             $F9
  $A72F  8F 19                      BYTE_ADD_imm1          +25
  $A731  85 F9                      STORE_near             $F9
  $A733  8F E7                      BYTE_ADD_imm1          -25
 >$A735  0A                         LOADL_quick   ; inline operand = 10
  $A736  8B 29                      BYTE_LOADR_imm1        +41
  $A738  C6                         UCMPLT
  $A739  D7 11 A7                   JUMPT_abs              $A711
  $A73C  8A F7 00                   LOADL_imm2             $00F7
  $A73F  CD                         SWAP
  $A740  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A743  DA                         AND
  $A744  D6 FE A6                   JUMP_abs               $A6FE

; ============================================================
; sub $A747   (frame_off=-2, body @ $A74C)
; ============================================================
  $A74C  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A74F  6A                         PUSH_qimm   ; inline operand = 10
  $A750  61                         PUSH_qimm   ; inline operand = 1
  $A751  8E 73 A9                   PUSH_imm2              $A973 (msg_change_to_what)
  $A754  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A758  2B                         STORE_quick   ; inline operand = 11
  $A759  0B                         LOADL_quick   ; inline operand = 11
  $A75A  8B FF                      BYTE_LOADR_imm1        -1
  $A75C  C1                         CMPNE
  $A75D  D8 64 A7                   JUMPF_abs              $A764
  $A760  0B                         LOADL_quick   ; inline operand = 11
  $A761  A9 46 78                   BYTE_STORE_abs         $7846 (msg_speed)
 >$A764  40                         LOADL_qimm   ; inline operand = 0
  $A765  CF                         RETURN

; ============================================================
; sub $A766   (frame_off=+0, body @ $A76B)
; ============================================================
  $A76B  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $A76E  D7 90 A7                   JUMPT_abs              $A790
  $A771  64                         PUSH_qimm   ; inline operand = 4
  $A772  6A                         PUSH_qimm   ; inline operand = 10
  $A773  6A                         PUSH_qimm   ; inline operand = 10
  $A774  8E 6F AB                   PUSH_imm2              $AB6F
  $A777  8E E0 00                   PUSH_imm2              $00E0
  $A77A  62                         PUSH_qimm   ; inline operand = 2
  $A77B  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A77F  4C                         LOADL_qimm   ; inline operand = 12
  $A780  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $A783  6B                         PUSH_qimm   ; inline operand = 11
  $A784  6C                         PUSH_qimm   ; inline operand = 12
  $A785  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A789  8E 84 A9                   PUSH_imm2              $A984 (msg_now_1_wait_2_hex)
  $A78C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$A790  6D                         PUSH_qimm   ; inline operand = 13
  $A791  8D 13                      BYTE_PUSH_imm1         +19
  $A793  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A797  A5 46 78                   BYTE_LOADL_abs         $7846 (msg_speed)
  $A79A  B3                         PUSHL
  $A79B  8E A1 A9                   PUSH_imm2              $A9A1
  $A79E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7A2  6F                         PUSH_qimm   ; inline operand = 15
  $A7A3  8D 12                      BYTE_PUSH_imm1         +18
  $A7A5  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A7A9  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $A7AC  58                         LOADR_qimm   ; inline operand = 8
  $A7AD  DA                         AND
  $A7AE  D8 B7 A7                   JUMPF_abs              $A7B7
  $A7B1  8A A8 A9                   LOADL_imm2             $A9A8
  $A7B4  D6 BA A7                   JUMP_abs               $A7BA
 >$A7B7  8A AC A9                   LOADL_imm2             $A9AC
 >$A7BA  B3                         PUSHL
  $A7BB  8E A5 A9                   PUSH_imm2              $A9A5
  $A7BE  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A7C2  CF                         RETURN

; ============================================================
; sub $A7C3   (frame_off=-2, body @ $A7C8)
; ============================================================
 >$A7C8  AC 66 A7                   CALL_abs               $A766 (draw_options_panel) {bytecode}
  $A7CB  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A7CE  8E B6 A9                   PUSH_imm2              $A9B6 (msg_select_which)
  $A7D1  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A7D5  61                         PUSH_qimm   ; inline operand = 1
  $A7D6  63                         PUSH_qimm   ; inline operand = 3
  $A7D7  62                         PUSH_qimm   ; inline operand = 2
  $A7D8  60                         PUSH_qimm   ; inline operand = 0
  $A7D9  6D                         PUSH_qimm   ; inline operand = 13
  $A7DA  6B                         PUSH_qimm   ; inline operand = 11
  $A7DB  63                         PUSH_qimm   ; inline operand = 3
  $A7DC  8E C3 A9                   PUSH_imm2              $A9C3
  $A7DF  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A7E3  2B                         STORE_quick   ; inline operand = 11
  $A7E4  0B                         LOADL_quick   ; inline operand = 11
  $A7E5  8B FF                      BYTE_LOADR_imm1        -1
  $A7E7  C1                         CMPNE
  $A7E8  D8 F7 A7                   JUMPF_abs              $A7F7
  $A7EB  0B                         LOADL_quick   ; inline operand = 11
  $A7EC  D1                         DEC
  $A7ED  D2                         LSHIFT1
  $A7EE  8C B0 A9                   LOADR_imm2             $A9B0
  $A7F1  BB                         ADD
  $A7F2  B0                         DEREF
  $A7F3  DD                         CALLPTR
  $A7F4  D8 C8 A7                   JUMPF_abs              $A7C8
 >$A7F7  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A7FA  CF                         RETURN

; ============================================================
; sub $AA83   (frame_off=-4, body @ $AA88)
; ============================================================
  $AA88  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AA8B  8E 09 A9                   PUSH_imm2              $A909
  $AA8E  8E E0 00                   PUSH_imm2              $00E0
  $AA91  62                         PUSH_qimm   ; inline operand = 2
  $AA92  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AA96  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $AA99  D6 F5 AA                   JUMP_abs               $AAF5
 >$AA9C  0A                         LOADL_quick   ; inline operand = 10
  $AA9D  7F                         ADD_qimm   ; inline operand = 15
  $AA9E  D3                         BYTE_DEREF
  $AA9F  8C FF 00                   LOADR_imm2             $00FF
  $AAA2  C1                         CMPNE
  $AAA3  D8 AA AA                   JUMPF_abs              $AAAA
  $AAA6  41                         LOADL_qimm   ; inline operand = 1
  $AAA7  D6 AB AA                   JUMP_abs               $AAAB
 >$AAAA  40                         LOADL_qimm   ; inline operand = 0
 >$AAAB  D8 F3 AA                   JUMPF_abs              $AAF3
  $AAAE  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AAB1  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AAB5  B3                         PUSHL
  $AAB6  3A                         PUSH_quick   ; inline operand = 10
  $AAB7  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AABB  B4                         POPR
  $AABC  C0                         CMPEQ
  $AABD  D8 C4 AA                   JUMPF_abs              $AAC4
  $AAC0  41                         LOADL_qimm   ; inline operand = 1
  $AAC1  D6 C5 AA                   JUMP_abs               $AAC5
 >$AAC4  40                         LOADL_qimm   ; inline operand = 0
 >$AAC5  D8 D4 AA                   JUMPF_abs              $AAD4
  $AAC8  0A                         LOADL_quick   ; inline operand = 10
  $AAC9  8F 10                      BYTE_ADD_imm1          +16
  $AACB  D3                         BYTE_DEREF
  $AACC  8B 20                      BYTE_LOADR_imm1        +32
  $AACE  DA                         AND
  $AACF  D8 F3 AA                   JUMPF_abs              $AAF3
  $AAD2  0A                         LOADL_quick   ; inline operand = 10
  $AAD3  CF                         RETURN
 >$AAD4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AAD7  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $AADA  BC                         SUB
  $AADB  8B 22                      BYTE_LOADR_imm1        +34
  $AADD  B8                         UDIV
  $AADE  B3                         PUSHL
  $AADF  0A                         LOADL_quick   ; inline operand = 10
  $AAE0  7F                         ADD_qimm   ; inline operand = 15
  $AAE1  D3                         BYTE_DEREF
  $AAE2  B4                         POPR
  $AAE3  C0                         CMPEQ
  $AAE4  D8 F3 AA                   JUMPF_abs              $AAF3
  $AAE7  0A                         LOADL_quick   ; inline operand = 10
  $AAE8  8F 10                      BYTE_ADD_imm1          +16
  $AAEA  D3                         BYTE_DEREF
  $AAEB  8B 40                      BYTE_LOADR_imm1        +64
  $AAED  DA                         AND
  $AAEE  D8 F3 AA                   JUMPF_abs              $AAF3
  $AAF1  0A                         LOADL_quick   ; inline operand = 10
  $AAF2  CF                         RETURN
 >$AAF3  0B                         LOADL_quick   ; inline operand = 11
  $AAF4  72                         ADD_qimm   ; inline operand = 2
 >$AAF5  2B                         STORE_quick   ; inline operand = 11
  $AAF6  0B                         LOADL_quick   ; inline operand = 11
  $AAF7  B0                         DEREF
  $AAF8  2A                         STORE_quick   ; inline operand = 10
  $AAF9  D7 9C AA                   JUMPT_abs              $AA9C
  $AAFC  40                         LOADL_qimm   ; inline operand = 0
  $AAFD  CF                         RETURN

; ============================================================
; sub $AAFE   (frame_off=-6, body @ $AB03)
; ============================================================
  $AB03  AC 01 8F                   CALL_abs               $8F01 (is_officer_captive) {native}
  $AB06  D7 0B AB                   JUMPT_abs              $AB0B
  $AB09  40                         LOADL_qimm   ; inline operand = 0
  $AB0A  CF                         RETURN
 >$AB0B  8E C8 00                   PUSH_imm2              $00C8
  $AB0E  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AB11  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $AB15  B3                         PUSHL
  $AB16  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $AB1A  2B                         STORE_quick   ; inline operand = 11
  $AB1B  61                         PUSH_qimm   ; inline operand = 1
  $AB1C  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $AB1F  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $AB23  8F 32                      BYTE_ADD_imm1          +50
  $AB25  53                         LOADR_qimm   ; inline operand = 3
  $AB26  B5                         MULT
  $AB27  8B 6E                      BYTE_LOADR_imm1        +110
  $AB29  B8                         UDIV
  $AB2A  72                         ADD_qimm   ; inline operand = 2
  $AB2B  B3                         PUSHL
  $AB2C  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB2F  7A                         ADD_qimm   ; inline operand = 10
  $AB30  B0                         DEREF
  $AB31  B4                         POPR
  $AB32  B8                         UDIV
  $AB33  2A                         STORE_quick   ; inline operand = 10
  $AB34  0A                         LOADL_quick   ; inline operand = 10
  $AB35  1B                         LOADR_quick   ; inline operand = 11
  $AB36  C6                         UCMPLT
  $AB37  D8 87 AB                   JUMPF_abs              $AB87
  $AB3A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB3D  8F 18                      BYTE_ADD_imm1          +24
  $AB3F  D3                         BYTE_DEREF
  $AB40  B3                         PUSHL
  $AB41  8D 3C                      BYTE_PUSH_imm1         +60
  $AB43  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB46  78                         ADD_qimm   ; inline operand = 8
  $AB47  B0                         DEREF
  $AB48  B3                         PUSHL
  $AB49  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $AB4D  B3                         PUSHL
  $AB4E  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $AB52  B3                         PUSHL
  $AB53  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB56  7A                         ADD_qimm   ; inline operand = 10
  $AB57  B0                         DEREF
  $AB58  B3                         PUSHL
  $AB59  8A 30 75                   LOADL_imm2             $7530
  $AB5C  B4                         POPR
  $AB5D  BC                         SUB
  $AB5E  B3                         PUSHL
  $AB5F  0B                         LOADL_quick   ; inline operand = 11
  $AB60  1A                         LOADR_quick   ; inline operand = 10
  $AB61  BC                         SUB
  $AB62  B3                         PUSHL
  $AB63  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AB67  B3                         PUSHL
  $AB68  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AB6C  29                         STORE_quick   ; inline operand = 9
  $AB6D  0B                         LOADL_quick   ; inline operand = 11
  $AB6E  55                         LOADR_qimm   ; inline operand = 5
  $AB6F  B8                         UDIV
  $AB70  B3                         PUSHL
  $AB71  09                         LOADL_quick   ; inline operand = 9
  $AB72  B4                         POPR
  $AB73  C8                         UCMPGT
  $AB74  D8 87 AB                   JUMPF_abs              $AB87
  $AB77  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $AB7A  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AB7E  39                         PUSH_quick   ; inline operand = 9
  $AB7F  E9 C9 8F 02                CALL_abs_imm1          $8FC9 (apply_develop_town) {native}, $02
  $AB83  AC A0 9D                   CALL_abs               $9DA0 {native}
  $AB86  CF                         RETURN
 >$AB87  40                         LOADL_qimm   ; inline operand = 0
  $AB88  CF                         RETURN

; ============================================================
; sub $AB89   (frame_off=-2, body @ $AB8E)
; ============================================================
  $AB8E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB91  8F 13                      BYTE_ADD_imm1          +19
  $AB93  D3                         BYTE_DEREF
  $AB94  8C FF 00                   LOADR_imm2             $00FF
  $AB97  C1                         CMPNE
  $AB98  D8 24 AC                   JUMPF_abs              $AC24
  $AB9B  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AB9E  8F 13                      BYTE_ADD_imm1          +19
  $ABA0  D3                         BYTE_DEREF
  $ABA1  8B 19                      BYTE_LOADR_imm1        +25
  $ABA3  B5                         MULT
  $ABA4  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $ABA7  BB                         ADD
  $ABA8  2B                         STORE_quick   ; inline operand = 11
  $ABA9  3B                         PUSH_quick   ; inline operand = 11
  $ABAA  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ABAE  D7 B5 AB                   JUMPT_abs              $ABB5
  $ABB1  41                         LOADL_qimm   ; inline operand = 1
  $ABB2  D6 B6 AB                   JUMP_abs               $ABB6
 >$ABB5  40                         LOADL_qimm   ; inline operand = 0
 >$ABB6  D8 BB AB                   JUMPF_abs              $ABBB
  $ABB9  41                         LOADL_qimm   ; inline operand = 1
  $ABBA  CF                         RETURN
 >$ABBB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $ABBE  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ABC2  B3                         PUSHL
  $ABC3  3B                         PUSH_quick   ; inline operand = 11
  $ABC4  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $ABC8  B4                         POPR
  $ABC9  C0                         CMPEQ
  $ABCA  D8 D1 AB                   JUMPF_abs              $ABD1
  $ABCD  41                         LOADL_qimm   ; inline operand = 1
  $ABCE  D6 D2 AB                   JUMP_abs               $ABD2
 >$ABD1  40                         LOADL_qimm   ; inline operand = 0
 >$ABD2  D8 F3 AB                   JUMPF_abs              $ABF3
  $ABD5  0B                         LOADL_quick   ; inline operand = 11
  $ABD6  7F                         ADD_qimm   ; inline operand = 15
  $ABD7  D3                         BYTE_DEREF
  $ABD8  8C FF 00                   LOADR_imm2             $00FF
  $ABDB  C1                         CMPNE
  $ABDC  D8 E3 AB                   JUMPF_abs              $ABE3
  $ABDF  41                         LOADL_qimm   ; inline operand = 1
  $ABE0  D6 E4 AB                   JUMP_abs               $ABE4
 >$ABE3  40                         LOADL_qimm   ; inline operand = 0
 >$ABE4  D8 F1 AB                   JUMPF_abs              $ABF1
  $ABE7  0B                         LOADL_quick   ; inline operand = 11
  $ABE8  8F 10                      BYTE_ADD_imm1          +16
  $ABEA  D3                         BYTE_DEREF
  $ABEB  8B 20                      BYTE_LOADR_imm1        +32
  $ABED  DA                         AND
  $ABEE  D7 24 AC                   JUMPT_abs              $AC24
 >$ABF1  41                         LOADL_qimm   ; inline operand = 1
  $ABF2  CF                         RETURN
 >$ABF3  0B                         LOADL_quick   ; inline operand = 11
  $ABF4  7F                         ADD_qimm   ; inline operand = 15
  $ABF5  D3                         BYTE_DEREF
  $ABF6  8C FF 00                   LOADR_imm2             $00FF
  $ABF9  C1                         CMPNE
  $ABFA  D8 01 AC                   JUMPF_abs              $AC01
  $ABFD  41                         LOADL_qimm   ; inline operand = 1
  $ABFE  D6 02 AC                   JUMP_abs               $AC02
 >$AC01  40                         LOADL_qimm   ; inline operand = 0
 >$AC02  D8 24 AC                   JUMPF_abs              $AC24
  $AC05  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AC08  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $AC0B  BC                         SUB
  $AC0C  8B 22                      BYTE_LOADR_imm1        +34
  $AC0E  B8                         UDIV
  $AC0F  B3                         PUSHL
  $AC10  0B                         LOADL_quick   ; inline operand = 11
  $AC11  7F                         ADD_qimm   ; inline operand = 15
  $AC12  D3                         BYTE_DEREF
  $AC13  B4                         POPR
  $AC14  C1                         CMPNE
  $AC15  D7 22 AC                   JUMPT_abs              $AC22
  $AC18  0B                         LOADL_quick   ; inline operand = 11
  $AC19  8F 10                      BYTE_ADD_imm1          +16
  $AC1B  D3                         BYTE_DEREF
  $AC1C  8B 40                      BYTE_LOADR_imm1        +64
  $AC1E  DA                         AND
  $AC1F  D7 24 AC                   JUMPT_abs              $AC24
 >$AC22  41                         LOADL_qimm   ; inline operand = 1
  $AC23  CF                         RETURN
 >$AC24  40                         LOADL_qimm   ; inline operand = 0
  $AC25  CF                         RETURN

; ============================================================
; sub $AD83   (frame_off=-1, body @ $AD88)
; ============================================================
  $AD88  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AD8B  3C                         PUSH_quick   ; inline operand = 12
  $AD8C  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $AD90  D8 9E AD                   JUMPF_abs              $AD9E
  $AD93  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AD96  78                         ADD_qimm   ; inline operand = 8
  $AD97  B3                         PUSHL
  $AD98  8A FF 00                   LOADL_imm2             $00FF
  $AD9B  D4                         BYTE_POPSTORE
  $AD9C  40                         LOADL_qimm   ; inline operand = 0
  $AD9D  CF                         RETURN
 >$AD9E  3C                         PUSH_quick   ; inline operand = 12
  $AD9F  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $ADA3  D7 A8 AD                   JUMPT_abs              $ADA8
  $ADA6  40                         LOADL_qimm   ; inline operand = 0
  $ADA7  CF                         RETURN
 >$ADA8  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $ADAB  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $ADAF  1C                         LOADR_quick   ; inline operand = 12
  $ADB0  BB                         ADD
  $ADB1  7E                         ADD_qimm   ; inline operand = 14
  $ADB2  D3                         BYTE_DEREF
  $ADB3  A2 FF FF                   BYTE_STORE_far         $FFFF
  $ADB6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $ADB9  79                         ADD_qimm   ; inline operand = 9
  $ADBA  D3                         BYTE_DEREF
  $ADBB  B3                         PUSHL
  $ADBC  3C                         PUSH_quick   ; inline operand = 12
  $ADBD  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $ADC1  B4                         POPR
  $ADC2  C0                         CMPEQ
  $ADC3  D8 C8 AD                   JUMPF_abs              $ADC8
  $ADC6  40                         LOADL_qimm   ; inline operand = 0
  $ADC7  CF                         RETURN
 >$ADC8  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADCB  D8 B2 AE                   JUMPF_abs              $AEB2
  $ADCE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ADD1  8B 46                      BYTE_LOADR_imm1        +70
  $ADD3  C8                         UCMPGT
  $ADD4  D8 B2 AE                   JUMPF_abs              $AEB2
  $ADD7  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $ADDA  8F 21                      BYTE_ADD_imm1          +33
  $ADDC  D3                         BYTE_DEREF
  $ADDD  8C FF 00                   LOADR_imm2             $00FF
  $ADE0  C0                         CMPEQ
  $ADE1  D8 B2 AE                   JUMPF_abs              $AEB2
  $ADE4  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $ADE7  77                         ADD_qimm   ; inline operand = 7
  $ADE8  D3                         BYTE_DEREF
  $ADE9  52                         LOADR_qimm   ; inline operand = 2
  $ADEA  DA                         AND
  $ADEB  D7 B2 AE                   JUMPT_abs              $AEB2
  $ADEE  42                         LOADL_qimm   ; inline operand = 2
  $ADEF  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $ADF2  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $ADF5  3C                         PUSH_quick   ; inline operand = 12
  $ADF6  E9 A1 85 04                CALL_abs_imm1          $85A1 (score_persuade) {native}, $04
 >$ADFA  B3                         PUSHL
  $ADFB  8D 64                      BYTE_PUSH_imm1         +100
  $ADFD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AE01  B4                         POPR
  $AE02  C6                         UCMPLT
  $AE03  D8 70 AE                   JUMPF_abs              $AE70
  $AE06  41                         LOADL_qimm   ; inline operand = 1
 >$AE07  D7 AE AE                   JUMPT_abs              $AEAE
  $AE0A  41                         LOADL_qimm   ; inline operand = 1
 >$AE0B  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AE0E  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $AE11  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AE15  A4 72 7D                   LOADL_abs              $7D72 (ai_officer)
  $AE18  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AE1B  0C                         LOADL_quick   ; inline operand = 12
  $AE1C  72                         ADD_qimm   ; inline operand = 2
  $AE1D  B0                         DEREF
  $AE1E  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $AE21  8E 31 B2                   PUSH_imm2              $B231
  $AE24  8E E3 00                   PUSH_imm2              $00E3
  $AE27  62                         PUSH_qimm   ; inline operand = 2
  $AE28  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AE2C  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $AE2F  53                         LOADR_qimm   ; inline operand = 3
  $AE30  C0                         CMPEQ
  $AE31  D8 68 AE                   JUMPF_abs              $AE68
  $AE34  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $AE37  52                         LOADR_qimm   ; inline operand = 2
  $AE38  C0                         CMPEQ
  $AE39  D7 5C AE                   JUMPT_abs              $AE5C
  $AE3C  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $AE3F  53                         LOADR_qimm   ; inline operand = 3
  $AE40  C0                         CMPEQ
  $AE41  D7 5C AE                   JUMPT_abs              $AE5C
  $AE44  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $AE47  52                         LOADR_qimm   ; inline operand = 2
  $AE48  C6                         UCMPLT
  $AE49  D8 68 AE                   JUMPF_abs              $AE68
  $AE4C  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AE4F  51                         LOADR_qimm   ; inline operand = 1
  $AE50  C0                         CMPEQ
  $AE51  D7 5C AE                   JUMPT_abs              $AE5C
  $AE54  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AE57  53                         LOADR_qimm   ; inline operand = 3
  $AE58  C0                         CMPEQ
  $AE59  D8 68 AE                   JUMPF_abs              $AE68
 >$AE5C  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $AE5F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AE62  78                         ADD_qimm   ; inline operand = 8
  $AE63  B4                         POPR
  $AE64  B3                         PUSHL
  $AE65  B0                         DEREF
  $AE66  BB                         ADD
  $AE67  B1                         POPSTORE
 >$AE68  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $AE6B  D8 CA AE                   JUMPF_abs              $AECA
  $AE6E  41                         LOADL_qimm   ; inline operand = 1
  $AE6F  CF                         RETURN
 >$AE70  40                         LOADL_qimm   ; inline operand = 0
  $AE71  D6 07 AE                   JUMP_abs               $AE07
 >$AE74  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AE77  78                         ADD_qimm   ; inline operand = 8
  $AE78  B0                         DEREF
  $AE79  8C 2C 01                   LOADR_imm2             $012C
  $AE7C  C8                         UCMPGT
  $AE7D  D8 BB AE                   JUMPF_abs              $AEBB
  $AE80  43                         LOADL_qimm   ; inline operand = 3
  $AE81  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $AE84  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AE87  78                         ADD_qimm   ; inline operand = 8
  $AE88  B0                         DEREF
  $AE89  90 38 FF                   ADD_imm2               $FF38
  $AE8C  B3                         PUSHL
  $AE8D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $AE91  8F 64                      BYTE_ADD_imm1          +100
  $AE93  B3                         PUSHL
  $AE94  8E E8 03                   PUSH_imm2              $03E8
  $AE97  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AE9B  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $AE9E  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $AEA1  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AEA4  78                         ADD_qimm   ; inline operand = 8
  $AEA5  B4                         POPR
  $AEA6  B3                         PUSHL
  $AEA7  B0                         DEREF
  $AEA8  BC                         SUB
  $AEA9  B1                         POPSTORE
  $AEAA  40                         LOADL_qimm   ; inline operand = 0
  $AEAB  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
 >$AEAE  40                         LOADL_qimm   ; inline operand = 0
  $AEAF  D6 0B AE                   JUMP_abs               $AE0B
 >$AEB2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEB5  8B 3C                      BYTE_LOADR_imm1        +60
  $AEB7  C8                         UCMPGT
  $AEB8  D7 74 AE                   JUMPT_abs              $AE74
 >$AEBB  40                         LOADL_qimm   ; inline operand = 0
  $AEBC  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $AEBF  AA 72 7D                   PUSH_abs               $7D72 (ai_officer)
  $AEC2  3C                         PUSH_quick   ; inline operand = 12
  $AEC3  E9 93 86 04                CALL_abs_imm1          $8693 (score_appoint) {native}, $04
  $AEC7  D6 FA AD                   JUMP_abs               $ADFA
 >$AECA  AC A0 9D                   CALL_abs               $9DA0 {native}
  $AECD  CF                         RETURN

