VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 2
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 2: found 58 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  61                         PUSH_qimm   ; inline operand = 1
  $A009  A4 07 7C                   LOADL_abs              $7C07 (conquest_target_prov)
  $A00C  B0                         DEREF
  $A00D  B3                         PUSHL
  $A00E  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A012  B3                         PUSHL
  $A013  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A017  8E 80 BB                   PUSH_imm2              $BB80 (msg_s_army_has_invaded_send)
  $A01A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A01E  CF                         RETURN

; ============================================================
; sub $A01F   (frame_off=+0, body @ $A024)
; ============================================================
  $A024  8E 9F BB                   PUSH_imm2              $BB9F (msg_switch_sides_when_we_invade)
  $A027  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A02B  CF                         RETURN

; ============================================================
; sub $A02C   (frame_off=+0, body @ $A031)
; ============================================================
  $A031  8E D0 BB                   PUSH_imm2              $BBD0 (msg_a_great_hero_like_you)
  $A034  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A038  CF                         RETURN

; ============================================================
; sub $A039   (frame_off=+0, body @ $A03E)
; ============================================================
  $A03E  61                         PUSH_qimm   ; inline operand = 1
  $A03F  A4 40 7D                   LOADL_abs              $7D40 (diplo_target_ruler)
  $A042  B0                         DEREF
  $A043  B3                         PUSHL
  $A044  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A048  B3                         PUSHL
  $A049  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A04D  8E FE BB                   PUSH_imm2              $BBFE (msg_may_attack_strike_first)
  $A050  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A054  CF                         RETURN

; ============================================================
; sub $A055   (frame_off=+0, body @ $A05A)
; ============================================================
  $A05A  8E 18 BC                   PUSH_imm2              $BC18 (msg_as_agreed_you_ll_switch)
  $A05D  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A061  CF                         RETURN

; ============================================================
; sub $A062   (frame_off=+0, body @ $A067)
; ============================================================
  $A067  8E 46 BC                   PUSH_imm2              $BC46 (msg_surrender_now_or_bear_the)
  $A06A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A06E  CF                         RETURN

; ============================================================
; sub $A06F   (frame_off=+0, body @ $A074)
; ============================================================
  $A074  8E 74 BC                   PUSH_imm2              $BC74 (msg_please_accept_our_gift_of)
  $A077  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A07B  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $A07E  8E 8F BC                   PUSH_imm2              $BC8F (msg_gold)
  $A081  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A085  CF                         RETURN

; ============================================================
; sub $A086   (frame_off=+0, body @ $A08B)
; ============================================================
  $A08B  8E 97 BC                   PUSH_imm2              $BC97 (msg_please_accept_our_princess_in)
  $A08E  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A092  CF                         RETURN

; ============================================================
; sub $A093   (frame_off=+0, body @ $A098)
; ============================================================
  $A098  8E BE BC                   PUSH_imm2              $BCBE (msg_let_s_launch_a_joint)
  $A09B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A09F  AA 3E 7D                   PUSH_abs               $7D3E (duel_champions)
  $A0A2  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $A0A6  D0                         INC
  $A0A7  B3                         PUSHL
  $A0A8  8E DE BC                   PUSH_imm2              $BCDE
  $A0AB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A0AF  CF                         RETURN

; ============================================================
; sub $A0B0   (frame_off=+0, body @ $A0B5)
; ============================================================
  $A0B5  8E EA BC                   PUSH_imm2              $BCEA (msg_let_s_ally_and_enjoy)
  $A0B8  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A0BC  CF                         RETURN

; ============================================================
; sub $A0BD   (frame_off=-52, body @ $A0C2)
; ============================================================
  $A0C2  62                         PUSH_qimm   ; inline operand = 2
  $A0C3  DE CC FF                   LEAL_far               $FFCC
  $A0C6  B3                         PUSHL
  $A0C7  A5 48 7D                   BYTE_LOADL_abs         $7D48 (reward_type)
  $A0CA  D2                         LSHIFT1
  $A0CB  8C 26 AC                   LOADR_imm2             $AC26
  $A0CE  BB                         ADD
  $A0CF  B3                         PUSHL
  $A0D0  8E F5 00                   PUSH_imm2              $00F5
  $A0D3  62                         PUSH_qimm   ; inline operand = 2
  $A0D4  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A0D8  8D 32                      BYTE_PUSH_imm1         +50
  $A0DA  DE CE FF                   LEAL_far               $FFCE
  $A0DD  B3                         PUSHL
  $A0DE  87 CC                      PUSH_near              $CC
  $A0E0  8E F5 00                   PUSH_imm2              $00F5
  $A0E3  62                         PUSH_qimm   ; inline operand = 2
  $A0E4  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A0E8  DE CE FF                   LEAL_far               $FFCE
  $A0EB  B3                         PUSHL
  $A0EC  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A0F0  CF                         RETURN

; ============================================================
; sub $A0F1   (frame_off=+0, body @ $A0F6)
; ============================================================
  $A0F6  63                         PUSH_qimm   ; inline operand = 3
  $A0F7  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $A0FB  D9 02 00 00 00 08 A1 01 00 0C A1 12 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A108 1=>$A10C default=>$A112
 >$A108  AC 2C A0                   CALL_abs               $A02C (draw_result_msg2) {bytecode}
 >$A10B  CF                         RETURN
 >$A10C  AC 55 A0                   CALL_abs               $A055 (draw_result_msg3) {bytecode}
  $A10F  D6 0B A1                   JUMP_abs               $A10B
 >$A112  AC 1F A0                   CALL_abs               $A01F (draw_result_msg1) {bytecode}
  $A115  D6 0B A1                   JUMP_abs               $A10B

; ============================================================
; sub $A118   (frame_off=-4, body @ $A11D)
; ============================================================
  $A11D  DE FC FF                   LEAL_far               $FFFC
  $A120  B3                         PUSHL
  $A121  DE FD FF                   LEAL_far               $FFFD
  $A124  B3                         PUSHL
  $A125  8E BA B9                   PUSH_imm2              $B9BA
  $A128  8E E0 00                   PUSH_imm2              $00E0
  $A12B  62                         PUSH_qimm   ; inline operand = 2
  $A12C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A130  64                         PUSH_qimm   ; inline operand = 4
  $A131  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A134  B3                         PUSHL
  $A135  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A138  B3                         PUSHL
  $A139  8E 6F AB                   PUSH_imm2              $AB6F
  $A13C  8E E0 00                   PUSH_imm2              $00E0
  $A13F  62                         PUSH_qimm   ; inline operand = 2
  $A140  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A144  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A147  57                         LOADR_qimm   ; inline operand = 7
  $A148  C9                         UCMPGE
  $A149  D8 5A A1                   JUMPF_abs              $A15A
  $A14C  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A14F  5B                         LOADR_qimm   ; inline operand = 11
  $A150  C7                         UCMPLE
  $A151  D8 5A A1                   JUMPF_abs              $A15A
  $A154  A4 42 7D                   LOADL_abs              $7D42 (cmd_target_officer)
  $A157  D6 5E A1                   JUMP_abs               $A15E
 >$A15A  A4 36 7D                   LOADL_abs              $7D36 (recruit_target_prov)
  $A15D  B0                         DEREF
 >$A15E  2B                         STORE_quick   ; inline operand = 11
  $A15F  60                         PUSH_qimm   ; inline operand = 0
  $A160  60                         PUSH_qimm   ; inline operand = 0
  $A161  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A165  62                         PUSH_qimm   ; inline operand = 2
  $A166  3B                         PUSH_quick   ; inline operand = 11
  $A167  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A16B  B3                         PUSHL
  $A16C  8E 34 BD                   PUSH_imm2              $BD34
  $A16F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A173  63                         PUSH_qimm   ; inline operand = 3
  $A174  3B                         PUSH_quick   ; inline operand = 11
  $A175  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A179  B3                         PUSHL
  $A17A  8E 38 BD                   PUSH_imm2              $BD38
  $A17D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A181  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A184  D0                         INC
  $A185  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $A188  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A18B  7B                         ADD_qimm   ; inline operand = 11
  $A18C  A8 92 7C                   STORE_abs              $7C92 (cursor_x_max)
  $A18F  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A192  D2                         LSHIFT1
  $A193  8C 1C BD                   LOADR_imm2             $BD1C (result_msg_handlers)
  $A196  BB                         ADD
  $A197  B0                         DEREF
  $A198  DD                         CALLPTR
  $A199  42                         LOADL_qimm   ; inline operand = 2
  $A19A  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $A19D  89 1D                      BYTE_LOADL_imm1        +29
  $A19F  A8 92 7C                   STORE_abs              $7C92 (cursor_x_max)
  $A1A2  CF                         RETURN

; ============================================================
; sub $A1A3   (frame_off=-4, body @ $A1A8)
; ============================================================
  $A1A8  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A1AB  2B                         STORE_quick   ; inline operand = 11
  $A1AC  40                         LOADL_qimm   ; inline operand = 0
  $A1AD  2A                         STORE_quick   ; inline operand = 10
  $A1AE  D6 E7 A1                   JUMP_abs               $A1E7
 >$A1B1  3B                         PUSH_quick   ; inline operand = 11
  $A1B2  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A1B6  A6 36 7D                   LOADR_abs              $7D36 (recruit_target_prov)
  $A1B9  C0                         CMPEQ
  $A1BA  D8 D2 A1                   JUMPF_abs              $A1D2
  $A1BD  60                         PUSH_qimm   ; inline operand = 0
  $A1BE  3B                         PUSH_quick   ; inline operand = 11
  $A1BF  E9 3F 96 04                CALL_abs_imm1          $963F (is_valid_recruit_province) {native}, $04
  $A1C3  D8 D2 A1                   JUMPF_abs              $A1D2
  $A1C6  8D 40                      BYTE_PUSH_imm1         +64
  $A1C8  0B                         LOADL_quick   ; inline operand = 11
  $A1C9  8F 11                      BYTE_ADD_imm1          +17
  $A1CB  B4                         POPR
  $A1CC  B3                         PUSHL
  $A1CD  D3                         BYTE_DEREF
  $A1CE  DB                         OR
  $A1CF  D6 DC A1                   JUMP_abs               $A1DC
 >$A1D2  8E BF 00                   PUSH_imm2              $00BF
  $A1D5  0B                         LOADL_quick   ; inline operand = 11
  $A1D6  8F 11                      BYTE_ADD_imm1          +17
  $A1D8  B4                         POPR
  $A1D9  B3                         PUSHL
  $A1DA  D3                         BYTE_DEREF
  $A1DB  DA                         AND
 >$A1DC  D4                         BYTE_POPSTORE
  $A1DD  0A                         LOADL_quick   ; inline operand = 10
  $A1DE  D0                         INC
  $A1DF  2A                         STORE_quick   ; inline operand = 10
  $A1E0  D1                         DEC
  $A1E1  0B                         LOADL_quick   ; inline operand = 11
  $A1E2  8F 19                      BYTE_ADD_imm1          +25
  $A1E4  2B                         STORE_quick   ; inline operand = 11
  $A1E5  8F E7                      BYTE_ADD_imm1          -25
 >$A1E7  0A                         LOADL_quick   ; inline operand = 10
  $A1E8  8B 29                      BYTE_LOADR_imm1        +41
  $A1EA  C6                         UCMPLT
  $A1EB  D7 B1 A1                   JUMPT_abs              $A1B1
  $A1EE  CF                         RETURN

; ============================================================
; sub $A1EF   (frame_off=-5, body @ $A1F4)
; ============================================================
  $A1F4  A4 36 7D                   LOADL_abs              $7D36 (recruit_target_prov)
  $A1F7  72                         ADD_qimm   ; inline operand = 2
  $A1F8  B0                         DEREF
  $A1F9  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A1FC  40                         LOADL_qimm   ; inline operand = 0
  $A1FD  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A200  AC A3 A1                   CALL_abs               $A1A3 (highlight_recruit_targets) {bytecode}
 >$A203  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A206  8E 3D BD                   PUSH_imm2              $BD3D (msg_send_reinforcements_from_where)
  $A209  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A20D  61                         PUSH_qimm   ; inline operand = 1
  $A20E  8E A5 B8                   PUSH_imm2              $B8A5
  $A211  8E E0 00                   PUSH_imm2              $00E0
  $A214  62                         PUSH_qimm   ; inline operand = 2
  $A215  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A219  2B                         STORE_quick   ; inline operand = 11
  $A21A  0B                         LOADL_quick   ; inline operand = 11
  $A21B  8B FF                      BYTE_LOADR_imm1        -1
  $A21D  C0                         CMPEQ
  $A21E  D8 53 A2                   JUMPF_abs              $A253
  $A221  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A224  8E 5D BD                   PUSH_imm2              $BD5D (msg_cancel)
  $A227  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A22B  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $A22E  D8 03 A2                   JUMPF_abs              $A203
 >$A231  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A234  D7 4B A2                   JUMPT_abs              $A24B
  $A237  8D FB                      BYTE_PUSH_imm1         -5
  $A239  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $A23C  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $A240  65                         PUSH_qimm   ; inline operand = 5
  $A241  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $A244  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A247  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
 >$A24B  40                         LOADL_qimm   ; inline operand = 0
  $A24C  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A24F  8A FF 00                   LOADL_imm2             $00FF
  $A252  CF                         RETURN
 >$A253  0B                         LOADL_quick   ; inline operand = 11
  $A254  D1                         DEC
  $A255  B3                         PUSHL
  $A256  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A25A  2A                         STORE_quick   ; inline operand = 10
  $A25B  60                         PUSH_qimm   ; inline operand = 0
  $A25C  3A                         PUSH_quick   ; inline operand = 10
  $A25D  E9 FD B7 04                CALL_abs_imm1          $B7FD (select_and_confirm_officers) {bytecode}, $04
  $A261  D8 03 A2                   JUMPF_abs              $A203
  $A264  41                         LOADL_qimm   ; inline operand = 1
  $A265  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A268  D6 31 A2                   JUMP_abs               $A231

; ============================================================
; sub $A26B   (frame_off=-4, body @ $A270)
; ============================================================
  $A270  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A273  60                         PUSH_qimm   ; inline operand = 0
  $A274  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A277  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A27B  B3                         PUSHL
  $A27C  8E 64 BD                   PUSH_imm2              $BD64 (msg_was_captured)
  $A27F  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $A283  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $A286  DE FC FF                   LEAL_far               $FFFC
  $A289  B3                         PUSHL
  $A28A  DE FD FF                   LEAL_far               $FFFD
  $A28D  B3                         PUSHL
  $A28E  8E BA B9                   PUSH_imm2              $B9BA
  $A291  8E E0 00                   PUSH_imm2              $00E0
  $A294  62                         PUSH_qimm   ; inline operand = 2
  $A295  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A299  64                         PUSH_qimm   ; inline operand = 4
  $A29A  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A29D  B3                         PUSHL
  $A29E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2A1  B3                         PUSHL
  $A2A2  8E 6F AB                   PUSH_imm2              $AB6F
  $A2A5  8E E0 00                   PUSH_imm2              $00E0
  $A2A8  62                         PUSH_qimm   ; inline operand = 2
  $A2A9  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A2AD  8E 74 BD                   PUSH_imm2              $BD74 (msg_choose_which)
  $A2B0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A2B4  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A2B7  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A2BB  D8 C4 A2                   JUMPF_abs              $A2C4
  $A2BE  8A 8A BD                   LOADL_imm2             $BD8A
  $A2C1  D6 C7 A2                   JUMP_abs               $A2C7
 >$A2C4  8A 92 BD                   LOADL_imm2             $BD92
 >$A2C7  B3                         PUSHL
  $A2C8  8E 83 BD                   PUSH_imm2              $BD83
  $A2CB  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A2CF  8E 9A BD                   PUSH_imm2              $BD9A (msg_2_behead)
  $A2D2  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A2D6  60                         PUSH_qimm   ; inline operand = 0
  $A2D7  62                         PUSH_qimm   ; inline operand = 2
  $A2D8  62                         PUSH_qimm   ; inline operand = 2
  $A2D9  60                         PUSH_qimm   ; inline operand = 0
  $A2DA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A2DD  74                         ADD_qimm   ; inline operand = 4
  $A2DE  B3                         PUSHL
  $A2DF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A2E2  D0                         INC
  $A2E3  B3                         PUSHL
  $A2E4  62                         PUSH_qimm   ; inline operand = 2
  $A2E5  8E A6 BD                   PUSH_imm2              $BDA6
  $A2E8  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A2EC  2B                         STORE_quick   ; inline operand = 11
  $A2ED  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A2F0  0B                         LOADL_quick   ; inline operand = 11
  $A2F1  CF                         RETURN

; ============================================================
; sub $A2F2   (frame_off=-4, body @ $A2F7)
; ============================================================
  $A2F7  DE FC FF                   LEAL_far               $FFFC
  $A2FA  B3                         PUSHL
  $A2FB  DE FD FF                   LEAL_far               $FFFD
  $A2FE  B3                         PUSHL
  $A2FF  8E BA B9                   PUSH_imm2              $B9BA
  $A302  8E E0 00                   PUSH_imm2              $00E0
  $A305  62                         PUSH_qimm   ; inline operand = 2
  $A306  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A30A  64                         PUSH_qimm   ; inline operand = 4
  $A30B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A30E  B3                         PUSHL
  $A30F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A312  B3                         PUSHL
  $A313  8E 6F AB                   PUSH_imm2              $AB6F
  $A316  8E E0 00                   PUSH_imm2              $00E0
  $A319  62                         PUSH_qimm   ; inline operand = 2
  $A31A  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A31E  8E A7 BD                   PUSH_imm2              $BDA7 (msg_choose_which_1_accept_2)
  $A321  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A325  60                         PUSH_qimm   ; inline operand = 0
  $A326  63                         PUSH_qimm   ; inline operand = 3
  $A327  61                         PUSH_qimm   ; inline operand = 1
  $A328  60                         PUSH_qimm   ; inline operand = 0
  $A329  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A32C  74                         ADD_qimm   ; inline operand = 4
  $A32D  B3                         PUSHL
  $A32E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A331  D0                         INC
  $A332  B3                         PUSHL
  $A333  63                         PUSH_qimm   ; inline operand = 3
  $A334  8E DB BD                   PUSH_imm2              $BDDB
  $A337  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A33B  2B                         STORE_quick   ; inline operand = 11
  $A33C  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A33F  52                         LOADR_qimm   ; inline operand = 2
  $A340  C0                         CMPEQ
  $A341  D8 8F A3                   JUMPF_abs              $A38F
  $A344  0B                         LOADL_quick   ; inline operand = 11
  $A345  51                         LOADR_qimm   ; inline operand = 1
  $A346  C0                         CMPEQ
  $A347  D8 8F A3                   JUMPF_abs              $A38F
  $A34A  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A34D  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A351  90 C9 00                   ADD_imm2               $00C9
  $A354  B3                         PUSHL
  $A355  8D 15                      BYTE_PUSH_imm1         +21
  $A357  62                         PUSH_qimm   ; inline operand = 2
  $A358  8E 4E A2                   PUSH_imm2              $A24E
  $A35B  8E E0 00                   PUSH_imm2              $00E0
  $A35E  62                         PUSH_qimm   ; inline operand = 2
  $A35F  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A363  8D 13                      BYTE_PUSH_imm1         +19
  $A365  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $A369  60                         PUSH_qimm   ; inline operand = 0
  $A36A  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $A36E  8E B4 00                   PUSH_imm2              $00B4
  $A371  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
 >$A375  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $A378  D8 83 A3                   JUMPF_abs              $A383
  $A37B  60                         PUSH_qimm   ; inline operand = 0
  $A37C  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $A380  D8 75 A3                   JUMPF_abs              $A375
 >$A383  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A386  E9 B3 D1 02                CALL_abs_imm1          $D1B3 (play_record_theme) {bytecode}, $02
  $A38A  61                         PUSH_qimm   ; inline operand = 1
  $A38B  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$A38F  0B                         LOADL_quick   ; inline operand = 11
  $A390  CF                         RETURN

; ============================================================
; sub $A391   (frame_off=-5, body @ $A396)
; ============================================================
  $A396  A5 62 78                   BYTE_LOADL_abs         $7862
  $A399  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A39C  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A39F  55                         LOADR_qimm   ; inline operand = 5
  $A3A0  C1                         CMPNE
  $A3A1  D8 AF A3                   JUMPF_abs              $A3AF
  $A3A4  8D 12                      BYTE_PUSH_imm1         +18
  $A3A6  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $A3AA  61                         PUSH_qimm   ; inline operand = 1
  $A3AB  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$A3AF  DE FB FF                   LEAL_far               $FFFB
  $A3B2  B3                         PUSHL
  $A3B3  DE FC FF                   LEAL_far               $FFFC
  $A3B6  B3                         PUSHL
  $A3B7  8E BA B9                   PUSH_imm2              $B9BA
  $A3BA  8E E0 00                   PUSH_imm2              $00E0
  $A3BD  62                         PUSH_qimm   ; inline operand = 2
  $A3BE  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A3C2  68                         PUSH_qimm   ; inline operand = 8
  $A3C3  8E 3C BA                   PUSH_imm2              $BA3C
  $A3C6  8E E0 00                   PUSH_imm2              $00E0
  $A3C9  62                         PUSH_qimm   ; inline operand = 2
  $A3CA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A3CE  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A3D1  60                         PUSH_qimm   ; inline operand = 0
  $A3D2  A4 36 7D                   LOADL_abs              $7D36 (recruit_target_prov)
  $A3D5  B0                         DEREF
  $A3D6  B3                         PUSHL
  $A3D7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3DB  B3                         PUSHL
  $A3DC  8E DC BD                   PUSH_imm2              $BDDC (msg_master)
  $A3DF  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A3E3  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A3E6  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A3EA  D7 03 A4                   JUMPT_abs              $A403
  $A3ED  60                         PUSH_qimm   ; inline operand = 0
  $A3EE  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A3F1  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A3F5  B0                         DEREF
  $A3F6  B3                         PUSHL
  $A3F7  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A3FB  B3                         PUSHL
  $A3FC  8E E9 BD                   PUSH_imm2              $BDE9 (msg_s_follower)
  $A3FF  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$A403  60                         PUSH_qimm   ; inline operand = 0
  $A404  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A407  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A40B  B3                         PUSHL
  $A40C  8E F8 BD                   PUSH_imm2              $BDF8 (msg_has_brought_a_secret_letter)
  $A40F  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A413  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $A416  D8 33 A4                   JUMPF_abs              $A433
  $A419  AC 18 A1                   CALL_abs               $A118 (draw_command_result_popup) {bytecode}
  $A41C  61                         PUSH_qimm   ; inline operand = 1
  $A41D  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A421  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A424  B3                         PUSHL
  $A425  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $A429  61                         PUSH_qimm   ; inline operand = 1
  $A42A  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $A42E  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A431  41                         LOADL_qimm   ; inline operand = 1
  $A432  CF                         RETURN
 >$A433  62                         PUSH_qimm   ; inline operand = 2
  $A434  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$A438  60                         PUSH_qimm   ; inline operand = 0
  $A439  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $A43D  D7 38 A4                   JUMPT_abs              $A438
  $A440  8E FD AB                   PUSH_imm2              $ABFD
  $A443  8E E0 00                   PUSH_imm2              $00E0
  $A446  62                         PUSH_qimm   ; inline operand = 2
  $A447  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A44B  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $A44E  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A451  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $A454  AC 18 A1                   CALL_abs               $A118 (draw_command_result_popup) {bytecode}
  $A457  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A45A  56                         LOADR_qimm   ; inline operand = 6
  $A45B  C0                         CMPEQ
  $A45C  D8 C1 A4                   JUMPF_abs              $A4C1
  $A45F  DE FB FF                   LEAL_far               $FFFB
  $A462  B3                         PUSHL
  $A463  DE FC FF                   LEAL_far               $FFFC
  $A466  B3                         PUSHL
  $A467  8E BA B9                   PUSH_imm2              $B9BA
  $A46A  8E E0 00                   PUSH_imm2              $00E0
  $A46D  62                         PUSH_qimm   ; inline operand = 2
  $A46E  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A472  64                         PUSH_qimm   ; inline operand = 4
  $A473  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A476  B3                         PUSHL
  $A477  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A47A  B3                         PUSHL
  $A47B  8E 6F AB                   PUSH_imm2              $AB6F
  $A47E  8E E0 00                   PUSH_imm2              $00E0
  $A481  62                         PUSH_qimm   ; inline operand = 2
  $A482  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A486  60                         PUSH_qimm   ; inline operand = 0
  $A487  63                         PUSH_qimm   ; inline operand = 3
  $A488  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A48C  8E 17 BE                   PUSH_imm2              $BE17 (msg_push)
  $A48F  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A493  62                         PUSH_qimm   ; inline operand = 2
  $A494  62                         PUSH_qimm   ; inline operand = 2
  $A495  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A499  8E 1C BE                   PUSH_imm2              $BE1C (msg_button)
  $A49C  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $A4A0  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $A4A3  A5 32 7D                   BYTE_LOADL_abs         $7D32 (cmd_result)
  $A4A6  D7 AD A4                   JUMPT_abs              $A4AD
  $A4A9  41                         LOADL_qimm   ; inline operand = 1
  $A4AA  D6 C4 A4                   JUMP_abs               $A4C4
 >$A4AD  42                         LOADL_qimm   ; inline operand = 2
  $A4AE  2B                         STORE_quick   ; inline operand = 11
  $A4AF  A5 4E 7D                   BYTE_LOADL_abs         $7D4E
  $A4B2  D8 C5 A4                   JUMPF_abs              $A4C5
  $A4B5  8D FD                      BYTE_PUSH_imm1         -3
  $A4B7  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A4BA  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $A4BE  D6 C5 A4                   JUMP_abs               $A4C5
 >$A4C1  AC F2 A2                   CALL_abs               $A2F2 (prompt_3option_action) {bytecode}
 >$A4C4  2B                         STORE_quick   ; inline operand = 11
 >$A4C5  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $A4C8  40                         LOADL_qimm   ; inline operand = 0
  $A4C9  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A4CC  A5 30 7D                   BYTE_LOADL_abs         $7D30 (cmd_type)
  $A4CF  55                         LOADR_qimm   ; inline operand = 5
  $A4D0  C1                         CMPNE
  $A4D1  D8 E1 A4                   JUMPF_abs              $A4E1
  $A4D4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4D7  B3                         PUSHL
  $A4D8  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $A4DC  61                         PUSH_qimm   ; inline operand = 1
  $A4DD  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$A4E1  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A4E4  0B                         LOADL_quick   ; inline operand = 11
  $A4E5  CF                         RETURN

; ============================================================
; sub $A4E6   (frame_off=-4, body @ $A4EB)
; ============================================================
  $A4EB  69                         PUSH_qimm   ; inline operand = 9
  $A4EC  8E 3C BA                   PUSH_imm2              $BA3C
  $A4EF  8E E0 00                   PUSH_imm2              $00E0
  $A4F2  62                         PUSH_qimm   ; inline operand = 2
  $A4F3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A4F7  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A4FA  60                         PUSH_qimm   ; inline operand = 0
  $A4FB  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A4FE  B0                         DEREF
  $A4FF  B3                         PUSHL
  $A500  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A504  B3                         PUSHL
  $A505  8E 23 BE                   PUSH_imm2              $BE23 (msg_master_be23)
  $A508  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A50C  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A50F  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A513  D7 26 A5                   JUMPT_abs              $A526
  $A516  60                         PUSH_qimm   ; inline operand = 0
  $A517  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $A51A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A51E  B3                         PUSHL
  $A51F  8E 30 BE                   PUSH_imm2              $BE30 (msg_s_follower_be30)
  $A522  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$A526  60                         PUSH_qimm   ; inline operand = 0
  $A527  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A52A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A52E  B3                         PUSHL
  $A52F  8E 3F BE                   PUSH_imm2              $BE3F (msg_was_caught_carrying_a_secret)
  $A532  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A536  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $A539  D8 49 A5                   JUMPF_abs              $A549
  $A53C  AC 18 A1                   CALL_abs               $A118 (draw_command_result_popup) {bytecode}
  $A53F  61                         PUSH_qimm   ; inline operand = 1
  $A540  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A544  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A547  41                         LOADL_qimm   ; inline operand = 1
  $A548  CF                         RETURN
 >$A549  DE FC FF                   LEAL_far               $FFFC
  $A54C  B3                         PUSHL
  $A54D  DE FD FF                   LEAL_far               $FFFD
  $A550  B3                         PUSHL
  $A551  8E BA B9                   PUSH_imm2              $B9BA
  $A554  8E E0 00                   PUSH_imm2              $00E0
  $A557  62                         PUSH_qimm   ; inline operand = 2
  $A558  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A55C  64                         PUSH_qimm   ; inline operand = 4
  $A55D  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A560  B3                         PUSHL
  $A561  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A564  B3                         PUSHL
  $A565  8E 6F AB                   PUSH_imm2              $AB6F
  $A568  8E E0 00                   PUSH_imm2              $00E0
  $A56B  62                         PUSH_qimm   ; inline operand = 2
  $A56C  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A570  8E 66 BE                   PUSH_imm2              $BE66 (msg_read)
  $A573  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A577  61                         PUSH_qimm   ; inline operand = 1
  $A578  60                         PUSH_qimm   ; inline operand = 0
  $A579  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A57D  8E 6B BE                   PUSH_imm2              $BE6B (msg_letter)
  $A580  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A584  65                         PUSH_qimm   ; inline operand = 5
  $A585  61                         PUSH_qimm   ; inline operand = 1
  $A586  E9 C9 D3 04                CALL_abs_imm1          $D3C9 (set_cursor_in_window) {bytecode}, $04
  $A58A  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $A58D  D7 9B A5                   JUMPT_abs              $A59B
  $A590  40                         LOADL_qimm   ; inline operand = 0
  $A591  A9 31 7D                   BYTE_STORE_abs         $7D31 (ai_cmd_result)
  $A594  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A597  8A FF 00                   LOADL_imm2             $00FF
  $A59A  CF                         RETURN
 >$A59B  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A59E  AC 18 A1                   CALL_abs               $A118 (draw_command_result_popup) {bytecode}
  $A5A1  DE FC FF                   LEAL_far               $FFFC
  $A5A4  B3                         PUSHL
  $A5A5  DE FD FF                   LEAL_far               $FFFD
  $A5A8  B3                         PUSHL
  $A5A9  8E BA B9                   PUSH_imm2              $B9BA
  $A5AC  8E E0 00                   PUSH_imm2              $00E0
  $A5AF  62                         PUSH_qimm   ; inline operand = 2
  $A5B0  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A5B4  64                         PUSH_qimm   ; inline operand = 4
  $A5B5  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A5B8  B3                         PUSHL
  $A5B9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A5BC  B3                         PUSHL
  $A5BD  8E 6F AB                   PUSH_imm2              $AB6F
  $A5C0  8E E0 00                   PUSH_imm2              $00E0
  $A5C3  62                         PUSH_qimm   ; inline operand = 2
  $A5C4  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A5C8  8E 72 BE                   PUSH_imm2              $BE72 (msg_which_1_ignore_2_seize)
  $A5CB  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A5CF  60                         PUSH_qimm   ; inline operand = 0
  $A5D0  63                         PUSH_qimm   ; inline operand = 3
  $A5D1  62                         PUSH_qimm   ; inline operand = 2
  $A5D2  60                         PUSH_qimm   ; inline operand = 0
  $A5D3  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A5D6  72                         ADD_qimm   ; inline operand = 2
  $A5D7  B3                         PUSHL
  $A5D8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A5DB  D0                         INC
  $A5DC  B3                         PUSHL
  $A5DD  63                         PUSH_qimm   ; inline operand = 3
  $A5DE  8E A8 BE                   PUSH_imm2              $BEA8
  $A5E1  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A5E5  2B                         STORE_quick   ; inline operand = 11
  $A5E6  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A5E9  0B                         LOADL_quick   ; inline operand = 11
  $A5EA  CF                         RETURN

; ============================================================
; sub $A5EB   (frame_off=-4, body @ $A5F0)
; ============================================================
  $A5F0  6A                         PUSH_qimm   ; inline operand = 10
  $A5F1  8E 3C BA                   PUSH_imm2              $BA3C
  $A5F4  8E E0 00                   PUSH_imm2              $00E0
  $A5F7  62                         PUSH_qimm   ; inline operand = 2
  $A5F8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A5FC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $A5FF  60                         PUSH_qimm   ; inline operand = 0
  $A600  A4 4C 7D                   LOADL_abs              $7D4C (cmd_subtarget)
  $A603  B0                         DEREF
  $A604  B3                         PUSHL
  $A605  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A609  B3                         PUSHL
  $A60A  8E AA BE                   PUSH_imm2              $BEAA (msg_master_we_ve_caught)
  $A60D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A611  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A614  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A618  D7 2B A6                   JUMPT_abs              $A62B
  $A61B  60                         PUSH_qimm   ; inline operand = 0
  $A61C  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $A61F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A623  B3                         PUSHL
  $A624  8E C3 BE                   PUSH_imm2              $BEC3 (msg_s_follower_bec3)
  $A627  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$A62B  AA 46 7D                   PUSH_abs               $7D46 (develop_flood_amt)
  $A62E  AA 44 7D                   PUSH_abs               $7D44 (develop_town_amt)
  $A631  60                         PUSH_qimm   ; inline operand = 0
  $A632  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $A635  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A639  B3                         PUSHL
  $A63A  8E D2 BE                   PUSH_imm2              $BED2 (msg_transporting_gold_and_rice)
  $A63D  E9 8C C6 08                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $08
  $A641  AC 53 D4                   CALL_abs               $D453 (scan_records_for_flag) {bytecode}
  $A644  D8 51 A6                   JUMPF_abs              $A651
  $A647  61                         PUSH_qimm   ; inline operand = 1
  $A648  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A64C  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A64F  41                         LOADL_qimm   ; inline operand = 1
  $A650  CF                         RETURN
 >$A651  DE FC FF                   LEAL_far               $FFFC
  $A654  B3                         PUSHL
  $A655  DE FD FF                   LEAL_far               $FFFD
  $A658  B3                         PUSHL
  $A659  8E BA B9                   PUSH_imm2              $B9BA
  $A65C  8E E0 00                   PUSH_imm2              $00E0
  $A65F  62                         PUSH_qimm   ; inline operand = 2
  $A660  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A664  64                         PUSH_qimm   ; inline operand = 4
  $A665  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A668  B3                         PUSHL
  $A669  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A66C  B3                         PUSHL
  $A66D  8E 6F AB                   PUSH_imm2              $AB6F
  $A670  8E E0 00                   PUSH_imm2              $00E0
  $A673  62                         PUSH_qimm   ; inline operand = 2
  $A674  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $A678  8E F6 BE                   PUSH_imm2              $BEF6 (msg_choose_which_1_seize_2)
  $A67B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A67F  60                         PUSH_qimm   ; inline operand = 0
  $A680  63                         PUSH_qimm   ; inline operand = 3
  $A681  61                         PUSH_qimm   ; inline operand = 1
  $A682  60                         PUSH_qimm   ; inline operand = 0
  $A683  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A686  74                         ADD_qimm   ; inline operand = 4
  $A687  B3                         PUSHL
  $A688  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A68B  D0                         INC
  $A68C  B3                         PUSHL
  $A68D  63                         PUSH_qimm   ; inline operand = 3
  $A68E  8E 2A BF                   PUSH_imm2              $BF2A
  $A691  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $A695  2B                         STORE_quick   ; inline operand = 11
  $A696  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A699  0B                         LOADL_quick   ; inline operand = 11
  $A69A  CF                         RETURN

; ============================================================
; sub $A69B   (frame_off=-6, body @ $A6A0)
; ============================================================
  $A6A0  AA 6E 7D                   PUSH_abs               $7D6E (transfer_extra)
  $A6A3  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6A6  78                         ADD_qimm   ; inline operand = 8
  $A6A7  B4                         POPR
  $A6A8  B3                         PUSHL
  $A6A9  B0                         DEREF
  $A6AA  BC                         SUB
  $A6AB  B1                         POPSTORE
  $A6AC  AA 70 7D                   PUSH_abs               $7D70 (transfer_gold)
  $A6AF  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6B2  7A                         ADD_qimm   ; inline operand = 10
  $A6B3  B4                         POPR
  $A6B4  B3                         PUSHL
  $A6B5  B0                         DEREF
  $A6B6  BC                         SUB
  $A6B7  B1                         POPSTORE
  $A6B8  A4 70 7D                   LOADL_abs              $7D70 (transfer_gold)
  $A6BB  B7 26                      LONG                   $26
  $A6BD  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $A6C3  B7 01                      LONG                   $01
  $A6C5  B7 0E                      LONG                   $0E
  $A6C7  FA                         UNK
  $A6C8  FF                         UNK
  $A6C9  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A6CC  D8 29 A7                   JUMPF_abs              $A729
  $A6CF  A0 0B 00                   BYTE_LOADL_far         $000B
  $A6D2  D2                         LSHIFT1
  $A6D3  B3                         PUSHL
  $A6D4  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $A6D7  5C                         LOADR_qimm   ; inline operand = 12
  $A6D8  B5                         MULT
  $A6D9  B4                         POPR
  $A6DA  BB                         ADD
  $A6DB  8C 2D 7C                   LOADR_imm2             $7C2D (grid_cell_array)
  $A6DE  BB                         ADD
  $A6DF  B3                         PUSHL
  $A6E0  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A6E3  B1                         POPSTORE
  $A6E4  8E 30 75                   PUSH_imm2              $7530
  $A6E7  AA 6E 7D                   PUSH_abs               $7D6E (transfer_extra)
  $A6EA  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $A6ED  D2                         LSHIFT1
  $A6EE  8C 19 7C                   LOADR_imm2             $7C19 (battle_troop_counts)
  $A6F1  BB                         ADD
  $A6F2  B3                         PUSHL
  $A6F3  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $A6F7  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $A6FA  D2                         LSHIFT1
  $A6FB  D2                         LSHIFT1
  $A6FC  8C 1D 7C                   LOADR_imm2             $7C1D
  $A6FF  BB                         ADD
  $A700  2B                         STORE_quick   ; inline operand = 11
  $A701  B7 0F                      LONG                   $0F
  $A703  FA                         UNK
  $A704  FF                         UNK
  $A705  0B                         LOADL_quick   ; inline operand = 11
  $A706  B7 15                      LONG                   $15
  $A708  B3                         PUSHL
  $A709  B7 16                      LONG                   $16
  $A70B  B7 03                      LONG                   $03
  $A70D  B7 17                      LONG                   $17
  $A70F  0B                         LOADL_quick   ; inline operand = 11
  $A710  B7 16                      LONG                   $16
  $A712  B7 19 C0 C6 2D 00          LONG                   $19 $C0 $C6 $2D $00
  $A718  B7 0A                      LONG                   $0A
  $A71A  D8 7E A7                   JUMPF_abs              $A77E
  $A71D  3B                         PUSH_quick   ; inline operand = 11
  $A71E  B7 18 C0 C6 2D 00          LONG                   $18 $C0 $C6 $2D $00
  $A724  B7 17                      LONG                   $17
  $A726  D6 7E A7                   JUMP_abs               $A77E
 >$A729  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A72C  A8 07 7C                   STORE_abs              $7C07 (conquest_target_prov)
  $A72F  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A732  A8 09 7C                   STORE_abs              $7C09 (conquest_attacker_prov)
  $A735  A4 6E 7D                   LOADL_abs              $7D6E (transfer_extra)
  $A738  A8 1B 7C                   STORE_abs              $7C1B
  $A73B  B7 0C                      LONG                   $0C
  $A73D  FA                         UNK
  $A73E  FF                         UNK
  $A73F  B7 12                      LONG                   $12
  $A741  21                         STORE_quick   ; inline operand = 1
  $A742  7C                         ADD_qimm   ; inline operand = 12
  $A743  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A746  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A74A  A8 F5 7B                   STORE_abs              $7BF5 (battle_side_records)
  $A74D  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A750  A8 F7 7B                   STORE_abs              $7BF7 (retreat_prov)
  $A753  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A756  78                         ADD_qimm   ; inline operand = 8
  $A757  B0                         DEREF
  $A758  A8 19 7C                   STORE_abs              $7C19 (battle_troop_counts)
  $A75B  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A75E  7A                         ADD_qimm   ; inline operand = 10
  $A75F  B0                         DEREF
  $A760  B7 26                      LONG                   $26
  $A762  B7 19 64 00 00 00          LONG                   $19 $64 $00 $00 $00
  $A768  B7 01                      LONG                   $01
  $A76A  B7 12                      LONG                   $12
  $A76C  1D                         LOADR_quick   ; inline operand = 13
  $A76D  7C                         ADD_qimm   ; inline operand = 12
  $A76E  64                         PUSH_qimm   ; inline operand = 4
  $A76F  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A773  A9 25 7C                   BYTE_STORE_abs         $7C25 (hazard_param_a)
  $A776  67                         PUSH_qimm   ; inline operand = 7
  $A777  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A77B  A9 26 7C                   BYTE_STORE_abs         $7C26 (hazard_param_b)
 >$A77E  CF                         RETURN

; ============================================================
; sub $A77F   (frame_off=-7, body @ $A784)
; ============================================================
  $A784  A5 68 7D                   BYTE_LOADL_abs         $7D68
  $A787  D2                         LSHIFT1
  $A788  8C 52 7D                   LOADR_imm2             $7D52 (march_group)
  $A78B  BB                         ADD
  $A78C  B0                         DEREF
  $A78D  2B                         STORE_quick   ; inline operand = 11
  $A78E  3B                         PUSH_quick   ; inline operand = 11
  $A78F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A792  8E C1 AA                   PUSH_imm2              $AAC1
  $A795  8E E0 00                   PUSH_imm2              $00E0
  $A798  62                         PUSH_qimm   ; inline operand = 2
  $A799  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A79D  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $A7A0  D8 E6 A7                   JUMPF_abs              $A7E6
  $A7A3  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7A6  D2                         LSHIFT1
  $A7A7  B3                         PUSHL
  $A7A8  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $A7AB  5C                         LOADR_qimm   ; inline operand = 12
  $A7AC  B5                         MULT
  $A7AD  B4                         POPR
  $A7AE  BB                         ADD
  $A7AF  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $A7B2  BB                         ADD
  $A7B3  2A                         STORE_quick   ; inline operand = 10
  $A7B4  0A                         LOADL_quick   ; inline operand = 10
  $A7B5  B0                         DEREF
  $A7B6  D7 BF A7                   JUMPT_abs              $A7BF
  $A7B9  3A                         PUSH_quick   ; inline operand = 10
 >$A7BA  0B                         LOADL_quick   ; inline operand = 11
  $A7BB  B1                         POPSTORE
  $A7BC  D6 EA A7                   JUMP_abs               $A7EA
 >$A7BF  0A                         LOADL_quick   ; inline operand = 10
  $A7C0  B0                         DEREF
  $A7C1  B3                         PUSHL
  $A7C2  8E 89 BA                   PUSH_imm2              $BA89
  $A7C5  8E E0 00                   PUSH_imm2              $00E0
  $A7C8  62                         PUSH_qimm   ; inline operand = 2
  $A7C9  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A7CD  29                         STORE_quick   ; inline operand = 9
  $A7CE  3B                         PUSH_quick   ; inline operand = 11
  $A7CF  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A7D3  D8 E2 A7                   JUMPF_abs              $A7E2
  $A7D6  3B                         PUSH_quick   ; inline operand = 11
  $A7D7  0A                         LOADL_quick   ; inline operand = 10
  $A7D8  B0                         DEREF
  $A7D9  B1                         POPSTORE
  $A7DA  3A                         PUSH_quick   ; inline operand = 10
  $A7DB  0B                         LOADL_quick   ; inline operand = 11
  $A7DC  B1                         POPSTORE
  $A7DD  09                         LOADL_quick   ; inline operand = 9
  $A7DE  2B                         STORE_quick   ; inline operand = 11
  $A7DF  D6 EA A7                   JUMP_abs               $A7EA
 >$A7E2  39                         PUSH_quick   ; inline operand = 9
  $A7E3  D6 BA A7                   JUMP_abs               $A7BA
 >$A7E6  0B                         LOADL_quick   ; inline operand = 11
  $A7E7  A8 0B 7C                   STORE_abs              $7C0B (ai_path_cursor)
 >$A7EA  8A 52 7D                   LOADL_imm2             $7D52 (march_group)
  $A7ED  2A                         STORE_quick   ; inline operand = 10
  $A7EE  40                         LOADL_qimm   ; inline operand = 0
  $A7EF  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A7F2  D6 30 A8                   JUMP_abs               $A830
 >$A7F5  8D 64                      BYTE_PUSH_imm1         +100
  $A7F7  09                         LOADL_quick   ; inline operand = 9
  $A7F8  7C                         ADD_qimm   ; inline operand = 12
  $A7F9  B4                         POPR
  $A7FA  B3                         PUSHL
  $A7FB  B0                         DEREF
  $A7FC  B5                         MULT
  $A7FD  B1                         POPSTORE
  $A7FE  39                         PUSH_quick   ; inline operand = 9
  $A7FF  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $A803  A5 68 7D                   BYTE_LOADL_abs         $7D68
  $A806  B3                         PUSHL
  $A807  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A80A  B4                         POPR
  $A80B  C1                         CMPNE
  $A80C  D8 23 A8                   JUMPF_abs              $A823
  $A80F  39                         PUSH_quick   ; inline operand = 9
  $A810  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A813  8E C1 AA                   PUSH_imm2              $AAC1
  $A816  8E E0 00                   PUSH_imm2              $00E0
  $A819  62                         PUSH_qimm   ; inline operand = 2
  $A81A  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A81E  3B                         PUSH_quick   ; inline operand = 11
  $A81F  09                         LOADL_quick   ; inline operand = 9
  $A820  B1                         POPSTORE
  $A821  09                         LOADL_quick   ; inline operand = 9
  $A822  2B                         STORE_quick   ; inline operand = 11
 >$A823  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A826  D0                         INC
  $A827  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A82A  D1                         DEC
  $A82B  0A                         LOADL_quick   ; inline operand = 10
  $A82C  72                         ADD_qimm   ; inline operand = 2
  $A82D  2A                         STORE_quick   ; inline operand = 10
  $A82E  8F FE                      BYTE_ADD_imm1          -2
 >$A830  0A                         LOADL_quick   ; inline operand = 10
  $A831  B0                         DEREF
  $A832  29                         STORE_quick   ; inline operand = 9
  $A833  D7 F5 A7                   JUMPT_abs              $A7F5
  $A836  3B                         PUSH_quick   ; inline operand = 11
  $A837  40                         LOADL_qimm   ; inline operand = 0
  $A838  B1                         POPSTORE
  $A839  CF                         RETURN

; ============================================================
; sub $A83A   (frame_off=-3, body @ $A83F)
; ============================================================
  $A83F  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A842  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $A846  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A849  40                         LOADL_qimm   ; inline operand = 0
  $A84A  2B                         STORE_quick   ; inline operand = 11
 >$A84B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A84E  B3                         PUSHL
  $A84F  0B                         LOADL_quick   ; inline operand = 11
  $A850  B3                         PUSHL
  $A851  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A854  8E CD A8                   PUSH_imm2              $A8CD
  $A857  8E E0 00                   PUSH_imm2              $00E0
  $A85A  62                         PUSH_qimm   ; inline operand = 2
  $A85B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $A85F  B4                         POPR
  $A860  C0                         CMPEQ
  $A861  D8 66 A8                   JUMPF_abs              $A866
  $A864  0B                         LOADL_quick   ; inline operand = 11
  $A865  CF                         RETURN
 >$A866  0B                         LOADL_quick   ; inline operand = 11
  $A867  D0                         INC
  $A868  2B                         STORE_quick   ; inline operand = 11
  $A869  0B                         LOADL_quick   ; inline operand = 11
  $A86A  56                         LOADR_qimm   ; inline operand = 6
  $A86B  C6                         UCMPLT
  $A86C  D7 4B A8                   JUMPT_abs              $A84B
  $A86F  CF                         RETURN

; ============================================================
; sub $A870   (frame_off=-5, body @ $A875)
; ============================================================
  $A875  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A878  3C                         PUSH_quick   ; inline operand = 12
  $A879  E9 2A 8E 04                CALL_abs_imm1          $8E2A (are_officers_bonded) {native}, $04
  $A87D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A880  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A883  D8 8A A8                   JUMPF_abs              $A88A
  $A886  4F                         LOADL_qimm   ; inline operand = 15
  $A887  D6 8B A8                   JUMP_abs               $A88B
 >$A88A  45                         LOADL_qimm   ; inline operand = 5
 >$A88B  85 FD                      STORE_near             $FD
  $A88D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A890  D8 98 A8                   JUMPF_abs              $A898
  $A893  89 F6                      BYTE_LOADL_imm1        -10
  $A895  D6 99 A8                   JUMP_abs               $A899
 >$A898  40                         LOADL_qimm   ; inline operand = 0
 >$A899  85 FB                      STORE_near             $FB
  $A89B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A89E  D8 E7 A8                   JUMPF_abs              $A8E7
  $A8A1  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A8A4  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A8A8  B3                         PUSHL
  $A8A9  0C                         LOADL_quick   ; inline operand = 12
  $A8AA  8F 21                      BYTE_ADD_imm1          +33
  $A8AC  D3                         BYTE_DEREF
  $A8AD  B4                         POPR
  $A8AE  C0                         CMPEQ
  $A8AF  D8 C2 A8                   JUMPF_abs              $A8C2
  $A8B2  0C                         LOADL_quick   ; inline operand = 12
  $A8B3  8F 21                      BYTE_ADD_imm1          +33
  $A8B5  B3                         PUSHL
  $A8B6  8A FF 00                   LOADL_imm2             $00FF
  $A8B9  D4                         BYTE_POPSTORE
  $A8BA  62                         PUSH_qimm   ; inline operand = 2
  $A8BB  0C                         LOADL_quick   ; inline operand = 12
  $A8BC  77                         ADD_qimm   ; inline operand = 7
  $A8BD  B4                         POPR
  $A8BE  B3                         PUSHL
  $A8BF  D3                         BYTE_DEREF
  $A8C0  DB                         OR
  $A8C1  D4                         BYTE_POPSTORE
 >$A8C2  3C                         PUSH_quick   ; inline operand = 12
  $A8C3  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A8C7  B3                         PUSHL
  $A8C8  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A8CB  8F 21                      BYTE_ADD_imm1          +33
  $A8CD  D3                         BYTE_DEREF
  $A8CE  B4                         POPR
  $A8CF  C0                         CMPEQ
  $A8D0  D8 E7 A8                   JUMPF_abs              $A8E7
  $A8D3  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A8D6  8F 21                      BYTE_ADD_imm1          +33
  $A8D8  B3                         PUSHL
  $A8D9  8A FF 00                   LOADL_imm2             $00FF
  $A8DC  D4                         BYTE_POPSTORE
  $A8DD  62                         PUSH_qimm   ; inline operand = 2
  $A8DE  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A8E1  77                         ADD_qimm   ; inline operand = 7
  $A8E2  B4                         POPR
  $A8E3  B3                         PUSHL
  $A8E4  D3                         BYTE_DEREF
  $A8E5  DB                         OR
  $A8E6  D4                         BYTE_POPSTORE
 >$A8E7  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A8EA  3C                         PUSH_quick   ; inline operand = 12
  $A8EB  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $A8EF  D8 09 A9                   JUMPF_abs              $A909
  $A8F2  45                         LOADL_qimm   ; inline operand = 5
  $A8F3  CD                         SWAP
  $A8F4  81 FD                      LOADL_near             $FD
  $A8F6  BB                         ADD
  $A8F7  85 FD                      STORE_near             $FD
  $A8F9  45                         LOADL_qimm   ; inline operand = 5
  $A8FA  CD                         SWAP
  $A8FB  81 FB                      LOADL_near             $FB
  $A8FD  BC                         SUB
  $A8FE  85 FB                      STORE_near             $FB
  $A900  60                         PUSH_qimm   ; inline operand = 0
  $A901  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A904  3C                         PUSH_quick   ; inline operand = 12
  $A905  E9 D3 90 06                CALL_abs_imm1          $90D3 (break_alliance) {native}, $06
 >$A909  87 FB                      PUSH_near              $FB
  $A90B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A90E  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $A912  87 FD                      PUSH_near              $FD
  $A914  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $A917  3C                         PUSH_quick   ; inline operand = 12
  $A918  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $A91C  CF                         RETURN

; ============================================================
; sub $A91D   (frame_off=+0, body @ $A922)
; ============================================================
  $A922  3C                         PUSH_quick   ; inline operand = 12
  $A923  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $A927  B3                         PUSHL
  $A928  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A92C  D8 37 A9                   JUMPF_abs              $A937
  $A92F  3C                         PUSH_quick   ; inline operand = 12
  $A930  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $A934  D8 3B A9                   JUMPF_abs              $A93B
 >$A937  41                         LOADL_qimm   ; inline operand = 1
  $A938  D6 3C A9                   JUMP_abs               $A93C
 >$A93B  40                         LOADL_qimm   ; inline operand = 0
 >$A93C  CF                         RETURN

; ============================================================
; sub $A93D   (frame_off=-7, body @ $A942)
; ============================================================
  $A942  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A945  72                         ADD_qimm   ; inline operand = 2
  $A946  B0                         DEREF
  $A947  A6 52 7D                   LOADR_abs              $7D52 (march_group)
  $A94A  C0                         CMPEQ
  $A94B  D8 52 A9                   JUMPF_abs              $A952
  $A94E  41                         LOADL_qimm   ; inline operand = 1
  $A94F  D6 53 A9                   JUMP_abs               $A953
 >$A952  40                         LOADL_qimm   ; inline operand = 0
 >$A953  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A956  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A959  E9 1D A9 02                CALL_abs_imm1          $A91D (is_province_unconquerable) {bytecode}, $02
  $A95D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A960  AC 3A A8                   CALL_abs               $A83A (find_officer_skill_slot) {bytecode}
  $A963  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A966  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A969  B3                         PUSHL
  $A96A  E9 7F A7 02                CALL_abs_imm1          $A77F (pull_march_officers) {bytecode}, $02
  $A96E  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A971  5F                         LOADR_qimm   ; inline operand = 15
  $A972  DA                         AND
  $A973  51                         LOADR_qimm   ; inline operand = 1
  $A974  C0                         CMPEQ
  $A975  D8 7E A9                   JUMPF_abs              $A97E
  $A978  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A97B  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
 >$A97E  89 30                      BYTE_LOADL_imm1        +48
  $A980  A8 EF 7B                   STORE_abs              $7BEF (march_step_count)
  $A983  40                         LOADL_qimm   ; inline operand = 0
  $A984  A9 F1 7B                   BYTE_STORE_abs         $7BF1 (march_sprite_mode)
  $A987  61                         PUSH_qimm   ; inline operand = 1
  $A988  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $A98C  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $A98F  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $A992  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A995  E9 8B 9C 04                CALL_abs_imm1          $9C8B (animate_army_march) {native}, $04
  $A999  A5 6A 7D                   BYTE_LOADL_abs         $7D6A
  $A99C  B3                         PUSHL
  $A99D  A5 69 7D                   BYTE_LOADL_abs         $7D69 (transfer_officer_count)
  $A9A0  B4                         POPR
  $A9A1  C0                         CMPEQ
  $A9A2  D8 CC A9                   JUMPF_abs              $A9CC
  $A9A5  8D 10                      BYTE_PUSH_imm1         +16
  $A9A7  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A9AA  77                         ADD_qimm   ; inline operand = 7
  $A9AB  B4                         POPR
  $A9AC  B3                         PUSHL
  $A9AD  D3                         BYTE_DEREF
  $A9AE  DB                         OR
  $A9AF  D4                         BYTE_POPSTORE
  $A9B0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A9B3  8E 9D A9                   PUSH_imm2              $A99D
  $A9B6  8E E0 00                   PUSH_imm2              $00E0
  $A9B9  62                         PUSH_qimm   ; inline operand = 2
  $A9BA  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $A9BE  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A9C1  8E 2C A4                   PUSH_imm2              $A42C
  $A9C4  8E E0 00                   PUSH_imm2              $00E0
  $A9C7  62                         PUSH_qimm   ; inline operand = 2
  $A9C8  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$A9CC  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A9CF  D8 01 AA                   JUMPF_abs              $AA01
  $A9D2  A4 2F 78                   LOADL_abs              $782F (active_record)
  $A9D5  72                         ADD_qimm   ; inline operand = 2
  $A9D6  B0                         DEREF
  $A9D7  B3                         PUSHL
  $A9D8  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $A9DC  51                         LOADR_qimm   ; inline operand = 1
  $A9DD  C8                         UCMPGT
  $A9DE  D8 EF A9                   JUMPF_abs              $A9EF
  $A9E1  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A9E4  8E 58 B7                   PUSH_imm2              $B758
  $A9E7  8E E0 00                   PUSH_imm2              $00E0
  $A9EA  62                         PUSH_qimm   ; inline operand = 2
  $A9EB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$A9EF  AA 2F 78                   PUSH_abs               $782F (active_record)
  $A9F2  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $A9F6  8D 10                      BYTE_PUSH_imm1         +16
  $A9F8  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $A9FB  77                         ADD_qimm   ; inline operand = 7
  $A9FC  B4                         POPR
  $A9FD  B3                         PUSHL
  $A9FE  D3                         BYTE_DEREF
  $A9FF  DB                         OR
  $AA00  D4                         BYTE_POPSTORE
 >$AA01  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA04  B3                         PUSHL
  $AA05  E9 9B A6 02                CALL_abs_imm1          $A69B (launch_attack) {bytecode}, $02
  $AA09  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AA0C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AA10  85 FD                      STORE_near             $FD
  $AA12  A5 50 7D                   BYTE_LOADL_abs         $7D50
  $AA15  D8 3A AA                   JUMPF_abs              $AA3A
  $AA18  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AA1B  D7 2B AA                   JUMPT_abs              $AA2B
  $AA1E  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $AA21  D2                         LSHIFT1
  $AA22  59                         LOADR_qimm   ; inline operand = 9
  $AA23  B5                         MULT
  $AA24  8C FD 7B                   LOADR_imm2             $7BFD (ai_recruit_flag)
  $AA27  BB                         ADD
  $AA28  B3                         PUSHL
  $AA29  40                         LOADL_qimm   ; inline operand = 0
  $AA2A  D4                         BYTE_POPSTORE
 >$AA2B  61                         PUSH_qimm   ; inline operand = 1
  $AA2C  8E 78 AE                   PUSH_imm2              $AE78
  $AA2F  8E F0 00                   PUSH_imm2              $00F0
  $AA32  62                         PUSH_qimm   ; inline operand = 2
  $AA33  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AA37  D6 72 AA                   JUMP_abs               $AA72
 >$AA3A  87 FD                      PUSH_near              $FD
  $AA3C  E9 70 A8 02                CALL_abs_imm1          $A870 (update_diplomacy_on_attack) {bytecode}, $02
  $AA40  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AA43  A9 0F 7C                   BYTE_STORE_abs         $7C0F
  $AA46  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AA49  7F                         ADD_qimm   ; inline operand = 15
  $AA4A  B3                         PUSHL
  $AA4B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AA4E  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AA52  D4                         BYTE_POPSTORE
  $AA53  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AA56  85 F9                      STORE_near             $F9
  $AA58  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $AA5B  A8 2F 78                   STORE_abs              $782F (active_record)
  $AA5E  64                         PUSH_qimm   ; inline operand = 4
  $AA5F  E9 F4 8D 02                CALL_abs_imm1          $8DF4 (select_command_officer) {native}, $02
  $AA63  81 F9                      LOADL_near             $F9
  $AA65  A8 2F 78                   STORE_abs              $782F (active_record)
  $AA68  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AA6B  E9 1D A9 02                CALL_abs_imm1          $A91D (is_province_unconquerable) {bytecode}, $02
  $AA6F  A9 FD 7B                   BYTE_STORE_abs         $7BFD (ai_recruit_flag)
 >$AA72  AC A3 97                   CALL_abs               $97A3 (close_all_windows) {native}
  $AA75  40                         LOADL_qimm   ; inline operand = 0
  $AA76  CF                         RETURN

; ============================================================
; sub $AA77   (frame_off=-6, body @ $AA7C)
; ============================================================
  $AA7C  40                         LOADL_qimm   ; inline operand = 0
  $AA7D  2B                         STORE_quick   ; inline operand = 11
  $AA7E  40                         LOADL_qimm   ; inline operand = 0
  $AA7F  2A                         STORE_quick   ; inline operand = 10
 >$AA80  0A                         LOADL_quick   ; inline operand = 10
  $AA81  D2                         LSHIFT1
  $AA82  B3                         PUSHL
  $AA83  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $AA86  5C                         LOADR_qimm   ; inline operand = 12
  $AA87  B5                         MULT
  $AA88  B4                         POPR
  $AA89  BB                         ADD
  $AA8A  8C 2D 7C                   LOADR_imm2             $7C2D (grid_cell_array)
  $AA8D  BB                         ADD
  $AA8E  B0                         DEREF
  $AA8F  D8 B0 AA                   JUMPF_abs              $AAB0
  $AA92  0A                         LOADL_quick   ; inline operand = 10
  $AA93  D2                         LSHIFT1
  $AA94  B3                         PUSHL
  $AA95  A5 51 7D                   BYTE_LOADL_abs         $7D51 (coop_side)
  $AA98  5C                         LOADR_qimm   ; inline operand = 12
  $AA99  B5                         MULT
  $AA9A  B4                         POPR
  $AA9B  BB                         ADD
  $AA9C  8C 45 7C                   LOADR_imm2             $7C45 (grid_cell_units)
  $AA9F  BB                         ADD
  $AAA0  B0                         DEREF
  $AAA1  29                         STORE_quick   ; inline operand = 9
  $AAA2  D6 AC AA                   JUMP_abs               $AAAC
 >$AAA5  09                         LOADL_quick   ; inline operand = 9
  $AAA6  B0                         DEREF
  $AAA7  29                         STORE_quick   ; inline operand = 9
  $AAA8  0B                         LOADL_quick   ; inline operand = 11
  $AAA9  D0                         INC
  $AAAA  2B                         STORE_quick   ; inline operand = 11
  $AAAB  D1                         DEC
 >$AAAC  09                         LOADL_quick   ; inline operand = 9
  $AAAD  D7 A5 AA                   JUMPT_abs              $AAA5
 >$AAB0  0A                         LOADL_quick   ; inline operand = 10
  $AAB1  D0                         INC
  $AAB2  2A                         STORE_quick   ; inline operand = 10
  $AAB3  0A                         LOADL_quick   ; inline operand = 10
  $AAB4  56                         LOADR_qimm   ; inline operand = 6
  $AAB5  C6                         UCMPLT
  $AAB6  D7 80 AA                   JUMPT_abs              $AA80
  $AAB9  0B                         LOADL_quick   ; inline operand = 11
  $AABA  CF                         RETURN

; ============================================================
; sub $AABB   (frame_off=-4, body @ $AAC0)
; ============================================================
  $AAC0  41                         LOADL_qimm   ; inline operand = 1
  $AAC1  A9 50 7D                   BYTE_STORE_abs         $7D50
  $AAC4  60                         PUSH_qimm   ; inline operand = 0
  $AAC5  8E 78 AE                   PUSH_imm2              $AE78
  $AAC8  8E F0 00                   PUSH_imm2              $00F0
  $AACB  62                         PUSH_qimm   ; inline operand = 2
  $AACC  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AAD0  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AAD3  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AAD6  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $AADA  D8 E9 AA                   JUMPF_abs              $AAE9
  $AADD  40                         LOADL_qimm   ; inline operand = 0
  $AADE  A9 51 7D                   BYTE_STORE_abs         $7D51 (coop_side)
  $AAE1  8A F5 7B                   LOADL_imm2             $7BF5 (battle_side_records)
  $AAE4  2A                         STORE_quick   ; inline operand = 10
  $AAE5  4A                         LOADL_qimm   ; inline operand = 10
  $AAE6  D6 EE AA                   JUMP_abs               $AAEE
 >$AAE9  8A 07 7C                   LOADL_imm2             $7C07 (conquest_target_prov)
  $AAEC  2A                         STORE_quick   ; inline operand = 10
  $AAED  45                         LOADL_qimm   ; inline operand = 5
 >$AAEE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AAF1  0A                         LOADL_quick   ; inline operand = 10
  $AAF2  74                         ADD_qimm   ; inline operand = 4
  $AAF3  B0                         DEREF
  $AAF4  B3                         PUSHL
  $AAF5  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AAF9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AAFC  AC 77 AA                   CALL_abs               $AA77 (count_grid_units) {bytecode}
  $AAFF  CD                         SWAP
  $AB00  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB03  BB                         ADD
  $AB04  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB07  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AB0A  B3                         PUSHL
  $AB0B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB0E  B4                         POPR
  $AB0F  C9                         UCMPGE
  $AB10  D8 15 AB                   JUMPF_abs              $AB15
  $AB13  40                         LOADL_qimm   ; inline operand = 0
  $AB14  CF                         RETURN
 >$AB15  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AB18  B3                         PUSHL
  $AB19  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AB1C  B4                         POPR
  $AB1D  BC                         SUB
  $AB1E  B3                         PUSHL
  $AB1F  65                         PUSH_qimm   ; inline operand = 5
  $AB20  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AB24  CF                         RETURN

; ============================================================
; sub $AB25   (frame_off=-7, body @ $AB2A)
; ============================================================
  $AB2A  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AB2D  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AB31  2B                         STORE_quick   ; inline operand = 11
  $AB32  3B                         PUSH_quick   ; inline operand = 11
  $AB33  3C                         PUSH_quick   ; inline operand = 12
  $AB34  E9 2A 8E 04                CALL_abs_imm1          $8E2A (are_officers_bonded) {native}, $04
  $AB38  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AB3B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB3E  D8 45 AB                   JUMPF_abs              $AB45
  $AB41  4F                         LOADL_qimm   ; inline operand = 15
  $AB42  D6 46 AB                   JUMP_abs               $AB46
 >$AB45  45                         LOADL_qimm   ; inline operand = 5
 >$AB46  85 FB                      STORE_near             $FB
  $AB48  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB4B  D8 53 AB                   JUMPF_abs              $AB53
  $AB4E  89 F6                      BYTE_LOADL_imm1        -10
  $AB50  D6 54 AB                   JUMP_abs               $AB54
 >$AB53  40                         LOADL_qimm   ; inline operand = 0
 >$AB54  85 F9                      STORE_near             $F9
  $AB56  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AB59  D8 9A AB                   JUMPF_abs              $AB9A
  $AB5C  3B                         PUSH_quick   ; inline operand = 11
  $AB5D  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AB61  B3                         PUSHL
  $AB62  0C                         LOADL_quick   ; inline operand = 12
  $AB63  8F 21                      BYTE_ADD_imm1          +33
  $AB65  D3                         BYTE_DEREF
  $AB66  B4                         POPR
  $AB67  C0                         CMPEQ
  $AB68  D8 7B AB                   JUMPF_abs              $AB7B
  $AB6B  0C                         LOADL_quick   ; inline operand = 12
  $AB6C  8F 21                      BYTE_ADD_imm1          +33
  $AB6E  B3                         PUSHL
  $AB6F  8A FF 00                   LOADL_imm2             $00FF
  $AB72  D4                         BYTE_POPSTORE
  $AB73  62                         PUSH_qimm   ; inline operand = 2
  $AB74  0C                         LOADL_quick   ; inline operand = 12
  $AB75  77                         ADD_qimm   ; inline operand = 7
  $AB76  B4                         POPR
  $AB77  B3                         PUSHL
  $AB78  D3                         BYTE_DEREF
  $AB79  DB                         OR
  $AB7A  D4                         BYTE_POPSTORE
 >$AB7B  3C                         PUSH_quick   ; inline operand = 12
  $AB7C  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AB80  B3                         PUSHL
  $AB81  0B                         LOADL_quick   ; inline operand = 11
  $AB82  8F 21                      BYTE_ADD_imm1          +33
  $AB84  D3                         BYTE_DEREF
  $AB85  B4                         POPR
  $AB86  C0                         CMPEQ
  $AB87  D8 9A AB                   JUMPF_abs              $AB9A
  $AB8A  0B                         LOADL_quick   ; inline operand = 11
  $AB8B  8F 21                      BYTE_ADD_imm1          +33
  $AB8D  B3                         PUSHL
  $AB8E  8A FF 00                   LOADL_imm2             $00FF
  $AB91  D4                         BYTE_POPSTORE
  $AB92  62                         PUSH_qimm   ; inline operand = 2
  $AB93  0B                         LOADL_quick   ; inline operand = 11
  $AB94  77                         ADD_qimm   ; inline operand = 7
  $AB95  B4                         POPR
  $AB96  B3                         PUSHL
  $AB97  D3                         BYTE_DEREF
  $AB98  DB                         OR
  $AB99  D4                         BYTE_POPSTORE
 >$AB9A  3B                         PUSH_quick   ; inline operand = 11
  $AB9B  3C                         PUSH_quick   ; inline operand = 12
  $AB9C  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $ABA0  D8 B8 AB                   JUMPF_abs              $ABB8
  $ABA3  45                         LOADL_qimm   ; inline operand = 5
  $ABA4  CD                         SWAP
  $ABA5  81 FB                      LOADL_near             $FB
  $ABA7  BB                         ADD
  $ABA8  85 FB                      STORE_near             $FB
  $ABAA  45                         LOADL_qimm   ; inline operand = 5
  $ABAB  CD                         SWAP
  $ABAC  81 F9                      LOADL_near             $F9
  $ABAE  BC                         SUB
  $ABAF  85 F9                      STORE_near             $F9
  $ABB1  60                         PUSH_qimm   ; inline operand = 0
  $ABB2  3B                         PUSH_quick   ; inline operand = 11
  $ABB3  3C                         PUSH_quick   ; inline operand = 12
  $ABB4  E9 D3 90 06                CALL_abs_imm1          $90D3 (break_alliance) {native}, $06
 >$ABB8  87 F9                      PUSH_near              $F9
  $ABBA  3C                         PUSH_quick   ; inline operand = 12
  $ABBB  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $ABBF  87 FB                      PUSH_near              $FB
  $ABC1  3C                         PUSH_quick   ; inline operand = 12
  $ABC2  3B                         PUSH_quick   ; inline operand = 11
  $ABC3  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $ABC7  CF                         RETURN

; ============================================================
; sub $ABC8   (frame_off=-10, body @ $ABCD)
; ============================================================
  $ABCD  AA 6C 7D                   PUSH_abs               $7D6C (transfer_troops)
  $ABD0  3C                         PUSH_quick   ; inline operand = 12
  $ABD1  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $ABD5  51                         LOADR_qimm   ; inline operand = 1
  $ABD6  BE                         URSHIFT
  $ABD7  B3                         PUSHL
  $ABD8  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $ABDC  B3                         PUSHL
  $ABDD  8E F4 01                   PUSH_imm2              $01F4
  $ABE0  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $ABE4  29                         STORE_quick   ; inline operand = 9
  $ABE5  8E CC AE                   PUSH_imm2              $AECC
  $ABE8  8E E0 00                   PUSH_imm2              $00E0
  $ABEB  62                         PUSH_qimm   ; inline operand = 2
  $ABEC  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $ABF0  69                         PUSH_qimm   ; inline operand = 9
  $ABF1  3C                         PUSH_quick   ; inline operand = 12
  $ABF2  8E 75 BB                   PUSH_imm2              $BB75
  $ABF5  8E E0 00                   PUSH_imm2              $00E0
  $ABF8  62                         PUSH_qimm   ; inline operand = 2
  $ABF9  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $ABFD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AC00  40                         LOADL_qimm   ; inline operand = 0
  $AC01  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC04  40                         LOADL_qimm   ; inline operand = 0
  $AC05  2A                         STORE_quick   ; inline operand = 10
  $AC06  40                         LOADL_qimm   ; inline operand = 0
  $AC07  D6 45 AC                   JUMP_abs               $AC45
 >$AC0A  08                         LOADL_quick   ; inline operand = 8
  $AC0B  D2                         LSHIFT1
  $AC0C  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AC0F  BB                         ADD
  $AC10  B0                         DEREF
  $AC11  27                         STORE_quick   ; inline operand = 7
  $AC12  7C                         ADD_qimm   ; inline operand = 12
  $AC13  B0                         DEREF
  $AC14  8B 1E                      BYTE_LOADR_imm1        +30
  $AC16  C6                         UCMPLT
  $AC17  D7 43 AC                   JUMPT_abs              $AC43
  $AC1A  37                         PUSH_quick   ; inline operand = 7
  $AC1B  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $AC1F  D8 3D AC                   JUMPF_abs              $AC3D
  $AC22  08                         LOADL_quick   ; inline operand = 8
  $AC23  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $AC26  BB                         ADD
  $AC27  B3                         PUSHL
  $AC28  41                         LOADL_qimm   ; inline operand = 1
  $AC29  D4                         BYTE_POPSTORE
  $AC2A  37                         PUSH_quick   ; inline operand = 7
  $AC2B  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $AC2F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC32  D0                         INC
  $AC33  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC36  07                         LOADL_quick   ; inline operand = 7
  $AC37  7C                         ADD_qimm   ; inline operand = 12
  $AC38  B0                         DEREF
  $AC39  CD                         SWAP
  $AC3A  0A                         LOADL_quick   ; inline operand = 10
  $AC3B  BB                         ADD
  $AC3C  2A                         STORE_quick   ; inline operand = 10
 >$AC3D  0A                         LOADL_quick   ; inline operand = 10
  $AC3E  19                         LOADR_quick   ; inline operand = 9
  $AC3F  C8                         UCMPGT
  $AC40  D7 5C AC                   JUMPT_abs              $AC5C
 >$AC43  08                         LOADL_quick   ; inline operand = 8
  $AC44  D0                         INC
 >$AC45  28                         STORE_quick   ; inline operand = 8
  $AC46  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AC49  B3                         PUSHL
  $AC4A  08                         LOADL_quick   ; inline operand = 8
  $AC4B  B4                         POPR
  $AC4C  C6                         UCMPLT
  $AC4D  D8 5C AC                   JUMPF_abs              $AC5C
  $AC50  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC53  B3                         PUSHL
  $AC54  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC57  B4                         POPR
  $AC58  C6                         UCMPLT
  $AC59  D7 0A AC                   JUMPT_abs              $AC0A
 >$AC5C  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC5F  50                         LOADR_qimm   ; inline operand = 0
  $AC60  C8                         UCMPGT
  $AC61  D8 68 AC                   JUMPF_abs              $AC68
  $AC64  0A                         LOADL_quick   ; inline operand = 10
  $AC65  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
 >$AC68  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC6B  CF                         RETURN

; ============================================================
; sub $AC6C   (frame_off=-5, body @ $AC71)
; ============================================================
  $AC71  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $AC74  D6 D1 AC                   JUMP_abs               $ACD1
 >$AC77  64                         PUSH_qimm   ; inline operand = 4
  $AC78  3B                         PUSH_quick   ; inline operand = 11
  $AC79  E9 C8 AB 04                CALL_abs_imm1          $ABC8 (gather_draft_officers) {bytecode}, $04
  $AC7D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AC80  D8 CF AC                   JUMPF_abs              $ACCF
  $AC83  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AC86  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AC8A  D7 BF AC                   JUMPT_abs              $ACBF
  $AC8D  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $AC90  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AC94  D7 BF AC                   JUMPT_abs              $ACBF
  $AC97  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AC9A  60                         PUSH_qimm   ; inline operand = 0
  $AC9B  A4 36 7D                   LOADL_abs              $7D36 (recruit_target_prov)
  $AC9E  B0                         DEREF
  $AC9F  B3                         PUSHL
  $ACA0  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACA4  B3                         PUSHL
  $ACA5  8E 2C BF                   PUSH_imm2              $BF2C (msg_has_sent)
  $ACA8  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $ACAC  AA 76 7D                   PUSH_abs               $7D76 (redistrib_total)
  $ACAF  60                         PUSH_qimm   ; inline operand = 0
  $ACB0  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $ACB3  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ACB7  B3                         PUSHL
  $ACB8  8E 39 BF                   PUSH_imm2              $BF39 (msg_soldiers_w)
  $ACBB  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
 >$ACBF  40                         LOADL_qimm   ; inline operand = 0
  $ACC0  A8 76 7D                   STORE_abs              $7D76 (redistrib_total)
  $ACC3  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ACC6  B3                         PUSHL
  $ACC7  60                         PUSH_qimm   ; inline operand = 0
  $ACC8  3B                         PUSH_quick   ; inline operand = 11
  $ACC9  E9 0A B7 06                CALL_abs_imm1          $B70A (stage_march_group) {bytecode}, $06
  $ACCD  41                         LOADL_qimm   ; inline operand = 1
  $ACCE  CF                         RETURN
 >$ACCF  0A                         LOADL_quick   ; inline operand = 10
  $ACD0  72                         ADD_qimm   ; inline operand = 2
 >$ACD1  2A                         STORE_quick   ; inline operand = 10
  $ACD2  0A                         LOADL_quick   ; inline operand = 10
  $ACD3  B0                         DEREF
  $ACD4  2B                         STORE_quick   ; inline operand = 11
  $ACD5  D7 77 AC                   JUMPT_abs              $AC77
  $ACD8  8D FB                      BYTE_PUSH_imm1         -5
  $ACDA  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $ACDD  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $ACE1  65                         PUSH_qimm   ; inline operand = 5
  $ACE2  AA 36 7D                   PUSH_abs               $7D36 (recruit_target_prov)
  $ACE5  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $ACE8  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $ACEC  40                         LOADL_qimm   ; inline operand = 0
  $ACED  CF                         RETURN

; ============================================================
; sub $ACEE   (frame_off=-5, body @ $ACF3)
; ============================================================
  $ACF3  61                         PUSH_qimm   ; inline operand = 1
  $ACF4  0C                         LOADL_quick   ; inline operand = 12
  $ACF5  B0                         DEREF
  $ACF6  B3                         PUSHL
  $ACF7  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $ACFB  51                         LOADR_qimm   ; inline operand = 1
  $ACFC  BE                         URSHIFT
  $ACFD  8F 32                      BYTE_ADD_imm1          +50
  $ACFF  B3                         PUSHL
  $AD00  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AD04  D7 09 AD                   JUMPT_abs              $AD09
  $AD07  40                         LOADL_qimm   ; inline operand = 0
  $AD08  CF                         RETURN
 >$AD09  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $AD0C  D6 69 AD                   JUMP_abs               $AD69
 >$AD0F  65                         PUSH_qimm   ; inline operand = 5
  $AD10  3B                         PUSH_quick   ; inline operand = 11
  $AD11  E9 C8 AB 04                CALL_abs_imm1          $ABC8 (gather_draft_officers) {bytecode}, $04
  $AD15  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AD18  D8 67 AD                   JUMPF_abs              $AD67
  $AD1B  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AD1E  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AD22  D7 56 AD                   JUMPT_abs              $AD56
  $AD25  3C                         PUSH_quick   ; inline operand = 12
  $AD26  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $AD2A  D7 56 AD                   JUMPT_abs              $AD56
  $AD2D  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AD30  60                         PUSH_qimm   ; inline operand = 0
  $AD31  0C                         LOADL_quick   ; inline operand = 12
  $AD32  B0                         DEREF
  $AD33  B3                         PUSHL
  $AD34  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AD38  B3                         PUSHL
  $AD39  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AD3D  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AD40  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $AD44  D0                         INC
  $AD45  B3                         PUSHL
  $AD46  60                         PUSH_qimm   ; inline operand = 0
  $AD47  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $AD4A  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AD4E  B3                         PUSHL
  $AD4F  8E 4A BF                   PUSH_imm2              $BF4A (msg_and_have_attacked_province_w)
  $AD52  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
 >$AD56  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AD59  B3                         PUSHL
  $AD5A  61                         PUSH_qimm   ; inline operand = 1
  $AD5B  3B                         PUSH_quick   ; inline operand = 11
  $AD5C  E9 0A B7 06                CALL_abs_imm1          $B70A (stage_march_group) {bytecode}, $06
  $AD60  3C                         PUSH_quick   ; inline operand = 12
  $AD61  E9 25 AB 02                CALL_abs_imm1          $AB25 (update_diplomacy_on_recruit) {bytecode}, $02
  $AD65  41                         LOADL_qimm   ; inline operand = 1
  $AD66  CF                         RETURN
 >$AD67  0A                         LOADL_quick   ; inline operand = 10
  $AD68  72                         ADD_qimm   ; inline operand = 2
 >$AD69  2A                         STORE_quick   ; inline operand = 10
  $AD6A  0A                         LOADL_quick   ; inline operand = 10
  $AD6B  B0                         DEREF
  $AD6C  2B                         STORE_quick   ; inline operand = 11
  $AD6D  D7 0F AD                   JUMPT_abs              $AD0F
  $AD70  40                         LOADL_qimm   ; inline operand = 0
  $AD71  CF                         RETURN

; ============================================================
; sub $AD72   (frame_off=-4, body @ $AD77)
; ============================================================
  $AD77  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $AD7A  2A                         STORE_quick   ; inline operand = 10
  $AD7B  40                         LOADL_qimm   ; inline operand = 0
  $AD7C  2B                         STORE_quick   ; inline operand = 11
  $AD7D  D6 B4 AD                   JUMP_abs               $ADB4
 >$AD80  3A                         PUSH_quick   ; inline operand = 10
  $AD81  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AD85  1C                         LOADR_quick   ; inline operand = 12
  $AD86  C0                         CMPEQ
  $AD87  D8 9F AD                   JUMPF_abs              $AD9F
  $AD8A  60                         PUSH_qimm   ; inline operand = 0
  $AD8B  3A                         PUSH_quick   ; inline operand = 10
  $AD8C  E9 3F 96 04                CALL_abs_imm1          $963F (is_valid_recruit_province) {native}, $04
  $AD90  D8 9F AD                   JUMPF_abs              $AD9F
  $AD93  8D 40                      BYTE_PUSH_imm1         +64
  $AD95  0A                         LOADL_quick   ; inline operand = 10
  $AD96  8F 11                      BYTE_ADD_imm1          +17
  $AD98  B4                         POPR
  $AD99  B3                         PUSHL
  $AD9A  D3                         BYTE_DEREF
  $AD9B  DB                         OR
  $AD9C  D6 A9 AD                   JUMP_abs               $ADA9
 >$AD9F  8E BF 00                   PUSH_imm2              $00BF
  $ADA2  0A                         LOADL_quick   ; inline operand = 10
  $ADA3  8F 11                      BYTE_ADD_imm1          +17
  $ADA5  B4                         POPR
  $ADA6  B3                         PUSHL
  $ADA7  D3                         BYTE_DEREF
  $ADA8  DA                         AND
 >$ADA9  D4                         BYTE_POPSTORE
  $ADAA  0B                         LOADL_quick   ; inline operand = 11
  $ADAB  D0                         INC
  $ADAC  2B                         STORE_quick   ; inline operand = 11
  $ADAD  D1                         DEC
  $ADAE  0A                         LOADL_quick   ; inline operand = 10
  $ADAF  8F 19                      BYTE_ADD_imm1          +25
  $ADB1  2A                         STORE_quick   ; inline operand = 10
  $ADB2  8F E7                      BYTE_ADD_imm1          -25
 >$ADB4  0B                         LOADL_quick   ; inline operand = 11
  $ADB5  8B 29                      BYTE_LOADR_imm1        +41
  $ADB7  C6                         UCMPLT
  $ADB8  D7 80 AD                   JUMPT_abs              $AD80
  $ADBB  CF                         RETURN

; ============================================================
; sub $ADBC   (frame_off=-4, body @ $ADC1)
; ============================================================
  $ADC1  0C                         LOADL_quick   ; inline operand = 12
  $ADC2  72                         ADD_qimm   ; inline operand = 2
  $ADC3  B0                         DEREF
  $ADC4  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $ADC7  3C                         PUSH_quick   ; inline operand = 12
  $ADC8  E9 72 AD 02                CALL_abs_imm1          $AD72 (highlight_recruit_targets2) {bytecode}, $02
  $ADCC  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $ADCF  8E 6F BF                   PUSH_imm2              $BF6F (msg_launch_joint_attack_from_where)
  $ADD2  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
 >$ADD6  61                         PUSH_qimm   ; inline operand = 1
  $ADD7  8E A5 B8                   PUSH_imm2              $B8A5
  $ADDA  8E E0 00                   PUSH_imm2              $00E0
  $ADDD  62                         PUSH_qimm   ; inline operand = 2
  $ADDE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $ADE2  2B                         STORE_quick   ; inline operand = 11
  $ADE3  0B                         LOADL_quick   ; inline operand = 11
  $ADE4  8B FF                      BYTE_LOADR_imm1        -1
  $ADE6  C0                         CMPEQ
  $ADE7  D8 F0 AD                   JUMPF_abs              $ADF0
  $ADEA  40                         LOADL_qimm   ; inline operand = 0
  $ADEB  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $ADEE  40                         LOADL_qimm   ; inline operand = 0
  $ADEF  CF                         RETURN
 >$ADF0  0B                         LOADL_quick   ; inline operand = 11
  $ADF1  D1                         DEC
  $ADF2  B3                         PUSHL
  $ADF3  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $ADF7  2A                         STORE_quick   ; inline operand = 10
  $ADF8  61                         PUSH_qimm   ; inline operand = 1
  $ADF9  3A                         PUSH_quick   ; inline operand = 10
  $ADFA  E9 FD B7 04                CALL_abs_imm1          $B7FD (select_and_confirm_officers) {bytecode}, $04
  $ADFE  D8 D6 AD                   JUMPF_abs              $ADD6
  $AE01  3C                         PUSH_quick   ; inline operand = 12
  $AE02  E9 25 AB 02                CALL_abs_imm1          $AB25 (update_diplomacy_on_recruit) {bytecode}, $02
  $AE06  40                         LOADL_qimm   ; inline operand = 0
  $AE07  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $AE0A  41                         LOADL_qimm   ; inline operand = 1
  $AE0B  CF                         RETURN

; ============================================================
; sub $AE0C   (frame_off=-2, body @ $AE11)
; ============================================================
  $AE11  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
 >$AE14  60                         PUSH_qimm   ; inline operand = 0
  $AE15  61                         PUSH_qimm   ; inline operand = 1
  $AE16  66                         PUSH_qimm   ; inline operand = 6
  $AE17  E9 5C B3 06                CALL_abs_imm1          $B35C (select_target_province) {bytecode}, $06
  $AE1B  2B                         STORE_quick   ; inline operand = 11
  $AE1C  0B                         LOADL_quick   ; inline operand = 11
  $AE1D  D7 32 AE                   JUMPT_abs              $AE32
  $AE20  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $AE23  8E 8F BF                   PUSH_imm2              $BF8F (msg_struggle_through_by_ourselves)
  $AE26  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AE2A  AC 69 CC                   CALL_abs               $CC69 (read_button_p0_cc69) {bytecode}
  $AE2D  D8 14 AE                   JUMPF_abs              $AE14
  $AE30  40                         LOADL_qimm   ; inline operand = 0
  $AE31  CF                         RETURN
 >$AE32  0B                         LOADL_quick   ; inline operand = 11
  $AE33  1C                         LOADR_quick   ; inline operand = 12
  $AE34  C0                         CMPEQ
  $AE35  D7 14 AE                   JUMPT_abs              $AE14
  $AE38  60                         PUSH_qimm   ; inline operand = 0
  $AE39  3B                         PUSH_quick   ; inline operand = 11
  $AE3A  E9 A1 96 04                CALL_abs_imm1          $96A1 (build_target_province_list) {native}, $04
  $AE3E  D7 49 AE                   JUMPT_abs              $AE49
  $AE41  66                         PUSH_qimm   ; inline operand = 6
  $AE42  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $AE46  D6 14 AE                   JUMP_abs               $AE14
 >$AE49  89 80                      BYTE_LOADL_imm1        -128
  $AE4B  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $AE4E  8D 1B                      BYTE_PUSH_imm1         +27
  $AE50  60                         PUSH_qimm   ; inline operand = 0
  $AE51  62                         PUSH_qimm   ; inline operand = 2
  $AE52  69                         PUSH_qimm   ; inline operand = 9
  $AE53  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $AE56  8E 75 BB                   PUSH_imm2              $BB75
  $AE59  8E E0 00                   PUSH_imm2              $00E0
  $AE5C  62                         PUSH_qimm   ; inline operand = 2
  $AE5D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AE61  B3                         PUSHL
  $AE62  63                         PUSH_qimm   ; inline operand = 3
  $AE63  8E 56 B3                   PUSH_imm2              $B356
  $AE66  8E E0 00                   PUSH_imm2              $00E0
  $AE69  62                         PUSH_qimm   ; inline operand = 2
  $AE6A  E9 12 F4 10                CALL_abs_imm1          $F412 (call_in_bank) {native}, $10
  $AE6E  A8 38 7D                   STORE_abs              $7D38 (cmd_officer)
  $AE71  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AE74  D8 14 AE                   JUMPF_abs              $AE14
  $AE77  45                         LOADL_qimm   ; inline operand = 5
  $AE78  A9 30 7D                   BYTE_STORE_abs         $7D30 (cmd_type)
  $AE7B  0B                         LOADL_quick   ; inline operand = 11
  $AE7C  72                         ADD_qimm   ; inline operand = 2
  $AE7D  B0                         DEREF
  $AE7E  A8 34 7D                   STORE_abs              $7D34 (cmd_target)
  $AE81  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AE84  3B                         PUSH_quick   ; inline operand = 11
  $AE85  E9 71 86 04                CALL_abs_imm1          $8671 (score_develop_arms) {native}, $04
  $AE89  B3                         PUSHL
  $AE8A  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $AE8E  D8 95 AE                   JUMPF_abs              $AE95
  $AE91  40                         LOADL_qimm   ; inline operand = 0
  $AE92  D6 96 AE                   JUMP_abs               $AE96
 >$AE95  41                         LOADL_qimm   ; inline operand = 1
 >$AE96  A9 32 7D                   BYTE_STORE_abs         $7D32 (cmd_result)
  $AE99  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AE9C  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AE9F  8E C1 AA                   PUSH_imm2              $AAC1
  $AEA2  8E E0 00                   PUSH_imm2              $00E0
  $AEA5  62                         PUSH_qimm   ; inline operand = 2
  $AEA6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AEAA  8D 64                      BYTE_PUSH_imm1         +100
  $AEAC  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AEAF  7C                         ADD_qimm   ; inline operand = 12
  $AEB0  B4                         POPR
  $AEB1  B3                         PUSHL
  $AEB2  B0                         DEREF
  $AEB3  B5                         MULT
  $AEB4  B1                         POPSTORE
  $AEB5  AA 38 7D                   PUSH_abs               $7D38 (cmd_officer)
  $AEB8  40                         LOADL_qimm   ; inline operand = 0
  $AEB9  B1                         POPSTORE
  $AEBA  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $AEBD  A8 5D 7C                   STORE_abs              $7C5D (captured_commander)
  $AEC0  42                         LOADL_qimm   ; inline operand = 2
  $AEC1  A9 2B 7C                   BYTE_STORE_abs         $7C2B
  $AEC4  41                         LOADL_qimm   ; inline operand = 1
  $AEC5  CF                         RETURN

; ============================================================
; sub $AEC6   (frame_off=-6, body @ $AECB)
; ============================================================
  $AECB  0D                         LOADL_quick   ; inline operand = 13
  $AECC  7C                         ADD_qimm   ; inline operand = 12
  $AECD  B0                         DEREF
  $AECE  2A                         STORE_quick   ; inline operand = 10
  $AECF  0D                         LOADL_quick   ; inline operand = 13
  $AED0  7C                         ADD_qimm   ; inline operand = 12
  $AED1  B3                         PUSHL
  $AED2  40                         LOADL_qimm   ; inline operand = 0
  $AED3  B1                         POPSTORE
  $AED4  0D                         LOADL_quick   ; inline operand = 13
  $AED5  8F 10                      BYTE_ADD_imm1          +16
  $AED7  B3                         PUSHL
  $AED8  89 64                      BYTE_LOADL_imm1        +100
  $AEDA  D4                         BYTE_POPSTORE
  $AEDB  0C                         LOADL_quick   ; inline operand = 12
  $AEDC  72                         ADD_qimm   ; inline operand = 2
  $AEDD  D6 03 AF                   JUMP_abs               $AF03
 >$AEE0  0D                         LOADL_quick   ; inline operand = 13
  $AEE1  1B                         LOADR_quick   ; inline operand = 11
  $AEE2  C1                         CMPNE
  $AEE3  D8 02 AF                   JUMPF_abs              $AF02
  $AEE6  3A                         PUSH_quick   ; inline operand = 10
  $AEE7  0D                         LOADL_quick   ; inline operand = 13
  $AEE8  7C                         ADD_qimm   ; inline operand = 12
  $AEE9  B0                         DEREF
  $AEEA  B3                         PUSHL
  $AEEB  89 64                      BYTE_LOADL_imm1        +100
  $AEED  B4                         POPR
  $AEEE  BC                         SUB
  $AEEF  B3                         PUSHL
  $AEF0  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $AEF4  29                         STORE_quick   ; inline operand = 9
  $AEF5  39                         PUSH_quick   ; inline operand = 9
  $AEF6  0D                         LOADL_quick   ; inline operand = 13
  $AEF7  7C                         ADD_qimm   ; inline operand = 12
  $AEF8  B4                         POPR
  $AEF9  B3                         PUSHL
  $AEFA  B0                         DEREF
  $AEFB  BB                         ADD
  $AEFC  B1                         POPSTORE
  $AEFD  09                         LOADL_quick   ; inline operand = 9
  $AEFE  CD                         SWAP
  $AEFF  0A                         LOADL_quick   ; inline operand = 10
  $AF00  BC                         SUB
  $AF01  2A                         STORE_quick   ; inline operand = 10
 >$AF02  0B                         LOADL_quick   ; inline operand = 11
 >$AF03  B0                         DEREF
  $AF04  2B                         STORE_quick   ; inline operand = 11
  $AF05  0B                         LOADL_quick   ; inline operand = 11
  $AF06  D8 0D AF                   JUMPF_abs              $AF0D
  $AF09  0A                         LOADL_quick   ; inline operand = 10
  $AF0A  D7 E0 AE                   JUMPT_abs              $AEE0
 >$AF0D  CF                         RETURN

; ============================================================
; sub $AF0E   (frame_off=-6, body @ $AF13)
; ============================================================
  $AF13  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AF16  72                         ADD_qimm   ; inline operand = 2
  $AF17  B0                         DEREF
  $AF18  B3                         PUSHL
  $AF19  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AF1D  56                         LOADR_qimm   ; inline operand = 6
  $AF1E  C6                         UCMPLT
  $AF1F  D8 23 AF                   JUMPF_abs              $AF23
  $AF22  CF                         RETURN
 >$AF23  A4 2F 78                   LOADL_abs              $782F (active_record)
  $AF26  72                         ADD_qimm   ; inline operand = 2
  $AF27  B0                         DEREF
  $AF28  D6 63 AF                   JUMP_abs               $AF63
 >$AF2B  0A                         LOADL_quick   ; inline operand = 10
  $AF2C  78                         ADD_qimm   ; inline operand = 8
  $AF2D  D3                         BYTE_DEREF
  $AF2E  8B 64                      BYTE_LOADR_imm1        +100
  $AF30  C0                         CMPEQ
  $AF31  D8 62 AF                   JUMPF_abs              $AF62
  $AF34  3A                         PUSH_quick   ; inline operand = 10
  $AF35  8E 7B B6                   PUSH_imm2              $B67B
  $AF38  8E E0 00                   PUSH_imm2              $00E0
  $AF3B  62                         PUSH_qimm   ; inline operand = 2
  $AF3C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $AF40  8B 50                      BYTE_LOADR_imm1        +80
  $AF42  C6                         UCMPLT
  $AF43  D8 62 AF                   JUMPF_abs              $AF62
  $AF46  3A                         PUSH_quick   ; inline operand = 10
  $AF47  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $AF4B  D8 62 AF                   JUMPF_abs              $AF62
  $AF4E  60                         PUSH_qimm   ; inline operand = 0
  $AF4F  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $AF52  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AF56  B3                         PUSHL
  $AF57  60                         PUSH_qimm   ; inline operand = 0
  $AF58  3A                         PUSH_quick   ; inline operand = 10
  $AF59  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $AF5D  B4                         POPR
  $AF5E  DA                         AND
  $AF5F  D8 69 AF                   JUMPF_abs              $AF69
 >$AF62  0A                         LOADL_quick   ; inline operand = 10
 >$AF63  B0                         DEREF
  $AF64  2A                         STORE_quick   ; inline operand = 10
  $AF65  0A                         LOADL_quick   ; inline operand = 10
  $AF66  D7 2B AF                   JUMPT_abs              $AF2B
 >$AF69  0A                         LOADL_quick   ; inline operand = 10
  $AF6A  D7 6E AF                   JUMPT_abs              $AF6E
  $AF6D  CF                         RETURN
 >$AF6E  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $AF71  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $AF75  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AF78  40                         LOADL_qimm   ; inline operand = 0
  $AF79  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF7C  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $AF7F  72                         ADD_qimm   ; inline operand = 2
  $AF80  D6 9F AF                   JUMP_abs               $AF9F
 >$AF83  09                         LOADL_quick   ; inline operand = 9
  $AF84  72                         ADD_qimm   ; inline operand = 2
  $AF85  D3                         BYTE_DEREF
  $AF86  52                         LOADR_qimm   ; inline operand = 2
  $AF87  DA                         AND
  $AF88  D8 9E AF                   JUMPF_abs              $AF9E
  $AF8B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AF8E  B3                         PUSHL
  $AF8F  09                         LOADL_quick   ; inline operand = 9
  $AF90  7A                         ADD_qimm   ; inline operand = 10
  $AF91  D3                         BYTE_DEREF
  $AF92  B4                         POPR
  $AF93  C0                         CMPEQ
  $AF94  D8 9E AF                   JUMPF_abs              $AF9E
  $AF97  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AF9A  D0                         INC
  $AF9B  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$AF9E  09                         LOADL_quick   ; inline operand = 9
 >$AF9F  B0                         DEREF
  $AFA0  29                         STORE_quick   ; inline operand = 9
  $AFA1  09                         LOADL_quick   ; inline operand = 9
  $AFA2  D7 83 AF                   JUMPT_abs              $AF83
  $AFA5  A4 34 7D                   LOADL_abs              $7D34 (cmd_target)
  $AFA8  72                         ADD_qimm   ; inline operand = 2
  $AFA9  B0                         DEREF
  $AFAA  B3                         PUSHL
  $AFAB  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $AFAF  52                         LOADR_qimm   ; inline operand = 2
  $AFB0  BE                         URSHIFT
  $AFB1  B3                         PUSHL
  $AFB2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFB5  B4                         POPR
  $AFB6  C8                         UCMPGT
  $AFB7  D8 BB AF                   JUMPF_abs              $AFBB
  $AFBA  CF                         RETURN
 >$AFBB  3A                         PUSH_quick   ; inline operand = 10
  $AFBC  AA 2F 78                   PUSH_abs               $782F (active_record)
  $AFBF  8E C1 AA                   PUSH_imm2              $AAC1
  $AFC2  8E E0 00                   PUSH_imm2              $00E0
  $AFC5  62                         PUSH_qimm   ; inline operand = 2
  $AFC6  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $AFCA  8E F7 00                   PUSH_imm2              $00F7
  $AFCD  0A                         LOADL_quick   ; inline operand = 10
  $AFCE  72                         ADD_qimm   ; inline operand = 2
  $AFCF  B4                         POPR
  $AFD0  B3                         PUSHL
  $AFD1  D3                         BYTE_DEREF
  $AFD2  DA                         AND
  $AFD3  D4                         BYTE_POPSTORE
  $AFD4  6F                         PUSH_qimm   ; inline operand = 15
  $AFD5  0A                         LOADL_quick   ; inline operand = 10
  $AFD6  73                         ADD_qimm   ; inline operand = 3
  $AFD7  B4                         POPR
  $AFD8  B3                         PUSHL
  $AFD9  D3                         BYTE_DEREF
  $AFDA  DA                         AND
  $AFDB  D4                         BYTE_POPSTORE
  $AFDC  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AFDF  74                         ADD_qimm   ; inline operand = 4
  $AFE0  B0                         DEREF
  $AFE1  1A                         LOADR_quick   ; inline operand = 10
  $AFE2  C0                         CMPEQ
  $AFE3  D8 ED AF                   JUMPF_abs              $AFED
  $AFE6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $AFE9  74                         ADD_qimm   ; inline operand = 4
  $AFEA  B3                         PUSHL
  $AFEB  40                         LOADL_qimm   ; inline operand = 0
  $AFEC  B1                         POPSTORE
 >$AFED  0A                         LOADL_quick   ; inline operand = 10
  $AFEE  72                         ADD_qimm   ; inline operand = 2
  $AFEF  D3                         BYTE_DEREF
  $AFF0  52                         LOADR_qimm   ; inline operand = 2
  $AFF1  DA                         AND
  $AFF2  D8 07 B0                   JUMPF_abs              $B007
  $AFF5  3A                         PUSH_quick   ; inline operand = 10
  $AFF6  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $AFF9  8E 84 A7                   PUSH_imm2              $A784
  $AFFC  8E E0 00                   PUSH_imm2              $00E0
  $AFFF  62                         PUSH_qimm   ; inline operand = 2
  $B000  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B004  D6 3B B0                   JUMP_abs               $B03B
 >$B007  3A                         PUSH_quick   ; inline operand = 10
  $B008  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B00B  E9 C6 AE 04                CALL_abs_imm1          $AEC6 (redistribute_loyalty) {bytecode}, $04
  $B00F  0A                         LOADL_quick   ; inline operand = 10
  $B010  7A                         ADD_qimm   ; inline operand = 10
  $B011  B3                         PUSHL
  $B012  0A                         LOADL_quick   ; inline operand = 10
  $B013  77                         ADD_qimm   ; inline operand = 7
  $B014  D3                         BYTE_DEREF
  $B015  D4                         BYTE_POPSTORE
  $B016  0A                         LOADL_quick   ; inline operand = 10
  $B017  7B                         ADD_qimm   ; inline operand = 11
  $B018  B3                         PUSHL
  $B019  0A                         LOADL_quick   ; inline operand = 10
  $B01A  79                         ADD_qimm   ; inline operand = 9
  $B01B  D3                         BYTE_DEREF
  $B01C  D4                         BYTE_POPSTORE
  $B01D  0A                         LOADL_quick   ; inline operand = 10
  $B01E  77                         ADD_qimm   ; inline operand = 7
  $B01F  B3                         PUSHL
  $B020  8A FF 00                   LOADL_imm2             $00FF
  $B023  D4                         BYTE_POPSTORE
  $B024  3A                         PUSH_quick   ; inline operand = 10
  $B025  AA 34 7D                   PUSH_abs               $7D34 (cmd_target)
  $B028  8E 01 AA                   PUSH_imm2              $AA01
  $B02B  8E E0 00                   PUSH_imm2              $00E0
  $B02E  62                         PUSH_qimm   ; inline operand = 2
  $B02F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B033  62                         PUSH_qimm   ; inline operand = 2
  $B034  0A                         LOADL_quick   ; inline operand = 10
  $B035  72                         ADD_qimm   ; inline operand = 2
  $B036  B4                         POPR
  $B037  B3                         PUSHL
  $B038  D3                         BYTE_DEREF
  $B039  DB                         OR
  $B03A  D4                         BYTE_POPSTORE
 >$B03B  CF                         RETURN

; ============================================================
; sub $B03C   (frame_off=-9, body @ $B041)
; ============================================================
  $B041  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B044  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {native}, $02
  $B048  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B04B  40                         LOADL_qimm   ; inline operand = 0
  $B04C  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B04F  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B052  72                         ADD_qimm   ; inline operand = 2
  $B053  D6 BC B0                   JUMP_abs               $B0BC
 >$B056  38                         PUSH_quick   ; inline operand = 8
  $B057  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $B05B  D7 BB B0                   JUMPT_abs              $B0BB
  $B05E  08                         LOADL_quick   ; inline operand = 8
  $B05F  72                         ADD_qimm   ; inline operand = 2
  $B060  B0                         DEREF
  $B061  B0                         DEREF
  $B062  D6 B6 B0                   JUMP_abs               $B0B6
 >$B065  0B                         LOADL_quick   ; inline operand = 11
  $B066  B0                         DEREF
  $B067  2A                         STORE_quick   ; inline operand = 10
  $B068  0B                         LOADL_quick   ; inline operand = 11
  $B069  72                         ADD_qimm   ; inline operand = 2
  $B06A  D3                         BYTE_DEREF
  $B06B  52                         LOADR_qimm   ; inline operand = 2
  $B06C  DA                         AND
  $B06D  D8 FC B0                   JUMPF_abs              $B0FC
  $B070  0B                         LOADL_quick   ; inline operand = 11
  $B071  72                         ADD_qimm   ; inline operand = 2
  $B072  D3                         BYTE_DEREF
  $B073  8B 20                      BYTE_LOADR_imm1        +32
  $B075  DA                         AND
  $B076  D8 CC B0                   JUMPF_abs              $B0CC
  $B079  89 64                      BYTE_LOADL_imm1        +100
 >$B07B  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B07E  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B081  B3                         PUSHL
  $B082  E9 69 D1 02                CALL_abs_imm1          $D169 (roll_percent) {bytecode}, $02
  $B086  D8 B5 B0                   JUMPF_abs              $B0B5
  $B089  3B                         PUSH_quick   ; inline operand = 11
  $B08A  38                         PUSH_quick   ; inline operand = 8
  $B08B  E9 C6 AE 04                CALL_abs_imm1          $AEC6 (redistribute_loyalty) {bytecode}, $04
  $B08F  0B                         LOADL_quick   ; inline operand = 11
  $B090  72                         ADD_qimm   ; inline operand = 2
  $B091  D3                         BYTE_DEREF
  $B092  52                         LOADR_qimm   ; inline operand = 2
  $B093  DA                         AND
  $B094  D8 B5 B0                   JUMPF_abs              $B0B5
  $B097  3B                         PUSH_quick   ; inline operand = 11
  $B098  38                         PUSH_quick   ; inline operand = 8
  $B099  8E C1 AA                   PUSH_imm2              $AAC1
  $B09C  8E E0 00                   PUSH_imm2              $00E0
  $B09F  62                         PUSH_qimm   ; inline operand = 2
  $B0A0  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B0A4  3B                         PUSH_quick   ; inline operand = 11
  $B0A5  38                         PUSH_quick   ; inline operand = 8
  $B0A6  8E 84 A7                   PUSH_imm2              $A784
  $B0A9  8E E0 00                   PUSH_imm2              $00E0
  $B0AC  62                         PUSH_qimm   ; inline operand = 2
  $B0AD  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B0B1  41                         LOADL_qimm   ; inline operand = 1
  $B0B2  A2 F7 FF                   BYTE_STORE_far         $FFF7
 >$B0B5  0A                         LOADL_quick   ; inline operand = 10
 >$B0B6  2B                         STORE_quick   ; inline operand = 11
  $B0B7  0B                         LOADL_quick   ; inline operand = 11
  $B0B8  D7 65 B0                   JUMPT_abs              $B065
 >$B0BB  08                         LOADL_quick   ; inline operand = 8
 >$B0BC  B0                         DEREF
  $B0BD  28                         STORE_quick   ; inline operand = 8
  $B0BE  08                         LOADL_quick   ; inline operand = 8
  $B0BF  D7 56 B0                   JUMPT_abs              $B056
  $B0C2  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B0C5  D8 CB B0                   JUMPF_abs              $B0CB
  $B0C8  AC 14 9E                   CALL_abs               $9E14 {native}
 >$B0CB  CF                         RETURN
 >$B0CC  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B0CF  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B0D2  0B                         LOADL_quick   ; inline operand = 11
  $B0D3  74                         ADD_qimm   ; inline operand = 4
  $B0D4  D3                         BYTE_DEREF
  $B0D5  B3                         PUSHL
  $B0D6  3B                         PUSH_quick   ; inline operand = 11
  $B0D7  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $B0DB  B3                         PUSHL
  $B0DC  E9 16 84 02                CALL_abs_imm1          $8416 (get_lord_lead) {native}, $02
  $B0E0  B4                         POPR
  $B0E1  BB                         ADD
  $B0E2  51                         LOADR_qimm   ; inline operand = 1
  $B0E3  BE                         URSHIFT
  $B0E4  B3                         PUSHL
  $B0E5  DE FA FF                   LEAL_far               $FFFA
  $B0E8  B3                         PUSHL
  $B0E9  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $B0ED  65                         PUSH_qimm   ; inline operand = 5
  $B0EE  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B0F2  B3                         PUSHL
  $B0F3  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B0F6  D2                         LSHIFT1
  $B0F7  B4                         POPR
  $B0F8  BB                         ADD
  $B0F9  D6 7B B0                   JUMP_abs               $B07B
 >$B0FC  0B                         LOADL_quick   ; inline operand = 11
  $B0FD  73                         ADD_qimm   ; inline operand = 3
  $B0FE  D3                         BYTE_DEREF
  $B0FF  8C F0 00                   LOADR_imm2             $00F0
  $B102  DA                         AND
  $B103  D8 B5 B0                   JUMPF_abs              $B0B5
  $B106  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B109  53                         LOADR_qimm   ; inline operand = 3
  $B10A  B8                         UDIV
  $B10B  D6 7B B0                   JUMP_abs               $B07B

; ============================================================
; sub $B10E   (frame_off=-8, body @ $B113)
; ============================================================
  $B113  40                         LOADL_qimm   ; inline operand = 0
  $B114  2A                         STORE_quick   ; inline operand = 10
  $B115  40                         LOADL_qimm   ; inline operand = 0
  $B116  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B119  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B11C  D6 55 B1                   JUMP_abs               $B155
 >$B11F  09                         LOADL_quick   ; inline operand = 9
  $B120  72                         ADD_qimm   ; inline operand = 2
  $B121  D6 4D B1                   JUMP_abs               $B14D
 >$B124  3B                         PUSH_quick   ; inline operand = 11
  $B125  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B129  D7 4C B1                   JUMPT_abs              $B14C
  $B12C  0B                         LOADL_quick   ; inline operand = 11
  $B12D  74                         ADD_qimm   ; inline operand = 4
  $B12E  D3                         BYTE_DEREF
  $B12F  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B132  8B 50                      BYTE_LOADR_imm1        +80
  $B134  C9                         UCMPGE
  $B135  D8 4C B1                   JUMPF_abs              $B14C
  $B138  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $B13B  B3                         PUSHL
  $B13C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B13F  B4                         POPR
  $B140  C8                         UCMPGT
  $B141  D8 4C B1                   JUMPF_abs              $B14C
  $B144  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B147  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $B14A  0B                         LOADL_quick   ; inline operand = 11
  $B14B  2A                         STORE_quick   ; inline operand = 10
 >$B14C  0B                         LOADL_quick   ; inline operand = 11
 >$B14D  B0                         DEREF
  $B14E  2B                         STORE_quick   ; inline operand = 11
  $B14F  0B                         LOADL_quick   ; inline operand = 11
  $B150  D7 24 B1                   JUMPT_abs              $B124
  $B153  09                         LOADL_quick   ; inline operand = 9
  $B154  B0                         DEREF
 >$B155  29                         STORE_quick   ; inline operand = 9
  $B156  09                         LOADL_quick   ; inline operand = 9
  $B157  D7 1F B1                   JUMPT_abs              $B11F
  $B15A  0A                         LOADL_quick   ; inline operand = 10
  $B15B  D8 65 B1                   JUMPF_abs              $B165
  $B15E  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B161  74                         ADD_qimm   ; inline operand = 4
  $B162  B3                         PUSHL
  $B163  0A                         LOADL_quick   ; inline operand = 10
  $B164  B1                         POPSTORE
 >$B165  CF                         RETURN

; ============================================================
; sub $B166   (frame_off=+0, body @ $B16B)
; ============================================================
  $B16B  AC 0E B1                   CALL_abs               $B10E (pick_best_governor) {bytecode}
  $B16E  AC 3C B0                   CALL_abs               $B03C (process_defections) {bytecode}
  $B171  CF                         RETURN

; ============================================================
; sub $B172   (frame_off=-7, body @ $B177)
; ============================================================
  $B177  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B17A  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B17E  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B181  A4 40 7D                   LOADL_abs              $7D40 (diplo_target_ruler)
  $B184  72                         ADD_qimm   ; inline operand = 2
  $B185  B0                         DEREF
  $B186  2A                         STORE_quick   ; inline operand = 10
  $B187  3A                         PUSH_quick   ; inline operand = 10
  $B188  AA 40 7D                   PUSH_abs               $7D40 (diplo_target_ruler)
  $B18B  8E CE A9                   PUSH_imm2              $A9CE
  $B18E  8E E0 00                   PUSH_imm2              $00E0
  $B191  62                         PUSH_qimm   ; inline operand = 2
  $B192  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B196  0A                         LOADL_quick   ; inline operand = 10
  $B197  7E                         ADD_qimm   ; inline operand = 14
  $B198  B3                         PUSHL
  $B199  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B19C  D4                         BYTE_POPSTORE
  $B19D  0A                         LOADL_quick   ; inline operand = 10
  $B19E  8F 12                      BYTE_ADD_imm1          +18
  $B1A0  B3                         PUSHL
  $B1A1  8A FF 00                   LOADL_imm2             $00FF
  $B1A4  D4                         BYTE_POPSTORE
  $B1A5  0A                         LOADL_quick   ; inline operand = 10
  $B1A6  8F 13                      BYTE_ADD_imm1          +19
  $B1A8  B3                         PUSHL
  $B1A9  8A FF 00                   LOADL_imm2             $00FF
  $B1AC  D4                         BYTE_POPSTORE
  $B1AD  8E FB 00                   PUSH_imm2              $00FB
  $B1B0  0A                         LOADL_quick   ; inline operand = 10
  $B1B1  8F 10                      BYTE_ADD_imm1          +16
  $B1B3  B4                         POPR
  $B1B4  B3                         PUSHL
  $B1B5  D3                         BYTE_DEREF
  $B1B6  DA                         AND
  $B1B7  D4                         BYTE_POPSTORE
  $B1B8  0A                         LOADL_quick   ; inline operand = 10
  $B1B9  72                         ADD_qimm   ; inline operand = 2
  $B1BA  D6 01 B2                   JUMP_abs               $B201
 >$B1BD  3B                         PUSH_quick   ; inline operand = 11
  $B1BE  8E E2 A6                   PUSH_imm2              $A6E2
  $B1C1  8E E0 00                   PUSH_imm2              $00E0
  $B1C4  62                         PUSH_qimm   ; inline operand = 2
  $B1C5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B1C9  0B                         LOADL_quick   ; inline operand = 11
  $B1CA  77                         ADD_qimm   ; inline operand = 7
  $B1CB  B3                         PUSHL
  $B1CC  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B1CF  D4                         BYTE_POPSTORE
  $B1D0  0B                         LOADL_quick   ; inline operand = 11
  $B1D1  79                         ADD_qimm   ; inline operand = 9
  $B1D2  B3                         PUSHL
  $B1D3  41                         LOADL_qimm   ; inline operand = 1
  $B1D4  D4                         BYTE_POPSTORE
  $B1D5  0B                         LOADL_quick   ; inline operand = 11
  $B1D6  78                         ADD_qimm   ; inline operand = 8
  $B1D7  B3                         PUSHL
  $B1D8  8D 14                      BYTE_PUSH_imm1         +20
  $B1DA  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $B1DE  B3                         PUSHL
  $B1DF  AA 2C 78                   PUSH_abs               $782C (active_lord)
  $B1E2  3B                         PUSH_quick   ; inline operand = 11
  $B1E3  8E 98 B9                   PUSH_imm2              $B998
  $B1E6  8E E0 00                   PUSH_imm2              $00E0
  $B1E9  62                         PUSH_qimm   ; inline operand = 2
  $B1EA  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B1EE  8B 5A                      BYTE_LOADR_imm1        +90
  $B1F0  B5                         MULT
  $B1F1  B3                         PUSHL
  $B1F2  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $B1F6  51                         LOADR_qimm   ; inline operand = 1
  $B1F7  BE                         URSHIFT
  $B1F8  B3                         PUSHL
  $B1F9  89 64                      BYTE_LOADL_imm1        +100
  $B1FB  B4                         POPR
  $B1FC  BC                         SUB
  $B1FD  B4                         POPR
  $B1FE  BC                         SUB
  $B1FF  D4                         BYTE_POPSTORE
  $B200  0B                         LOADL_quick   ; inline operand = 11
 >$B201  B0                         DEREF
  $B202  2B                         STORE_quick   ; inline operand = 11
  $B203  0B                         LOADL_quick   ; inline operand = 11
  $B204  D7 BD B1                   JUMPT_abs              $B1BD
  $B207  3A                         PUSH_quick   ; inline operand = 10
  $B208  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B20B  8E 5B A9                   PUSH_imm2              $A95B
  $B20E  8E E0 00                   PUSH_imm2              $00E0
  $B211  62                         PUSH_qimm   ; inline operand = 2
  $B212  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B216  3A                         PUSH_quick   ; inline operand = 10
  $B217  8E 2C A4                   PUSH_imm2              $A42C
  $B21A  8E E0 00                   PUSH_imm2              $00E0
  $B21D  62                         PUSH_qimm   ; inline operand = 2
  $B21E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B222  AA 40 7D                   PUSH_abs               $7D40 (diplo_target_ruler)
  $B225  40                         LOADL_qimm   ; inline operand = 0
  $B226  B1                         POPSTORE
  $B227  AA 40 7D                   PUSH_abs               $7D40 (diplo_target_ruler)
  $B22A  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B22E  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $B231  BB                         ADD
  $B232  B3                         PUSHL
  $B233  40                         LOADL_qimm   ; inline operand = 0
  $B234  D4                         BYTE_POPSTORE
  $B235  A5 09 60                   BYTE_LOADL_abs         $6009 (active_officer_count)
  $B238  D1                         DEC
  $B239  A9 09 60                   BYTE_STORE_abs         $6009 (active_officer_count)
  $B23C  CF                         RETURN

; ============================================================
; sub $B23D   (frame_off=-12, body @ $B242)
; ============================================================
  $B242  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B245  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B249  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B24C  40                         LOADL_qimm   ; inline operand = 0
  $B24D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B250  8A BF 7B                   LOADL_imm2             $7BBF (ruler_work_list)
  $B253  26                         STORE_quick   ; inline operand = 6
  $B254  D6 44 B3                   JUMP_abs               $B344
 >$B257  A0 0D 00                   BYTE_LOADL_far         $000D
  $B25A  B3                         PUSHL
  $B25B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B25E  B4                         POPR
  $B25F  C6                         UCMPLT
  $B260  D7 37 B3                   JUMPT_abs              $B337
  $B263  06                         LOADL_quick   ; inline operand = 6
  $B264  B0                         DEREF
  $B265  27                         STORE_quick   ; inline operand = 7
  $B266  07                         LOADL_quick   ; inline operand = 7
  $B267  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B26A  BC                         SUB
  $B26B  8B 22                      BYTE_LOADR_imm1        +34
  $B26D  B8                         UDIV
  $B26E  8C 0A 60                   LOADR_imm2             $600A
  $B271  BB                         ADD
  $B272  D3                         BYTE_DEREF
  $B273  5F                         LOADR_qimm   ; inline operand = 15
  $B274  DA                         AND
  $B275  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B278  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B27B  51                         LOADR_qimm   ; inline operand = 1
  $B27C  DA                         AND
  $B27D  5E                         LOADR_qimm   ; inline operand = 14
  $B27E  B5                         MULT
  $B27F  72                         ADD_qimm   ; inline operand = 2
  $B280  29                         STORE_quick   ; inline operand = 9
  $B281  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B284  53                         LOADR_qimm   ; inline operand = 3
  $B285  DA                         AND
  $B286  51                         LOADR_qimm   ; inline operand = 1
  $B287  BE                         URSHIFT
  $B288  D2                         LSHIFT1
  $B289  8F 17                      BYTE_ADD_imm1          +23
  $B28B  28                         STORE_quick   ; inline operand = 8
  $B28C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B28F  B3                         PUSHL
  $B290  38                         PUSH_quick   ; inline operand = 8
  $B291  39                         PUSH_quick   ; inline operand = 9
  $B292  8E FE B2                   PUSH_imm2              $B2FE
  $B295  8E F0 00                   PUSH_imm2              $00F0
  $B298  62                         PUSH_qimm   ; inline operand = 2
  $B299  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $B29D  37                         PUSH_quick   ; inline operand = 7
  $B29E  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $B2A2  D7 A9 B2                   JUMPT_abs              $B2A9
  $B2A5  43                         LOADL_qimm   ; inline operand = 3
  $B2A6  D6 CE B2                   JUMP_abs               $B2CE
 >$B2A9  A0 0B 00                   BYTE_LOADL_far         $000B
  $B2AC  D8 BE B2                   JUMPF_abs              $B2BE
  $B2AF  37                         PUSH_quick   ; inline operand = 7
  $B2B0  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B2B3  E9 2A 8E 04                CALL_abs_imm1          $8E2A (are_officers_bonded) {native}, $04
  $B2B7  D8 CD B2                   JUMPF_abs              $B2CD
  $B2BA  41                         LOADL_qimm   ; inline operand = 1
  $B2BB  D6 CE B2                   JUMP_abs               $B2CE
 >$B2BE  37                         PUSH_quick   ; inline operand = 7
  $B2BF  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B2C2  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $B2C6  D8 CD B2                   JUMPF_abs              $B2CD
  $B2C9  42                         LOADL_qimm   ; inline operand = 2
  $B2CA  D6 CE B2                   JUMP_abs               $B2CE
 >$B2CD  40                         LOADL_qimm   ; inline operand = 0
 >$B2CE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B2D1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B2D4  B3                         PUSHL
  $B2D5  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $B2D9  38                         PUSH_quick   ; inline operand = 8
  $B2DA  09                         LOADL_quick   ; inline operand = 9
  $B2DB  72                         ADD_qimm   ; inline operand = 2
  $B2DC  B3                         PUSHL
  $B2DD  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B2E1  62                         PUSH_qimm   ; inline operand = 2
  $B2E2  07                         LOADL_quick   ; inline operand = 7
  $B2E3  B0                         DEREF
  $B2E4  B3                         PUSHL
  $B2E5  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B2E9  B3                         PUSHL
  $B2EA  8E AE BF                   PUSH_imm2              $BFAE
  $B2ED  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B2F1  08                         LOADL_quick   ; inline operand = 8
  $B2F2  D0                         INC
  $B2F3  B3                         PUSHL
  $B2F4  09                         LOADL_quick   ; inline operand = 9
  $B2F5  72                         ADD_qimm   ; inline operand = 2
  $B2F6  B3                         PUSHL
  $B2F7  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B2FB  63                         PUSH_qimm   ; inline operand = 3
  $B2FC  07                         LOADL_quick   ; inline operand = 7
  $B2FD  B0                         DEREF
  $B2FE  B3                         PUSHL
  $B2FF  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $B303  B3                         PUSHL
  $B304  8E B3 BF                   PUSH_imm2              $BFB3
  $B307  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B30B  38                         PUSH_quick   ; inline operand = 8
  $B30C  09                         LOADL_quick   ; inline operand = 9
  $B30D  7A                         ADD_qimm   ; inline operand = 10
  $B30E  B3                         PUSHL
  $B30F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B313  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B316  17                         LOADR_quick   ; inline operand = 7
  $B317  BB                         ADD
  $B318  7E                         ADD_qimm   ; inline operand = 14
  $B319  D3                         BYTE_DEREF
  $B31A  B3                         PUSHL
  $B31B  8E B8 BF                   PUSH_imm2              $BFB8
  $B31E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B322  08                         LOADL_quick   ; inline operand = 8
  $B323  D0                         INC
  $B324  B3                         PUSHL
  $B325  09                         LOADL_quick   ; inline operand = 9
  $B326  7A                         ADD_qimm   ; inline operand = 10
  $B327  B3                         PUSHL
  $B328  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B32C  07                         LOADL_quick   ; inline operand = 7
  $B32D  76                         ADD_qimm   ; inline operand = 6
  $B32E  D3                         BYTE_DEREF
  $B32F  B3                         PUSHL
  $B330  8E BC BF                   PUSH_imm2              $BFBC
  $B333  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$B337  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B33A  D0                         INC
  $B33B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B33E  D1                         DEC
  $B33F  06                         LOADL_quick   ; inline operand = 6
  $B340  72                         ADD_qimm   ; inline operand = 2
  $B341  26                         STORE_quick   ; inline operand = 6
  $B342  8F FE                      BYTE_ADD_imm1          -2
 >$B344  06                         LOADL_quick   ; inline operand = 6
  $B345  B0                         DEREF
  $B346  D8 56 B3                   JUMPF_abs              $B356
  $B349  A0 0D 00                   BYTE_LOADL_far         $000D
  $B34C  74                         ADD_qimm   ; inline operand = 4
  $B34D  B3                         PUSHL
  $B34E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B351  B4                         POPR
  $B352  C6                         UCMPLT
  $B353  D7 57 B2                   JUMPT_abs              $B257
 >$B356  60                         PUSH_qimm   ; inline operand = 0
  $B357  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $B35B  CF                         RETURN

; ============================================================
; sub $B35C   (frame_off=-3, body @ $B361)
; ============================================================
  $B361  61                         PUSH_qimm   ; inline operand = 1
  $B362  A0 0F 00                   BYTE_LOADL_far         $000F
  $B365  B3                         PUSHL
  $B366  A0 0D 00                   BYTE_LOADL_far         $000D
  $B369  B3                         PUSHL
  $B36A  A0 0B 00                   BYTE_LOADL_far         $000B
  $B36D  B3                         PUSHL
  $B36E  E9 75 B4 08                CALL_abs_imm1          $B475 (multiselect_provinces) {bytecode}, $08
  $B372  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B375  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B378  D8 9E B3                   JUMPF_abs              $B39E
  $B37B  40                         LOADL_qimm   ; inline operand = 0
  $B37C  85 FD                      STORE_near             $FD
 >$B37E  81 FD                      LOADL_near             $FD
  $B380  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B383  BB                         ADD
  $B384  D3                         BYTE_DEREF
  $B385  D8 91 B3                   JUMPF_abs              $B391
  $B388  81 FD                      LOADL_near             $FD
  $B38A  D2                         LSHIFT1
  $B38B  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $B38E  BB                         ADD
  $B38F  B0                         DEREF
  $B390  CF                         RETURN
 >$B391  81 FD                      LOADL_near             $FD
  $B393  D0                         INC
  $B394  85 FD                      STORE_near             $FD
  $B396  81 FD                      LOADL_near             $FD
  $B398  8B 10                      BYTE_LOADR_imm1        +16
  $B39A  C6                         UCMPLT
  $B39B  D7 7E B3                   JUMPT_abs              $B37E
 >$B39E  CF                         RETURN

; ============================================================
; sub $B39F   (frame_off=+0, body @ $B3A4)
; ============================================================
  $B3A4  60                         PUSH_qimm   ; inline operand = 0
  $B3A5  60                         PUSH_qimm   ; inline operand = 0
  $B3A6  66                         PUSH_qimm   ; inline operand = 6
  $B3A7  8D 1C                      BYTE_PUSH_imm1         +28
  $B3A9  8D 15                      BYTE_PUSH_imm1         +21
  $B3AB  62                         PUSH_qimm   ; inline operand = 2
  $B3AC  67                         PUSH_qimm   ; inline operand = 7
  $B3AD  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B3B1  8D 16                      BYTE_PUSH_imm1         +22
  $B3B3  62                         PUSH_qimm   ; inline operand = 2
  $B3B4  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B3B8  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3BB  B3                         PUSHL
  $B3BC  8E E1 B1                   PUSH_imm2              $B1E1
  $B3BF  8E F0 00                   PUSH_imm2              $00F0
  $B3C2  62                         PUSH_qimm   ; inline operand = 2
  $B3C3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B3C7  A0 0F 00                   BYTE_LOADL_far         $000F
  $B3CA  B3                         PUSHL
  $B3CB  A0 0B 00                   BYTE_LOADL_far         $000B
  $B3CE  B3                         PUSHL
  $B3CF  E9 3D B2 04                CALL_abs_imm1          $B23D (draw_officer_roster_page) {bytecode}, $04
  $B3D3  CF                         RETURN

; ============================================================
; sub $B3D4   (frame_off=-8, body @ $B3D9)
; ============================================================
  $B3D9  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B3DC  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $B3E0  2A                         STORE_quick   ; inline operand = 10
  $B3E1  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $B3E4  29                         STORE_quick   ; inline operand = 9
  $B3E5  40                         LOADL_qimm   ; inline operand = 0
  $B3E6  2B                         STORE_quick   ; inline operand = 11
  $B3E7  D6 6D B4                   JUMP_abs               $B46D
 >$B3EA  09                         LOADL_quick   ; inline operand = 9
  $B3EB  7E                         ADD_qimm   ; inline operand = 14
  $B3EC  D3                         BYTE_DEREF
  $B3ED  8C FF 00                   LOADR_imm2             $00FF
  $B3F0  C0                         CMPEQ
  $B3F1  D7 FC B3                   JUMPT_abs              $B3FC
  $B3F4  09                         LOADL_quick   ; inline operand = 9
  $B3F5  7E                         ADD_qimm   ; inline operand = 14
  $B3F6  D3                         BYTE_DEREF
  $B3F7  1A                         LOADR_quick   ; inline operand = 10
  $B3F8  C0                         CMPEQ
  $B3F9  D8 09 B4                   JUMPF_abs              $B409
 >$B3FC  8E BF 00                   PUSH_imm2              $00BF
  $B3FF  09                         LOADL_quick   ; inline operand = 9
  $B400  8F 11                      BYTE_ADD_imm1          +17
  $B402  B4                         POPR
  $B403  B3                         PUSHL
  $B404  D3                         BYTE_DEREF
  $B405  DA                         AND
  $B406  D6 62 B4                   JUMP_abs               $B462
 >$B409  09                         LOADL_quick   ; inline operand = 9
  $B40A  7E                         ADD_qimm   ; inline operand = 14
  $B40B  D3                         BYTE_DEREF
  $B40C  8B 22                      BYTE_LOADR_imm1        +34
  $B40E  B5                         MULT
  $B40F  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B412  BB                         ADD
  $B413  28                         STORE_quick   ; inline operand = 8
  $B414  38                         PUSH_quick   ; inline operand = 8
  $B415  E9 FC D4 02                CALL_abs_imm1          $D4FC (pred_debt_self) {bytecode}, $02
  $B419  D8 FC B3                   JUMPF_abs              $B3FC
  $B41C  A0 0B 00                   BYTE_LOADL_far         $000B
  $B41F  51                         LOADR_qimm   ; inline operand = 1
  $B420  C0                         CMPEQ
  $B421  D8 46 B4                   JUMPF_abs              $B446
  $B424  38                         PUSH_quick   ; inline operand = 8
  $B425  AA 2A 78                   PUSH_abs               $782A (active_ruler)
  $B428  E9 24 D5 04                CALL_abs_imm1          $D524 (is_province_bit_set) {bytecode}, $04
  $B42C  D8 36 B4                   JUMPF_abs              $B436
  $B42F  A0 0D 00                   BYTE_LOADL_far         $000D
  $B432  51                         LOADR_qimm   ; inline operand = 1
  $B433  D6 3A B4                   JUMP_abs               $B43A
 >$B436  A0 0D 00                   BYTE_LOADL_far         $000D
  $B439  52                         LOADR_qimm   ; inline operand = 2
 >$B43A  DA                         AND
  $B43B  D8 42 B4                   JUMPF_abs              $B442
  $B43E  40                         LOADL_qimm   ; inline operand = 0
  $B43F  D6 56 B4                   JUMP_abs               $B456
 >$B442  41                         LOADL_qimm   ; inline operand = 1
  $B443  D6 56 B4                   JUMP_abs               $B456
 >$B446  0E                         LOADL_quick   ; inline operand = 14
  $B447  8B FF                      BYTE_LOADR_imm1        -1
  $B449  C1                         CMPNE
  $B44A  D8 59 B4                   JUMPF_abs              $B459
  $B44D  0E                         LOADL_quick   ; inline operand = 14
  $B44E  D2                         LSHIFT1
  $B44F  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $B452  BB                         ADD
  $B453  B0                         DEREF
  $B454  18                         LOADR_quick   ; inline operand = 8
  $B455  C0                         CMPEQ
 >$B456  D7 FC B3                   JUMPT_abs              $B3FC
 >$B459  8D 40                      BYTE_PUSH_imm1         +64
  $B45B  09                         LOADL_quick   ; inline operand = 9
  $B45C  8F 11                      BYTE_ADD_imm1          +17
  $B45E  B4                         POPR
  $B45F  B3                         PUSHL
  $B460  D3                         BYTE_DEREF
  $B461  DB                         OR
 >$B462  D4                         BYTE_POPSTORE
  $B463  0B                         LOADL_quick   ; inline operand = 11
  $B464  D0                         INC
  $B465  2B                         STORE_quick   ; inline operand = 11
  $B466  D1                         DEC
  $B467  09                         LOADL_quick   ; inline operand = 9
  $B468  8F 19                      BYTE_ADD_imm1          +25
  $B46A  29                         STORE_quick   ; inline operand = 9
  $B46B  8F E7                      BYTE_ADD_imm1          -25
 >$B46D  0B                         LOADL_quick   ; inline operand = 11
  $B46E  8B 29                      BYTE_LOADR_imm1        +41
  $B470  C6                         UCMPLT
  $B471  D7 EA B3                   JUMPT_abs              $B3EA
  $B474  CF                         RETURN

; ============================================================
; sub $B475   (frame_off=-18, body @ $B47A)
; ============================================================
  $B47A  60                         PUSH_qimm   ; inline operand = 0
  $B47B  8E F6 BA                   PUSH_imm2              $BAF6
  $B47E  8E E0 00                   PUSH_imm2              $00E0
  $B481  62                         PUSH_qimm   ; inline operand = 2
  $B482  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B486  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B489  A0 11 00                   BYTE_LOADL_far         $0011
  $B48C  B3                         PUSHL
  $B48D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B490  B4                         POPR
  $B491  C6                         UCMPLT
  $B492  D8 AA B4                   JUMPF_abs              $B4AA
  $B495  A0 11 00                   BYTE_LOADL_far         $0011
  $B498  51                         LOADR_qimm   ; inline operand = 1
  $B499  C0                         CMPEQ
  $B49A  D8 A1 B4                   JUMPF_abs              $B4A1
  $B49D  43                         LOADL_qimm   ; inline operand = 3
  $B49E  D6 A3 B4                   JUMP_abs               $B4A3
 >$B4A1  89 15                      BYTE_LOADL_imm1        +21
 >$B4A3  B3                         PUSHL
  $B4A4  E9 9F 89 02                CALL_abs_imm1          $899F (draw_command_msg) {native}, $02
  $B4A8  40                         LOADL_qimm   ; inline operand = 0
  $B4A9  CF                         RETURN
 >$B4AA  8E CC AE                   PUSH_imm2              $AECC
  $B4AD  8E E0 00                   PUSH_imm2              $00E0
  $B4B0  62                         PUSH_qimm   ; inline operand = 2
  $B4B1  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $B4B5  8D FF                      BYTE_PUSH_imm1         -1
  $B4B7  A0 0D 00                   BYTE_LOADL_far         $000D
  $B4BA  B3                         PUSHL
  $B4BB  A0 11 00                   BYTE_LOADL_far         $0011
  $B4BE  B3                         PUSHL
  $B4BF  E9 D4 B3 06                CALL_abs_imm1          $B3D4 (highlight_valid_targets) {bytecode}, $06
  $B4C3  AC 79 97                   CALL_abs               $9779 (redraw_map_w1) {native}
  $B4C6  40                         LOADL_qimm   ; inline operand = 0
  $B4C7  85 F7                      STORE_near             $F7
  $B4C9  B3                         PUSHL
  $B4CA  A0 0B 00                   BYTE_LOADL_far         $000B
  $B4CD  B3                         PUSHL
  $B4CE  A0 0F 00                   BYTE_LOADL_far         $000F
  $B4D1  B3                         PUSHL
  $B4D2  E9 9F B3 06                CALL_abs_imm1          $B39F (draw_roster_header) {bytecode}, $06
  $B4D6  40                         LOADL_qimm   ; inline operand = 0
  $B4D7  85 F9                      STORE_near             $F9
 >$B4D9  61                         PUSH_qimm   ; inline operand = 1
  $B4DA  8E A5 B8                   PUSH_imm2              $B8A5
  $B4DD  8E E0 00                   PUSH_imm2              $00E0
  $B4E0  62                         PUSH_qimm   ; inline operand = 2
  $B4E1  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B4E5  85 FB                      STORE_near             $FB
  $B4E7  81 FB                      LOADL_near             $FB
  $B4E9  8B FF                      BYTE_LOADR_imm1        -1
  $B4EB  C0                         CMPEQ
  $B4EC  D8 7A B5                   JUMPF_abs              $B57A
 >$B4EF  60                         PUSH_qimm   ; inline operand = 0
  $B4F0  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B4F4  D7 EF B4                   JUMPT_abs              $B4EF
  $B4F7  41                         LOADL_qimm   ; inline operand = 1
  $B4F8  A2 F4 FF                   BYTE_STORE_far         $FFF4
 >$B4FB  8D 15                      BYTE_PUSH_imm1         +21
  $B4FD  67                         PUSH_qimm   ; inline operand = 7
  $B4FE  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B502  8E C0 BF                   PUSH_imm2              $BFC0 (msg_a_select_b_cancel)
  $B505  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$B509  60                         PUSH_qimm   ; inline operand = 0
  $B50A  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B50E  85 FD                      STORE_near             $FD
  $B510  D8 09 B5                   JUMPF_abs              $B509
  $B513  81 FD                      LOADL_near             $FD
  $B515  D9 04 00 01 00 2A B5 02 00 44 B5 10 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 1=>$B52A 2=>$B544 16=>$B546 32=>$B566 default=>$B53B
 >$B52A  40                         LOADL_qimm   ; inline operand = 0
  $B52B  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B52E  60                         PUSH_qimm   ; inline operand = 0
  $B52F  60                         PUSH_qimm   ; inline operand = 0
  $B530  61                         PUSH_qimm   ; inline operand = 1
  $B531  8D 17                      BYTE_PUSH_imm1         +23
  $B533  8D 15                      BYTE_PUSH_imm1         +21
  $B535  67                         PUSH_qimm   ; inline operand = 7
  $B536  67                         PUSH_qimm   ; inline operand = 7
  $B537  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$B53B  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B53E  D7 FB B4                   JUMPT_abs              $B4FB
  $B541  D6 D9 B4                   JUMP_abs               $B4D9
 >$B544  40                         LOADL_qimm   ; inline operand = 0
  $B545  CF                         RETURN
 >$B546  81 F7                      LOADL_near             $F7
  $B548  53                         LOADR_qimm   ; inline operand = 3
  $B549  C8                         UCMPGT
  $B54A  D8 3B B5                   JUMPF_abs              $B53B
  $B54D  44                         LOADL_qimm   ; inline operand = 4
  $B54E  CD                         SWAP
  $B54F  81 F7                      LOADL_near             $F7
  $B551  BC                         SUB
 >$B552  85 F7                      STORE_near             $F7
  $B554  81 F7                      LOADL_near             $F7
  $B556  B3                         PUSHL
  $B557  A0 0B 00                   BYTE_LOADL_far         $000B
  $B55A  B3                         PUSHL
  $B55B  A0 0F 00                   BYTE_LOADL_far         $000F
  $B55E  B3                         PUSHL
  $B55F  E9 9F B3 06                CALL_abs_imm1          $B39F (draw_roster_header) {bytecode}, $06
  $B563  D6 3B B5                   JUMP_abs               $B53B
 >$B566  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B569  B3                         PUSHL
  $B56A  81 F7                      LOADL_near             $F7
  $B56C  74                         ADD_qimm   ; inline operand = 4
  $B56D  B4                         POPR
  $B56E  C6                         UCMPLT
  $B56F  D8 3B B5                   JUMPF_abs              $B53B
  $B572  44                         LOADL_qimm   ; inline operand = 4
  $B573  CD                         SWAP
  $B574  81 F7                      LOADL_near             $F7
  $B576  BB                         ADD
  $B577  D6 52 B5                   JUMP_abs               $B552
 >$B57A  81 FB                      LOADL_near             $FB
  $B57C  D1                         DEC
  $B57D  85 FB                      STORE_near             $FB
  $B57F  8B 19                      BYTE_LOADR_imm1        +25
  $B581  B5                         MULT
  $B582  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B585  BB                         ADD
  $B586  25                         STORE_quick   ; inline operand = 5
  $B587  05                         LOADL_quick   ; inline operand = 5
  $B588  7E                         ADD_qimm   ; inline operand = 14
  $B589  D3                         BYTE_DEREF
  $B58A  8B 22                      BYTE_LOADR_imm1        +34
  $B58C  B5                         MULT
  $B58D  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $B590  BB                         ADD
  $B591  24                         STORE_quick   ; inline operand = 4
  $B592  81 F9                      LOADL_near             $F9
  $B594  D0                         INC
  $B595  85 F9                      STORE_near             $F9
  $B597  40                         LOADL_qimm   ; inline operand = 0
 >$B598  85 FD                      STORE_near             $FD
  $B59A  D2                         LSHIFT1
  $B59B  8C BF 7B                   LOADR_imm2             $7BBF (ruler_work_list)
  $B59E  BB                         ADD
  $B59F  B0                         DEREF
  $B5A0  23                         STORE_quick   ; inline operand = 3
  $B5A1  03                         LOADL_quick   ; inline operand = 3
  $B5A2  14                         LOADR_quick   ; inline operand = 4
  $B5A3  C0                         CMPEQ
  $B5A4  D8 BB B5                   JUMPF_abs              $B5BB
  $B5A7  81 FD                      LOADL_near             $FD
  $B5A9  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B5AC  BB                         ADD
  $B5AD  B3                         PUSHL
  $B5AE  41                         LOADL_qimm   ; inline operand = 1
  $B5AF  D4                         BYTE_POPSTORE
  $B5B0  A0 11 00                   BYTE_LOADL_far         $0011
  $B5B3  83 F9                      LOADR_near             $F9
  $B5B5  C0                         CMPEQ
  $B5B6  D8 C1 B5                   JUMPF_abs              $B5C1
  $B5B9  41                         LOADL_qimm   ; inline operand = 1
  $B5BA  CF                         RETURN
 >$B5BB  81 FD                      LOADL_near             $FD
  $B5BD  D0                         INC
  $B5BE  D6 98 B5                   JUMP_abs               $B598
 >$B5C1  87 FD                      PUSH_near              $FD
  $B5C3  A0 0D 00                   BYTE_LOADL_far         $000D
  $B5C6  B3                         PUSHL
  $B5C7  A0 11 00                   BYTE_LOADL_far         $0011
  $B5CA  B3                         PUSHL
  $B5CB  E9 D4 B3 06                CALL_abs_imm1          $B3D4 (highlight_valid_targets) {bytecode}, $06
  $B5CF  D6 D9 B4                   JUMP_abs               $B4D9

; ============================================================
; sub $B5D2   (frame_off=-8, body @ $B5D7)
; ============================================================
  $B5D7  3C                         PUSH_quick   ; inline operand = 12
  $B5D8  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $B5DC  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B5DF  40                         LOADL_qimm   ; inline operand = 0
  $B5E0  D6 17 B6                   JUMP_abs               $B617
 >$B5E3  0B                         LOADL_quick   ; inline operand = 11
  $B5E4  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B5E7  BB                         ADD
  $B5E8  D3                         BYTE_DEREF
  $B5E9  D8 15 B6                   JUMPF_abs              $B615
  $B5EC  0B                         LOADL_quick   ; inline operand = 11
  $B5ED  D2                         LSHIFT1
  $B5EE  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B5F1  BB                         ADD
  $B5F2  B0                         DEREF
  $B5F3  29                         STORE_quick   ; inline operand = 9
  $B5F4  39                         PUSH_quick   ; inline operand = 9
  $B5F5  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B5F8  8E C1 AA                   PUSH_imm2              $AAC1
  $B5FB  8E E0 00                   PUSH_imm2              $00E0
  $B5FE  62                         PUSH_qimm   ; inline operand = 2
  $B5FF  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B603  39                         PUSH_quick   ; inline operand = 9
  $B604  3C                         PUSH_quick   ; inline operand = 12
  $B605  8E 33 AA                   PUSH_imm2              $AA33
  $B608  8E E0 00                   PUSH_imm2              $00E0
  $B60B  62                         PUSH_qimm   ; inline operand = 2
  $B60C  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B610  39                         PUSH_quick   ; inline operand = 9
  $B611  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
 >$B615  0B                         LOADL_quick   ; inline operand = 11
  $B616  D0                         INC
 >$B617  2B                         STORE_quick   ; inline operand = 11
  $B618  A0 0D 00                   BYTE_LOADL_far         $000D
  $B61B  B3                         PUSHL
  $B61C  0B                         LOADL_quick   ; inline operand = 11
  $B61D  B4                         POPR
  $B61E  C6                         UCMPLT
  $B61F  D7 E3 B5                   JUMPT_abs              $B5E3
  $B622  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B625  E9 05 96 02                CALL_abs_imm1          $9605 (deduct_develop_spend) {native}, $02
  $B629  3C                         PUSH_quick   ; inline operand = 12
  $B62A  E9 1F 96 02                CALL_abs_imm1          $961F (apply_develop_gain) {native}, $02
  $B62E  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B631  72                         ADD_qimm   ; inline operand = 2
  $B632  B0                         DEREF
  $B633  D7 52 B6                   JUMPT_abs              $B652
  $B636  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B639  8E 9D A9                   PUSH_imm2              $A99D
  $B63C  8E E0 00                   PUSH_imm2              $00E0
  $B63F  62                         PUSH_qimm   ; inline operand = 2
  $B640  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B644  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B647  8E 2C A4                   PUSH_imm2              $A42C
  $B64A  8E E0 00                   PUSH_imm2              $00E0
  $B64D  62                         PUSH_qimm   ; inline operand = 2
  $B64E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$B652  A5 26 79                   BYTE_LOADL_abs         $7926 (select_flags)
  $B655  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B658  A4 0F 7A                   LOADL_abs              $7A0F (officer_work_list)
  $B65B  28                         STORE_quick   ; inline operand = 8
  $B65C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B65F  D8 B6 B6                   JUMPF_abs              $B6B6
  $B662  3C                         PUSH_quick   ; inline operand = 12
  $B663  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
  $B667  8D 30                      BYTE_PUSH_imm1         +48
  $B669  0C                         LOADL_quick   ; inline operand = 12
  $B66A  8F 11                      BYTE_ADD_imm1          +17
  $B66C  B4                         POPR
  $B66D  B3                         PUSHL
  $B66E  D3                         BYTE_DEREF
  $B66F  DB                         OR
  $B670  D4                         BYTE_POPSTORE
  $B671  3C                         PUSH_quick   ; inline operand = 12
  $B672  8E 2C A4                   PUSH_imm2              $A42C
  $B675  8E E0 00                   PUSH_imm2              $00E0
  $B678  62                         PUSH_qimm   ; inline operand = 2
  $B679  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B67D  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B680  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $B684  D8 90 B6                   JUMPF_abs              $B690
  $B687  64                         PUSH_qimm   ; inline operand = 4
  $B688  0C                         LOADL_quick   ; inline operand = 12
  $B689  8F 10                      BYTE_ADD_imm1          +16
  $B68B  B4                         POPR
  $B68C  B3                         PUSHL
  $B68D  D3                         BYTE_DEREF
  $B68E  DB                         OR
  $B68F  D4                         BYTE_POPSTORE
 >$B690  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B693  8B 70                      BYTE_LOADR_imm1        +112
  $B695  C0                         CMPEQ
  $B696  D8 9D B6                   JUMPF_abs              $B69D
  $B699  41                         LOADL_qimm   ; inline operand = 1
  $B69A  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
 >$B69D  3C                         PUSH_quick   ; inline operand = 12
  $B69E  8E 58 B7                   PUSH_imm2              $B758
  $B6A1  8E E0 00                   PUSH_imm2              $00E0
  $B6A4  62                         PUSH_qimm   ; inline operand = 2
  $B6A5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B6A9  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B6AC  8B 70                      BYTE_LOADR_imm1        +112
  $B6AE  C0                         CMPEQ
  $B6AF  D8 B6 B6                   JUMPF_abs              $B6B6
  $B6B2  40                         LOADL_qimm   ; inline operand = 0
  $B6B3  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
 >$B6B6  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B6B9  D8 09 B7                   JUMPF_abs              $B709
  $B6BC  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B6BF  8B 70                      BYTE_LOADR_imm1        +112
  $B6C1  C0                         CMPEQ
  $B6C2  D8 C9 B6                   JUMPF_abs              $B6C9
  $B6C5  41                         LOADL_qimm   ; inline operand = 1
  $B6C6  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
 >$B6C9  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B6CC  8E 58 B7                   PUSH_imm2              $B758
  $B6CF  8E E0 00                   PUSH_imm2              $00E0
  $B6D2  62                         PUSH_qimm   ; inline operand = 2
  $B6D3  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $B6D7  A5 2E 78                   BYTE_LOADL_abs         $782E (cur_command)
  $B6DA  8B 70                      BYTE_LOADR_imm1        +112
  $B6DC  C0                         CMPEQ
  $B6DD  D8 E4 B6                   JUMPF_abs              $B6E4
  $B6E0  40                         LOADL_qimm   ; inline operand = 0
  $B6E1  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
 >$B6E4  8D 10                      BYTE_PUSH_imm1         +16
  $B6E6  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B6E9  77                         ADD_qimm   ; inline operand = 7
  $B6EA  B4                         POPR
  $B6EB  B3                         PUSHL
  $B6EC  D3                         BYTE_DEREF
  $B6ED  DB                         OR
  $B6EE  D4                         BYTE_POPSTORE
  $B6EF  38                         PUSH_quick   ; inline operand = 8
  $B6F0  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $B6F4  D7 02 B7                   JUMPT_abs              $B702
  $B6F7  8E FB 00                   PUSH_imm2              $00FB
  $B6FA  0C                         LOADL_quick   ; inline operand = 12
  $B6FB  8F 10                      BYTE_ADD_imm1          +16
  $B6FD  B4                         POPR
  $B6FE  B3                         PUSHL
  $B6FF  D3                         BYTE_DEREF
  $B700  DA                         AND
  $B701  D4                         BYTE_POPSTORE
 >$B702  AA 2F 78                   PUSH_abs               $782F (active_record)
  $B705  E9 E3 8D 02                CALL_abs_imm1          $8DE3 (set_field16_bit7) {native}, $02
 >$B709  CF                         RETURN

; ============================================================
; sub $B70A   (frame_off=-10, body @ $B70F)
; ============================================================
  $B70F  3C                         PUSH_quick   ; inline operand = 12
  $B710  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B714  28                         STORE_quick   ; inline operand = 8
  $B715  A0 0D 00                   BYTE_LOADL_far         $000D
  $B718  D2                         LSHIFT1
  $B719  59                         LOADR_qimm   ; inline operand = 9
  $B71A  B5                         MULT
  $B71B  8C FE 7B                   LOADR_imm2             $7BFE
  $B71E  BB                         ADD
  $B71F  27                         STORE_quick   ; inline operand = 7
  $B720  07                         LOADL_quick   ; inline operand = 7
  $B721  72                         ADD_qimm   ; inline operand = 2
  $B722  B3                         PUSHL
  $B723  0C                         LOADL_quick   ; inline operand = 12
  $B724  B1                         POPSTORE
  $B725  37                         PUSH_quick   ; inline operand = 7
  $B726  08                         LOADL_quick   ; inline operand = 8
  $B727  B1                         POPSTORE
  $B728  A0 0F 00                   BYTE_LOADL_far         $000F
  $B72B  B3                         PUSHL
  $B72C  38                         PUSH_quick   ; inline operand = 8
  $B72D  E9 C3 83 04                CALL_abs_imm1          $83C3 (adjust_province_support) {native}, $04
  $B731  40                         LOADL_qimm   ; inline operand = 0
  $B732  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B735  D6 90 B7                   JUMP_abs               $B790
 >$B738  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B73B  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B73E  BB                         ADD
  $B73F  D3                         BYTE_DEREF
  $B740  D8 8C B7                   JUMPF_abs              $B78C
  $B743  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B746  D2                         LSHIFT1
  $B747  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B74A  BB                         ADD
  $B74B  B0                         DEREF
  $B74C  2A                         STORE_quick   ; inline operand = 10
  $B74D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B750  D0                         INC
  $B751  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B754  3A                         PUSH_quick   ; inline operand = 10
  $B755  E9 E8 8C 02                CALL_abs_imm1          $8CE8 (mark_acted) {native}, $02
  $B759  8D 64                      BYTE_PUSH_imm1         +100
  $B75B  0A                         LOADL_quick   ; inline operand = 10
  $B75C  7C                         ADD_qimm   ; inline operand = 12
  $B75D  B4                         POPR
  $B75E  B3                         PUSHL
  $B75F  B0                         DEREF
  $B760  B5                         MULT
  $B761  B1                         POPSTORE
  $B762  3A                         PUSH_quick   ; inline operand = 10
  $B763  3C                         PUSH_quick   ; inline operand = 12
  $B764  8E C1 AA                   PUSH_imm2              $AAC1
  $B767  8E E0 00                   PUSH_imm2              $00E0
  $B76A  62                         PUSH_qimm   ; inline operand = 2
  $B76B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B76F  A0 0D 00                   BYTE_LOADL_far         $000D
  $B772  D2                         LSHIFT1
  $B773  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B776  BB                         ADD
  $B777  B0                         DEREF
  $B778  D7 87 B7                   JUMPT_abs              $B787
  $B77B  A0 0D 00                   BYTE_LOADL_far         $000D
  $B77E  D2                         LSHIFT1
  $B77F  8C 27 7C                   LOADR_imm2             $7C27 (grid_unit_lists)
  $B782  BB                         ADD
  $B783  B3                         PUSHL
  $B784  D6 88 B7                   JUMP_abs               $B788
 >$B787  39                         PUSH_quick   ; inline operand = 9
 >$B788  0A                         LOADL_quick   ; inline operand = 10
  $B789  B1                         POPSTORE
  $B78A  0A                         LOADL_quick   ; inline operand = 10
  $B78B  29                         STORE_quick   ; inline operand = 9
 >$B78C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B78F  D0                         INC
 >$B790  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B793  A0 0F 00                   BYTE_LOADL_far         $000F
  $B796  B3                         PUSHL
  $B797  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B79A  B4                         POPR
  $B79B  C6                         UCMPLT
  $B79C  D7 38 B7                   JUMPT_abs              $B738
  $B79F  3A                         PUSH_quick   ; inline operand = 10
  $B7A0  40                         LOADL_qimm   ; inline operand = 0
  $B7A1  B1                         POPSTORE
  $B7A2  A0 0D 00                   BYTE_LOADL_far         $000D
  $B7A5  D7 B8 B7                   JUMPT_abs              $B7B8
  $B7A8  A4 38 7D                   LOADL_abs              $7D38 (cmd_officer)
  $B7AB  2A                         STORE_quick   ; inline operand = 10
  $B7AC  65                         PUSH_qimm   ; inline operand = 5
  $B7AD  38                         PUSH_quick   ; inline operand = 8
  $B7AE  AA 07 7C                   PUSH_abs               $7C07 (conquest_target_prov)
  $B7B1  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $B7B5  D6 BC B7                   JUMP_abs               $B7BC
 >$B7B8  A4 2C 78                   LOADL_abs              $782C (active_lord)
  $B7BB  2A                         STORE_quick   ; inline operand = 10
 >$B7BC  8D F6                      BYTE_PUSH_imm1         -10
  $B7BE  38                         PUSH_quick   ; inline operand = 8
  $B7BF  07                         LOADL_quick   ; inline operand = 7
  $B7C0  8F F7                      BYTE_ADD_imm1          -9
  $B7C2  B0                         DEREF
  $B7C3  B3                         PUSHL
  $B7C4  E9 D1 83 06                CALL_abs_imm1          $83D1 (adjust_affinity) {native}, $06
  $B7C8  07                         LOADL_quick   ; inline operand = 7
  $B7C9  78                         ADD_qimm   ; inline operand = 8
  $B7CA  B3                         PUSHL
  $B7CB  38                         PUSH_quick   ; inline operand = 8
  $B7CC  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B7D0  D8 DB B7                   JUMPF_abs              $B7DB
  $B7D3  3C                         PUSH_quick   ; inline operand = 12
  $B7D4  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $B7D8  D8 DF B7                   JUMPF_abs              $B7DF
 >$B7DB  41                         LOADL_qimm   ; inline operand = 1
  $B7DC  D6 E0 B7                   JUMP_abs               $B7E0
 >$B7DF  40                         LOADL_qimm   ; inline operand = 0
 >$B7E0  D4                         BYTE_POPSTORE
  $B7E1  A0 0D 00                   BYTE_LOADL_far         $000D
  $B7E4  8C 2B 7C                   LOADR_imm2             $7C2B
  $B7E7  BB                         ADD
  $B7E8  B3                         PUSHL
  $B7E9  A4 2A 78                   LOADL_abs              $782A (active_ruler)
  $B7EC  76                         ADD_qimm   ; inline operand = 6
  $B7ED  D3                         BYTE_DEREF
  $B7EE  B3                         PUSHL
  $B7EF  0A                         LOADL_quick   ; inline operand = 10
  $B7F0  76                         ADD_qimm   ; inline operand = 6
  $B7F1  D3                         BYTE_DEREF
  $B7F2  B4                         POPR
  $B7F3  BB                         ADD
  $B7F4  8B 32                      BYTE_LOADR_imm1        +50
  $B7F6  B8                         UDIV
  $B7F7  B3                         PUSHL
  $B7F8  46                         LOADL_qimm   ; inline operand = 6
  $B7F9  B4                         POPR
  $B7FA  BC                         SUB
  $B7FB  D4                         BYTE_POPSTORE
  $B7FC  CF                         RETURN

; ============================================================
; sub $B7FD   (frame_off=-2, body @ $B802)
; ============================================================
  $B802  69                         PUSH_qimm   ; inline operand = 9
  $B803  3C                         PUSH_quick   ; inline operand = 12
  $B804  8E 75 BB                   PUSH_imm2              $BB75
  $B807  8E E0 00                   PUSH_imm2              $00E0
  $B80A  62                         PUSH_qimm   ; inline operand = 2
  $B80B  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $B80F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B812  89 80                      BYTE_LOADL_imm1        -128
  $B814  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B817  8E FF 00                   PUSH_imm2              $00FF
  $B81A  A0 0D 00                   BYTE_LOADL_far         $000D
  $B81D  8C D2 BF                   LOADR_imm2             $BFD2
  $B820  BB                         ADD
  $B821  D3                         BYTE_DEREF
  $B822  B3                         PUSHL
  $B823  8E FF 00                   PUSH_imm2              $00FF
  $B826  64                         PUSH_qimm   ; inline operand = 4
  $B827  A0 0D 00                   BYTE_LOADL_far         $000D
  $B82A  D0                         INC
  $B82B  B3                         PUSHL
  $B82C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B82F  B3                         PUSHL
  $B830  60                         PUSH_qimm   ; inline operand = 0
  $B831  8E B0 B3                   PUSH_imm2              $B3B0
  $B834  8E E0 00                   PUSH_imm2              $00E0
  $B837  62                         PUSH_qimm   ; inline operand = 2
  $B838  E9 12 F4 14                CALL_abs_imm1          $F412 (call_in_bank) {native}, $14
  $B83C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B83F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B842  50                         LOADR_qimm   ; inline operand = 0
  $B843  C8                         UCMPGT
  $B844  D8 66 B8                   JUMPF_abs              $B866
  $B847  AC E5 96                   CALL_abs               $96E5 (draw_banner2) {native}
  $B84A  8D 16                      BYTE_PUSH_imm1         +22
  $B84C  68                         PUSH_qimm   ; inline operand = 8
  $B84D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B851  AC 74 CC                   CALL_abs               $CC74 (prompt_msg_confirm) {bytecode}
  $B854  D8 66 B8                   JUMPF_abs              $B866
  $B857  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B85A  B3                         PUSHL
  $B85B  A0 0D 00                   BYTE_LOADL_far         $000D
  $B85E  B3                         PUSHL
  $B85F  3C                         PUSH_quick   ; inline operand = 12
  $B860  E9 0A B7 06                CALL_abs_imm1          $B70A (stage_march_group) {bytecode}, $06
  $B864  41                         LOADL_qimm   ; inline operand = 1
  $B865  CF                         RETURN
 >$B866  40                         LOADL_qimm   ; inline operand = 0
  $B867  CF                         RETURN

; ============================================================
; sub $B868   (frame_off=-5, body @ $B86D)
; ============================================================
  $B86D  A0 0F 00                   BYTE_LOADL_far         $000F
  $B870  51                         LOADR_qimm   ; inline operand = 1
  $B871  C0                         CMPEQ
  $B872  D8 E8 B8                   JUMPF_abs              $B8E8
  $B875  0C                         LOADL_quick   ; inline operand = 12
  $B876  7C                         ADD_qimm   ; inline operand = 12
  $B877  B0                         DEREF
  $B878  1D                         LOADR_quick   ; inline operand = 13
  $B879  BB                         ADD
  $B87A  2A                         STORE_quick   ; inline operand = 10
  $B87B  0A                         LOADL_quick   ; inline operand = 10
  $B87C  8B 64                      BYTE_LOADR_imm1        +100
  $B87E  C8                         UCMPGT
  $B87F  D8 87 B8                   JUMPF_abs              $B887
  $B882  89 64                      BYTE_LOADL_imm1        +100
  $B884  D6 88 B8                   JUMP_abs               $B888
 >$B887  0A                         LOADL_quick   ; inline operand = 10
 >$B888  2B                         STORE_quick   ; inline operand = 11
 >$B889  0C                         LOADL_quick   ; inline operand = 12
  $B88A  7C                         ADD_qimm   ; inline operand = 12
  $B88B  B0                         DEREF
  $B88C  B3                         PUSHL
  $B88D  0B                         LOADL_quick   ; inline operand = 11
  $B88E  B4                         POPR
  $B88F  C6                         UCMPLT
  $B890  D8 0D B9                   JUMPF_abs              $B90D
  $B893  0C                         LOADL_quick   ; inline operand = 12
  $B894  7C                         ADD_qimm   ; inline operand = 12
  $B895  B0                         DEREF
  $B896  1B                         LOADR_quick   ; inline operand = 11
  $B897  BC                         SUB
  $B898  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B89B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B89E  B7 26                      LONG                   $26
  $B8A0  B7 14                      LONG                   $14
  $B8A2  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $B8A5  B7 26                      LONG                   $26
  $B8A7  B7 15                      LONG                   $15
  $B8A9  B7 03                      LONG                   $03
  $B8AB  B7 14                      LONG                   $14
  $B8AD  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $B8B0  B7 26                      LONG                   $26
  $B8B2  B7 14                      LONG                   $14
  $B8B4  A5 04 7D                   BYTE_LOADL_abs         $7D04
  $B8B7  B7 26                      LONG                   $26
  $B8B9  B7 15                      LONG                   $15
  $B8BB  B7 01                      LONG                   $01
  $B8BD  B7 14                      LONG                   $14
  $B8BF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B8C2  B7 26                      LONG                   $26
  $B8C4  B7 14                      LONG                   $14
  $B8C6  0C                         LOADL_quick   ; inline operand = 12
  $B8C7  8F 10                      BYTE_ADD_imm1          +16
  $B8C9  D3                         BYTE_DEREF
  $B8CA  B7 26                      LONG                   $26
  $B8CC  B7 15                      LONG                   $15
  $B8CE  B7 01                      LONG                   $01
  $B8D0  B7 15                      LONG                   $15
  $B8D2  B7 03                      LONG                   $03
  $B8D4  B7 15                      LONG                   $15
  $B8D6  B7 2E                      LONG                   $2E
  $B8D8  B7 27                      LONG                   $27
  $B8DA  A9 04 7D                   BYTE_STORE_abs         $7D04
  $B8DD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B8E0  CD                         SWAP
  $B8E1  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $B8E4  BB                         ADD
  $B8E5  D6 39 B9                   JUMP_abs               $B939
 >$B8E8  8D 19                      BYTE_PUSH_imm1         +25
  $B8EA  63                         PUSH_qimm   ; inline operand = 3
  $B8EB  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B8EF  0C                         LOADL_quick   ; inline operand = 12
  $B8F0  7C                         ADD_qimm   ; inline operand = 12
  $B8F1  B0                         DEREF
  $B8F2  1D                         LOADR_quick   ; inline operand = 13
  $B8F3  BB                         ADD
  $B8F4  B3                         PUSHL
  $B8F5  8D 64                      BYTE_PUSH_imm1         +100
  $B8F7  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B8FB  B3                         PUSHL
  $B8FC  60                         PUSH_qimm   ; inline operand = 0
  $B8FD  8E D4 BF                   PUSH_imm2              $BFD4 (msg_how_many)
  $B900  E9 E0 CB 06                CALL_abs_imm1          $CBE0 (set_cursor_clamped_cbe0) {bytecode}, $06
  $B904  2B                         STORE_quick   ; inline operand = 11
  $B905  0B                         LOADL_quick   ; inline operand = 11
  $B906  8B FF                      BYTE_LOADR_imm1        -1
  $B908  C0                         CMPEQ
  $B909  D8 89 B8                   JUMPF_abs              $B889
  $B90C  CF                         RETURN
 >$B90D  0C                         LOADL_quick   ; inline operand = 12
  $B90E  7C                         ADD_qimm   ; inline operand = 12
  $B90F  B0                         DEREF
  $B910  B3                         PUSHL
  $B911  0B                         LOADL_quick   ; inline operand = 11
  $B912  B4                         POPR
  $B913  BC                         SUB
  $B914  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B917  0C                         LOADL_quick   ; inline operand = 12
  $B918  8F 10                      BYTE_ADD_imm1          +16
  $B91A  B3                         PUSHL
  $B91B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B91E  B3                         PUSHL
  $B91F  A5 04 7D                   BYTE_LOADL_abs         $7D04
  $B922  B3                         PUSHL
  $B923  0C                         LOADL_quick   ; inline operand = 12
  $B924  7C                         ADD_qimm   ; inline operand = 12
  $B925  B0                         DEREF
  $B926  B3                         PUSHL
  $B927  0C                         LOADL_quick   ; inline operand = 12
  $B928  8F 10                      BYTE_ADD_imm1          +16
  $B92A  D3                         BYTE_DEREF
  $B92B  B3                         PUSHL
  $B92C  E9 0E E2 08                CALL_abs_imm1          $E20E (weighted_avg) {bytecode}, $08
  $B930  D4                         BYTE_POPSTORE
  $B931  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B934  CD                         SWAP
  $B935  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $B938  BC                         SUB
 >$B939  A8 02 7D                   STORE_abs              $7D02 (input_amount)
  $B93C  0B                         LOADL_quick   ; inline operand = 11
  $B93D  D7 47 B9                   JUMPT_abs              $B947
  $B940  0C                         LOADL_quick   ; inline operand = 12
  $B941  8F 10                      BYTE_ADD_imm1          +16
  $B943  B3                         PUSHL
  $B944  89 64                      BYTE_LOADL_imm1        +100
  $B946  D4                         BYTE_POPSTORE
 >$B947  0C                         LOADL_quick   ; inline operand = 12
  $B948  7C                         ADD_qimm   ; inline operand = 12
  $B949  B3                         PUSHL
  $B94A  0B                         LOADL_quick   ; inline operand = 11
  $B94B  B1                         POPSTORE
  $B94C  CF                         RETURN

; ============================================================
; sub $B94D   (frame_off=+0, body @ $B952)
; ============================================================
  $B952  0C                         LOADL_quick   ; inline operand = 12
  $B953  D7 5D B9                   JUMPT_abs              $B95D
  $B956  0D                         LOADL_quick   ; inline operand = 13
  $B957  D7 5D B9                   JUMPT_abs              $B95D
  $B95A  89 32                      BYTE_LOADL_imm1        +50
  $B95C  CF                         RETURN
 >$B95D  8D 63                      BYTE_PUSH_imm1         +99
  $B95F  61                         PUSH_qimm   ; inline operand = 1
  $B960  0C                         LOADL_quick   ; inline operand = 12
  $B961  1D                         LOADR_quick   ; inline operand = 13
  $B962  BB                         ADD
  $B963  B3                         PUSHL
  $B964  8D 64                      BYTE_PUSH_imm1         +100
  $B966  3C                         PUSH_quick   ; inline operand = 12
  $B967  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $B96B  B3                         PUSHL
  $B96C  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $B970  B3                         PUSHL
  $B971  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B975  CF                         RETURN

; ============================================================
; sub $B976   (frame_off=-6, body @ $B97B)
; ============================================================
  $B97B  A0 0B 00                   BYTE_LOADL_far         $000B
  $B97E  59                         LOADR_qimm   ; inline operand = 9
  $B97F  B5                         MULT
  $B980  8C F5 7B                   LOADR_imm2             $7BF5 (battle_side_records)
  $B983  BB                         ADD
  $B984  2B                         STORE_quick   ; inline operand = 11
  $B985  0B                         LOADL_quick   ; inline operand = 11
  $B986  74                         ADD_qimm   ; inline operand = 4
  $B987  B0                         DEREF
  $B988  29                         STORE_quick   ; inline operand = 9
  $B989  40                         LOADL_qimm   ; inline operand = 0
  $B98A  2A                         STORE_quick   ; inline operand = 10
  $B98B  D6 C0 B9                   JUMP_abs               $B9C0
 >$B98E  09                         LOADL_quick   ; inline operand = 9
  $B98F  7C                         ADD_qimm   ; inline operand = 12
  $B990  B0                         DEREF
  $B991  8B 64                      BYTE_LOADR_imm1        +100
  $B993  B8                         UDIV
  $B994  D0                         INC
  $B995  B3                         PUSHL
  $B996  09                         LOADL_quick   ; inline operand = 9
  $B997  75                         ADD_qimm   ; inline operand = 5
  $B998  D3                         BYTE_DEREF
  $B999  B3                         PUSHL
  $B99A  09                         LOADL_quick   ; inline operand = 9
  $B99B  74                         ADD_qimm   ; inline operand = 4
  $B99C  D3                         BYTE_DEREF
  $B99D  51                         LOADR_qimm   ; inline operand = 1
  $B99E  BE                         URSHIFT
  $B99F  B3                         PUSHL
  $B9A0  09                         LOADL_quick   ; inline operand = 9
  $B9A1  8F 10                      BYTE_ADD_imm1          +16
  $B9A3  D3                         BYTE_DEREF
  $B9A4  53                         LOADR_qimm   ; inline operand = 3
  $B9A5  B8                         UDIV
  $B9A6  B3                         PUSHL
  $B9A7  39                         PUSH_quick   ; inline operand = 9
  $B9A8  E9 4D C3 02                CALL_abs_imm1          $C34D (calc_loyalty_pct) {bytecode}, $02
  $B9AC  52                         LOADR_qimm   ; inline operand = 2
  $B9AD  BE                         URSHIFT
  $B9AE  B4                         POPR
  $B9AF  BB                         ADD
  $B9B0  B4                         POPR
  $B9B1  BB                         ADD
  $B9B2  B4                         POPR
  $B9B3  BB                         ADD
  $B9B4  B4                         POPR
  $B9B5  B5                         MULT
  $B9B6  8B 32                      BYTE_LOADR_imm1        +50
  $B9B8  B8                         UDIV
  $B9B9  CD                         SWAP
  $B9BA  0A                         LOADL_quick   ; inline operand = 10
  $B9BB  BB                         ADD
  $B9BC  2A                         STORE_quick   ; inline operand = 10
  $B9BD  09                         LOADL_quick   ; inline operand = 9
  $B9BE  B0                         DEREF
  $B9BF  29                         STORE_quick   ; inline operand = 9
 >$B9C0  09                         LOADL_quick   ; inline operand = 9
  $B9C1  D7 8E B9                   JUMPT_abs              $B98E
  $B9C4  0A                         LOADL_quick   ; inline operand = 10
  $B9C5  CF                         RETURN

; ============================================================
; sub $B9C6   (frame_off=-4, body @ $B9CB)
; ============================================================
  $B9CB  B7 18 00 00 00 00          LONG                   $18 $00 $00 $00 $00
  $B9D1  B7 0E                      LONG                   $0E
  $B9D3  FC                         UNK
  $B9D4  FF                         UNK
  $B9D5  D6 EC B9                   JUMP_abs               $B9EC
 >$B9D8  0C                         LOADL_quick   ; inline operand = 12
  $B9D9  7C                         ADD_qimm   ; inline operand = 12
  $B9DA  B0                         DEREF
  $B9DB  B7 26                      LONG                   $26
  $B9DD  B7 1A                      LONG                   $1A
  $B9DF  B7 0C                      LONG                   $0C
  $B9E1  FC                         UNK
  $B9E2  FF                         UNK
  $B9E3  B7 03                      LONG                   $03
  $B9E5  B7 0E                      LONG                   $0E
  $B9E7  FC                         UNK
  $B9E8  FF                         UNK
  $B9E9  0C                         LOADL_quick   ; inline operand = 12
  $B9EA  B0                         DEREF
  $B9EB  2C                         STORE_quick   ; inline operand = 12
 >$B9EC  0C                         LOADL_quick   ; inline operand = 12
  $B9ED  D7 D8 B9                   JUMPT_abs              $B9D8
  $B9F0  B7 0C                      LONG                   $0C
  $B9F2  FC                         UNK
  $B9F3  FF                         UNK
  $B9F4  CF                         RETURN

; ============================================================
; sub $B9F5   (frame_off=-4, body @ $B9FA)
; ============================================================
  $B9FA  A0 0B 00                   BYTE_LOADL_far         $000B
  $B9FD  59                         LOADR_qimm   ; inline operand = 9
  $B9FE  B5                         MULT
  $B9FF  8C F9 7B                   LOADR_imm2             $7BF9
  $BA02  BB                         ADD
  $BA03  B0                         DEREF
  $BA04  B3                         PUSHL
  $BA05  E9 C6 B9 02                CALL_abs_imm1          $B9C6 (sum_list_troops) {bytecode}, $02
  $BA09  B7 0E                      LONG                   $0E
  $BA0B  FC                         UNK
  $BA0C  FF                         UNK
  $BA0D  A0 0B 00                   BYTE_LOADL_far         $000B
  $BA10  D0                         INC
  $BA11  59                         LOADR_qimm   ; inline operand = 9
  $BA12  B5                         MULT
  $BA13  8C F9 7B                   LOADR_imm2             $7BF9
  $BA16  BB                         ADD
  $BA17  B0                         DEREF
  $BA18  B3                         PUSHL
  $BA19  E9 C6 B9 02                CALL_abs_imm1          $B9C6 (sum_list_troops) {bytecode}, $02
  $BA1D  B7 1A                      LONG                   $1A
  $BA1F  B7 0C                      LONG                   $0C
  $BA21  FC                         UNK
  $BA22  FF                         UNK
  $BA23  B7 03                      LONG                   $03
  $BA25  B7 0E                      LONG                   $0E
  $BA27  FC                         UNK
  $BA28  FF                         UNK
  $BA29  B7 0C                      LONG                   $0C
  $BA2B  FC                         UNK
  $BA2C  FF                         UNK
  $BA2D  CF                         RETURN

; ============================================================
; sub $BA2E   (frame_off=+0, body @ $BA33)
; ============================================================
  $BA33  A0 0B 00                   BYTE_LOADL_far         $000B
  $BA36  59                         LOADR_qimm   ; inline operand = 9
  $BA37  B5                         MULT
  $BA38  8C F9 7B                   LOADR_imm2             $7BF9
  $BA3B  BB                         ADD
  $BA3C  B0                         DEREF
  $BA3D  B3                         PUSHL
  $BA3E  E9 C6 B9 02                CALL_abs_imm1          $B9C6 (sum_list_troops) {bytecode}, $02
  $BA42  CF                         RETURN

; ============================================================
; sub $BA43   (frame_off=+0, body @ $BA48)
; ============================================================
  $BA48  A0 0B 00                   BYTE_LOADL_far         $000B
  $BA4B  B3                         PUSHL
  $BA4C  E9 F5 B9 02                CALL_abs_imm1          $B9F5 (sum_side_troops) {bytecode}, $02
  $BA50  B7 14                      LONG                   $14
  $BA52  A0 0B 00                   BYTE_LOADL_far         $000B
  $BA55  B3                         PUSHL
  $BA56  E9 F5 B9 02                CALL_abs_imm1          $B9F5 (sum_side_troops) {bytecode}, $02
  $BA5A  B7 19 05 00 00 00          LONG                   $19 $05 $00 $00 $00
  $BA60  B7 02                      LONG                   $02
  $BA62  B7 15                      LONG                   $15
  $BA64  B7 03                      LONG                   $03
  $BA66  CF                         RETURN

; ============================================================
; sub $BA67   (frame_off=-4, body @ $BA6C)
; ============================================================
  $BA6C  8E DD BF                   PUSH_imm2              $BFDD
  $BA6F  64                         PUSH_qimm   ; inline operand = 4
  $BA70  8D 10                      BYTE_PUSH_imm1         +16
  $BA72  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $BA76  6E                         PUSH_qimm   ; inline operand = 14
  $BA77  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $BA7B  61                         PUSH_qimm   ; inline operand = 1
  $BA7C  E9 70 9C 02                CALL_abs_imm1          $9C70 (set_march_sound) {native}, $02
  $BA80  40                         LOADL_qimm   ; inline operand = 0
  $BA81  2B                         STORE_quick   ; inline operand = 11
 >$BA82  0B                         LOADL_quick   ; inline operand = 11
  $BA83  D2                         LSHIFT1
  $BA84  D2                         LSHIFT1
  $BA85  2A                         STORE_quick   ; inline operand = 10
  $BA86  0A                         LOADL_quick   ; inline operand = 10
  $BA87  90 84 00                   ADD_imm2               $0084
  $BA8A  B3                         PUSHL
  $BA8B  60                         PUSH_qimm   ; inline operand = 0
  $BA8C  0D                         LOADL_quick   ; inline operand = 13
  $BA8D  8F F8                      BYTE_ADD_imm1          -8
  $BA8F  B3                         PUSHL
  $BA90  0C                         LOADL_quick   ; inline operand = 12
  $BA91  8F FC                      BYTE_ADD_imm1          -4
  $BA93  B3                         PUSHL
  $BA94  8D 3C                      BYTE_PUSH_imm1         +60
  $BA96  69                         PUSH_qimm   ; inline operand = 9
  $BA97  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $BA9B  0A                         LOADL_quick   ; inline operand = 10
  $BA9C  90 85 00                   ADD_imm2               $0085
  $BA9F  B3                         PUSHL
  $BAA0  60                         PUSH_qimm   ; inline operand = 0
  $BAA1  0D                         LOADL_quick   ; inline operand = 13
  $BAA2  8F F8                      BYTE_ADD_imm1          -8
  $BAA4  B3                         PUSHL
  $BAA5  0C                         LOADL_quick   ; inline operand = 12
  $BAA6  74                         ADD_qimm   ; inline operand = 4
  $BAA7  B3                         PUSHL
  $BAA8  8D 3D                      BYTE_PUSH_imm1         +61
  $BAAA  69                         PUSH_qimm   ; inline operand = 9
  $BAAB  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $BAAF  0A                         LOADL_quick   ; inline operand = 10
  $BAB0  90 86 00                   ADD_imm2               $0086
  $BAB3  B3                         PUSHL
  $BAB4  60                         PUSH_qimm   ; inline operand = 0
  $BAB5  3D                         PUSH_quick   ; inline operand = 13
  $BAB6  0C                         LOADL_quick   ; inline operand = 12
  $BAB7  8F FC                      BYTE_ADD_imm1          -4
  $BAB9  B3                         PUSHL
  $BABA  8D 3E                      BYTE_PUSH_imm1         +62
  $BABC  69                         PUSH_qimm   ; inline operand = 9
  $BABD  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $BAC1  0A                         LOADL_quick   ; inline operand = 10
  $BAC2  90 87 00                   ADD_imm2               $0087
  $BAC5  B3                         PUSHL
  $BAC6  60                         PUSH_qimm   ; inline operand = 0
  $BAC7  3D                         PUSH_quick   ; inline operand = 13
  $BAC8  0C                         LOADL_quick   ; inline operand = 12
  $BAC9  74                         ADD_qimm   ; inline operand = 4
  $BACA  B3                         PUSHL
  $BACB  8D 3F                      BYTE_PUSH_imm1         +63
  $BACD  69                         PUSH_qimm   ; inline operand = 9
  $BACE  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $BAD2  61                         PUSH_qimm   ; inline operand = 1
  $BAD3  66                         PUSH_qimm   ; inline operand = 6
  $BAD4  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $BAD8  A5 46 78                   BYTE_LOADL_abs         $7846 (msg_speed)
  $BADB  D2                         LSHIFT1
  $BADC  B3                         PUSHL
  $BADD  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $BAE1  0B                         LOADL_quick   ; inline operand = 11
  $BAE2  D0                         INC
  $BAE3  2B                         STORE_quick   ; inline operand = 11
  $BAE4  0B                         LOADL_quick   ; inline operand = 11
  $BAE5  53                         LOADR_qimm   ; inline operand = 3
  $BAE6  C6                         UCMPLT
  $BAE7  D7 82 BA                   JUMPT_abs              $BA82
  $BAEA  64                         PUSH_qimm   ; inline operand = 4
  $BAEB  8D 3C                      BYTE_PUSH_imm1         +60
  $BAED  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $BAF1  60                         PUSH_qimm   ; inline operand = 0
  $BAF2  E9 70 9C 02                CALL_abs_imm1          $9C70 (set_march_sound) {native}, $02
  $BAF6  8E E1 BF                   PUSH_imm2              $BFE1
  $BAF9  64                         PUSH_qimm   ; inline operand = 4
  $BAFA  8D 10                      BYTE_PUSH_imm1         +16
  $BAFC  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $BB00  6E                         PUSH_qimm   ; inline operand = 14
  $BB01  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $BB05  CF                         RETURN

; ============================================================
; sub $BB06   (frame_off=-4, body @ $BB0B)
; ============================================================
  $BB0B  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $BB0E  2B                         STORE_quick   ; inline operand = 11
  $BB0F  40                         LOADL_qimm   ; inline operand = 0
  $BB10  2A                         STORE_quick   ; inline operand = 10
  $BB11  D6 4C BB                   JUMP_abs               $BB4C
 >$BB14  3B                         PUSH_quick   ; inline operand = 11
  $BB15  E9 A0 D5 02                CALL_abs_imm1          $D5A0 (is_d8ba_zero) {bytecode}, $02
  $BB19  D7 37 BB                   JUMPT_abs              $BB37
  $BB1C  0B                         LOADL_quick   ; inline operand = 11
  $BB1D  A6 2F 78                   LOADR_abs              $782F (active_record)
  $BB20  C0                         CMPEQ
  $BB21  D7 37 BB                   JUMPT_abs              $BB37
  $BB24  AA 2F 78                   PUSH_abs               $782F (active_record)
  $BB27  3B                         PUSH_quick   ; inline operand = 11
  $BB28  E9 85 D5 04                CALL_abs_imm1          $D585 (same_d8ba) {bytecode}, $04
  $BB2C  D8 37 BB                   JUMPF_abs              $BB37
  $BB2F  3B                         PUSH_quick   ; inline operand = 11
  $BB30  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $BB34  D8 54 BB                   JUMPF_abs              $BB54
 >$BB37  8E BF 00                   PUSH_imm2              $00BF
  $BB3A  0B                         LOADL_quick   ; inline operand = 11
  $BB3B  8F 11                      BYTE_ADD_imm1          +17
  $BB3D  B4                         POPR
  $BB3E  B3                         PUSHL
  $BB3F  D3                         BYTE_DEREF
  $BB40  DA                         AND
 >$BB41  D4                         BYTE_POPSTORE
  $BB42  0A                         LOADL_quick   ; inline operand = 10
  $BB43  D0                         INC
  $BB44  2A                         STORE_quick   ; inline operand = 10
  $BB45  D1                         DEC
  $BB46  0B                         LOADL_quick   ; inline operand = 11
  $BB47  8F 19                      BYTE_ADD_imm1          +25
  $BB49  2B                         STORE_quick   ; inline operand = 11
  $BB4A  8F E7                      BYTE_ADD_imm1          -25
 >$BB4C  0A                         LOADL_quick   ; inline operand = 10
  $BB4D  8B 29                      BYTE_LOADR_imm1        +41
  $BB4F  C6                         UCMPLT
  $BB50  D7 14 BB                   JUMPT_abs              $BB14
  $BB53  CF                         RETURN
 >$BB54  0C                         LOADL_quick   ; inline operand = 12
  $BB55  51                         LOADR_qimm   ; inline operand = 1
  $BB56  C0                         CMPEQ
  $BB57  D8 6E BB                   JUMPF_abs              $BB6E
  $BB5A  3B                         PUSH_quick   ; inline operand = 11
  $BB5B  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $BB5F  D7 6E BB                   JUMPT_abs              $BB6E
 >$BB62  8D 40                      BYTE_PUSH_imm1         +64
  $BB64  0B                         LOADL_quick   ; inline operand = 11
  $BB65  8F 11                      BYTE_ADD_imm1          +17
  $BB67  B4                         POPR
  $BB68  B3                         PUSHL
  $BB69  D3                         BYTE_DEREF
  $BB6A  DB                         OR
  $BB6B  D6 41 BB                   JUMP_abs               $BB41
 >$BB6E  0C                         LOADL_quick   ; inline operand = 12
  $BB6F  52                         LOADR_qimm   ; inline operand = 2
  $BB70  C0                         CMPEQ
  $BB71  D8 37 BB                   JUMPF_abs              $BB37
  $BB74  3B                         PUSH_quick   ; inline operand = 11
  $BB75  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $BB79  D8 37 BB                   JUMPF_abs              $BB37
  $BB7C  D6 62 BB                   JUMP_abs               $BB62

