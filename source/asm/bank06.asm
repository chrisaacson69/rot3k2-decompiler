VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 6
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 6: found 53 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  AC 17 8F                   CALL_abs               $8F17 (is_province_independent) {native}
  $A00B  D8 0F A0                   JUMPF_abs              $A00F
  $A00E  CF                         RETURN
 >$A00F  4F                         LOADL_qimm   ; inline operand = 15
  $A010  CD                         SWAP
  $A011  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $A014  DB                         OR
  $A015  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $A018  61                         PUSH_qimm   ; inline operand = 1
  $A019  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A01C  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A020  CF                         RETURN

; ============================================================
; sub $A021   (frame_off=+0, body @ $A026)
; ============================================================
  $A026  41                         LOADL_qimm   ; inline operand = 1
  $A027  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A02A  41                         LOADL_qimm   ; inline operand = 1
  $A02B  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A02E  6A                         PUSH_qimm   ; inline operand = 10
  $A02F  60                         PUSH_qimm   ; inline operand = 0
  $A030  63                         PUSH_qimm   ; inline operand = 3
  $A031  61                         PUSH_qimm   ; inline operand = 1
  $A032  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A035  8E 75 BB                   PUSH_imm2              $BB75
  $A038  8E E0 00                   PUSH_imm2              $00E0
  $A03B  62                         PUSH_qimm   ; inline operand = 2
  $A03C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A040  B3                         PUSHL
  $A041  63                         PUSH_qimm   ; inline operand = 3
  $A042  8E 56 B3                   PUSH_imm2              $B356
  $A045  8E E0 00                   PUSH_imm2              $00E0
  $A048  62                         PUSH_qimm   ; inline operand = 2
  $A049  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A04D  CF                         RETURN

; ============================================================
; sub $A04E   (frame_off=-2, body @ $A053)
; ============================================================
  $A053  60                         PUSH_qimm   ; inline operand = 0
  $A054  61                         PUSH_qimm   ; inline operand = 1
  $A055  61                         PUSH_qimm   ; inline operand = 1
  $A056  8E 5C B3                   PUSH_imm2              $B35C
  $A059  8E E2 00                   PUSH_imm2              $00E2
  $A05C  62                         PUSH_qimm   ; inline operand = 2
  $A05D  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A061  2B                         STORE_quick   ; inline operand = 11
  $A062  0B                         LOADL_quick   ; inline operand = 11
  $A063  D8 85 A0                   JUMPF_abs              $A085
  $A066  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A069  60                         PUSH_qimm   ; inline operand = 0
  $A06A  0B                         LOADL_quick   ; inline operand = 11
  $A06B  B0                         DEREF
  $A06C  B3                         PUSHL
  $A06D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A071  B3                         PUSHL
  $A072  8E 1C B9                   PUSH_imm2              $B91C (msg_your_alliance_with_has_been)
  $A075  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A079  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A07C  61                         PUSH_qimm   ; inline operand = 1
  $A07D  3B                         PUSH_quick   ; inline operand = 11
  $A07E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A081  E9 D3 90 06                CALL_abs_imm1          $90D3 (break_alliance) {native}, $06
 >$A085  61                         PUSH_qimm   ; inline operand = 1
  $A086  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A089  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A08D  CF                         RETURN

; ============================================================
; sub $A08E   (frame_off=-2, body @ $A093)
; ============================================================
  $A093  AC 21 A0                   CALL_abs               $A021 (select_envoy_b6) {bytecode}
  $A096  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A099  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A09C  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A09F  D7 A3 A0                   JUMPT_abs              $A0A3
  $A0A2  CF                         RETURN
 >$A0A3  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A0A6  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $A0A9  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A0AC  8E E8 03                   PUSH_imm2              $03E8
  $A0AF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A0B2  78                         ADD_qimm   ; inline operand = 8
  $A0B3  B0                         DEREF
  $A0B4  B3                         PUSHL
  $A0B5  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $A0B9  B3                         PUSHL
  $A0BA  8D 64                      BYTE_PUSH_imm1         +100
  $A0BC  8E 42 B9                   PUSH_imm2              $B942 (msg_offer_how_much_gold)
  $A0BF  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $A0C3  2B                         STORE_quick   ; inline operand = 11
  $A0C4  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A0C7  0B                         LOADL_quick   ; inline operand = 11
  $A0C8  8B FF                      BYTE_LOADR_imm1        -1
  $A0CA  C0                         CMPEQ
  $A0CB  D8 CF A0                   JUMPF_abs              $A0CF
  $A0CE  CF                         RETURN
 >$A0CF  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A0D2  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A0D6  43                         LOADL_qimm   ; inline operand = 3
  $A0D7  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A0DA  0C                         LOADL_quick   ; inline operand = 12
  $A0DB  72                         ADD_qimm   ; inline operand = 2
  $A0DC  B0                         DEREF
  $A0DD  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A0E0  0B                         LOADL_quick   ; inline operand = 11
  $A0E1  A8 44 7D                   STORE_abs              $7D44 (develop_town_amt)
  $A0E4  40                         LOADL_qimm   ; inline operand = 0
  $A0E5  A8 46 7D                   STORE_abs              $7D46 (develop_flood_amt)
  $A0E8  3B                         PUSH_quick   ; inline operand = 11
  $A0E9  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A0EC  78                         ADD_qimm   ; inline operand = 8
  $A0ED  B4                         POPR
  $A0EE  B3                         PUSHL
  $A0EF  B0                         DEREF
  $A0F0  BC                         SUB
  $A0F1  B1                         POPSTORE
  $A0F2  40                         LOADL_qimm   ; inline operand = 0
  $A0F3  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A0F6  8E 31 B2                   PUSH_imm2              $B231
  $A0F9  8E E3 00                   PUSH_imm2              $00E3
  $A0FC  62                         PUSH_qimm   ; inline operand = 2
  $A0FD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A101  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $A104  52                         LOADR_qimm   ; inline operand = 2
  $A105  C0                         CMPEQ
  $A106  D7 11 A1                   JUMPT_abs              $A111
  $A109  A5 31 7D                   BYTE_LOADL_abs         $7D31 (ai_cmd_result)
  $A10C  53                         LOADR_qimm   ; inline operand = 3
  $A10D  C0                         CMPEQ
  $A10E  D8 1B A1                   JUMPF_abs              $A11B
 >$A111  3B                         PUSH_quick   ; inline operand = 11
  $A112  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A115  78                         ADD_qimm   ; inline operand = 8
  $A116  B4                         POPR
  $A117  B3                         PUSHL
  $A118  B0                         DEREF
  $A119  BB                         ADD
  $A11A  B1                         POPSTORE
 >$A11B  8E 60 B3                   PUSH_imm2              $B360
  $A11E  8E E3 00                   PUSH_imm2              $00E3
  $A121  62                         PUSH_qimm   ; inline operand = 2
  $A122  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A126  D8 2A A1                   JUMPF_abs              $A12A
  $A129  CF                         RETURN
 >$A12A  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A12D  D9 03 00 00 00 3E A1 01 00 69 A1 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$A13E 1=>$A169 3=>$A196 default=>$A1A0
 >$A13E  8E 59 B9                   PUSH_imm2              $B959
  $A141  8E 7A 7D                   PUSH_imm2              $7D7A
  $A144  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A148  60                         PUSH_qimm   ; inline operand = 0
  $A149  0C                         LOADL_quick   ; inline operand = 12
  $A14A  B0                         DEREF
  $A14B  B3                         PUSHL
  $A14C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A150  B3                         PUSHL
  $A151  8E 7A 7D                   PUSH_imm2              $7D7A
  $A154  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A158  8E 73 B9                   PUSH_imm2              $B973
  $A15B  8E 7A 7D                   PUSH_imm2              $7D7A
  $A15E  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A162  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A165  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A168  CF                         RETURN
 >$A169  60                         PUSH_qimm   ; inline operand = 0
  $A16A  0C                         LOADL_quick   ; inline operand = 12
  $A16B  B0                         DEREF
  $A16C  B3                         PUSHL
  $A16D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A171  B3                         PUSHL
  $A172  8E 7A 7D                   PUSH_imm2              $7D7A
  $A175  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A179  8E 80 B9                   PUSH_imm2              $B980
  $A17C  8E 7A 7D                   PUSH_imm2              $7D7A
  $A17F  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A183  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A186  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A189  3B                         PUSH_quick   ; inline operand = 11
  $A18A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A18D  78                         ADD_qimm   ; inline operand = 8
  $A18E  B4                         POPR
  $A18F  B3                         PUSHL
  $A190  B0                         DEREF
  $A191  BB                         ADD
  $A192  B1                         POPSTORE
  $A193  D6 68 A1                   JUMP_abs               $A168
 >$A196  3B                         PUSH_quick   ; inline operand = 11
  $A197  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A19A  78                         ADD_qimm   ; inline operand = 8
  $A19B  B4                         POPR
  $A19C  B3                         PUSHL
  $A19D  B0                         DEREF
  $A19E  BB                         ADD
  $A19F  B1                         POPSTORE
 >$A1A0  8E 4F B3                   PUSH_imm2              $B34F
  $A1A3  8E E3 00                   PUSH_imm2              $00E3
  $A1A6  62                         PUSH_qimm   ; inline operand = 2
  $A1A7  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A1AB  D6 68 A1                   JUMP_abs               $A168

; ============================================================
; sub $A1AE   (frame_off=-2, body @ $A1B3)
; ============================================================
  $A1B3  60                         PUSH_qimm   ; inline operand = 0
  $A1B4  63                         PUSH_qimm   ; inline operand = 3
  $A1B5  62                         PUSH_qimm   ; inline operand = 2
  $A1B6  8E 5C B3                   PUSH_imm2              $B35C
  $A1B9  8E E2 00                   PUSH_imm2              $00E2
  $A1BC  62                         PUSH_qimm   ; inline operand = 2
  $A1BD  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A1C1  2B                         STORE_quick   ; inline operand = 11
  $A1C2  0B                         LOADL_quick   ; inline operand = 11
  $A1C3  D7 CF A1                   JUMPT_abs              $A1CF
  $A1C6  61                         PUSH_qimm   ; inline operand = 1
  $A1C7  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1CA  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A1CE  CF                         RETURN
 >$A1CF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A1D2  78                         ADD_qimm   ; inline operand = 8
  $A1D3  B0                         DEREF
  $A1D4  8B 64                      BYTE_LOADR_imm1        +100
  $A1D6  C6                         UCMPLT
  $A1D7  D8 E8 A1                   JUMPF_abs              $A1E8
  $A1DA  61                         PUSH_qimm   ; inline operand = 1
  $A1DB  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A1DE  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A1E2  62                         PUSH_qimm   ; inline operand = 2
  $A1E3  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A1E7  CF                         RETURN
 >$A1E8  61                         PUSH_qimm   ; inline operand = 1
  $A1E9  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A1ED  D8 F1 A1                   JUMPF_abs              $A1F1
  $A1F0  CF                         RETURN
 >$A1F1  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A1F4  3B                         PUSH_quick   ; inline operand = 11
  $A1F5  E9 8E A0 02                CALL_abs_imm1          $A08E (execute_gift) {bytecode}, $02
  $A1F9  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $A1FC  CF                         RETURN

; ============================================================
; sub $A1FD   (frame_off=-1, body @ $A202)
; ============================================================
  $A202  AC 21 A0                   CALL_abs               $A021 (select_envoy_b6) {bytecode}
  $A205  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A208  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A20B  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A20E  D7 12 A2                   JUMPT_abs              $A212
  $A211  CF                         RETURN
 >$A212  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A215  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A219  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A21C  3C                         PUSH_quick   ; inline operand = 12
  $A21D  E9 A1 85 04                CALL_abs_imm1          $85A1 (score_persuade) {native}, $04
  $A221  B3                         PUSHL
  $A222  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A226  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A229  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A22C  60                         PUSH_qimm   ; inline operand = 0
  $A22D  62                         PUSH_qimm   ; inline operand = 2
  $A22E  8D 11                      BYTE_PUSH_imm1         +17
  $A230  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A233  B3                         PUSHL
  $A234  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A238  D7 3C A2                   JUMPT_abs              $A23C
  $A23B  CF                         RETURN
 >$A23C  42                         LOADL_qimm   ; inline operand = 2
  $A23D  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A240  0C                         LOADL_quick   ; inline operand = 12
  $A241  72                         ADD_qimm   ; inline operand = 2
  $A242  B0                         DEREF
  $A243  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A246  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A249  D8 50 A2                   JUMPF_abs              $A250
  $A24C  40                         LOADL_qimm   ; inline operand = 0
  $A24D  D6 51 A2                   JUMP_abs               $A251
 >$A250  41                         LOADL_qimm   ; inline operand = 1
 >$A251  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A254  8E 31 B2                   PUSH_imm2              $B231
  $A257  8E E3 00                   PUSH_imm2              $00E3
  $A25A  62                         PUSH_qimm   ; inline operand = 2
  $A25B  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A25F  8E 60 B3                   PUSH_imm2              $B360
  $A262  8E E3 00                   PUSH_imm2              $00E3
  $A265  62                         PUSH_qimm   ; inline operand = 2
  $A266  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A26A  D8 6E A2                   JUMPF_abs              $A26E
  $A26D  CF                         RETURN
 >$A26E  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A271  D9 02 00 00 00 7E A2 01 00 8F A2 BC ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A27E 1=>$A28F default=>$A2BC
 >$A27E  8E 96 B9                   PUSH_imm2              $B996
  $A281  8E 7A 7D                   PUSH_imm2              $7D7A
  $A284  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A288  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A28B  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A28E  CF                         RETURN
 >$A28F  8E C2 B9                   PUSH_imm2              $B9C2
  $A292  8E 7A 7D                   PUSH_imm2              $7D7A
  $A295  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A299  60                         PUSH_qimm   ; inline operand = 0
  $A29A  0C                         LOADL_quick   ; inline operand = 12
  $A29B  B0                         DEREF
  $A29C  B3                         PUSHL
  $A29D  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A2A1  B3                         PUSHL
  $A2A2  8E 7A 7D                   PUSH_imm2              $7D7A
  $A2A5  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A2A9  8E D5 B9                   PUSH_imm2              $B9D5
  $A2AC  8E 7A 7D                   PUSH_imm2              $7D7A
  $A2AF  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A2B3  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A2B6  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A2B9  D6 8E A2                   JUMP_abs               $A28E
 >$A2BC  8E 4F B3                   PUSH_imm2              $B34F
  $A2BF  8E E3 00                   PUSH_imm2              $00E3
  $A2C2  62                         PUSH_qimm   ; inline operand = 2
  $A2C3  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A2C7  D6 8E A2                   JUMP_abs               $A28E

; ============================================================
; sub $A2CA   (frame_off=-2, body @ $A2CF)
; ============================================================
  $A2CF  61                         PUSH_qimm   ; inline operand = 1
  $A2D0  63                         PUSH_qimm   ; inline operand = 3
  $A2D1  63                         PUSH_qimm   ; inline operand = 3
  $A2D2  8E 5C B3                   PUSH_imm2              $B35C
  $A2D5  8E E2 00                   PUSH_imm2              $00E2
  $A2D8  62                         PUSH_qimm   ; inline operand = 2
  $A2D9  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A2DD  2B                         STORE_quick   ; inline operand = 11
  $A2DE  0B                         LOADL_quick   ; inline operand = 11
  $A2DF  D7 EB A2                   JUMPT_abs              $A2EB
  $A2E2  61                         PUSH_qimm   ; inline operand = 1
  $A2E3  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A2E6  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A2EA  CF                         RETURN
 >$A2EB  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A2EE  77                         ADD_qimm   ; inline operand = 7
  $A2EF  D3                         BYTE_DEREF
  $A2F0  52                         LOADR_qimm   ; inline operand = 2
  $A2F1  DA                         AND
  $A2F2  D8 04 A3                   JUMPF_abs              $A304
  $A2F5  61                         PUSH_qimm   ; inline operand = 1
  $A2F6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A2F9  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A2FD  8D 13                      BYTE_PUSH_imm1         +19
  $A2FF  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A303  CF                         RETURN
 >$A304  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A307  8F 21                      BYTE_ADD_imm1          +33
  $A309  D3                         BYTE_DEREF
  $A30A  8C FF 00                   LOADR_imm2             $00FF
  $A30D  C1                         CMPNE
  $A30E  D8 20 A3                   JUMPF_abs              $A320
  $A311  61                         PUSH_qimm   ; inline operand = 1
  $A312  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A315  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A319  8D 14                      BYTE_PUSH_imm1         +20
  $A31B  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A31F  CF                         RETURN
 >$A320  61                         PUSH_qimm   ; inline operand = 1
  $A321  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A325  D8 29 A3                   JUMPF_abs              $A329
  $A328  CF                         RETURN
 >$A329  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A32C  3B                         PUSH_quick   ; inline operand = 11
  $A32D  E9 FD A1 02                CALL_abs_imm1          $A1FD (execute_threaten) {bytecode}, $02
  $A331  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $A334  CF                         RETURN

; ============================================================
; sub $A335   (frame_off=-1, body @ $A33A)
; ============================================================
  $A33A  AC 21 A0                   CALL_abs               $A021 (select_envoy_b6) {bytecode}
  $A33D  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A340  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A343  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A346  D7 4A A3                   JUMPT_abs              $A34A
  $A349  CF                         RETURN
 >$A34A  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A34D  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A351  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A354  3C                         PUSH_quick   ; inline operand = 12
  $A355  E9 5C 86 04                CALL_abs_imm1          $865C (score_develop_politics) {native}, $04
  $A359  B3                         PUSHL
  $A35A  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A35E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A361  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A364  60                         PUSH_qimm   ; inline operand = 0
  $A365  62                         PUSH_qimm   ; inline operand = 2
  $A366  8D 13                      BYTE_PUSH_imm1         +19
  $A368  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A36B  B3                         PUSHL
  $A36C  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A370  D7 74 A3                   JUMPT_abs              $A374
  $A373  CF                         RETURN
 >$A374  41                         LOADL_qimm   ; inline operand = 1
  $A375  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A378  0C                         LOADL_quick   ; inline operand = 12
  $A379  72                         ADD_qimm   ; inline operand = 2
  $A37A  B0                         DEREF
  $A37B  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A37E  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A381  A8 3E 7D                   STORE_abs              $7D3E (duel_champions)
  $A384  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A387  D8 8E A3                   JUMPF_abs              $A38E
  $A38A  40                         LOADL_qimm   ; inline operand = 0
  $A38B  D6 8F A3                   JUMP_abs               $A38F
 >$A38E  41                         LOADL_qimm   ; inline operand = 1
 >$A38F  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A392  8E 31 B2                   PUSH_imm2              $B231
  $A395  8E E3 00                   PUSH_imm2              $00E3
  $A398  62                         PUSH_qimm   ; inline operand = 2
  $A399  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A39D  8E 60 B3                   PUSH_imm2              $B360
  $A3A0  8E E3 00                   PUSH_imm2              $00E3
  $A3A3  62                         PUSH_qimm   ; inline operand = 2
  $A3A4  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A3A8  D8 AC A3                   JUMPF_abs              $A3AC
  $A3AB  CF                         RETURN
 >$A3AC  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A3AF  D9 02 00 00 00 BC A3 01 00 DD A3 0A ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A3BC 1=>$A3DD default=>$A40A
 >$A3BC  60                         PUSH_qimm   ; inline operand = 0
  $A3BD  0C                         LOADL_quick   ; inline operand = 12
  $A3BE  B0                         DEREF
  $A3BF  B3                         PUSHL
  $A3C0  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3C4  B3                         PUSHL
  $A3C5  8E 7A 7D                   PUSH_imm2              $7D7A
  $A3C8  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A3CC  8E E5 B9                   PUSH_imm2              $B9E5
  $A3CF  8E 7A 7D                   PUSH_imm2              $7D7A
  $A3D2  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A3D6  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A3D9  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A3DC  CF                         RETURN
 >$A3DD  8E 05 BA                   PUSH_imm2              $BA05
  $A3E0  8E 7A 7D                   PUSH_imm2              $7D7A
  $A3E3  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A3E7  60                         PUSH_qimm   ; inline operand = 0
  $A3E8  0C                         LOADL_quick   ; inline operand = 12
  $A3E9  B0                         DEREF
  $A3EA  B3                         PUSHL
  $A3EB  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3EF  B3                         PUSHL
  $A3F0  8E 7A 7D                   PUSH_imm2              $7D7A
  $A3F3  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A3F7  8E 17 BA                   PUSH_imm2              $BA17
  $A3FA  8E 7A 7D                   PUSH_imm2              $7D7A
  $A3FD  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A401  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A404  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A407  D6 DC A3                   JUMP_abs               $A3DC
 >$A40A  8E 4F B3                   PUSH_imm2              $B34F
  $A40D  8E E3 00                   PUSH_imm2              $00E3
  $A410  62                         PUSH_qimm   ; inline operand = 2
  $A411  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A415  D6 DC A3                   JUMP_abs               $A3DC

; ============================================================
; sub $A418   (frame_off=-6, body @ $A41D)
; ============================================================
  $A41D  3C                         PUSH_quick   ; inline operand = 12
  $A41E  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A422  D8 27 A4                   JUMPF_abs              $A427
  $A425  40                         LOADL_qimm   ; inline operand = 0
  $A426  CF                         RETURN
 >$A427  40                         LOADL_qimm   ; inline operand = 0
  $A428  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A42B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A42E  40                         LOADL_qimm   ; inline operand = 0
  $A42F  D6 82 A4                   JUMP_abs               $A482
 >$A432  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A435  B3                         PUSHL
  $A436  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A439  8E CD A8                   PUSH_imm2              $A8CD
  $A43C  8E E0 00                   PUSH_imm2              $00E0
  $A43F  62                         PUSH_qimm   ; inline operand = 2
  $A440  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A444  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A447  8C FF 00                   LOADR_imm2             $00FF
  $A44A  C1                         CMPNE
  $A44B  D8 7E A4                   JUMPF_abs              $A47E
  $A44E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A451  B3                         PUSHL
  $A452  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A456  2A                         STORE_quick   ; inline operand = 10
  $A457  3A                         PUSH_quick   ; inline operand = 10
  $A458  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A45C  D7 7E A4                   JUMPT_abs              $A47E
  $A45F  3A                         PUSH_quick   ; inline operand = 10
  $A460  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A463  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A467  D8 71 A4                   JUMPF_abs              $A471
  $A46A  41                         LOADL_qimm   ; inline operand = 1
  $A46B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A46E  D6 7E A4                   JUMP_abs               $A47E
 >$A471  3A                         PUSH_quick   ; inline operand = 10
  $A472  3C                         PUSH_quick   ; inline operand = 12
  $A473  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A477  D8 7E A4                   JUMPF_abs              $A47E
  $A47A  41                         LOADL_qimm   ; inline operand = 1
  $A47B  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$A47E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A481  D0                         INC
 >$A482  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A485  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A488  56                         LOADR_qimm   ; inline operand = 6
  $A489  C6                         UCMPLT
  $A48A  D7 32 A4                   JUMPT_abs              $A432
  $A48D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A490  D8 99 A4                   JUMPF_abs              $A499
  $A493  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A496  D7 9D A4                   JUMPT_abs              $A49D
 >$A499  40                         LOADL_qimm   ; inline operand = 0
  $A49A  D6 9E A4                   JUMP_abs               $A49E
 >$A49D  41                         LOADL_qimm   ; inline operand = 1
 >$A49E  CF                         RETURN

; ============================================================
; sub $A49F   (frame_off=-4, body @ $A4A4)
; ============================================================
  $A4A4  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A4A7  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A4AA  40                         LOADL_qimm   ; inline operand = 0
  $A4AB  2A                         STORE_quick   ; inline operand = 10
  $A4AC  D6 12 A5                   JUMP_abs               $A512
 >$A4AF  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A4B2  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A4B6  D7 E9 A4                   JUMPT_abs              $A4E9
  $A4B9  0C                         LOADL_quick   ; inline operand = 12
  $A4BA  72                         ADD_qimm   ; inline operand = 2
  $A4BB  B0                         DEREF
  $A4BC  B3                         PUSHL
  $A4BD  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A4C0  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A4C4  D7 E9 A4                   JUMPT_abs              $A4E9
  $A4C7  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A4CA  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A4CE  D7 E9 A4                   JUMPT_abs              $A4E9
  $A4D1  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A4D4  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A4D7  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $A4DB  D7 E9 A4                   JUMPT_abs              $A4E9
  $A4DE  0C                         LOADL_quick   ; inline operand = 12
  $A4DF  72                         ADD_qimm   ; inline operand = 2
  $A4E0  B0                         DEREF
  $A4E1  B3                         PUSHL
  $A4E2  E9 18 A4 02                CALL_abs_imm1          $A418 (officers_share_skill_province) {bytecode}, $02
  $A4E6  D7 F8 A4                   JUMPT_abs              $A4F8
 >$A4E9  8E BF 00                   PUSH_imm2              $00BF
  $A4EC  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A4EF  8F 11                      BYTE_ADD_imm1          +17
  $A4F1  B4                         POPR
  $A4F2  B3                         PUSHL
  $A4F3  D3                         BYTE_DEREF
  $A4F4  DA                         AND
  $A4F5  D6 03 A5                   JUMP_abs               $A503
 >$A4F8  8D 40                      BYTE_PUSH_imm1         +64
  $A4FA  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A4FD  8F 11                      BYTE_ADD_imm1          +17
  $A4FF  B4                         POPR
  $A500  B3                         PUSHL
  $A501  D3                         BYTE_DEREF
  $A502  DB                         OR
 >$A503  D4                         BYTE_POPSTORE
  $A504  0A                         LOADL_quick   ; inline operand = 10
  $A505  D0                         INC
  $A506  2A                         STORE_quick   ; inline operand = 10
  $A507  D1                         DEC
  $A508  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A50B  8F 19                      BYTE_ADD_imm1          +25
  $A50D  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A510  8F E7                      BYTE_ADD_imm1          -25
 >$A512  0A                         LOADL_quick   ; inline operand = 10
  $A513  8B 29                      BYTE_LOADR_imm1        +41
  $A515  C6                         UCMPLT
  $A516  D7 AF A4                   JUMPT_abs              $A4AF
  $A519  8E 2D BC                   PUSH_imm2              $BC2D
  $A51C  8E E0 00                   PUSH_imm2              $00E0
  $A51F  62                         PUSH_qimm   ; inline operand = 2
  $A520  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A524  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A527  8E 39 BA                   PUSH_imm2              $BA39 (msg_invade_which_province)
  $A52A  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A52E  61                         PUSH_qimm   ; inline operand = 1
  $A52F  8E A5 B8                   PUSH_imm2              $B8A5
  $A532  8E E0 00                   PUSH_imm2              $00E0
  $A535  62                         PUSH_qimm   ; inline operand = 2
  $A536  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A53A  2B                         STORE_quick   ; inline operand = 11
  $A53B  0B                         LOADL_quick   ; inline operand = 11
  $A53C  8B FF                      BYTE_LOADR_imm1        -1
  $A53E  C0                         CMPEQ
  $A53F  D8 44 A5                   JUMPF_abs              $A544
  $A542  40                         LOADL_qimm   ; inline operand = 0
  $A543  CF                         RETURN
 >$A544  0B                         LOADL_quick   ; inline operand = 11
  $A545  D1                         DEC
  $A546  2B                         STORE_quick   ; inline operand = 11
  $A547  B3                         PUSHL
  $A548  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A54C  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A54F  41                         LOADL_qimm   ; inline operand = 1
  $A550  CF                         RETURN

; ============================================================
; sub $A551   (frame_off=-3, body @ $A556)
; ============================================================
  $A556  AC 3A 8F                   CALL_abs               $8F3A (clear_stale_target) {native}
  $A559  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A55C  8F 1E                      BYTE_ADD_imm1          +30
  $A55E  D3                         BYTE_DEREF
  $A55F  8C FF 00                   LOADR_imm2             $00FF
  $A562  C1                         CMPNE
  $A563  D8 AA A5                   JUMPF_abs              $A5AA
  $A566  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A569  60                         PUSH_qimm   ; inline operand = 0
  $A56A  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A56D  8F 1E                      BYTE_ADD_imm1          +30
  $A56F  D3                         BYTE_DEREF
  $A570  8B 22                      BYTE_LOADR_imm1        +34
  $A572  B5                         MULT
  $A573  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $A576  BB                         ADD
  $A577  B0                         DEREF
  $A578  B3                         PUSHL
  $A579  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A57D  B3                         PUSHL
  $A57E  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A581  8F 1F                      BYTE_ADD_imm1          +31
  $A583  D3                         BYTE_DEREF
  $A584  D0                         INC
  $A585  B3                         PUSHL
  $A586  8E 50 BA                   PUSH_imm2              $BA50 (msg_we_ve_already_promised_to)
  $A589  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $A58D  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A590  D7 94 A5                   JUMPT_abs              $A594
  $A593  CF                         RETURN
 >$A594  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A597  8F 1E                      BYTE_ADD_imm1          +30
  $A599  B3                         PUSHL
  $A59A  8A FF 00                   LOADL_imm2             $00FF
  $A59D  D4                         BYTE_POPSTORE
  $A59E  8E F7 00                   PUSH_imm2              $00F7
  $A5A1  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A5A4  77                         ADD_qimm   ; inline operand = 7
  $A5A5  B4                         POPR
  $A5A6  B3                         PUSHL
  $A5A7  D3                         BYTE_DEREF
  $A5A8  DA                         AND
  $A5A9  D4                         BYTE_POPSTORE
 >$A5AA  60                         PUSH_qimm   ; inline operand = 0
  $A5AB  61                         PUSH_qimm   ; inline operand = 1
  $A5AC  64                         PUSH_qimm   ; inline operand = 4
  $A5AD  8E 5C B3                   PUSH_imm2              $B35C
  $A5B0  8E E2 00                   PUSH_imm2              $00E2
  $A5B3  62                         PUSH_qimm   ; inline operand = 2
  $A5B4  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A5B8  85 FD                      STORE_near             $FD
  $A5BA  61                         PUSH_qimm   ; inline operand = 1
  $A5BB  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A5BF  D8 C3 A5                   JUMPF_abs              $A5C3
  $A5C2  CF                         RETURN
 >$A5C3  81 FD                      LOADL_near             $FD
  $A5C5  D8 D1 A5                   JUMPF_abs              $A5D1
  $A5C8  87 FD                      PUSH_near              $FD
  $A5CA  E9 9F A4 02                CALL_abs_imm1          $A49F (highlight_alliance_targets) {bytecode}, $02
  $A5CE  D7 DA A5                   JUMPT_abs              $A5DA
 >$A5D1  61                         PUSH_qimm   ; inline operand = 1
  $A5D2  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A5D5  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A5D9  CF                         RETURN
 >$A5DA  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A5DD  87 FD                      PUSH_near              $FD
  $A5DF  E9 35 A3 02                CALL_abs_imm1          $A335 (execute_propose_alliance) {bytecode}, $02
  $A5E3  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $A5E6  CF                         RETURN

; ============================================================
; sub $A5E7   (frame_off=-1, body @ $A5EC)
; ============================================================
  $A5EC  AC 21 A0                   CALL_abs               $A021 (select_envoy_b6) {bytecode}
  $A5EF  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A5F2  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A5F5  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A5F8  D7 FC A5                   JUMPT_abs              $A5FC
  $A5FB  CF                         RETURN
 >$A5FC  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A5FF  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A603  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A606  3C                         PUSH_quick   ; inline operand = 12
  $A607  E9 93 86 04                CALL_abs_imm1          $8693 (score_appoint) {native}, $04
  $A60B  B3                         PUSHL
  $A60C  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A610  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A613  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A616  60                         PUSH_qimm   ; inline operand = 0
  $A617  62                         PUSH_qimm   ; inline operand = 2
  $A618  8D 15                      BYTE_PUSH_imm1         +21
  $A61A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A61D  B3                         PUSHL
  $A61E  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A622  D7 26 A6                   JUMPT_abs              $A626
  $A625  CF                         RETURN
 >$A626  40                         LOADL_qimm   ; inline operand = 0
  $A627  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A62A  0C                         LOADL_quick   ; inline operand = 12
  $A62B  72                         ADD_qimm   ; inline operand = 2
  $A62C  B0                         DEREF
  $A62D  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A630  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A633  D8 3A A6                   JUMPF_abs              $A63A
  $A636  40                         LOADL_qimm   ; inline operand = 0
  $A637  D6 3B A6                   JUMP_abs               $A63B
 >$A63A  41                         LOADL_qimm   ; inline operand = 1
 >$A63B  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A63E  8E 31 B2                   PUSH_imm2              $B231
  $A641  8E E3 00                   PUSH_imm2              $00E3
  $A644  62                         PUSH_qimm   ; inline operand = 2
  $A645  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A649  8E 60 B3                   PUSH_imm2              $B360
  $A64C  8E E3 00                   PUSH_imm2              $00E3
  $A64F  62                         PUSH_qimm   ; inline operand = 2
  $A650  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A654  D8 58 A6                   JUMPF_abs              $A658
  $A657  CF                         RETURN
 >$A658  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A65B  D9 02 00 00 00 68 A6 01 00 79 A6 A6 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A668 1=>$A679 default=>$A6A6
 >$A668  8E 98 BA                   PUSH_imm2              $BA98
  $A66B  8E 7A 7D                   PUSH_imm2              $7D7A
  $A66E  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A672  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A675  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A678  CF                         RETURN
 >$A679  8E BE BA                   PUSH_imm2              $BABE
  $A67C  8E 7A 7D                   PUSH_imm2              $7D7A
  $A67F  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A683  60                         PUSH_qimm   ; inline operand = 0
  $A684  0C                         LOADL_quick   ; inline operand = 12
  $A685  B0                         DEREF
  $A686  B3                         PUSHL
  $A687  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A68B  B3                         PUSHL
  $A68C  8E 7A 7D                   PUSH_imm2              $7D7A
  $A68F  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A693  8E D0 BA                   PUSH_imm2              $BAD0
  $A696  8E 7A 7D                   PUSH_imm2              $7D7A
  $A699  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A69D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A6A0  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A6A3  D6 78 A6                   JUMP_abs               $A678
 >$A6A6  8E 4F B3                   PUSH_imm2              $B34F
  $A6A9  8E E3 00                   PUSH_imm2              $00E3
  $A6AC  62                         PUSH_qimm   ; inline operand = 2
  $A6AD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A6B1  D6 78 A6                   JUMP_abs               $A678

; ============================================================
; sub $A6B4   (frame_off=-2, body @ $A6B9)
; ============================================================
  $A6B9  60                         PUSH_qimm   ; inline operand = 0
  $A6BA  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A6BE  D8 C2 A6                   JUMPF_abs              $A6C2
  $A6C1  CF                         RETURN
 >$A6C2  60                         PUSH_qimm   ; inline operand = 0
  $A6C3  62                         PUSH_qimm   ; inline operand = 2
  $A6C4  65                         PUSH_qimm   ; inline operand = 5
  $A6C5  8E 5C B3                   PUSH_imm2              $B35C
  $A6C8  8E E2 00                   PUSH_imm2              $00E2
  $A6CB  62                         PUSH_qimm   ; inline operand = 2
  $A6CC  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A6D0  2B                         STORE_quick   ; inline operand = 11
  $A6D1  0B                         LOADL_quick   ; inline operand = 11
  $A6D2  D7 DE A6                   JUMPT_abs              $A6DE
  $A6D5  61                         PUSH_qimm   ; inline operand = 1
  $A6D6  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A6D9  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A6DD  CF                         RETURN
 >$A6DE  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A6E1  3B                         PUSH_quick   ; inline operand = 11
  $A6E2  E9 E7 A5 02                CALL_abs_imm1          $A5E7 (execute_request_support) {bytecode}, $02
  $A6E6  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $A6E9  CF                         RETURN

; ============================================================
; sub $A6EA   (frame_off=-4, body @ $A6EF)
; ============================================================
  $A6EF  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A6F2  8C F0 00                   LOADR_imm2             $00F0
  $A6F5  DA                         AND
  $A6F6  54                         LOADR_qimm   ; inline operand = 4
  $A6F7  BE                         URSHIFT
  $A6F8  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A6FB  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $A6FE  5F                         LOADR_qimm   ; inline operand = 15
  $A6FF  DA                         AND
  $A700  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A703  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A706  D9 03 00 05 00 17 A7 06 00 36 A7 08 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 5=>$A717 6=>$A736 8=>$A74D default=>$A751
 >$A717  40                         LOADL_qimm   ; inline operand = 0
  $A718  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A71B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A71E  53                         LOADR_qimm   ; inline operand = 3
  $A71F  C1                         CMPNE
  $A720  D8 5F A7                   JUMPF_abs              $A75F
  $A723  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A726  72                         ADD_qimm   ; inline operand = 2
  $A727  B0                         DEREF
  $A728  B3                         PUSHL
  $A729  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A72D  D7 5F A7                   JUMPT_abs              $A75F
  $A730  60                         PUSH_qimm   ; inline operand = 0
  $A731  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A735  CF                         RETURN
 >$A736  41                         LOADL_qimm   ; inline operand = 1
  $A737  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A73A  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A73D  72                         ADD_qimm   ; inline operand = 2
  $A73E  B0                         DEREF
  $A73F  B3                         PUSHL
  $A740  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A744  D7 5F A7                   JUMPT_abs              $A75F
  $A747  60                         PUSH_qimm   ; inline operand = 0
  $A748  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A74C  CF                         RETURN
 >$A74D  AC 58 B7                   CALL_abs               $B758 (run_advisor_audience) {bytecode}
  $A750  CF                         RETURN
 >$A751  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A754  5C                         LOADR_qimm   ; inline operand = 12
  $A755  DA                         AND
  $A756  5C                         LOADR_qimm   ; inline operand = 12
  $A757  C0                         CMPEQ
  $A758  D8 5E A7                   JUMPF_abs              $A75E
  $A75B  AC 3F B8                   CALL_abs               $B83F (draw_province_detail) {bytecode}
 >$A75E  CF                         RETURN
 >$A75F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A762  D2                         LSHIFT1
  $A763  B3                         PUSHL
  $A764  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A767  5A                         LOADR_qimm   ; inline operand = 10
  $A768  B5                         MULT
  $A769  B4                         POPR
  $A76A  BB                         ADD
  $A76B  8C E9 BA                   LOADR_imm2             $BAE9
  $A76E  BB                         ADD
  $A76F  B0                         DEREF
  $A770  DD                         CALLPTR
  $A771  CF                         RETURN

; ============================================================
; sub $A772   (frame_off=+0, body @ $A777)
; ============================================================
  $A777  41                         LOADL_qimm   ; inline operand = 1
  $A778  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A77B  41                         LOADL_qimm   ; inline operand = 1
  $A77C  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A77F  6B                         PUSH_qimm   ; inline operand = 11
  $A780  60                         PUSH_qimm   ; inline operand = 0
  $A781  63                         PUSH_qimm   ; inline operand = 3
  $A782  61                         PUSH_qimm   ; inline operand = 1
  $A783  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A786  8E 75 BB                   PUSH_imm2              $BB75
  $A789  8E E0 00                   PUSH_imm2              $00E0
  $A78C  62                         PUSH_qimm   ; inline operand = 2
  $A78D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A791  B3                         PUSHL
  $A792  A0 0B 00                   BYTE_LOADL_far         $000B
  $A795  B3                         PUSHL
  $A796  8E 56 B3                   PUSH_imm2              $B356
  $A799  8E E0 00                   PUSH_imm2              $00E0
  $A79C  62                         PUSH_qimm   ; inline operand = 2
  $A79D  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A7A1  CF                         RETURN

; ============================================================
; sub $A7A2   (frame_off=-6, body @ $A7A7)
; ============================================================
  $A7A7  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A7AA  29                         STORE_quick   ; inline operand = 9
  $A7AB  40                         LOADL_qimm   ; inline operand = 0
  $A7AC  2A                         STORE_quick   ; inline operand = 10
  $A7AD  D6 E1 A7                   JUMP_abs               $A7E1
 >$A7B0  39                         PUSH_quick   ; inline operand = 9
  $A7B1  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $A7B5  D8 CC A7                   JUMPF_abs              $A7CC
  $A7B8  39                         PUSH_quick   ; inline operand = 9
  $A7B9  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $A7BD  D7 CC A7                   JUMPT_abs              $A7CC
  $A7C0  8D 40                      BYTE_PUSH_imm1         +64
  $A7C2  09                         LOADL_quick   ; inline operand = 9
  $A7C3  8F 11                      BYTE_ADD_imm1          +17
  $A7C5  B4                         POPR
  $A7C6  B3                         PUSHL
  $A7C7  D3                         BYTE_DEREF
  $A7C8  DB                         OR
  $A7C9  D6 D6 A7                   JUMP_abs               $A7D6
 >$A7CC  8E BF 00                   PUSH_imm2              $00BF
  $A7CF  09                         LOADL_quick   ; inline operand = 9
  $A7D0  8F 11                      BYTE_ADD_imm1          +17
  $A7D2  B4                         POPR
  $A7D3  B3                         PUSHL
  $A7D4  D3                         BYTE_DEREF
  $A7D5  DA                         AND
 >$A7D6  D4                         BYTE_POPSTORE
  $A7D7  0A                         LOADL_quick   ; inline operand = 10
  $A7D8  D0                         INC
  $A7D9  2A                         STORE_quick   ; inline operand = 10
  $A7DA  D1                         DEC
  $A7DB  09                         LOADL_quick   ; inline operand = 9
  $A7DC  8F 19                      BYTE_ADD_imm1          +25
  $A7DE  29                         STORE_quick   ; inline operand = 9
  $A7DF  8F E7                      BYTE_ADD_imm1          -25
 >$A7E1  0A                         LOADL_quick   ; inline operand = 10
  $A7E2  8B 29                      BYTE_LOADR_imm1        +41
  $A7E4  C6                         UCMPLT
  $A7E5  D7 B0 A7                   JUMPT_abs              $A7B0
  $A7E8  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A7EB  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A7EE  3C                         PUSH_quick   ; inline operand = 12
  $A7EF  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A7F3  61                         PUSH_qimm   ; inline operand = 1
  $A7F4  8E A5 B8                   PUSH_imm2              $B8A5
  $A7F7  8E E0 00                   PUSH_imm2              $00E0
  $A7FA  62                         PUSH_qimm   ; inline operand = 2
  $A7FB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A7FF  2B                         STORE_quick   ; inline operand = 11
  $A800  0B                         LOADL_quick   ; inline operand = 11
  $A801  8B FF                      BYTE_LOADR_imm1        -1
  $A803  C0                         CMPEQ
  $A804  D8 09 A8                   JUMPF_abs              $A809
  $A807  40                         LOADL_qimm   ; inline operand = 0
  $A808  CF                         RETURN
 >$A809  0B                         LOADL_quick   ; inline operand = 11
  $A80A  D1                         DEC
  $A80B  B3                         PUSHL
  $A80C  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A810  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $A813  41                         LOADL_qimm   ; inline operand = 1
  $A814  CF                         RETURN

; ============================================================
; sub $A815   (frame_off=-1, body @ $A81A)
; ============================================================
  $A81A  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A81D  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A820  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A823  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A827  B3                         PUSHL
  $A828  E9 33 84 06                CALL_abs_imm1          $8433 (score_attack) {native}, $06
  $A82C  B3                         PUSHL
  $A82D  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A831  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A834  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A837  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A83B  60                         PUSH_qimm   ; inline operand = 0
  $A83C  62                         PUSH_qimm   ; inline operand = 2
  $A83D  8D 17                      BYTE_PUSH_imm1         +23
  $A83F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A842  B3                         PUSHL
  $A843  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A847  D7 4B A8                   JUMPT_abs              $A84B
  $A84A  CF                         RETURN
 >$A84B  4B                         LOADL_qimm   ; inline operand = 11
  $A84C  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A84F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A852  D8 59 A8                   JUMPF_abs              $A859
  $A855  40                         LOADL_qimm   ; inline operand = 0
  $A856  D6 5A A8                   JUMP_abs               $A85A
 >$A859  41                         LOADL_qimm   ; inline operand = 1
 >$A85A  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A85D  8E 31 B2                   PUSH_imm2              $B231
  $A860  8E E3 00                   PUSH_imm2              $00E3
  $A863  62                         PUSH_qimm   ; inline operand = 2
  $A864  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A868  8E 60 B3                   PUSH_imm2              $B360
  $A86B  8E E3 00                   PUSH_imm2              $00E3
  $A86E  62                         PUSH_qimm   ; inline operand = 2
  $A86F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A873  D8 77 A8                   JUMPF_abs              $A877
  $A876  CF                         RETURN
 >$A877  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A87A  D9 02 00 00 00 87 A8 01 00 C8 A8 DB ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A887 1=>$A8C8 default=>$A8DB
 >$A887  8E 32 BB                   PUSH_imm2              $BB32
  $A88A  8E 7A 7D                   PUSH_imm2              $7D7A
  $A88D  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A891  60                         PUSH_qimm   ; inline operand = 0
  $A892  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A895  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A899  B0                         DEREF
  $A89A  B3                         PUSHL
  $A89B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A89F  B3                         PUSHL
  $A8A0  8E 7A 7D                   PUSH_imm2              $7D7A
  $A8A3  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A8A7  8E 3C BB                   PUSH_imm2              $BB3C
  $A8AA  8E 7A 7D                   PUSH_imm2              $7D7A
  $A8AD  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A8B1  60                         PUSH_qimm   ; inline operand = 0
  $A8B2  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A8B5  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A8B9  B3                         PUSHL
  $A8BA  8E 7A 7D                   PUSH_imm2              $7D7A
  $A8BD  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $A8C1  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A8C4  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$A8C7  CF                         RETURN
 >$A8C8  8E 54 BB                   PUSH_imm2              $BB54
  $A8CB  8E 7A 7D                   PUSH_imm2              $7D7A
  $A8CE  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A8D2  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $A8D5  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A8D8  D6 C7 A8                   JUMP_abs               $A8C7
 >$A8DB  8E 4F B3                   PUSH_imm2              $B34F
  $A8DE  8E E3 00                   PUSH_imm2              $00E3
  $A8E1  62                         PUSH_qimm   ; inline operand = 2
  $A8E2  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A8E6  D6 C7 A8                   JUMP_abs               $A8C7

; ============================================================
; sub $A8E9   (frame_off=-1, body @ $A8EE)
; ============================================================
  $A8EE  65                         PUSH_qimm   ; inline operand = 5
  $A8EF  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A8F2  8E 75 BB                   PUSH_imm2              $BB75
  $A8F5  8E E0 00                   PUSH_imm2              $00E0
  $A8F8  62                         PUSH_qimm   ; inline operand = 2
  $A8F9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A8FD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A900  D7 0B A9                   JUMPT_abs              $A90B
  $A903  8D 17                      BYTE_PUSH_imm1         +23
  $A905  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $A909  40                         LOADL_qimm   ; inline operand = 0
  $A90A  CF                         RETURN
 >$A90B  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A90E  41                         LOADL_qimm   ; inline operand = 1
  $A90F  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A912  89 80                      BYTE_LOADL_imm1        -128
  $A914  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A917  6C                         PUSH_qimm   ; inline operand = 12
  $A918  60                         PUSH_qimm   ; inline operand = 0
  $A919  60                         PUSH_qimm   ; inline operand = 0
  $A91A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A91D  B3                         PUSHL
  $A91E  60                         PUSH_qimm   ; inline operand = 0
  $A91F  8E 56 B3                   PUSH_imm2              $B356
  $A922  8E E0 00                   PUSH_imm2              $00E0
  $A925  62                         PUSH_qimm   ; inline operand = 2
  $A926  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $A92A  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $A92D  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A930  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $A933  D8 4D A9                   JUMPF_abs              $A94D
  $A936  61                         PUSH_qimm   ; inline operand = 1
  $A937  E9 72 A7 02                CALL_abs_imm1          $A772 (select_target_officer) {bytecode}, $02
  $A93B  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $A93E  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $A941  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $A944  D8 4D A9                   JUMPF_abs              $A94D
  $A947  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $A94A  AC 15 A8                   CALL_abs               $A815 (execute_incite_attack) {bytecode}
 >$A94D  41                         LOADL_qimm   ; inline operand = 1
  $A94E  CF                         RETURN

; ============================================================
; sub $A94F   (frame_off=-1, body @ $A954)
; ============================================================
  $A954  60                         PUSH_qimm   ; inline operand = 0
  $A955  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $A959  D8 5D A9                   JUMPF_abs              $A95D
  $A95C  CF                         RETURN
 >$A95D  AA 16 BB                   PUSH_abs               $BB16
  $A960  E9 A2 A7 02                CALL_abs_imm1          $A7A2 (highlight_foreign_pick) {bytecode}, $02
  $A964  D7 70 A9                   JUMPT_abs              $A970
  $A967  61                         PUSH_qimm   ; inline operand = 1
  $A968  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A96B  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $A96F  CF                         RETURN
 >$A970  AC E9 A8                   CALL_abs               $A8E9 (setup_incite_attack) {bytecode}
  $A973  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $A976  CF                         RETURN

; ============================================================
; sub $A977   (frame_off=-1, body @ $A97C)
; ============================================================
  $A97C  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A97F  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A982  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $A985  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A989  B3                         PUSHL
  $A98A  E9 A8 84 06                CALL_abs_imm1          $84A8 (score_recruit) {native}, $06
  $A98E  B3                         PUSHL
  $A98F  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $A993  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A996  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A999  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A99D  60                         PUSH_qimm   ; inline operand = 0
  $A99E  62                         PUSH_qimm   ; inline operand = 2
  $A99F  8D 19                      BYTE_PUSH_imm1         +25
  $A9A1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9A4  B3                         PUSHL
  $A9A5  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $A9A9  D7 AD A9                   JUMPT_abs              $A9AD
  $A9AC  CF                         RETURN
 >$A9AD  49                         LOADL_qimm   ; inline operand = 9
  $A9AE  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $A9B1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9B4  D8 BB A9                   JUMPF_abs              $A9BB
  $A9B7  40                         LOADL_qimm   ; inline operand = 0
  $A9B8  D6 BC A9                   JUMP_abs               $A9BC
 >$A9BB  41                         LOADL_qimm   ; inline operand = 1
 >$A9BC  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $A9BF  8E 31 B2                   PUSH_imm2              $B231
  $A9C2  8E E3 00                   PUSH_imm2              $00E3
  $A9C5  62                         PUSH_qimm   ; inline operand = 2
  $A9C6  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A9CA  8E 60 B3                   PUSH_imm2              $B360
  $A9CD  8E E3 00                   PUSH_imm2              $00E3
  $A9D0  62                         PUSH_qimm   ; inline operand = 2
  $A9D1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A9D5  D8 D9 A9                   JUMPF_abs              $A9D9
  $A9D8  CF                         RETURN
 >$A9D9  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A9DC  D9 02 00 00 00 E9 A9 01 00 14 AA 35 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A9E9 1=>$AA14 default=>$AA35
 >$A9E9  8E 7B BB                   PUSH_imm2              $BB7B
  $A9EC  8E 7A 7D                   PUSH_imm2              $7D7A
  $A9EF  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $A9F3  60                         PUSH_qimm   ; inline operand = 0
  $A9F4  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $A9F7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A9FB  B3                         PUSHL
  $A9FC  8E 7A 7D                   PUSH_imm2              $7D7A
  $A9FF  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AA03  8E 86 BB                   PUSH_imm2              $BB86
  $AA06  8E 7A 7D                   PUSH_imm2              $7D7A
  $AA09  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AA0D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AA10  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $AA13  CF                         RETURN
 >$AA14  60                         PUSH_qimm   ; inline operand = 0
  $AA15  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AA18  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AA1C  B3                         PUSHL
  $AA1D  8E 7A 7D                   PUSH_imm2              $7D7A
  $AA20  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AA24  8E 9F BB                   PUSH_imm2              $BB9F
  $AA27  8E 7A 7D                   PUSH_imm2              $7D7A
  $AA2A  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AA2E  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AA31  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $AA34  CF                         RETURN
 >$AA35  8E 4F B3                   PUSH_imm2              $B34F
  $AA38  8E E3 00                   PUSH_imm2              $00E3
  $AA3B  62                         PUSH_qimm   ; inline operand = 2
  $AA3C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AA40  CF                         RETURN

; ============================================================
; sub $AA41   (frame_off=-1, body @ $AA46)
; ============================================================
  $AA46  65                         PUSH_qimm   ; inline operand = 5
  $AA47  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AA4A  8E 75 BB                   PUSH_imm2              $BB75
  $AA4D  8E E0 00                   PUSH_imm2              $00E0
  $AA50  62                         PUSH_qimm   ; inline operand = 2
  $AA51  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AA55  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA58  D7 63 AA                   JUMPT_abs              $AA63
  $AA5B  8D 17                      BYTE_PUSH_imm1         +23
  $AA5D  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AA61  40                         LOADL_qimm   ; inline operand = 0
  $AA62  CF                         RETURN
 >$AA63  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $AA66  41                         LOADL_qimm   ; inline operand = 1
  $AA67  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AA6A  89 80                      BYTE_LOADL_imm1        -128
  $AA6C  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AA6F  6E                         PUSH_qimm   ; inline operand = 14
  $AA70  60                         PUSH_qimm   ; inline operand = 0
  $AA71  60                         PUSH_qimm   ; inline operand = 0
  $AA72  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA75  B3                         PUSHL
  $AA76  60                         PUSH_qimm   ; inline operand = 0
  $AA77  8E 56 B3                   PUSH_imm2              $B356
  $AA7A  8E E0 00                   PUSH_imm2              $00E0
  $AA7D  62                         PUSH_qimm   ; inline operand = 2
  $AA7E  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AA82  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $AA85  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AA88  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $AA8B  D8 A5 AA                   JUMPF_abs              $AAA5
  $AA8E  63                         PUSH_qimm   ; inline operand = 3
  $AA8F  E9 72 A7 02                CALL_abs_imm1          $A772 (select_target_officer) {bytecode}, $02
  $AA93  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AA96  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AA99  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AA9C  D8 A5 AA                   JUMPF_abs              $AAA5
  $AA9F  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $AAA2  AC 77 A9                   CALL_abs               $A977 (execute_lure_officer) {bytecode}
 >$AAA5  41                         LOADL_qimm   ; inline operand = 1
  $AAA6  CF                         RETURN

; ============================================================
; sub $AAA7   (frame_off=-1, body @ $AAAC)
; ============================================================
  $AAAC  60                         PUSH_qimm   ; inline operand = 0
  $AAAD  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $AAB1  D8 B5 AA                   JUMPF_abs              $AAB5
  $AAB4  CF                         RETURN
 >$AAB5  AA 16 BB                   PUSH_abs               $BB16
  $AAB8  E9 A2 A7 02                CALL_abs_imm1          $A7A2 (highlight_foreign_pick) {bytecode}, $02
  $AABC  D7 C8 AA                   JUMPT_abs              $AAC8
  $AABF  61                         PUSH_qimm   ; inline operand = 1
  $AAC0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AAC3  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AAC7  CF                         RETURN
 >$AAC8  AC 41 AA                   CALL_abs               $AA41 (setup_lure_officer) {bytecode}
  $AACB  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $AACE  CF                         RETURN

; ============================================================
; sub $AACF   (frame_off=-1, body @ $AAD4)
; ============================================================
  $AAD4  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AAD7  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AADA  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AADD  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AAE1  B3                         PUSHL
  $AAE2  E9 0B 85 06                CALL_abs_imm1          $850B (score_search) {native}, $06
  $AAE6  B3                         PUSHL
  $AAE7  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AAEB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AAEE  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AAF1  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AAF5  60                         PUSH_qimm   ; inline operand = 0
  $AAF6  62                         PUSH_qimm   ; inline operand = 2
  $AAF7  8D 1B                      BYTE_PUSH_imm1         +27
  $AAF9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AAFC  B3                         PUSHL
  $AAFD  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $AB01  D7 05 AB                   JUMPT_abs              $AB05
  $AB04  CF                         RETURN
 >$AB05  47                         LOADL_qimm   ; inline operand = 7
  $AB06  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $AB09  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB0C  D8 13 AB                   JUMPF_abs              $AB13
  $AB0F  40                         LOADL_qimm   ; inline operand = 0
  $AB10  D6 14 AB                   JUMP_abs               $AB14
 >$AB13  41                         LOADL_qimm   ; inline operand = 1
 >$AB14  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AB17  8E 31 B2                   PUSH_imm2              $B231
  $AB1A  8E E3 00                   PUSH_imm2              $00E3
  $AB1D  62                         PUSH_qimm   ; inline operand = 2
  $AB1E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB22  8E 60 B3                   PUSH_imm2              $B360
  $AB25  8E E3 00                   PUSH_imm2              $00E3
  $AB28  62                         PUSH_qimm   ; inline operand = 2
  $AB29  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AB2D  D8 31 AB                   JUMPF_abs              $AB31
  $AB30  CF                         RETURN
 >$AB31  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AB34  D9 02 00 00 00 41 AB 01 00 6C AB 97 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$AB41 1=>$AB6C default=>$AB97
 >$AB41  8E C1 BB                   PUSH_imm2              $BBC1
  $AB44  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB47  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AB4B  60                         PUSH_qimm   ; inline operand = 0
  $AB4C  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AB4F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB53  B3                         PUSHL
  $AB54  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB57  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AB5B  8E CC BB                   PUSH_imm2              $BBCC
  $AB5E  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB61  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AB65  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AB68  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $AB6B  CF                         RETURN
 >$AB6C  8E E1 BB                   PUSH_imm2              $BBE1
  $AB6F  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB72  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AB76  60                         PUSH_qimm   ; inline operand = 0
  $AB77  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AB7A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AB7E  B3                         PUSHL
  $AB7F  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB82  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AB86  8E EB BB                   PUSH_imm2              $BBEB
  $AB89  8E 7A 7D                   PUSH_imm2              $7D7A
  $AB8C  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AB90  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AB93  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $AB96  CF                         RETURN
 >$AB97  8E 4F B3                   PUSH_imm2              $B34F
  $AB9A  8E E3 00                   PUSH_imm2              $00E3
  $AB9D  62                         PUSH_qimm   ; inline operand = 2
  $AB9E  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ABA2  CF                         RETURN

; ============================================================
; sub $ABA3   (frame_off=-8, body @ $ABA8)
; ============================================================
  $ABA8  60                         PUSH_qimm   ; inline operand = 0
  $ABA9  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $ABAD  D8 B1 AB                   JUMPF_abs              $ABB1
  $ABB0  CF                         RETURN
 >$ABB1  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $ABB4  29                         STORE_quick   ; inline operand = 9
  $ABB5  40                         LOADL_qimm   ; inline operand = 0
  $ABB6  2A                         STORE_quick   ; inline operand = 10
  $ABB7  D6 F6 AB                   JUMP_abs               $ABF6
 >$ABBA  39                         PUSH_quick   ; inline operand = 9
  $ABBB  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $ABBF  D8 D5 AB                   JUMPF_abs              $ABD5
  $ABC2  09                         LOADL_quick   ; inline operand = 9
  $ABC3  72                         ADD_qimm   ; inline operand = 2
  $ABC4  B0                         DEREF
  $ABC5  B3                         PUSHL
  $ABC6  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $ABCA  D7 D5 AB                   JUMPT_abs              $ABD5
  $ABCD  39                         PUSH_quick   ; inline operand = 9
  $ABCE  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $ABD2  D8 E2 AB                   JUMPF_abs              $ABE2
 >$ABD5  8E BF 00                   PUSH_imm2              $00BF
  $ABD8  09                         LOADL_quick   ; inline operand = 9
  $ABD9  8F 11                      BYTE_ADD_imm1          +17
  $ABDB  B4                         POPR
  $ABDC  B3                         PUSHL
  $ABDD  D3                         BYTE_DEREF
  $ABDE  DA                         AND
  $ABDF  D6 EB AB                   JUMP_abs               $ABEB
 >$ABE2  8D 40                      BYTE_PUSH_imm1         +64
  $ABE4  09                         LOADL_quick   ; inline operand = 9
  $ABE5  8F 11                      BYTE_ADD_imm1          +17
  $ABE7  B4                         POPR
  $ABE8  B3                         PUSHL
  $ABE9  D3                         BYTE_DEREF
  $ABEA  DB                         OR
 >$ABEB  D4                         BYTE_POPSTORE
  $ABEC  0A                         LOADL_quick   ; inline operand = 10
  $ABED  D0                         INC
  $ABEE  2A                         STORE_quick   ; inline operand = 10
  $ABEF  D1                         DEC
  $ABF0  09                         LOADL_quick   ; inline operand = 9
  $ABF1  8F 19                      BYTE_ADD_imm1          +25
  $ABF3  29                         STORE_quick   ; inline operand = 9
  $ABF4  8F E7                      BYTE_ADD_imm1          -25
 >$ABF6  0A                         LOADL_quick   ; inline operand = 10
  $ABF7  8B 29                      BYTE_LOADR_imm1        +41
  $ABF9  C6                         UCMPLT
  $ABFA  D7 BA AB                   JUMPT_abs              $ABBA
  $ABFD  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $AC00  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AC03  8E FB BB                   PUSH_imm2              $BBFB (msg_approach_which_province_s_governor)
  $AC06  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
 >$AC0A  61                         PUSH_qimm   ; inline operand = 1
  $AC0B  8E A5 B8                   PUSH_imm2              $B8A5
  $AC0E  8E E0 00                   PUSH_imm2              $00E0
  $AC11  62                         PUSH_qimm   ; inline operand = 2
  $AC12  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AC16  2B                         STORE_quick   ; inline operand = 11
  $AC17  0B                         LOADL_quick   ; inline operand = 11
  $AC18  8B FF                      BYTE_LOADR_imm1        -1
  $AC1A  C0                         CMPEQ
  $AC1B  D8 27 AC                   JUMPF_abs              $AC27
  $AC1E  60                         PUSH_qimm   ; inline operand = 0
  $AC1F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AC22  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AC26  CF                         RETURN
 >$AC27  0B                         LOADL_quick   ; inline operand = 11
  $AC28  D1                         DEC
  $AC29  B3                         PUSHL
  $AC2A  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $AC2E  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $AC31  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $AC34  72                         ADD_qimm   ; inline operand = 2
  $AC35  B0                         DEREF
  $AC36  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $AC39  DE F8 FF                   LEAL_far               $FFF8
  $AC3C  B3                         PUSHL
  $AC3D  DE F9 FF                   LEAL_far               $FFF9
  $AC40  B3                         PUSHL
  $AC41  8E BA B9                   PUSH_imm2              $B9BA
  $AC44  8E E0 00                   PUSH_imm2              $00E0
  $AC47  62                         PUSH_qimm   ; inline operand = 2
  $AC48  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AC4C  64                         PUSH_qimm   ; inline operand = 4
  $AC4D  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AC50  B3                         PUSHL
  $AC51  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AC54  B3                         PUSHL
  $AC55  8E 6F AB                   PUSH_imm2              $AB6F
  $AC58  8E E0 00                   PUSH_imm2              $00E0
  $AC5B  62                         PUSH_qimm   ; inline operand = 2
  $AC5C  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AC60  61                         PUSH_qimm   ; inline operand = 1
  $AC61  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $AC64  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AC68  B3                         PUSHL
  $AC69  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AC6C  72                         ADD_qimm   ; inline operand = 2
  $AC6D  B3                         PUSHL
  $AC6E  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AC71  73                         ADD_qimm   ; inline operand = 3
  $AC72  B3                         PUSHL
  $AC73  8E 4E A2                   PUSH_imm2              $A24E
  $AC76  8E E0 00                   PUSH_imm2              $00E0
  $AC79  62                         PUSH_qimm   ; inline operand = 2
  $AC7A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $AC7E  DE F8 FF                   LEAL_far               $FFF8
  $AC81  B3                         PUSHL
  $AC82  DE F9 FF                   LEAL_far               $FFF9
  $AC85  B3                         PUSHL
  $AC86  8E BA B9                   PUSH_imm2              $B9BA
  $AC89  8E E0 00                   PUSH_imm2              $00E0
  $AC8C  62                         PUSH_qimm   ; inline operand = 2
  $AC8D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AC91  64                         PUSH_qimm   ; inline operand = 4
  $AC92  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AC95  B3                         PUSHL
  $AC96  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AC99  B3                         PUSHL
  $AC9A  8E 6F AB                   PUSH_imm2              $AB6F
  $AC9D  8E E0 00                   PUSH_imm2              $00E0
  $ACA0  62                         PUSH_qimm   ; inline operand = 2
  $ACA1  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $ACA5  61                         PUSH_qimm   ; inline operand = 1
  $ACA6  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $ACA9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACAD  B3                         PUSHL
  $ACAE  8E 1F BC                   PUSH_imm2              $BC1F (msg_ok)
  $ACB1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ACB5  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $ACB8  D8 DB AC                   JUMPF_abs              $ACDB
  $ACBB  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $ACBE  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $ACC1  63                         PUSH_qimm   ; inline operand = 3
  $ACC2  E9 72 A7 02                CALL_abs_imm1          $A772 (select_target_officer) {bytecode}, $02
  $ACC6  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $ACC9  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $ACCC  D7 E1 AC                   JUMPT_abs              $ACE1
  $ACCF  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $ACD2  61                         PUSH_qimm   ; inline operand = 1
  $ACD3  AA 2F 78                   PUSH_abs               $782F (active_record)
  $ACD6  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $ACDA  CF                         RETURN
 >$ACDB  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $ACDE  D6 0A AC                   JUMP_abs               $AC0A
 >$ACE1  8E C0 AF                   PUSH_imm2              $AFC0
  $ACE4  8E E0 00                   PUSH_imm2              $00E0
  $ACE7  62                         PUSH_qimm   ; inline operand = 2
  $ACE8  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ACEC  AC CF AA                   CALL_abs               $AACF (execute_spy) {bytecode}
  $ACEF  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $ACF2  CF                         RETURN

; ============================================================
; sub $ACF3   (frame_off=+0, body @ $ACF8)
; ============================================================
  $ACF8  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $ACFB  D9 02 00 00 00 08 AD 01 00 26 AD 46 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$AD08 1=>$AD26 default=>$AD46
 >$AD08  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD0B  D8 14 AD                   JUMPF_abs              $AD14
  $AD0E  8A 27 BC                   LOADL_imm2             $BC27
  $AD11  D6 17 AD                   JUMP_abs               $AD17
 >$AD14  8A 53 BC                   LOADL_imm2             $BC53
 >$AD17  B3                         PUSHL
  $AD18  8E 7A 7D                   PUSH_imm2              $7D7A
  $AD1B  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AD1F  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AD22  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$AD25  CF                         RETURN
 >$AD26  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD29  D8 32 AD                   JUMPF_abs              $AD32
  $AD2C  8A 79 BC                   LOADL_imm2             $BC79
  $AD2F  D6 35 AD                   JUMP_abs               $AD35
 >$AD32  8A A6 BC                   LOADL_imm2             $BCA6
 >$AD35  B3                         PUSHL
  $AD36  8E 7A 7D                   PUSH_imm2              $7D7A
  $AD39  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AD3D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AD40  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $AD43  D6 25 AD                   JUMP_abs               $AD25
 >$AD46  8E 4F B3                   PUSH_imm2              $B34F
  $AD49  8E E3 00                   PUSH_imm2              $00E3
  $AD4C  62                         PUSH_qimm   ; inline operand = 2
  $AD4D  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AD51  D6 25 AD                   JUMP_abs               $AD25

; ============================================================
; sub $AD54   (frame_off=+0, body @ $AD59)
; ============================================================
  $AD59  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $AD5C  D9 02 00 00 00 69 AD 01 00 95 AD B7 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$AD69 1=>$AD95 default=>$ADB7
 >$AD69  8E D5 BC                   PUSH_imm2              $BCD5
  $AD6C  8E 7A 7D                   PUSH_imm2              $7D7A
  $AD6F  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $AD73  60                         PUSH_qimm   ; inline operand = 0
  $AD74  0C                         LOADL_quick   ; inline operand = 12
  $AD75  B0                         DEREF
  $AD76  B3                         PUSHL
  $AD77  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AD7B  B3                         PUSHL
  $AD7C  8E 7A 7D                   PUSH_imm2              $7D7A
  $AD7F  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AD83  8E DF BC                   PUSH_imm2              $BCDF
  $AD86  8E 7A 7D                   PUSH_imm2              $7D7A
  $AD89  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $AD8D  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $AD90  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $AD93  41                         LOADL_qimm   ; inline operand = 1
  $AD94  CF                         RETURN
 >$AD95  60                         PUSH_qimm   ; inline operand = 0
  $AD96  0C                         LOADL_quick   ; inline operand = 12
  $AD97  B0                         DEREF
  $AD98  B3                         PUSHL
  $AD99  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AD9D  B3                         PUSHL
  $AD9E  8E 7A 7D                   PUSH_imm2              $7D7A
  $ADA1  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $ADA5  8E F7 BC                   PUSH_imm2              $BCF7
  $ADA8  8E 7A 7D                   PUSH_imm2              $7D7A
  $ADAB  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $ADAF  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $ADB2  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $ADB5  40                         LOADL_qimm   ; inline operand = 0
  $ADB6  CF                         RETURN
 >$ADB7  8E 4F B3                   PUSH_imm2              $B34F
  $ADBA  8E E3 00                   PUSH_imm2              $00E3
  $ADBD  62                         PUSH_qimm   ; inline operand = 2
  $ADBE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ADC2  40                         LOADL_qimm   ; inline operand = 0
  $ADC3  CF                         RETURN

; ============================================================
; sub $ADC4   (frame_off=+0, body @ $ADC9)
; ============================================================
  $ADC9  0C                         LOADL_quick   ; inline operand = 12
  $ADCA  B0                         DEREF
  $ADCB  A8 23 79                   STORE_abs              $7923
  $ADCE  41                         LOADL_qimm   ; inline operand = 1
  $ADCF  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $ADD2  8E FF 00                   PUSH_imm2              $00FF
  $ADD5  63                         PUSH_qimm   ; inline operand = 3
  $ADD6  63                         PUSH_qimm   ; inline operand = 3
  $ADD7  61                         PUSH_qimm   ; inline operand = 1
  $ADD8  AA 2F 78                   PUSH_abs               $782F (active_record)
  $ADDB  8E 75 BB                   PUSH_imm2              $BB75
  $ADDE  8E E0 00                   PUSH_imm2              $00E0
  $ADE1  62                         PUSH_qimm   ; inline operand = 2
  $ADE2  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $ADE6  B3                         PUSHL
  $ADE7  61                         PUSH_qimm   ; inline operand = 1
  $ADE8  8E 56 B3                   PUSH_imm2              $B356
  $ADEB  8E E0 00                   PUSH_imm2              $00E0
  $ADEE  62                         PUSH_qimm   ; inline operand = 2
  $ADEF  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $ADF3  CF                         RETURN

; ============================================================
; sub $ADF4   (frame_off=-6, body @ $ADF9)
; ============================================================
  $ADF9  41                         LOADL_qimm   ; inline operand = 1
  $ADFA  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $ADFD  3C                         PUSH_quick   ; inline operand = 12
  $ADFE  E9 C4 AD 02                CALL_abs_imm1          $ADC4 (select_alliance_officer) {bytecode}, $02
  $AE02  2B                         STORE_quick   ; inline operand = 11
  $AE03  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AE06  0B                         LOADL_quick   ; inline operand = 11
  $AE07  D7 0B AE                   JUMPT_abs              $AE0B
  $AE0A  CF                         RETURN
 >$AE0B  3B                         PUSH_quick   ; inline operand = 11
  $AE0C  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AE10  41                         LOADL_qimm   ; inline operand = 1
  $AE11  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AE14  3D                         PUSH_quick   ; inline operand = 13
  $AE15  E9 C4 AD 02                CALL_abs_imm1          $ADC4 (select_alliance_officer) {bytecode}, $02
  $AE19  2A                         STORE_quick   ; inline operand = 10
  $AE1A  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AE1D  0A                         LOADL_quick   ; inline operand = 10
  $AE1E  D7 2C AE                   JUMPT_abs              $AE2C
  $AE21  8E FE 00                   PUSH_imm2              $00FE
  $AE24  0B                         LOADL_quick   ; inline operand = 11
  $AE25  72                         ADD_qimm   ; inline operand = 2
  $AE26  B4                         POPR
  $AE27  B3                         PUSHL
  $AE28  D3                         BYTE_DEREF
  $AE29  DA                         AND
  $AE2A  D4                         BYTE_POPSTORE
  $AE2B  CF                         RETURN
 >$AE2C  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $AE2F  3A                         PUSH_quick   ; inline operand = 10
  $AE30  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AE34  3B                         PUSH_quick   ; inline operand = 11
  $AE35  3C                         PUSH_quick   ; inline operand = 12
  $AE36  E9 5C 85 04                CALL_abs_imm1          $855C (score_diplomacy) {native}, $04
  $AE3A  B3                         PUSHL
  $AE3B  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AE3F  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AE42  3A                         PUSH_quick   ; inline operand = 10
  $AE43  3D                         PUSH_quick   ; inline operand = 13
  $AE44  E9 5C 85 04                CALL_abs_imm1          $855C (score_diplomacy) {native}, $04
  $AE48  B3                         PUSHL
  $AE49  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AE4D  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AE50  60                         PUSH_qimm   ; inline operand = 0
  $AE51  62                         PUSH_qimm   ; inline operand = 2
  $AE52  8D 1D                      BYTE_PUSH_imm1         +29
  $AE54  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE57  D8 60 AE                   JUMPF_abs              $AE60
  $AE5A  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AE5D  D7 64 AE                   JUMPT_abs              $AE64
 >$AE60  40                         LOADL_qimm   ; inline operand = 0
  $AE61  D6 65 AE                   JUMP_abs               $AE65
 >$AE64  41                         LOADL_qimm   ; inline operand = 1
 >$AE65  B3                         PUSHL
  $AE66  E9 F6 8C 08                CALL_abs_imm1          $8CF6 (attempt_persuade) {native}, $08
  $AE6A  D7 6E AE                   JUMPT_abs              $AE6E
  $AE6D  CF                         RETURN
 >$AE6E  46                         LOADL_qimm   ; inline operand = 6
  $AE6F  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $AE72  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AE75  D8 7C AE                   JUMPF_abs              $AE7C
  $AE78  40                         LOADL_qimm   ; inline operand = 0
  $AE79  D6 7D AE                   JUMP_abs               $AE7D
 >$AE7C  41                         LOADL_qimm   ; inline operand = 1
 >$AE7D  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AE80  0B                         LOADL_quick   ; inline operand = 11
  $AE81  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AE84  0C                         LOADL_quick   ; inline operand = 12
  $AE85  72                         ADD_qimm   ; inline operand = 2
  $AE86  B0                         DEREF
  $AE87  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $AE8A  0D                         LOADL_quick   ; inline operand = 13
  $AE8B  A8 40 7D                   STORE_abs              $7D40 (diplo_target_ruler)
  $AE8E  8E 31 B2                   PUSH_imm2              $B231
  $AE91  8E E3 00                   PUSH_imm2              $00E3
  $AE94  62                         PUSH_qimm   ; inline operand = 2
  $AE95  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AE99  8E 60 B3                   PUSH_imm2              $B360
  $AE9C  8E E3 00                   PUSH_imm2              $00E3
  $AE9F  62                         PUSH_qimm   ; inline operand = 2
  $AEA0  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AEA4  D8 AB AE                   JUMPF_abs              $AEAB
  $AEA7  40                         LOADL_qimm   ; inline operand = 0
  $AEA8  D6 B0 AE                   JUMP_abs               $AEB0
 >$AEAB  3C                         PUSH_quick   ; inline operand = 12
  $AEAC  E9 54 AD 02                CALL_abs_imm1          $AD54 (draw_alliance_result2) {bytecode}, $02
 >$AEB0  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AEB3  AC 59 8E                   CALL_abs               $8E59 (is_alliance_pending) {native}
  $AEB6  D8 BA AE                   JUMPF_abs              $AEBA
  $AEB9  CF                         RETURN
 >$AEBA  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AEBD  D8 C4 AE                   JUMPF_abs              $AEC4
  $AEC0  40                         LOADL_qimm   ; inline operand = 0
  $AEC1  D6 C5 AE                   JUMP_abs               $AEC5
 >$AEC4  41                         LOADL_qimm   ; inline operand = 1
 >$AEC5  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AEC8  0A                         LOADL_quick   ; inline operand = 10
  $AEC9  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AECC  0D                         LOADL_quick   ; inline operand = 13
  $AECD  72                         ADD_qimm   ; inline operand = 2
  $AECE  B0                         DEREF
  $AECF  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $AED2  0C                         LOADL_quick   ; inline operand = 12
  $AED3  A8 40 7D                   STORE_abs              $7D40 (diplo_target_ruler)
  $AED6  8E 31 B2                   PUSH_imm2              $B231
  $AED9  8E E3 00                   PUSH_imm2              $00E3
  $AEDC  62                         PUSH_qimm   ; inline operand = 2
  $AEDD  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AEE1  8E 60 B3                   PUSH_imm2              $B360
  $AEE4  8E E3 00                   PUSH_imm2              $00E3
  $AEE7  62                         PUSH_qimm   ; inline operand = 2
  $AEE8  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $AEEC  D7 F8 AE                   JUMPT_abs              $AEF8
  $AEEF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEF2  B3                         PUSHL
  $AEF3  3D                         PUSH_quick   ; inline operand = 13
  $AEF4  E9 F3 AC 04                CALL_abs_imm1          $ACF3 (draw_alliance_result) {bytecode}, $04
 >$AEF8  CF                         RETURN

; ============================================================
; sub $AEF9   (frame_off=-6, body @ $AEFE)
; ============================================================
  $AEFE  AC E8 83                   CALL_abs               $83E8 (count_ruler_provinces) {native}
  $AF01  52                         LOADR_qimm   ; inline operand = 2
  $AF02  C6                         UCMPLT
  $AF03  D8 0C AF                   JUMPF_abs              $AF0C
  $AF06  61                         PUSH_qimm   ; inline operand = 1
  $AF07  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AF0B  CF                         RETURN
 >$AF0C  62                         PUSH_qimm   ; inline operand = 2
  $AF0D  61                         PUSH_qimm   ; inline operand = 1
  $AF0E  60                         PUSH_qimm   ; inline operand = 0
  $AF0F  67                         PUSH_qimm   ; inline operand = 7
  $AF10  8E 75 B4                   PUSH_imm2              $B475
  $AF13  8E E2 00                   PUSH_imm2              $00E2
  $AF16  62                         PUSH_qimm   ; inline operand = 2
  $AF17  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $AF1B  D7 27 AF                   JUMPT_abs              $AF27
  $AF1E  61                         PUSH_qimm   ; inline operand = 1
  $AF1F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AF22  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $AF26  CF                         RETURN
 >$AF27  40                         LOADL_qimm   ; inline operand = 0
  $AF28  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AF2B  40                         LOADL_qimm   ; inline operand = 0
  $AF2C  D6 5F AF                   JUMP_abs               $AF5F
 >$AF2F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF32  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $AF35  BB                         ADD
  $AF36  D3                         BYTE_DEREF
  $AF37  D8 5B AF                   JUMPF_abs              $AF5B
  $AF3A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AF3D  D8 4D AF                   JUMPF_abs              $AF4D
  $AF40  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF43  D2                         LSHIFT1
  $AF44  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $AF47  BB                         ADD
  $AF48  B0                         DEREF
  $AF49  29                         STORE_quick   ; inline operand = 9
  $AF4A  D6 6B AF                   JUMP_abs               $AF6B
 >$AF4D  41                         LOADL_qimm   ; inline operand = 1
  $AF4E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AF51  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF54  D2                         LSHIFT1
  $AF55  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $AF58  BB                         ADD
  $AF59  B0                         DEREF
  $AF5A  2A                         STORE_quick   ; inline operand = 10
 >$AF5B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF5E  D0                         INC
 >$AF5F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF62  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF65  8B 10                      BYTE_LOADR_imm1        +16
  $AF67  C6                         UCMPLT
  $AF68  D7 2F AF                   JUMPT_abs              $AF2F
 >$AF6B  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $AF6E  39                         PUSH_quick   ; inline operand = 9
  $AF6F  3A                         PUSH_quick   ; inline operand = 10
  $AF70  E9 F4 AD 04                CALL_abs_imm1          $ADF4 (execute_marriage_alliance) {bytecode}, $04
  $AF74  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $AF77  CF                         RETURN

; ============================================================
; sub $AF78   (frame_off=-8, body @ $AF7D)
; ============================================================
  $AF7D  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AF80  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AF84  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $AF87  A0 0B 00                   BYTE_LOADL_far         $000B
  $AF8A  D7 91 AF                   JUMPT_abs              $AF91
  $AF8D  45                         LOADL_qimm   ; inline operand = 5
  $AF8E  D6 92 AF                   JUMP_abs               $AF92
 >$AF91  42                         LOADL_qimm   ; inline operand = 2
 >$AF92  B3                         PUSHL
  $AF93  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AF96  8E 75 BB                   PUSH_imm2              $BB75
  $AF99  8E E0 00                   PUSH_imm2              $00E0
  $AF9C  62                         PUSH_qimm   ; inline operand = 2
  $AF9D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AFA1  40                         LOADL_qimm   ; inline operand = 0
  $AFA2  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $AFA5  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $AFA8  2B                         STORE_quick   ; inline operand = 11
  $AFA9  2A                         STORE_quick   ; inline operand = 10
  $AFAA  D6 DB AF                   JUMP_abs               $AFDB
 >$AFAD  A0 0B 00                   BYTE_LOADL_far         $000B
  $AFB0  51                         LOADR_qimm   ; inline operand = 1
  $AFB1  C0                         CMPEQ
  $AFB2  D8 BD AF                   JUMPF_abs              $AFBD
  $AFB5  09                         LOADL_quick   ; inline operand = 9
  $AFB6  72                         ADD_qimm   ; inline operand = 2
  $AFB7  D3                         BYTE_DEREF
  $AFB8  52                         LOADR_qimm   ; inline operand = 2
  $AFB9  DA                         AND
  $AFBA  D8 D8 AF                   JUMPF_abs              $AFD8
 >$AFBD  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $AFC0  B3                         PUSHL
  $AFC1  09                         LOADL_quick   ; inline operand = 9
  $AFC2  7A                         ADD_qimm   ; inline operand = 10
  $AFC3  D3                         BYTE_DEREF
  $AFC4  B4                         POPR
  $AFC5  C0                         CMPEQ
  $AFC6  D8 D8 AF                   JUMPF_abs              $AFD8
  $AFC9  0A                         LOADL_quick   ; inline operand = 10
  $AFCA  72                         ADD_qimm   ; inline operand = 2
  $AFCB  2A                         STORE_quick   ; inline operand = 10
  $AFCC  8F FE                      BYTE_ADD_imm1          -2
  $AFCE  B3                         PUSHL
  $AFCF  09                         LOADL_quick   ; inline operand = 9
  $AFD0  B1                         POPSTORE
  $AFD1  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AFD4  D0                         INC
  $AFD5  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$AFD8  0B                         LOADL_quick   ; inline operand = 11
  $AFD9  72                         ADD_qimm   ; inline operand = 2
  $AFDA  2B                         STORE_quick   ; inline operand = 11
 >$AFDB  0B                         LOADL_quick   ; inline operand = 11
  $AFDC  B0                         DEREF
  $AFDD  29                         STORE_quick   ; inline operand = 9
  $AFDE  D7 AD AF                   JUMPT_abs              $AFAD
  $AFE1  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AFE4  D2                         LSHIFT1
  $AFE5  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AFE8  BB                         ADD
  $AFE9  B3                         PUSHL
  $AFEA  40                         LOADL_qimm   ; inline operand = 0
  $AFEB  B1                         POPSTORE
  $AFEC  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $AFEF  CF                         RETURN

; ============================================================
; sub $AFF0   (frame_off=-3, body @ $AFF5)
; ============================================================
  $AFF5  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $AFF8  61                         PUSH_qimm   ; inline operand = 1
  $AFF9  E9 78 AF 02                CALL_abs_imm1          $AF78 (collect_captive_officers) {bytecode}, $02
  $AFFD  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B000  41                         LOADL_qimm   ; inline operand = 1
  $B001  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $B004  89 80                      BYTE_LOADL_imm1        -128
  $B006  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B009  6F                         PUSH_qimm   ; inline operand = 15
  $B00A  60                         PUSH_qimm   ; inline operand = 0
  $B00B  60                         PUSH_qimm   ; inline operand = 0
  $B00C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B00F  B3                         PUSHL
  $B010  60                         PUSH_qimm   ; inline operand = 0
  $B011  8E 56 B3                   PUSH_imm2              $B356
  $B014  8E E0 00                   PUSH_imm2              $00E0
  $B017  62                         PUSH_qimm   ; inline operand = 2
  $B018  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B01C  2B                         STORE_quick   ; inline operand = 11
  $B01D  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $B020  61                         PUSH_qimm   ; inline operand = 1
  $B021  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B024  E9 60 8C 04                CALL_abs_imm1          $8C60 (enter_province_screen) {native}, $04
  $B028  0B                         LOADL_quick   ; inline operand = 11
  $B029  D8 83 B0                   JUMPF_abs              $B083
  $B02C  3B                         PUSH_quick   ; inline operand = 11
  $B02D  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B031  0B                         LOADL_quick   ; inline operand = 11
  $B032  77                         ADD_qimm   ; inline operand = 7
  $B033  B3                         PUSHL
  $B034  0B                         LOADL_quick   ; inline operand = 11
  $B035  7A                         ADD_qimm   ; inline operand = 10
  $B036  D3                         BYTE_DEREF
  $B037  D4                         BYTE_POPSTORE
  $B038  0B                         LOADL_quick   ; inline operand = 11
  $B039  79                         ADD_qimm   ; inline operand = 9
  $B03A  B3                         PUSHL
  $B03B  0B                         LOADL_quick   ; inline operand = 11
  $B03C  7B                         ADD_qimm   ; inline operand = 11
  $B03D  D3                         BYTE_DEREF
  $B03E  D4                         BYTE_POPSTORE
  $B03F  3B                         PUSH_quick   ; inline operand = 11
  $B040  8E E2 A6                   PUSH_imm2              $A6E2
  $B043  8E E0 00                   PUSH_imm2              $00E0
  $B046  62                         PUSH_qimm   ; inline operand = 2
  $B047  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B04B  3B                         PUSH_quick   ; inline operand = 11
  $B04C  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B04F  8E 70 A6                   PUSH_imm2              $A670
  $B052  8E E0 00                   PUSH_imm2              $00E0
  $B055  62                         PUSH_qimm   ; inline operand = 2
  $B056  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B05A  3B                         PUSH_quick   ; inline operand = 11
  $B05B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B05E  8E 33 AA                   PUSH_imm2              $AA33
  $B061  8E E0 00                   PUSH_imm2              $00E0
  $B064  62                         PUSH_qimm   ; inline operand = 2
  $B065  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B069  0B                         LOADL_quick   ; inline operand = 11
  $B06A  78                         ADD_qimm   ; inline operand = 8
  $B06B  B3                         PUSHL
  $B06C  89 64                      BYTE_LOADL_imm1        +100
  $B06E  D4                         BYTE_POPSTORE
  $B06F  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B072  60                         PUSH_qimm   ; inline operand = 0
  $B073  3B                         PUSH_quick   ; inline operand = 11
  $B074  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B078  B3                         PUSHL
  $B079  8E 1B BD                   PUSH_imm2              $BD1B (msg_we_called_back)
  $B07C  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $B080  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$B083  41                         LOADL_qimm   ; inline operand = 1
  $B084  CF                         RETURN

; ============================================================
; sub $B085   (frame_off=-4, body @ $B08A)
; ============================================================
  $B08A  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B08D  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B090  40                         LOADL_qimm   ; inline operand = 0
  $B091  2A                         STORE_quick   ; inline operand = 10
  $B092  D6 C6 B0                   JUMP_abs               $B0C6
 >$B095  61                         PUSH_qimm   ; inline operand = 1
  $B096  E9 78 AF 02                CALL_abs_imm1          $AF78 (collect_captive_officers) {bytecode}, $02
  $B09A  D7 AC B0                   JUMPT_abs              $B0AC
  $B09D  8E BF 00                   PUSH_imm2              $00BF
  $B0A0  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B0A3  8F 11                      BYTE_ADD_imm1          +17
  $B0A5  B4                         POPR
  $B0A6  B3                         PUSHL
  $B0A7  D3                         BYTE_DEREF
  $B0A8  DA                         AND
  $B0A9  D6 B7 B0                   JUMP_abs               $B0B7
 >$B0AC  8D 40                      BYTE_PUSH_imm1         +64
  $B0AE  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B0B1  8F 11                      BYTE_ADD_imm1          +17
  $B0B3  B4                         POPR
  $B0B4  B3                         PUSHL
  $B0B5  D3                         BYTE_DEREF
  $B0B6  DB                         OR
 >$B0B7  D4                         BYTE_POPSTORE
  $B0B8  0A                         LOADL_quick   ; inline operand = 10
  $B0B9  D0                         INC
  $B0BA  2A                         STORE_quick   ; inline operand = 10
  $B0BB  D1                         DEC
  $B0BC  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B0BF  8F 19                      BYTE_ADD_imm1          +25
  $B0C1  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B0C4  8F E7                      BYTE_ADD_imm1          -25
 >$B0C6  0A                         LOADL_quick   ; inline operand = 10
  $B0C7  8B 29                      BYTE_LOADR_imm1        +41
  $B0C9  C6                         UCMPLT
  $B0CA  D7 95 B0                   JUMPT_abs              $B095
  $B0CD  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B0D0  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B0D3  AA FE BA                   PUSH_abs               $BAFE
  $B0D6  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B0DA  61                         PUSH_qimm   ; inline operand = 1
  $B0DB  8E A5 B8                   PUSH_imm2              $B8A5
  $B0DE  8E E0 00                   PUSH_imm2              $00E0
  $B0E1  62                         PUSH_qimm   ; inline operand = 2
  $B0E2  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B0E6  2B                         STORE_quick   ; inline operand = 11
  $B0E7  0B                         LOADL_quick   ; inline operand = 11
  $B0E8  8B FF                      BYTE_LOADR_imm1        -1
  $B0EA  C0                         CMPEQ
  $B0EB  D8 EF B0                   JUMPF_abs              $B0EF
  $B0EE  CF                         RETURN
 >$B0EF  0B                         LOADL_quick   ; inline operand = 11
  $B0F0  D1                         DEC
  $B0F1  B3                         PUSHL
  $B0F2  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B0F6  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B0F9  AC F0 AF                   CALL_abs               $AFF0 (execute_release_captive) {bytecode}
  $B0FC  CF                         RETURN

; ============================================================
; sub $B0FD   (frame_off=+0, body @ $B102)
; ============================================================
  $B102  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $B105  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B109  48                         LOADL_qimm   ; inline operand = 8
  $B10A  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $B10D  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B110  72                         ADD_qimm   ; inline operand = 2
  $B111  D3                         BYTE_DEREF
  $B112  52                         LOADR_qimm   ; inline operand = 2
  $B113  DA                         AND
  $B114  D8 2D B1                   JUMPF_abs              $B12D
  $B117  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B11A  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B11E  B3                         PUSHL
  $B11F  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B122  7A                         ADD_qimm   ; inline operand = 10
  $B123  D3                         BYTE_DEREF
  $B124  B4                         POPR
  $B125  C0                         CMPEQ
  $B126  D8 2D B1                   JUMPF_abs              $B12D
  $B129  40                         LOADL_qimm   ; inline operand = 0
  $B12A  D6 2E B1                   JUMP_abs               $B12E
 >$B12D  41                         LOADL_qimm   ; inline operand = 1
 >$B12E  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $B131  8E 31 B2                   PUSH_imm2              $B231
  $B134  8E E3 00                   PUSH_imm2              $00E3
  $B137  62                         PUSH_qimm   ; inline operand = 2
  $B138  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B13C  8E 60 B3                   PUSH_imm2              $B360
  $B13F  8E E3 00                   PUSH_imm2              $00E3
  $B142  62                         PUSH_qimm   ; inline operand = 2
  $B143  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B147  D8 4B B1                   JUMPF_abs              $B14B
  $B14A  CF                         RETURN
 >$B14B  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $B14E  D9 02 00 00 00 5B B1 01 00 6C B1 A5 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$B15B 1=>$B16C default=>$B1A5
 >$B15B  8E 2D BD                   PUSH_imm2              $BD2D
  $B15E  8E 7A 7D                   PUSH_imm2              $7D7A
  $B161  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $B165  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $B168  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$B16B  CF                         RETURN
 >$B16C  8E 56 BD                   PUSH_imm2              $BD56
  $B16F  8E 7A 7D                   PUSH_imm2              $7D7A
  $B172  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $B176  60                         PUSH_qimm   ; inline operand = 0
  $B177  AA 42 7D                   PUSH_abs               $7D42 (cmd_target_officer)
  $B17A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B17E  B3                         PUSHL
  $B17F  8E 7A 7D                   PUSH_imm2              $7D7A
  $B182  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B186  8E 67 BD                   PUSH_imm2              $BD67
  $B189  8E 7A 7D                   PUSH_imm2              $7D7A
  $B18C  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B190  AC 58 8A                   CALL_abs               $8A58 (draw_ruler_portrait_once) {native}
  $B193  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $B196  8E FD 00                   PUSH_imm2              $00FD
  $B199  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B19C  72                         ADD_qimm   ; inline operand = 2
  $B19D  B4                         POPR
  $B19E  B3                         PUSHL
  $B19F  D3                         BYTE_DEREF
  $B1A0  DA                         AND
  $B1A1  D4                         BYTE_POPSTORE
  $B1A2  D6 6B B1                   JUMP_abs               $B16B
 >$B1A5  8E 4F B3                   PUSH_imm2              $B34F
  $B1A8  8E E3 00                   PUSH_imm2              $00E3
  $B1AB  62                         PUSH_qimm   ; inline operand = 2
  $B1AC  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B1B0  D6 6B B1                   JUMP_abs               $B16B

; ============================================================
; sub $B1B3   (frame_off=+0, body @ $B1B8)
; ============================================================
  $B1B8  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B1BB  41                         LOADL_qimm   ; inline operand = 1
  $B1BC  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $B1BF  89 80                      BYTE_LOADL_imm1        -128
  $B1C1  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B1C4  8D 10                      BYTE_PUSH_imm1         +16
  $B1C6  60                         PUSH_qimm   ; inline operand = 0
  $B1C7  60                         PUSH_qimm   ; inline operand = 0
  $B1C8  A0 0B 00                   BYTE_LOADL_far         $000B
  $B1CB  B3                         PUSHL
  $B1CC  60                         PUSH_qimm   ; inline operand = 0
  $B1CD  8E 56 B3                   PUSH_imm2              $B356
  $B1D0  8E E0 00                   PUSH_imm2              $00E0
  $B1D3  62                         PUSH_qimm   ; inline operand = 2
  $B1D4  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B1D8  A8 42 7D                   STORE_abs              $7D42 (cmd_target_officer)
  $B1DB  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $B1DE  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $B1E1  D7 E5 B1                   JUMPT_abs              $B1E5
  $B1E4  CF                         RETURN
 >$B1E5  60                         PUSH_qimm   ; inline operand = 0
  $B1E6  E9 72 A7 02                CALL_abs_imm1          $A772 (select_target_officer) {bytecode}, $02
  $B1EA  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $B1ED  AC 24 97                   CALL_abs               $9724 (begin_screen_transition) {native}
  $B1F0  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B1F3  D7 F7 B1                   JUMPT_abs              $B1F7
  $B1F6  CF                         RETURN
 >$B1F7  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B1FA  AC FD B0                   CALL_abs               $B0FD (execute_return_officer) {bytecode}
  $B1FD  CF                         RETURN

; ============================================================
; sub $B1FE   (frame_off=-5, body @ $B203)
; ============================================================
  $B203  60                         PUSH_qimm   ; inline operand = 0
  $B204  E9 57 97 02                CALL_abs_imm1          $9757 (run_domestic_command) {native}, $02
  $B208  D8 0C B2                   JUMPF_abs              $B20C
  $B20B  CF                         RETURN
 >$B20C  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B20F  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B212  40                         LOADL_qimm   ; inline operand = 0
  $B213  2A                         STORE_quick   ; inline operand = 10
  $B214  D6 52 B2                   JUMP_abs               $B252
 >$B217  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B21A  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $B21E  D8 29 B2                   JUMPF_abs              $B229
  $B221  60                         PUSH_qimm   ; inline operand = 0
  $B222  E9 78 AF 02                CALL_abs_imm1          $AF78 (collect_captive_officers) {bytecode}, $02
  $B226  D7 38 B2                   JUMPT_abs              $B238
 >$B229  8E BF 00                   PUSH_imm2              $00BF
  $B22C  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B22F  8F 11                      BYTE_ADD_imm1          +17
  $B231  B4                         POPR
  $B232  B3                         PUSHL
  $B233  D3                         BYTE_DEREF
  $B234  DA                         AND
  $B235  D6 43 B2                   JUMP_abs               $B243
 >$B238  8D 40                      BYTE_PUSH_imm1         +64
  $B23A  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B23D  8F 11                      BYTE_ADD_imm1          +17
  $B23F  B4                         POPR
  $B240  B3                         PUSHL
  $B241  D3                         BYTE_DEREF
  $B242  DB                         OR
 >$B243  D4                         BYTE_POPSTORE
  $B244  0A                         LOADL_quick   ; inline operand = 10
  $B245  D0                         INC
  $B246  2A                         STORE_quick   ; inline operand = 10
  $B247  D1                         DEC
  $B248  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $B24B  8F 19                      BYTE_ADD_imm1          +25
  $B24D  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B250  8F E7                      BYTE_ADD_imm1          -25
 >$B252  0A                         LOADL_quick   ; inline operand = 10
  $B253  8B 29                      BYTE_LOADR_imm1        +41
  $B255  C6                         UCMPLT
  $B256  D7 17 B2                   JUMPT_abs              $B217
  $B259  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B25C  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B25F  AA FE BA                   PUSH_abs               $BAFE
  $B262  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B266  61                         PUSH_qimm   ; inline operand = 1
  $B267  8E A5 B8                   PUSH_imm2              $B8A5
  $B26A  8E E0 00                   PUSH_imm2              $00E0
  $B26D  62                         PUSH_qimm   ; inline operand = 2
  $B26E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B272  2B                         STORE_quick   ; inline operand = 11
  $B273  0B                         LOADL_quick   ; inline operand = 11
  $B274  8B FF                      BYTE_LOADR_imm1        -1
  $B276  C0                         CMPEQ
  $B277  D8 7B B2                   JUMPF_abs              $B27B
  $B27A  CF                         RETURN
 >$B27B  0B                         LOADL_quick   ; inline operand = 11
  $B27C  D1                         DEC
  $B27D  B3                         PUSHL
  $B27E  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $B282  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $B285  60                         PUSH_qimm   ; inline operand = 0
  $B286  E9 78 AF 02                CALL_abs_imm1          $AF78 (collect_captive_officers) {bytecode}, $02
  $B28A  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B28D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B290  B3                         PUSHL
  $B291  E9 B3 B1 02                CALL_abs_imm1          $B1B3 (setup_return_officer) {bytecode}, $02
  $B295  CF                         RETURN

; ============================================================
; sub $B296   (frame_off=-5, body @ $B29B)
; ============================================================
  $B29B  65                         PUSH_qimm   ; inline operand = 5
  $B29C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B29F  8E 75 BB                   PUSH_imm2              $BB75
  $B2A2  8E E0 00                   PUSH_imm2              $00E0
  $B2A5  62                         PUSH_qimm   ; inline operand = 2
  $B2A6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B2AA  40                         LOADL_qimm   ; inline operand = 0
  $B2AB  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B2AE  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $B2B1  2B                         STORE_quick   ; inline operand = 11
  $B2B2  2A                         STORE_quick   ; inline operand = 10
  $B2B3  D6 D3 B2                   JUMP_abs               $B2D3
 >$B2B6  0B                         LOADL_quick   ; inline operand = 11
  $B2B7  B0                         DEREF
  $B2B8  78                         ADD_qimm   ; inline operand = 8
  $B2B9  D3                         BYTE_DEREF
  $B2BA  8B 64                      BYTE_LOADR_imm1        +100
  $B2BC  C0                         CMPEQ
  $B2BD  D8 D0 B2                   JUMPF_abs              $B2D0
  $B2C0  0A                         LOADL_quick   ; inline operand = 10
  $B2C1  72                         ADD_qimm   ; inline operand = 2
  $B2C2  2A                         STORE_quick   ; inline operand = 10
  $B2C3  8F FE                      BYTE_ADD_imm1          -2
  $B2C5  B3                         PUSHL
  $B2C6  0B                         LOADL_quick   ; inline operand = 11
  $B2C7  B0                         DEREF
  $B2C8  B1                         POPSTORE
  $B2C9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B2CC  D0                         INC
  $B2CD  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B2D0  0B                         LOADL_quick   ; inline operand = 11
  $B2D1  72                         ADD_qimm   ; inline operand = 2
  $B2D2  2B                         STORE_quick   ; inline operand = 11
 >$B2D3  0B                         LOADL_quick   ; inline operand = 11
  $B2D4  B0                         DEREF
  $B2D5  D7 B6 B2                   JUMPT_abs              $B2B6
  $B2D8  3A                         PUSH_quick   ; inline operand = 10
  $B2D9  40                         LOADL_qimm   ; inline operand = 0
  $B2DA  B1                         POPSTORE
  $B2DB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B2DE  CF                         RETURN

; ============================================================
; sub $B2DF   (frame_off=-3, body @ $B2E4)
; ============================================================
  $B2E4  AC E8 83                   CALL_abs               $83E8 (count_ruler_provinces) {native}
  $B2E7  D8 F3 B2                   JUMPF_abs              $B2F3
  $B2EA  AC 96 B2                   CALL_abs               $B296 (collect_loyal_officers) {bytecode}
  $B2ED  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B2F0  D7 FA B2                   JUMPT_abs              $B2FA
 >$B2F3  61                         PUSH_qimm   ; inline operand = 1
  $B2F4  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B2F8  40                         LOADL_qimm   ; inline operand = 0
  $B2F9  CF                         RETURN
 >$B2FA  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $B2FD  41                         LOADL_qimm   ; inline operand = 1
  $B2FE  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $B301  89 80                      BYTE_LOADL_imm1        -128
  $B303  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B306  8D 11                      BYTE_PUSH_imm1         +17
  $B308  60                         PUSH_qimm   ; inline operand = 0
  $B309  63                         PUSH_qimm   ; inline operand = 3
  $B30A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B30D  B3                         PUSHL
  $B30E  64                         PUSH_qimm   ; inline operand = 4
  $B30F  8E 56 B3                   PUSH_imm2              $B356
  $B312  8E E0 00                   PUSH_imm2              $00E0
  $B315  62                         PUSH_qimm   ; inline operand = 2
  $B316  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $B31A  2B                         STORE_quick   ; inline operand = 11
  $B31B  3B                         PUSH_quick   ; inline operand = 11
  $B31C  E9 3C 97 02                CALL_abs_imm1          $973C (toggle_fullscreen) {native}, $02
  $B320  D8 25 B3                   JUMPF_abs              $B325
  $B323  41                         LOADL_qimm   ; inline operand = 1
  $B324  CF                         RETURN
 >$B325  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B328  8E 79 BD                   PUSH_imm2              $BD79 (msg_hide_this_general)
  $B32B  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B32F  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B332  D7 37 B3                   JUMPT_abs              $B337
  $B335  41                         LOADL_qimm   ; inline operand = 1
  $B336  CF                         RETURN
 >$B337  3B                         PUSH_quick   ; inline operand = 11
  $B338  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B33B  8E C1 AA                   PUSH_imm2              $AAC1
  $B33E  8E E0 00                   PUSH_imm2              $00E0
  $B341  62                         PUSH_qimm   ; inline operand = 2
  $B342  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B346  8E F7 00                   PUSH_imm2              $00F7
  $B349  0B                         LOADL_quick   ; inline operand = 11
  $B34A  72                         ADD_qimm   ; inline operand = 2
  $B34B  B4                         POPR
  $B34C  B3                         PUSHL
  $B34D  D3                         BYTE_DEREF
  $B34E  DA                         AND
  $B34F  D4                         BYTE_POPSTORE
  $B350  6F                         PUSH_qimm   ; inline operand = 15
  $B351  0B                         LOADL_quick   ; inline operand = 11
  $B352  73                         ADD_qimm   ; inline operand = 3
  $B353  B4                         POPR
  $B354  B3                         PUSHL
  $B355  D3                         BYTE_DEREF
  $B356  DA                         AND
  $B357  D4                         BYTE_POPSTORE
  $B358  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B35B  74                         ADD_qimm   ; inline operand = 4
  $B35C  B0                         DEREF
  $B35D  1B                         LOADR_quick   ; inline operand = 11
  $B35E  C0                         CMPEQ
  $B35F  D8 69 B3                   JUMPF_abs              $B369
  $B362  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B365  74                         ADD_qimm   ; inline operand = 4
  $B366  B3                         PUSHL
  $B367  40                         LOADL_qimm   ; inline operand = 0
  $B368  B1                         POPSTORE
 >$B369  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B36C  0B                         LOADL_quick   ; inline operand = 11
  $B36D  72                         ADD_qimm   ; inline operand = 2
  $B36E  D3                         BYTE_DEREF
  $B36F  52                         LOADR_qimm   ; inline operand = 2
  $B370  DA                         AND
  $B371  D8 A1 B3                   JUMPF_abs              $B3A1
  $B374  60                         PUSH_qimm   ; inline operand = 0
  $B375  3B                         PUSH_quick   ; inline operand = 11
  $B376  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B37A  B3                         PUSHL
  $B37B  8E 8C BD                   PUSH_imm2              $BD8C (msg_deserted_and_fled)
  $B37E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B382  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $B385  8E A4 BD                   PUSH_imm2              $BDA4 (msg_must_have_been_a_hidden)
  $B388  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B38C  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $B38F  3B                         PUSH_quick   ; inline operand = 11
  $B390  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B393  8E 84 A7                   PUSH_imm2              $A784
  $B396  8E E0 00                   PUSH_imm2              $00E0
  $B399  62                         PUSH_qimm   ; inline operand = 2
  $B39A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B39E  D6 D0 B3                   JUMP_abs               $B3D0
 >$B3A1  0B                         LOADL_quick   ; inline operand = 11
  $B3A2  7A                         ADD_qimm   ; inline operand = 10
  $B3A3  B3                         PUSHL
  $B3A4  0B                         LOADL_quick   ; inline operand = 11
  $B3A5  77                         ADD_qimm   ; inline operand = 7
  $B3A6  D3                         BYTE_DEREF
  $B3A7  D4                         BYTE_POPSTORE
  $B3A8  0B                         LOADL_quick   ; inline operand = 11
  $B3A9  7B                         ADD_qimm   ; inline operand = 11
  $B3AA  B3                         PUSHL
  $B3AB  0B                         LOADL_quick   ; inline operand = 11
  $B3AC  79                         ADD_qimm   ; inline operand = 9
  $B3AD  D3                         BYTE_DEREF
  $B3AE  D4                         BYTE_POPSTORE
  $B3AF  3B                         PUSH_quick   ; inline operand = 11
  $B3B0  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B3B3  8E 01 AA                   PUSH_imm2              $AA01
  $B3B6  8E E0 00                   PUSH_imm2              $00E0
  $B3B9  62                         PUSH_qimm   ; inline operand = 2
  $B3BA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B3BE  62                         PUSH_qimm   ; inline operand = 2
  $B3BF  0B                         LOADL_quick   ; inline operand = 11
  $B3C0  72                         ADD_qimm   ; inline operand = 2
  $B3C1  B4                         POPR
  $B3C2  B3                         PUSHL
  $B3C3  D3                         BYTE_DEREF
  $B3C4  DB                         OR
  $B3C5  D4                         BYTE_POPSTORE
  $B3C6  8E CA BD                   PUSH_imm2              $BDCA (msg_well_hidden)
  $B3C9  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B3CD  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
 >$B3D0  41                         LOADL_qimm   ; inline operand = 1
  $B3D1  CF                         RETURN

; ============================================================
; sub $B3D2   (frame_off=+0, body @ $B3D7)
; ============================================================
  $B3D7  8E D6 BD                   PUSH_imm2              $BDD6
  $B3DA  E9 A2 A7 02                CALL_abs_imm1          $A7A2 (highlight_foreign_pick) {bytecode}, $02
  $B3DE  D8 E4 B3                   JUMPF_abs              $B3E4
  $B3E1  AC DF B2                   CALL_abs               $B2DF (execute_send_defector) {bytecode}
 >$B3E4  CF                         RETURN

; ============================================================
; sub $B3E5   (frame_off=-2, body @ $B3EA)
; ============================================================
  $B3EA  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B3ED  8E E8 BD                   PUSH_imm2              $BDE8 (msg_select_which)
  $B3F0  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B3F4  8D 18                      BYTE_PUSH_imm1         +24
  $B3F6  68                         PUSH_qimm   ; inline operand = 8
  $B3F7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B3FB  8E F6 BD                   PUSH_imm2              $BDF6 (msg_1_hide_3_withdraw_2)
  $B3FE  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B402  61                         PUSH_qimm   ; inline operand = 1
  $B403  62                         PUSH_qimm   ; inline operand = 2
  $B404  61                         PUSH_qimm   ; inline operand = 1
  $B405  68                         PUSH_qimm   ; inline operand = 8
  $B406  8D 18                      BYTE_PUSH_imm1         +24
  $B408  67                         PUSH_qimm   ; inline operand = 7
  $B409  63                         PUSH_qimm   ; inline operand = 3
  $B40A  8E 13 BE                   PUSH_imm2              $BE13
  $B40D  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $B411  2B                         STORE_quick   ; inline operand = 11
  $B412  0B                         LOADL_quick   ; inline operand = 11
  $B413  8B FF                      BYTE_LOADR_imm1        -1
  $B415  C1                         CMPNE
  $B416  D8 22 B4                   JUMPF_abs              $B422
  $B419  0B                         LOADL_quick   ; inline operand = 11
  $B41A  D1                         DEC
  $B41B  D2                         LSHIFT1
  $B41C  8C E2 BD                   LOADR_imm2             $BDE2
  $B41F  BB                         ADD
  $B420  B0                         DEREF
  $B421  DD                         CALLPTR
 >$B422  AC 03 A0                   CALL_abs               $A003 (finish_diplomacy_command) {bytecode}
  $B425  CF                         RETURN

; ============================================================
; sub $B426   (frame_off=-5, body @ $B42B)
; ============================================================
  $B42B  DE FD FF                   LEAL_far               $FFFD
  $B42E  85 FB                      STORE_near             $FB
  $B430  A0 0B 00                   BYTE_LOADL_far         $000B
  $B433  59                         LOADR_qimm   ; inline operand = 9
  $B434  C8                         UCMPGT
  $B435  D8 47 B4                   JUMPF_abs              $B447
  $B438  81 FB                      LOADL_near             $FB
  $B43A  D0                         INC
  $B43B  85 FB                      STORE_near             $FB
  $B43D  D1                         DEC
  $B43E  B3                         PUSHL
  $B43F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B442  5A                         LOADR_qimm   ; inline operand = 10
  $B443  B8                         UDIV
  $B444  8F 30                      BYTE_ADD_imm1          +48
  $B446  D4                         BYTE_POPSTORE
 >$B447  81 FB                      LOADL_near             $FB
  $B449  D0                         INC
  $B44A  85 FB                      STORE_near             $FB
  $B44C  D1                         DEC
  $B44D  B3                         PUSHL
  $B44E  A0 0B 00                   BYTE_LOADL_far         $000B
  $B451  5A                         LOADR_qimm   ; inline operand = 10
  $B452  BA                         UMOD
  $B453  8F 30                      BYTE_ADD_imm1          +48
  $B455  D4                         BYTE_POPSTORE
  $B456  87 FB                      PUSH_near              $FB
  $B458  40                         LOADL_qimm   ; inline operand = 0
  $B459  D4                         BYTE_POPSTORE
  $B45A  DE FD FF                   LEAL_far               $FFFD
  $B45D  B3                         PUSHL
  $B45E  8E 7A 7D                   PUSH_imm2              $7D7A
  $B461  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B465  CF                         RETURN

; ============================================================
; sub $B466   (frame_off=-8, body @ $B46B)
; ============================================================
  $B46B  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B46E  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B472  2B                         STORE_quick   ; inline operand = 11
  $B473  3C                         PUSH_quick   ; inline operand = 12
  $B474  40                         LOADL_qimm   ; inline operand = 0
  $B475  D4                         BYTE_POPSTORE
  $B476  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $B479  D6 D2 B4                   JUMP_abs               $B4D2
 >$B47C  38                         PUSH_quick   ; inline operand = 8
  $B47D  E9 BA 8E 02                CALL_abs_imm1          $8EBA (is_foreign_officer) {native}, $02
  $B481  D8 D0 B4                   JUMPF_abs              $B4D0
  $B484  38                         PUSH_quick   ; inline operand = 8
  $B485  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B489  51                         LOADR_qimm   ; inline operand = 1
  $B48A  BE                         URSHIFT
  $B48B  2A                         STORE_quick   ; inline operand = 10
  $B48C  3C                         PUSH_quick   ; inline operand = 12
  $B48D  08                         LOADL_quick   ; inline operand = 8
  $B48E  7A                         ADD_qimm   ; inline operand = 10
  $B48F  B0                         DEREF
  $B490  B3                         PUSHL
  $B491  0A                         LOADL_quick   ; inline operand = 10
  $B492  B4                         POPR
  $B493  C8                         UCMPGT
  $B494  D8 9B B4                   JUMPF_abs              $B49B
  $B497  40                         LOADL_qimm   ; inline operand = 0
  $B498  D6 C6 B4                   JUMP_abs               $B4C6
 >$B49B  0A                         LOADL_quick   ; inline operand = 10
  $B49C  1B                         LOADR_quick   ; inline operand = 11
  $B49D  C8                         UCMPGT
  $B49E  D8 A5 B4                   JUMPF_abs              $B4A5
  $B4A1  41                         LOADL_qimm   ; inline operand = 1
  $B4A2  D6 C6 B4                   JUMP_abs               $B4C6
 >$B4A5  0B                         LOADL_quick   ; inline operand = 11
  $B4A6  56                         LOADR_qimm   ; inline operand = 6
  $B4A7  B8                         UDIV
  $B4A8  B3                         PUSHL
  $B4A9  0A                         LOADL_quick   ; inline operand = 10
  $B4AA  B4                         POPR
  $B4AB  C6                         UCMPLT
  $B4AC  D8 B3 B4                   JUMPF_abs              $B4B3
  $B4AF  42                         LOADL_qimm   ; inline operand = 2
  $B4B0  D6 C6 B4                   JUMP_abs               $B4C6
 >$B4B3  08                         LOADL_quick   ; inline operand = 8
  $B4B4  72                         ADD_qimm   ; inline operand = 2
  $B4B5  B0                         DEREF
  $B4B6  B3                         PUSHL
  $B4B7  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B4BB  8B 14                      BYTE_LOADR_imm1        +20
  $B4BD  C9                         UCMPGE
  $B4BE  D8 C5 B4                   JUMPF_abs              $B4C5
  $B4C1  43                         LOADL_qimm   ; inline operand = 3
  $B4C2  D6 C6 B4                   JUMP_abs               $B4C6
 >$B4C5  44                         LOADL_qimm   ; inline operand = 4
 >$B4C6  D4                         BYTE_POPSTORE
  $B4C7  0C                         LOADL_quick   ; inline operand = 12
  $B4C8  D3                         BYTE_DEREF
  $B4C9  54                         LOADR_qimm   ; inline operand = 4
  $B4CA  C1                         CMPNE
  $B4CB  D8 D0 B4                   JUMPF_abs              $B4D0
  $B4CE  08                         LOADL_quick   ; inline operand = 8
  $B4CF  CF                         RETURN
 >$B4D0  09                         LOADL_quick   ; inline operand = 9
  $B4D1  72                         ADD_qimm   ; inline operand = 2
 >$B4D2  29                         STORE_quick   ; inline operand = 9
  $B4D3  09                         LOADL_quick   ; inline operand = 9
  $B4D4  B0                         DEREF
  $B4D5  28                         STORE_quick   ; inline operand = 8
  $B4D6  D7 7C B4                   JUMPT_abs              $B47C
  $B4D9  40                         LOADL_qimm   ; inline operand = 0
  $B4DA  CF                         RETURN

; ============================================================
; sub $B4DB   (frame_off=-4, body @ $B4E0)
; ============================================================
 >$B4E0  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B4E3  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B4E6  BC                         SUB
  $B4E7  8B 22                      BYTE_LOADR_imm1        +34
  $B4E9  B8                         UDIV
  $B4EA  B3                         PUSHL
  $B4EB  8D 10                      BYTE_PUSH_imm1         +16
  $B4ED  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B4F1  2B                         STORE_quick   ; inline operand = 11
  $B4F2  B4                         POPR
  $B4F3  C1                         CMPNE
  $B4F4  D8 E0 B4                   JUMPF_abs              $B4E0
  $B4F7  0B                         LOADL_quick   ; inline operand = 11
  $B4F8  8B 22                      BYTE_LOADR_imm1        +34
  $B4FA  B5                         MULT
  $B4FB  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B4FE  BB                         ADD
  $B4FF  2A                         STORE_quick   ; inline operand = 10
  $B500  0A                         LOADL_quick   ; inline operand = 10
  $B501  B0                         DEREF
  $B502  D7 0A B5                   JUMPT_abs              $B50A
  $B505  40                         LOADL_qimm   ; inline operand = 0
  $B506  CF                         RETURN
  $B507  D6 E0 B4                   JUMP_abs               $B4E0
 >$B50A  0A                         LOADL_quick   ; inline operand = 10
  $B50B  74                         ADD_qimm   ; inline operand = 4
  $B50C  B0                         DEREF
  $B50D  D7 30 B5                   JUMPT_abs              $B530
  $B510  8E 14 BE                   PUSH_imm2              $BE14
  $B513  8E 7A 7D                   PUSH_imm2              $7D7A
  $B516  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B51A  60                         PUSH_qimm   ; inline operand = 0
  $B51B  0A                         LOADL_quick   ; inline operand = 10
  $B51C  B0                         DEREF
  $B51D  B3                         PUSHL
  $B51E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B522  B3                         PUSHL
  $B523  8E 7A 7D                   PUSH_imm2              $7D7A
  $B526  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B52A  8E 16 BE                   PUSH_imm2              $BE16
  $B52D  D6 5E B5                   JUMP_abs               $B55E
 >$B530  60                         PUSH_qimm   ; inline operand = 0
  $B531  0A                         LOADL_quick   ; inline operand = 10
  $B532  74                         ADD_qimm   ; inline operand = 4
  $B533  B0                         DEREF
  $B534  B3                         PUSHL
  $B535  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B539  B3                         PUSHL
  $B53A  8E 7A 7D                   PUSH_imm2              $7D7A
  $B53D  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B541  8E 42 BE                   PUSH_imm2              $BE42
  $B544  8E 7A 7D                   PUSH_imm2              $7D7A
  $B547  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B54B  60                         PUSH_qimm   ; inline operand = 0
  $B54C  0A                         LOADL_quick   ; inline operand = 10
  $B54D  B0                         DEREF
  $B54E  B3                         PUSHL
  $B54F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B553  B3                         PUSHL
  $B554  8E 7A 7D                   PUSH_imm2              $7D7A
  $B557  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B55B  8E 59 BE                   PUSH_imm2              $BE59
 >$B55E  8E 7A 7D                   PUSH_imm2              $7D7A
  $B561  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B565  41                         LOADL_qimm   ; inline operand = 1
  $B566  CF                         RETURN

; ============================================================
; sub $B567   (frame_off=+0, body @ $B56C)
; ============================================================
  $B56C  6E                         PUSH_qimm   ; inline operand = 14
  $B56D  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B571  7C                         ADD_qimm   ; inline operand = 12
  $B572  B3                         PUSHL
  $B573  E9 21 8A 02                CALL_abs_imm1          $8A21 (draw_banked_msg_string) {native}, $02
  $B577  41                         LOADL_qimm   ; inline operand = 1
  $B578  CF                         RETURN

; ============================================================
; sub $B579   (frame_off=-7, body @ $B57E)
; ============================================================
  $B57E  40                         LOADL_qimm   ; inline operand = 0
  $B57F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B582  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $B585  85 FB                      STORE_near             $FB
  $B587  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B58A  72                         ADD_qimm   ; inline operand = 2
  $B58B  D6 D4 B5                   JUMP_abs               $B5D4
 >$B58E  87 FD                      PUSH_near              $FD
  $B590  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B594  D7 D2 B5                   JUMPT_abs              $B5D2
  $B597  81 FD                      LOADL_near             $FD
  $B599  72                         ADD_qimm   ; inline operand = 2
  $B59A  D6 CA B5                   JUMP_abs               $B5CA
 >$B59D  87 F9                      PUSH_near              $F9
  $B59F  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B5A3  D7 C8 B5                   JUMPT_abs              $B5C8
  $B5A6  87 F9                      PUSH_near              $F9
  $B5A8  8E C4 B1                   PUSH_imm2              $B1C4
  $B5AB  8E F0 00                   PUSH_imm2              $00F0
  $B5AE  62                         PUSH_qimm   ; inline operand = 2
  $B5AF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B5B3  D8 C8 B5                   JUMPF_abs              $B5C8
  $B5B6  81 FB                      LOADL_near             $FB
  $B5B8  72                         ADD_qimm   ; inline operand = 2
  $B5B9  85 FB                      STORE_near             $FB
  $B5BB  8F FE                      BYTE_ADD_imm1          -2
  $B5BD  B3                         PUSHL
  $B5BE  81 F9                      LOADL_near             $F9
  $B5C0  B1                         POPSTORE
  $B5C1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B5C4  D0                         INC
  $B5C5  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$B5C8  81 F9                      LOADL_near             $F9
 >$B5CA  B0                         DEREF
  $B5CB  85 F9                      STORE_near             $F9
  $B5CD  81 F9                      LOADL_near             $F9
  $B5CF  D7 9D B5                   JUMPT_abs              $B59D
 >$B5D2  81 FD                      LOADL_near             $FD
 >$B5D4  B0                         DEREF
  $B5D5  85 FD                      STORE_near             $FD
  $B5D7  81 FD                      LOADL_near             $FD
  $B5D9  D7 8E B5                   JUMPT_abs              $B58E
  $B5DC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B5DF  CF                         RETURN

; ============================================================
; sub $B5E0   (frame_off=-1, body @ $B5E5)
; ============================================================
  $B5E5  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B5E8  74                         ADD_qimm   ; inline operand = 4
  $B5E9  B0                         DEREF
  $B5EA  72                         ADD_qimm   ; inline operand = 2
  $B5EB  D3                         BYTE_DEREF
  $B5EC  52                         LOADR_qimm   ; inline operand = 2
  $B5ED  DA                         AND
  $B5EE  D8 F3 B5                   JUMPF_abs              $B5F3
  $B5F1  40                         LOADL_qimm   ; inline operand = 0
  $B5F2  CF                         RETURN
 >$B5F3  AC 79 B5                   CALL_abs               $B579 (collect_advisor_candidates) {bytecode}
  $B5F6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B5F9  D8 2F B6                   JUMPF_abs              $B62F
  $B5FC  8E 6D BE                   PUSH_imm2              $BE6D
  $B5FF  8E 7A 7D                   PUSH_imm2              $7D7A
  $B602  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B606  60                         PUSH_qimm   ; inline operand = 0
  $B607  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B60A  B3                         PUSHL
  $B60B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B60F  D2                         LSHIFT1
  $B610  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B613  BB                         ADD
  $B614  B0                         DEREF
  $B615  B3                         PUSHL
  $B616  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B61A  B3                         PUSHL
  $B61B  8E 7A 7D                   PUSH_imm2              $7D7A
  $B61E  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B622  61                         PUSH_qimm   ; inline operand = 1
  $B623  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $B627  7A                         ADD_qimm   ; inline operand = 10
  $B628  B3                         PUSHL
  $B629  E9 21 8A 02                CALL_abs_imm1          $8A21 (draw_banked_msg_string) {native}, $02
  $B62D  41                         LOADL_qimm   ; inline operand = 1
  $B62E  CF                         RETURN
 >$B62F  40                         LOADL_qimm   ; inline operand = 0
  $B630  CF                         RETURN

; ============================================================
; sub $B631   (frame_off=-4, body @ $B636)
; ============================================================
  $B636  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B639  8E 09 A9                   PUSH_imm2              $A909
  $B63C  8E E0 00                   PUSH_imm2              $00E0
  $B63F  62                         PUSH_qimm   ; inline operand = 2
  $B640  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B644  DE FE FF                   LEAL_far               $FFFE
  $B647  B3                         PUSHL
  $B648  E9 66 B4 02                CALL_abs_imm1          $B466 (ai_pick_lure_officer) {bytecode}, $02
  $B64C  2A                         STORE_quick   ; inline operand = 10
  $B64D  D8 D0 B6                   JUMPF_abs              $B6D0
  $B650  62                         PUSH_qimm   ; inline operand = 2
  $B651  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B655  B3                         PUSHL
  $B656  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B659  D2                         LSHIFT1
  $B65A  B4                         POPR
  $B65B  BB                         ADD
  $B65C  72                         ADD_qimm   ; inline operand = 2
  $B65D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B660  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B663  58                         LOADR_qimm   ; inline operand = 8
  $B664  C0                         CMPEQ
  $B665  D8 72 B6                   JUMPF_abs              $B672
  $B668  8E 6F BE                   PUSH_imm2              $BE6F
  $B66B  8E 7A 7D                   PUSH_imm2              $7D7A
  $B66E  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$B672  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B675  52                         LOADR_qimm   ; inline operand = 2
  $B676  C0                         CMPEQ
  $B677  D7 82 B6                   JUMPT_abs              $B682
  $B67A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B67D  57                         LOADR_qimm   ; inline operand = 7
  $B67E  C0                         CMPEQ
  $B67F  D8 8C B6                   JUMPF_abs              $B68C
 >$B682  8E 90 BE                   PUSH_imm2              $BE90
  $B685  8E 7A 7D                   PUSH_imm2              $7D7A
  $B688  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$B68C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B68F  56                         LOADR_qimm   ; inline operand = 6
  $B690  C1                         CMPNE
  $B691  D8 A9 B6                   JUMPF_abs              $B6A9
  $B694  8E 92 BE                   PUSH_imm2              $BE92
  $B697  8E 7A 7D                   PUSH_imm2              $7D7A
  $B69A  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B69E  3A                         PUSH_quick   ; inline operand = 10
  $B69F  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B6A3  D0                         INC
  $B6A4  B3                         PUSHL
  $B6A5  E9 26 B4 02                CALL_abs_imm1          $B426 (draw_officer_number) {bytecode}, $02
 >$B6A9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B6AC  B3                         PUSHL
  $B6AD  E9 21 8A 02                CALL_abs_imm1          $8A21 (draw_banked_msg_string) {native}, $02
  $B6B1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B6B4  56                         LOADR_qimm   ; inline operand = 6
  $B6B5  C0                         CMPEQ
  $B6B6  D8 CE B6                   JUMPF_abs              $B6CE
  $B6B9  8E 9C BE                   PUSH_imm2              $BE9C
  $B6BC  8E 7A 7D                   PUSH_imm2              $7D7A
  $B6BF  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B6C3  3A                         PUSH_quick   ; inline operand = 10
  $B6C4  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B6C8  D0                         INC
  $B6C9  B3                         PUSHL
  $B6CA  E9 26 B4 02                CALL_abs_imm1          $B426 (draw_officer_number) {bytecode}, $02
 >$B6CE  41                         LOADL_qimm   ; inline operand = 1
  $B6CF  CF                         RETURN
 >$B6D0  40                         LOADL_qimm   ; inline operand = 0
  $B6D1  CF                         RETURN

; ============================================================
; sub $B6D2   (frame_off=+0, body @ $B6D7)
; ============================================================
  $B6D7  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B6DA  76                         ADD_qimm   ; inline operand = 6
  $B6DB  B0                         DEREF
  $B6DC  D8 E6 B6                   JUMPF_abs              $B6E6
  $B6DF  60                         PUSH_qimm   ; inline operand = 0
  $B6E0  E9 21 8A 02                CALL_abs_imm1          $8A21 (draw_banked_msg_string) {native}, $02
  $B6E4  41                         LOADL_qimm   ; inline operand = 1
  $B6E5  CF                         RETURN
 >$B6E6  40                         LOADL_qimm   ; inline operand = 0
  $B6E7  CF                         RETURN

; ============================================================
; sub $B6E8   (frame_off=-4, body @ $B6ED)
; ============================================================
  $B6ED  8A 07 78                   LOADL_imm2             $7807 (province_turn_order)
  $B6F0  D6 27 B7                   JUMP_abs               $B727
 >$B6F3  0B                         LOADL_quick   ; inline operand = 11
  $B6F4  B0                         DEREF
  $B6F5  B0                         DEREF
  $B6F6  D8 25 B7                   JUMPF_abs              $B725
  $B6F9  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B6FC  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B6FF  BC                         SUB
  $B700  8B 22                      BYTE_LOADR_imm1        +34
  $B702  B8                         UDIV
  $B703  B3                         PUSHL
  $B704  0B                         LOADL_quick   ; inline operand = 11
  $B705  B0                         DEREF
  $B706  79                         ADD_qimm   ; inline operand = 9
  $B707  D3                         BYTE_DEREF
  $B708  B4                         POPR
  $B709  C0                         CMPEQ
  $B70A  D8 25 B7                   JUMPF_abs              $B725
  $B70D  60                         PUSH_qimm   ; inline operand = 0
  $B70E  0B                         LOADL_quick   ; inline operand = 11
  $B70F  B0                         DEREF
  $B710  B0                         DEREF
  $B711  B3                         PUSHL
  $B712  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B716  B3                         PUSHL
  $B717  8E 7A 7D                   PUSH_imm2              $7D7A
  $B71A  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $B71E  61                         PUSH_qimm   ; inline operand = 1
  $B71F  E9 21 8A 02                CALL_abs_imm1          $8A21 (draw_banked_msg_string) {native}, $02
  $B723  41                         LOADL_qimm   ; inline operand = 1
  $B724  CF                         RETURN
 >$B725  0B                         LOADL_quick   ; inline operand = 11
  $B726  72                         ADD_qimm   ; inline operand = 2
 >$B727  2B                         STORE_quick   ; inline operand = 11
  $B728  0B                         LOADL_quick   ; inline operand = 11
  $B729  B0                         DEREF
  $B72A  D7 F3 B6                   JUMPT_abs              $B6F3
  $B72D  40                         LOADL_qimm   ; inline operand = 0
  $B72E  CF                         RETURN

; ============================================================
; sub $B72F   (frame_off=-1, body @ $B734)
; ============================================================
  $B734  66                         PUSH_qimm   ; inline operand = 6
  $B735  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B739  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B73C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B73F  D2                         LSHIFT1
  $B740  8C A6 BE                   LOADR_imm2             $BEA6
  $B743  BB                         ADD
  $B744  B0                         DEREF
  $B745  DD                         CALLPTR
  $B746  D8 4A B7                   JUMPF_abs              $B74A
  $B749  CF                         RETURN
 >$B74A  8E B2 BE                   PUSH_imm2              $BEB2
  $B74D  8E 7A 7D                   PUSH_imm2              $7D7A
  $B750  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $B754  AC 67 B5                   CALL_abs               $B567 (draw_random_flavor) {bytecode}
  $B757  CF                         RETURN

; ============================================================
; sub $B758   (frame_off=-3, body @ $B75D)
; ============================================================
  $B75D  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B760  74                         ADD_qimm   ; inline operand = 4
  $B761  B0                         DEREF
  $B762  2B                         STORE_quick   ; inline operand = 11
  $B763  0B                         LOADL_quick   ; inline operand = 11
  $B764  74                         ADD_qimm   ; inline operand = 4
  $B765  D3                         BYTE_DEREF
  $B766  B3                         PUSHL
  $B767  89 65                      BYTE_LOADL_imm1        +101
  $B769  B4                         POPR
  $B76A  BC                         SUB
  $B76B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B76E  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B771  77                         ADD_qimm   ; inline operand = 7
  $B772  D3                         BYTE_DEREF
  $B773  8B 20                      BYTE_LOADR_imm1        +32
  $B775  DA                         AND
  $B776  D7 C0 B7                   JUMPT_abs              $B7C0
  $B779  8D 20                      BYTE_PUSH_imm1         +32
  $B77B  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B77E  77                         ADD_qimm   ; inline operand = 7
  $B77F  B4                         POPR
  $B780  B3                         PUSHL
  $B781  D3                         BYTE_DEREF
  $B782  DB                         OR
  $B783  D4                         BYTE_POPSTORE
  $B784  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B787  B3                         PUSHL
  $B788  8D 1E                      BYTE_PUSH_imm1         +30
  $B78A  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B78E  B4                         POPR
  $B78F  C6                         UCMPLT
  $B790  D8 94 B7                   JUMPF_abs              $B794
  $B793  CF                         RETURN
 >$B794  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B797  8E B3 BE                   PUSH_imm2              $BEB3 (msg_summon_your_advisor)
  $B79A  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $B79E  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $B7A1  D7 A5 B7                   JUMPT_abs              $B7A5
  $B7A4  CF                         RETURN
 >$B7A5  8E C8 BE                   PUSH_imm2              $BEC8
  $B7A8  8E 7A 7D                   PUSH_imm2              $7D7A
  $B7AB  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $B7AF  AC 2F B7                   CALL_abs               $B72F (draw_random_advisor_topic) {bytecode}
  $B7B2  61                         PUSH_qimm   ; inline operand = 1
  $B7B3  3B                         PUSH_quick   ; inline operand = 11
  $B7B4  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B7B8  B3                         PUSHL
  $B7B9  E9 09 8A 02                CALL_abs_imm1          $8A09 (draw_portrait_msg) {native}, $02
  $B7BD  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
 >$B7C0  CF                         RETURN

; ============================================================
; sub $B7C1   (frame_off=-1, body @ $B7C6)
; ============================================================
  $B7C6  40                         LOADL_qimm   ; inline operand = 0
  $B7C7  D6 DC B7                   JUMP_abs               $B7DC
 >$B7CA  A5 15 79                   BYTE_LOADL_abs         $7915 (war_gauge_level)
  $B7CD  B3                         PUSHL
  $B7CE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B7D1  B4                         POPR
  $B7D2  BB                         ADD
  $B7D3  B3                         PUSHL
  $B7D4  E9 46 98 02                CALL_abs_imm1          $9846 (draw_gauge_segment) {native}, $02
  $B7D8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B7DB  D0                         INC
 >$B7DC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B7DF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B7E2  54                         LOADR_qimm   ; inline operand = 4
  $B7E3  C6                         UCMPLT
  $B7E4  D7 CA B7                   JUMPT_abs              $B7CA
  $B7E7  CF                         RETURN

; ============================================================
; sub $B7E8   (frame_off=-1, body @ $B7ED)
; ============================================================
  $B7ED  A0 0B 00                   BYTE_LOADL_far         $000B
  $B7F0  53                         LOADR_qimm   ; inline operand = 3
  $B7F1  C8                         UCMPGT
  $B7F2  D8 0C B8                   JUMPF_abs              $B80C
  $B7F5  8E F5 00                   PUSH_imm2              $00F5
  $B7F8  8E A6 B9                   PUSH_imm2              $B9A6
  $B7FB  A0 0B 00                   BYTE_LOADL_far         $000B
  $B7FE  8F FC                      BYTE_ADD_imm1          -4
  $B800  56                         LOADR_qimm   ; inline operand = 6
  $B801  B5                         MULT
  $B802  8C 76 B9                   LOADR_imm2             $B976
  $B805  BB                         ADD
  $B806  B3                         PUSHL
  $B807  62                         PUSH_qimm   ; inline operand = 2
  $B808  63                         PUSH_qimm   ; inline operand = 3
  $B809  D6 25 B8                   JUMP_abs               $B825
 >$B80C  8E F5 00                   PUSH_imm2              $00F5
  $B80F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B812  53                         LOADR_qimm   ; inline operand = 3
  $B813  BD                         LSHIFT
  $B814  8C 56 B9                   LOADR_imm2             $B956
  $B817  BB                         ADD
  $B818  B3                         PUSHL
  $B819  A0 0B 00                   BYTE_LOADL_far         $000B
  $B81C  53                         LOADR_qimm   ; inline operand = 3
  $B81D  BD                         LSHIFT
  $B81E  8C 36 B9                   LOADR_imm2             $B936
  $B821  BB                         ADD
  $B822  B3                         PUSHL
  $B823  62                         PUSH_qimm   ; inline operand = 2
  $B824  64                         PUSH_qimm   ; inline operand = 4
 >$B825  A0 0B 00                   BYTE_LOADL_far         $000B
  $B828  D2                         LSHIFT1
  $B829  8C CA BE                   LOADR_imm2             $BECA
  $B82C  BB                         ADD
  $B82D  D3                         BYTE_DEREF
  $B82E  B3                         PUSHL
  $B82F  A0 0B 00                   BYTE_LOADL_far         $000B
  $B832  D2                         LSHIFT1
  $B833  8C C9 BE                   LOADR_imm2             $BEC9
  $B836  BB                         ADD
  $B837  D3                         BYTE_DEREF
  $B838  B3                         PUSHL
  $B839  68                         PUSH_qimm   ; inline operand = 8
  $B83A  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $B83E  CF                         RETURN

; ============================================================
; sub $B83F   (frame_off=-28, body @ $B844)
; ============================================================
  $B844  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B847  8B 3F                      BYTE_LOADR_imm1        +63
  $B849  DA                         AND
  $B84A  8B 19                      BYTE_LOADR_imm1        +25
  $B84C  B5                         MULT
  $B84D  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B850  BB                         ADD
  $B851  2B                         STORE_quick   ; inline operand = 11
  $B852  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $B855  8C F0 00                   LOADR_imm2             $00F0
  $B858  DA                         AND
  $B859  D8 5F B8                   JUMPF_abs              $B85F
  $B85C  AC C1 B7                   CALL_abs               $B7C1 (draw_status_gauges) {bytecode}
 >$B85F  A5 82 7C                   BYTE_LOADL_abs         $7C82 (redraw_flags)
  $B862  5F                         LOADR_qimm   ; inline operand = 15
  $B863  DA                         AND
  $B864  D8 17 B9                   JUMPF_abs              $B917
  $B867  0B                         LOADL_quick   ; inline operand = 11
  $B868  7C                         ADD_qimm   ; inline operand = 12
  $B869  B0                         DEREF
  $B86A  85 E4                      STORE_near             $E4
  $B86C  0B                         LOADL_quick   ; inline operand = 11
  $B86D  78                         ADD_qimm   ; inline operand = 8
  $B86E  B0                         DEREF
  $B86F  85 E6                      STORE_near             $E6
  $B871  3B                         PUSH_quick   ; inline operand = 11
  $B872  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $B876  20                         STORE_quick   ; inline operand = 0
  $B877  0B                         LOADL_quick   ; inline operand = 11
  $B878  7A                         ADD_qimm   ; inline operand = 10
  $B879  B0                         DEREF
  $B87A  21                         STORE_quick   ; inline operand = 1
  $B87B  0B                         LOADL_quick   ; inline operand = 11
  $B87C  8F 15                      BYTE_ADD_imm1          +21
  $B87E  D3                         BYTE_DEREF
  $B87F  22                         STORE_quick   ; inline operand = 2
  $B880  0B                         LOADL_quick   ; inline operand = 11
  $B881  8F 14                      BYTE_ADD_imm1          +20
  $B883  D3                         BYTE_DEREF
  $B884  23                         STORE_quick   ; inline operand = 3
  $B885  0B                         LOADL_quick   ; inline operand = 11
  $B886  8F 16                      BYTE_ADD_imm1          +22
  $B888  D3                         BYTE_DEREF
  $B889  24                         STORE_quick   ; inline operand = 4
  $B88A  3B                         PUSH_quick   ; inline operand = 11
  $B88B  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B88F  D7 9C B8                   JUMPT_abs              $B89C
  $B892  3B                         PUSH_quick   ; inline operand = 11
  $B893  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B897  76                         ADD_qimm   ; inline operand = 6
  $B898  D3                         BYTE_DEREF
  $B899  D6 9D B8                   JUMP_abs               $B89D
 >$B89C  40                         LOADL_qimm   ; inline operand = 0
 >$B89D  25                         STORE_quick   ; inline operand = 5
  $B89E  0B                         LOADL_quick   ; inline operand = 11
  $B89F  72                         ADD_qimm   ; inline operand = 2
  $B8A0  B0                         DEREF
  $B8A1  B3                         PUSHL
  $B8A2  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B8A6  26                         STORE_quick   ; inline operand = 6
  $B8A7  0B                         LOADL_quick   ; inline operand = 11
  $B8A8  74                         ADD_qimm   ; inline operand = 4
  $B8A9  B0                         DEREF
  $B8AA  B3                         PUSHL
  $B8AB  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B8AF  27                         STORE_quick   ; inline operand = 7
  $B8B0  0B                         LOADL_quick   ; inline operand = 11
  $B8B1  8F 17                      BYTE_ADD_imm1          +23
  $B8B3  D3                         BYTE_DEREF
  $B8B4  28                         STORE_quick   ; inline operand = 8
  $B8B5  0B                         LOADL_quick   ; inline operand = 11
  $B8B6  8F 18                      BYTE_ADD_imm1          +24
  $B8B8  D3                         BYTE_DEREF
  $B8B9  29                         STORE_quick   ; inline operand = 9
  $B8BA  40                         LOADL_qimm   ; inline operand = 0
  $B8BB  D6 0C B9                   JUMP_abs               $B90C
 >$B8BE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8C1  53                         LOADR_qimm   ; inline operand = 3
  $B8C2  C8                         UCMPGT
  $B8C3  D8 CA B8                   JUMPF_abs              $B8CA
  $B8C6  43                         LOADL_qimm   ; inline operand = 3
  $B8C7  D6 CB B8                   JUMP_abs               $B8CB
 >$B8CA  45                         LOADL_qimm   ; inline operand = 5
 >$B8CB  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B8CE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8D1  B3                         PUSHL
  $B8D2  E9 E8 B7 02                CALL_abs_imm1          $B7E8 (draw_stat_icon_row) {bytecode}, $02
  $B8D6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8D9  D2                         LSHIFT1
  $B8DA  8C CA BE                   LOADR_imm2             $BECA
  $B8DD  BB                         ADD
  $B8DE  D3                         BYTE_DEREF
  $B8DF  B3                         PUSHL
  $B8E0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B8E3  B3                         PUSHL
  $B8E4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8E7  D2                         LSHIFT1
  $B8E8  8C C9 BE                   LOADR_imm2             $BEC9
  $B8EB  BB                         ADD
  $B8EC  D3                         BYTE_DEREF
  $B8ED  B4                         POPR
  $B8EE  BB                         ADD
  $B8EF  B3                         PUSHL
  $B8F0  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B8F4  DE E4 FF                   LEAL_far               $FFE4
  $B8F7  B3                         PUSHL
  $B8F8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B8FB  D2                         LSHIFT1
  $B8FC  B4                         POPR
  $B8FD  BB                         ADD
  $B8FE  B0                         DEREF
  $B8FF  B3                         PUSHL
  $B900  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B903  B3                         PUSHL
  $B904  E9 DE C6 04                CALL_abs_imm1          $C6DE (draw_framed_number) {bytecode}, $04
  $B908  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B90B  D0                         INC
 >$B90C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B90F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B912  5C                         LOADR_qimm   ; inline operand = 12
  $B913  C6                         UCMPLT
  $B914  D7 BE B8                   JUMPT_abs              $B8BE
 >$B917  40                         LOADL_qimm   ; inline operand = 0
  $B918  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $B91B  CF                         RETURN

