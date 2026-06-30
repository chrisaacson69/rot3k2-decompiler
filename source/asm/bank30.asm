VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 30
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 30: found 97 bytecode-subroutine stubs

; ============================================================
; sub $C003   (frame_off=+0, body @ $C008)
; ============================================================
  $C008  6A                         PUSH_qimm   ; inline operand = 10
  $C009  6A                         PUSH_qimm   ; inline operand = 10
  $C00A  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $C00E  8E BE DD                   PUSH_imm2              $DDBE
  $C011  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $C015  AC 05 C8                   CALL_abs               $C805 (wait_button_release_then_press) {bytecode}
  $C018  CF                         RETURN

; ============================================================
; sub $C019   (frame_off=-3, body @ $C01E)
; ============================================================
  $C01E  0C                         LOADL_quick   ; inline operand = 12
  $C01F  8F 13                      BYTE_ADD_imm1          +19
  $C021  B0                         DEREF
  $C022  85 FD                      STORE_near             $FD
  $C024  81 FD                      LOADL_near             $FD
  $C026  8B FF                      BYTE_LOADR_imm1        -1
  $C028  C0                         CMPEQ
  $C029  D8 2F C0                   JUMPF_abs              $C02F
  $C02C  AC 03 C0                   CALL_abs               $C003 (draw_prompt_and_wait_button) {bytecode}
 >$C02F  81 FD                      LOADL_near             $FD
  $C031  8B FE                      BYTE_LOADR_imm1        -2
  $C033  C0                         CMPEQ
  $C034  D8 43 C0                   JUMPF_abs              $C043
  $C037  0D                         LOADL_quick   ; inline operand = 13
  $C038  8C 1A 60                   LOADR_imm2             $601A
  $C03B  BB                         ADD
  $C03C  D3                         BYTE_DEREF
  $C03D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C040  D6 5B C0                   JUMP_abs               $C05B
 >$C043  61                         PUSH_qimm   ; inline operand = 1
  $C044  DE FF FF                   LEAL_far               $FFFF
  $C047  B3                         PUSHL
  $C048  81 FD                      LOADL_near             $FD
  $C04A  59                         LOADR_qimm   ; inline operand = 9
  $C04B  B5                         MULT
  $C04C  1D                         LOADR_quick   ; inline operand = 13
  $C04D  BB                         ADD
  $C04E  8C 44 A8                   LOADR_imm2             $A844
  $C051  BB                         ADD
  $C052  B3                         PUSHL
  $C053  8E F9 00                   PUSH_imm2              $00F9
  $C056  62                         PUSH_qimm   ; inline operand = 2
  $C057  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
 >$C05B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C05E  CF                         RETURN

; ============================================================
; sub $C05F   (frame_off=-4, body @ $C064)
; ============================================================
  $C064  0C                         LOADL_quick   ; inline operand = 12
  $C065  8F 13                      BYTE_ADD_imm1          +19
  $C067  B0                         DEREF
  $C068  2A                         STORE_quick   ; inline operand = 10
  $C069  0A                         LOADL_quick   ; inline operand = 10
  $C06A  8B FF                      BYTE_LOADR_imm1        -1
  $C06C  C0                         CMPEQ
  $C06D  D8 73 C0                   JUMPF_abs              $C073
  $C070  AC 03 C0                   CALL_abs               $C003 (draw_prompt_and_wait_button) {bytecode}
 >$C073  0D                         LOADL_quick   ; inline operand = 13
  $C074  D9 02 00 00 00 81 C0 01 00 A6 C0 8C ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$C081 1=>$C0A6 default=>$C08C
 >$C081  0A                         LOADL_quick   ; inline operand = 10
  $C082  8B FE                      BYTE_LOADR_imm1        -2
  $C084  C0                         CMPEQ
  $C085  D8 8E C0                   JUMPF_abs              $C08E
  $C088  A4 1E 60                   LOADL_abs              $601E
 >$C08B  2B                         STORE_quick   ; inline operand = 11
 >$C08C  0B                         LOADL_quick   ; inline operand = 11
  $C08D  CF                         RETURN
 >$C08E  62                         PUSH_qimm   ; inline operand = 2
  $C08F  DE FE FF                   LEAL_far               $FFFE
  $C092  B3                         PUSHL
  $C093  0A                         LOADL_quick   ; inline operand = 10
  $C094  59                         LOADR_qimm   ; inline operand = 9
  $C095  B5                         MULT
  $C096  8C 48 A8                   LOADR_imm2             $A848
 >$C099  BB                         ADD
  $C09A  B3                         PUSHL
  $C09B  8E F9 00                   PUSH_imm2              $00F9
  $C09E  62                         PUSH_qimm   ; inline operand = 2
  $C09F  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $C0A3  D6 8C C0                   JUMP_abs               $C08C
 >$C0A6  0A                         LOADL_quick   ; inline operand = 10
  $C0A7  8B FE                      BYTE_LOADR_imm1        -2
  $C0A9  C0                         CMPEQ
  $C0AA  D8 B3 C0                   JUMPF_abs              $C0B3
  $C0AD  A4 21 60                   LOADL_abs              $6021
  $C0B0  D6 8B C0                   JUMP_abs               $C08B
 >$C0B3  62                         PUSH_qimm   ; inline operand = 2
  $C0B4  DE FE FF                   LEAL_far               $FFFE
  $C0B7  B3                         PUSHL
  $C0B8  0A                         LOADL_quick   ; inline operand = 10
  $C0B9  59                         LOADR_qimm   ; inline operand = 9
  $C0BA  B5                         MULT
  $C0BB  8C 4B A8                   LOADR_imm2             $A84B
  $C0BE  D6 99 C0                   JUMP_abs               $C099

; ============================================================
; sub $C0C1   (frame_off=-3, body @ $C0C6)
; ============================================================
  $C0C6  0C                         LOADL_quick   ; inline operand = 12
  $C0C7  8F 13                      BYTE_ADD_imm1          +19
  $C0C9  B0                         DEREF
  $C0CA  85 FD                      STORE_near             $FD
  $C0CC  81 FD                      LOADL_near             $FD
  $C0CE  8B FF                      BYTE_LOADR_imm1        -1
  $C0D0  C0                         CMPEQ
  $C0D1  D8 D7 C0                   JUMPF_abs              $C0D7
  $C0D4  AC 03 C0                   CALL_abs               $C003 (draw_prompt_and_wait_button) {bytecode}
 >$C0D7  0D                         LOADL_quick   ; inline operand = 13
  $C0D8  D9 02 00 00 00 E5 C0 01 00 10 C1 F3 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$C0E5 1=>$C110 default=>$C0F3
 >$C0E5  81 FD                      LOADL_near             $FD
  $C0E7  8B FE                      BYTE_LOADR_imm1        -2
  $C0E9  C0                         CMPEQ
  $C0EA  D8 F7 C0                   JUMPF_abs              $C0F7
  $C0ED  A5 1D 60                   BYTE_LOADL_abs         $601D
 >$C0F0  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C0F3  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C0F6  CF                         RETURN
 >$C0F7  61                         PUSH_qimm   ; inline operand = 1
  $C0F8  DE FF FF                   LEAL_far               $FFFF
  $C0FB  B3                         PUSHL
  $C0FC  81 FD                      LOADL_near             $FD
  $C0FE  59                         LOADR_qimm   ; inline operand = 9
  $C0FF  B5                         MULT
  $C100  8C 47 A8                   LOADR_imm2             $A847
 >$C103  BB                         ADD
  $C104  B3                         PUSHL
  $C105  8E F9 00                   PUSH_imm2              $00F9
  $C108  62                         PUSH_qimm   ; inline operand = 2
  $C109  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $C10D  D6 F3 C0                   JUMP_abs               $C0F3
 >$C110  81 FD                      LOADL_near             $FD
  $C112  8B FE                      BYTE_LOADR_imm1        -2
  $C114  C0                         CMPEQ
  $C115  D8 1E C1                   JUMPF_abs              $C11E
  $C118  A5 20 60                   BYTE_LOADL_abs         $6020
  $C11B  D6 F0 C0                   JUMP_abs               $C0F0
 >$C11E  61                         PUSH_qimm   ; inline operand = 1
  $C11F  DE FF FF                   LEAL_far               $FFFF
  $C122  B3                         PUSHL
  $C123  81 FD                      LOADL_near             $FD
  $C125  59                         LOADR_qimm   ; inline operand = 9
  $C126  B5                         MULT
  $C127  8C 4A A8                   LOADR_imm2             $A84A
  $C12A  D6 03 C1                   JUMP_abs               $C103

; ============================================================
; sub $C12D   (frame_off=-4, body @ $C132)
; ============================================================
  $C132  0C                         LOADL_quick   ; inline operand = 12
  $C133  8F 13                      BYTE_ADD_imm1          +19
  $C135  B0                         DEREF
  $C136  2B                         STORE_quick   ; inline operand = 11
  $C137  0B                         LOADL_quick   ; inline operand = 11
  $C138  8B FF                      BYTE_LOADR_imm1        -1
  $C13A  C0                         CMPEQ
  $C13B  D8 41 C1                   JUMPF_abs              $C141
  $C13E  AC 03 C0                   CALL_abs               $C003 (draw_prompt_and_wait_button) {bytecode}
 >$C141  0B                         LOADL_quick   ; inline operand = 11
  $C142  8B FE                      BYTE_LOADR_imm1        -2
  $C144  C0                         CMPEQ
  $C145  D8 4C C1                   JUMPF_abs              $C14C
  $C148  40                         LOADL_qimm   ; inline operand = 0
  $C149  D6 4D C1                   JUMP_abs               $C14D
 >$C14C  41                         LOADL_qimm   ; inline operand = 1
 >$C14D  A2 FC FF                   BYTE_STORE_far         $FFFC
  $C150  62                         PUSH_qimm   ; inline operand = 2
  $C151  64                         PUSH_qimm   ; inline operand = 4
  $C152  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C156  A2 FD FF                   BYTE_STORE_far         $FFFD
  $C159  8E FA 00                   PUSH_imm2              $00FA
  $C15C  62                         PUSH_qimm   ; inline operand = 2
  $C15D  63                         PUSH_qimm   ; inline operand = 3
  $C15E  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $C162  0D                         LOADL_quick   ; inline operand = 13
  $C163  D5 00 00 04 00 BC C1 72 C1 CA C1 F4 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$C172 1=>$C1CA 2=>$C1F4 3=>$C21B default=>$C1BC
 >$C172  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $C175  D7 85 C1                   JUMPT_abs              $C185
  $C178  8E 23 60                   PUSH_imm2              $6023
  $C17B  8E 05 79                   PUSH_imm2              $7905
  $C17E  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $C182  D6 96 C1                   JUMP_abs               $C196
 >$C185  68                         PUSH_qimm   ; inline operand = 8
  $C186  8E 05 79                   PUSH_imm2              $7905
  $C189  0B                         LOADL_quick   ; inline operand = 11
  $C18A  D2                         LSHIFT1
  $C18B  D2                         LSHIFT1
  $C18C  8C 04 A0                   LOADR_imm2             $A004
  $C18F  BB                         ADD
  $C190  B0                         DEREF
  $C191  B3                         PUSHL
  $C192  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
 >$C196  8E CA DD                   PUSH_imm2              $DDCA
 >$C199  8E 05 79                   PUSH_imm2              $7905
  $C19C  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
  $C1A0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $C1A3  D8 B1 C1                   JUMPF_abs              $C1B1
  $C1A6  0B                         LOADL_quick   ; inline operand = 11
  $C1A7  D2                         LSHIFT1
  $C1A8  D2                         LSHIFT1
  $C1A9  8C 06 A0                   LOADR_imm2             $A006
  $C1AC  BB                         ADD
  $C1AD  B0                         DEREF
  $C1AE  D6 B4 C1                   JUMP_abs               $C1B4
 >$C1B1  8A 2A 60                   LOADL_imm2             $602A
 >$C1B4  B3                         PUSHL
  $C1B5  8E 05 79                   PUSH_imm2              $7905
  $C1B8  E9 57 E1 04                CALL_abs_imm1          $E157 (strcat) {bytecode}, $04
 >$C1BC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $C1BF  B3                         PUSHL
  $C1C0  62                         PUSH_qimm   ; inline operand = 2
  $C1C1  63                         PUSH_qimm   ; inline operand = 3
  $C1C2  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $C1C6  8A 05 79                   LOADL_imm2             $7905
  $C1C9  CF                         RETURN
 >$C1CA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $C1CD  D7 DD C1                   JUMPT_abs              $C1DD
  $C1D0  8E 23 60                   PUSH_imm2              $6023
  $C1D3  8E 05 79                   PUSH_imm2              $7905
  $C1D6  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $C1DA  D6 EE C1                   JUMP_abs               $C1EE
 >$C1DD  68                         PUSH_qimm   ; inline operand = 8
  $C1DE  8E 05 79                   PUSH_imm2              $7905
  $C1E1  0B                         LOADL_quick   ; inline operand = 11
  $C1E2  D2                         LSHIFT1
  $C1E3  D2                         LSHIFT1
  $C1E4  8C 04 A0                   LOADR_imm2             $A004
  $C1E7  BB                         ADD
  $C1E8  B0                         DEREF
  $C1E9  B3                         PUSHL
  $C1EA  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
 >$C1EE  8E CC DD                   PUSH_imm2              $DDCC
  $C1F1  D6 99 C1                   JUMP_abs               $C199
 >$C1F4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $C1F7  D7 07 C2                   JUMPT_abs              $C207
  $C1FA  8E 23 60                   PUSH_imm2              $6023
 >$C1FD  8E 05 79                   PUSH_imm2              $7905
  $C200  E9 40 E1 04                CALL_abs_imm1          $E140 (strcpy) {bytecode}, $04
  $C204  D6 BC C1                   JUMP_abs               $C1BC
 >$C207  68                         PUSH_qimm   ; inline operand = 8
  $C208  8E 05 79                   PUSH_imm2              $7905
  $C20B  0B                         LOADL_quick   ; inline operand = 11
  $C20C  D2                         LSHIFT1
  $C20D  D2                         LSHIFT1
  $C20E  8C 04 A0                   LOADR_imm2             $A004
 >$C211  BB                         ADD
  $C212  B0                         DEREF
  $C213  B3                         PUSHL
  $C214  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $C218  D6 BC C1                   JUMP_abs               $C1BC
 >$C21B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $C21E  D7 27 C2                   JUMPT_abs              $C227
  $C221  8E 2A 60                   PUSH_imm2              $602A
  $C224  D6 FD C1                   JUMP_abs               $C1FD
 >$C227  68                         PUSH_qimm   ; inline operand = 8
  $C228  8E 05 79                   PUSH_imm2              $7905
  $C22B  0B                         LOADL_quick   ; inline operand = 11
  $C22C  D2                         LSHIFT1
  $C22D  D2                         LSHIFT1
  $C22E  8C 06 A0                   LOADR_imm2             $A006
  $C231  D6 11 C2                   JUMP_abs               $C211

; ============================================================
; sub $C234   (frame_off=-4, body @ $C239)
; ============================================================
  $C239  0C                         LOADL_quick   ; inline operand = 12
  $C23A  8C F4 73                   LOADR_imm2             $73F4
  $C23D  BC                         SUB
  $C23E  8B 19                      BYTE_LOADR_imm1        +25
  $C240  B8                         UDIV
  $C241  53                         LOADR_qimm   ; inline operand = 3
  $C242  BD                         LSHIFT
  $C243  8C 44 B9                   LOADR_imm2             $B944
  $C246  BB                         ADD
  $C247  2A                         STORE_quick   ; inline operand = 10
  $C248  0D                         LOADL_quick   ; inline operand = 13
  $C249  D9 02 00 00 00 56 C2 01 00 68 C2 66 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$C256 1=>$C268 default=>$C266
 >$C256  62                         PUSH_qimm   ; inline operand = 2
  $C257  DE FE FF                   LEAL_far               $FFFE
  $C25A  B3                         PUSHL
  $C25B  0A                         LOADL_quick   ; inline operand = 10
  $C25C  D0                         INC
 >$C25D  B3                         PUSHL
  $C25E  8E F8 00                   PUSH_imm2              $00F8
  $C261  62                         PUSH_qimm   ; inline operand = 2
  $C262  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
 >$C266  0B                         LOADL_quick   ; inline operand = 11
  $C267  CF                         RETURN
 >$C268  62                         PUSH_qimm   ; inline operand = 2
  $C269  DE FE FF                   LEAL_far               $FFFE
  $C26C  B3                         PUSHL
  $C26D  0A                         LOADL_quick   ; inline operand = 10
  $C26E  73                         ADD_qimm   ; inline operand = 3
  $C26F  D6 5D C2                   JUMP_abs               $C25D

; ============================================================
; sub $C272   (frame_off=-3, body @ $C277)
; ============================================================
  $C277  0C                         LOADL_quick   ; inline operand = 12
  $C278  8C F4 73                   LOADR_imm2             $73F4
  $C27B  BC                         SUB
  $C27C  8B 19                      BYTE_LOADR_imm1        +25
  $C27E  B8                         UDIV
  $C27F  53                         LOADR_qimm   ; inline operand = 3
  $C280  BD                         LSHIFT
  $C281  8C 44 B9                   LOADR_imm2             $B944
  $C284  BB                         ADD
  $C285  85 FD                      STORE_near             $FD
  $C287  0D                         LOADL_quick   ; inline operand = 13
  $C288  D5 00 00 04 00 A6 C2 97 C2 AA C2 B6 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$C297 1=>$C2AA 2=>$C2B6 3=>$C2C1 default=>$C2A6
 >$C297  61                         PUSH_qimm   ; inline operand = 1
  $C298  DE FF FF                   LEAL_far               $FFFF
  $C29B  B3                         PUSHL
  $C29C  87 FD                      PUSH_near              $FD
 >$C29E  8E F8 00                   PUSH_imm2              $00F8
  $C2A1  62                         PUSH_qimm   ; inline operand = 2
  $C2A2  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
 >$C2A6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C2A9  CF                         RETURN
 >$C2AA  61                         PUSH_qimm   ; inline operand = 1
  $C2AB  DE FF FF                   LEAL_far               $FFFF
  $C2AE  B3                         PUSHL
  $C2AF  81 FD                      LOADL_near             $FD
  $C2B1  75                         ADD_qimm   ; inline operand = 5
 >$C2B2  B3                         PUSHL
  $C2B3  D6 9E C2                   JUMP_abs               $C29E
 >$C2B6  61                         PUSH_qimm   ; inline operand = 1
  $C2B7  DE FF FF                   LEAL_far               $FFFF
  $C2BA  B3                         PUSHL
  $C2BB  81 FD                      LOADL_near             $FD
  $C2BD  76                         ADD_qimm   ; inline operand = 6
  $C2BE  D6 B2 C2                   JUMP_abs               $C2B2
 >$C2C1  61                         PUSH_qimm   ; inline operand = 1
  $C2C2  DE FF FF                   LEAL_far               $FFFF
  $C2C5  B3                         PUSHL
  $C2C6  81 FD                      LOADL_near             $FD
  $C2C8  77                         ADD_qimm   ; inline operand = 7
  $C2C9  D6 B2 C2                   JUMP_abs               $C2B2

; ============================================================
; sub $C2CC   (frame_off=-3, body @ $C2D1)
; ============================================================
  $C2D1  63                         PUSH_qimm   ; inline operand = 3
  $C2D2  3C                         PUSH_quick   ; inline operand = 12
  $C2D3  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $C2D7  56                         LOADR_qimm   ; inline operand = 6
  $C2D8  B5                         MULT
  $C2D9  8C E2 BA                   LOADR_imm2             $BAE2
  $C2DC  BB                         ADD
  $C2DD  2B                         STORE_quick   ; inline operand = 11
  $C2DE  62                         PUSH_qimm   ; inline operand = 2
  $C2DF  64                         PUSH_qimm   ; inline operand = 4
  $C2E0  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C2E4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $C2E7  8E F8 00                   PUSH_imm2              $00F8
  $C2EA  62                         PUSH_qimm   ; inline operand = 2
  $C2EB  63                         PUSH_qimm   ; inline operand = 3
  $C2EC  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $C2F0  0D                         LOADL_quick   ; inline operand = 13
  $C2F1  D9 01 00 00 00 FA C2 03 C3 SWITCH_noncontig       count=1   ; .table 1 (key,target) + default (noncontiguous); SWITCH 0=>$C2FA default=>$C303
 >$C2FA  66                         PUSH_qimm   ; inline operand = 6
  $C2FB  8E 05 79                   PUSH_imm2              $7905
  $C2FE  3B                         PUSH_quick   ; inline operand = 11
  $C2FF  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
 >$C303  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $C306  B3                         PUSHL
  $C307  62                         PUSH_qimm   ; inline operand = 2
  $C308  63                         PUSH_qimm   ; inline operand = 3
  $C309  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $C30D  8A 05 79                   LOADL_imm2             $7905
  $C310  CF                         RETURN

; ============================================================
; sub $C311   (frame_off=-4, body @ $C316)
; ============================================================
  $C316  3C                         PUSH_quick   ; inline operand = 12
  $C317  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $C31B  D8 20 C3                   JUMPF_abs              $C320
  $C31E  40                         LOADL_qimm   ; inline operand = 0
  $C31F  CF                         RETURN
 >$C320  3C                         PUSH_quick   ; inline operand = 12
  $C321  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $C325  2B                         STORE_quick   ; inline operand = 11
  $C326  D7 2B C3                   JUMPT_abs              $C32B
  $C329  44                         LOADL_qimm   ; inline operand = 4
  $C32A  CF                         RETURN
 >$C32B  0B                         LOADL_quick   ; inline operand = 11
  $C32C  72                         ADD_qimm   ; inline operand = 2
  $C32D  D6 3B C3                   JUMP_abs               $C33B
 >$C330  0A                         LOADL_quick   ; inline operand = 10
  $C331  72                         ADD_qimm   ; inline operand = 2
  $C332  B0                         DEREF
  $C333  1C                         LOADR_quick   ; inline operand = 12
  $C334  C0                         CMPEQ
  $C335  D8 3A C3                   JUMPF_abs              $C33A
  $C338  41                         LOADL_qimm   ; inline operand = 1
  $C339  CF                         RETURN
 >$C33A  0A                         LOADL_quick   ; inline operand = 10
 >$C33B  B0                         DEREF
  $C33C  2A                         STORE_quick   ; inline operand = 10
  $C33D  0A                         LOADL_quick   ; inline operand = 10
  $C33E  D7 30 C3                   JUMPT_abs              $C330
  $C341  0B                         LOADL_quick   ; inline operand = 11
  $C342  74                         ADD_qimm   ; inline operand = 4
  $C343  B0                         DEREF
  $C344  1C                         LOADR_quick   ; inline operand = 12
  $C345  C0                         CMPEQ
  $C346  D8 4B C3                   JUMPF_abs              $C34B
  $C349  42                         LOADL_qimm   ; inline operand = 2
  $C34A  CF                         RETURN
 >$C34B  43                         LOADL_qimm   ; inline operand = 3
  $C34C  CF                         RETURN

; ============================================================
; sub $C34D   (frame_off=+0, body @ $C352)
; ============================================================
  $C352  0C                         LOADL_quick   ; inline operand = 12
  $C353  7C                         ADD_qimm   ; inline operand = 12
  $C354  B0                         DEREF
  $C355  D7 5B C3                   JUMPT_abs              $C35B
  $C358  89 64                      BYTE_LOADL_imm1        +100
  $C35A  CF                         RETURN
 >$C35B  8D 64                      BYTE_PUSH_imm1         +100
  $C35D  0C                         LOADL_quick   ; inline operand = 12
  $C35E  7C                         ADD_qimm   ; inline operand = 12
  $C35F  B0                         DEREF
  $C360  B3                         PUSHL
  $C361  8D 64                      BYTE_PUSH_imm1         +100
  $C363  0C                         LOADL_quick   ; inline operand = 12
  $C364  7E                         ADD_qimm   ; inline operand = 14
  $C365  B0                         DEREF
  $C366  B3                         PUSHL
  $C367  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $C36B  B3                         PUSHL
  $C36C  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $C370  CF                         RETURN

; ============================================================
; sub $C371   (frame_off=+0, body @ $C376)
; ============================================================
  $C376  0C                         LOADL_quick   ; inline operand = 12
  $C377  7C                         ADD_qimm   ; inline operand = 12
  $C378  B0                         DEREF
  $C379  D7 7F C3                   JUMPT_abs              $C37F
  $C37C  89 64                      BYTE_LOADL_imm1        +100
  $C37E  CF                         RETURN
 >$C37F  8D 64                      BYTE_PUSH_imm1         +100
  $C381  0C                         LOADL_quick   ; inline operand = 12
  $C382  7C                         ADD_qimm   ; inline operand = 12
  $C383  B0                         DEREF
  $C384  B3                         PUSHL
  $C385  0C                         LOADL_quick   ; inline operand = 12
  $C386  7E                         ADD_qimm   ; inline operand = 14
  $C387  B0                         DEREF
  $C388  B4                         POPR
  $C389  B8                         UDIV
  $C38A  B3                         PUSHL
  $C38B  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $C38F  CF                         RETURN

; ============================================================
; sub $C390   (frame_off=+0, body @ $C395)
; ============================================================
  $C395  A4 8C 7C                   LOADL_abs              $7C8C
  $C398  50                         LOADR_qimm   ; inline operand = 0
  $C399  C2                         SCMPLT
  $C39A  D8 A1 C3                   JUMPF_abs              $C3A1
  $C39D  40                         LOADL_qimm   ; inline operand = 0
  $C39E  D6 B2 C3                   JUMP_abs               $C3B2
 >$C3A1  A4 8C 7C                   LOADL_abs              $7C8C
  $C3A4  8B 1F                      BYTE_LOADR_imm1        +31
  $C3A6  C4                         SCMPGT
  $C3A7  D8 AF C3                   JUMPF_abs              $C3AF
  $C3AA  89 1F                      BYTE_LOADL_imm1        +31
  $C3AC  D6 B2 C3                   JUMP_abs               $C3B2
 >$C3AF  A4 8C 7C                   LOADL_abs              $7C8C
 >$C3B2  A8 8C 7C                   STORE_abs              $7C8C
  $C3B5  A4 8E 7C                   LOADL_abs              $7C8E
  $C3B8  50                         LOADR_qimm   ; inline operand = 0
  $C3B9  C2                         SCMPLT
  $C3BA  D8 C1 C3                   JUMPF_abs              $C3C1
  $C3BD  40                         LOADL_qimm   ; inline operand = 0
  $C3BE  D6 D2 C3                   JUMP_abs               $C3D2
 >$C3C1  A4 8E 7C                   LOADL_abs              $7C8E
  $C3C4  8B 1D                      BYTE_LOADR_imm1        +29
  $C3C6  C4                         SCMPGT
  $C3C7  D8 CF C3                   JUMPF_abs              $C3CF
  $C3CA  89 1D                      BYTE_LOADL_imm1        +29
  $C3CC  D6 D2 C3                   JUMP_abs               $C3D2
 >$C3CF  A4 8E 7C                   LOADL_abs              $7C8E
 >$C3D2  A8 8E 7C                   STORE_abs              $7C8E
  $C3D5  CF                         RETURN

; ============================================================
; sub $C3D6   (frame_off=+0, body @ $C3DB)
; ============================================================
  $C3DB  0C                         LOADL_quick   ; inline operand = 12
  $C3DC  50                         LOADR_qimm   ; inline operand = 0
  $C3DD  C5                         SCMPGE
  $C3DE  D8 E5 C3                   JUMPF_abs              $C3E5
  $C3E1  0C                         LOADL_quick   ; inline operand = 12
  $C3E2  A8 8C 7C                   STORE_abs              $7C8C
 >$C3E5  0D                         LOADL_quick   ; inline operand = 13
  $C3E6  50                         LOADR_qimm   ; inline operand = 0
  $C3E7  C5                         SCMPGE
  $C3E8  D8 EF C3                   JUMPF_abs              $C3EF
  $C3EB  0D                         LOADL_quick   ; inline operand = 13
  $C3EC  A8 8E 7C                   STORE_abs              $7C8E
 >$C3EF  AC 90 C3                   CALL_abs               $C390 (clamp_cursor) {bytecode}
  $C3F2  CF                         RETURN

; ============================================================
; sub $C3F3   (frame_off=+0, body @ $C3F8)
; ============================================================
  $C3F8  0C                         LOADL_quick   ; inline operand = 12
  $C3F9  A8 8C 7C                   STORE_abs              $7C8C
  $C3FC  AC 90 C3                   CALL_abs               $C390 (clamp_cursor) {bytecode}
  $C3FF  CF                         RETURN

; ============================================================
; sub $C400   (frame_off=+0, body @ $C405)
; ============================================================
  $C405  0C                         LOADL_quick   ; inline operand = 12
  $C406  A8 8E 7C                   STORE_abs              $7C8E
  $C409  AC 90 C3                   CALL_abs               $C390 (clamp_cursor) {bytecode}
  $C40C  CF                         RETURN

; ============================================================
; sub $C40D   (frame_off=+0, body @ $C412)
; ============================================================
  $C412  0C                         LOADL_quick   ; inline operand = 12
  $C413  53                         LOADR_qimm   ; inline operand = 3
  $C414  C7                         UCMPLE
  $C415  D8 1C C4                   JUMPF_abs              $C41C
  $C418  0C                         LOADL_quick   ; inline operand = 12
  $C419  A9 94 7C                   BYTE_STORE_abs         $7C94
 >$C41C  CF                         RETURN

; ============================================================
; sub $C41D   (frame_off=+0, body @ $C422)
; ============================================================
  $C422  3D                         PUSH_quick   ; inline operand = 13
  $C423  3C                         PUSH_quick   ; inline operand = 12
  $C424  E9 D6 C3 04                CALL_abs_imm1          $C3D6 (set_cursor_xy_signed) {bytecode}, $04
  $C428  CF                         RETURN

; ============================================================
; sub $C429   (frame_off=+0, body @ $C42E)
; ============================================================
  $C42E  3C                         PUSH_quick   ; inline operand = 12
  $C42F  E9 F3 C3 02                CALL_abs_imm1          $C3F3 (set_cursor_col_clamped) {bytecode}, $02
  $C433  CF                         RETURN

; ============================================================
; sub $C434   (frame_off=+0, body @ $C439)
; ============================================================
  $C439  3C                         PUSH_quick   ; inline operand = 12
  $C43A  E9 00 C4 02                CALL_abs_imm1          $C400 (set_cursor_col_clamped_c400) {bytecode}, $02
  $C43E  CF                         RETURN

; ============================================================
; sub $C43F   (frame_off=+0, body @ $C444)
; ============================================================
  $C444  3C                         PUSH_quick   ; inline operand = 12
  $C445  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $C449  CF                         RETURN

; ============================================================
; sub $C44A   (frame_off=+0, body @ $C44F)
; ============================================================
  $C44F  60                         PUSH_qimm   ; inline operand = 0
  $C450  3C                         PUSH_quick   ; inline operand = 12
  $C451  E9 63 D9 04                CALL_abs_imm1          $D963 (native_prologue_trap_d963) {native}, $04
  $C455  CF                         RETURN

; ============================================================
; sub $C456   (frame_off=+0, body @ $C45B)
; ============================================================
  $C45B  61                         PUSH_qimm   ; inline operand = 1
  $C45C  3C                         PUSH_quick   ; inline operand = 12
  $C45D  E9 63 D9 04                CALL_abs_imm1          $D963 (native_prologue_trap_d963) {native}, $04
  $C461  CF                         RETURN

; ============================================================
; sub $C462   (frame_off=-4, body @ $C467)
; ============================================================
  $C467  40                         LOADL_qimm   ; inline operand = 0
  $C468  2B                         STORE_quick   ; inline operand = 11
  $C469  D6 77 C4                   JUMP_abs               $C477
 >$C46C  0B                         LOADL_quick   ; inline operand = 11
  $C46D  5A                         LOADR_qimm   ; inline operand = 10
  $C46E  B5                         MULT
  $C46F  1A                         LOADR_quick   ; inline operand = 10
  $C470  BB                         ADD
  $C471  2B                         STORE_quick   ; inline operand = 11
  $C472  0C                         LOADL_quick   ; inline operand = 12
  $C473  B3                         PUSHL
  $C474  B0                         DEREF
  $C475  D0                         INC
  $C476  B1                         POPSTORE
 >$C477  0C                         LOADL_quick   ; inline operand = 12
  $C478  B0                         DEREF
  $C479  D3                         BYTE_DEREF
  $C47A  8F D0                      BYTE_ADD_imm1          -48
  $C47C  2A                         STORE_quick   ; inline operand = 10
  $C47D  5A                         LOADR_qimm   ; inline operand = 10
  $C47E  C6                         UCMPLT
  $C47F  D7 6C C4                   JUMPT_abs              $C46C
  $C482  0B                         LOADL_quick   ; inline operand = 11
  $C483  CF                         RETURN

; ============================================================
; sub $C484   (frame_off=-1, body @ $C489)
; ============================================================
  $C489  B7 0C                      LONG                   $0C
  $C48B  0D                         LOADL_quick   ; inline operand = 13
  $C48C  00                         LOADL_quick   ; inline operand = 0
  $C48D  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C493  B7 08                      LONG                   $08
  $C495  D8 B0 C4                   JUMPF_abs              $C4B0
  $C498  0C                         LOADL_quick   ; inline operand = 12
  $C499  B3                         PUSHL
  $C49A  B0                         DEREF
  $C49B  D0                         INC
  $C49C  B1                         POPSTORE
  $C49D  D1                         DEC
  $C49E  B3                         PUSHL
  $C49F  B7 0C                      LONG                   $0C
  $C4A1  0D                         LOADL_quick   ; inline operand = 13
  $C4A2  00                         LOADL_quick   ; inline operand = 0
  $C4A3  B7 19 30 00 00 00          LONG                   $19 $30 $00 $00 $00
  $C4A9  B7 03                      LONG                   $03
  $C4AB  B7 27                      LONG                   $27
  $C4AD  D4                         BYTE_POPSTORE
  $C4AE  41                         LOADL_qimm   ; inline operand = 1
  $C4AF  CF                         RETURN
 >$C4B0  B7 0C                      LONG                   $0C
  $C4B2  0D                         LOADL_quick   ; inline operand = 13
  $C4B3  00                         LOADL_quick   ; inline operand = 0
  $C4B4  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C4BA  B7 02                      LONG                   $02
  $C4BC  B7 14                      LONG                   $14
  $C4BE  3C                         PUSH_quick   ; inline operand = 12
  $C4BF  E9 84 C4 06                CALL_abs_imm1          $C484 (itoa_recursive) {bytecode}, $06
  $C4C3  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C4C6  B7 0C                      LONG                   $0C
  $C4C8  0D                         LOADL_quick   ; inline operand = 13
  $C4C9  00                         LOADL_quick   ; inline operand = 0
  $C4CA  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C4D0  B7 1E                      LONG                   $1E
  $C4D2  B7 14                      LONG                   $14
  $C4D4  3C                         PUSH_quick   ; inline operand = 12
  $C4D5  E9 84 C4 06                CALL_abs_imm1          $C484 (itoa_recursive) {bytecode}, $06
  $C4D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C4DC  D0                         INC
  $C4DD  CF                         RETURN

; ============================================================
; sub $C4DE   (frame_off=-176, body @ $C4E3)
; ============================================================
  $C4E3  DE 50 FF                   LEAL_far               $FF50
  $C4E6  85 E6                      STORE_near             $E6
  $C4E8  0C                         LOADL_quick   ; inline operand = 12
  $C4E9  85 FD                      STORE_near             $FD
  $C4EB  D6 F9 C4                   JUMP_abs               $C4F9
 >$C4EE  81 E6                      LOADL_near             $E6
  $C4F0  D0                         INC
  $C4F1  85 E6                      STORE_near             $E6
  $C4F3  D1                         DEC
  $C4F4  B3                         PUSHL
  $C4F5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C4F8  D4                         BYTE_POPSTORE
 >$C4F9  81 FD                      LOADL_near             $FD
  $C4FB  D0                         INC
  $C4FC  85 FD                      STORE_near             $FD
  $C4FE  D1                         DEC
  $C4FF  D3                         BYTE_DEREF
  $C500  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C503  D8 7E C6                   JUMPF_abs              $C67E
  $C506  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C509  8B 25                      BYTE_LOADR_imm1        +37
  $C50B  C0                         CMPEQ
  $C50C  D8 EE C4                   JUMPF_abs              $C4EE
  $C50F  DE F3 FF                   LEAL_far               $FFF3
  $C512  85 F1                      STORE_near             $F1
  $C514  46                         LOADL_qimm   ; inline operand = 6
  $C515  21                         STORE_quick   ; inline operand = 1
  $C516  40                         LOADL_qimm   ; inline operand = 0
  $C517  A2 EE FF                   BYTE_STORE_far         $FFEE
  $C51A  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $C51D  A2 EF FF                   BYTE_STORE_far         $FFEF
  $C520  81 FD                      LOADL_near             $FD
  $C522  D3                         BYTE_DEREF
  $C523  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C526  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C529  8B 2D                      BYTE_LOADR_imm1        +45
  $C52B  C0                         CMPEQ
  $C52C  D8 3C C5                   JUMPF_abs              $C53C
  $C52F  41                         LOADL_qimm   ; inline operand = 1
  $C530  A2 EE FF                   BYTE_STORE_far         $FFEE
  $C533  81 FD                      LOADL_near             $FD
  $C535  D0                         INC
  $C536  85 FD                      STORE_near             $FD
  $C538  D3                         BYTE_DEREF
  $C539  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C53C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C53F  8B 30                      BYTE_LOADR_imm1        +48
  $C541  C5                         SCMPGE
  $C542  D8 59 C5                   JUMPF_abs              $C559
  $C545  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C548  8B 39                      BYTE_LOADR_imm1        +57
  $C54A  C3                         SCMPLE
  $C54B  D8 59 C5                   JUMPF_abs              $C559
  $C54E  DE FD FF                   LEAL_far               $FFFD
  $C551  B3                         PUSHL
  $C552  E9 62 C4 02                CALL_abs_imm1          $C462 (parse_uint_at_ptr) {bytecode}, $02
  $C556  D6 5A C5                   JUMP_abs               $C55A
 >$C559  40                         LOADL_qimm   ; inline operand = 0
 >$C55A  22                         STORE_quick   ; inline operand = 2
  $C55B  81 FD                      LOADL_near             $FD
  $C55D  D0                         INC
  $C55E  85 FD                      STORE_near             $FD
  $C560  D1                         DEC
  $C561  D3                         BYTE_DEREF
  $C562  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C565  8B 2E                      BYTE_LOADR_imm1        +46
  $C567  C0                         CMPEQ
  $C568  D8 82 C5                   JUMPF_abs              $C582
  $C56B  DE FD FF                   LEAL_far               $FFFD
  $C56E  B3                         PUSHL
  $C56F  E9 62 C4 02                CALL_abs_imm1          $C462 (parse_uint_at_ptr) {bytecode}, $02
  $C573  21                         STORE_quick   ; inline operand = 1
  $C574  41                         LOADL_qimm   ; inline operand = 1
  $C575  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $C578  81 FD                      LOADL_near             $FD
  $C57A  D0                         INC
  $C57B  85 FD                      STORE_near             $FD
  $C57D  D1                         DEC
  $C57E  D3                         BYTE_DEREF
  $C57F  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C582  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C585  B3                         PUSHL
  $C586  E9 8F E1 02                CALL_abs_imm1          $E18F (to_upper) {bytecode}, $02
  $C58A  8B 4C                      BYTE_LOADR_imm1        +76
  $C58C  C0                         CMPEQ
  $C58D  D8 9E C5                   JUMPF_abs              $C59E
  $C590  41                         LOADL_qimm   ; inline operand = 1
  $C591  A2 EF FF                   BYTE_STORE_far         $FFEF
  $C594  81 FD                      LOADL_near             $FD
  $C596  D0                         INC
  $C597  85 FD                      STORE_near             $FD
  $C599  D1                         DEC
  $C59A  D3                         BYTE_DEREF
  $C59B  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C59E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C5A1  B3                         PUSHL
  $C5A2  E9 8F E1 02                CALL_abs_imm1          $E18F (to_upper) {bytecode}, $02
  $C5A6  D9 05 00 00 00 7D C6 43 00 FD C5 44 ... SWITCH_noncontig       count=5   ; .table 5 (key,target) + default (noncontiguous); SWITCH 0=>$C67D 67=>$C5FD 68=>$C5BF 83=>$C5E8 85=>$C5BF default=>$C4EE
 >$C5BF  A0 EF FF                   BYTE_LOADL_far         $FFEF
  $C5C2  D8 DD C5                   JUMPF_abs              $C5DD
  $C5C5  0D                         LOADL_quick   ; inline operand = 13
  $C5C6  72                         ADD_qimm   ; inline operand = 2
  $C5C7  2D                         STORE_quick   ; inline operand = 13
  $C5C8  8F FE                      BYTE_ADD_imm1          -2
  $C5CA  B7 16                      LONG                   $16
 >$C5CC  B7 14                      LONG                   $14
  $C5CE  DE F1 FF                   LEAL_far               $FFF1
  $C5D1  B3                         PUSHL
  $C5D2  E9 84 C4 06                CALL_abs_imm1          $C484 (itoa_recursive) {bytecode}, $06
  $C5D6  CD                         SWAP
  $C5D7  02                         LOADL_quick   ; inline operand = 2
  $C5D8  BC                         SUB
  $C5D9  22                         STORE_quick   ; inline operand = 2
  $C5DA  D6 0E C6                   JUMP_abs               $C60E
 >$C5DD  0D                         LOADL_quick   ; inline operand = 13
  $C5DE  72                         ADD_qimm   ; inline operand = 2
  $C5DF  2D                         STORE_quick   ; inline operand = 13
  $C5E0  8F FE                      BYTE_ADD_imm1          -2
  $C5E2  B0                         DEREF
  $C5E3  B7 26                      LONG                   $26
  $C5E5  D6 CC C5                   JUMP_abs               $C5CC
 >$C5E8  0D                         LOADL_quick   ; inline operand = 13
  $C5E9  72                         ADD_qimm   ; inline operand = 2
  $C5EA  2D                         STORE_quick   ; inline operand = 13
  $C5EB  8F FE                      BYTE_ADD_imm1          -2
  $C5ED  B0                         DEREF
  $C5EE  85 F1                      STORE_near             $F1
  $C5F0  87 F1                      PUSH_near              $F1
  $C5F2  E9 79 E1 02                CALL_abs_imm1          $E179 (strlen) {bytecode}, $02
  $C5F6  CD                         SWAP
  $C5F7  02                         LOADL_quick   ; inline operand = 2
  $C5F8  BC                         SUB
  $C5F9  22                         STORE_quick   ; inline operand = 2
  $C5FA  D6 1B C6                   JUMP_abs               $C61B
 >$C5FD  02                         LOADL_quick   ; inline operand = 2
  $C5FE  D1                         DEC
  $C5FF  22                         STORE_quick   ; inline operand = 2
  $C600  81 F1                      LOADL_near             $F1
  $C602  D0                         INC
  $C603  85 F1                      STORE_near             $F1
  $C605  D1                         DEC
  $C606  B3                         PUSHL
  $C607  0D                         LOADL_quick   ; inline operand = 13
  $C608  72                         ADD_qimm   ; inline operand = 2
  $C609  2D                         STORE_quick   ; inline operand = 13
  $C60A  8F FE                      BYTE_ADD_imm1          -2
  $C60C  B0                         DEREF
  $C60D  D4                         BYTE_POPSTORE
 >$C60E  87 F1                      PUSH_near              $F1
  $C610  40                         LOADL_qimm   ; inline operand = 0
  $C611  D4                         BYTE_POPSTORE
  $C612  DE F3 FF                   LEAL_far               $FFF3
  $C615  85 F1                      STORE_near             $F1
  $C617  40                         LOADL_qimm   ; inline operand = 0
  $C618  A2 F0 FF                   BYTE_STORE_far         $FFF0
 >$C61B  02                         LOADL_quick   ; inline operand = 2
  $C61C  20                         STORE_quick   ; inline operand = 0
 >$C61D  02                         LOADL_quick   ; inline operand = 2
  $C61E  D1                         DEC
  $C61F  22                         STORE_quick   ; inline operand = 2
  $C620  D0                         INC
  $C621  50                         LOADR_qimm   ; inline operand = 0
  $C622  C4                         SCMPGT
  $C623  D8 39 C6                   JUMPF_abs              $C639
  $C626  A0 EE FF                   BYTE_LOADL_far         $FFEE
  $C629  D7 39 C6                   JUMPT_abs              $C639
  $C62C  81 E6                      LOADL_near             $E6
  $C62E  D0                         INC
  $C62F  85 E6                      STORE_near             $E6
  $C631  D1                         DEC
  $C632  B3                         PUSHL
  $C633  89 20                      BYTE_LOADL_imm1        +32
  $C635  D4                         BYTE_POPSTORE
  $C636  D6 1D C6                   JUMP_abs               $C61D
 >$C639  81 F1                      LOADL_near             $F1
  $C63B  D3                         BYTE_DEREF
  $C63C  D8 61 C6                   JUMPF_abs              $C661
  $C63F  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $C642  D8 4B C6                   JUMPF_abs              $C64B
  $C645  01                         LOADL_quick   ; inline operand = 1
  $C646  50                         LOADR_qimm   ; inline operand = 0
  $C647  C4                         SCMPGT
  $C648  D8 59 C6                   JUMPF_abs              $C659
 >$C64B  81 E6                      LOADL_near             $E6
  $C64D  D0                         INC
  $C64E  85 E6                      STORE_near             $E6
  $C650  D1                         DEC
  $C651  B3                         PUSHL
  $C652  81 F1                      LOADL_near             $F1
  $C654  D3                         BYTE_DEREF
  $C655  D4                         BYTE_POPSTORE
  $C656  01                         LOADL_quick   ; inline operand = 1
  $C657  D1                         DEC
  $C658  21                         STORE_quick   ; inline operand = 1
 >$C659  81 F1                      LOADL_near             $F1
  $C65B  D0                         INC
  $C65C  85 F1                      STORE_near             $F1
  $C65E  D6 39 C6                   JUMP_abs               $C639
 >$C661  00                         LOADL_quick   ; inline operand = 0
  $C662  D1                         DEC
  $C663  20                         STORE_quick   ; inline operand = 0
  $C664  D0                         INC
  $C665  50                         LOADR_qimm   ; inline operand = 0
  $C666  C4                         SCMPGT
  $C667  D8 F9 C4                   JUMPF_abs              $C4F9
  $C66A  A0 EE FF                   BYTE_LOADL_far         $FFEE
  $C66D  D8 F9 C4                   JUMPF_abs              $C4F9
  $C670  81 E6                      LOADL_near             $E6
  $C672  D0                         INC
  $C673  85 E6                      STORE_near             $E6
  $C675  D1                         DEC
  $C676  B3                         PUSHL
  $C677  89 20                      BYTE_LOADL_imm1        +32
  $C679  D4                         BYTE_POPSTORE
  $C67A  D6 61 C6                   JUMP_abs               $C661
 >$C67D  CF                         RETURN
 >$C67E  87 E6                      PUSH_near              $E6
  $C680  40                         LOADL_qimm   ; inline operand = 0
  $C681  D4                         BYTE_POPSTORE
  $C682  3E                         PUSH_quick   ; inline operand = 14
  $C683  DE 50 FF                   LEAL_far               $FF50
  $C686  B3                         PUSHL
  $C687  E9 63 D9 04                CALL_abs_imm1          $D963 (native_prologue_trap_d963) {native}, $04
  $C68B  CF                         RETURN

; ============================================================
; sub $C68C   (frame_off=-2, body @ $C691)
; ============================================================
  $C691  DE 0D 00                   LEAL_far               $000D
  $C694  2B                         STORE_quick   ; inline operand = 11
  $C695  60                         PUSH_qimm   ; inline operand = 0
  $C696  3B                         PUSH_quick   ; inline operand = 11
  $C697  3C                         PUSH_quick   ; inline operand = 12
  $C698  E9 DE C4 06                CALL_abs_imm1          $C4DE (format_string) {bytecode}, $06
  $C69C  CF                         RETURN

; ============================================================
; sub $C69D   (frame_off=-2, body @ $C6A2)
; ============================================================
  $C6A2  DE 0D 00                   LEAL_far               $000D
  $C6A5  2B                         STORE_quick   ; inline operand = 11
  $C6A6  61                         PUSH_qimm   ; inline operand = 1
  $C6A7  3B                         PUSH_quick   ; inline operand = 11
  $C6A8  3C                         PUSH_quick   ; inline operand = 12
  $C6A9  E9 DE C4 06                CALL_abs_imm1          $C4DE (format_string) {bytecode}, $06
  $C6AD  CF                         RETURN

; ============================================================
; sub $C6AE   (frame_off=-1, body @ $C6B3)
; ============================================================
  $C6B3  0D                         LOADL_quick   ; inline operand = 13
  $C6B4  5A                         LOADR_qimm   ; inline operand = 10
  $C6B5  C6                         UCMPLT
  $C6B6  D8 C4 C6                   JUMPF_abs              $C6C4
  $C6B9  0C                         LOADL_quick   ; inline operand = 12
  $C6BA  B3                         PUSHL
  $C6BB  B0                         DEREF
  $C6BC  D0                         INC
  $C6BD  B1                         POPSTORE
  $C6BE  D1                         DEC
  $C6BF  B3                         PUSHL
  $C6C0  0D                         LOADL_quick   ; inline operand = 13
  $C6C1  D4                         BYTE_POPSTORE
  $C6C2  41                         LOADL_qimm   ; inline operand = 1
  $C6C3  CF                         RETURN
 >$C6C4  0D                         LOADL_quick   ; inline operand = 13
  $C6C5  5A                         LOADR_qimm   ; inline operand = 10
  $C6C6  B8                         UDIV
  $C6C7  B3                         PUSHL
  $C6C8  3C                         PUSH_quick   ; inline operand = 12
  $C6C9  E9 AE C6 04                CALL_abs_imm1          $C6AE (itoa_append) {bytecode}, $04
  $C6CD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C6D0  0D                         LOADL_quick   ; inline operand = 13
  $C6D1  5A                         LOADR_qimm   ; inline operand = 10
  $C6D2  BA                         UMOD
  $C6D3  B3                         PUSHL
  $C6D4  3C                         PUSH_quick   ; inline operand = 12
  $C6D5  E9 AE C6 04                CALL_abs_imm1          $C6AE (itoa_append) {bytecode}, $04
  $C6D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C6DC  D0                         INC
  $C6DD  CF                         RETURN

; ============================================================
; sub $C6DE   (frame_off=-62, body @ $C6E3)
; ============================================================
  $C6E3  DE E0 FF                   LEAL_far               $FFE0
  $C6E6  22                         STORE_quick   ; inline operand = 2
  $C6E7  DE D6 FF                   LEAL_far               $FFD6
  $C6EA  21                         STORE_quick   ; inline operand = 1
  $C6EB  DE C2 FF                   LEAL_far               $FFC2
  $C6EE  85 D4                      STORE_near             $D4
  $C6F0  DE C7 FF                   LEAL_far               $FFC7
  $C6F3  85 D2                      STORE_near             $D2
  $C6F5  DE F6 FF                   LEAL_far               $FFF6
  $C6F8  26                         STORE_quick   ; inline operand = 6
  $C6F9  3D                         PUSH_quick   ; inline operand = 13
  $C6FA  DE F4 FF                   LEAL_far               $FFF4
  $C6FD  B3                         PUSHL
  $C6FE  E9 AE C6 04                CALL_abs_imm1          $C6AE (itoa_append) {bytecode}, $04
  $C702  A2 CD FF                   BYTE_STORE_far         $FFCD
  $C705  B3                         PUSHL
  $C706  A0 0B 00                   BYTE_LOADL_far         $000B
  $C709  B4                         POPR
  $C70A  BC                         SUB
  $C70B  A2 CC FF                   BYTE_STORE_far         $FFCC
  $C70E  D6 41 C7                   JUMP_abs               $C741
 >$C711  02                         LOADL_quick   ; inline operand = 2
  $C712  D0                         INC
  $C713  22                         STORE_quick   ; inline operand = 2
  $C714  D1                         DEC
  $C715  B3                         PUSHL
  $C716  89 68                      BYTE_LOADL_imm1        +104
  $C718  D4                         BYTE_POPSTORE
  $C719  01                         LOADL_quick   ; inline operand = 1
  $C71A  D0                         INC
  $C71B  21                         STORE_quick   ; inline operand = 1
  $C71C  D1                         DEC
  $C71D  B3                         PUSHL
  $C71E  89 68                      BYTE_LOADL_imm1        +104
  $C720  D4                         BYTE_POPSTORE
  $C721  81 D4                      LOADL_near             $D4
  $C723  D0                         INC
  $C724  85 D4                      STORE_near             $D4
  $C726  D1                         DEC
  $C727  B3                         PUSHL
  $C728  A5 94 7C                   BYTE_LOADL_abs         $7C94
  $C72B  56                         LOADR_qimm   ; inline operand = 6
  $C72C  BD                         LSHIFT
  $C72D  8B 2C                      BYTE_LOADR_imm1        +44
  $C72F  DB                         OR
  $C730  D4                         BYTE_POPSTORE
  $C731  81 D2                      LOADL_near             $D2
  $C733  D0                         INC
  $C734  85 D2                      STORE_near             $D2
  $C736  D1                         DEC
  $C737  B3                         PUSHL
  $C738  A5 94 7C                   BYTE_LOADL_abs         $7C94
  $C73B  56                         LOADR_qimm   ; inline operand = 6
  $C73C  BD                         LSHIFT
  $C73D  8B 2C                      BYTE_LOADR_imm1        +44
  $C73F  DB                         OR
  $C740  D4                         BYTE_POPSTORE
 >$C741  A0 CC FF                   BYTE_LOADL_far         $FFCC
  $C744  D1                         DEC
  $C745  A2 CC FF                   BYTE_STORE_far         $FFCC
  $C748  D0                         INC
  $C749  50                         LOADR_qimm   ; inline operand = 0
  $C74A  C8                         UCMPGT
  $C74B  D7 11 C7                   JUMPT_abs              $C711
  $C74E  DE F6 FF                   LEAL_far               $FFF6
  $C751  26                         STORE_quick   ; inline operand = 6
  $C752  A5 94 7C                   BYTE_LOADL_abs         $7C94
  $C755  56                         LOADR_qimm   ; inline operand = 6
  $C756  BD                         LSHIFT
  $C757  8B 2C                      BYTE_LOADR_imm1        +44
  $C759  DB                         OR
  $C75A  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $C75D  D6 8F C7                   JUMP_abs               $C78F
 >$C760  02                         LOADL_quick   ; inline operand = 2
  $C761  D0                         INC
  $C762  22                         STORE_quick   ; inline operand = 2
  $C763  D1                         DEC
  $C764  B3                         PUSHL
  $C765  06                         LOADL_quick   ; inline operand = 6
  $C766  D3                         BYTE_DEREF
  $C767  D2                         LSHIFT1
  $C768  8F 54                      BYTE_ADD_imm1          +84
  $C76A  D4                         BYTE_POPSTORE
  $C76B  01                         LOADL_quick   ; inline operand = 1
  $C76C  D0                         INC
  $C76D  21                         STORE_quick   ; inline operand = 1
  $C76E  D1                         DEC
  $C76F  B3                         PUSHL
  $C770  06                         LOADL_quick   ; inline operand = 6
  $C771  D3                         BYTE_DEREF
  $C772  D2                         LSHIFT1
  $C773  8F 55                      BYTE_ADD_imm1          +85
  $C775  D4                         BYTE_POPSTORE
  $C776  81 D4                      LOADL_near             $D4
  $C778  D0                         INC
  $C779  85 D4                      STORE_near             $D4
  $C77B  D1                         DEC
  $C77C  B3                         PUSHL
  $C77D  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $C780  D4                         BYTE_POPSTORE
  $C781  81 D2                      LOADL_near             $D2
  $C783  D0                         INC
  $C784  85 D2                      STORE_near             $D2
  $C786  D1                         DEC
  $C787  B3                         PUSHL
  $C788  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $C78B  D4                         BYTE_POPSTORE
  $C78C  06                         LOADL_quick   ; inline operand = 6
  $C78D  D0                         INC
  $C78E  26                         STORE_quick   ; inline operand = 6
 >$C78F  A0 CD FF                   BYTE_LOADL_far         $FFCD
  $C792  D1                         DEC
  $C793  A2 CD FF                   BYTE_STORE_far         $FFCD
  $C796  D0                         INC
  $C797  D7 60 C7                   JUMPT_abs              $C760
  $C79A  DE E0 FF                   LEAL_far               $FFE0
  $C79D  B3                         PUSHL
  $C79E  A0 0B 00                   BYTE_LOADL_far         $000B
  $C7A1  B4                         POPR
  $C7A2  BB                         ADD
  $C7A3  24                         STORE_quick   ; inline operand = 4
  $C7A4  DE D6 FF                   LEAL_far               $FFD6
  $C7A7  23                         STORE_quick   ; inline operand = 3
  $C7A8  DE C2 FF                   LEAL_far               $FFC2
  $C7AB  B3                         PUSHL
  $C7AC  A0 0B 00                   BYTE_LOADL_far         $000B
  $C7AF  B4                         POPR
  $C7B0  BB                         ADD
  $C7B1  85 D0                      STORE_near             $D0
  $C7B3  DE C7 FF                   LEAL_far               $FFC7
  $C7B6  85 CE                      STORE_near             $CE
  $C7B8  40                         LOADL_qimm   ; inline operand = 0
  $C7B9  D6 DA C7                   JUMP_abs               $C7DA
 >$C7BC  04                         LOADL_quick   ; inline operand = 4
  $C7BD  D0                         INC
  $C7BE  24                         STORE_quick   ; inline operand = 4
  $C7BF  D1                         DEC
  $C7C0  B3                         PUSHL
  $C7C1  03                         LOADL_quick   ; inline operand = 3
  $C7C2  D0                         INC
  $C7C3  23                         STORE_quick   ; inline operand = 3
  $C7C4  D1                         DEC
  $C7C5  D3                         BYTE_DEREF
  $C7C6  D4                         BYTE_POPSTORE
  $C7C7  81 D0                      LOADL_near             $D0
  $C7C9  D0                         INC
  $C7CA  85 D0                      STORE_near             $D0
  $C7CC  D1                         DEC
  $C7CD  B3                         PUSHL
  $C7CE  81 CE                      LOADL_near             $CE
  $C7D0  D0                         INC
  $C7D1  85 CE                      STORE_near             $CE
  $C7D3  D1                         DEC
  $C7D4  D3                         BYTE_DEREF
  $C7D5  D4                         BYTE_POPSTORE
  $C7D6  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $C7D9  D0                         INC
 >$C7DA  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $C7DD  A0 0B 00                   BYTE_LOADL_far         $000B
  $C7E0  B3                         PUSHL
  $C7E1  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $C7E4  B4                         POPR
  $C7E5  C6                         UCMPLT
  $C7E6  D7 BC C7                   JUMPT_abs              $C7BC
  $C7E9  8E FF 00                   PUSH_imm2              $00FF
  $C7EC  DE C2 FF                   LEAL_far               $FFC2
  $C7EF  B3                         PUSHL
  $C7F0  DE E0 FF                   LEAL_far               $FFE0
  $C7F3  B3                         PUSHL
  $C7F4  62                         PUSH_qimm   ; inline operand = 2
  $C7F5  A0 0B 00                   BYTE_LOADL_far         $000B
  $C7F8  B3                         PUSHL
  $C7F9  AA 8E 7C                   PUSH_abs               $7C8E
  $C7FC  AA 8C 7C                   PUSH_abs               $7C8C
  $C7FF  68                         PUSH_qimm   ; inline operand = 8
  $C800  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $C804  CF                         RETURN

; ============================================================
; sub $C805   (frame_off=+0, body @ $C80A)
; ============================================================
 >$C80A  60                         PUSH_qimm   ; inline operand = 0
  $C80B  6F                         PUSH_qimm   ; inline operand = 15
  $C80C  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C810  D7 0A C8                   JUMPT_abs              $C80A
  $C813  61                         PUSH_qimm   ; inline operand = 1
  $C814  6F                         PUSH_qimm   ; inline operand = 15
  $C815  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C819  D7 0A C8                   JUMPT_abs              $C80A
 >$C81C  60                         PUSH_qimm   ; inline operand = 0
  $C81D  6F                         PUSH_qimm   ; inline operand = 15
  $C81E  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C822  D7 2E C8                   JUMPT_abs              $C82E
  $C825  61                         PUSH_qimm   ; inline operand = 1
  $C826  6F                         PUSH_qimm   ; inline operand = 15
  $C827  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C82B  D8 1C C8                   JUMPF_abs              $C81C
 >$C82E  CF                         RETURN

; ============================================================
; sub $C82F   (frame_off=-2, body @ $C834)
; ============================================================
  $C834  0C                         LOADL_quick   ; inline operand = 12
  $C835  D8 43 C8                   JUMPF_abs              $C843
  $C838  0C                         LOADL_quick   ; inline operand = 12
  $C839  D1                         DEC
  $C83A  52                         LOADR_qimm   ; inline operand = 2
  $C83B  B9                         SMOD
  $C83C  B3                         PUSHL
  $C83D  6F                         PUSH_qimm   ; inline operand = 15
  $C83E  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C842  CF                         RETURN
 >$C843  60                         PUSH_qimm   ; inline operand = 0
  $C844  6F                         PUSH_qimm   ; inline operand = 15
  $C845  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $C849  2B                         STORE_quick   ; inline operand = 11
  $C84A  0B                         LOADL_quick   ; inline operand = 11
  $C84B  D8 52 C8                   JUMPF_abs              $C852
  $C84E  0B                         LOADL_quick   ; inline operand = 11
  $C84F  D6 58 C8                   JUMP_abs               $C858
 >$C852  61                         PUSH_qimm   ; inline operand = 1
  $C853  6F                         PUSH_qimm   ; inline operand = 15
  $C854  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
 >$C858  CF                         RETURN

; ============================================================
; sub $C859   (frame_off=+0, body @ $C85E)
; ============================================================
  $C85E  D6 66 C8                   JUMP_abs               $C866
 >$C861  6E                         PUSH_qimm   ; inline operand = 14
  $C862  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
 >$C866  0C                         LOADL_quick   ; inline operand = 12
  $C867  D1                         DEC
  $C868  2C                         STORE_quick   ; inline operand = 12
  $C869  D0                         INC
  $C86A  D7 61 C8                   JUMPT_abs              $C861
  $C86D  CF                         RETURN

; ============================================================
; sub $C86E   (frame_off=+0, body @ $C873)
; ============================================================
  $C873  A5 8A 7C                   BYTE_LOADL_abs         $7C8A
  $C876  D7 81 C8                   JUMPT_abs              $C881
  $C879  8E E0 00                   PUSH_imm2              $00E0
  $C87C  61                         PUSH_qimm   ; inline operand = 1
  $C87D  3C                         PUSH_quick   ; inline operand = 12
  $C87E  D6 89 C8                   JUMP_abs               $C889
 >$C881  8E E0 00                   PUSH_imm2              $00E0
  $C884  61                         PUSH_qimm   ; inline operand = 1
  $C885  0C                         LOADL_quick   ; inline operand = 12
  $C886  8F FC                      BYTE_ADD_imm1          -4
  $C888  B3                         PUSHL
 >$C889  A4 8C 7C                   LOADL_abs              $7C8C
  $C88C  53                         LOADR_qimm   ; inline operand = 3
  $C88D  BD                         LSHIFT
  $C88E  B3                         PUSHL
  $C88F  60                         PUSH_qimm   ; inline operand = 0
  $C890  69                         PUSH_qimm   ; inline operand = 9
  $C891  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $C895  CF                         RETURN

; ============================================================
; sub $C896   (frame_off=+0, body @ $C89B)
; ============================================================
  $C89B  A5 89 7C                   BYTE_LOADL_abs         $7C89
  $C89E  8C FF 00                   LOADR_imm2             $00FF
  $C8A1  C1                         CMPNE
  $C8A2  D8 B2 C8                   JUMPF_abs              $C8B2
  $C8A5  41                         LOADL_qimm   ; inline operand = 1
  $C8A6  A9 89 7C                   BYTE_STORE_abs         $7C89
  $C8A9  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
  $C8AC  8A FF 00                   LOADL_imm2             $00FF
  $C8AF  A9 89 7C                   BYTE_STORE_abs         $7C89
 >$C8B2  CF                         RETURN

; ============================================================
; sub $C8B3   (frame_off=-4, body @ $C8B8)
; ============================================================
  $C8B8  A4 5E 78                   LOADL_abs              $785E
  $C8BB  D8 E7 C8                   JUMPF_abs              $C8E7
  $C8BE  60                         PUSH_qimm   ; inline operand = 0
  $C8BF  AA 5E 78                   PUSH_abs               $785E
  $C8C2  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C8C6  2B                         STORE_quick   ; inline operand = 11
  $C8C7  61                         PUSH_qimm   ; inline operand = 1
  $C8C8  AA 5E 78                   PUSH_abs               $785E
  $C8CB  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C8CF  2A                         STORE_quick   ; inline operand = 10
  $C8D0  8E FF 00                   PUSH_imm2              $00FF
  $C8D3  8E 84 7C                   PUSH_imm2              $7C84
  $C8D6  8E 83 7C                   PUSH_imm2              $7C83
  $C8D9  61                         PUSH_qimm   ; inline operand = 1
  $C8DA  61                         PUSH_qimm   ; inline operand = 1
  $C8DB  3A                         PUSH_quick   ; inline operand = 10
  $C8DC  3B                         PUSH_quick   ; inline operand = 11
  $C8DD  8D 18                      BYTE_PUSH_imm1         +24
  $C8DF  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $C8E3  41                         LOADL_qimm   ; inline operand = 1
  $C8E4  A9 89 7C                   BYTE_STORE_abs         $7C89
 >$C8E7  A4 60 78                   LOADL_abs              $7860
  $C8EA  D8 16 C9                   JUMPF_abs              $C916
  $C8ED  60                         PUSH_qimm   ; inline operand = 0
  $C8EE  AA 60 78                   PUSH_abs               $7860
  $C8F1  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C8F5  2B                         STORE_quick   ; inline operand = 11
  $C8F6  61                         PUSH_qimm   ; inline operand = 1
  $C8F7  AA 60 78                   PUSH_abs               $7860
  $C8FA  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C8FE  2A                         STORE_quick   ; inline operand = 10
  $C8FF  8E FF 00                   PUSH_imm2              $00FF
  $C902  8E 86 7C                   PUSH_imm2              $7C86
  $C905  8E 85 7C                   PUSH_imm2              $7C85
  $C908  61                         PUSH_qimm   ; inline operand = 1
  $C909  61                         PUSH_qimm   ; inline operand = 1
  $C90A  3A                         PUSH_quick   ; inline operand = 10
  $C90B  3B                         PUSH_quick   ; inline operand = 11
  $C90C  8D 18                      BYTE_PUSH_imm1         +24
  $C90E  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $C912  41                         LOADL_qimm   ; inline operand = 1
  $C913  A9 89 7C                   BYTE_STORE_abs         $7C89
 >$C916  CF                         RETURN

; ============================================================
; sub $C917   (frame_off=-4, body @ $C91C)
; ============================================================
  $C91C  0C                         LOADL_quick   ; inline operand = 12
  $C91D  D8 57 C9                   JUMPF_abs              $C957
  $C920  60                         PUSH_qimm   ; inline operand = 0
  $C921  3C                         PUSH_quick   ; inline operand = 12
  $C922  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C926  2B                         STORE_quick   ; inline operand = 11
  $C927  61                         PUSH_qimm   ; inline operand = 1
  $C928  3C                         PUSH_quick   ; inline operand = 12
  $C929  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $C92D  2A                         STORE_quick   ; inline operand = 10
  $C92E  A5 89 7C                   BYTE_LOADL_abs         $7C89
  $C931  D8 4B C9                   JUMPF_abs              $C94B
  $C934  A0 0D 00                   BYTE_LOADL_far         $000D
  $C937  D2                         LSHIFT1
  $C938  8C 84 7C                   LOADR_imm2             $7C84
  $C93B  BB                         ADD
  $C93C  D3                         BYTE_DEREF
  $C93D  B3                         PUSHL
  $C93E  A0 0D 00                   BYTE_LOADL_far         $000D
  $C941  D2                         LSHIFT1
  $C942  8C 83 7C                   LOADR_imm2             $7C83
  $C945  BB                         ADD
  $C946  D3                         BYTE_DEREF
  $C947  B3                         PUSHL
  $C948  D6 4E C9                   JUMP_abs               $C94E
 >$C94B  68                         PUSH_qimm   ; inline operand = 8
  $C94C  8D 38                      BYTE_PUSH_imm1         +56
 >$C94E  61                         PUSH_qimm   ; inline operand = 1
  $C94F  61                         PUSH_qimm   ; inline operand = 1
  $C950  3A                         PUSH_quick   ; inline operand = 10
  $C951  3B                         PUSH_quick   ; inline operand = 11
  $C952  67                         PUSH_qimm   ; inline operand = 7
  $C953  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$C957  CF                         RETURN

; ============================================================
; sub $C958   (frame_off=+0, body @ $C95D)
; ============================================================
  $C95D  A5 89 7C                   BYTE_LOADL_abs         $7C89
  $C960  8C FF 00                   LOADR_imm2             $00FF
  $C963  C1                         CMPNE
  $C964  D8 80 C9                   JUMPF_abs              $C980
  $C967  60                         PUSH_qimm   ; inline operand = 0
  $C968  AA 5E 78                   PUSH_abs               $785E
  $C96B  E9 17 C9 04                CALL_abs_imm1          $C917 (draw_record_cursor_sprite) {bytecode}, $04
  $C96F  61                         PUSH_qimm   ; inline operand = 1
  $C970  AA 60 78                   PUSH_abs               $7860
  $C973  E9 17 C9 04                CALL_abs_imm1          $C917 (draw_record_cursor_sprite) {bytecode}, $04
  $C977  41                         LOADL_qimm   ; inline operand = 1
  $C978  CD                         SWAP
  $C979  A5 89 7C                   BYTE_LOADL_abs         $7C89
  $C97C  DC                         XOR
  $C97D  A9 89 7C                   BYTE_STORE_abs         $7C89
 >$C980  CF                         RETURN

; ============================================================
; sub $C981   (frame_off=-2, body @ $C986)
; ============================================================
  $C986  D6 9C C9                   JUMP_abs               $C99C
 >$C989  60                         PUSH_qimm   ; inline operand = 0
  $C98A  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $C98E  2B                         STORE_quick   ; inline operand = 11
  $C98F  D8 94 C9                   JUMPF_abs              $C994
  $C992  0B                         LOADL_quick   ; inline operand = 11
  $C993  CF                         RETURN
 >$C994  6E                         PUSH_qimm   ; inline operand = 14
  $C995  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $C999  0C                         LOADL_quick   ; inline operand = 12
  $C99A  D1                         DEC
  $C99B  2C                         STORE_quick   ; inline operand = 12
 >$C99C  0C                         LOADL_quick   ; inline operand = 12
  $C99D  50                         LOADR_qimm   ; inline operand = 0
  $C99E  C8                         UCMPGT
  $C99F  D7 89 C9                   JUMPT_abs              $C989
  $C9A2  40                         LOADL_qimm   ; inline operand = 0
  $C9A3  CF                         RETURN

; ============================================================
; sub $C9A4   (frame_off=-2, body @ $C9A9)
; ============================================================
 >$C9A9  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
  $C9AC  A4 8E 7C                   LOADL_abs              $7C8E
  $C9AF  53                         LOADR_qimm   ; inline operand = 3
  $C9B0  BD                         LSHIFT
  $C9B1  D1                         DEC
  $C9B2  B3                         PUSHL
  $C9B3  E9 6E C8 02                CALL_abs_imm1          $C86E (draw_text_cursor) {bytecode}, $02
  $C9B7  8D 14                      BYTE_PUSH_imm1         +20
  $C9B9  E9 81 C9 02                CALL_abs_imm1          $C981 (wait_frames_or_input) {bytecode}, $02
  $C9BD  2B                         STORE_quick   ; inline operand = 11
  $C9BE  8E F8 00                   PUSH_imm2              $00F8
  $C9C1  E9 6E C8 02                CALL_abs_imm1          $C86E (draw_text_cursor) {bytecode}, $02
  $C9C5  0B                         LOADL_quick   ; inline operand = 11
  $C9C6  D7 D3 C9                   JUMPT_abs              $C9D3
  $C9C9  8D 14                      BYTE_PUSH_imm1         +20
  $C9CB  E9 81 C9 02                CALL_abs_imm1          $C981 (wait_frames_or_input) {bytecode}, $02
  $C9CF  2B                         STORE_quick   ; inline operand = 11
  $C9D0  D8 A9 C9                   JUMPF_abs              $C9A9
 >$C9D3  0B                         LOADL_quick   ; inline operand = 11
  $C9D4  CF                         RETURN

; ============================================================
; sub $C9D8   (frame_off=-37, body @ $C9DD)
; ============================================================
  $C9DD  3D                         PUSH_quick   ; inline operand = 13
  $C9DE  3C                         PUSH_quick   ; inline operand = 12
  $C9DF  8E CE DD                   PUSH_imm2              $DDCE
  $C9E2  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $C9E6  0D                         LOADL_quick   ; inline operand = 13
  $C9E7  2A                         STORE_quick   ; inline operand = 10
  $C9E8  41                         LOADL_qimm   ; inline operand = 1
  $C9E9  D6 EE C9                   JUMP_abs               $C9EE
 >$C9EC  09                         LOADL_quick   ; inline operand = 9
  $C9ED  D0                         INC
 >$C9EE  29                         STORE_quick   ; inline operand = 9
  $C9EF  4A                         LOADL_qimm   ; inline operand = 10
  $C9F0  CD                         SWAP
  $C9F1  0A                         LOADL_quick   ; inline operand = 10
  $C9F2  B6                         SDIV
  $C9F3  2A                         STORE_quick   ; inline operand = 10
  $C9F4  D7 EC C9                   JUMPT_abs              $C9EC
  $C9F7  40                         LOADL_qimm   ; inline operand = 0
  $C9F8  2A                         STORE_quick   ; inline operand = 10
  $C9F9  0D                         LOADL_quick   ; inline operand = 13
  $C9FA  24                         STORE_quick   ; inline operand = 4
  $C9FB  D6 17 CA                   JUMP_abs               $CA17
 >$C9FE  DE E3 FF                   LEAL_far               $FFE3
  $CA01  B3                         PUSHL
  $CA02  09                         LOADL_quick   ; inline operand = 9
  $CA03  1A                         LOADR_quick   ; inline operand = 10
  $CA04  BC                         SUB
  $CA05  B4                         POPR
  $CA06  BB                         ADD
  $CA07  B3                         PUSHL
  $CA08  04                         LOADL_quick   ; inline operand = 4
  $CA09  5A                         LOADR_qimm   ; inline operand = 10
  $CA0A  B9                         SMOD
  $CA0B  8F 30                      BYTE_ADD_imm1          +48
  $CA0D  D4                         BYTE_POPSTORE
  $CA0E  4A                         LOADL_qimm   ; inline operand = 10
  $CA0F  CD                         SWAP
  $CA10  04                         LOADL_quick   ; inline operand = 4
  $CA11  B6                         SDIV
  $CA12  24                         STORE_quick   ; inline operand = 4
  $CA13  0A                         LOADL_quick   ; inline operand = 10
  $CA14  D0                         INC
  $CA15  2A                         STORE_quick   ; inline operand = 10
  $CA16  D1                         DEC
 >$CA17  0A                         LOADL_quick   ; inline operand = 10
  $CA18  19                         LOADR_quick   ; inline operand = 9
  $CA19  C2                         SCMPLT
  $CA1A  D7 FE C9                   JUMPT_abs              $C9FE
  $CA1D  40                         LOADL_qimm   ; inline operand = 0
  $CA1E  2A                         STORE_quick   ; inline operand = 10
 >$CA1F  DE EA FF                   LEAL_far               $FFEA
  $CA22  B3                         PUSHL
  $CA23  0A                         LOADL_quick   ; inline operand = 10
  $CA24  B4                         POPR
  $CA25  BB                         ADD
  $CA26  B3                         PUSHL
  $CA27  89 30                      BYTE_LOADL_imm1        +48
  $CA29  D4                         BYTE_POPSTORE
  $CA2A  0A                         LOADL_quick   ; inline operand = 10
  $CA2B  D0                         INC
  $CA2C  2A                         STORE_quick   ; inline operand = 10
  $CA2D  0A                         LOADL_quick   ; inline operand = 10
  $CA2E  56                         LOADR_qimm   ; inline operand = 6
  $CA2F  C2                         SCMPLT
  $CA30  D7 1F CA                   JUMPT_abs              $CA1F
  $CA33  DE EA FF                   LEAL_far               $FFEA
  $CA36  B3                         PUSHL
  $CA37  09                         LOADL_quick   ; inline operand = 9
  $CA38  B4                         POPR
  $CA39  BB                         ADD
  $CA3A  B3                         PUSHL
  $CA3B  40                         LOADL_qimm   ; inline operand = 0
  $CA3C  D4                         BYTE_POPSTORE
  $CA3D  A4 8C 7C                   LOADL_abs              $7C8C
  $CA40  53                         LOADR_qimm   ; inline operand = 3
  $CA41  BD                         LSHIFT
  $CA42  28                         STORE_quick   ; inline operand = 8
  $CA43  A4 8E 7C                   LOADL_abs              $7C8E
  $CA46  53                         LOADR_qimm   ; inline operand = 3
  $CA47  BD                         LSHIFT
  $CA48  D1                         DEC
  $CA49  27                         STORE_quick   ; inline operand = 7
  $CA4A  40                         LOADL_qimm   ; inline operand = 0
  $CA4B  85 DC                      STORE_near             $DC
  $CA4D  85 DE                      STORE_near             $DE
  $CA4F  25                         STORE_quick   ; inline operand = 5
  $CA50  2B                         STORE_quick   ; inline operand = 11
  $CA51  85 E0                      STORE_near             $E0
  $CA53  26                         STORE_quick   ; inline operand = 6
  $CA54  A4 8C 7C                   LOADL_abs              $7C8C
  $CA57  85 E2                      STORE_near             $E2
 >$CA59  41                         LOADL_qimm   ; inline operand = 1
  $CA5A  A2 DB FF                   BYTE_STORE_far         $FFDB
  $CA5D  D6 C4 CB                   JUMP_abs               $CBC4
 >$CA60  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
  $CA63  81 E2                      LOADL_near             $E2
  $CA65  A8 8C 7C                   STORE_abs              $7C8C
  $CA68  DE EA FF                   LEAL_far               $FFEA
  $CA6B  B3                         PUSHL
  $CA6C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $CA70  8E E3 00                   PUSH_imm2              $00E3
  $CA73  61                         PUSH_qimm   ; inline operand = 1
  $CA74  07                         LOADL_quick   ; inline operand = 7
  $CA75  78                         ADD_qimm   ; inline operand = 8
  $CA76  B3                         PUSHL
  $CA77  06                         LOADL_quick   ; inline operand = 6
  $CA78  53                         LOADR_qimm   ; inline operand = 3
  $CA79  BD                         LSHIFT
  $CA7A  18                         LOADR_quick   ; inline operand = 8
  $CA7B  BB                         ADD
  $CA7C  B3                         PUSHL
  $CA7D  60                         PUSH_qimm   ; inline operand = 0
  $CA7E  69                         PUSH_qimm   ; inline operand = 9
  $CA7F  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $CA83  63                         PUSH_qimm   ; inline operand = 3
  $CA84  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $CA88  81 DE                      LOADL_near             $DE
  $CA8A  51                         LOADR_qimm   ; inline operand = 1
  $CA8B  C0                         CMPEQ
  $CA8C  D8 AF CA                   JUMPF_abs              $CAAF
  $CA8F  81 DC                      LOADL_near             $DC
  $CA91  D7 AF CA                   JUMPT_abs              $CAAF
  $CA94  4A                         LOADL_qimm   ; inline operand = 10
  $CA95  2A                         STORE_quick   ; inline operand = 10
 >$CA96  60                         PUSH_qimm   ; inline operand = 0
  $CA97  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CA9B  83 E0                      LOADR_near             $E0
  $CA9D  C1                         CMPNE
  $CA9E  D7 AF CA                   JUMPT_abs              $CAAF
  $CAA1  6E                         PUSH_qimm   ; inline operand = 14
  $CAA2  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $CAA6  0A                         LOADL_quick   ; inline operand = 10
  $CAA7  D1                         DEC
  $CAA8  2A                         STORE_quick   ; inline operand = 10
  $CAA9  0A                         LOADL_quick   ; inline operand = 10
  $CAAA  50                         LOADR_qimm   ; inline operand = 0
  $CAAB  C4                         SCMPGT
  $CAAC  D7 96 CA                   JUMPT_abs              $CA96
 >$CAAF  81 DE                      LOADL_near             $DE
  $CAB1  51                         LOADR_qimm   ; inline operand = 1
  $CAB2  C0                         CMPEQ
  $CAB3  D8 B9 CA                   JUMPF_abs              $CAB9
  $CAB6  41                         LOADL_qimm   ; inline operand = 1
  $CAB7  85 DC                      STORE_near             $DC
 >$CAB9  60                         PUSH_qimm   ; inline operand = 0
  $CABA  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CABE  85 E0                      STORE_near             $E0
  $CAC0  D9 06 00 01 00 DD CA 02 00 1F CB 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$CADD 2=>$CB1F 16=>$CB27 32=>$CB51 64=>$CB77 128=>$CBB1 default=>$CBBF
 >$CADD  DE EA FF                   LEAL_far               $FFEA
  $CAE0  B3                         PUSHL
  $CAE1  E9 84 CC 02                CALL_abs_imm1          $CC84 (atoi) {bytecode}, $02
  $CAE5  2B                         STORE_quick   ; inline operand = 11
  $CAE6  41                         LOADL_qimm   ; inline operand = 1
  $CAE7  25                         STORE_quick   ; inline operand = 5
  $CAE8  0B                         LOADL_quick   ; inline operand = 11
  $CAE9  1D                         LOADR_quick   ; inline operand = 13
  $CAEA  C8                         UCMPGT
  $CAEB  D7 F4 CA                   JUMPT_abs              $CAF4
  $CAEE  0B                         LOADL_quick   ; inline operand = 11
  $CAEF  1C                         LOADR_quick   ; inline operand = 12
  $CAF0  C6                         UCMPLT
  $CAF1  D8 C4 CB                   JUMPF_abs              $CBC4
 >$CAF4  40                         LOADL_qimm   ; inline operand = 0
  $CAF5  25                         STORE_quick   ; inline operand = 5
  $CAF6  2B                         STORE_quick   ; inline operand = 11
  $CAF7  40                         LOADL_qimm   ; inline operand = 0
  $CAF8  2A                         STORE_quick   ; inline operand = 10
 >$CAF9  DE EA FF                   LEAL_far               $FFEA
  $CAFC  B3                         PUSHL
  $CAFD  0A                         LOADL_quick   ; inline operand = 10
  $CAFE  B4                         POPR
  $CAFF  BB                         ADD
  $CB00  B3                         PUSHL
  $CB01  89 30                      BYTE_LOADL_imm1        +48
  $CB03  D4                         BYTE_POPSTORE
  $CB04  0A                         LOADL_quick   ; inline operand = 10
  $CB05  D0                         INC
  $CB06  2A                         STORE_quick   ; inline operand = 10
  $CB07  0A                         LOADL_quick   ; inline operand = 10
  $CB08  56                         LOADR_qimm   ; inline operand = 6
  $CB09  C2                         SCMPLT
  $CB0A  D7 F9 CA                   JUMPT_abs              $CAF9
  $CB0D  DE EA FF                   LEAL_far               $FFEA
  $CB10  B3                         PUSHL
  $CB11  09                         LOADL_quick   ; inline operand = 9
  $CB12  B4                         POPR
  $CB13  BB                         ADD
  $CB14  B3                         PUSHL
  $CB15  40                         LOADL_qimm   ; inline operand = 0
  $CB16  D4                         BYTE_POPSTORE
  $CB17  6A                         PUSH_qimm   ; inline operand = 10
  $CB18  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $CB1C  D6 C4 CB                   JUMP_abs               $CBC4
 >$CB1F  41                         LOADL_qimm   ; inline operand = 1
  $CB20  25                         STORE_quick   ; inline operand = 5
  $CB21  89 FF                      BYTE_LOADL_imm1        -1
  $CB23  2B                         STORE_quick   ; inline operand = 11
  $CB24  D6 59 CA                   JUMP_abs               $CA59
 >$CB27  DE EA FF                   LEAL_far               $FFEA
  $CB2A  B3                         PUSHL
  $CB2B  06                         LOADL_quick   ; inline operand = 6
  $CB2C  B4                         POPR
  $CB2D  BB                         ADD
  $CB2E  B3                         PUSHL
  $CB2F  D3                         BYTE_DEREF
  $CB30  D0                         INC
  $CB31  D4                         BYTE_POPSTORE
  $CB32  DE EA FF                   LEAL_far               $FFEA
  $CB35  B3                         PUSHL
  $CB36  06                         LOADL_quick   ; inline operand = 6
  $CB37  B4                         POPR
  $CB38  BB                         ADD
  $CB39  D3                         BYTE_DEREF
  $CB3A  8B 39                      BYTE_LOADR_imm1        +57
  $CB3C  C4                         SCMPGT
  $CB3D  D8 4B CB                   JUMPF_abs              $CB4B
  $CB40  DE EA FF                   LEAL_far               $FFEA
  $CB43  B3                         PUSHL
  $CB44  06                         LOADL_quick   ; inline operand = 6
  $CB45  B4                         POPR
  $CB46  BB                         ADD
  $CB47  B3                         PUSHL
  $CB48  89 30                      BYTE_LOADL_imm1        +48
 >$CB4A  D4                         BYTE_POPSTORE
 >$CB4B  41                         LOADL_qimm   ; inline operand = 1
  $CB4C  85 DE                      STORE_near             $DE
  $CB4E  D6 59 CA                   JUMP_abs               $CA59
 >$CB51  DE EA FF                   LEAL_far               $FFEA
  $CB54  B3                         PUSHL
  $CB55  06                         LOADL_quick   ; inline operand = 6
  $CB56  B4                         POPR
  $CB57  BB                         ADD
  $CB58  B3                         PUSHL
  $CB59  D3                         BYTE_DEREF
  $CB5A  D1                         DEC
  $CB5B  D4                         BYTE_POPSTORE
  $CB5C  DE EA FF                   LEAL_far               $FFEA
  $CB5F  B3                         PUSHL
  $CB60  06                         LOADL_quick   ; inline operand = 6
  $CB61  B4                         POPR
  $CB62  BB                         ADD
  $CB63  D3                         BYTE_DEREF
  $CB64  8B 30                      BYTE_LOADR_imm1        +48
  $CB66  C2                         SCMPLT
  $CB67  D8 4B CB                   JUMPF_abs              $CB4B
  $CB6A  DE EA FF                   LEAL_far               $FFEA
  $CB6D  B3                         PUSHL
  $CB6E  06                         LOADL_quick   ; inline operand = 6
  $CB6F  B4                         POPR
  $CB70  BB                         ADD
  $CB71  B3                         PUSHL
  $CB72  89 39                      BYTE_LOADL_imm1        +57
  $CB74  D6 4A CB                   JUMP_abs               $CB4A
 >$CB77  06                         LOADL_quick   ; inline operand = 6
  $CB78  50                         LOADR_qimm   ; inline operand = 0
  $CB79  C4                         SCMPGT
  $CB7A  D8 83 CB                   JUMPF_abs              $CB83
  $CB7D  06                         LOADL_quick   ; inline operand = 6
  $CB7E  D1                         DEC
 >$CB7F  26                         STORE_quick   ; inline operand = 6
  $CB80  D6 AD CB                   JUMP_abs               $CBAD
 >$CB83  A0 DB FF                   BYTE_LOADL_far         $FFDB
  $CB86  D8 99 CB                   JUMPF_abs              $CB99
  $CB89  39                         PUSH_quick   ; inline operand = 9
  $CB8A  DE EA FF                   LEAL_far               $FFEA
  $CB8D  B3                         PUSHL
  $CB8E  DE E4 FF                   LEAL_far               $FFE4
  $CB91  B3                         PUSHL
  $CB92  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $CB96  D6 A4 CB                   JUMP_abs               $CBA4
 >$CB99  8D 30                      BYTE_PUSH_imm1         +48
  $CB9B  39                         PUSH_quick   ; inline operand = 9
  $CB9C  DE EA FF                   LEAL_far               $FFEA
  $CB9F  B3                         PUSHL
  $CBA0  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
 >$CBA4  41                         LOADL_qimm   ; inline operand = 1
  $CBA5  CD                         SWAP
  $CBA6  A0 DB FF                   BYTE_LOADL_far         $FFDB
  $CBA9  DC                         XOR
  $CBAA  A2 DB FF                   BYTE_STORE_far         $FFDB
 >$CBAD  41                         LOADL_qimm   ; inline operand = 1
  $CBAE  D6 C2 CB                   JUMP_abs               $CBC2
 >$CBB1  09                         LOADL_quick   ; inline operand = 9
  $CBB2  D1                         DEC
  $CBB3  B3                         PUSHL
  $CBB4  06                         LOADL_quick   ; inline operand = 6
  $CBB5  B4                         POPR
  $CBB6  C2                         SCMPLT
  $CBB7  D8 AD CB                   JUMPF_abs              $CBAD
  $CBBA  06                         LOADL_quick   ; inline operand = 6
  $CBBB  D0                         INC
  $CBBC  D6 7F CB                   JUMP_abs               $CB7F
 >$CBBF  40                         LOADL_qimm   ; inline operand = 0
  $CBC0  85 DC                      STORE_near             $DC
 >$CBC2  85 DE                      STORE_near             $DE
 >$CBC4  05                         LOADL_quick   ; inline operand = 5
  $CBC5  D8 60 CA                   JUMPF_abs              $CA60
 >$CBC8  60                         PUSH_qimm   ; inline operand = 0
  $CBC9  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CBCD  D7 C8 CB                   JUMPT_abs              $CBC8
  $CBD0  60                         PUSH_qimm   ; inline operand = 0
  $CBD1  60                         PUSH_qimm   ; inline operand = 0
  $CBD2  8E F8 00                   PUSH_imm2              $00F8
  $CBD5  8E F8 00                   PUSH_imm2              $00F8
  $CBD8  60                         PUSH_qimm   ; inline operand = 0
  $CBD9  69                         PUSH_qimm   ; inline operand = 9
  $CBDA  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $CBDE  0B                         LOADL_quick   ; inline operand = 11
  $CBDF  CF                         RETURN

; ============================================================
; sub $CBE0   (frame_off=+0, body @ $CBE5)
; ============================================================
  $CBE5  3C                         PUSH_quick   ; inline operand = 12
  $CBE6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $CBEA  3E                         PUSH_quick   ; inline operand = 14
  $CBEB  3D                         PUSH_quick   ; inline operand = 13
  $CBEC  E9 D8 C9 04                CALL_abs_imm1          $C9D8 (prompt_number_input) {bytecode}, $04
  $CBF0  CF                         RETURN

; ============================================================
; sub $CBF1   (frame_off=+0, body @ $CBF6)
; ============================================================
  $CBF6  A0 0B 00                   BYTE_LOADL_far         $000B
  $CBF9  D7 03 CC                   JUMPT_abs              $CC03
  $CBFC  A4 8E 7C                   LOADL_abs              $7C8E
  $CBFF  D0                         INC
  $CC00  A8 8E 7C                   STORE_abs              $7C8E
 >$CC03  8E D7 DD                   PUSH_imm2              $DDD7
  $CC06  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$CC0A  60                         PUSH_qimm   ; inline operand = 0
  $CC0B  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CC0F  D7 0A CC                   JUMPT_abs              $CC0A
 >$CC12  AC A4 C9                   CALL_abs               $C9A4 (blink_wait_input) {bytecode}
  $CC15  D9 02 00 40 00 22 CC 80 00 40 CC 12 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 64=>$CC22 128=>$CC40 default=>$CC12
 >$CC22  8E DE DD                   PUSH_imm2              $DDDE
  $CC25  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$CC29  60                         PUSH_qimm   ; inline operand = 0
  $CC2A  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CC2E  D7 29 CC                   JUMPT_abs              $CC29
  $CC31  A0 0B 00                   BYTE_LOADL_far         $000B
  $CC34  D7 3E CC                   JUMPT_abs              $CC3E
  $CC37  A4 8E 7C                   LOADL_abs              $7C8E
  $CC3A  D1                         DEC
  $CC3B  A8 8E 7C                   STORE_abs              $7C8E
 >$CC3E  41                         LOADL_qimm   ; inline operand = 1
  $CC3F  CF                         RETURN
 >$CC40  8E E0 DD                   PUSH_imm2              $DDE0
  $CC43  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$CC47  60                         PUSH_qimm   ; inline operand = 0
  $CC48  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CC4C  D7 47 CC                   JUMPT_abs              $CC47
  $CC4F  A0 0B 00                   BYTE_LOADL_far         $000B
  $CC52  D7 5C CC                   JUMPT_abs              $CC5C
  $CC55  A4 8E 7C                   LOADL_abs              $7C8E
  $CC58  D1                         DEC
  $CC59  A8 8E 7C                   STORE_abs              $7C8E
 >$CC5C  40                         LOADL_qimm   ; inline operand = 0
  $CC5D  CF                         RETURN

; ============================================================
; sub $CC5E   (frame_off=+0, body @ $CC63)
; ============================================================
  $CC63  61                         PUSH_qimm   ; inline operand = 1
  $CC64  E9 F1 CB 02                CALL_abs_imm1          $CBF1 (prompt_confirm_updown) {bytecode}, $02
  $CC68  CF                         RETURN

; ============================================================
; sub $CC69   (frame_off=+0, body @ $CC6E)
; ============================================================
  $CC6E  60                         PUSH_qimm   ; inline operand = 0
  $CC6F  E9 F1 CB 02                CALL_abs_imm1          $CBF1 (prompt_confirm_updown) {bytecode}, $02
  $CC73  CF                         RETURN

; ============================================================
; sub $CC74   (frame_off=+0, body @ $CC79)
; ============================================================
  $CC79  8E E2 DD                   PUSH_imm2              $DDE2
  $CC7C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $CC80  AC 5E CC                   CALL_abs               $CC5E (prompt_confirm) {bytecode}
  $CC83  CF                         RETURN

; ============================================================
; sub $CC84   (frame_off=-6, body @ $CC89)
; ============================================================
  $CC89  0C                         LOADL_quick   ; inline operand = 12
  $CC8A  2B                         STORE_quick   ; inline operand = 11
  $CC8B  41                         LOADL_qimm   ; inline operand = 1
  $CC8C  29                         STORE_quick   ; inline operand = 9
  $CC8D  D6 93 CC                   JUMP_abs               $CC93
 >$CC90  0B                         LOADL_quick   ; inline operand = 11
  $CC91  D0                         INC
  $CC92  2B                         STORE_quick   ; inline operand = 11
 >$CC93  0B                         LOADL_quick   ; inline operand = 11
  $CC94  D3                         BYTE_DEREF
  $CC95  8B 20                      BYTE_LOADR_imm1        +32
  $CC97  C0                         CMPEQ
  $CC98  D7 90 CC                   JUMPT_abs              $CC90
  $CC9B  0B                         LOADL_quick   ; inline operand = 11
  $CC9C  D3                         BYTE_DEREF
  $CC9D  59                         LOADR_qimm   ; inline operand = 9
  $CC9E  C0                         CMPEQ
  $CC9F  D7 90 CC                   JUMPT_abs              $CC90
  $CCA2  0B                         LOADL_quick   ; inline operand = 11
  $CCA3  D3                         BYTE_DEREF
  $CCA4  D9 02 00 2D 00 B1 CC 2B 00 B4 CC B7 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 45=>$CCB1 43=>$CCB4 default=>$CCB7
 >$CCB1  89 FF                      BYTE_LOADL_imm1        -1
  $CCB3  29                         STORE_quick   ; inline operand = 9
 >$CCB4  0B                         LOADL_quick   ; inline operand = 11
  $CCB5  D0                         INC
  $CCB6  2B                         STORE_quick   ; inline operand = 11
 >$CCB7  40                         LOADL_qimm   ; inline operand = 0
 >$CCB8  2A                         STORE_quick   ; inline operand = 10
  $CCB9  0B                         LOADL_quick   ; inline operand = 11
  $CCBA  D3                         BYTE_DEREF
  $CCBB  B3                         PUSHL
  $CCBC  89 30                      BYTE_LOADL_imm1        +48
  $CCBE  B4                         POPR
  $CCBF  C3                         SCMPLE
  $CCC0  D8 D7 CC                   JUMPF_abs              $CCD7
  $CCC3  0B                         LOADL_quick   ; inline operand = 11
  $CCC4  D3                         BYTE_DEREF
  $CCC5  8B 39                      BYTE_LOADR_imm1        +57
  $CCC7  C3                         SCMPLE
  $CCC8  D8 D7 CC                   JUMPF_abs              $CCD7
  $CCCB  0A                         LOADL_quick   ; inline operand = 10
  $CCCC  8C CC 0C                   LOADR_imm2             $0CCC
  $CCCF  C5                         SCMPGE
  $CCD0  D8 DB CC                   JUMPF_abs              $CCDB
  $CCD3  8A F8 7F                   LOADL_imm2             $7FF8
  $CCD6  2A                         STORE_quick   ; inline operand = 10
 >$CCD7  0A                         LOADL_quick   ; inline operand = 10
  $CCD8  19                         LOADR_quick   ; inline operand = 9
  $CCD9  B5                         MULT
  $CCDA  CF                         RETURN
 >$CCDB  0A                         LOADL_quick   ; inline operand = 10
  $CCDC  5A                         LOADR_qimm   ; inline operand = 10
  $CCDD  B5                         MULT
  $CCDE  B3                         PUSHL
  $CCDF  0B                         LOADL_quick   ; inline operand = 11
  $CCE0  D0                         INC
  $CCE1  2B                         STORE_quick   ; inline operand = 11
  $CCE2  D1                         DEC
  $CCE3  D3                         BYTE_DEREF
  $CCE4  B4                         POPR
  $CCE5  BB                         ADD
  $CCE6  8F D0                      BYTE_ADD_imm1          -48
  $CCE8  D6 B8 CC                   JUMP_abs               $CCB8

; ============================================================
; sub $CCEB   (frame_off=+0, body @ $CCF0)
; ============================================================
 >$CCF0  0D                         LOADL_quick   ; inline operand = 13
  $CCF1  D1                         DEC
  $CCF2  2D                         STORE_quick   ; inline operand = 13
  $CCF3  D0                         INC
  $CCF4  D8 06 CD                   JUMPF_abs              $CD06
  $CCF7  60                         PUSH_qimm   ; inline operand = 0
  $CCF8  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CCFC  1C                         LOADR_quick   ; inline operand = 12
  $CCFD  C1                         CMPNE
  $CCFE  D8 07 CD                   JUMPF_abs              $CD07
  $CD01  6C                         PUSH_qimm   ; inline operand = 12
  $CD02  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
 >$CD06  CF                         RETURN
 >$CD07  6E                         PUSH_qimm   ; inline operand = 14
  $CD08  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $CD0C  D6 F0 CC                   JUMP_abs               $CCF0

; ============================================================
; sub $CD0F   (frame_off=-20, body @ $CD14)
; ============================================================
  $CD14  46                         LOADL_qimm   ; inline operand = 6
  $CD15  23                         STORE_quick   ; inline operand = 3
  $CD16  0E                         LOADL_quick   ; inline operand = 14
  $CD17  2B                         STORE_quick   ; inline operand = 11
  $CD18  0F                         LOADL_quick   ; inline operand = 15
  $CD19  2A                         STORE_quick   ; inline operand = 10
  $CD1A  41                         LOADL_qimm   ; inline operand = 1
  $CD1B  29                         STORE_quick   ; inline operand = 9
  $CD1C  40                         LOADL_qimm   ; inline operand = 0
  $CD1D  24                         STORE_quick   ; inline operand = 4
  $CD1E  27                         STORE_quick   ; inline operand = 7
  $CD1F  0D                         LOADL_quick   ; inline operand = 13
  $CD20  83 17                      LOADR_near             $17
  $CD22  B8                         UDIV
  $CD23  26                         STORE_quick   ; inline operand = 6
  $CD24  0D                         LOADL_quick   ; inline operand = 13
  $CD25  83 17                      LOADR_near             $17
  $CD27  BA                         UMOD
  $CD28  25                         STORE_quick   ; inline operand = 5
  $CD29  3C                         PUSH_quick   ; inline operand = 12
  $CD2A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$CD2E  04                         LOADL_quick   ; inline operand = 4
  $CD2F  D7 39 CD                   JUMPT_abs              $CD39
  $CD32  03                         LOADL_quick   ; inline operand = 3
  $CD33  D1                         DEC
  $CD34  23                         STORE_quick   ; inline operand = 3
  $CD35  D0                         INC
  $CD36  D7 3E CD                   JUMPT_abs              $CD3E
 >$CD39  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
  $CD3C  46                         LOADL_qimm   ; inline operand = 6
  $CD3D  23                         STORE_quick   ; inline operand = 3
 >$CD3E  8E E1 00                   PUSH_imm2              $00E1
  $CD41  61                         PUSH_qimm   ; inline operand = 1
  $CD42  A5 8A 7C                   BYTE_LOADL_abs         $7C8A
  $CD45  D8 4C CD                   JUMPF_abs              $CD4C
  $CD48  44                         LOADL_qimm   ; inline operand = 4
  $CD49  D6 4D CD                   JUMP_abs               $CD4D
 >$CD4C  40                         LOADL_qimm   ; inline operand = 0
 >$CD4D  B3                         PUSHL
  $CD4E  0A                         LOADL_quick   ; inline operand = 10
  $CD4F  53                         LOADR_qimm   ; inline operand = 3
  $CD50  BD                         LSHIFT
  $CD51  D1                         DEC
  $CD52  B4                         POPR
  $CD53  BC                         SUB
  $CD54  B3                         PUSHL
  $CD55  0B                         LOADL_quick   ; inline operand = 11
  $CD56  53                         LOADR_qimm   ; inline operand = 3
  $CD57  BD                         LSHIFT
  $CD58  B3                         PUSHL
  $CD59  60                         PUSH_qimm   ; inline operand = 0
  $CD5A  69                         PUSH_qimm   ; inline operand = 9
  $CD5B  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $CD5F  81 13                      LOADL_near             $13
  $CD61  D8 69 CD                   JUMPF_abs              $CD69
  $CD64  81 13                      LOADL_near             $13
  $CD66  D6 6A CD                   JUMP_abs               $CD6A
 >$CD69  41                         LOADL_qimm   ; inline operand = 1
 >$CD6A  B3                         PUSHL
  $CD6B  0B                         LOADL_quick   ; inline operand = 11
  $CD6C  1E                         LOADR_quick   ; inline operand = 14
  $CD6D  BC                         SUB
  $CD6E  B4                         POPR
  $CD6F  B8                         UDIV
  $CD70  83 17                      LOADR_near             $17
  $CD72  B5                         MULT
  $CD73  B3                         PUSHL
  $CD74  81 15                      LOADL_near             $15
  $CD76  D8 7E CD                   JUMPF_abs              $CD7E
  $CD79  81 15                      LOADL_near             $15
  $CD7B  D6 7F CD                   JUMP_abs               $CD7F
 >$CD7E  41                         LOADL_qimm   ; inline operand = 1
 >$CD7F  B3                         PUSHL
  $CD80  0A                         LOADL_quick   ; inline operand = 10
  $CD81  1F                         LOADR_quick   ; inline operand = 15
  $CD82  BC                         SUB
  $CD83  B4                         POPR
  $CD84  B8                         UDIV
  $CD85  D0                         INC
  $CD86  22                         STORE_quick   ; inline operand = 2
  $CD87  B4                         POPR
  $CD88  BB                         ADD
  $CD89  28                         STORE_quick   ; inline operand = 8
  $CD8A  04                         LOADL_quick   ; inline operand = 4
  $CD8B  D8 94 CD                   JUMPF_abs              $CD94
  $CD8E  66                         PUSH_qimm   ; inline operand = 6
  $CD8F  37                         PUSH_quick   ; inline operand = 7
  $CD90  E9 EB CC 04                CALL_abs_imm1          $CCEB (wait_button_change_or_timeout) {bytecode}, $04
 >$CD94  04                         LOADL_quick   ; inline operand = 4
  $CD95  27                         STORE_quick   ; inline operand = 7
  $CD96  60                         PUSH_qimm   ; inline operand = 0
  $CD97  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CD9B  24                         STORE_quick   ; inline operand = 4
  $CD9C  D9 06 00 01 00 B9 CD 02 00 D6 CD 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$CDB9 2=>$CDD6 16=>$CDF9 32=>$CE2B 64=>$CE36 128=>$CE77 default=>$CD2E
 >$CDB9  8E E1 00                   PUSH_imm2              $00E1
  $CDBC  61                         PUSH_qimm   ; inline operand = 1
  $CDBD  8E F8 00                   PUSH_imm2              $00F8
  $CDC0  60                         PUSH_qimm   ; inline operand = 0
  $CDC1  60                         PUSH_qimm   ; inline operand = 0
  $CDC2  69                         PUSH_qimm   ; inline operand = 9
  $CDC3  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $CDC7  61                         PUSH_qimm   ; inline operand = 1
  $CDC8  E9 58 C9 02                CALL_abs_imm1          $C958 (blink_selection_cursors) {bytecode}, $02
 >$CDCC  60                         PUSH_qimm   ; inline operand = 0
  $CDCD  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CDD1  D7 CC CD                   JUMPT_abs              $CDCC
  $CDD4  08                         LOADL_quick   ; inline operand = 8
  $CDD5  CF                         RETURN
 >$CDD6  81 19                      LOADL_near             $19
  $CDD8  D8 2E CD                   JUMPF_abs              $CD2E
  $CDDB  8E E1 00                   PUSH_imm2              $00E1
  $CDDE  61                         PUSH_qimm   ; inline operand = 1
  $CDDF  8E F8 00                   PUSH_imm2              $00F8
  $CDE2  60                         PUSH_qimm   ; inline operand = 0
  $CDE3  60                         PUSH_qimm   ; inline operand = 0
  $CDE4  69                         PUSH_qimm   ; inline operand = 9
  $CDE5  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $CDE9  61                         PUSH_qimm   ; inline operand = 1
  $CDEA  E9 58 C9 02                CALL_abs_imm1          $C958 (blink_selection_cursors) {bytecode}, $02
 >$CDEE  60                         PUSH_qimm   ; inline operand = 0
  $CDEF  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $CDF3  D7 EE CD                   JUMPT_abs              $CDEE
  $CDF6  89 FF                      BYTE_LOADL_imm1        -1
  $CDF8  CF                         RETURN
 >$CDF9  0A                         LOADL_quick   ; inline operand = 10
  $CDFA  1F                         LOADR_quick   ; inline operand = 15
  $CDFB  C8                         UCMPGT
  $CDFC  D8 08 CE                   JUMPF_abs              $CE08
  $CDFF  81 15                      LOADL_near             $15
  $CE01  CD                         SWAP
  $CE02  0A                         LOADL_quick   ; inline operand = 10
  $CE03  BC                         SUB
 >$CE04  2A                         STORE_quick   ; inline operand = 10
  $CE05  D6 2E CD                   JUMP_abs               $CD2E
 >$CE08  09                         LOADL_quick   ; inline operand = 9
  $CE09  16                         LOADR_quick   ; inline operand = 6
  $CE0A  C7                         UCMPLE
  $CE0B  D8 13 CE                   JUMPF_abs              $CE13
  $CE0E  81 17                      LOADL_near             $17
  $CE10  D6 14 CE                   JUMP_abs               $CE14
 >$CE13  05                         LOADL_quick   ; inline operand = 5
 >$CE14  D1                         DEC
  $CE15  83 15                      LOADR_near             $15
  $CE17  B5                         MULT
  $CE18  1F                         LOADR_quick   ; inline operand = 15
  $CE19  D6 27 CE                   JUMP_abs               $CE27
 >$CE1C  08                         LOADL_quick   ; inline operand = 8
  $CE1D  D0                         INC
  $CE1E  1D                         LOADR_quick   ; inline operand = 13
  $CE1F  C7                         UCMPLE
  $CE20  D8 32 CE                   JUMPF_abs              $CE32
  $CE23  81 15                      LOADL_near             $15
  $CE25  CD                         SWAP
  $CE26  0A                         LOADL_quick   ; inline operand = 10
 >$CE27  BB                         ADD
  $CE28  D6 04 CE                   JUMP_abs               $CE04
 >$CE2B  02                         LOADL_quick   ; inline operand = 2
  $CE2C  83 17                      LOADR_near             $17
  $CE2E  C6                         UCMPLT
  $CE2F  D7 1C CE                   JUMPT_abs              $CE1C
 >$CE32  0F                         LOADL_quick   ; inline operand = 15
  $CE33  D6 04 CE                   JUMP_abs               $CE04
 >$CE36  09                         LOADL_quick   ; inline operand = 9
  $CE37  51                         LOADR_qimm   ; inline operand = 1
  $CE38  C8                         UCMPGT
  $CE39  D8 48 CE                   JUMPF_abs              $CE48
  $CE3C  09                         LOADL_quick   ; inline operand = 9
  $CE3D  D1                         DEC
  $CE3E  29                         STORE_quick   ; inline operand = 9
  $CE3F  81 13                      LOADL_near             $13
  $CE41  CD                         SWAP
  $CE42  0B                         LOADL_quick   ; inline operand = 11
  $CE43  BC                         SUB
 >$CE44  2B                         STORE_quick   ; inline operand = 11
  $CE45  D6 2E CD                   JUMP_abs               $CD2E
 >$CE48  05                         LOADL_quick   ; inline operand = 5
  $CE49  D8 52 CE                   JUMPF_abs              $CE52
  $CE4C  02                         LOADL_quick   ; inline operand = 2
  $CE4D  15                         LOADR_quick   ; inline operand = 5
  $CE4E  C8                         UCMPGT
  $CE4F  D8 56 CE                   JUMPF_abs              $CE56
 >$CE52  06                         LOADL_quick   ; inline operand = 6
  $CE53  D6 58 CE                   JUMP_abs               $CE58
 >$CE56  06                         LOADL_quick   ; inline operand = 6
  $CE57  D0                         INC
 >$CE58  29                         STORE_quick   ; inline operand = 9
  $CE59  09                         LOADL_quick   ; inline operand = 9
  $CE5A  D1                         DEC
  $CE5B  83 13                      LOADR_near             $13
  $CE5D  B5                         MULT
  $CE5E  1E                         LOADR_quick   ; inline operand = 14
  $CE5F  D6 73 CE                   JUMP_abs               $CE73
 >$CE62  02                         LOADL_quick   ; inline operand = 2
  $CE63  15                         LOADR_quick   ; inline operand = 5
  $CE64  C7                         UCMPLE
  $CE65  D8 83 CE                   JUMPF_abs              $CE83
  $CE68  05                         LOADL_quick   ; inline operand = 5
  $CE69  D8 83 CE                   JUMPF_abs              $CE83
 >$CE6C  09                         LOADL_quick   ; inline operand = 9
  $CE6D  D0                         INC
  $CE6E  29                         STORE_quick   ; inline operand = 9
  $CE6F  81 13                      LOADL_near             $13
  $CE71  CD                         SWAP
  $CE72  0B                         LOADL_quick   ; inline operand = 11
 >$CE73  BB                         ADD
  $CE74  D6 44 CE                   JUMP_abs               $CE44
 >$CE77  09                         LOADL_quick   ; inline operand = 9
  $CE78  16                         LOADR_quick   ; inline operand = 6
  $CE79  C6                         UCMPLT
  $CE7A  D7 6C CE                   JUMPT_abs              $CE6C
  $CE7D  09                         LOADL_quick   ; inline operand = 9
  $CE7E  16                         LOADR_quick   ; inline operand = 6
  $CE7F  C0                         CMPEQ
  $CE80  D7 62 CE                   JUMPT_abs              $CE62
 >$CE83  0E                         LOADL_quick   ; inline operand = 14
  $CE84  2B                         STORE_quick   ; inline operand = 11
  $CE85  41                         LOADL_qimm   ; inline operand = 1
  $CE86  29                         STORE_quick   ; inline operand = 9
  $CE87  D6 2E CD                   JUMP_abs               $CD2E

; ============================================================
; sub $CE8A   (frame_off=-3, body @ $CE8F)
; ============================================================
  $CE8F  A4 5B 78                   LOADL_abs              $785B
  $CE92  2B                         STORE_quick   ; inline operand = 11
  $CE93  0E                         LOADL_quick   ; inline operand = 14
  $CE94  1F                         LOADR_quick   ; inline operand = 15
  $CE95  B5                         MULT
  $CE96  8C C0 03                   LOADR_imm2             $03C0
  $CE99  C1                         CMPNE
  $CE9A  D8 D6 CE                   JUMPF_abs              $CED6
  $CE9D  0E                         LOADL_quick   ; inline operand = 14
  $CE9E  1F                         LOADR_quick   ; inline operand = 15
  $CE9F  B5                         MULT
  $CEA0  D2                         LSHIFT1
  $CEA1  1B                         LOADR_quick   ; inline operand = 11
  $CEA2  BB                         ADD
  $CEA3  8C 00 80                   LOADR_imm2             $8000
  $CEA6  C9                         UCMPGE
  $CEA7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $CEAA  D7 0D CF                   JUMPT_abs              $CF0D
  $CEAD  63                         PUSH_qimm   ; inline operand = 3
  $CEAE  60                         PUSH_qimm   ; inline operand = 0
  $CEAF  63                         PUSH_qimm   ; inline operand = 3
  $CEB0  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CEB4  8E FF 00                   PUSH_imm2              $00FF
  $CEB7  0E                         LOADL_quick   ; inline operand = 14
  $CEB8  1F                         LOADR_quick   ; inline operand = 15
  $CEB9  B5                         MULT
  $CEBA  1B                         LOADR_quick   ; inline operand = 11
  $CEBB  BB                         ADD
  $CEBC  B3                         PUSHL
  $CEBD  3B                         PUSH_quick   ; inline operand = 11
  $CEBE  3F                         PUSH_quick   ; inline operand = 15
  $CEBF  3E                         PUSH_quick   ; inline operand = 14
  $CEC0  3D                         PUSH_quick   ; inline operand = 13
  $CEC1  3C                         PUSH_quick   ; inline operand = 12
  $CEC2  8D 18                      BYTE_PUSH_imm1         +24
  $CEC4  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $CEC8  61                         PUSH_qimm   ; inline operand = 1
  $CEC9  60                         PUSH_qimm   ; inline operand = 0
  $CECA  63                         PUSH_qimm   ; inline operand = 3
  $CECB  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CECF  0E                         LOADL_quick   ; inline operand = 14
  $CED0  1F                         LOADR_quick   ; inline operand = 15
  $CED1  B5                         MULT
  $CED2  D2                         LSHIFT1
  $CED3  D6 05 CF                   JUMP_abs               $CF05
 >$CED6  0E                         LOADL_quick   ; inline operand = 14
  $CED7  1F                         LOADR_quick   ; inline operand = 15
  $CED8  B5                         MULT
  $CED9  1B                         LOADR_quick   ; inline operand = 11
  $CEDA  BB                         ADD
  $CEDB  8C 00 80                   LOADR_imm2             $8000
  $CEDE  C9                         UCMPGE
  $CEDF  A2 FD FF                   BYTE_STORE_far         $FFFD
  $CEE2  D7 0D CF                   JUMPT_abs              $CF0D
  $CEE5  63                         PUSH_qimm   ; inline operand = 3
  $CEE6  60                         PUSH_qimm   ; inline operand = 0
  $CEE7  63                         PUSH_qimm   ; inline operand = 3
  $CEE8  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CEEC  8E FF 00                   PUSH_imm2              $00FF
  $CEEF  3B                         PUSH_quick   ; inline operand = 11
  $CEF0  60                         PUSH_qimm   ; inline operand = 0
  $CEF1  3F                         PUSH_quick   ; inline operand = 15
  $CEF2  3E                         PUSH_quick   ; inline operand = 14
  $CEF3  3D                         PUSH_quick   ; inline operand = 13
  $CEF4  3C                         PUSH_quick   ; inline operand = 12
  $CEF5  8D 18                      BYTE_PUSH_imm1         +24
  $CEF7  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $CEFB  61                         PUSH_qimm   ; inline operand = 1
  $CEFC  60                         PUSH_qimm   ; inline operand = 0
  $CEFD  63                         PUSH_qimm   ; inline operand = 3
  $CEFE  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CF02  0E                         LOADL_quick   ; inline operand = 14
  $CF03  1F                         LOADR_quick   ; inline operand = 15
  $CF04  B5                         MULT
 >$CF05  CD                         SWAP
  $CF06  A4 5B 78                   LOADL_abs              $785B
  $CF09  BB                         ADD
  $CF0A  A8 5B 78                   STORE_abs              $785B
 >$CF0D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $CF10  D8 2B CF                   JUMPF_abs              $CF2B
  $CF13  60                         PUSH_qimm   ; inline operand = 0
  $CF14  60                         PUSH_qimm   ; inline operand = 0
  $CF15  60                         PUSH_qimm   ; inline operand = 0
  $CF16  66                         PUSH_qimm   ; inline operand = 6
  $CF17  E9 E6 EE 08                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $08
  $CF1B  6A                         PUSH_qimm   ; inline operand = 10
  $CF1C  6A                         PUSH_qimm   ; inline operand = 10
  $CF1D  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $CF21  8E E6 DD                   PUSH_imm2              $DDE6
  $CF24  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$CF28  D6 28 CF                   JUMP_abs               $CF28
 >$CF2B  CF                         RETURN

; ============================================================
; sub $CF2C   (frame_off=-2, body @ $CF31)
; ============================================================
  $CF31  A4 5B 78                   LOADL_abs              $785B
  $CF34  2B                         STORE_quick   ; inline operand = 11
  $CF35  0E                         LOADL_quick   ; inline operand = 14
  $CF36  1F                         LOADR_quick   ; inline operand = 15
  $CF37  B5                         MULT
  $CF38  8C C0 03                   LOADR_imm2             $03C0
  $CF3B  C1                         CMPNE
  $CF3C  D8 69 CF                   JUMPF_abs              $CF69
  $CF3F  0E                         LOADL_quick   ; inline operand = 14
  $CF40  1F                         LOADR_quick   ; inline operand = 15
  $CF41  B5                         MULT
  $CF42  D2                         LSHIFT1
  $CF43  CD                         SWAP
  $CF44  A4 5B 78                   LOADL_abs              $785B
  $CF47  BC                         SUB
  $CF48  A8 5B 78                   STORE_abs              $785B
  $CF4B  63                         PUSH_qimm   ; inline operand = 3
  $CF4C  60                         PUSH_qimm   ; inline operand = 0
  $CF4D  63                         PUSH_qimm   ; inline operand = 3
  $CF4E  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CF52  8E FF 00                   PUSH_imm2              $00FF
  $CF55  0E                         LOADL_quick   ; inline operand = 14
  $CF56  1F                         LOADR_quick   ; inline operand = 15
  $CF57  B5                         MULT
  $CF58  B3                         PUSHL
  $CF59  0B                         LOADL_quick   ; inline operand = 11
  $CF5A  B4                         POPR
  $CF5B  BC                         SUB
  $CF5C  B3                         PUSHL
  $CF5D  0E                         LOADL_quick   ; inline operand = 14
  $CF5E  1F                         LOADR_quick   ; inline operand = 15
  $CF5F  B5                         MULT
  $CF60  D2                         LSHIFT1
  $CF61  B3                         PUSHL
  $CF62  0B                         LOADL_quick   ; inline operand = 11
  $CF63  B4                         POPR
  $CF64  BC                         SUB
  $CF65  B3                         PUSHL
  $CF66  D6 87 CF                   JUMP_abs               $CF87
 >$CF69  0E                         LOADL_quick   ; inline operand = 14
  $CF6A  1F                         LOADR_quick   ; inline operand = 15
  $CF6B  B5                         MULT
  $CF6C  CD                         SWAP
  $CF6D  A4 5B 78                   LOADL_abs              $785B
  $CF70  BC                         SUB
  $CF71  A8 5B 78                   STORE_abs              $785B
  $CF74  63                         PUSH_qimm   ; inline operand = 3
  $CF75  60                         PUSH_qimm   ; inline operand = 0
  $CF76  63                         PUSH_qimm   ; inline operand = 3
  $CF77  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CF7B  8E FF 00                   PUSH_imm2              $00FF
  $CF7E  0E                         LOADL_quick   ; inline operand = 14
  $CF7F  1F                         LOADR_quick   ; inline operand = 15
  $CF80  B5                         MULT
  $CF81  B3                         PUSHL
  $CF82  0B                         LOADL_quick   ; inline operand = 11
  $CF83  B4                         POPR
  $CF84  BC                         SUB
  $CF85  B3                         PUSHL
  $CF86  60                         PUSH_qimm   ; inline operand = 0
 >$CF87  3F                         PUSH_quick   ; inline operand = 15
  $CF88  3E                         PUSH_quick   ; inline operand = 14
  $CF89  3D                         PUSH_quick   ; inline operand = 13
  $CF8A  3C                         PUSH_quick   ; inline operand = 12
  $CF8B  68                         PUSH_qimm   ; inline operand = 8
  $CF8C  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $CF90  61                         PUSH_qimm   ; inline operand = 1
  $CF91  60                         PUSH_qimm   ; inline operand = 0
  $CF92  63                         PUSH_qimm   ; inline operand = 3
  $CF93  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CF97  CF                         RETURN

; ============================================================
; sub $CF98   (frame_off=+0, body @ $CF9D)
; ============================================================
  $CF9D  6E                         PUSH_qimm   ; inline operand = 14
  $CF9E  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $CFA2  61                         PUSH_qimm   ; inline operand = 1
  $CFA3  A0 0B 00                   BYTE_LOADL_far         $000B
  $CFA6  B3                         PUSHL
  $CFA7  61                         PUSH_qimm   ; inline operand = 1
  $CFA8  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $CFAC  CF                         RETURN

; ============================================================
; sub $CFAD   (frame_off=+0, body @ $CFB2)
; ============================================================
  $CFB2  8D 1E                      BYTE_PUSH_imm1         +30
  $CFB4  8D 20                      BYTE_PUSH_imm1         +32
  $CFB6  60                         PUSH_qimm   ; inline operand = 0
  $CFB7  60                         PUSH_qimm   ; inline operand = 0
  $CFB8  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $CFBC  AC 02 D0                   CALL_abs               $D002 (load_attr_buffer) {bytecode}
  $CFBF  8D 20                      BYTE_PUSH_imm1         +32
  $CFC1  60                         PUSH_qimm   ; inline operand = 0
  $CFC2  E9 64 D6 04                CALL_abs_imm1          $D664 (palette_fill_black) {native}, $04
  $CFC6  61                         PUSH_qimm   ; inline operand = 1
  $CFC7  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $CFCB  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $CFCE  0C                         LOADL_quick   ; inline operand = 12
  $CFCF  D8 DD CF                   JUMPF_abs              $CFDD
  $CFD2  3C                         PUSH_quick   ; inline operand = 12
  $CFD3  8D 20                      BYTE_PUSH_imm1         +32
  $CFD5  60                         PUSH_qimm   ; inline operand = 0
  $CFD6  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $CFDA  D6 E2 CF                   JUMP_abs               $CFE2
 >$CFDD  60                         PUSH_qimm   ; inline operand = 0
  $CFDE  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
 >$CFE2  CF                         RETURN

; ============================================================
; sub $CFE3   (frame_off=+0, body @ $CFE8)
; ============================================================
  $CFE8  8D 20                      BYTE_PUSH_imm1         +32
  $CFEA  60                         PUSH_qimm   ; inline operand = 0
  $CFEB  E9 64 D6 04                CALL_abs_imm1          $D664 (palette_fill_black) {native}, $04
  $CFEF  8D 1E                      BYTE_PUSH_imm1         +30
  $CFF1  8D 20                      BYTE_PUSH_imm1         +32
  $CFF3  60                         PUSH_qimm   ; inline operand = 0
  $CFF4  60                         PUSH_qimm   ; inline operand = 0
  $CFF5  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $CFF9  60                         PUSH_qimm   ; inline operand = 0
  $CFFA  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $CFFE  AC 33 D0                   CALL_abs               $D033 (read_button_p0_d033) {bytecode}
  $D001  CF                         RETURN

; ============================================================
; sub $D002   (frame_off=-3, body @ $D007)
; ============================================================
  $D007  8A B0 00                   LOADL_imm2             $00B0
  $D00A  2B                         STORE_quick   ; inline operand = 11
  $D00B  40                         LOADL_qimm   ; inline operand = 0
  $D00C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D00F  D6 29 D0                   JUMP_abs               $D029
 >$D012  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D015  8C 61 7C                   LOADR_imm2             $7C61
  $D018  BB                         ADD
  $D019  B3                         PUSHL
  $D01A  0B                         LOADL_quick   ; inline operand = 11
  $D01B  D3                         BYTE_DEREF
  $D01C  D4                         BYTE_POPSTORE
  $D01D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D020  D0                         INC
  $D021  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D024  D1                         DEC
  $D025  0B                         LOADL_quick   ; inline operand = 11
  $D026  D0                         INC
  $D027  2B                         STORE_quick   ; inline operand = 11
  $D028  D1                         DEC
 >$D029  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D02C  8B 20                      BYTE_LOADR_imm1        +32
  $D02E  C6                         UCMPLT
  $D02F  D7 12 D0                   JUMPT_abs              $D012
  $D032  CF                         RETURN

; ============================================================
; sub $D033   (frame_off=+0, body @ $D038)
; ============================================================
  $D038  8E 61 7C                   PUSH_imm2              $7C61
  $D03B  8D 20                      BYTE_PUSH_imm1         +32
  $D03D  60                         PUSH_qimm   ; inline operand = 0
  $D03E  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $D042  CF                         RETURN

; ============================================================
; sub $D043   (frame_off=-4, body @ $D048)
; ============================================================
  $D048  A5 87 7C                   BYTE_LOADL_abs         $7C87
  $D04B  D8 4F D0                   JUMPF_abs              $D04F
  $D04E  CF                         RETURN
 >$D04F  40                         LOADL_qimm   ; inline operand = 0
  $D050  D6 9D D0                   JUMP_abs               $D09D
 >$D053  0C                         LOADL_quick   ; inline operand = 12
  $D054  1D                         LOADR_quick   ; inline operand = 13
  $D055  BB                         ADD
  $D056  D6 92 D0                   JUMP_abs               $D092
 >$D059  0B                         LOADL_quick   ; inline operand = 11
  $D05A  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D05D  BB                         ADD
  $D05E  D3                         BYTE_DEREF
  $D05F  5F                         LOADR_qimm   ; inline operand = 15
  $D060  DA                         AND
  $D061  B3                         PUSHL
  $D062  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D065  54                         LOADR_qimm   ; inline operand = 4
  $D066  BD                         LSHIFT
  $D067  B4                         POPR
  $D068  BB                         ADD
  $D069  A2 FC FF                   BYTE_STORE_far         $FFFC
  $D06C  0B                         LOADL_quick   ; inline operand = 11
  $D06D  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D070  BB                         ADD
  $D071  D3                         BYTE_DEREF
  $D072  B3                         PUSHL
  $D073  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $D076  B4                         POPR
  $D077  C8                         UCMPGT
  $D078  D8 84 D0                   JUMPF_abs              $D084
  $D07B  0B                         LOADL_quick   ; inline operand = 11
  $D07C  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D07F  BB                         ADD
  $D080  D3                         BYTE_DEREF
  $D081  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$D084  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $D087  B3                         PUSHL
  $D088  0B                         LOADL_quick   ; inline operand = 11
  $D089  D1                         DEC
  $D08A  B3                         PUSHL
  $D08B  6A                         PUSH_qimm   ; inline operand = 10
  $D08C  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $D090  0B                         LOADL_quick   ; inline operand = 11
  $D091  D1                         DEC
 >$D092  2B                         STORE_quick   ; inline operand = 11
  $D093  0B                         LOADL_quick   ; inline operand = 11
  $D094  1C                         LOADR_quick   ; inline operand = 12
  $D095  C8                         UCMPGT
  $D096  D7 59 D0                   JUMPT_abs              $D059
  $D099  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D09C  D0                         INC
 >$D09D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D0A0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D0A3  54                         LOADR_qimm   ; inline operand = 4
  $D0A4  C6                         UCMPLT
  $D0A5  D7 53 D0                   JUMPT_abs              $D053
  $D0A8  41                         LOADL_qimm   ; inline operand = 1
  $D0A9  A9 87 7C                   BYTE_STORE_abs         $7C87
  $D0AC  CF                         RETURN

; ============================================================
; sub $D0AD   (frame_off=-4, body @ $D0B2)
; ============================================================
  $D0B2  A5 87 7C                   BYTE_LOADL_abs         $7C87
  $D0B5  D7 B9 D0                   JUMPT_abs              $D0B9
  $D0B8  CF                         RETURN
 >$D0B9  AC 02 D0                   CALL_abs               $D002 (load_attr_buffer) {bytecode}
  $D0BC  44                         LOADL_qimm   ; inline operand = 4
  $D0BD  D6 0B D1                   JUMP_abs               $D10B
 >$D0C0  0C                         LOADL_quick   ; inline operand = 12
  $D0C1  1D                         LOADR_quick   ; inline operand = 13
  $D0C2  BB                         ADD
  $D0C3  D6 00 D1                   JUMP_abs               $D100
 >$D0C6  0B                         LOADL_quick   ; inline operand = 11
  $D0C7  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D0CA  BB                         ADD
  $D0CB  D3                         BYTE_DEREF
  $D0CC  5F                         LOADR_qimm   ; inline operand = 15
  $D0CD  DA                         AND
  $D0CE  B3                         PUSHL
  $D0CF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D0D2  D1                         DEC
  $D0D3  54                         LOADR_qimm   ; inline operand = 4
  $D0D4  BD                         LSHIFT
  $D0D5  B4                         POPR
  $D0D6  BB                         ADD
  $D0D7  A2 FC FF                   BYTE_STORE_far         $FFFC
  $D0DA  0B                         LOADL_quick   ; inline operand = 11
  $D0DB  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D0DE  BB                         ADD
  $D0DF  D3                         BYTE_DEREF
  $D0E0  B3                         PUSHL
  $D0E1  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $D0E4  B4                         POPR
  $D0E5  C8                         UCMPGT
  $D0E6  D8 F2 D0                   JUMPF_abs              $D0F2
  $D0E9  0B                         LOADL_quick   ; inline operand = 11
  $D0EA  8C 60 7C                   LOADR_imm2             $7C60 (boot_mode)
  $D0ED  BB                         ADD
  $D0EE  D3                         BYTE_DEREF
  $D0EF  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$D0F2  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $D0F5  B3                         PUSHL
  $D0F6  0B                         LOADL_quick   ; inline operand = 11
  $D0F7  D1                         DEC
  $D0F8  B3                         PUSHL
  $D0F9  6A                         PUSH_qimm   ; inline operand = 10
  $D0FA  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $D0FE  0B                         LOADL_quick   ; inline operand = 11
  $D0FF  D1                         DEC
 >$D100  2B                         STORE_quick   ; inline operand = 11
  $D101  0B                         LOADL_quick   ; inline operand = 11
  $D102  1C                         LOADR_quick   ; inline operand = 12
  $D103  C8                         UCMPGT
  $D104  D7 C6 D0                   JUMPT_abs              $D0C6
  $D107  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D10A  D1                         DEC
 >$D10B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D10E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D111  50                         LOADR_qimm   ; inline operand = 0
  $D112  C8                         UCMPGT
  $D113  D7 C0 D0                   JUMPT_abs              $D0C0
  $D116  3D                         PUSH_quick   ; inline operand = 13
  $D117  3C                         PUSH_quick   ; inline operand = 12
  $D118  E9 64 D6 04                CALL_abs_imm1          $D664 (palette_fill_black) {native}, $04
  $D11C  6E                         PUSH_qimm   ; inline operand = 14
  $D11D  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $D121  40                         LOADL_qimm   ; inline operand = 0
  $D122  A9 87 7C                   BYTE_STORE_abs         $7C87
  $D125  CF                         RETURN

; ============================================================
; sub $D126   (frame_off=+0, body @ $D12B)
; ============================================================
  $D12B  D6 3B D1                   JUMP_abs               $D13B
 >$D12E  60                         PUSH_qimm   ; inline operand = 0
  $D12F  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $D133  D7 42 D1                   JUMPT_abs              $D142
  $D136  6E                         PUSH_qimm   ; inline operand = 14
  $D137  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
 >$D13B  0C                         LOADL_quick   ; inline operand = 12
  $D13C  D1                         DEC
  $D13D  2C                         STORE_quick   ; inline operand = 12
  $D13E  D0                         INC
  $D13F  D7 2E D1                   JUMPT_abs              $D12E
 >$D142  CF                         RETURN

; ============================================================
; sub $D143   (frame_off=+0, body @ $D148)
; ============================================================
  $D148  A0 0B 00                   BYTE_LOADL_far         $000B
  $D14B  56                         LOADR_qimm   ; inline operand = 6
  $D14C  B5                         MULT
  $D14D  B3                         PUSHL
  $D14E  E9 26 D1 02                CALL_abs_imm1          $D126 (wait_for_button) {bytecode}, $02
  $D152  CF                         RETURN

; ============================================================
; sub $D153   (frame_off=+0, body @ $D158)
; ============================================================
  $D158  A5 46 78                   BYTE_LOADL_abs         $7846 (msg_speed)
  $D15B  B3                         PUSHL
  $D15C  A0 0B 00                   BYTE_LOADL_far         $000B
  $D15F  B4                         POPR
  $D160  B5                         MULT
  $D161  D2                         LSHIFT1
  $D162  D2                         LSHIFT1
  $D163  B3                         PUSHL
  $D164  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $D168  CF                         RETURN

; ============================================================
; sub $D169   (frame_off=+0, body @ $D16E)
; ============================================================
  $D16E  A0 0B 00                   BYTE_LOADL_far         $000B
  $D171  B3                         PUSHL
  $D172  8D 64                      BYTE_PUSH_imm1         +100
  $D174  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $D178  B4                         POPR
  $D179  C6                         UCMPLT
  $D17A  D8 81 D1                   JUMPF_abs              $D181
  $D17D  41                         LOADL_qimm   ; inline operand = 1
  $D17E  D6 82 D1                   JUMP_abs               $D182
 >$D181  40                         LOADL_qimm   ; inline operand = 0
 >$D182  CF                         RETURN

; ============================================================
; sub $D183   (frame_off=+0, body @ $D188)
; ============================================================
  $D188  A0 0B 00                   BYTE_LOADL_far         $000B
  $D18B  B3                         PUSHL
  $D18C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $D190  CF                         RETURN

; ============================================================
; sub $D191   (frame_off=+0, body @ $D196)
; ============================================================
  $D196  61                         PUSH_qimm   ; inline operand = 1
  $D197  62                         PUSH_qimm   ; inline operand = 2
  $D198  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $D19C  61                         PUSH_qimm   ; inline operand = 1
  $D19D  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $D1A1  CF                         RETURN

; ============================================================
; sub $D1A2   (frame_off=+0, body @ $D1A7)
; ============================================================
  $D1A7  61                         PUSH_qimm   ; inline operand = 1
  $D1A8  61                         PUSH_qimm   ; inline operand = 1
  $D1A9  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $D1AD  61                         PUSH_qimm   ; inline operand = 1
  $D1AE  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $D1B2  CF                         RETURN

; ============================================================
; sub $D1B3   (frame_off=-2, body @ $D1B8)
; ============================================================
  $D1B8  63                         PUSH_qimm   ; inline operand = 3
  $D1B9  3C                         PUSH_quick   ; inline operand = 12
  $D1BA  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $D1BE  A2 FE FF                   BYTE_STORE_far         $FFFE
  $D1C1  61                         PUSH_qimm   ; inline operand = 1
  $D1C2  DE FF FF                   LEAL_far               $FFFF
  $D1C5  B3                         PUSHL
  $D1C6  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $D1C9  8C D4 BA                   LOADR_imm2             $BAD4
  $D1CC  BB                         ADD
  $D1CD  B3                         PUSHL
  $D1CE  8E F8 00                   PUSH_imm2              $00F8
  $D1D1  62                         PUSH_qimm   ; inline operand = 2
  $D1D2  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $D1D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D1D9  B3                         PUSHL
  $D1DA  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $D1DE  61                         PUSH_qimm   ; inline operand = 1
  $D1DF  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $D1E3  CF                         RETURN

; ============================================================
; sub $D1E4   (frame_off=-2, body @ $D1E9)
; ============================================================
  $D1E9  63                         PUSH_qimm   ; inline operand = 3
  $D1EA  AA F2 7B                   PUSH_abs               $7BF2 (work_record)
  $D1ED  E9 72 C2 04                CALL_abs_imm1          $C272 (get_record_field248) {bytecode}, $04
  $D1F1  A2 FE FF                   BYTE_STORE_far         $FFFE
  $D1F4  61                         PUSH_qimm   ; inline operand = 1
  $D1F5  DE FF FF                   LEAL_far               $FFFF
  $D1F8  B3                         PUSHL
  $D1F9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $D1FC  8C D4 BA                   LOADR_imm2             $BAD4
  $D1FF  BB                         ADD
  $D200  B3                         PUSHL
  $D201  8E F8 00                   PUSH_imm2              $00F8
  $D204  62                         PUSH_qimm   ; inline operand = 2
  $D205  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $D209  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D20C  75                         ADD_qimm   ; inline operand = 5
  $D20D  B3                         PUSHL
  $D20E  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $D212  61                         PUSH_qimm   ; inline operand = 1
  $D213  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $D217  CF                         RETURN

; ============================================================
; sub $D218   (frame_off=-1, body @ $D21D)
; ============================================================
  $D21D  62                         PUSH_qimm   ; inline operand = 2
  $D21E  64                         PUSH_qimm   ; inline operand = 4
  $D21F  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $D223  A2 FF FF                   BYTE_STORE_far         $FFFF
  $D226  8E F9 00                   PUSH_imm2              $00F9
  $D229  62                         PUSH_qimm   ; inline operand = 2
  $D22A  63                         PUSH_qimm   ; inline operand = 3
  $D22B  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $D22F  A0 0B 00                   BYTE_LOADL_far         $000B
  $D232  55                         LOADR_qimm   ; inline operand = 5
  $D233  BD                         LSHIFT
  $D234  8C 5A BE                   LOADR_imm2             $BE5A
  $D237  BB                         ADD
  $D238  B3                         PUSHL
  $D239  8D 20                      BYTE_PUSH_imm1         +32
  $D23B  60                         PUSH_qimm   ; inline operand = 0
  $D23C  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $D240  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D243  B3                         PUSHL
  $D244  62                         PUSH_qimm   ; inline operand = 2
  $D245  63                         PUSH_qimm   ; inline operand = 3
  $D246  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $D24A  41                         LOADL_qimm   ; inline operand = 1
  $D24B  A9 87 7C                   BYTE_STORE_abs         $7C87
  $D24E  CF                         RETURN

; ============================================================
; sub $D24F   (frame_off=-28, body @ $D254)
; ============================================================
  $D254  62                         PUSH_qimm   ; inline operand = 2
  $D255  DE E4 FF                   LEAL_far               $FFE4
  $D258  B3                         PUSHL
  $D259  A0 0B 00                   BYTE_LOADL_far         $000B
  $D25C  D2                         LSHIFT1
  $D25D  8C C8 B1                   LOADR_imm2             $B1C8
  $D260  BB                         ADD
  $D261  B3                         PUSHL
  $D262  8E FA 00                   PUSH_imm2              $00FA
  $D265  62                         PUSH_qimm   ; inline operand = 2
  $D266  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $D26A  8D 1A                      BYTE_PUSH_imm1         +26
  $D26C  DE E6 FF                   LEAL_far               $FFE6
  $D26F  B3                         PUSHL
  $D270  87 E4                      PUSH_near              $E4
  $D272  8E FA 00                   PUSH_imm2              $00FA
  $D275  62                         PUSH_qimm   ; inline operand = 2
  $D276  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $D27A  DE E6 FF                   LEAL_far               $FFE6
  $D27D  B3                         PUSHL
  $D27E  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $D282  CF                         RETURN

; ============================================================
; sub $D283   (frame_off=+0, body @ $D288)
; ============================================================
  $D288  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $D28B  52                         LOADR_qimm   ; inline operand = 2
  $D28C  DA                         AND
  $D28D  D7 96 D2                   JUMPT_abs              $D296
  $D290  65                         PUSH_qimm   ; inline operand = 5
  $D291  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $D295  CF                         RETURN
 >$D296  0D                         LOADL_quick   ; inline operand = 13
  $D297  D1                         DEC
  $D298  2D                         STORE_quick   ; inline operand = 13
  $D299  D0                         INC
  $D29A  D8 AA D2                   JUMPF_abs              $D2AA
  $D29D  0C                         LOADL_quick   ; inline operand = 12
  $D29E  8F 13                      BYTE_ADD_imm1          +19
  $D2A0  B3                         PUSHL
  $D2A1  8D 1E                      BYTE_PUSH_imm1         +30
  $D2A3  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $D2A7  D6 96 D2                   JUMP_abs               $D296
 >$D2AA  CF                         RETURN

; ============================================================
; sub $D2AB   (frame_off=+0, body @ $D2B0)
; ============================================================
  $D2B0  A0 0B 00                   BYTE_LOADL_far         $000B
  $D2B3  8B 14                      BYTE_LOADR_imm1        +20
  $D2B5  C9                         UCMPGE
  $D2B6  D8 BA D2                   JUMPF_abs              $D2BA
  $D2B9  CF                         RETURN
 >$D2BA  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $D2BD  52                         LOADR_qimm   ; inline operand = 2
  $D2BE  DA                         AND
  $D2BF  D8 F3 D2                   JUMPF_abs              $D2F3
  $D2C2  A5 62 78                   BYTE_LOADL_abs         $7862
  $D2C5  B3                         PUSHL
  $D2C6  A0 0B 00                   BYTE_LOADL_far         $000B
  $D2C9  B4                         POPR
  $D2CA  C1                         CMPNE
  $D2CB  D7 D4 D2                   JUMPT_abs              $D2D4
  $D2CE  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $D2D1  D7 F3 D2                   JUMPT_abs              $D2F3
 >$D2D4  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $D2D7  A0 0B 00                   BYTE_LOADL_far         $000B
  $D2DA  B3                         PUSHL
  $D2DB  A5 62 78                   BYTE_LOADL_abs         $7862
  $D2DE  B4                         POPR
  $D2DF  C1                         CMPNE
  $D2E0  D8 E9 D2                   JUMPF_abs              $D2E9
  $D2E3  A0 0B 00                   BYTE_LOADL_far         $000B
  $D2E6  A9 62 78                   BYTE_STORE_abs         $7862
 >$D2E9  A0 0B 00                   BYTE_LOADL_far         $000B
  $D2EC  B3                         PUSHL
  $D2ED  8D 1A                      BYTE_PUSH_imm1         +26
  $D2EF  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
 >$D2F3  CF                         RETURN

; ============================================================
; sub $D2F4   (frame_off=+0, body @ $D2F9)
; ============================================================
  $D2F9  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $D2FC  52                         LOADR_qimm   ; inline operand = 2
  $D2FD  DA                         AND
  $D2FE  D8 0B D3                   JUMPF_abs              $D30B
  $D301  A0 0B 00                   BYTE_LOADL_far         $000B
  $D304  B3                         PUSHL
  $D305  8D 1B                      BYTE_PUSH_imm1         +27
  $D307  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
 >$D30B  CF                         RETURN

; ============================================================
; sub $D30C   (frame_off=+0, body @ $D311)
; ============================================================
  $D311  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $D314  52                         LOADR_qimm   ; inline operand = 2
  $D315  DA                         AND
  $D316  D8 24 D3                   JUMPF_abs              $D324
  $D319  8D 1C                      BYTE_PUSH_imm1         +28
  $D31B  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $D31F  6E                         PUSH_qimm   ; inline operand = 14
  $D320  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
 >$D324  CF                         RETURN

; ============================================================
; sub $D325   (frame_off=+0, body @ $D32A)
; ============================================================
  $D32A  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $D32D  52                         LOADR_qimm   ; inline operand = 2
  $D32E  DA                         AND
  $D32F  D8 39 D3                   JUMPF_abs              $D339
  $D332  8D 1D                      BYTE_PUSH_imm1         +29
  $D334  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $D338  CF                         RETURN
 >$D339  40                         LOADL_qimm   ; inline operand = 0
  $D33A  CF                         RETURN

; ============================================================
; sub $D33B   (frame_off=+0, body @ $D340)
; ============================================================
  $D340  8A FF 00                   LOADL_imm2             $00FF
  $D343  A9 82 7C                   BYTE_STORE_abs         $7C82 (redraw_flags)
  $D346  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $D349  8A 5A 78                   LOADL_imm2             $785A
  $D34C  A8 5B 78                   STORE_abs              $785B
  $D34F  CF                         RETURN

; ============================================================
; sub $D350   (frame_off=+0, body @ $D355)
; ============================================================
  $D355  60                         PUSH_qimm   ; inline operand = 0
  $D356  60                         PUSH_qimm   ; inline operand = 0
  $D357  66                         PUSH_qimm   ; inline operand = 6
  $D358  8D 1E                      BYTE_PUSH_imm1         +30
  $D35A  8D 15                      BYTE_PUSH_imm1         +21
  $D35C  62                         PUSH_qimm   ; inline operand = 2
  $D35D  67                         PUSH_qimm   ; inline operand = 7
  $D35E  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $D362  8D 15                      BYTE_PUSH_imm1         +21
  $D364  67                         PUSH_qimm   ; inline operand = 7
  $D365  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $D369  8E 12 DF                   PUSH_imm2              $DF12
  $D36C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $D370  CF                         RETURN

; ============================================================
; sub $D371   (frame_off=+0, body @ $D376)
; ============================================================
  $D376  63                         PUSH_qimm   ; inline operand = 3
  $D377  62                         PUSH_qimm   ; inline operand = 2
  $D378  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $D37C  AA 06 60                   PUSH_abs               $6006 (cur_year)
  $D37F  8E 80 DF                   PUSH_imm2              $DF80
  $D382  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $D386  64                         PUSH_qimm   ; inline operand = 4
  $D387  62                         PUSH_qimm   ; inline operand = 2
  $D388  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $D38C  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $D38F  53                         LOADR_qimm   ; inline operand = 3
  $D390  B8                         UDIV
  $D391  D2                         LSHIFT1
  $D392  8C 1C DF                   LOADR_imm2             $DF1C
  $D395  BB                         ADD
  $D396  B0                         DEREF
  $D397  B3                         PUSHL
  $D398  8E 88 DF                   PUSH_imm2              $DF88
  $D39B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $D39F  65                         PUSH_qimm   ; inline operand = 5
  $D3A0  62                         PUSH_qimm   ; inline operand = 2
  $D3A1  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $D3A5  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $D3A8  D2                         LSHIFT1
  $D3A9  8C 24 DF                   LOADR_imm2             $DF24
  $D3AC  BB                         ADD
  $D3AD  B0                         DEREF
  $D3AE  B3                         PUSHL
  $D3AF  8E 93 DF                   PUSH_imm2              $DF93
  $D3B2  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $D3B6  CF                         RETURN

; ============================================================
; sub $D3B7   (frame_off=+0, body @ $D3BC)
; ============================================================
  $D3BC  CF                         RETURN

; ============================================================
; sub $D3BD   (frame_off=+0, body @ $D3C2)
; ============================================================
  $D3C2  CF                         RETURN

; ============================================================
; sub $D3C3   (frame_off=+0, body @ $D3C8)
; ============================================================
  $D3C8  CF                         RETURN

; ============================================================
; sub $D3C9   (frame_off=+0, body @ $D3CE)
; ============================================================
  $D3CE  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D3D1  D1                         DEC
  $D3D2  D2                         LSHIFT1
  $D3D3  8C 1B 79                   LOADR_imm2             $791B
  $D3D6  BB                         ADD
  $D3D7  D3                         BYTE_DEREF
  $D3D8  1D                         LOADR_quick   ; inline operand = 13
  $D3D9  BB                         ADD
  $D3DA  D0                         INC
  $D3DB  B3                         PUSHL
  $D3DC  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D3DF  D1                         DEC
  $D3E0  D2                         LSHIFT1
  $D3E1  8C 1A 79                   LOADR_imm2             $791A
  $D3E4  BB                         ADD
  $D3E5  D3                         BYTE_DEREF
  $D3E6  1C                         LOADR_quick   ; inline operand = 12
  $D3E7  BB                         ADD
  $D3E8  D0                         INC
  $D3E9  B3                         PUSHL
  $D3EA  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $D3EE  CF                         RETURN

; ============================================================
; sub $D3EF   (frame_off=+0, body @ $D3F4)
; ============================================================
  $D3F4  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D3F7  D1                         DEC
  $D3F8  D2                         LSHIFT1
  $D3F9  8C 1A 79                   LOADR_imm2             $791A
  $D3FC  BB                         ADD
  $D3FD  D3                         BYTE_DEREF
  $D3FE  1C                         LOADR_quick   ; inline operand = 12
  $D3FF  BB                         ADD
  $D400  D0                         INC
  $D401  B3                         PUSHL
  $D402  E9 F3 C3 02                CALL_abs_imm1          $C3F3 (set_cursor_col_clamped) {bytecode}, $02
  $D406  CF                         RETURN

; ============================================================
; sub $D407   (frame_off=+0, body @ $D40C)
; ============================================================
  $D40C  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D40F  D1                         DEC
  $D410  D2                         LSHIFT1
  $D411  8C 1B 79                   LOADR_imm2             $791B
  $D414  BB                         ADD
  $D415  D3                         BYTE_DEREF
  $D416  1C                         LOADR_quick   ; inline operand = 12
  $D417  BB                         ADD
  $D418  D0                         INC
  $D419  B3                         PUSHL
  $D41A  E9 00 C4 02                CALL_abs_imm1          $C400 (set_cursor_col_clamped_c400) {bytecode}, $02
  $D41E  CF                         RETURN

; ============================================================
; sub $D41F   (frame_off=+0, body @ $D424)
; ============================================================
  $D424  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D427  D1                         DEC
  $D428  D2                         LSHIFT1
  $D429  8C 1A 79                   LOADR_imm2             $791A
  $D42C  BB                         ADD
  $D42D  D3                         BYTE_DEREF
  $D42E  D0                         INC
  $D42F  CD                         SWAP
  $D430  0E                         LOADL_quick   ; inline operand = 14
  $D431  BB                         ADD
  $D432  2E                         STORE_quick   ; inline operand = 14
  $D433  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $D436  D1                         DEC
  $D437  D2                         LSHIFT1
  $D438  8C 1B 79                   LOADR_imm2             $791B
  $D43B  BB                         ADD
  $D43C  D3                         BYTE_DEREF
  $D43D  D0                         INC
  $D43E  CD                         SWAP
  $D43F  0F                         LOADL_quick   ; inline operand = 15
  $D440  BB                         ADD
  $D441  2F                         STORE_quick   ; inline operand = 15
  $D442  87 19                      PUSH_near              $19
  $D444  87 17                      PUSH_near              $17
  $D446  87 15                      PUSH_near              $15
  $D448  87 13                      PUSH_near              $13
  $D44A  3F                         PUSH_quick   ; inline operand = 15
  $D44B  3E                         PUSH_quick   ; inline operand = 14
  $D44C  3D                         PUSH_quick   ; inline operand = 13
  $D44D  3C                         PUSH_quick   ; inline operand = 12
  $D44E  E9 0F CD 10                CALL_abs_imm1          $CD0F (menu_grid_select) {bytecode}, $10
  $D452  CF                         RETURN

; ============================================================
; sub $D453   (frame_off=-3, body @ $D458)
; ============================================================
  $D458  8A D4 71                   LOADL_imm2             $71D4
  $D45B  2B                         STORE_quick   ; inline operand = 11
  $D45C  40                         LOADL_qimm   ; inline operand = 0
  $D45D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D460  D6 80 D4                   JUMP_abs               $D480
 >$D463  0B                         LOADL_quick   ; inline operand = 11
  $D464  B0                         DEREF
  $D465  D8 72 D4                   JUMPF_abs              $D472
  $D468  3B                         PUSH_quick   ; inline operand = 11
  $D469  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $D46D  D8 72 D4                   JUMPF_abs              $D472
  $D470  40                         LOADL_qimm   ; inline operand = 0
  $D471  CF                         RETURN
 >$D472  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D475  D0                         INC
  $D476  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D479  D1                         DEC
  $D47A  0B                         LOADL_quick   ; inline operand = 11
  $D47B  8F 22                      BYTE_ADD_imm1          +34
  $D47D  2B                         STORE_quick   ; inline operand = 11
  $D47E  8F DE                      BYTE_ADD_imm1          -34
 >$D480  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D483  8B 10                      BYTE_LOADR_imm1        +16
  $D485  C6                         UCMPLT
  $D486  D7 63 D4                   JUMPT_abs              $D463
  $D489  41                         LOADL_qimm   ; inline operand = 1
  $D48A  CF                         RETURN

; ============================================================
; sub $D48B   (frame_off=+0, body @ $D490)
; ============================================================
  $D490  3C                         PUSH_quick   ; inline operand = 12
  $D491  E9 41 D5 02                CALL_abs_imm1          $D541 (is_field2_bit0) {bytecode}, $02
  $D495  D7 A0 D4                   JUMPT_abs              $D4A0
  $D498  3C                         PUSH_quick   ; inline operand = 12
  $D499  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $D49D  D7 A4 D4                   JUMPT_abs              $D4A4
 >$D4A0  40                         LOADL_qimm   ; inline operand = 0
  $D4A1  D6 A5 D4                   JUMP_abs               $D4A5
 >$D4A4  41                         LOADL_qimm   ; inline operand = 1
 >$D4A5  CF                         RETURN

; ============================================================
; sub $D4A6   (frame_off=+0, body @ $D4AB)
; ============================================================
  $D4AB  0C                         LOADL_quick   ; inline operand = 12
  $D4AC  73                         ADD_qimm   ; inline operand = 3
  $D4AD  D3                         BYTE_DEREF
  $D4AE  5F                         LOADR_qimm   ; inline operand = 15
  $D4AF  DA                         AND
  $D4B0  D8 B7 D4                   JUMPF_abs              $D4B7
  $D4B3  40                         LOADL_qimm   ; inline operand = 0
  $D4B4  D6 B8 D4                   JUMP_abs               $D4B8
 >$D4B7  41                         LOADL_qimm   ; inline operand = 1
 >$D4B8  CF                         RETURN

; ============================================================
; sub $D4B9   (frame_off=+0, body @ $D4BE)
; ============================================================
  $D4BE  0C                         LOADL_quick   ; inline operand = 12
  $D4BF  7F                         ADD_qimm   ; inline operand = 15
  $D4C0  D3                         BYTE_DEREF
  $D4C1  8C FF 00                   LOADR_imm2             $00FF
  $D4C4  C1                         CMPNE
  $D4C5  D8 CC D4                   JUMPF_abs              $D4CC
  $D4C8  41                         LOADL_qimm   ; inline operand = 1
  $D4C9  D6 CD D4                   JUMP_abs               $D4CD
 >$D4CC  40                         LOADL_qimm   ; inline operand = 0
 >$D4CD  CF                         RETURN

; ============================================================
; sub $D4CE   (frame_off=+0, body @ $D4D3)
; ============================================================
  $D4D3  0C                         LOADL_quick   ; inline operand = 12
  $D4D4  8F 10                      BYTE_ADD_imm1          +16
  $D4D6  D3                         BYTE_DEREF
  $D4D7  54                         LOADR_qimm   ; inline operand = 4
  $D4D8  DA                         AND
  $D4D9  D8 E0 D4                   JUMPF_abs              $D4E0
  $D4DC  41                         LOADL_qimm   ; inline operand = 1
  $D4DD  D6 E1 D4                   JUMP_abs               $D4E1
 >$D4E0  40                         LOADL_qimm   ; inline operand = 0
 >$D4E1  CF                         RETURN

; ============================================================
; sub $D4E2   (frame_off=+0, body @ $D4E7)
; ============================================================
  $D4E7  3C                         PUSH_quick   ; inline operand = 12
  $D4E8  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $D4EC  8C F7 77                   LOADR_imm2             $77F7
  $D4EF  BB                         ADD
  $D4F0  D3                         BYTE_DEREF
  $D4F1  50                         LOADR_qimm   ; inline operand = 0
  $D4F2  C8                         UCMPGT
  $D4F3  D8 FA D4                   JUMPF_abs              $D4FA
  $D4F6  41                         LOADL_qimm   ; inline operand = 1
  $D4F7  D6 FB D4                   JUMP_abs               $D4FB
 >$D4FA  40                         LOADL_qimm   ; inline operand = 0
 >$D4FB  CF                         RETURN

; ============================================================
; sub $D4FC   (frame_off=-2, body @ $D501)
; ============================================================
  $D501  0C                         LOADL_quick   ; inline operand = 12
  $D502  72                         ADD_qimm   ; inline operand = 2
  $D503  B0                         DEREF
  $D504  2B                         STORE_quick   ; inline operand = 11
  $D505  0B                         LOADL_quick   ; inline operand = 11
  $D506  D7 0B D5                   JUMPT_abs              $D50B
  $D509  40                         LOADL_qimm   ; inline operand = 0
  $D50A  CF                         RETURN
 >$D50B  0C                         LOADL_quick   ; inline operand = 12
  $D50C  B0                         DEREF
  $D50D  B3                         PUSHL
  $D50E  0B                         LOADL_quick   ; inline operand = 11
  $D50F  72                         ADD_qimm   ; inline operand = 2
  $D510  B0                         DEREF
  $D511  B4                         POPR
  $D512  C0                         CMPEQ
  $D513  D8 22 D5                   JUMPF_abs              $D522
  $D516  3B                         PUSH_quick   ; inline operand = 11
  $D517  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $D51B  D7 22 D5                   JUMPT_abs              $D522
  $D51E  41                         LOADL_qimm   ; inline operand = 1
  $D51F  D6 23 D5                   JUMP_abs               $D523
 >$D522  40                         LOADL_qimm   ; inline operand = 0
 >$D523  CF                         RETURN

; ============================================================
; sub $D524   (frame_off=+0, body @ $D529)
; ============================================================
  $D529  0C                         LOADL_quick   ; inline operand = 12
  $D52A  7A                         ADD_qimm   ; inline operand = 10
  $D52B  B0                         DEREF
  $D52C  B3                         PUSHL
  $D52D  3D                         PUSH_quick   ; inline operand = 13
  $D52E  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $D532  B3                         PUSHL
  $D533  41                         LOADL_qimm   ; inline operand = 1
  $D534  B4                         POPR
  $D535  BD                         LSHIFT
  $D536  B4                         POPR
  $D537  DA                         AND
  $D538  D8 3F D5                   JUMPF_abs              $D53F
  $D53B  41                         LOADL_qimm   ; inline operand = 1
  $D53C  D6 40 D5                   JUMP_abs               $D540
 >$D53F  40                         LOADL_qimm   ; inline operand = 0
 >$D540  CF                         RETURN

; ============================================================
; sub $D541   (frame_off=+0, body @ $D546)
; ============================================================
  $D546  0C                         LOADL_quick   ; inline operand = 12
  $D547  72                         ADD_qimm   ; inline operand = 2
  $D548  D3                         BYTE_DEREF
  $D549  51                         LOADR_qimm   ; inline operand = 1
  $D54A  DA                         AND
  $D54B  D8 52 D5                   JUMPF_abs              $D552
  $D54E  41                         LOADL_qimm   ; inline operand = 1
  $D54F  D6 53 D5                   JUMP_abs               $D553
 >$D552  40                         LOADL_qimm   ; inline operand = 0
 >$D553  CF                         RETURN

; ============================================================
; sub $D554   (frame_off=+0, body @ $D559)
; ============================================================
  $D559  0C                         LOADL_quick   ; inline operand = 12
  $D55A  8F 10                      BYTE_ADD_imm1          +16
  $D55C  D3                         BYTE_DEREF
  $D55D  8C 80 00                   LOADR_imm2             $0080
  $D560  DA                         AND
  $D561  D8 68 D5                   JUMPF_abs              $D568
  $D564  41                         LOADL_qimm   ; inline operand = 1
  $D565  D6 69 D5                   JUMP_abs               $D569
 >$D568  40                         LOADL_qimm   ; inline operand = 0
 >$D569  CF                         RETURN

; ============================================================
; sub $D56A   (frame_off=-2, body @ $D56F)
; ============================================================
  $D56F  0D                         LOADL_quick   ; inline operand = 13
  $D570  72                         ADD_qimm   ; inline operand = 2
  $D571  D6 7D D5                   JUMP_abs               $D57D
 >$D574  0B                         LOADL_quick   ; inline operand = 11
  $D575  1C                         LOADR_quick   ; inline operand = 12
  $D576  C0                         CMPEQ
  $D577  D8 7C D5                   JUMPF_abs              $D57C
  $D57A  41                         LOADL_qimm   ; inline operand = 1
  $D57B  CF                         RETURN
 >$D57C  0B                         LOADL_quick   ; inline operand = 11
 >$D57D  B0                         DEREF
  $D57E  2B                         STORE_quick   ; inline operand = 11
  $D57F  0B                         LOADL_quick   ; inline operand = 11
  $D580  D7 74 D5                   JUMPT_abs              $D574
  $D583  40                         LOADL_qimm   ; inline operand = 0
  $D584  CF                         RETURN

; ============================================================
; sub $D585   (frame_off=+0, body @ $D58A)
; ============================================================
  $D58A  3D                         PUSH_quick   ; inline operand = 13
  $D58B  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $D58F  B3                         PUSHL
  $D590  3C                         PUSH_quick   ; inline operand = 12
  $D591  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $D595  B4                         POPR
  $D596  C0                         CMPEQ
  $D597  D8 9E D5                   JUMPF_abs              $D59E
  $D59A  41                         LOADL_qimm   ; inline operand = 1
  $D59B  D6 9F D5                   JUMP_abs               $D59F
 >$D59E  40                         LOADL_qimm   ; inline operand = 0
 >$D59F  CF                         RETURN

; ============================================================
; sub $D5A0   (frame_off=+0, body @ $D5A5)
; ============================================================
  $D5A5  3C                         PUSH_quick   ; inline operand = 12
  $D5A6  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $D5AA  D7 B1 D5                   JUMPT_abs              $D5B1
  $D5AD  41                         LOADL_qimm   ; inline operand = 1
  $D5AE  D6 B2 D5                   JUMP_abs               $D5B2
 >$D5B1  40                         LOADL_qimm   ; inline operand = 0
 >$D5B2  CF                         RETURN

; ============================================================
; sub $D5B3   (frame_off=-2, body @ $D5B8)
; ============================================================
  $D5B8  3C                         PUSH_quick   ; inline operand = 12
  $D5B9  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $D5BD  2B                         STORE_quick   ; inline operand = 11
  $D5BE  0B                         LOADL_quick   ; inline operand = 11
  $D5BF  D8 CF D5                   JUMPF_abs              $D5CF
  $D5C2  0B                         LOADL_quick   ; inline operand = 11
  $D5C3  B0                         DEREF
  $D5C4  1C                         LOADR_quick   ; inline operand = 12
  $D5C5  C0                         CMPEQ
  $D5C6  D8 CD D5                   JUMPF_abs              $D5CD
  $D5C9  41                         LOADL_qimm   ; inline operand = 1
  $D5CA  D6 CE D5                   JUMP_abs               $D5CE
 >$D5CD  40                         LOADL_qimm   ; inline operand = 0
 >$D5CE  CF                         RETURN
 >$D5CF  40                         LOADL_qimm   ; inline operand = 0
  $D5D0  CF                         RETURN

