VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 0
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 0: found 66 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-78, body @ $A008)
; ============================================================
  $A008  0E                         LOADL_quick   ; inline operand = 14
  $A009  57                         LOADR_qimm   ; inline operand = 7
  $A00A  DA                         AND
  $A00B  85 BD                      STORE_near             $BD
  $A00D  0E                         LOADL_quick   ; inline operand = 14
  $A00E  8B 18                      BYTE_LOADR_imm1        +24
  $A010  DA                         AND
  $A011  53                         LOADR_qimm   ; inline operand = 3
  $A012  BE                         URSHIFT
  $A013  85 BB                      STORE_near             $BB
  $A015  0E                         LOADL_quick   ; inline operand = 14
  $A016  8B 60                      BYTE_LOADR_imm1        +96
  $A018  DA                         AND
  $A019  55                         LOADR_qimm   ; inline operand = 5
  $A01A  BE                         URSHIFT
  $A01B  85 B9                      STORE_near             $B9
  $A01D  0E                         LOADL_quick   ; inline operand = 14
  $A01E  8C 80 01                   LOADR_imm2             $0180
  $A021  DA                         AND
  $A022  57                         LOADR_qimm   ; inline operand = 7
  $A023  BE                         URSHIFT
  $A024  85 B3                      STORE_near             $B3
  $A026  0E                         LOADL_quick   ; inline operand = 14
  $A027  8C 00 06                   LOADR_imm2             $0600
  $A02A  DA                         AND
  $A02B  59                         LOADR_qimm   ; inline operand = 9
  $A02C  BE                         URSHIFT
  $A02D  85 B5                      STORE_near             $B5
  $A02F  0E                         LOADL_quick   ; inline operand = 14
  $A030  8C 00 18                   LOADR_imm2             $1800
  $A033  DA                         AND
  $A034  5B                         LOADR_qimm   ; inline operand = 11
  $A035  BE                         URSHIFT
  $A036  85 B7                      STORE_near             $B7
  $A038  40                         LOADL_qimm   ; inline operand = 0
  $A039  A2 C3 FF                   BYTE_STORE_far         $FFC3
  $A03C  D6 C8 A0                   JUMP_abs               $A0C8
 >$A03F  6F                         PUSH_qimm   ; inline operand = 15
  $A040  DE E2 FF                   LEAL_far               $FFE2
  $A043  B3                         PUSHL
  $A044  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A047  D8 4E A0                   JUMPF_abs              $A04E
  $A04A  4F                         LOADL_qimm   ; inline operand = 15
  $A04B  D6 4F A0                   JUMP_abs               $A04F
 >$A04E  40                         LOADL_qimm   ; inline operand = 0
 >$A04F  B4                         POPR
  $A050  BB                         ADD
  $A051  B3                         PUSHL
  $A052  81 BD                      LOADL_near             $BD
  $A054  8B 3C                      BYTE_LOADR_imm1        +60
  $A056  B5                         MULT
  $A057  B3                         PUSHL
  $A058  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A05B  D8 63 A0                   JUMPF_abs              $A063
  $A05E  81 B9                      LOADL_near             $B9
  $A060  D6 65 A0                   JUMP_abs               $A065
 >$A063  81 BB                      LOADL_near             $BB
 >$A065  5F                         LOADR_qimm   ; inline operand = 15
  $A066  B5                         MULT
  $A067  B3                         PUSHL
  $A068  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A06B  8C E0 01                   LOADR_imm2             $01E0
  $A06E  B5                         MULT
  $A06F  B4                         POPR
  $A070  BB                         ADD
  $A071  B4                         POPR
  $A072  BB                         ADD
  $A073  8C 04 AF                   LOADR_imm2             $AF04
  $A076  BB                         ADD
  $A077  B3                         PUSHL
  $A078  8E F7 00                   PUSH_imm2              $00F7
  $A07B  62                         PUSH_qimm   ; inline operand = 2
  $A07C  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A080  6F                         PUSH_qimm   ; inline operand = 15
  $A081  DE C4 FF                   LEAL_far               $FFC4
  $A084  B3                         PUSHL
  $A085  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A088  D8 8F A0                   JUMPF_abs              $A08F
  $A08B  4F                         LOADL_qimm   ; inline operand = 15
  $A08C  D6 90 A0                   JUMP_abs               $A090
 >$A08F  40                         LOADL_qimm   ; inline operand = 0
 >$A090  B4                         POPR
  $A091  BB                         ADD
  $A092  B3                         PUSHL
  $A093  81 BD                      LOADL_near             $BD
  $A095  8B 3C                      BYTE_LOADR_imm1        +60
  $A097  B5                         MULT
  $A098  B3                         PUSHL
  $A099  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A09C  D8 A4 A0                   JUMPF_abs              $A0A4
  $A09F  81 B9                      LOADL_near             $B9
  $A0A1  D6 A6 A0                   JUMP_abs               $A0A6
 >$A0A4  81 BB                      LOADL_near             $BB
 >$A0A6  5F                         LOADR_qimm   ; inline operand = 15
  $A0A7  B5                         MULT
  $A0A8  B3                         PUSHL
  $A0A9  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A0AC  8C E0 01                   LOADR_imm2             $01E0
  $A0AF  B5                         MULT
  $A0B0  B4                         POPR
  $A0B1  BB                         ADD
  $A0B2  B4                         POPR
  $A0B3  BB                         ADD
  $A0B4  8C C4 B2                   LOADR_imm2             $B2C4
  $A0B7  BB                         ADD
  $A0B8  B3                         PUSHL
  $A0B9  8E F7 00                   PUSH_imm2              $00F7
  $A0BC  62                         PUSH_qimm   ; inline operand = 2
  $A0BD  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A0C1  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A0C4  D0                         INC
  $A0C5  A2 C3 FF                   BYTE_STORE_far         $FFC3
 >$A0C8  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A0CB  52                         LOADR_qimm   ; inline operand = 2
  $A0CC  C2                         SCMPLT
  $A0CD  D7 3F A0                   JUMPT_abs              $A03F
  $A0D0  40                         LOADL_qimm   ; inline operand = 0
  $A0D1  A2 C3 FF                   BYTE_STORE_far         $FFC3
  $A0D4  D6 31 A2                   JUMP_abs               $A231
 >$A0D7  81 BD                      LOADL_near             $BD
  $A0D9  54                         LOADR_qimm   ; inline operand = 4
  $A0DA  C0                         CMPEQ
  $A0DB  D8 E6 A0                   JUMPF_abs              $A0E6
  $A0DE  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A0E1  52                         LOADR_qimm   ; inline operand = 2
  $A0E2  C0                         CMPEQ
  $A0E3  D7 EA A0                   JUMPT_abs              $A0EA
 >$A0E6  40                         LOADL_qimm   ; inline operand = 0
  $A0E7  D6 EB A0                   JUMP_abs               $A0EB
 >$A0EA  41                         LOADL_qimm   ; inline operand = 1
 >$A0EB  A2 B2 FF                   BYTE_STORE_far         $FFB2
  $A0EE  81 BD                      LOADL_near             $BD
  $A0F0  56                         LOADR_qimm   ; inline operand = 6
  $A0F1  B5                         MULT
  $A0F2  B3                         PUSHL
  $A0F3  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A0F6  D2                         LSHIFT1
  $A0F7  B4                         POPR
  $A0F8  BB                         ADD
  $A0F9  8C EF DD                   LOADR_imm2             $DDEF
  $A0FC  BB                         ADD
  $A0FD  B0                         DEREF
  $A0FE  85 C1                      STORE_near             $C1
  $A100  81 BD                      LOADL_near             $BD
  $A102  56                         LOADR_qimm   ; inline operand = 6
  $A103  B5                         MULT
  $A104  B3                         PUSHL
  $A105  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A108  B4                         POPR
  $A109  BB                         ADD
  $A10A  8C 1F DE                   LOADR_imm2             $DE1F
  $A10D  BB                         ADD
  $A10E  D3                         BYTE_DEREF
  $A10F  A2 C0 FF                   BYTE_STORE_far         $FFC0
  $A112  81 BD                      LOADL_near             $BD
  $A114  56                         LOADR_qimm   ; inline operand = 6
  $A115  B5                         MULT
  $A116  B3                         PUSHL
  $A117  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A11A  B4                         POPR
  $A11B  BB                         ADD
  $A11C  8C 22 DE                   LOADR_imm2             $DE22
  $A11F  BB                         ADD
  $A120  D3                         BYTE_DEREF
  $A121  A2 BF FF                   BYTE_STORE_far         $FFBF
  $A124  A0 B2 FF                   BYTE_LOADL_far         $FFB2
  $A127  D8 32 A1                   JUMPF_abs              $A132
  $A12A  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A12D  52                         LOADR_qimm   ; inline operand = 2
  $A12E  B6                         SDIV
  $A12F  D6 35 A1                   JUMP_abs               $A135
 >$A132  A0 BF FF                   BYTE_LOADL_far         $FFBF
 >$A135  B3                         PUSHL
  $A136  DE EC FF                   LEAL_far               $FFEC
  $A139  B3                         PUSHL
  $A13A  A0 C0 FF                   BYTE_LOADL_far         $FFC0
  $A13D  B3                         PUSHL
  $A13E  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A141  55                         LOADR_qimm   ; inline operand = 5
  $A142  B5                         MULT
  $A143  B4                         POPR
  $A144  BB                         ADD
  $A145  B4                         POPR
  $A146  BB                         ADD
  $A147  B3                         PUSHL
  $A148  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A14B  B3                         PUSHL
  $A14C  DE B3 FF                   LEAL_far               $FFB3
  $A14F  B3                         PUSHL
  $A150  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A153  D2                         LSHIFT1
  $A154  B4                         POPR
  $A155  BB                         ADD
  $A156  B0                         DEREF
  $A157  B4                         POPR
  $A158  B5                         MULT
  $A159  D2                         LSHIFT1
  $A15A  83 C1                      LOADR_near             $C1
  $A15C  BB                         ADD
  $A15D  B3                         PUSHL
  $A15E  8E F7 00                   PUSH_imm2              $00F7
  $A161  62                         PUSH_qimm   ; inline operand = 2
  $A162  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A166  A0 B2 FF                   BYTE_LOADL_far         $FFB2
  $A169  D8 74 A1                   JUMPF_abs              $A174
  $A16C  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A16F  52                         LOADR_qimm   ; inline operand = 2
  $A170  B6                         SDIV
  $A171  D6 77 A1                   JUMP_abs               $A177
 >$A174  A0 BF FF                   BYTE_LOADL_far         $FFBF
 >$A177  B3                         PUSHL
  $A178  DE CE FF                   LEAL_far               $FFCE
  $A17B  B3                         PUSHL
  $A17C  A0 C0 FF                   BYTE_LOADL_far         $FFC0
  $A17F  B3                         PUSHL
  $A180  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A183  55                         LOADR_qimm   ; inline operand = 5
  $A184  B5                         MULT
  $A185  B4                         POPR
  $A186  BB                         ADD
  $A187  B4                         POPR
  $A188  BB                         ADD
  $A189  B3                         PUSHL
  $A18A  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A18D  B3                         PUSHL
  $A18E  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A191  B3                         PUSHL
  $A192  DE B3 FF                   LEAL_far               $FFB3
  $A195  B3                         PUSHL
  $A196  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A199  D2                         LSHIFT1
  $A19A  B4                         POPR
  $A19B  BB                         ADD
  $A19C  B0                         DEREF
  $A19D  B4                         POPR
  $A19E  B5                         MULT
  $A19F  D2                         LSHIFT1
  $A1A0  B4                         POPR
  $A1A1  BB                         ADD
  $A1A2  83 C1                      LOADR_near             $C1
  $A1A4  BB                         ADD
  $A1A5  B3                         PUSHL
  $A1A6  8E F7 00                   PUSH_imm2              $00F7
  $A1A9  62                         PUSH_qimm   ; inline operand = 2
  $A1AA  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A1AE  A0 B2 FF                   BYTE_LOADL_far         $FFB2
  $A1B1  D8 2A A2                   JUMPF_abs              $A22A
  $A1B4  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A1B7  52                         LOADR_qimm   ; inline operand = 2
  $A1B8  B6                         SDIV
  $A1B9  B3                         PUSHL
  $A1BA  DE EC FF                   LEAL_far               $FFEC
  $A1BD  B3                         PUSHL
  $A1BE  A0 C0 FF                   BYTE_LOADL_far         $FFC0
  $A1C1  B3                         PUSHL
  $A1C2  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A1C5  D0                         INC
  $A1C6  55                         LOADR_qimm   ; inline operand = 5
  $A1C7  B5                         MULT
  $A1C8  B4                         POPR
  $A1C9  BB                         ADD
  $A1CA  B4                         POPR
  $A1CB  BB                         ADD
  $A1CC  B3                         PUSHL
  $A1CD  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A1D0  B3                         PUSHL
  $A1D1  DE B3 FF                   LEAL_far               $FFB3
  $A1D4  B3                         PUSHL
  $A1D5  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A1D8  D2                         LSHIFT1
  $A1D9  B4                         POPR
  $A1DA  BB                         ADD
  $A1DB  B0                         DEREF
  $A1DC  B4                         POPR
  $A1DD  B5                         MULT
  $A1DE  D2                         LSHIFT1
  $A1DF  83 C1                      LOADR_near             $C1
  $A1E1  BB                         ADD
  $A1E2  74                         ADD_qimm   ; inline operand = 4
  $A1E3  B3                         PUSHL
  $A1E4  8E F7 00                   PUSH_imm2              $00F7
  $A1E7  62                         PUSH_qimm   ; inline operand = 2
  $A1E8  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A1EC  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A1EF  52                         LOADR_qimm   ; inline operand = 2
  $A1F0  B6                         SDIV
  $A1F1  B3                         PUSHL
  $A1F2  DE CE FF                   LEAL_far               $FFCE
  $A1F5  B3                         PUSHL
  $A1F6  A0 C0 FF                   BYTE_LOADL_far         $FFC0
  $A1F9  B3                         PUSHL
  $A1FA  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A1FD  D0                         INC
  $A1FE  55                         LOADR_qimm   ; inline operand = 5
  $A1FF  B5                         MULT
  $A200  B4                         POPR
  $A201  BB                         ADD
  $A202  B4                         POPR
  $A203  BB                         ADD
  $A204  B3                         PUSHL
  $A205  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A208  B3                         PUSHL
  $A209  A0 BF FF                   BYTE_LOADL_far         $FFBF
  $A20C  B3                         PUSHL
  $A20D  DE B3 FF                   LEAL_far               $FFB3
  $A210  B3                         PUSHL
  $A211  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A214  D2                         LSHIFT1
  $A215  B4                         POPR
  $A216  BB                         ADD
  $A217  B0                         DEREF
  $A218  B4                         POPR
  $A219  B5                         MULT
  $A21A  D2                         LSHIFT1
  $A21B  B4                         POPR
  $A21C  BB                         ADD
  $A21D  83 C1                      LOADR_near             $C1
  $A21F  BB                         ADD
  $A220  74                         ADD_qimm   ; inline operand = 4
  $A221  B3                         PUSHL
  $A222  8E F7 00                   PUSH_imm2              $00F7
  $A225  62                         PUSH_qimm   ; inline operand = 2
  $A226  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
 >$A22A  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A22D  D0                         INC
  $A22E  A2 C3 FF                   BYTE_STORE_far         $FFC3
 >$A231  A0 C3 FF                   BYTE_LOADL_far         $FFC3
  $A234  53                         LOADR_qimm   ; inline operand = 3
  $A235  C2                         SCMPLT
  $A236  D7 D7 A0                   JUMPT_abs              $A0D7
  $A239  8E E0 00                   PUSH_imm2              $00E0
  $A23C  DE C4 FF                   LEAL_far               $FFC4
  $A23F  B3                         PUSHL
  $A240  DE E2 FF                   LEAL_far               $FFE2
  $A243  B3                         PUSHL
  $A244  66                         PUSH_qimm   ; inline operand = 6
  $A245  65                         PUSH_qimm   ; inline operand = 5
  $A246  3D                         PUSH_quick   ; inline operand = 13
  $A247  3C                         PUSH_quick   ; inline operand = 12
  $A248  68                         PUSH_qimm   ; inline operand = 8
  $A249  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A24D  CF                         RETURN

; ============================================================
; sub $A24E   (frame_off=+0, body @ $A253)
; ============================================================
  $A253  0E                         LOADL_quick   ; inline operand = 14
  $A254  8C 00 80                   LOADR_imm2             $8000
  $A257  DA                         AND
  $A258  D8 65 A2                   JUMPF_abs              $A265
  $A25B  3E                         PUSH_quick   ; inline operand = 14
  $A25C  3D                         PUSH_quick   ; inline operand = 13
  $A25D  3C                         PUSH_quick   ; inline operand = 12
  $A25E  E9 03 A0 06                CALL_abs_imm1          $A003 (draw_face_metasprite) {bytecode}, $06
  $A262  D6 EB A2                   JUMP_abs               $A2EB
 >$A265  0E                         LOADL_quick   ; inline operand = 14
  $A266  8C 88 00                   LOADR_imm2             $0088
  $A269  C7                         UCMPLE
  $A26A  D8 90 A2                   JUMPF_abs              $A290
  $A26D  8E F6 00                   PUSH_imm2              $00F6
  $A270  0E                         LOADL_quick   ; inline operand = 14
  $A271  D1                         DEC
  $A272  8B 1E                      BYTE_LOADR_imm1        +30
  $A274  B5                         MULT
  $A275  8C F4 AF                   LOADR_imm2             $AFF4
  $A278  BB                         ADD
  $A279  B3                         PUSHL
  $A27A  0E                         LOADL_quick   ; inline operand = 14
  $A27B  D1                         DEC
  $A27C  8B 1E                      BYTE_LOADR_imm1        +30
  $A27E  B5                         MULT
  $A27F  8C 04 A0                   LOADR_imm2             $A004
  $A282  BB                         ADD
  $A283  B3                         PUSHL
  $A284  66                         PUSH_qimm   ; inline operand = 6
  $A285  65                         PUSH_qimm   ; inline operand = 5
  $A286  3D                         PUSH_quick   ; inline operand = 13
  $A287  3C                         PUSH_quick   ; inline operand = 12
  $A288  68                         PUSH_qimm   ; inline operand = 8
  $A289  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A28D  D6 EB A2                   JUMP_abs               $A2EB
 >$A290  0E                         LOADL_quick   ; inline operand = 14
  $A291  8C C8 00                   LOADR_imm2             $00C8
  $A294  C7                         UCMPLE
  $A295  D8 BF A2                   JUMPF_abs              $A2BF
  $A298  8E F7 00                   PUSH_imm2              $00F7
  $A29B  0E                         LOADL_quick   ; inline operand = 14
  $A29C  90 77 FF                   ADD_imm2               $FF77
  $A29F  8B 1E                      BYTE_LOADR_imm1        +30
  $A2A1  B5                         MULT
  $A2A2  8C 84 A7                   LOADR_imm2             $A784 (dismiss_officer)
  $A2A5  BB                         ADD
  $A2A6  B3                         PUSHL
  $A2A7  0E                         LOADL_quick   ; inline operand = 14
  $A2A8  90 77 FF                   ADD_imm2               $FF77
  $A2AB  8B 1E                      BYTE_LOADR_imm1        +30
  $A2AD  B5                         MULT
  $A2AE  8C 04 A0                   LOADR_imm2             $A004
  $A2B1  BB                         ADD
  $A2B2  B3                         PUSHL
  $A2B3  66                         PUSH_qimm   ; inline operand = 6
  $A2B4  65                         PUSH_qimm   ; inline operand = 5
  $A2B5  3D                         PUSH_quick   ; inline operand = 13
  $A2B6  3C                         PUSH_quick   ; inline operand = 12
  $A2B7  68                         PUSH_qimm   ; inline operand = 8
  $A2B8  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A2BC  D6 EB A2                   JUMP_abs               $A2EB
 >$A2BF  0E                         LOADL_quick   ; inline operand = 14
  $A2C0  8C E4 00                   LOADR_imm2             $00E4
  $A2C3  C7                         UCMPLE
  $A2C4  D8 EB A2                   JUMPF_abs              $A2EB
  $A2C7  8E F7 00                   PUSH_imm2              $00F7
  $A2CA  0E                         LOADL_quick   ; inline operand = 14
  $A2CB  90 37 FF                   ADD_imm2               $FF37
  $A2CE  8B 1E                      BYTE_LOADR_imm1        +30
  $A2D0  B5                         MULT
  $A2D1  8C 14 BC                   LOADR_imm2             $BC14
  $A2D4  BB                         ADD
  $A2D5  B3                         PUSHL
  $A2D6  0E                         LOADL_quick   ; inline operand = 14
  $A2D7  90 37 FF                   ADD_imm2               $FF37
  $A2DA  8B 1E                      BYTE_LOADR_imm1        +30
  $A2DC  B5                         MULT
  $A2DD  8C CC B8                   LOADR_imm2             $B8CC
  $A2E0  BB                         ADD
  $A2E1  B3                         PUSHL
  $A2E2  66                         PUSH_qimm   ; inline operand = 6
  $A2E3  65                         PUSH_qimm   ; inline operand = 5
  $A2E4  3D                         PUSH_quick   ; inline operand = 13
  $A2E5  3C                         PUSH_quick   ; inline operand = 12
  $A2E6  68                         PUSH_qimm   ; inline operand = 8
  $A2E7  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
 >$A2EB  CF                         RETURN

; ============================================================
; sub $A2EC   (frame_off=-3, body @ $A2F1)
; ============================================================
  $A2F1  40                         LOADL_qimm   ; inline operand = 0
  $A2F2  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $A2F5  A8 5E 78                   STORE_abs              $785E (sel_cursor)
  $A2F8  40                         LOADL_qimm   ; inline operand = 0
  $A2F9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A2FC  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A2FF  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A302  41                         LOADL_qimm   ; inline operand = 1
  $A303  2B                         STORE_quick   ; inline operand = 11
  $A304  D6 65 A3                   JUMP_abs               $A365
 >$A307  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A30A  7F                         ADD_qimm   ; inline operand = 15
  $A30B  D3                         BYTE_DEREF
  $A30C  8C FF 00                   LOADR_imm2             $00FF
  $A30F  C1                         CMPNE
  $A310  D8 5A A3                   JUMPF_abs              $A35A
  $A313  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A316  8F 10                      BYTE_ADD_imm1          +16
  $A318  D3                         BYTE_DEREF
  $A319  8B 10                      BYTE_LOADR_imm1        +16
  $A31B  DA                         AND
  $A31C  D8 4E A3                   JUMPF_abs              $A34E
  $A31F  AC E4 D1                   CALL_abs               $D1E4 (play_current_record_theme) {bytecode}
  $A322  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A325  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $A328  41                         LOADL_qimm   ; inline operand = 1
  $A329  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A32C  6E                         PUSH_qimm   ; inline operand = 14
  $A32D  66                         PUSH_qimm   ; inline operand = 6
  $A32E  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A332  8E 9A BD                   PUSH_imm2              $BD9A (msg_now_resume_fighting)
  $A335  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A339  8D 10                      BYTE_PUSH_imm1         +16
  $A33B  68                         PUSH_qimm   ; inline operand = 8
  $A33C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A340  3B                         PUSH_quick   ; inline operand = 11
  $A341  8E AE BD                   PUSH_imm2              $BDAE (msg_in_province)
  $A344  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A348  AC B4 E0                   CALL_abs               $E0B4 (os_enter_mode_232) {bytecode}
  $A34B  D6 5A A3                   JUMP_abs               $A35A
 >$A34E  8D 10                      BYTE_PUSH_imm1         +16
  $A350  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A353  8F 10                      BYTE_ADD_imm1          +16
  $A355  B4                         POPR
  $A356  B3                         PUSHL
  $A357  D3                         BYTE_DEREF
  $A358  DB                         OR
  $A359  D4                         BYTE_POPSTORE
 >$A35A  A4 F2 7B                   LOADL_abs              $7BF2 (work_record)
  $A35D  8F 19                      BYTE_ADD_imm1          +25
  $A35F  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A362  0B                         LOADL_quick   ; inline operand = 11
  $A363  D0                         INC
  $A364  2B                         STORE_quick   ; inline operand = 11
 >$A365  0B                         LOADL_quick   ; inline operand = 11
  $A366  8B 2A                      BYTE_LOADR_imm1        +42
  $A368  C6                         UCMPLT
  $A369  D7 07 A3                   JUMPT_abs              $A307
  $A36C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A36F  D8 8A A3                   JUMPF_abs              $A38A
  $A372  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $A375  62                         PUSH_qimm   ; inline operand = 2
  $A376  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $A37A  61                         PUSH_qimm   ; inline operand = 1
  $A37B  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $A37F  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A382  5F                         LOADR_qimm   ; inline operand = 15
  $A383  DA                         AND
  $A384  D8 8A A3                   JUMPF_abs              $A38A
  $A387  AC 6B A5                   CALL_abs               $A56B (enter_strategic_map) {bytecode}
 >$A38A  CF                         RETURN

; ============================================================
; sub $A38B   (frame_off=+0, body @ $A390)
; ============================================================
  $A390  40                         LOADL_qimm   ; inline operand = 0
  $A391  A8 8C 7C                   STORE_abs              $7C8C (cursor_x_save)
  $A394  40                         LOADL_qimm   ; inline operand = 0
  $A395  A8 8E 7C                   STORE_abs              $7C8E
  $A398  40                         LOADL_qimm   ; inline operand = 0
  $A399  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $A39C  89 1F                      BYTE_LOADL_imm1        +31
  $A39E  A8 92 7C                   STORE_abs              $7C92 (cursor_x_max)
  $A3A1  40                         LOADL_qimm   ; inline operand = 0
  $A3A2  A9 94 7C                   BYTE_STORE_abs         $7C94
  $A3A5  8A A3 01                   LOADL_imm2             $01A3
  $A3A8  A8 95 7C                   STORE_abs              $7C95
  $A3AB  61                         PUSH_qimm   ; inline operand = 1
  $A3AC  60                         PUSH_qimm   ; inline operand = 0
  $A3AD  61                         PUSH_qimm   ; inline operand = 1
  $A3AE  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A3B2  60                         PUSH_qimm   ; inline operand = 0
  $A3B3  60                         PUSH_qimm   ; inline operand = 0
  $A3B4  60                         PUSH_qimm   ; inline operand = 0
  $A3B5  66                         PUSH_qimm   ; inline operand = 6
  $A3B6  E9 E6 EE 08                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $08
  $A3BA  8E BE BD                   PUSH_imm2              $BDBE
  $A3BD  65                         PUSH_qimm   ; inline operand = 5
  $A3BE  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $A3C2  60                         PUSH_qimm   ; inline operand = 0
  $A3C3  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $A3C7  40                         LOADL_qimm   ; inline operand = 0
  $A3C8  A9 15 79                   BYTE_STORE_abs         $7915 (war_gauge_level)
  $A3CB  40                         LOADL_qimm   ; inline operand = 0
  $A3CC  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $A3CF  41                         LOADL_qimm   ; inline operand = 1
  $A3D0  A9 21 79                   BYTE_STORE_abs         $7921
  $A3D3  40                         LOADL_qimm   ; inline operand = 0
  $A3D4  A9 22 79                   BYTE_STORE_abs         $7922 (roster_scroll)
  $A3D7  40                         LOADL_qimm   ; inline operand = 0
  $A3D8  A8 23 79                   STORE_abs              $7923
  $A3DB  8A FF 00                   LOADL_imm2             $00FF
  $A3DE  A9 25 79                   BYTE_STORE_abs         $7925 (roster_cursor)
  $A3E1  40                         LOADL_qimm   ; inline operand = 0
  $A3E2  A8 F2 7B                   STORE_abs              $7BF2 (work_record)
  $A3E5  8A FF 00                   LOADL_imm2             $00FF
  $A3E8  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (battle_outcome)
  $A3EB  40                         LOADL_qimm   ; inline operand = 0
  $A3EC  A9 20 79                   BYTE_STORE_abs         $7920 (open_window_count)
  $A3EF  40                         LOADL_qimm   ; inline operand = 0
  $A3F0  A9 8A 7C                   BYTE_STORE_abs         $7C8A
  $A3F3  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A3F6  40                         LOADL_qimm   ; inline operand = 0
  $A3F7  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $A3FA  8A FF 00                   LOADL_imm2             $00FF
  $A3FD  A9 89 7C                   BYTE_STORE_abs         $7C89
  $A400  CF                         RETURN

; ============================================================
; sub $A401   (frame_off=+0, body @ $A406)
; ============================================================
  $A406  A5 60 7C                   BYTE_LOADL_abs         $7C60 (boot_mode)
  $A409  D7 12 A4                   JUMPT_abs              $A412
  $A40C  AC 6B A5                   CALL_abs               $A56B (enter_strategic_map) {bytecode}
  $A40F  D6 2B A4                   JUMP_abs               $A42B
 >$A412  A5 60 7C                   BYTE_LOADL_abs         $7C60 (boot_mode)
  $A415  51                         LOADR_qimm   ; inline operand = 1
  $A416  C0                         CMPEQ
  $A417  D8 20 A4                   JUMPF_abs              $A420
  $A41A  AC EC A2                   CALL_abs               $A2EC (intro_check_player_provinces) {bytecode}
  $A41D  D6 2B A4                   JUMP_abs               $A42B
 >$A420  A5 60 7C                   BYTE_LOADL_abs         $7C60 (boot_mode)
  $A423  52                         LOADR_qimm   ; inline operand = 2
  $A424  C0                         CMPEQ
  $A425  D8 2B A4                   JUMPF_abs              $A42B
  $A428  AC 8B A3                   CALL_abs               $A38B (init_ui_and_map_state) {bytecode}
 >$A42B  CF                         RETURN

; ============================================================
; sub $A42C   (frame_off=-8, body @ $A431)
; ============================================================
  $A431  D6 37 A4                   JUMP_abs               $A437
 >$A434  AC FD AB                   CALL_abs               $ABFD (close_window) {bytecode}
 >$A437  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $A43A  D7 34 A4                   JUMPT_abs              $A434
  $A43D  60                         PUSH_qimm   ; inline operand = 0
  $A43E  3C                         PUSH_quick   ; inline operand = 12
  $A43F  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $A443  2B                         STORE_quick   ; inline operand = 11
  $A444  61                         PUSH_qimm   ; inline operand = 1
  $A445  3C                         PUSH_quick   ; inline operand = 12
  $A446  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $A44A  2A                         STORE_quick   ; inline operand = 10
  $A44B  0C                         LOADL_quick   ; inline operand = 12
  $A44C  7E                         ADD_qimm   ; inline operand = 14
  $A44D  D3                         BYTE_DEREF
  $A44E  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A451  8C FF 00                   LOADR_imm2             $00FF
  $A454  C0                         CMPEQ
  $A455  D8 5E A4                   JUMPF_abs              $A45E
  $A458  68                         PUSH_qimm   ; inline operand = 8
  $A459  8D 38                      BYTE_PUSH_imm1         +56
  $A45B  D6 83 A4                   JUMP_abs               $A483
 >$A45E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A461  8C 0A 60                   LOADR_imm2             $600A
  $A464  BB                         ADD
  $A465  D3                         BYTE_DEREF
  $A466  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A469  5F                         LOADR_qimm   ; inline operand = 15
  $A46A  DA                         AND
  $A46B  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A46E  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A471  8C C0 00                   LOADR_imm2             $00C0
  $A474  DA                         AND
  $A475  8B 2D                      BYTE_LOADR_imm1        +45
  $A477  DB                         OR
  $A478  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A47B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A47E  B3                         PUSHL
  $A47F  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A482  B3                         PUSHL
 >$A483  61                         PUSH_qimm   ; inline operand = 1
  $A484  61                         PUSH_qimm   ; inline operand = 1
  $A485  3A                         PUSH_quick   ; inline operand = 10
  $A486  3B                         PUSH_quick   ; inline operand = 11
  $A487  67                         PUSH_qimm   ; inline operand = 7
  $A488  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A48C  CF                         RETURN

; ============================================================
; sub $A48D   (frame_off=-2, body @ $A492)
; ============================================================
  $A492  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A495  2B                         STORE_quick   ; inline operand = 11
 >$A496  3B                         PUSH_quick   ; inline operand = 11
  $A497  E9 2C A4 02                CALL_abs_imm1          $A42C (draw_province_owner_sprite) {bytecode}, $02
  $A49B  0B                         LOADL_quick   ; inline operand = 11
  $A49C  8F 19                      BYTE_ADD_imm1          +25
  $A49E  2B                         STORE_quick   ; inline operand = 11
  $A49F  0B                         LOADL_quick   ; inline operand = 11
  $A4A0  8C F5 77                   LOADR_imm2             $77F5 (free_officer_pool)
  $A4A3  C6                         UCMPLT
  $A4A4  D7 96 A4                   JUMPT_abs              $A496
  $A4A7  CF                         RETURN

; ============================================================
; sub $A4A8   (frame_off=-11, body @ $A4AD)
; ============================================================
  $A4AD  D6 B3 A4                   JUMP_abs               $A4B3
 >$A4B0  AC FD AB                   CALL_abs               $ABFD (close_window) {bytecode}
 >$A4B3  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $A4B6  D7 B0 A4                   JUMPT_abs              $A4B0
  $A4B9  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A4BC  5F                         LOADR_qimm   ; inline operand = 15
  $A4BD  DA                         AND
  $A4BE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A4C1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A4C4  D9 02 00 00 00 D1 A4 01 00 37 A5 4A ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$A4D1 1=>$A537 default=>$A54A
 >$A4D1  40                         LOADL_qimm   ; inline operand = 0
  $A4D2  85 FB                      STORE_near             $FB
  $A4D4  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $A4D7  85 F5                      STORE_near             $F5
  $A4D9  D6 16 A5                   JUMP_abs               $A516
 >$A4DC  60                         PUSH_qimm   ; inline operand = 0
  $A4DD  87 F5                      PUSH_near              $F5
  $A4DF  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $A4E3  D1                         DEC
  $A4E4  85 F9                      STORE_near             $F9
  $A4E6  61                         PUSH_qimm   ; inline operand = 1
  $A4E7  87 F5                      PUSH_near              $F5
  $A4E9  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $A4ED  85 F7                      STORE_near             $F7
  $A4EF  8E F9 00                   PUSH_imm2              $00F9
  $A4F2  81 FB                      LOADL_near             $FB
  $A4F4  8C E5 BE                   LOADR_imm2             $BEE5
  $A4F7  BB                         ADD
  $A4F8  B3                         PUSHL
  $A4F9  81 FB                      LOADL_near             $FB
  $A4FB  8C BC BE                   LOADR_imm2             $BEBC
  $A4FE  BB                         ADD
  $A4FF  B3                         PUSHL
  $A500  61                         PUSH_qimm   ; inline operand = 1
  $A501  61                         PUSH_qimm   ; inline operand = 1
  $A502  87 F7                      PUSH_near              $F7
  $A504  87 F9                      PUSH_near              $F9
  $A506  68                         PUSH_qimm   ; inline operand = 8
  $A507  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A50B  81 F5                      LOADL_near             $F5
  $A50D  8F 19                      BYTE_ADD_imm1          +25
  $A50F  85 F5                      STORE_near             $F5
  $A511  81 FB                      LOADL_near             $FB
  $A513  D0                         INC
  $A514  85 FB                      STORE_near             $FB
 >$A516  81 F5                      LOADL_near             $F5
  $A518  8C F5 77                   LOADR_imm2             $77F5 (free_officer_pool)
  $A51B  C6                         UCMPLT
  $A51C  D7 DC A4                   JUMPT_abs              $A4DC
 >$A51F  AC 8D A4                   CALL_abs               $A48D (draw_all_province_sprites) {bytecode}
  $A522  AC 71 D3                   CALL_abs               $D371 (draw_date_header) {bytecode}
  $A525  8D 10                      BYTE_PUSH_imm1         +16
  $A527  60                         PUSH_qimm   ; inline operand = 0
  $A528  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $A52C  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A52F  8C F0 00                   LOADR_imm2             $00F0
  $A532  DA                         AND
  $A533  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
  $A536  CF                         RETURN
 >$A537  8D 18                      BYTE_PUSH_imm1         +24
  $A539  8D 1C                      BYTE_PUSH_imm1         +28
  $A53B  63                         PUSH_qimm   ; inline operand = 3
  $A53C  62                         PUSH_qimm   ; inline operand = 2
  $A53D  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $A541  4F                         LOADL_qimm   ; inline operand = 15
  $A542  CD                         SWAP
  $A543  A5 81 7C                   BYTE_LOADL_abs         $7C81 (screen_mode)
  $A546  DA                         AND
  $A547  A9 81 7C                   BYTE_STORE_abs         $7C81 (screen_mode)
 >$A54A  8D 10                      BYTE_PUSH_imm1         +16
  $A54C  60                         PUSH_qimm   ; inline operand = 0
  $A54D  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $A551  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $A554  8E F5 00                   PUSH_imm2              $00F5
  $A557  8E FC B5                   PUSH_imm2              $B5FC
  $A55A  8E 04 B4                   PUSH_imm2              $B404
  $A55D  8D 12                      BYTE_PUSH_imm1         +18
  $A55F  8D 1C                      BYTE_PUSH_imm1         +28
  $A561  63                         PUSH_qimm   ; inline operand = 3
  $A562  62                         PUSH_qimm   ; inline operand = 2
  $A563  68                         PUSH_qimm   ; inline operand = 8
  $A564  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A568  D6 1F A5                   JUMP_abs               $A51F

; ============================================================
; sub $A56B   (frame_off=+0, body @ $A570)
; ============================================================
  $A570  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $A573  AC 3B D3                   CALL_abs               $D33B (reset_turn_counters) {bytecode}
  $A576  AC A8 A4                   CALL_abs               $A4A8 (redraw_strategic_map) {bytecode}
  $A579  CF                         RETURN

; ============================================================
; sub $A57A   (frame_off=-1, body @ $A57F)
; ============================================================
  $A57F  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $A582  53                         LOADR_qimm   ; inline operand = 3
  $A583  B8                         UDIV
  $A584  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A587  8E C6 BD                   PUSH_imm2              $BDC6
  $A58A  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A58E  A0 0B 00                   BYTE_LOADL_far         $000B
  $A591  D9 03 00 02 00 A2 A5 03 00 E2 A5 04 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 2=>$A5A2 3=>$A5E2 4=>$A601 default=>$A63C
 >$A5A2  8E F5 00                   PUSH_imm2              $00F5
  $A5A5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5A8  8B 1E                      BYTE_LOADR_imm1        +30
  $A5AA  B5                         MULT
  $A5AB  8C 44 BA                   LOADR_imm2             $BA44
  $A5AE  BB                         ADD
  $A5AF  B3                         PUSHL
  $A5B0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5B3  8B 1E                      BYTE_LOADR_imm1        +30
  $A5B5  B5                         MULT
  $A5B6  8C CC B9                   LOADR_imm2             $B9CC
  $A5B9  BB                         ADD
  $A5BA  B3                         PUSHL
  $A5BB  66                         PUSH_qimm   ; inline operand = 6
  $A5BC  65                         PUSH_qimm   ; inline operand = 5
  $A5BD  8D 15                      BYTE_PUSH_imm1         +21
  $A5BF  62                         PUSH_qimm   ; inline operand = 2
  $A5C0  68                         PUSH_qimm   ; inline operand = 8
  $A5C1  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A5C5  60                         PUSH_qimm   ; inline operand = 0
  $A5C6  60                         PUSH_qimm   ; inline operand = 0
  $A5C7  66                         PUSH_qimm   ; inline operand = 6
  $A5C8  8D 19                      BYTE_PUSH_imm1         +25
  $A5CA  8D 15                      BYTE_PUSH_imm1         +21
  $A5CC  67                         PUSH_qimm   ; inline operand = 7
 >$A5CD  67                         PUSH_qimm   ; inline operand = 7
  $A5CE  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A5D2  A0 0B 00                   BYTE_LOADL_far         $000B
  $A5D5  D9 02 00 01 00 47 A6 03 00 56 A6 63 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$A647 3=>$A656 default=>$A663
 >$A5E2  8E FA 00                   PUSH_imm2              $00FA
  $A5E5  8E E2 B8                   PUSH_imm2              $B8E2
  $A5E8  8E EA B9                   PUSH_imm2              $B9EA
  $A5EB  66                         PUSH_qimm   ; inline operand = 6
  $A5EC  8D 18                      BYTE_PUSH_imm1         +24
  $A5EE  8D 15                      BYTE_PUSH_imm1         +21
  $A5F0  67                         PUSH_qimm   ; inline operand = 7
  $A5F1  68                         PUSH_qimm   ; inline operand = 8
  $A5F2  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A5F6  60                         PUSH_qimm   ; inline operand = 0
  $A5F7  60                         PUSH_qimm   ; inline operand = 0
  $A5F8  64                         PUSH_qimm   ; inline operand = 4
  $A5F9  8D 15                      BYTE_PUSH_imm1         +21
  $A5FB  8D 16                      BYTE_PUSH_imm1         +22
  $A5FD  69                         PUSH_qimm   ; inline operand = 9
  $A5FE  D6 CD A5                   JUMP_abs               $A5CD
 >$A601  8E F5 00                   PUSH_imm2              $00F5
  $A604  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A607  8B 1E                      BYTE_LOADR_imm1        +30
  $A609  B5                         MULT
  $A60A  8C 44 BA                   LOADR_imm2             $BA44
  $A60D  BB                         ADD
  $A60E  B3                         PUSHL
  $A60F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A612  8B 1E                      BYTE_LOADR_imm1        +30
  $A614  B5                         MULT
  $A615  8C CC B9                   LOADR_imm2             $B9CC
  $A618  BB                         ADD
  $A619  B3                         PUSHL
  $A61A  66                         PUSH_qimm   ; inline operand = 6
  $A61B  65                         PUSH_qimm   ; inline operand = 5
  $A61C  8D 15                      BYTE_PUSH_imm1         +21
  $A61E  62                         PUSH_qimm   ; inline operand = 2
  $A61F  68                         PUSH_qimm   ; inline operand = 8
  $A620  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $A624  60                         PUSH_qimm   ; inline operand = 0
  $A625  60                         PUSH_qimm   ; inline operand = 0
  $A626  64                         PUSH_qimm   ; inline operand = 4
  $A627  8D 17                      BYTE_PUSH_imm1         +23
  $A629  8D 17                      BYTE_PUSH_imm1         +23
  $A62B  67                         PUSH_qimm   ; inline operand = 7
  $A62C  67                         PUSH_qimm   ; inline operand = 7
  $A62D  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $A631  60                         PUSH_qimm   ; inline operand = 0
  $A632  60                         PUSH_qimm   ; inline operand = 0
  $A633  66                         PUSH_qimm   ; inline operand = 6
  $A634  62                         PUSH_qimm   ; inline operand = 2
  $A635  8D 15                      BYTE_PUSH_imm1         +21
  $A637  8D 1E                      BYTE_PUSH_imm1         +30
  $A639  D6 CD A5                   JUMP_abs               $A5CD
 >$A63C  60                         PUSH_qimm   ; inline operand = 0
  $A63D  60                         PUSH_qimm   ; inline operand = 0
  $A63E  66                         PUSH_qimm   ; inline operand = 6
  $A63F  8D 1E                      BYTE_PUSH_imm1         +30
  $A641  8D 15                      BYTE_PUSH_imm1         +21
  $A643  62                         PUSH_qimm   ; inline operand = 2
  $A644  D6 CD A5                   JUMP_abs               $A5CD
 >$A647  8D 16                      BYTE_PUSH_imm1         +22
  $A649  63                         PUSH_qimm   ; inline operand = 3
  $A64A  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A64E  8E CD BD                   PUSH_imm2              $BDCD
 >$A651  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A655  CF                         RETURN
 >$A656  8D 16                      BYTE_PUSH_imm1         +22
  $A658  69                         PUSH_qimm   ; inline operand = 9
  $A659  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A65D  8E D1 BD                   PUSH_imm2              $BDD1
  $A660  D6 51 A6                   JUMP_abs               $A651
 >$A663  8D 15                      BYTE_PUSH_imm1         +21
  $A665  67                         PUSH_qimm   ; inline operand = 7
  $A666  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $A66A  8E D8 BD                   PUSH_imm2              $BDD8
  $A66D  D6 51 A6                   JUMP_abs               $A651

; ============================================================
; sub $A670   (frame_off=-4, body @ $A675)
; ============================================================
  $A675  0D                         LOADL_quick   ; inline operand = 13
  $A676  B0                         DEREF
  $A677  2B                         STORE_quick   ; inline operand = 11
  $A678  3D                         PUSH_quick   ; inline operand = 13
  $A679  0C                         LOADL_quick   ; inline operand = 12
  $A67A  74                         ADD_qimm   ; inline operand = 4
  $A67B  B0                         DEREF
  $A67C  B3                         PUSHL
  $A67D  E9 C7 BA 04                CALL_abs_imm1          $BAC7 (list_find) {native}, $04
  $A681  2A                         STORE_quick   ; inline operand = 10
  $A682  0A                         LOADL_quick   ; inline operand = 10
  $A683  D7 8C A6                   JUMPT_abs              $A68C
  $A686  0C                         LOADL_quick   ; inline operand = 12
  $A687  74                         ADD_qimm   ; inline operand = 4
  $A688  B3                         PUSHL
  $A689  D6 8D A6                   JUMP_abs               $A68D
 >$A68C  3A                         PUSH_quick   ; inline operand = 10
 >$A68D  0B                         LOADL_quick   ; inline operand = 11
  $A68E  B1                         POPSTORE
  $A68F  CF                         RETURN

; ============================================================
; sub $A690   (frame_off=-3, body @ $A695)
; ============================================================
  $A695  61                         PUSH_qimm   ; inline operand = 1
  $A696  64                         PUSH_qimm   ; inline operand = 4
  $A697  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $A69B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A69E  60                         PUSH_qimm   ; inline operand = 0
  $A69F  61                         PUSH_qimm   ; inline operand = 1
  $A6A0  63                         PUSH_qimm   ; inline operand = 3
  $A6A1  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A6A5  3C                         PUSH_quick   ; inline operand = 12
  $A6A6  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $A6AA  8C B9 00                   LOADR_imm2             $00B9
  $A6AD  B5                         MULT
  $A6AE  8C 04 80                   LOADR_imm2             $8004
  $A6B1  BB                         ADD
  $A6B2  2B                         STORE_quick   ; inline operand = 11
  $A6B3  8D 24                      BYTE_PUSH_imm1         +36
  $A6B5  8E F5 7B                   PUSH_imm2              $7BF5 (battle_side_records)
  $A6B8  3B                         PUSH_quick   ; inline operand = 11
  $A6B9  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A6BD  8D 47                      BYTE_PUSH_imm1         +71
  $A6BF  8E 19 7C                   PUSH_imm2              $7C19 (battle_troop_counts)
  $A6C2  0B                         LOADL_quick   ; inline operand = 11
  $A6C3  8F 24                      BYTE_ADD_imm1          +36
  $A6C5  B3                         PUSHL
  $A6C6  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $A6CA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A6CD  B3                         PUSHL
  $A6CE  61                         PUSH_qimm   ; inline operand = 1
  $A6CF  63                         PUSH_qimm   ; inline operand = 3
  $A6D0  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $A6D4  CF                         RETURN

; ============================================================
; sub $A6D5   (frame_off=+0, body @ $A6DA)
; ============================================================
  $A6DA  0C                         LOADL_quick   ; inline operand = 12
  $A6DB  A8 0F 7A                   STORE_abs              $7A0F (officer_work_list)
  $A6DE  AC 7B E0                   CALL_abs               $E07B (os_enter_mode_239) {bytecode}
  $A6E1  CF                         RETURN

; ============================================================
; sub $A6E2   (frame_off=+0, body @ $A6E7)
; ============================================================
  $A6E7  8E D1 00                   PUSH_imm2              $00D1
  $A6EA  0C                         LOADL_quick   ; inline operand = 12
  $A6EB  72                         ADD_qimm   ; inline operand = 2
  $A6EC  B4                         POPR
  $A6ED  B3                         PUSHL
  $A6EE  D3                         BYTE_DEREF
  $A6EF  DA                         AND
  $A6F0  D4                         BYTE_POPSTORE
  $A6F1  6F                         PUSH_qimm   ; inline operand = 15
  $A6F2  0C                         LOADL_quick   ; inline operand = 12
  $A6F3  73                         ADD_qimm   ; inline operand = 3
  $A6F4  B4                         POPR
  $A6F5  B3                         PUSHL
  $A6F6  D3                         BYTE_DEREF
  $A6F7  DA                         AND
  $A6F8  D4                         BYTE_POPSTORE
  $A6F9  0C                         LOADL_quick   ; inline operand = 12
  $A6FA  7A                         ADD_qimm   ; inline operand = 10
  $A6FB  B3                         PUSHL
  $A6FC  8A FF 00                   LOADL_imm2             $00FF
  $A6FF  D4                         BYTE_POPSTORE
  $A700  CF                         RETURN

; ============================================================
; sub $A701   (frame_off=-4, body @ $A706)
; ============================================================
  $A706  0C                         LOADL_quick   ; inline operand = 12
  $A707  77                         ADD_qimm   ; inline operand = 7
  $A708  B3                         PUSHL
  $A709  0C                         LOADL_quick   ; inline operand = 12
  $A70A  7A                         ADD_qimm   ; inline operand = 10
  $A70B  D3                         BYTE_DEREF
  $A70C  D4                         BYTE_POPSTORE
  $A70D  3C                         PUSH_quick   ; inline operand = 12
  $A70E  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A712  2B                         STORE_quick   ; inline operand = 11
  $A713  0B                         LOADL_quick   ; inline operand = 11
  $A714  72                         ADD_qimm   ; inline operand = 2
  $A715  D6 21 A7                   JUMP_abs               $A721
 >$A718  3A                         PUSH_quick   ; inline operand = 10
  $A719  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $A71D  D8 27 A7                   JUMPF_abs              $A727
  $A720  0A                         LOADL_quick   ; inline operand = 10
 >$A721  B0                         DEREF
  $A722  2A                         STORE_quick   ; inline operand = 10
  $A723  0A                         LOADL_quick   ; inline operand = 10
  $A724  D7 18 A7                   JUMPT_abs              $A718
 >$A727  0A                         LOADL_quick   ; inline operand = 10
  $A728  D7 2D A7                   JUMPT_abs              $A72D
  $A72B  40                         LOADL_qimm   ; inline operand = 0
  $A72C  CF                         RETURN
 >$A72D  0C                         LOADL_quick   ; inline operand = 12
  $A72E  78                         ADD_qimm   ; inline operand = 8
  $A72F  B3                         PUSHL
  $A730  89 64                      BYTE_LOADL_imm1        +100
  $A732  D4                         BYTE_POPSTORE
  $A733  0C                         LOADL_quick   ; inline operand = 12
  $A734  79                         ADD_qimm   ; inline operand = 9
  $A735  B3                         PUSHL
  $A736  0C                         LOADL_quick   ; inline operand = 12
  $A737  7B                         ADD_qimm   ; inline operand = 11
  $A738  D3                         BYTE_DEREF
  $A739  B3                         PUSHL
  $A73A  0C                         LOADL_quick   ; inline operand = 12
  $A73B  79                         ADD_qimm   ; inline operand = 9
  $A73C  D3                         BYTE_DEREF
  $A73D  B4                         POPR
  $A73E  BB                         ADD
  $A73F  D1                         DEC
  $A740  D4                         BYTE_POPSTORE
  $A741  3C                         PUSH_quick   ; inline operand = 12
  $A742  E9 E2 A6 02                CALL_abs_imm1          $A6E2 (clear_officer_post) {bytecode}, $02
  $A746  3C                         PUSH_quick   ; inline operand = 12
  $A747  3A                         PUSH_quick   ; inline operand = 10
  $A748  E9 33 AA 04                CALL_abs_imm1          $AA33 (relink_officer) {bytecode}, $04
  $A74C  3B                         PUSH_quick   ; inline operand = 11
  $A74D  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $A751  D8 82 A7                   JUMPF_abs              $A782
  $A754  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $A757  60                         PUSH_qimm   ; inline operand = 0
  $A758  0B                         LOADL_quick   ; inline operand = 11
  $A759  B0                         DEREF
  $A75A  B3                         PUSHL
  $A75B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A75F  B3                         PUSHL
  $A760  8E DC BD                   PUSH_imm2              $BDDC (msg_master)
  $A763  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A767  60                         PUSH_qimm   ; inline operand = 0
  $A768  3C                         PUSH_quick   ; inline operand = 12
  $A769  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $A76D  B3                         PUSHL
  $A76E  8E E8 BD                   PUSH_imm2              $BDE8 (msg_has_come_out_of_hiding)
  $A771  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $A775  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $A778  8E 0F BE                   PUSH_imm2              $BE0F (msg_enemy_may_have_known_our)
  $A77B  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $A77F  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
 >$A782  41                         LOADL_qimm   ; inline operand = 1
  $A783  CF                         RETURN

; ============================================================
; sub $A784   (frame_off=-2, body @ $A789)
; ============================================================
  $A789  3D                         PUSH_quick   ; inline operand = 13
  $A78A  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A78E  2B                         STORE_quick   ; inline operand = 11
  $A78F  0B                         LOADL_quick   ; inline operand = 11
  $A790  D8 A0 A7                   JUMPF_abs              $A7A0
  $A793  0B                         LOADL_quick   ; inline operand = 11
  $A794  74                         ADD_qimm   ; inline operand = 4
  $A795  B0                         DEREF
  $A796  1D                         LOADR_quick   ; inline operand = 13
  $A797  C0                         CMPEQ
  $A798  D8 A0 A7                   JUMPF_abs              $A7A0
  $A79B  0B                         LOADL_quick   ; inline operand = 11
  $A79C  74                         ADD_qimm   ; inline operand = 4
  $A79D  B3                         PUSHL
  $A79E  40                         LOADL_qimm   ; inline operand = 0
  $A79F  B1                         POPSTORE
 >$A7A0  0D                         LOADL_quick   ; inline operand = 13
  $A7A1  7C                         ADD_qimm   ; inline operand = 12
  $A7A2  B3                         PUSHL
  $A7A3  40                         LOADL_qimm   ; inline operand = 0
  $A7A4  B1                         POPSTORE
  $A7A5  0D                         LOADL_quick   ; inline operand = 13
  $A7A6  8F 10                      BYTE_ADD_imm1          +16
  $A7A8  B3                         PUSHL
  $A7A9  89 64                      BYTE_LOADL_imm1        +100
  $A7AB  D4                         BYTE_POPSTORE
  $A7AC  0D                         LOADL_quick   ; inline operand = 13
  $A7AD  72                         ADD_qimm   ; inline operand = 2
  $A7AE  D3                         BYTE_DEREF
  $A7AF  52                         LOADR_qimm   ; inline operand = 2
  $A7B0  DA                         AND
  $A7B1  D8 BD A7                   JUMPF_abs              $A7BD
  $A7B4  3D                         PUSH_quick   ; inline operand = 13
  $A7B5  E9 01 A7 02                CALL_abs_imm1          $A701 (transfer_officer_to_liege) {bytecode}, $02
  $A7B9  D8 BD A7                   JUMPF_abs              $A7BD
  $A7BC  CF                         RETURN
 >$A7BD  3D                         PUSH_quick   ; inline operand = 13
  $A7BE  E9 E2 A6 02                CALL_abs_imm1          $A6E2 (clear_officer_post) {bytecode}, $02
  $A7C2  3D                         PUSH_quick   ; inline operand = 13
  $A7C3  3C                         PUSH_quick   ; inline operand = 12
  $A7C4  E9 01 AA 04                CALL_abs_imm1          $AA01 (append_officer_to_pool) {bytecode}, $04
  $A7C8  CF                         RETURN

; ============================================================
; sub $A7C9   (frame_off=+0, body @ $A7CE)
; ============================================================
  $A7CE  0C                         LOADL_quick   ; inline operand = 12
  $A7CF  78                         ADD_qimm   ; inline operand = 8
  $A7D0  B3                         PUSHL
  $A7D1  65                         PUSH_qimm   ; inline operand = 5
  $A7D2  E9 83 D1 02                CALL_abs_imm1          $D183 (wait_for_button_x6_d183) {bytecode}, $02
  $A7D6  B3                         PUSHL
  $A7D7  0D                         LOADL_quick   ; inline operand = 13
  $A7D8  B0                         DEREF
  $A7D9  B3                         PUSHL
  $A7DA  3C                         PUSH_quick   ; inline operand = 12
  $A7DB  E9 98 B9 04                CALL_abs_imm1          $B998 (officer_attr_diff) {bytecode}, $04
  $A7DF  B3                         PUSHL
  $A7E0  0C                         LOADL_quick   ; inline operand = 12
  $A7E1  78                         ADD_qimm   ; inline operand = 8
  $A7E2  D3                         BYTE_DEREF
  $A7E3  51                         LOADR_qimm   ; inline operand = 1
  $A7E4  BE                         URSHIFT
  $A7E5  B4                         POPR
  $A7E6  B5                         MULT
  $A7E7  B3                         PUSHL
  $A7E8  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $A7EC  B3                         PUSHL
  $A7ED  89 64                      BYTE_LOADL_imm1        +100
  $A7EF  B4                         POPR
  $A7F0  BC                         SUB
  $A7F1  B4                         POPR
  $A7F2  BC                         SUB
  $A7F3  D4                         BYTE_POPSTORE
  $A7F4  CF                         RETURN

; ============================================================
; sub $A7F5   (frame_off=-3, body @ $A7FA)
; ============================================================
  $A7FA  3C                         PUSH_quick   ; inline operand = 12
  $A7FB  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $A7FF  2B                         STORE_quick   ; inline operand = 11
  $A800  3D                         PUSH_quick   ; inline operand = 13
  $A801  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A805  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A808  0C                         LOADL_quick   ; inline operand = 12
  $A809  77                         ADD_qimm   ; inline operand = 7
  $A80A  B3                         PUSHL
  $A80B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A80E  D4                         BYTE_POPSTORE
  $A80F  0C                         LOADL_quick   ; inline operand = 12
  $A810  72                         ADD_qimm   ; inline operand = 2
  $A811  D3                         BYTE_DEREF
  $A812  52                         LOADR_qimm   ; inline operand = 2
  $A813  DA                         AND
  $A814  D8 39 A8                   JUMPF_abs              $A839
  $A817  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A81A  B3                         PUSHL
  $A81B  0C                         LOADL_quick   ; inline operand = 12
  $A81C  7A                         ADD_qimm   ; inline operand = 10
  $A81D  D3                         BYTE_DEREF
  $A81E  B4                         POPR
  $A81F  C0                         CMPEQ
  $A820  D8 39 A8                   JUMPF_abs              $A839
  $A823  0C                         LOADL_quick   ; inline operand = 12
  $A824  78                         ADD_qimm   ; inline operand = 8
  $A825  B3                         PUSHL
  $A826  89 64                      BYTE_LOADL_imm1        +100
  $A828  D4                         BYTE_POPSTORE
  $A829  0C                         LOADL_quick   ; inline operand = 12
  $A82A  79                         ADD_qimm   ; inline operand = 9
  $A82B  B3                         PUSHL
  $A82C  0C                         LOADL_quick   ; inline operand = 12
  $A82D  7B                         ADD_qimm   ; inline operand = 11
  $A82E  D3                         BYTE_DEREF
  $A82F  B3                         PUSHL
  $A830  0C                         LOADL_quick   ; inline operand = 12
  $A831  79                         ADD_qimm   ; inline operand = 9
  $A832  D3                         BYTE_DEREF
  $A833  B4                         POPR
  $A834  BB                         ADD
  $A835  D1                         DEC
  $A836  D6 43 A8                   JUMP_abs               $A843
 >$A839  3D                         PUSH_quick   ; inline operand = 13
  $A83A  3C                         PUSH_quick   ; inline operand = 12
  $A83B  E9 C9 A7 04                CALL_abs_imm1          $A7C9 (apply_loyalty_drop) {bytecode}, $04
  $A83F  0C                         LOADL_quick   ; inline operand = 12
  $A840  79                         ADD_qimm   ; inline operand = 9
  $A841  B3                         PUSHL
  $A842  41                         LOADL_qimm   ; inline operand = 1
 >$A843  D4                         BYTE_POPSTORE
  $A844  3C                         PUSH_quick   ; inline operand = 12
  $A845  E9 E2 A6 02                CALL_abs_imm1          $A6E2 (clear_officer_post) {bytecode}, $02
  $A849  0B                         LOADL_quick   ; inline operand = 11
  $A84A  74                         ADD_qimm   ; inline operand = 4
  $A84B  B0                         DEREF
  $A84C  1C                         LOADR_quick   ; inline operand = 12
  $A84D  C0                         CMPEQ
  $A84E  D8 56 A8                   JUMPF_abs              $A856
  $A851  0B                         LOADL_quick   ; inline operand = 11
  $A852  74                         ADD_qimm   ; inline operand = 4
  $A853  B3                         PUSHL
  $A854  40                         LOADL_qimm   ; inline operand = 0
  $A855  B1                         POPSTORE
 >$A856  CF                         RETURN

; ============================================================
; sub $A857   (frame_off=-3, body @ $A85C)
; ============================================================
  $A85C  A0 0F 00                   BYTE_LOADL_far         $000F
  $A85F  B3                         PUSHL
  $A860  0C                         LOADL_quick   ; inline operand = 12
  $A861  D3                         BYTE_DEREF
  $A862  51                         LOADR_qimm   ; inline operand = 1
  $A863  DA                         AND
  $A864  56                         LOADR_qimm   ; inline operand = 6
  $A865  B5                         MULT
  $A866  B4                         POPR
  $A867  BB                         ADD
  $A868  8C 3B BE                   LOADR_imm2             $BE3B
  $A86B  BB                         ADD
  $A86C  D3                         BYTE_DEREF
  $A86D  B3                         PUSHL
  $A86E  0D                         LOADL_quick   ; inline operand = 13
  $A86F  D3                         BYTE_DEREF
  $A870  B4                         POPR
  $A871  BB                         ADD
  $A872  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A875  0C                         LOADL_quick   ; inline operand = 12
  $A876  D3                         BYTE_DEREF
  $A877  B3                         PUSHL
  $A878  A0 0F 00                   BYTE_LOADL_far         $000F
  $A87B  53                         LOADR_qimm   ; inline operand = 3
  $A87C  BA                         UMOD
  $A87D  B4                         POPR
  $A87E  BB                         ADD
  $A87F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A882  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A885  D8 C9 A8                   JUMPF_abs              $A8C9
  $A888  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A88B  58                         LOADR_qimm   ; inline operand = 8
  $A88C  C7                         UCMPLE
  $A88D  D8 C9 A8                   JUMPF_abs              $A8C9
  $A890  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A893  D8 C9 A8                   JUMPF_abs              $A8C9
  $A896  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A899  59                         LOADR_qimm   ; inline operand = 9
  $A89A  C7                         UCMPLE
  $A89B  D8 C9 A8                   JUMPF_abs              $A8C9
  $A89E  3C                         PUSH_quick   ; inline operand = 12
  $A89F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8A2  D1                         DEC
  $A8A3  D4                         BYTE_POPSTORE
  $A8A4  3D                         PUSH_quick   ; inline operand = 13
  $A8A5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A8A8  D1                         DEC
  $A8A9  D4                         BYTE_POPSTORE
  $A8AA  61                         PUSH_qimm   ; inline operand = 1
  $A8AB  DE FD FF                   LEAL_far               $FFFD
  $A8AE  B3                         PUSHL
  $A8AF  0C                         LOADL_quick   ; inline operand = 12
  $A8B0  D3                         BYTE_DEREF
  $A8B1  B3                         PUSHL
  $A8B2  0D                         LOADL_quick   ; inline operand = 13
  $A8B3  D3                         BYTE_DEREF
  $A8B4  53                         LOADR_qimm   ; inline operand = 3
  $A8B5  BD                         LSHIFT
  $A8B6  B4                         POPR
  $A8B7  BB                         ADD
  $A8B8  8C 8C BA                   LOADR_imm2             $BA8C
  $A8BB  BB                         ADD
  $A8BC  B3                         PUSHL
  $A8BD  8E F8 00                   PUSH_imm2              $00F8
  $A8C0  62                         PUSH_qimm   ; inline operand = 2
  $A8C1  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A8C5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A8C8  CF                         RETURN
 >$A8C9  8A FF 00                   LOADL_imm2             $00FF
  $A8CC  CF                         RETURN

; ============================================================
; sub $A8CD   (frame_off=-1, body @ $A8D2)
; ============================================================
  $A8D2  61                         PUSH_qimm   ; inline operand = 1
  $A8D3  DE FF FF                   LEAL_far               $FFFF
  $A8D6  B3                         PUSHL
  $A8D7  A0 0D 00                   BYTE_LOADL_far         $000D
  $A8DA  B3                         PUSHL
  $A8DB  0C                         LOADL_quick   ; inline operand = 12
  $A8DC  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $A8DF  BC                         SUB
  $A8E0  8B 19                      BYTE_LOADR_imm1        +25
  $A8E2  B8                         UDIV
  $A8E3  56                         LOADR_qimm   ; inline operand = 6
  $A8E4  B5                         MULT
  $A8E5  B4                         POPR
  $A8E6  BB                         ADD
  $A8E7  8C 04 A0                   LOADR_imm2             $A004
  $A8EA  BB                         ADD
  $A8EB  B3                         PUSHL
  $A8EC  8E F4 00                   PUSH_imm2              $00F4
  $A8EF  62                         PUSH_qimm   ; inline operand = 2
  $A8F0  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $A8F4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A8F7  8C FF 00                   LOADR_imm2             $00FF
  $A8FA  C1                         CMPNE
  $A8FB  D8 05 A9                   JUMPF_abs              $A905
  $A8FE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A901  D1                         DEC
  $A902  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A905  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A908  CF                         RETURN

; ============================================================
; sub $A909   (frame_off=-7, body @ $A90E)
; ============================================================
  $A90E  40                         LOADL_qimm   ; inline operand = 0
  $A90F  2A                         STORE_quick   ; inline operand = 10
  $A910  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $A913  85 F9                      STORE_near             $F9
  $A915  8E 2A B3                   PUSH_imm2              $B32A
  $A918  8E F0 00                   PUSH_imm2              $00F0
  $A91B  62                         PUSH_qimm   ; inline operand = 2
  $A91C  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $A920  40                         LOADL_qimm   ; inline operand = 0
  $A921  2B                         STORE_quick   ; inline operand = 11
 >$A922  0B                         LOADL_quick   ; inline operand = 11
  $A923  8C FF 78                   LOADR_imm2             $78FF (skill_order)
  $A926  BB                         ADD
  $A927  D3                         BYTE_DEREF
  $A928  B3                         PUSHL
  $A929  3C                         PUSH_quick   ; inline operand = 12
  $A92A  E9 CD A8 04                CALL_abs_imm1          $A8CD (get_officer_skill_244) {bytecode}, $04
  $A92E  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A931  8C FF 00                   LOADR_imm2             $00FF
  $A934  C1                         CMPNE
  $A935  D8 4C A9                   JUMPF_abs              $A94C
  $A938  81 F9                      LOADL_near             $F9
  $A93A  72                         ADD_qimm   ; inline operand = 2
  $A93B  85 F9                      STORE_near             $F9
  $A93D  8F FE                      BYTE_ADD_imm1          -2
  $A93F  B3                         PUSHL
  $A940  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A943  B3                         PUSHL
  $A944  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $A948  B1                         POPSTORE
  $A949  0A                         LOADL_quick   ; inline operand = 10
  $A94A  D0                         INC
  $A94B  2A                         STORE_quick   ; inline operand = 10
 >$A94C  0B                         LOADL_quick   ; inline operand = 11
  $A94D  D0                         INC
  $A94E  2B                         STORE_quick   ; inline operand = 11
  $A94F  0B                         LOADL_quick   ; inline operand = 11
  $A950  56                         LOADR_qimm   ; inline operand = 6
  $A951  C6                         UCMPLT
  $A952  D7 22 A9                   JUMPT_abs              $A922
  $A955  87 F9                      PUSH_near              $F9
  $A957  40                         LOADL_qimm   ; inline operand = 0
  $A958  B1                         POPSTORE
  $A959  0A                         LOADL_quick   ; inline operand = 10
  $A95A  CF                         RETURN

; ============================================================
; sub $A95B   (frame_off=-4, body @ $A960)
; ============================================================
  $A960  0D                         LOADL_quick   ; inline operand = 13
  $A961  7E                         ADD_qimm   ; inline operand = 14
  $A962  B3                         PUSHL
  $A963  3C                         PUSH_quick   ; inline operand = 12
  $A964  E9 C6 E1 02                CALL_abs_imm1          $E1C6 (record_to_ruler_index) {bytecode}, $02
  $A968  D4                         BYTE_POPSTORE
  $A969  0C                         LOADL_quick   ; inline operand = 12
  $A96A  72                         ADD_qimm   ; inline operand = 2
  $A96B  B0                         DEREF
  $A96C  2B                         STORE_quick   ; inline operand = 11
  $A96D  D7 79 A9                   JUMPT_abs              $A979
  $A970  0C                         LOADL_quick   ; inline operand = 12
  $A971  72                         ADD_qimm   ; inline operand = 2
  $A972  B3                         PUSHL
  $A973  0D                         LOADL_quick   ; inline operand = 13
  $A974  B1                         POPSTORE
  $A975  3D                         PUSH_quick   ; inline operand = 13
  $A976  40                         LOADL_qimm   ; inline operand = 0
  $A977  B1                         POPSTORE
  $A978  CF                         RETURN
 >$A979  0D                         LOADL_quick   ; inline operand = 13
  $A97A  72                         ADD_qimm   ; inline operand = 2
  $A97B  B0                         DEREF
  $A97C  B3                         PUSHL
  $A97D  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $A981  D8 90 A9                   JUMPF_abs              $A990
  $A984  3D                         PUSH_quick   ; inline operand = 13
  $A985  0C                         LOADL_quick   ; inline operand = 12
  $A986  72                         ADD_qimm   ; inline operand = 2
  $A987  B0                         DEREF
  $A988  B1                         POPSTORE
  $A989  0C                         LOADL_quick   ; inline operand = 12
  $A98A  72                         ADD_qimm   ; inline operand = 2
  $A98B  B3                         PUSHL
  $A98C  0D                         LOADL_quick   ; inline operand = 13
  $A98D  D6 9B A9                   JUMP_abs               $A99B
 >$A990  3B                         PUSH_quick   ; inline operand = 11
  $A991  E9 89 BA 02                CALL_abs_imm1          $BA89 (list_tail) {native}, $02
  $A995  2A                         STORE_quick   ; inline operand = 10
  $A996  3A                         PUSH_quick   ; inline operand = 10
  $A997  0D                         LOADL_quick   ; inline operand = 13
  $A998  B1                         POPSTORE
  $A999  3D                         PUSH_quick   ; inline operand = 13
  $A99A  40                         LOADL_qimm   ; inline operand = 0
 >$A99B  B1                         POPSTORE
  $A99C  CF                         RETURN

; ============================================================
; sub $A99D   (frame_off=+0, body @ $A9A2)
; ============================================================
  $A9A2  0C                         LOADL_quick   ; inline operand = 12
  $A9A3  72                         ADD_qimm   ; inline operand = 2
  $A9A4  B3                         PUSHL
  $A9A5  40                         LOADL_qimm   ; inline operand = 0
  $A9A6  B1                         POPSTORE
  $A9A7  0C                         LOADL_quick   ; inline operand = 12
  $A9A8  8F 10                      BYTE_ADD_imm1          +16
  $A9AA  B3                         PUSHL
  $A9AB  40                         LOADL_qimm   ; inline operand = 0
  $A9AC  D4                         BYTE_POPSTORE
  $A9AD  63                         PUSH_qimm   ; inline operand = 3
  $A9AE  0C                         LOADL_quick   ; inline operand = 12
  $A9AF  8F 11                      BYTE_ADD_imm1          +17
  $A9B1  B4                         POPR
  $A9B2  B3                         PUSHL
  $A9B3  D3                         BYTE_DEREF
  $A9B4  DA                         AND
  $A9B5  D4                         BYTE_POPSTORE
  $A9B6  0C                         LOADL_quick   ; inline operand = 12
  $A9B7  7E                         ADD_qimm   ; inline operand = 14
  $A9B8  B3                         PUSHL
  $A9B9  8A FF 00                   LOADL_imm2             $00FF
  $A9BC  D4                         BYTE_POPSTORE
  $A9BD  0C                         LOADL_quick   ; inline operand = 12
  $A9BE  8F 12                      BYTE_ADD_imm1          +18
  $A9C0  B3                         PUSHL
  $A9C1  8A FF 00                   LOADL_imm2             $00FF
  $A9C4  D4                         BYTE_POPSTORE
  $A9C5  0C                         LOADL_quick   ; inline operand = 12
  $A9C6  8F 13                      BYTE_ADD_imm1          +19
  $A9C8  B3                         PUSHL
  $A9C9  8A FF 00                   LOADL_imm2             $00FF
  $A9CC  D4                         BYTE_POPSTORE
  $A9CD  CF                         RETURN

; ============================================================
; sub $A9CE   (frame_off=-4, body @ $A9D3)
; ============================================================
  $A9D3  0D                         LOADL_quick   ; inline operand = 13
  $A9D4  B0                         DEREF
  $A9D5  2B                         STORE_quick   ; inline operand = 11
  $A9D6  3D                         PUSH_quick   ; inline operand = 13
  $A9D7  3C                         PUSH_quick   ; inline operand = 12
  $A9D8  E9 B3 BA 04                CALL_abs_imm1          $BAB3 (list_find_v2) {native}, $04
  $A9DC  2A                         STORE_quick   ; inline operand = 10
  $A9DD  0B                         LOADL_quick   ; inline operand = 11
  $A9DE  D7 F3 A9                   JUMPT_abs              $A9F3
  $A9E1  0C                         LOADL_quick   ; inline operand = 12
  $A9E2  72                         ADD_qimm   ; inline operand = 2
  $A9E3  B0                         DEREF
  $A9E4  1D                         LOADR_quick   ; inline operand = 13
  $A9E5  C0                         CMPEQ
  $A9E6  D8 EF A9                   JUMPF_abs              $A9EF
  $A9E9  0C                         LOADL_quick   ; inline operand = 12
  $A9EA  72                         ADD_qimm   ; inline operand = 2
  $A9EB  B3                         PUSHL
  $A9EC  D6 F0 A9                   JUMP_abs               $A9F0
 >$A9EF  3A                         PUSH_quick   ; inline operand = 10
 >$A9F0  40                         LOADL_qimm   ; inline operand = 0
  $A9F1  B1                         POPSTORE
  $A9F2  CF                         RETURN
 >$A9F3  0A                         LOADL_quick   ; inline operand = 10
  $A9F4  D7 FD A9                   JUMPT_abs              $A9FD
  $A9F7  0C                         LOADL_quick   ; inline operand = 12
  $A9F8  72                         ADD_qimm   ; inline operand = 2
  $A9F9  B3                         PUSHL
  $A9FA  D6 FE A9                   JUMP_abs               $A9FE
 >$A9FD  3A                         PUSH_quick   ; inline operand = 10
 >$A9FE  0B                         LOADL_quick   ; inline operand = 11
  $A9FF  B1                         POPSTORE
  $AA00  CF                         RETURN

; ============================================================
; sub $AA01   (frame_off=-4, body @ $AA06)
; ============================================================
  $AA06  0D                         LOADL_quick   ; inline operand = 13
  $AA07  77                         ADD_qimm   ; inline operand = 7
  $AA08  B3                         PUSHL
  $AA09  8A FF 00                   LOADL_imm2             $00FF
  $AA0C  D4                         BYTE_POPSTORE
  $AA0D  0D                         LOADL_quick   ; inline operand = 13
  $AA0E  7C                         ADD_qimm   ; inline operand = 12
  $AA0F  B3                         PUSHL
  $AA10  40                         LOADL_qimm   ; inline operand = 0
  $AA11  B1                         POPSTORE
  $AA12  0D                         LOADL_quick   ; inline operand = 13
  $AA13  8F 10                      BYTE_ADD_imm1          +16
  $AA15  B3                         PUSHL
  $AA16  89 64                      BYTE_LOADL_imm1        +100
  $AA18  D4                         BYTE_POPSTORE
  $AA19  0C                         LOADL_quick   ; inline operand = 12
  $AA1A  74                         ADD_qimm   ; inline operand = 4
  $AA1B  B0                         DEREF
  $AA1C  2B                         STORE_quick   ; inline operand = 11
  $AA1D  D7 26 AA                   JUMPT_abs              $AA26
  $AA20  0C                         LOADL_quick   ; inline operand = 12
  $AA21  74                         ADD_qimm   ; inline operand = 4
  $AA22  B3                         PUSHL
  $AA23  D6 2D AA                   JUMP_abs               $AA2D
 >$AA26  3B                         PUSH_quick   ; inline operand = 11
  $AA27  E9 89 BA 02                CALL_abs_imm1          $BA89 (list_tail) {native}, $02
  $AA2B  2A                         STORE_quick   ; inline operand = 10
  $AA2C  3A                         PUSH_quick   ; inline operand = 10
 >$AA2D  0D                         LOADL_quick   ; inline operand = 13
  $AA2E  B1                         POPSTORE
  $AA2F  3D                         PUSH_quick   ; inline operand = 13
  $AA30  40                         LOADL_qimm   ; inline operand = 0
  $AA31  B1                         POPSTORE
  $AA32  CF                         RETURN

; ============================================================
; sub $AA33   (frame_off=-6, body @ $AA38)
; ============================================================
  $AA38  0C                         LOADL_quick   ; inline operand = 12
  $AA39  72                         ADD_qimm   ; inline operand = 2
  $AA3A  B0                         DEREF
  $AA3B  2B                         STORE_quick   ; inline operand = 11
  $AA3C  3D                         PUSH_quick   ; inline operand = 13
  $AA3D  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $AA41  29                         STORE_quick   ; inline operand = 9
  $AA42  3D                         PUSH_quick   ; inline operand = 13
  $AA43  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AA47  D8 5F AA                   JUMPF_abs              $AA5F
  $AA4A  8E FB 00                   PUSH_imm2              $00FB
  $AA4D  0C                         LOADL_quick   ; inline operand = 12
  $AA4E  8F 10                      BYTE_ADD_imm1          +16
  $AA50  B4                         POPR
  $AA51  B3                         PUSHL
  $AA52  D3                         BYTE_DEREF
  $AA53  DA                         AND
  $AA54  D4                         BYTE_POPSTORE
  $AA55  0C                         LOADL_quick   ; inline operand = 12
  $AA56  72                         ADD_qimm   ; inline operand = 2
  $AA57  B3                         PUSHL
  $AA58  0D                         LOADL_quick   ; inline operand = 13
  $AA59  B1                         POPSTORE
  $AA5A  3D                         PUSH_quick   ; inline operand = 13
  $AA5B  0B                         LOADL_quick   ; inline operand = 11
  $AA5C  D6 74 AA                   JUMP_abs               $AA74
 >$AA5F  0B                         LOADL_quick   ; inline operand = 11
  $AA60  D8 6D AA                   JUMPF_abs              $AA6D
  $AA63  3B                         PUSH_quick   ; inline operand = 11
  $AA64  E9 89 BA 02                CALL_abs_imm1          $BA89 (list_tail) {native}, $02
  $AA68  2A                         STORE_quick   ; inline operand = 10
  $AA69  3A                         PUSH_quick   ; inline operand = 10
  $AA6A  D6 70 AA                   JUMP_abs               $AA70
 >$AA6D  0C                         LOADL_quick   ; inline operand = 12
  $AA6E  72                         ADD_qimm   ; inline operand = 2
  $AA6F  B3                         PUSHL
 >$AA70  0D                         LOADL_quick   ; inline operand = 13
  $AA71  B1                         POPSTORE
  $AA72  3D                         PUSH_quick   ; inline operand = 13
  $AA73  40                         LOADL_qimm   ; inline operand = 0
 >$AA74  B1                         POPSTORE
  $AA75  3C                         PUSH_quick   ; inline operand = 12
  $AA76  E9 B9 D4 02                CALL_abs_imm1          $D4B9 (is_field15_set) {bytecode}, $02
  $AA7A  D8 7E AA                   JUMPF_abs              $AA7E
  $AA7D  CF                         RETURN
 >$AA7E  0B                         LOADL_quick   ; inline operand = 11
  $AA7F  D7 92 AA                   JUMPT_abs              $AA92
  $AA82  8D 30                      BYTE_PUSH_imm1         +48
  $AA84  0C                         LOADL_quick   ; inline operand = 12
  $AA85  8F 11                      BYTE_ADD_imm1          +17
  $AA87  B4                         POPR
  $AA88  B3                         PUSHL
  $AA89  D3                         BYTE_DEREF
  $AA8A  DB                         OR
  $AA8B  D4                         BYTE_POPSTORE
  $AA8C  3C                         PUSH_quick   ; inline operand = 12
  $AA8D  39                         PUSH_quick   ; inline operand = 9
  $AA8E  E9 5B A9 04                CALL_abs_imm1          $A95B (link_officer_into_province) {bytecode}, $04
 >$AA92  3D                         PUSH_quick   ; inline operand = 13
  $AA93  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AA97  D8 AA AA                   JUMPF_abs              $AAAA
  $AA9A  3C                         PUSH_quick   ; inline operand = 12
  $AA9B  39                         PUSH_quick   ; inline operand = 9
  $AA9C  E9 CE A9 04                CALL_abs_imm1          $A9CE (unlink_officer_from_list) {bytecode}, $04
  $AAA0  3C                         PUSH_quick   ; inline operand = 12
  $AAA1  09                         LOADL_quick   ; inline operand = 9
  $AAA2  72                         ADD_qimm   ; inline operand = 2
  $AAA3  B0                         DEREF
  $AAA4  B1                         POPSTORE
  $AAA5  09                         LOADL_quick   ; inline operand = 9
  $AAA6  72                         ADD_qimm   ; inline operand = 2
  $AAA7  B3                         PUSHL
  $AAA8  0C                         LOADL_quick   ; inline operand = 12
  $AAA9  B1                         POPSTORE
 >$AAAA  CF                         RETURN

; ============================================================
; sub $AAAB   (frame_off=+0, body @ $AAB0)
; ============================================================
  $AAB0  3C                         PUSH_quick   ; inline operand = 12
  $AAB1  A4 F5 77                   LOADL_abs              $77F5 (free_officer_pool)
  $AAB4  B1                         POPSTORE
  $AAB5  0C                         LOADL_quick   ; inline operand = 12
  $AAB6  8F 13                      BYTE_ADD_imm1          +19
  $AAB8  B3                         PUSHL
  $AAB9  89 FF                      BYTE_LOADL_imm1        -1
  $AABB  B1                         POPSTORE
  $AABC  0C                         LOADL_quick   ; inline operand = 12
  $AABD  A8 F5 77                   STORE_abs              $77F5 (free_officer_pool)
  $AAC0  CF                         RETURN

; ============================================================
; sub $AAC1   (frame_off=-6, body @ $AAC6)
; ============================================================
  $AAC6  0D                         LOADL_quick   ; inline operand = 13
  $AAC7  B0                         DEREF
  $AAC8  2B                         STORE_quick   ; inline operand = 11
  $AAC9  3D                         PUSH_quick   ; inline operand = 13
  $AACA  0C                         LOADL_quick   ; inline operand = 12
  $AACB  72                         ADD_qimm   ; inline operand = 2
  $AACC  B0                         DEREF
  $AACD  B3                         PUSHL
  $AACE  E9 C7 BA 04                CALL_abs_imm1          $BAC7 (list_find) {native}, $04
  $AAD2  2A                         STORE_quick   ; inline operand = 10
  $AAD3  0A                         LOADL_quick   ; inline operand = 10
  $AAD4  D7 EC AA                   JUMPT_abs              $AAEC
  $AAD7  0B                         LOADL_quick   ; inline operand = 11
  $AAD8  D7 E6 AA                   JUMPT_abs              $AAE6
  $AADB  3C                         PUSH_quick   ; inline operand = 12
  $AADC  3D                         PUSH_quick   ; inline operand = 13
  $AADD  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $AAE1  B3                         PUSHL
  $AAE2  E9 CE A9 04                CALL_abs_imm1          $A9CE (unlink_officer_from_list) {bytecode}, $04
 >$AAE6  0C                         LOADL_quick   ; inline operand = 12
  $AAE7  72                         ADD_qimm   ; inline operand = 2
  $AAE8  B3                         PUSHL
  $AAE9  D6 ED AA                   JUMP_abs               $AAED
 >$AAEC  3A                         PUSH_quick   ; inline operand = 10
 >$AAED  0B                         LOADL_quick   ; inline operand = 11
  $AAEE  B1                         POPSTORE
  $AAEF  CF                         RETURN

; ============================================================
; sub $AAF0   (frame_off=+0, body @ $AAF5)
; ============================================================
  $AAF5  61                         PUSH_qimm   ; inline operand = 1
  $AAF6  0C                         LOADL_quick   ; inline operand = 12
  $AAF7  72                         ADD_qimm   ; inline operand = 2
  $AAF8  B4                         POPR
  $AAF9  B3                         PUSHL
  $AAFA  D3                         BYTE_DEREF
  $AAFB  DB                         OR
  $AAFC  D4                         BYTE_POPSTORE
  $AAFD  CF                         RETURN

; ============================================================
; sub $AAFE   (frame_off=+0, body @ $AB03)
; ============================================================
  $AB03  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB06  D1                         DEC
  $AB07  D2                         LSHIFT1
  $AB08  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $AB0B  BB                         ADD
  $AB0C  B3                         PUSHL
  $AB0D  A0 0B 00                   BYTE_LOADL_far         $000B
  $AB10  8C FF 00                   LOADR_imm2             $00FF
  $AB13  C1                         CMPNE
  $AB14  D8 1D AB                   JUMPF_abs              $AB1D
  $AB17  A0 0B 00                   BYTE_LOADL_far         $000B
  $AB1A  D6 27 AB                   JUMP_abs               $AB27
 >$AB1D  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB20  D1                         DEC
  $AB21  D2                         LSHIFT1
  $AB22  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $AB25  BB                         ADD
  $AB26  D3                         BYTE_DEREF
 >$AB27  D4                         BYTE_POPSTORE
  $AB28  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB2B  D1                         DEC
  $AB2C  D2                         LSHIFT1
  $AB2D  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $AB30  BB                         ADD
  $AB31  B3                         PUSHL
  $AB32  A0 0D 00                   BYTE_LOADL_far         $000D
  $AB35  8C FF 00                   LOADR_imm2             $00FF
  $AB38  C1                         CMPNE
  $AB39  D8 42 AB                   JUMPF_abs              $AB42
  $AB3C  A0 0D 00                   BYTE_LOADL_far         $000D
  $AB3F  D6 4C AB                   JUMP_abs               $AB4C
 >$AB42  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB45  D1                         DEC
  $AB46  D2                         LSHIFT1
  $AB47  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $AB4A  BB                         ADD
  $AB4B  D3                         BYTE_DEREF
 >$AB4C  D4                         BYTE_POPSTORE
  $AB4D  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB50  8C 16 79                   LOADR_imm2             $7916 (select_mode)
  $AB53  BB                         ADD
  $AB54  B3                         PUSHL
  $AB55  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB58  8C FF 00                   LOADR_imm2             $00FF
  $AB5B  C1                         CMPNE
  $AB5C  D8 65 AB                   JUMPF_abs              $AB65
  $AB5F  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB62  D6 6D AB                   JUMP_abs               $AB6D
 >$AB65  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB68  8C 16 79                   LOADR_imm2             $7916 (select_mode)
  $AB6B  BB                         ADD
  $AB6C  D3                         BYTE_DEREF
 >$AB6D  D4                         BYTE_POPSTORE
  $AB6E  CF                         RETURN

; ============================================================
; sub $AB6F   (frame_off=-6, body @ $AB74)
; ============================================================
  $AB74  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB77  D2                         LSHIFT1
  $AB78  8C 47 BE                   LOADR_imm2             $BE47 (window_pos_table)
  $AB7B  BB                         ADD
  $AB7C  D3                         BYTE_DEREF
  $AB7D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AB80  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB83  D2                         LSHIFT1
  $AB84  8C 48 BE                   LOADR_imm2             $BE48
  $AB87  BB                         ADD
  $AB88  D3                         BYTE_DEREF
  $AB89  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AB8C  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AB8F  D0                         INC
  $AB90  A9 20 79                   BYTE_STORE_abs         $7920 (open_window_count)
  $AB93  A0 0F 00                   BYTE_LOADL_far         $000F
  $AB96  B3                         PUSHL
  $AB97  A0 0D 00                   BYTE_LOADL_far         $000D
  $AB9A  B3                         PUSHL
  $AB9B  A0 0B 00                   BYTE_LOADL_far         $000B
  $AB9E  B3                         PUSHL
  $AB9F  E9 FE AA 06                CALL_abs_imm1          $AAFE (set_window_origin) {bytecode}, $06
  $ABA3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ABA6  B3                         PUSHL
  $ABA7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABAA  B3                         PUSHL
  $ABAB  A0 0D 00                   BYTE_LOADL_far         $000D
  $ABAE  B3                         PUSHL
  $ABAF  A0 0B 00                   BYTE_LOADL_far         $000B
  $ABB2  B3                         PUSHL
  $ABB3  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $ABB7  A0 0F 00                   BYTE_LOADL_far         $000F
  $ABBA  D2                         LSHIFT1
  $ABBB  D2                         LSHIFT1
  $ABBC  8C 51 BE                   LOADR_imm2             $BE51
  $ABBF  BB                         ADD
  $ABC0  B0                         DEREF
  $ABC1  2A                         STORE_quick   ; inline operand = 10
  $ABC2  A0 0F 00                   BYTE_LOADL_far         $000F
  $ABC5  D2                         LSHIFT1
  $ABC6  D2                         LSHIFT1
  $ABC7  8C 53 BE                   LOADR_imm2             $BE53
  $ABCA  BB                         ADD
  $ABCB  B0                         DEREF
  $ABCC  29                         STORE_quick   ; inline operand = 9
  $ABCD  8E FA 00                   PUSH_imm2              $00FA
  $ABD0  39                         PUSH_quick   ; inline operand = 9
  $ABD1  3A                         PUSH_quick   ; inline operand = 10
  $ABD2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ABD5  B3                         PUSHL
  $ABD6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $ABD9  B3                         PUSHL
  $ABDA  A0 0D 00                   BYTE_LOADL_far         $000D
  $ABDD  B3                         PUSHL
  $ABDE  A0 0B 00                   BYTE_LOADL_far         $000B
  $ABE1  B3                         PUSHL
  $ABE2  68                         PUSH_qimm   ; inline operand = 8
  $ABE3  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $ABE7  A0 0B 00                   BYTE_LOADL_far         $000B
  $ABEA  D0                         INC
  $ABEB  A8 90 7C                   STORE_abs              $7C90 (cursor_x)
  $ABEE  A0 0D 00                   BYTE_LOADL_far         $000D
  $ABF1  D0                         INC
  $ABF2  B3                         PUSHL
  $ABF3  A0 0B 00                   BYTE_LOADL_far         $000B
  $ABF6  D0                         INC
  $ABF7  B3                         PUSHL
  $ABF8  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ABFC  CF                         RETURN

; ============================================================
; sub $ABFD   (frame_off=-2, body @ $AC02)
; ============================================================
  $AC02  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AC05  D7 09 AC                   JUMPT_abs              $AC09
  $AC08  CF                         RETURN
 >$AC09  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AC0C  D1                         DEC
  $AC0D  A9 20 79                   BYTE_STORE_abs         $7920 (open_window_count)
  $AC10  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AC13  8C 17 79                   LOADR_imm2             $7917
  $AC16  BB                         ADD
  $AC17  D3                         BYTE_DEREF
  $AC18  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AC1B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC1E  D2                         LSHIFT1
  $AC1F  8C 48 BE                   LOADR_imm2             $BE48
  $AC22  BB                         ADD
  $AC23  D3                         BYTE_DEREF
  $AC24  B3                         PUSHL
  $AC25  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AC28  D2                         LSHIFT1
  $AC29  8C 47 BE                   LOADR_imm2             $BE47 (window_pos_table)
  $AC2C  BB                         ADD
  $AC2D  D3                         BYTE_DEREF
  $AC2E  B3                         PUSHL
  $AC2F  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AC32  D2                         LSHIFT1
  $AC33  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $AC36  BB                         ADD
  $AC37  D3                         BYTE_DEREF
  $AC38  B3                         PUSHL
  $AC39  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $AC3C  D2                         LSHIFT1
  $AC3D  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $AC40  BB                         ADD
  $AC41  D3                         BYTE_DEREF
  $AC42  B3                         PUSHL
  $AC43  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $AC47  CF                         RETURN

; ============================================================
; sub $AC48   (frame_off=+0, body @ $AC4D)
; ============================================================
  $AC4D  60                         PUSH_qimm   ; inline operand = 0
  $AC4E  60                         PUSH_qimm   ; inline operand = 0
  $AC4F  63                         PUSH_qimm   ; inline operand = 3
  $AC50  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $AC54  8E FF 00                   PUSH_imm2              $00FF
  $AC57  0E                         LOADL_quick   ; inline operand = 14
  $AC58  1F                         LOADR_quick   ; inline operand = 15
  $AC59  B5                         MULT
  $AC5A  8C AC 7D                   LOADR_imm2             $7DAC
  $AC5D  BB                         ADD
  $AC5E  B3                         PUSHL
  $AC5F  8E AC 7D                   PUSH_imm2              $7DAC
  $AC62  3F                         PUSH_quick   ; inline operand = 15
  $AC63  3E                         PUSH_quick   ; inline operand = 14
  $AC64  3D                         PUSH_quick   ; inline operand = 13
  $AC65  3C                         PUSH_quick   ; inline operand = 12
  $AC66  8D 18                      BYTE_PUSH_imm1         +24
  $AC68  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $AC6C  61                         PUSH_qimm   ; inline operand = 1
  $AC6D  60                         PUSH_qimm   ; inline operand = 0
  $AC6E  63                         PUSH_qimm   ; inline operand = 3
  $AC6F  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $AC73  CF                         RETURN

; ============================================================
; sub $AC74   (frame_off=+0, body @ $AC79)
; ============================================================
  $AC79  60                         PUSH_qimm   ; inline operand = 0
  $AC7A  60                         PUSH_qimm   ; inline operand = 0
  $AC7B  63                         PUSH_qimm   ; inline operand = 3
  $AC7C  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $AC80  8E FF 00                   PUSH_imm2              $00FF
  $AC83  0E                         LOADL_quick   ; inline operand = 14
  $AC84  1F                         LOADR_quick   ; inline operand = 15
  $AC85  B5                         MULT
  $AC86  8C AC 7D                   LOADR_imm2             $7DAC
  $AC89  BB                         ADD
  $AC8A  B3                         PUSHL
  $AC8B  8E AC 7D                   PUSH_imm2              $7DAC
  $AC8E  3F                         PUSH_quick   ; inline operand = 15
  $AC8F  3E                         PUSH_quick   ; inline operand = 14
  $AC90  3D                         PUSH_quick   ; inline operand = 13
  $AC91  3C                         PUSH_quick   ; inline operand = 12
  $AC92  68                         PUSH_qimm   ; inline operand = 8
  $AC93  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $AC97  61                         PUSH_qimm   ; inline operand = 1
  $AC98  60                         PUSH_qimm   ; inline operand = 0
  $AC99  63                         PUSH_qimm   ; inline operand = 3
  $AC9A  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $AC9E  CF                         RETURN

; ============================================================
; sub $AC9F   (frame_off=-6, body @ $ACA4)
; ============================================================
  $ACA4  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $ACA7  8C 16 79                   LOADR_imm2             $7916 (select_mode)
  $ACAA  BB                         ADD
  $ACAB  D3                         BYTE_DEREF
  $ACAC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $ACAF  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $ACB2  D1                         DEC
  $ACB3  D2                         LSHIFT1
  $ACB4  8C 1A 79                   LOADR_imm2             $791A (window_origin_x)
  $ACB7  BB                         ADD
  $ACB8  D3                         BYTE_DEREF
  $ACB9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $ACBC  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $ACBF  D1                         DEC
  $ACC0  D2                         LSHIFT1
  $ACC1  8C 1B 79                   LOADR_imm2             $791B (window_origin_y)
  $ACC4  BB                         ADD
  $ACC5  D3                         BYTE_DEREF
  $ACC6  A2 FC FF                   BYTE_STORE_far         $FFFC
  $ACC9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ACCC  D2                         LSHIFT1
  $ACCD  8C 47 BE                   LOADR_imm2             $BE47 (window_pos_table)
  $ACD0  BB                         ADD
  $ACD1  D3                         BYTE_DEREF
  $ACD2  A2 FB FF                   BYTE_STORE_far         $FFFB
  $ACD5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $ACD8  D2                         LSHIFT1
  $ACD9  8C 48 BE                   LOADR_imm2             $BE48
  $ACDC  BB                         ADD
  $ACDD  D3                         BYTE_DEREF
  $ACDE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $ACE1  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $ACE4  B3                         PUSHL
  $ACE5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ACE8  B3                         PUSHL
  $ACE9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ACEC  B3                         PUSHL
  $ACED  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ACF0  B3                         PUSHL
  $ACF1  E9 48 AC 08                CALL_abs_imm1          $AC48 (save_screen_region) {bytecode}, $08
  $ACF5  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $ACF8  B3                         PUSHL
  $ACF9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $ACFC  B3                         PUSHL
  $ACFD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AD00  B3                         PUSHL
  $AD01  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AD04  B3                         PUSHL
  $AD05  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $AD09  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AD0C  B3                         PUSHL
  $AD0D  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AD10  B3                         PUSHL
  $AD11  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD14  B3                         PUSHL
  $AD15  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD18  B3                         PUSHL
  $AD19  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $AD1D  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AD20  B3                         PUSHL
  $AD21  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AD24  B3                         PUSHL
  $AD25  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD28  B3                         PUSHL
  $AD29  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD2C  B3                         PUSHL
  $AD2D  E9 74 AC 08                CALL_abs_imm1          $AC74 (restore_screen_region) {bytecode}, $08
  $AD31  8E FF 00                   PUSH_imm2              $00FF
  $AD34  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD37  B3                         PUSHL
  $AD38  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD3B  B3                         PUSHL
  $AD3C  E9 FE AA 06                CALL_abs_imm1          $AAFE (set_window_origin) {bytecode}, $06
  $AD40  CF                         RETURN

; ============================================================
; sub $AD41   (frame_off=+0, body @ $AD46)
; ============================================================
  $AD46  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD49  D5 FF FF 06 00 73 AD 5C AD 5C AD 5C ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 1=>$AD5C 2=>$AD5C 3=>$AD5C 4=>$AD64 5=>$AD68 6=>$AD6C default=>$AD73
 >$AD5C  A0 0D 00                   BYTE_LOADL_far         $000D
  $AD5F  1C                         LOADR_quick   ; inline operand = 12
  $AD60  BB                         ADD
  $AD61  73                         ADD_qimm   ; inline operand = 3
  $AD62  D3                         BYTE_DEREF
  $AD63  CF                         RETURN
 >$AD64  0C                         LOADL_quick   ; inline operand = 12
  $AD65  7C                         ADD_qimm   ; inline operand = 12
  $AD66  B0                         DEREF
  $AD67  CF                         RETURN
 >$AD68  0C                         LOADL_quick   ; inline operand = 12
  $AD69  78                         ADD_qimm   ; inline operand = 8
  $AD6A  D3                         BYTE_DEREF
  $AD6B  CF                         RETURN
 >$AD6C  0C                         LOADL_quick   ; inline operand = 12
  $AD6D  7E                         ADD_qimm   ; inline operand = 14
  $AD6E  B0                         DEREF
  $AD6F  8B 64                      BYTE_LOADR_imm1        +100
  $AD71  B8                         UDIV
  $AD72  CF                         RETURN
 >$AD73  CF                         RETURN

; ============================================================
; sub $AD74   (frame_off=-6, body @ $AD79)
; ============================================================
  $AD79  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD7C  D2                         LSHIFT1
  $AD7D  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AD80  BB                         ADD
  $AD81  B0                         DEREF
  $AD82  2B                         STORE_quick   ; inline operand = 11
  $AD83  A0 0B 00                   BYTE_LOADL_far         $000B
  $AD86  57                         LOADR_qimm   ; inline operand = 7
  $AD87  DA                         AND
  $AD88  D2                         LSHIFT1
  $AD89  76                         ADD_qimm   ; inline operand = 6
  $AD8A  29                         STORE_quick   ; inline operand = 9
  $AD8B  60                         PUSH_qimm   ; inline operand = 0
  $AD8C  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $AD90  A5 22 79                   BYTE_LOADL_abs         $7922 (roster_scroll)
  $AD93  51                         LOADR_qimm   ; inline operand = 1
  $AD94  DA                         AND
  $AD95  D8 A5 AD                   JUMPF_abs              $ADA5
  $AD98  3B                         PUSH_quick   ; inline operand = 11
  $AD99  E9 41 D5 02                CALL_abs_imm1          $D541 (is_field2_bit0) {bytecode}, $02
  $AD9D  D8 A5 AD                   JUMPF_abs              $ADA5
  $ADA0  63                         PUSH_qimm   ; inline operand = 3
  $ADA1  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
 >$ADA5  A5 22 79                   BYTE_LOADL_abs         $7922 (roster_scroll)
  $ADA8  52                         LOADR_qimm   ; inline operand = 2
  $ADA9  DA                         AND
  $ADAA  D8 BA AD                   JUMPF_abs              $ADBA
  $ADAD  3B                         PUSH_quick   ; inline operand = 11
  $ADAE  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $ADB2  D7 BA AD                   JUMPT_abs              $ADBA
  $ADB5  61                         PUSH_qimm   ; inline operand = 1
  $ADB6  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
 >$ADBA  39                         PUSH_quick   ; inline operand = 9
  $ADBB  68                         PUSH_qimm   ; inline operand = 8
  $ADBC  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADC0  62                         PUSH_qimm   ; inline operand = 2
  $ADC1  3B                         PUSH_quick   ; inline operand = 11
  $ADC2  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ADC6  B3                         PUSHL
  $ADC7  8E 66 BE                   PUSH_imm2              $BE66
  $ADCA  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $ADCE  09                         LOADL_quick   ; inline operand = 9
  $ADCF  D0                         INC
  $ADD0  B3                         PUSHL
  $ADD1  64                         PUSH_qimm   ; inline operand = 4
  $ADD2  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADD6  63                         PUSH_qimm   ; inline operand = 3
  $ADD7  3B                         PUSH_quick   ; inline operand = 11
  $ADD8  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $ADDC  B3                         PUSHL
  $ADDD  A0 0B 00                   BYTE_LOADL_far         $000B
  $ADE0  D0                         INC
  $ADE1  B3                         PUSHL
  $ADE2  8E 6B BE                   PUSH_imm2              $BE6B
  $ADE5  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $ADE9  60                         PUSH_qimm   ; inline operand = 0
  $ADEA  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $ADEE  39                         PUSH_quick   ; inline operand = 9
  $ADEF  8D 12                      BYTE_PUSH_imm1         +18
  $ADF1  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $ADF5  A0 0D 00                   BYTE_LOADL_far         $000D
  $ADF8  55                         LOADR_qimm   ; inline operand = 5
  $ADF9  C0                         CMPEQ
  $ADFA  D8 0F AE                   JUMPF_abs              $AE0F
  $ADFD  3B                         PUSH_quick   ; inline operand = 11
  $ADFE  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $AE02  D8 0F AE                   JUMPF_abs              $AE0F
  $AE05  8E 75 BE                   PUSH_imm2              $BE75
  $AE08  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $AE0C  D6 26 AE                   JUMP_abs               $AE26
 >$AE0F  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE12  D8 26 AE                   JUMPF_abs              $AE26
  $AE15  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE18  B3                         PUSHL
  $AE19  3B                         PUSH_quick   ; inline operand = 11
  $AE1A  E9 41 AD 04                CALL_abs_imm1          $AD41 (get_officer_display_stat) {bytecode}, $04
  $AE1E  B3                         PUSHL
  $AE1F  8E 79 BE                   PUSH_imm2              $BE79
  $AE22  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
 >$AE26  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE29  D8 50 AE                   JUMPF_abs              $AE50
  $AE2C  39                         PUSH_quick   ; inline operand = 9
  $AE2D  66                         PUSH_qimm   ; inline operand = 6
  $AE2E  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AE32  63                         PUSH_qimm   ; inline operand = 3
  $AE33  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $AE37  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE3A  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $AE3D  BB                         ADD
  $AE3E  D3                         BYTE_DEREF
  $AE3F  D8 48 AE                   JUMPF_abs              $AE48
  $AE42  8A 7D BE                   LOADL_imm2             $BE7D
  $AE45  D6 4B AE                   JUMP_abs               $AE4B
 >$AE48  8A 7F BE                   LOADL_imm2             $BE7F
 >$AE4B  B3                         PUSHL
  $AE4C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AE50  60                         PUSH_qimm   ; inline operand = 0
  $AE51  E9 0D C4 02                CALL_abs_imm1          $C40D (set_text_color_clamp3) {bytecode}, $02
  $AE55  CF                         RETURN

; ============================================================
; sub $AE56   (frame_off=-2, body @ $AE5B)
; ============================================================
  $AE5B  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE5E  D1                         DEC
  $AE5F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE62  65                         PUSH_qimm   ; inline operand = 5
  $AE63  65                         PUSH_qimm   ; inline operand = 5
  $AE64  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $AE68  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE6B  D2                         LSHIFT1
  $AE6C  8C 81 BE                   LOADR_imm2             $BE81
  $AE6F  BB                         ADD
  $AE70  B0                         DEREF
  $AE71  B3                         PUSHL
  $AE72  8E B2 BE                   PUSH_imm2              $BEB2 (msg_no_name)
  $AE75  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
 >$AE79  A0 0F 00                   BYTE_LOADL_far         $000F
  $AE7C  B3                         PUSHL
  $AE7D  A0 0D 00                   BYTE_LOADL_far         $000D
  $AE80  B3                         PUSHL
  $AE81  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE84  B3                         PUSHL
  $AE85  E9 74 AD 06                CALL_abs_imm1          $AD74 (draw_officer_roster_row) {bytecode}, $06
  $AE89  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE8C  D0                         INC
  $AE8D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE90  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE93  D2                         LSHIFT1
  $AE94  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $AE97  BB                         ADD
  $AE98  B0                         DEREF
  $AE99  D8 A4 AE                   JUMPF_abs              $AEA4
  $AE9C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE9F  57                         LOADR_qimm   ; inline operand = 7
  $AEA0  DA                         AND
  $AEA1  D7 79 AE                   JUMPT_abs              $AE79
 >$AEA4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEA7  57                         LOADR_qimm   ; inline operand = 7
  $AEA8  DA                         AND
  $AEA9  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AEAC  D8 C8 AE                   JUMPF_abs              $AEC8
  $AEAF  60                         PUSH_qimm   ; inline operand = 0
  $AEB0  60                         PUSH_qimm   ; inline operand = 0
  $AEB1  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AEB4  B3                         PUSHL
  $AEB5  48                         LOADL_qimm   ; inline operand = 8
  $AEB6  B4                         POPR
  $AEB7  BC                         SUB
  $AEB8  D2                         LSHIFT1
  $AEB9  B3                         PUSHL
  $AEBA  8D 12                      BYTE_PUSH_imm1         +18
  $AEBC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AEBF  D2                         LSHIFT1
  $AEC0  76                         ADD_qimm   ; inline operand = 6
  $AEC1  B3                         PUSHL
  $AEC2  63                         PUSH_qimm   ; inline operand = 3
  $AEC3  67                         PUSH_qimm   ; inline operand = 7
  $AEC4  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$AEC8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AECB  CF                         RETURN

; ============================================================
; sub $AECC   (frame_off=+0, body @ $AED1)
; ============================================================
  $AED1  60                         PUSH_qimm   ; inline operand = 0
  $AED2  8E E9 00                   PUSH_imm2              $00E9
  $AED5  8E 26 79                   PUSH_imm2              $7926 (select_flags)
  $AED8  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $AEDC  CF                         RETURN

; ============================================================
; sub $AEDD   (frame_off=-2, body @ $AEE2)
; ============================================================
  $AEE2  8E E2 BE                   PUSH_imm2              $BEE2
  $AEE5  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AEE9  A0 0B 00                   BYTE_LOADL_far         $000B
  $AEEC  D5 00 00 04 00 2A AF FB AE 41 AF 54 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$AEFB 1=>$AF41 2=>$AF54 3=>$AF78 default=>$AF2A
 >$AEFB  A0 0D 00                   BYTE_LOADL_far         $000D
  $AEFE  8C C1 BE                   LOADR_imm2             $BEC1
  $AF01  BB                         ADD
  $AF02  D3                         BYTE_DEREF
  $AF03  2B                         STORE_quick   ; inline operand = 11
  $AF04  0B                         LOADL_quick   ; inline operand = 11
  $AF05  D5 00 00 04 00 23 AF 14 AF 2B AF 3D ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$AF14 1=>$AF2B 2=>$AF3D 3=>$AF1B default=>$AF23
 >$AF14  8E E6 BE                   PUSH_imm2              $BEE6 (msg_who_will)
  $AF17  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AF1B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF1E  B3                         PUSHL
 >$AF1F  E9 4F D2 02                CALL_abs_imm1          $D24F (draw_banked_message) {bytecode}, $02
 >$AF23  8E F6 BE                   PUSH_imm2              $BEF6
  $AF26  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$AF2A  CF                         RETURN
 >$AF2B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AF2E  B3                         PUSHL
  $AF2F  E9 4F D2 02                CALL_abs_imm1          $D24F (draw_banked_message) {bytecode}, $02
  $AF33  8E F0 BE                   PUSH_imm2              $BEF0 (msg_whom)
  $AF36  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AF3A  D6 23 AF                   JUMP_abs               $AF23
 >$AF3D  69                         PUSH_qimm   ; inline operand = 9
  $AF3E  D6 1F AF                   JUMP_abs               $AF1F
 >$AF41  60                         PUSH_qimm   ; inline operand = 0
  $AF42  AA 23 79                   PUSH_abs               $7923
  $AF45  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF49  B3                         PUSHL
  $AF4A  8E F8 BE                   PUSH_imm2              $BEF8
 >$AF4D  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $AF51  D6 2A AF                   JUMP_abs               $AF2A
 >$AF54  A5 25 79                   BYTE_LOADL_abs         $7925 (roster_cursor)
  $AF57  D0                         INC
  $AF58  B3                         PUSHL
  $AF59  60                         PUSH_qimm   ; inline operand = 0
  $AF5A  A5 25 79                   BYTE_LOADL_abs         $7925 (roster_cursor)
  $AF5D  B3                         PUSHL
  $AF5E  E9 E2 E1 02                CALL_abs_imm1          $E1E2 (province_index_to_ptr) {bytecode}, $02
  $AF62  B3                         PUSHL
  $AF63  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $AF67  B0                         DEREF
  $AF68  B3                         PUSHL
  $AF69  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF6D  B3                         PUSHL
  $AF6E  8E 0E BF                   PUSH_imm2              $BF0E (msg_master_who_will_rule_province)
  $AF71  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $AF75  D6 2A AF                   JUMP_abs               $AF2A
 >$AF78  60                         PUSH_qimm   ; inline operand = 0
  $AF79  AA 23 79                   PUSH_abs               $7923
  $AF7C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $AF80  B3                         PUSHL
  $AF81  8E 35 BF                   PUSH_imm2              $BF35
  $AF84  D6 4D AF                   JUMP_abs               $AF4D

; ============================================================
; sub $AF87   (frame_off=+0, body @ $AF8C)
; ============================================================
  $AF8C  60                         PUSH_qimm   ; inline operand = 0
  $AF8D  60                         PUSH_qimm   ; inline operand = 0
  $AF8E  64                         PUSH_qimm   ; inline operand = 4
  $AF8F  8D 1A                      BYTE_PUSH_imm1         +26
  $AF91  8D 16                      BYTE_PUSH_imm1         +22
  $AF93  63                         PUSH_qimm   ; inline operand = 3
  $AF94  67                         PUSH_qimm   ; inline operand = 7
  $AF95  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $AF99  8E 46 BF                   PUSH_imm2              $BF46
  $AF9C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $AFA0  CF                         RETURN

; ============================================================
; sub $AFA1   (frame_off=+0, body @ $AFA6)
; ============================================================
  $AFA6  8D 1E                      BYTE_PUSH_imm1         +30
  $AFA8  8D 20                      BYTE_PUSH_imm1         +32
  $AFAA  60                         PUSH_qimm   ; inline operand = 0
  $AFAB  60                         PUSH_qimm   ; inline operand = 0
  $AFAC  E9 8A CE 08                CALL_abs_imm1          $CE8A (vram_buffer_alloc) {bytecode}, $08
  $AFB0  8D 10                      BYTE_PUSH_imm1         +16
  $AFB2  60                         PUSH_qimm   ; inline operand = 0
  $AFB3  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $AFB7  61                         PUSH_qimm   ; inline operand = 1
  $AFB8  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $AFBC  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $AFBF  CF                         RETURN

; ============================================================
; sub $AFC0   (frame_off=+0, body @ $AFC5)
; ============================================================
  $AFC5  A5 88 7C                   BYTE_LOADL_abs         $7C88 (officer_select_keep)
  $AFC8  D7 EB AF                   JUMPT_abs              $AFEB
  $AFCB  8D 10                      BYTE_PUSH_imm1         +16
  $AFCD  60                         PUSH_qimm   ; inline operand = 0
  $AFCE  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $AFD2  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $AFD5  60                         PUSH_qimm   ; inline operand = 0
  $AFD6  E9 98 CF 02                CALL_abs_imm1          $CF98 (set_screen_enable) {bytecode}, $02
  $AFDA  8D 1E                      BYTE_PUSH_imm1         +30
  $AFDC  8D 20                      BYTE_PUSH_imm1         +32
  $AFDE  60                         PUSH_qimm   ; inline operand = 0
  $AFDF  60                         PUSH_qimm   ; inline operand = 0
  $AFE0  E9 2C CF 08                CALL_abs_imm1          $CF2C (vram_buffer_free) {bytecode}, $08
  $AFE4  8D 10                      BYTE_PUSH_imm1         +16
  $AFE6  60                         PUSH_qimm   ; inline operand = 0
  $AFE7  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
 >$AFEB  40                         LOADL_qimm   ; inline operand = 0
  $AFEC  A9 88 7C                   BYTE_STORE_abs         $7C88 (officer_select_keep)
  $AFEF  CF                         RETURN

; ============================================================
; sub $AFF0   (frame_off=+0, body @ $AFF5)
; ============================================================
  $AFF5  8E F5 00                   PUSH_imm2              $00F5
  $AFF8  8E C8 B9                   PUSH_imm2              $B9C8
  $AFFB  A0 0F 00                   BYTE_LOADL_far         $000F
  $AFFE  D2                         LSHIFT1
  $AFFF  D2                         LSHIFT1
  $B000  8C AC B9                   LOADR_imm2             $B9AC
  $B003  BB                         ADD
  $B004  B3                         PUSHL
  $B005  62                         PUSH_qimm   ; inline operand = 2
  $B006  62                         PUSH_qimm   ; inline operand = 2
  $B007  A0 0D 00                   BYTE_LOADL_far         $000D
  $B00A  B3                         PUSHL
  $B00B  A0 0B 00                   BYTE_LOADL_far         $000B
  $B00E  B3                         PUSHL
  $B00F  68                         PUSH_qimm   ; inline operand = 8
  $B010  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $B014  CF                         RETURN

; ============================================================
; sub $B015   (frame_off=-1, body @ $B01A)
; ============================================================
  $B01A  A0 11 00                   BYTE_LOADL_far         $0011
  $B01D  D8 2E B0                   JUMPF_abs              $B02E
  $B020  0E                         LOADL_quick   ; inline operand = 14
  $B021  55                         LOADR_qimm   ; inline operand = 5
  $B022  C8                         UCMPGT
  $B023  D8 2A B0                   JUMPF_abs              $B02A
  $B026  40                         LOADL_qimm   ; inline operand = 0
  $B027  D6 39 B0                   JUMP_abs               $B039
 >$B02A  42                         LOADL_qimm   ; inline operand = 2
  $B02B  D6 39 B0                   JUMP_abs               $B039
 >$B02E  0E                         LOADL_quick   ; inline operand = 14
  $B02F  55                         LOADR_qimm   ; inline operand = 5
  $B030  C8                         UCMPGT
  $B031  D8 38 B0                   JUMPF_abs              $B038
  $B034  41                         LOADL_qimm   ; inline operand = 1
  $B035  D6 39 B0                   JUMP_abs               $B039
 >$B038  43                         LOADL_qimm   ; inline operand = 3
 >$B039  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B03C  8E F5 00                   PUSH_imm2              $00F5
  $B03F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B042  5E                         LOADR_qimm   ; inline operand = 14
  $B043  B5                         MULT
  $B044  8C 64 B8                   LOADR_imm2             $B864
  $B047  BB                         ADD
  $B048  B3                         PUSHL
  $B049  0E                         LOADL_quick   ; inline operand = 14
  $B04A  5E                         LOADR_qimm   ; inline operand = 14
  $B04B  B5                         MULT
  $B04C  8C 9C B8                   LOADR_imm2             $B89C
  $B04F  BB                         ADD
  $B050  B3                         PUSHL
  $B051  62                         PUSH_qimm   ; inline operand = 2
  $B052  67                         PUSH_qimm   ; inline operand = 7
  $B053  A0 0D 00                   BYTE_LOADL_far         $000D
  $B056  B3                         PUSHL
  $B057  A0 0B 00                   BYTE_LOADL_far         $000B
  $B05A  B3                         PUSHL
  $B05B  68                         PUSH_qimm   ; inline operand = 8
  $B05C  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $B060  CF                         RETURN

; ============================================================
; sub $B061   (frame_off=+0, body @ $B066)
; ============================================================
  $B066  8D 2C                      BYTE_PUSH_imm1         +44
  $B068  8D 3A                      BYTE_PUSH_imm1         +58
  $B06A  61                         PUSH_qimm   ; inline operand = 1
  $B06B  61                         PUSH_qimm   ; inline operand = 1
  $B06C  63                         PUSH_qimm   ; inline operand = 3
  $B06D  62                         PUSH_qimm   ; inline operand = 2
  $B06E  67                         PUSH_qimm   ; inline operand = 7
  $B06F  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B073  8D 2C                      BYTE_PUSH_imm1         +44
  $B075  8D 3B                      BYTE_PUSH_imm1         +59
  $B077  61                         PUSH_qimm   ; inline operand = 1
  $B078  8D 1A                      BYTE_PUSH_imm1         +26
  $B07A  63                         PUSH_qimm   ; inline operand = 3
  $B07B  63                         PUSH_qimm   ; inline operand = 3
  $B07C  67                         PUSH_qimm   ; inline operand = 7
  $B07D  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B081  8D 2C                      BYTE_PUSH_imm1         +44
  $B083  8D 3C                      BYTE_PUSH_imm1         +60
  $B085  61                         PUSH_qimm   ; inline operand = 1
  $B086  61                         PUSH_qimm   ; inline operand = 1
  $B087  63                         PUSH_qimm   ; inline operand = 3
  $B088  8D 1D                      BYTE_PUSH_imm1         +29
  $B08A  67                         PUSH_qimm   ; inline operand = 7
  $B08B  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B08F  8D 2C                      BYTE_PUSH_imm1         +44
  $B091  8D 3F                      BYTE_PUSH_imm1         +63
  $B093  8D 16                      BYTE_PUSH_imm1         +22
  $B095  61                         PUSH_qimm   ; inline operand = 1
  $B096  64                         PUSH_qimm   ; inline operand = 4
  $B097  8D 1D                      BYTE_PUSH_imm1         +29
  $B099  67                         PUSH_qimm   ; inline operand = 7
  $B09A  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B09E  8D 2C                      BYTE_PUSH_imm1         +44
  $B0A0  8D 42                      BYTE_PUSH_imm1         +66
  $B0A2  61                         PUSH_qimm   ; inline operand = 1
  $B0A3  61                         PUSH_qimm   ; inline operand = 1
  $B0A4  8D 1A                      BYTE_PUSH_imm1         +26
  $B0A6  8D 1D                      BYTE_PUSH_imm1         +29
  $B0A8  67                         PUSH_qimm   ; inline operand = 7
  $B0A9  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0AD  8D 2C                      BYTE_PUSH_imm1         +44
  $B0AF  8D 41                      BYTE_PUSH_imm1         +65
  $B0B1  61                         PUSH_qimm   ; inline operand = 1
  $B0B2  8D 1A                      BYTE_PUSH_imm1         +26
  $B0B4  8D 1A                      BYTE_PUSH_imm1         +26
  $B0B6  63                         PUSH_qimm   ; inline operand = 3
  $B0B7  67                         PUSH_qimm   ; inline operand = 7
  $B0B8  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0BC  8D 2C                      BYTE_PUSH_imm1         +44
  $B0BE  8D 40                      BYTE_PUSH_imm1         +64
  $B0C0  61                         PUSH_qimm   ; inline operand = 1
  $B0C1  61                         PUSH_qimm   ; inline operand = 1
  $B0C2  8D 1A                      BYTE_PUSH_imm1         +26
  $B0C4  62                         PUSH_qimm   ; inline operand = 2
  $B0C5  67                         PUSH_qimm   ; inline operand = 7
  $B0C6  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0CA  8D 2C                      BYTE_PUSH_imm1         +44
  $B0CC  8D 3D                      BYTE_PUSH_imm1         +61
  $B0CE  8D 16                      BYTE_PUSH_imm1         +22
  $B0D0  61                         PUSH_qimm   ; inline operand = 1
  $B0D1  64                         PUSH_qimm   ; inline operand = 4
  $B0D2  62                         PUSH_qimm   ; inline operand = 2
  $B0D3  67                         PUSH_qimm   ; inline operand = 7
  $B0D4  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0D8  8D 2C                      BYTE_PUSH_imm1         +44
  $B0DA  8D 3B                      BYTE_PUSH_imm1         +59
  $B0DC  61                         PUSH_qimm   ; inline operand = 1
  $B0DD  8D 1A                      BYTE_PUSH_imm1         +26
  $B0DF  8D 16                      BYTE_PUSH_imm1         +22
  $B0E1  63                         PUSH_qimm   ; inline operand = 3
  $B0E2  67                         PUSH_qimm   ; inline operand = 7
  $B0E3  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $B0E7  CF                         RETURN

; ============================================================
; sub $B0E8   (frame_off=+0, body @ $B0ED)
; ============================================================
  $B0ED  AC 61 B0                   CALL_abs               $B061 (draw_map_frame) {bytecode}
  $B0F0  61                         PUSH_qimm   ; inline operand = 1
  $B0F1  65                         PUSH_qimm   ; inline operand = 5
  $B0F2  6A                         PUSH_qimm   ; inline operand = 10
  $B0F3  8D 15                      BYTE_PUSH_imm1         +21
  $B0F5  E9 15 B0 08                CALL_abs_imm1          $B015 (draw_labeled_box) {bytecode}, $08
  $B0F9  61                         PUSH_qimm   ; inline operand = 1
  $B0FA  60                         PUSH_qimm   ; inline operand = 0
  $B0FB  6D                         PUSH_qimm   ; inline operand = 13
  $B0FC  8D 15                      BYTE_PUSH_imm1         +21
  $B0FE  E9 15 B0 08                CALL_abs_imm1          $B015 (draw_labeled_box) {bytecode}, $08
  $B102  61                         PUSH_qimm   ; inline operand = 1
  $B103  66                         PUSH_qimm   ; inline operand = 6
  $B104  8D 10                      BYTE_PUSH_imm1         +16
  $B106  8D 15                      BYTE_PUSH_imm1         +21
  $B108  E9 15 B0 08                CALL_abs_imm1          $B015 (draw_labeled_box) {bytecode}, $08
  $B10C  CF                         RETURN

; ============================================================
; sub $B10D   (frame_off=+0, body @ $B112)
; ============================================================
  $B112  8D 19                      BYTE_PUSH_imm1         +25
  $B114  63                         PUSH_qimm   ; inline operand = 3
  $B115  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B119  A0 0B 00                   BYTE_LOADL_far         $000B
  $B11C  B3                         PUSHL
  $B11D  8E 4E BF                   PUSH_imm2              $BF4E (msg_c0_generals_chosen)
  $B120  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B124  CF                         RETURN

; ============================================================
; sub $B125   (frame_off=-9, body @ $B12A)
; ============================================================
  $B12A  40                         LOADL_qimm   ; inline operand = 0
  $B12B  29                         STORE_quick   ; inline operand = 9
  $B12C  2B                         STORE_quick   ; inline operand = 11
  $B12D  0C                         LOADL_quick   ; inline operand = 12
  $B12E  B0                         DEREF
 >$B12F  2A                         STORE_quick   ; inline operand = 10
 >$B130  0B                         LOADL_quick   ; inline operand = 11
  $B131  51                         LOADR_qimm   ; inline operand = 1
  $B132  C0                         CMPEQ
  $B133  D8 3A B1                   JUMPF_abs              $B13A
  $B136  0A                         LOADL_quick   ; inline operand = 10
  $B137  D6 43 B1                   JUMP_abs               $B143
 >$B13A  0B                         LOADL_quick   ; inline operand = 11
  $B13B  D7 42 B1                   JUMPT_abs              $B142
  $B13E  45                         LOADL_qimm   ; inline operand = 5
  $B13F  D6 43 B1                   JUMP_abs               $B143
 >$B142  46                         LOADL_qimm   ; inline operand = 6
 >$B143  29                         STORE_quick   ; inline operand = 9
  $B144  0B                         LOADL_quick   ; inline operand = 11
  $B145  53                         LOADR_qimm   ; inline operand = 3
  $B146  B5                         MULT
  $B147  7A                         ADD_qimm   ; inline operand = 10
  $B148  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B14B  60                         PUSH_qimm   ; inline operand = 0
  $B14C  39                         PUSH_quick   ; inline operand = 9
  $B14D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B150  B3                         PUSHL
  $B151  8D 15                      BYTE_PUSH_imm1         +21
  $B153  E9 15 B0 08                CALL_abs_imm1          $B015 (draw_labeled_box) {bytecode}, $08
 >$B157  60                         PUSH_qimm   ; inline operand = 0
  $B158  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B15C  D7 57 B1                   JUMPT_abs              $B157
 >$B15F  60                         PUSH_qimm   ; inline operand = 0
  $B160  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B164  28                         STORE_quick   ; inline operand = 8
  $B165  D8 5F B1                   JUMPF_abs              $B15F
  $B168  08                         LOADL_quick   ; inline operand = 8
  $B169  8C 80 00                   LOADR_imm2             $0080
  $B16C  C1                         CMPNE
  $B16D  D8 7C B1                   JUMPF_abs              $B17C
  $B170  61                         PUSH_qimm   ; inline operand = 1
  $B171  39                         PUSH_quick   ; inline operand = 9
  $B172  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B175  B3                         PUSHL
  $B176  8D 15                      BYTE_PUSH_imm1         +21
  $B178  E9 15 B0 08                CALL_abs_imm1          $B015 (draw_labeled_box) {bytecode}, $08
 >$B17C  08                         LOADL_quick   ; inline operand = 8
  $B17D  D9 06 00 01 00 9A B1 02 00 9F B1 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$B19A 2=>$B19F 16=>$B1A4 32=>$B1B6 64=>$B19F 128=>$B1C1 default=>$B130
 >$B19A  3C                         PUSH_quick   ; inline operand = 12
  $B19B  0A                         LOADL_quick   ; inline operand = 10
  $B19C  B1                         POPSTORE
  $B19D  0B                         LOADL_quick   ; inline operand = 11
  $B19E  CF                         RETURN
 >$B19F  3C                         PUSH_quick   ; inline operand = 12
  $B1A0  0A                         LOADL_quick   ; inline operand = 10
  $B1A1  B1                         POPSTORE
  $B1A2  43                         LOADL_qimm   ; inline operand = 3
  $B1A3  CF                         RETURN
 >$B1A4  0B                         LOADL_quick   ; inline operand = 11
  $B1A5  D8 AD B1                   JUMPF_abs              $B1AD
  $B1A8  0B                         LOADL_quick   ; inline operand = 11
  $B1A9  D1                         DEC
  $B1AA  D6 B2 B1                   JUMP_abs               $B1B2
 >$B1AD  42                         LOADL_qimm   ; inline operand = 2
  $B1AE  D6 B2 B1                   JUMP_abs               $B1B2
 >$B1B1  40                         LOADL_qimm   ; inline operand = 0
 >$B1B2  2B                         STORE_quick   ; inline operand = 11
  $B1B3  D6 30 B1                   JUMP_abs               $B130
 >$B1B6  0B                         LOADL_quick   ; inline operand = 11
  $B1B7  52                         LOADR_qimm   ; inline operand = 2
  $B1B8  C0                         CMPEQ
  $B1B9  D7 B1 B1                   JUMPT_abs              $B1B1
  $B1BC  0B                         LOADL_quick   ; inline operand = 11
  $B1BD  D0                         INC
  $B1BE  D6 B2 B1                   JUMP_abs               $B1B2
 >$B1C1  0B                         LOADL_quick   ; inline operand = 11
  $B1C2  51                         LOADR_qimm   ; inline operand = 1
  $B1C3  C0                         CMPEQ
  $B1C4  D8 30 B1                   JUMPF_abs              $B130
  $B1C7  0A                         LOADL_quick   ; inline operand = 10
  $B1C8  54                         LOADR_qimm   ; inline operand = 4
  $B1C9  C0                         CMPEQ
  $B1CA  D8 D1 B1                   JUMPF_abs              $B1D1
  $B1CD  40                         LOADL_qimm   ; inline operand = 0
  $B1CE  D6 2F B1                   JUMP_abs               $B12F
 >$B1D1  0A                         LOADL_quick   ; inline operand = 10
  $B1D2  D0                         INC
  $B1D3  D6 2F B1                   JUMP_abs               $B12F

; ============================================================
; sub $B1D6   (frame_off=-18, body @ $B1DB)
; ============================================================
  $B1DB  A0 0F 00                   BYTE_LOADL_far         $000F
  $B1DE  D8 E5 B1                   JUMPF_abs              $B1E5
  $B1E1  42                         LOADL_qimm   ; inline operand = 2
  $B1E2  D6 E6 B1                   JUMP_abs               $B1E6
 >$B1E5  41                         LOADL_qimm   ; inline operand = 1
 >$B1E6  B3                         PUSHL
  $B1E7  A0 0D 00                   BYTE_LOADL_far         $000D
  $B1EA  B4                         POPR
  $B1EB  C7                         UCMPLE
  $B1EC  D8 F0 B1                   JUMPF_abs              $B1F0
  $B1EF  CF                         RETURN
 >$B1F0  A0 0F 00                   BYTE_LOADL_far         $000F
  $B1F3  D8 03 B2                   JUMPF_abs              $B203
  $B1F6  8A 27 79                   LOADL_imm2             $7927
  $B1F9  85 F1                      STORE_near             $F1
  $B1FB  8A 11 7A                   LOADL_imm2             $7A11
  $B1FE  85 F9                      STORE_near             $F9
  $B200  D6 14 B2                   JUMP_abs               $B214
 >$B203  8A 26 79                   LOADL_imm2             $7926 (select_flags)
  $B206  85 F1                      STORE_near             $F1
  $B208  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $B20B  85 F9                      STORE_near             $F9
  $B20D  A0 0D 00                   BYTE_LOADL_far         $000D
  $B210  D0                         INC
  $B211  A2 0D 00                   BYTE_STORE_far         $000D
 >$B214  A0 0B 00                   BYTE_LOADL_far         $000B
  $B217  B3                         PUSHL
  $B218  A0 0D 00                   BYTE_LOADL_far         $000D
  $B21B  D1                         DEC
  $B21C  A2 0D 00                   BYTE_STORE_far         $000D
  $B21F  B3                         PUSHL
  $B220  87 F1                      PUSH_near              $F1
  $B222  87 F9                      PUSH_near              $F9
  $B224  8E 7D B3                   PUSH_imm2              $B37D
  $B227  8E F0 00                   PUSH_imm2              $00F0
  $B22A  62                         PUSH_qimm   ; inline operand = 2
  $B22B  E9 12 F4 0E                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0E
  $B22F  A5 16 79                   BYTE_LOADL_abs         $7916 (select_mode)
  $B232  D8 3C B2                   JUMPF_abs              $B23C
  $B235  8E 0F 7A                   PUSH_imm2              $7A0F (officer_work_list)
  $B238  E9 3E BD 02                CALL_abs_imm1          $BD3E (list_walk_bd3e) {native}, $02
 >$B23C  CF                         RETURN

; ============================================================
; sub $B23D   (frame_off=-18, body @ $B242)
; ============================================================
 >$B242  60                         PUSH_qimm   ; inline operand = 0
  $B243  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B247  D7 42 B2                   JUMPT_abs              $B242
  $B24A  0D                         LOADL_quick   ; inline operand = 13
  $B24B  B0                         DEREF
  $B24C  2A                         STORE_quick   ; inline operand = 10
  $B24D  0C                         LOADL_quick   ; inline operand = 12
  $B24E  D1                         DEC
  $B24F  83 13                      LOADR_near             $13
  $B251  B5                         MULT
  $B252  1F                         LOADR_quick   ; inline operand = 15
  $B253  BB                         ADD
  $B254  24                         STORE_quick   ; inline operand = 4
  $B255  0A                         LOADL_quick   ; inline operand = 10
  $B256  14                         LOADR_quick   ; inline operand = 4
  $B257  C8                         UCMPGT
  $B258  D8 5D B2                   JUMPF_abs              $B25D
  $B25B  04                         LOADL_quick   ; inline operand = 4
  $B25C  2A                         STORE_quick   ; inline operand = 10
 >$B25D  40                         LOADL_qimm   ; inline operand = 0
  $B25E  27                         STORE_quick   ; inline operand = 7
  $B25F  40                         LOADL_qimm   ; inline operand = 0
  $B260  23                         STORE_quick   ; inline operand = 3
 >$B261  8E E1 00                   PUSH_imm2              $00E1
  $B264  61                         PUSH_qimm   ; inline operand = 1
  $B265  A5 8A 7C                   BYTE_LOADL_abs         $7C8A
  $B268  D8 6F B2                   JUMPF_abs              $B26F
  $B26B  44                         LOADL_qimm   ; inline operand = 4
  $B26C  D6 70 B2                   JUMP_abs               $B270
 >$B26F  40                         LOADL_qimm   ; inline operand = 0
 >$B270  B3                         PUSHL
  $B271  0A                         LOADL_quick   ; inline operand = 10
  $B272  53                         LOADR_qimm   ; inline operand = 3
  $B273  BD                         LSHIFT
  $B274  D1                         DEC
  $B275  B4                         POPR
  $B276  BC                         SUB
  $B277  B3                         PUSHL
  $B278  0E                         LOADL_quick   ; inline operand = 14
  $B279  53                         LOADR_qimm   ; inline operand = 3
  $B27A  BD                         LSHIFT
  $B27B  B3                         PUSHL
  $B27C  60                         PUSH_qimm   ; inline operand = 0
  $B27D  69                         PUSH_qimm   ; inline operand = 9
  $B27E  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $B282  0A                         LOADL_quick   ; inline operand = 10
  $B283  1F                         LOADR_quick   ; inline operand = 15
  $B284  BC                         SUB
  $B285  83 13                      LOADR_near             $13
  $B287  B8                         UDIV
  $B288  D0                         INC
  $B289  28                         STORE_quick   ; inline operand = 8
  $B28A  03                         LOADL_quick   ; inline operand = 3
  $B28B  D8 94 B2                   JUMPF_abs              $B294
  $B28E  66                         PUSH_qimm   ; inline operand = 6
  $B28F  37                         PUSH_quick   ; inline operand = 7
  $B290  E9 EB CC 04                CALL_abs_imm1          $CCEB (wait_button_change_or_timeout) {bytecode}, $04
 >$B294  03                         LOADL_quick   ; inline operand = 3
  $B295  27                         STORE_quick   ; inline operand = 7
  $B296  40                         LOADL_qimm   ; inline operand = 0
  $B297  23                         STORE_quick   ; inline operand = 3
  $B298  60                         PUSH_qimm   ; inline operand = 0
  $B299  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B29D  23                         STORE_quick   ; inline operand = 3
  $B29E  D9 06 00 01 00 BB B2 02 00 D6 B2 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$B2BB 2=>$B2D6 16=>$B2F2 32=>$B30F 64=>$B320 128=>$B33B default=>$B261
 >$B2BB  8E E1 00                   PUSH_imm2              $00E1
  $B2BE  61                         PUSH_qimm   ; inline operand = 1
  $B2BF  8E F8 00                   PUSH_imm2              $00F8
  $B2C2  60                         PUSH_qimm   ; inline operand = 0
  $B2C3  60                         PUSH_qimm   ; inline operand = 0
  $B2C4  69                         PUSH_qimm   ; inline operand = 9
  $B2C5  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
 >$B2C9  60                         PUSH_qimm   ; inline operand = 0
  $B2CA  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B2CE  D7 C9 B2                   JUMPT_abs              $B2C9
  $B2D1  3D                         PUSH_quick   ; inline operand = 13
  $B2D2  0A                         LOADL_quick   ; inline operand = 10
  $B2D3  B1                         POPSTORE
  $B2D4  08                         LOADL_quick   ; inline operand = 8
  $B2D5  CF                         RETURN
 >$B2D6  8E E1 00                   PUSH_imm2              $00E1
  $B2D9  61                         PUSH_qimm   ; inline operand = 1
  $B2DA  8E F8 00                   PUSH_imm2              $00F8
  $B2DD  60                         PUSH_qimm   ; inline operand = 0
  $B2DE  60                         PUSH_qimm   ; inline operand = 0
  $B2DF  69                         PUSH_qimm   ; inline operand = 9
  $B2E0  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
 >$B2E4  60                         PUSH_qimm   ; inline operand = 0
  $B2E5  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B2E9  D7 E4 B2                   JUMPT_abs              $B2E4
  $B2EC  3D                         PUSH_quick   ; inline operand = 13
  $B2ED  0A                         LOADL_quick   ; inline operand = 10
  $B2EE  B1                         POPSTORE
  $B2EF  89 FF                      BYTE_LOADL_imm1        -1
  $B2F1  CF                         RETURN
 >$B2F2  0A                         LOADL_quick   ; inline operand = 10
  $B2F3  1F                         LOADR_quick   ; inline operand = 15
  $B2F4  C8                         UCMPGT
  $B2F5  D8 FF B2                   JUMPF_abs              $B2FF
  $B2F8  0A                         LOADL_quick   ; inline operand = 10
  $B2F9  83 13                      LOADR_near             $13
  $B2FB  BC                         SUB
  $B2FC  D6 1C B3                   JUMP_abs               $B31C
 >$B2FF  0C                         LOADL_quick   ; inline operand = 12
  $B300  D1                         DEC
  $B301  83 13                      LOADR_near             $13
  $B303  B5                         MULT
  $B304  1F                         LOADR_quick   ; inline operand = 15
 >$B305  BB                         ADD
  $B306  D6 1C B3                   JUMP_abs               $B31C
 >$B309  0A                         LOADL_quick   ; inline operand = 10
  $B30A  83 13                      LOADR_near             $13
  $B30C  D6 05 B3                   JUMP_abs               $B305
 >$B30F  0A                         LOADL_quick   ; inline operand = 10
  $B310  1F                         LOADR_quick   ; inline operand = 15
  $B311  BC                         SUB
  $B312  83 13                      LOADR_near             $13
  $B314  B8                         UDIV
  $B315  D0                         INC
  $B316  1C                         LOADR_quick   ; inline operand = 12
  $B317  C6                         UCMPLT
  $B318  D7 09 B3                   JUMPT_abs              $B309
  $B31B  0F                         LOADL_quick   ; inline operand = 15
 >$B31C  2A                         STORE_quick   ; inline operand = 10
  $B31D  D6 61 B2                   JUMP_abs               $B261
 >$B320  A5 8A 7C                   BYTE_LOADL_abs         $7C8A
  $B323  D7 61 B2                   JUMPT_abs              $B261
  $B326  8E E1 00                   PUSH_imm2              $00E1
  $B329  61                         PUSH_qimm   ; inline operand = 1
  $B32A  8E F8 00                   PUSH_imm2              $00F8
  $B32D  60                         PUSH_qimm   ; inline operand = 0
  $B32E  60                         PUSH_qimm   ; inline operand = 0
  $B32F  69                         PUSH_qimm   ; inline operand = 9
  $B330  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $B334  3D                         PUSH_quick   ; inline operand = 13
  $B335  0A                         LOADL_quick   ; inline operand = 10
  $B336  B1                         POPSTORE
  $B337  8A 00 40                   LOADL_imm2             $4000
  $B33A  CF                         RETURN
 >$B33B  A5 8A 7C                   BYTE_LOADL_abs         $7C8A
  $B33E  D7 61 B2                   JUMPT_abs              $B261
  $B341  8E E1 00                   PUSH_imm2              $00E1
  $B344  61                         PUSH_qimm   ; inline operand = 1
  $B345  8E F8 00                   PUSH_imm2              $00F8
  $B348  60                         PUSH_qimm   ; inline operand = 0
  $B349  60                         PUSH_qimm   ; inline operand = 0
  $B34A  69                         PUSH_qimm   ; inline operand = 9
  $B34B  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $B34F  3D                         PUSH_quick   ; inline operand = 13
  $B350  0A                         LOADL_quick   ; inline operand = 10
  $B351  B1                         POPSTORE
  $B352  8A 00 80                   LOADL_imm2             $8000
  $B355  CF                         RETURN

; ============================================================
; sub $B356   (frame_off=-4, body @ $B35B)
; ============================================================
  $B35B  A0 0F 00                   BYTE_LOADL_far         $000F
  $B35E  B3                         PUSHL
  $B35F  61                         PUSH_qimm   ; inline operand = 1
  $B360  A0 11 00                   BYTE_LOADL_far         $0011
  $B363  B3                         PUSHL
  $B364  A0 0B 00                   BYTE_LOADL_far         $000B
  $B367  B3                         PUSHL
  $B368  A0 13 00                   BYTE_LOADL_far         $0013
  $B36B  B3                         PUSHL
  $B36C  A0 0D 00                   BYTE_LOADL_far         $000D
  $B36F  B3                         PUSHL
  $B370  60                         PUSH_qimm   ; inline operand = 0
  $B371  E9 B0 B3 0E                CALL_abs_imm1          $B3B0 (officer_select_screen) {bytecode}, $0E
  $B375  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B378  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B37B  D7 80 B3                   JUMPT_abs              $B380
  $B37E  40                         LOADL_qimm   ; inline operand = 0
  $B37F  CF                         RETURN
 >$B380  40                         LOADL_qimm   ; inline operand = 0
  $B381  D6 9F B3                   JUMP_abs               $B39F
 >$B384  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B387  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B38A  BB                         ADD
  $B38B  D3                         BYTE_DEREF
  $B38C  D8 9B B3                   JUMPF_abs              $B39B
  $B38F  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B392  D2                         LSHIFT1
  $B393  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B396  BB                         ADD
  $B397  B0                         DEREF
  $B398  2B                         STORE_quick   ; inline operand = 11
  $B399  0B                         LOADL_quick   ; inline operand = 11
  $B39A  CF                         RETURN
 >$B39B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B39E  D0                         INC
 >$B39F  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B3A2  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3A5  B3                         PUSHL
  $B3A6  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B3A9  B4                         POPR
  $B3AA  C6                         UCMPLT
  $B3AB  D7 84 B3                   JUMPT_abs              $B384
  $B3AE  40                         LOADL_qimm   ; inline operand = 0
  $B3AF  CF                         RETURN

; ============================================================
; sub $B3B0   (frame_off=-19, body @ $B3B5)
; ============================================================
  $B3B5  A5 16 79                   BYTE_LOADL_abs         $7916 (select_mode)
  $B3B8  8C 80 00                   LOADR_imm2             $0080
  $B3BB  DA                         AND
  $B3BC  D8 C3 B3                   JUMPF_abs              $B3C3
  $B3BF  40                         LOADL_qimm   ; inline operand = 0
  $B3C0  D6 C4 B3                   JUMP_abs               $B3C4
 >$B3C3  41                         LOADL_qimm   ; inline operand = 1
 >$B3C4  A2 ED FF                   BYTE_STORE_far         $FFED
  $B3C7  89 7F                      BYTE_LOADL_imm1        +127
  $B3C9  CD                         SWAP
  $B3CA  A5 16 79                   BYTE_LOADL_abs         $7916 (select_mode)
  $B3CD  DA                         AND
  $B3CE  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B3D1  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3D4  8C FF 00                   LOADR_imm2             $00FF
  $B3D7  C0                         CMPEQ
  $B3D8  D8 F1 B3                   JUMPF_abs              $B3F1
  $B3DB  69                         PUSH_qimm   ; inline operand = 9
  $B3DC  0C                         LOADL_quick   ; inline operand = 12
  $B3DD  72                         ADD_qimm   ; inline operand = 2
  $B3DE  B0                         DEREF
  $B3DF  B3                         PUSHL
  $B3E0  E9 75 BB 04                CALL_abs_imm1          $BB75 (collect_officers) {native}, $04
  $B3E4  A2 0D 00                   BYTE_STORE_far         $000D
  $B3E7  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3EA  D7 F1 B3                   JUMPT_abs              $B3F1
  $B3ED  8A FF 00                   LOADL_imm2             $00FF
  $B3F0  CF                         RETURN
 >$B3F1  AC A1 AF                   CALL_abs               $AFA1 (begin_fullscreen) {bytecode}
  $B3F4  AC E8 B0                   CALL_abs               $B0E8 (draw_command_panel) {bytecode}
  $B3F7  A0 0D 00                   BYTE_LOADL_far         $000D
  $B3FA  58                         LOADR_qimm   ; inline operand = 8
  $B3FB  C8                         UCMPGT
  $B3FC  D8 03 B4                   JUMPF_abs              $B403
  $B3FF  40                         LOADL_qimm   ; inline operand = 0
  $B400  D6 04 B4                   JUMP_abs               $B404
 >$B403  41                         LOADL_qimm   ; inline operand = 1
 >$B404  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B407  AC CC AE                   CALL_abs               $AECC (clear_selection_flags) {bytecode}
  $B40A  A0 17 00                   BYTE_LOADL_far         $0017
  $B40D  8C FF 00                   LOADR_imm2             $00FF
  $B410  C1                         CMPNE
  $B411  D8 1A B4                   JUMPF_abs              $B41A
  $B414  A0 17 00                   BYTE_LOADL_far         $0017
  $B417  D6 27 B4                   JUMP_abs               $B427
 >$B41A  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $B41D  51                         LOADR_qimm   ; inline operand = 1
  $B41E  DA                         AND
  $B41F  D8 26 B4                   JUMPF_abs              $B426
  $B422  42                         LOADL_qimm   ; inline operand = 2
  $B423  D6 27 B4                   JUMP_abs               $B427
 >$B426  43                         LOADL_qimm   ; inline operand = 3
 >$B427  A9 22 79                   BYTE_STORE_abs         $7922 (roster_scroll)
  $B42A  61                         PUSH_qimm   ; inline operand = 1
  $B42B  A0 11 00                   BYTE_LOADL_far         $0011
  $B42E  B3                         PUSHL
  $B42F  61                         PUSH_qimm   ; inline operand = 1
  $B430  E9 56 AE 06                CALL_abs_imm1          $AE56 (draw_officer_roster_page) {bytecode}, $06
  $B434  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B437  8D 10                      BYTE_PUSH_imm1         +16
  $B439  60                         PUSH_qimm   ; inline operand = 0
  $B43A  E9 43 D0 04                CALL_abs_imm1          $D043 (fade_in_palette) {bytecode}, $04
  $B43E  40                         LOADL_qimm   ; inline operand = 0
  $B43F  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B442  40                         LOADL_qimm   ; inline operand = 0
  $B443  27                         STORE_quick   ; inline operand = 7
  $B444  40                         LOADL_qimm   ; inline operand = 0
  $B445  24                         STORE_quick   ; inline operand = 4
  $B446  41                         LOADL_qimm   ; inline operand = 1
  $B447  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B44A  47                         LOADL_qimm   ; inline operand = 7
  $B44B  23                         STORE_quick   ; inline operand = 3
 >$B44C  8D 17                      BYTE_PUSH_imm1         +23
  $B44E  63                         PUSH_qimm   ; inline operand = 3
  $B44F  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B453  A0 17 00                   BYTE_LOADL_far         $0017
  $B456  8C FF 00                   LOADR_imm2             $00FF
  $B459  C1                         CMPNE
  $B45A  D8 8A B4                   JUMPF_abs              $B48A
  $B45D  A0 0F 00                   BYTE_LOADL_far         $000F
  $B460  B3                         PUSHL
  $B461  A0 13 00                   BYTE_LOADL_far         $0013
  $B464  B3                         PUSHL
  $B465  E9 DD AE 04                CALL_abs_imm1          $AEDD (draw_info_message) {bytecode}, $04
  $B469  8D 19                      BYTE_PUSH_imm1         +25
  $B46B  63                         PUSH_qimm   ; inline operand = 3
  $B46C  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $B470  A5 21 79                   BYTE_LOADL_abs         $7921
  $B473  D8 7C B4                   JUMPF_abs              $B47C
  $B476  8A 9B BF                   LOADL_imm2             $BF9B
  $B479  D6 7F B4                   JUMP_abs               $B47F
 >$B47C  8A A4 BF                   LOADL_imm2             $BFA4
 >$B47F  B3                         PUSHL
  $B480  8E 98 BF                   PUSH_imm2              $BF98
  $B483  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $B487  D6 BD B4                   JUMP_abs               $B4BD
 >$B48A  A0 0F 00                   BYTE_LOADL_far         $000F
  $B48D  D5 00 00 04 00 D1 B4 9C B4 9C B4 9C ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$B49C 1=>$B49C 2=>$B49C 3=>$B4CB default=>$B4D1
 >$B49C  8E B5 BF                   PUSH_imm2              $BFB5
 >$B49F  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
 >$B4A3  8E D3 BF                   PUSH_imm2              $BFD3
  $B4A6  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B4AA  A0 13 00                   BYTE_LOADL_far         $0013
  $B4AD  8C FF 00                   LOADR_imm2             $00FF
  $B4B0  C1                         CMPNE
  $B4B1  D8 BD B4                   JUMPF_abs              $B4BD
  $B4B4  37                         PUSH_quick   ; inline operand = 7
  $B4B5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B4B8  B3                         PUSHL
  $B4B9  E9 0D B1 04                CALL_abs_imm1          $B10D (draw_status_number) {bytecode}, $04
 >$B4BD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B4C0  57                         LOADR_qimm   ; inline operand = 7
  $B4C1  DA                         AND
  $B4C2  25                         STORE_quick   ; inline operand = 5
  $B4C3  05                         LOADL_quick   ; inline operand = 5
  $B4C4  D8 EB B4                   JUMPF_abs              $B4EB
  $B4C7  05                         LOADL_quick   ; inline operand = 5
  $B4C8  D6 EC B4                   JUMP_abs               $B4EC
 >$B4CB  8E BF BF                   PUSH_imm2              $BFBF
  $B4CE  D6 9F B4                   JUMP_abs               $B49F
 >$B4D1  8E C9 BF                   PUSH_imm2              $BFC9 (msg_who_will_bfc9)
  $B4D4  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $B4D8  A0 0F 00                   BYTE_LOADL_far         $000F
  $B4DB  8F FC                      BYTE_ADD_imm1          -4
  $B4DD  D2                         LSHIFT1
  $B4DE  8C 65 BF                   LOADR_imm2             $BF65
  $B4E1  BB                         ADD
  $B4E2  B0                         DEREF
  $B4E3  B3                         PUSHL
  $B4E4  E9 8C C6 02                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $02
  $B4E8  D6 A3 B4                   JUMP_abs               $B4A3
 >$B4EB  48                         LOADL_qimm   ; inline operand = 8
 >$B4EC  25                         STORE_quick   ; inline operand = 5
  $B4ED  62                         PUSH_qimm   ; inline operand = 2
  $B4EE  67                         PUSH_qimm   ; inline operand = 7
  $B4EF  63                         PUSH_qimm   ; inline operand = 3
  $B4F0  DE EE FF                   LEAL_far               $FFEE
  $B4F3  B3                         PUSHL
  $B4F4  35                         PUSH_quick   ; inline operand = 5
  $B4F5  E9 3D B2 0A                CALL_abs_imm1          $B23D (list_scroll_select) {bytecode}, $0A
  $B4F9  26                         STORE_quick   ; inline operand = 6
  $B4FA  06                         LOADL_quick   ; inline operand = 6
  $B4FB  D9 03 00 FF FF 0C B5 00 40 4C B4 00 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 65535=>$B50C 16384=>$B44C 32768=>$B521 default=>$B59D
 >$B50C  A0 17 00                   BYTE_LOADL_far         $0017
  $B50F  8C FF 00                   LOADR_imm2             $00FF
  $B512  C1                         CMPNE
  $B513  D8 1C B5                   JUMPF_abs              $B51C
  $B516  A5 21 79                   BYTE_LOADL_abs         $7921
  $B519  D8 4C B4                   JUMPF_abs              $B44C
 >$B51C  AC C0 AF                   CALL_abs               $AFC0 (end_fullscreen) {bytecode}
  $B51F  40                         LOADL_qimm   ; inline operand = 0
  $B520  CF                         RETURN
 >$B521  DE F0 FF                   LEAL_far               $FFF0
  $B524  B3                         PUSHL
  $B525  E9 25 B1 02                CALL_abs_imm1          $B125 (command_menu_nav) {bytecode}, $02
  $B529  D9 03 00 02 00 3A B5 01 00 5B B5 00 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 2=>$B53A 1=>$B55B 0=>$B57D default=>$B44C
 >$B53A  A0 17 00                   BYTE_LOADL_far         $0017
  $B53D  8C FF 00                   LOADR_imm2             $00FF
  $B540  C1                         CMPNE
  $B541  D8 50 B5                   JUMPF_abs              $B550
  $B544  A5 21 79                   BYTE_LOADL_abs         $7921
  $B547  D7 50 B5                   JUMPT_abs              $B550
  $B54A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B54D  D8 4C B4                   JUMPF_abs              $B44C
 >$B550  41                         LOADL_qimm   ; inline operand = 1
  $B551  A9 21 79                   BYTE_STORE_abs         $7921
  $B554  AC C0 AF                   CALL_abs               $AFC0 (end_fullscreen) {bytecode}
  $B557  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B55A  CF                         RETURN
 >$B55B  A0 ED FF                   BYTE_LOADL_far         $FFED
  $B55E  B3                         PUSHL
  $B55F  A0 0D 00                   BYTE_LOADL_far         $000D
  $B562  B3                         PUSHL
  $B563  04                         LOADL_quick   ; inline operand = 4
  $B564  D0                         INC
  $B565  B3                         PUSHL
  $B566  E9 D6 B1 06                CALL_abs_imm1          $B1D6 (draw_roster_count_header) {bytecode}, $06
 >$B56A  61                         PUSH_qimm   ; inline operand = 1
  $B56B  A0 11 00                   BYTE_LOADL_far         $0011
  $B56E  B3                         PUSHL
  $B56F  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B572  B3                         PUSHL
  $B573  E9 56 AE 06                CALL_abs_imm1          $AE56 (draw_officer_roster_page) {bytecode}, $06
  $B577  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B57A  D6 4C B4                   JUMP_abs               $B44C
 >$B57D  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B580  D7 4C B4                   JUMPT_abs              $B44C
  $B583  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B586  D2                         LSHIFT1
  $B587  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B58A  BB                         ADD
  $B58B  B0                         DEREF
  $B58C  D7 93 B5                   JUMPT_abs              $B593
  $B58F  41                         LOADL_qimm   ; inline operand = 1
  $B590  D6 97 B5                   JUMP_abs               $B597
 >$B593  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B596  D0                         INC
 >$B597  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B59A  D6 6A B5                   JUMP_abs               $B56A
 >$B59D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B5A0  16                         LOADR_quick   ; inline operand = 6
  $B5A1  BB                         ADD
  $B5A2  8F FE                      BYTE_ADD_imm1          -2
  $B5A4  28                         STORE_quick   ; inline operand = 8
  $B5A5  08                         LOADL_quick   ; inline operand = 8
  $B5A6  D2                         LSHIFT1
  $B5A7  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B5AA  BB                         ADD
  $B5AB  B0                         DEREF
  $B5AC  2B                         STORE_quick   ; inline operand = 11
  $B5AD  A0 17 00                   BYTE_LOADL_far         $0017
  $B5B0  8C FF 00                   LOADR_imm2             $00FF
  $B5B3  C1                         CMPNE
  $B5B4  D8 DA B5                   JUMPF_abs              $B5DA
  $B5B7  A5 22 79                   BYTE_LOADL_abs         $7922 (roster_scroll)
  $B5BA  51                         LOADR_qimm   ; inline operand = 1
  $B5BB  DA                         AND
  $B5BC  D8 C7 B5                   JUMPF_abs              $B5C7
  $B5BF  3B                         PUSH_quick   ; inline operand = 11
  $B5C0  E9 41 D5 02                CALL_abs_imm1          $D541 (is_field2_bit0) {bytecode}, $02
  $B5C4  D7 4C B4                   JUMPT_abs              $B44C
 >$B5C7  A5 22 79                   BYTE_LOADL_abs         $7922 (roster_scroll)
  $B5CA  52                         LOADR_qimm   ; inline operand = 2
  $B5CB  DA                         AND
  $B5CC  D8 F2 B5                   JUMPF_abs              $B5F2
  $B5CF  3B                         PUSH_quick   ; inline operand = 11
  $B5D0  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $B5D4  D7 F2 B5                   JUMPT_abs              $B5F2
  $B5D7  D6 4C B4                   JUMP_abs               $B44C
 >$B5DA  3B                         PUSH_quick   ; inline operand = 11
  $B5DB  E9 A6 D4 02                CALL_abs_imm1          $D4A6 (is_field3_lonib_zero) {bytecode}, $02
  $B5DF  D8 4C B4                   JUMPF_abs              $B44C
  $B5E2  A5 31 78                   BYTE_LOADL_abs         $7831 (turn_phase_flags)
  $B5E5  51                         LOADR_qimm   ; inline operand = 1
  $B5E6  DA                         AND
  $B5E7  D7 F2 B5                   JUMPT_abs              $B5F2
  $B5EA  3B                         PUSH_quick   ; inline operand = 11
  $B5EB  E9 41 D5 02                CALL_abs_imm1          $D541 (is_field2_bit0) {bytecode}, $02
  $B5EF  D7 4C B4                   JUMPT_abs              $B44C
 >$B5F2  08                         LOADL_quick   ; inline operand = 8
  $B5F3  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B5F6  BB                         ADD
  $B5F7  D3                         BYTE_DEREF
  $B5F8  D8 0C B6                   JUMPF_abs              $B60C
  $B5FB  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B5FE  D1                         DEC
  $B5FF  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B602  08                         LOADL_quick   ; inline operand = 8
  $B603  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B606  BB                         ADD
  $B607  B3                         PUSHL
  $B608  40                         LOADL_qimm   ; inline operand = 0
  $B609  D6 26 B6                   JUMP_abs               $B626
 >$B60C  A0 15 00                   BYTE_LOADL_far         $0015
  $B60F  B3                         PUSHL
  $B610  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B613  B4                         POPR
  $B614  C0                         CMPEQ
  $B615  D7 4C B4                   JUMPT_abs              $B44C
  $B618  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B61B  D0                         INC
  $B61C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B61F  08                         LOADL_quick   ; inline operand = 8
  $B620  8C 26 79                   LOADR_imm2             $7926 (select_flags)
  $B623  BB                         ADD
  $B624  B3                         PUSHL
  $B625  41                         LOADL_qimm   ; inline operand = 1
 >$B626  D4                         BYTE_POPSTORE
  $B627  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B62A  B3                         PUSHL
  $B62B  08                         LOADL_quick   ; inline operand = 8
  $B62C  B4                         POPR
  $B62D  C6                         UCMPLT
  $B62E  D8 46 B6                   JUMPF_abs              $B646
  $B631  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B634  D1                         DEC
  $B635  B3                         PUSHL
  $B636  08                         LOADL_quick   ; inline operand = 8
  $B637  B4                         POPR
  $B638  C9                         UCMPGE
  $B639  D8 46 B6                   JUMPF_abs              $B646
  $B63C  61                         PUSH_qimm   ; inline operand = 1
  $B63D  A0 11 00                   BYTE_LOADL_far         $0011
  $B640  B3                         PUSHL
  $B641  38                         PUSH_quick   ; inline operand = 8
  $B642  E9 74 AD 06                CALL_abs_imm1          $AD74 (draw_officer_roster_row) {bytecode}, $06
 >$B646  A0 15 00                   BYTE_LOADL_far         $0015
  $B649  B3                         PUSHL
  $B64A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B64D  B4                         POPR
  $B64E  C0                         CMPEQ
  $B64F  D8 4C B4                   JUMPF_abs              $B44C
  $B652  A0 15 00                   BYTE_LOADL_far         $0015
  $B655  51                         LOADR_qimm   ; inline operand = 1
  $B656  C0                         CMPEQ
  $B657  D8 4C B4                   JUMPF_abs              $B44C
  $B65A  A0 17 00                   BYTE_LOADL_far         $0017
  $B65D  8C FF 00                   LOADR_imm2             $00FF
  $B660  C1                         CMPNE
  $B661  D8 70 B6                   JUMPF_abs              $B670
  $B664  A5 21 79                   BYTE_LOADL_abs         $7921
  $B667  D7 70 B6                   JUMPT_abs              $B670
  $B66A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B66D  D8 4C B4                   JUMPF_abs              $B44C
 >$B670  41                         LOADL_qimm   ; inline operand = 1
  $B671  A9 21 79                   BYTE_STORE_abs         $7921
  $B674  AC C0 AF                   CALL_abs               $AFC0 (end_fullscreen) {bytecode}
  $B677  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B67A  CF                         RETURN

; ============================================================
; sub $B67B   (frame_off=-2, body @ $B680)
; ============================================================
  $B680  0C                         LOADL_quick   ; inline operand = 12
  $B681  74                         ADD_qimm   ; inline operand = 4
  $B682  2B                         STORE_quick   ; inline operand = 11
  $B683  0B                         LOADL_quick   ; inline operand = 11
  $B684  72                         ADD_qimm   ; inline operand = 2
  $B685  D3                         BYTE_DEREF
  $B686  B3                         PUSHL
  $B687  0B                         LOADL_quick   ; inline operand = 11
  $B688  D0                         INC
  $B689  D3                         BYTE_DEREF
  $B68A  B3                         PUSHL
  $B68B  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $B68F  B3                         PUSHL
  $B690  0B                         LOADL_quick   ; inline operand = 11
  $B691  D3                         BYTE_DEREF
  $B692  B3                         PUSHL
  $B693  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $B697  CF                         RETURN

; ============================================================
; sub $B698   (frame_off=-2, body @ $B69D)
; ============================================================
  $B69D  0C                         LOADL_quick   ; inline operand = 12
  $B69E  74                         ADD_qimm   ; inline operand = 4
  $B69F  2B                         STORE_quick   ; inline operand = 11
  $B6A0  0B                         LOADL_quick   ; inline operand = 11
  $B6A1  72                         ADD_qimm   ; inline operand = 2
  $B6A2  D3                         BYTE_DEREF
  $B6A3  B3                         PUSHL
  $B6A4  0B                         LOADL_quick   ; inline operand = 11
  $B6A5  D0                         INC
  $B6A6  D3                         BYTE_DEREF
  $B6A7  B3                         PUSHL
  $B6A8  0B                         LOADL_quick   ; inline operand = 11
  $B6A9  D3                         BYTE_DEREF
  $B6AA  B4                         POPR
  $B6AB  BB                         ADD
  $B6AC  B4                         POPR
  $B6AD  BB                         ADD
  $B6AE  53                         LOADR_qimm   ; inline operand = 3
  $B6AF  B8                         UDIV
  $B6B0  CF                         RETURN

; ============================================================
; sub $B6B1   (frame_off=-9, body @ $B6B6)
; ============================================================
  $B6B6  40                         LOADL_qimm   ; inline operand = 0
  $B6B7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B6BA  3C                         PUSH_quick   ; inline operand = 12
  $B6BB  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B6BF  B0                         DEREF
  $B6C0  85 F7                      STORE_near             $F7
  $B6C2  40                         LOADL_qimm   ; inline operand = 0
  $B6C3  D6 21 B7                   JUMP_abs               $B721
 >$B6C6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B6C9  D2                         LSHIFT1
  $B6CA  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $B6CD  BB                         ADD
  $B6CE  B0                         DEREF
  $B6CF  85 FB                      STORE_near             $FB
  $B6D1  60                         PUSH_qimm   ; inline operand = 0
  $B6D2  87 F7                      PUSH_near              $F7
  $B6D4  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B6D8  B3                         PUSHL
  $B6D9  60                         PUSH_qimm   ; inline operand = 0
  $B6DA  87 FB                      PUSH_near              $FB
  $B6DC  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $B6E0  B4                         POPR
  $B6E1  DA                         AND
  $B6E2  D8 E8 B6                   JUMPF_abs              $B6E8
  $B6E5  81 FB                      LOADL_near             $FB
  $B6E7  CF                         RETURN
 >$B6E8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B6EB  B3                         PUSHL
  $B6EC  8D 64                      BYTE_PUSH_imm1         +100
  $B6EE  81 FB                      LOADL_near             $FB
  $B6F0  79                         ADD_qimm   ; inline operand = 9
  $B6F1  D3                         BYTE_DEREF
  $B6F2  55                         LOADR_qimm   ; inline operand = 5
  $B6F3  B5                         MULT
  $B6F4  B3                         PUSHL
  $B6F5  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $B6F9  B3                         PUSHL
  $B6FA  81 FB                      LOADL_near             $FB
  $B6FC  78                         ADD_qimm   ; inline operand = 8
  $B6FD  D3                         BYTE_DEREF
  $B6FE  B3                         PUSHL
  $B6FF  87 FB                      PUSH_near              $FB
  $B701  E9 98 B6 02                CALL_abs_imm1          $B698 (officer_avg_attr) {bytecode}, $02
  $B705  51                         LOADR_qimm   ; inline operand = 1
  $B706  BE                         URSHIFT
  $B707  B4                         POPR
  $B708  BB                         ADD
  $B709  B4                         POPR
  $B70A  BB                         ADD
  $B70B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B70E  B4                         POPR
  $B70F  C8                         UCMPGT
  $B710  D8 1D B7                   JUMPF_abs              $B71D
  $B713  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B716  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B719  81 FB                      LOADL_near             $FB
  $B71B  85 F9                      STORE_near             $F9
 >$B71D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B720  D0                         INC
 >$B721  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B724  A0 0D 00                   BYTE_LOADL_far         $000D
  $B727  B3                         PUSHL
  $B728  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B72B  B4                         POPR
  $B72C  C6                         UCMPLT
  $B72D  D7 C6 B6                   JUMPT_abs              $B6C6
  $B730  81 F9                      LOADL_near             $F9
  $B732  CF                         RETURN

; ============================================================
; sub $B733   (frame_off=+0, body @ $B738)
; ============================================================
  $B738  0C                         LOADL_quick   ; inline operand = 12
  $B739  72                         ADD_qimm   ; inline operand = 2
  $B73A  B0                         DEREF
  $B73B  1D                         LOADR_quick   ; inline operand = 13
  $B73C  C1                         CMPNE
  $B73D  D8 57 B7                   JUMPF_abs              $B757
  $B740  3D                         PUSH_quick   ; inline operand = 13
  $B741  0C                         LOADL_quick   ; inline operand = 12
  $B742  72                         ADD_qimm   ; inline operand = 2
  $B743  B0                         DEREF
  $B744  B3                         PUSHL
  $B745  E9 C7 BA 04                CALL_abs_imm1          $BAC7 (list_find) {native}, $04
  $B749  B3                         PUSHL
  $B74A  0D                         LOADL_quick   ; inline operand = 13
  $B74B  B0                         DEREF
  $B74C  B1                         POPSTORE
  $B74D  3D                         PUSH_quick   ; inline operand = 13
  $B74E  0C                         LOADL_quick   ; inline operand = 12
  $B74F  72                         ADD_qimm   ; inline operand = 2
  $B750  B0                         DEREF
  $B751  B1                         POPSTORE
  $B752  0C                         LOADL_quick   ; inline operand = 12
  $B753  72                         ADD_qimm   ; inline operand = 2
  $B754  B3                         PUSHL
  $B755  0D                         LOADL_quick   ; inline operand = 13
  $B756  B1                         POPSTORE
 >$B757  CF                         RETURN

; ============================================================
; sub $B758   (frame_off=-8, body @ $B75D)
; ============================================================
  $B75D  0C                         LOADL_quick   ; inline operand = 12
  $B75E  72                         ADD_qimm   ; inline operand = 2
  $B75F  B0                         DEREF
  $B760  D8 7B B7                   JUMPF_abs              $B77B
  $B763  0C                         LOADL_quick   ; inline operand = 12
  $B764  72                         ADD_qimm   ; inline operand = 2
  $B765  B0                         DEREF
  $B766  B3                         PUSHL
  $B767  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $B76B  D7 7B B7                   JUMPT_abs              $B77B
  $B76E  0C                         LOADL_quick   ; inline operand = 12
  $B76F  72                         ADD_qimm   ; inline operand = 2
  $B770  B0                         DEREF
  $B771  B3                         PUSHL
  $B772  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $B776  51                         LOADR_qimm   ; inline operand = 1
  $B777  C0                         CMPEQ
  $B778  D8 7C B7                   JUMPF_abs              $B77C
 >$B77B  CF                         RETURN
 >$B77C  61                         PUSH_qimm   ; inline operand = 1
  $B77D  3C                         PUSH_quick   ; inline operand = 12
  $B77E  E9 75 BB 04                CALL_abs_imm1          $BB75 (collect_officers) {native}, $04
  $B782  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B785  3C                         PUSH_quick   ; inline operand = 12
  $B786  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $B78A  B3                         PUSHL
  $B78B  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $B78F  D8 E9 B7                   JUMPF_abs              $B7E9
  $B792  3C                         PUSH_quick   ; inline operand = 12
  $B793  E9 CE D4 02                CALL_abs_imm1          $D4CE (is_field16_bit2) {bytecode}, $02
  $B797  D7 E9 B7                   JUMPT_abs              $B7E9
  $B79A  A4 60 78                   LOADL_abs              $7860 (map_sel_cursor)
  $B79D  29                         STORE_quick   ; inline operand = 9
  $B79E  A4 60 78                   LOADL_abs              $7860 (map_sel_cursor)
  $B7A1  D7 B0 B7                   JUMPT_abs              $B7B0
  $B7A4  A4 5E 78                   LOADL_abs              $785E (sel_cursor)
  $B7A7  1C                         LOADR_quick   ; inline operand = 12
  $B7A8  C1                         CMPNE
  $B7A9  D8 B0 B7                   JUMPF_abs              $B7B0
  $B7AC  0C                         LOADL_quick   ; inline operand = 12
  $B7AD  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
 >$B7B0  3C                         PUSH_quick   ; inline operand = 12
  $B7B1  E9 D4 E1 02                CALL_abs_imm1          $E1D4 (record_to_province_index) {bytecode}, $02
  $B7B5  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B7B8  40                         LOADL_qimm   ; inline operand = 0
  $B7B9  A9 21 79                   BYTE_STORE_abs         $7921
  $B7BC  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B7BF  A9 25 79                   BYTE_STORE_abs         $7925 (roster_cursor)
  $B7C2  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B7C5  28                         STORE_quick   ; inline operand = 8
  $B7C6  40                         LOADL_qimm   ; inline operand = 0
  $B7C7  A8 2F 78                   STORE_abs              $782F (active_record)
  $B7CA  89 80                      BYTE_LOADL_imm1        -128
  $B7CC  A9 16 79                   BYTE_STORE_abs         $7916 (select_mode)
  $B7CF  8E FF 00                   PUSH_imm2              $00FF
  $B7D2  62                         PUSH_qimm   ; inline operand = 2
  $B7D3  60                         PUSH_qimm   ; inline operand = 0
  $B7D4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B7D7  B3                         PUSHL
  $B7D8  65                         PUSH_qimm   ; inline operand = 5
  $B7D9  E9 56 B3 0A                CALL_abs_imm1          $B356 (select_one_officer) {bytecode}, $0A
  $B7DD  2B                         STORE_quick   ; inline operand = 11
  $B7DE  08                         LOADL_quick   ; inline operand = 8
  $B7DF  A8 2F 78                   STORE_abs              $782F (active_record)
  $B7E2  09                         LOADL_quick   ; inline operand = 9
  $B7E3  A8 60 78                   STORE_abs              $7860 (map_sel_cursor)
  $B7E6  D6 F3 B7                   JUMP_abs               $B7F3
 >$B7E9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B7EC  B3                         PUSHL
  $B7ED  3C                         PUSH_quick   ; inline operand = 12
  $B7EE  E9 B1 B6 04                CALL_abs_imm1          $B6B1 (pick_best_officer) {bytecode}, $04
  $B7F2  2B                         STORE_quick   ; inline operand = 11
 >$B7F3  3B                         PUSH_quick   ; inline operand = 11
  $B7F4  3C                         PUSH_quick   ; inline operand = 12
  $B7F5  E9 33 B7 04                CALL_abs_imm1          $B733 (move_officer_to_front) {bytecode}, $04
  $B7F9  CF                         RETURN

; ============================================================
; sub $B7FA   (frame_off=+0, body @ $B7FF)
; ============================================================
  $B7FF  8D 51                      BYTE_PUSH_imm1         +81
  $B801  63                         PUSH_qimm   ; inline operand = 3
  $B802  A0 0F 00                   BYTE_LOADL_far         $000F
  $B805  D8 0F B8                   JUMPF_abs              $B80F
  $B808  0D                         LOADL_quick   ; inline operand = 13
  $B809  53                         LOADR_qimm   ; inline operand = 3
  $B80A  BD                         LSHIFT
  $B80B  73                         ADD_qimm   ; inline operand = 3
  $B80C  D6 12 B8                   JUMP_abs               $B812
 >$B80F  8A F8 00                   LOADL_imm2             $00F8
 >$B812  B3                         PUSHL
  $B813  0C                         LOADL_quick   ; inline operand = 12
  $B814  53                         LOADR_qimm   ; inline operand = 3
  $B815  BD                         LSHIFT
  $B816  74                         ADD_qimm   ; inline operand = 4
  $B817  B3                         PUSHL
  $B818  8D 3F                      BYTE_PUSH_imm1         +63
  $B81A  69                         PUSH_qimm   ; inline operand = 9
  $B81B  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $B81F  CF                         RETURN

; ============================================================
; sub $B820   (frame_off=+0, body @ $B825)
; ============================================================
  $B825  0C                         LOADL_quick   ; inline operand = 12
  $B826  8F 11                      BYTE_ADD_imm1          +17
  $B828  D3                         BYTE_DEREF
  $B829  8B 40                      BYTE_LOADR_imm1        +64
  $B82B  DA                         AND
  $B82C  D8 33 B8                   JUMPF_abs              $B833
  $B82F  41                         LOADL_qimm   ; inline operand = 1
  $B830  D6 34 B8                   JUMP_abs               $B834
 >$B833  40                         LOADL_qimm   ; inline operand = 0
 >$B834  CF                         RETURN

; ============================================================
; sub $B835   (frame_off=-3, body @ $B83A)
; ============================================================
  $B83A  61                         PUSH_qimm   ; inline operand = 1
  $B83B  DE FF FF                   LEAL_far               $FFFF
  $B83E  B3                         PUSHL
  $B83F  0D                         LOADL_quick   ; inline operand = 13
  $B840  8F FD                      BYTE_ADD_imm1          -3
  $B842  8B 1C                      BYTE_LOADR_imm1        +28
  $B844  B5                         MULT
  $B845  1C                         LOADR_quick   ; inline operand = 12
  $B846  BB                         ADD
  $B847  8C D2 B7                   LOADR_imm2             $B7D2
  $B84A  BB                         ADD
  $B84B  B3                         PUSHL
  $B84C  8E F0 00                   PUSH_imm2              $00F0
  $B84F  62                         PUSH_qimm   ; inline operand = 2
  $B850  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $B854  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B857  8C FF 00                   LOADR_imm2             $00FF
  $B85A  C0                         CMPEQ
  $B85B  D8 62 B8                   JUMPF_abs              $B862
  $B85E  40                         LOADL_qimm   ; inline operand = 0
  $B85F  D6 6D B8                   JUMP_abs               $B86D
 >$B862  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B865  D1                         DEC
  $B866  8B 19                      BYTE_LOADR_imm1        +25
  $B868  B5                         MULT
  $B869  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B86C  BB                         ADD
 >$B86D  CF                         RETURN

; ============================================================
; sub $B86E   (frame_off=+0, body @ $B873)
; ============================================================
  $B873  D6 87 B8                   JUMP_abs               $B887
 >$B876  60                         PUSH_qimm   ; inline operand = 0
  $B877  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B87B  1C                         LOADR_quick   ; inline operand = 12
  $B87C  C1                         CMPNE
  $B87D  D8 82 B8                   JUMPF_abs              $B882
  $B880  4F                         LOADL_qimm   ; inline operand = 15
  $B881  CF                         RETURN
 >$B882  6E                         PUSH_qimm   ; inline operand = 14
  $B883  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
 >$B887  0D                         LOADL_quick   ; inline operand = 13
  $B888  D1                         DEC
  $B889  2D                         STORE_quick   ; inline operand = 13
  $B88A  D0                         INC
  $B88B  D7 76 B8                   JUMPT_abs              $B876
  $B88E  0C                         LOADL_quick   ; inline operand = 12
  $B88F  D8 97 B8                   JUMPF_abs              $B897
  $B892  0D                         LOADL_quick   ; inline operand = 13
  $B893  D1                         DEC
  $B894  D6 98 B8                   JUMP_abs               $B898
 >$B897  4F                         LOADL_qimm   ; inline operand = 15
 >$B898  2D                         STORE_quick   ; inline operand = 13
  $B899  0D                         LOADL_quick   ; inline operand = 13
  $B89A  52                         LOADR_qimm   ; inline operand = 2
  $B89B  C5                         SCMPGE
  $B89C  D8 A3 B8                   JUMPF_abs              $B8A3
  $B89F  0D                         LOADL_quick   ; inline operand = 13
  $B8A0  D6 A4 B8                   JUMP_abs               $B8A4
 >$B8A3  42                         LOADL_qimm   ; inline operand = 2
 >$B8A4  CF                         RETURN

; ============================================================
; sub $B8A5   (frame_off=-11, body @ $B8AA)
; ============================================================
  $B8AA  8E 4F DE                   PUSH_imm2              $DE4F
  $B8AD  65                         PUSH_qimm   ; inline operand = 5
  $B8AE  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $B8B2  A4 2F 78                   LOADL_abs              $782F (active_record)
  $B8B5  D7 BE B8                   JUMPT_abs              $B8BE
  $B8B8  8A B6 75                   LOADL_imm2             $75B6
  $B8BB  D6 C1 B8                   JUMP_abs               $B8C1
 >$B8BE  A4 2F 78                   LOADL_abs              $782F (active_record)
 >$B8C1  2B                         STORE_quick   ; inline operand = 11
  $B8C2  AC 2D BC                   CALL_abs               $BC2D (native_vm_callback_bc2d) {native}
  $B8C5  60                         PUSH_qimm   ; inline operand = 0
  $B8C6  3B                         PUSH_quick   ; inline operand = 11
  $B8C7  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B8CB  2A                         STORE_quick   ; inline operand = 10
  $B8CC  61                         PUSH_qimm   ; inline operand = 1
  $B8CD  3B                         PUSH_quick   ; inline operand = 11
  $B8CE  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B8D2  29                         STORE_quick   ; inline operand = 9
  $B8D3  AC B3 C8                   CALL_abs               $C8B3 (draw_selection_cursors) {bytecode}
  $B8D6  4F                         LOADL_qimm   ; inline operand = 15
  $B8D7  27                         STORE_quick   ; inline operand = 7
 >$B8D8  61                         PUSH_qimm   ; inline operand = 1
  $B8D9  39                         PUSH_quick   ; inline operand = 9
  $B8DA  3A                         PUSH_quick   ; inline operand = 10
  $B8DB  E9 FA B7 06                CALL_abs_imm1          $B7FA (draw_map_select_cursor) {bytecode}, $06
  $B8DF  AC 58 C9                   CALL_abs               $C958 (blink_selection_cursors) {bytecode}
  $B8E2  60                         PUSH_qimm   ; inline operand = 0
  $B8E3  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $B8E7  28                         STORE_quick   ; inline operand = 8
  $B8E8  37                         PUSH_quick   ; inline operand = 7
  $B8E9  38                         PUSH_quick   ; inline operand = 8
  $B8EA  E9 6E B8 04                CALL_abs_imm1          $B86E (button_repeat_delay) {bytecode}, $04
  $B8EE  27                         STORE_quick   ; inline operand = 7
  $B8EF  08                         LOADL_quick   ; inline operand = 8
  $B8F0  D9 06 00 01 00 0D B9 02 00 3B B9 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 1=>$B90D 2=>$B93B 16=>$B956 32=>$B96C 64=>$B977 128=>$B98D default=>$B8D8
 >$B90D  39                         PUSH_quick   ; inline operand = 9
  $B90E  3A                         PUSH_quick   ; inline operand = 10
  $B90F  E9 35 B8 04                CALL_abs_imm1          $B835 (province_at_map_cell) {bytecode}, $04
  $B913  2B                         STORE_quick   ; inline operand = 11
  $B914  D8 D8 B8                   JUMPF_abs              $B8D8
  $B917  3B                         PUSH_quick   ; inline operand = 11
  $B918  E9 20 B8 02                CALL_abs_imm1          $B820 (is_field17_bit6) {bytecode}, $02
  $B91C  D8 D8 B8                   JUMPF_abs              $B8D8
  $B91F  60                         PUSH_qimm   ; inline operand = 0
  $B920  39                         PUSH_quick   ; inline operand = 9
  $B921  3A                         PUSH_quick   ; inline operand = 10
  $B922  E9 FA B7 06                CALL_abs_imm1          $B7FA (draw_map_select_cursor) {bytecode}, $06
  $B926  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $B929  8E 57 DE                   PUSH_imm2              $DE57
  $B92C  65                         PUSH_qimm   ; inline operand = 5
  $B92D  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $B931  0B                         LOADL_quick   ; inline operand = 11
  $B932  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $B935  BC                         SUB
  $B936  8B 19                      BYTE_LOADR_imm1        +25
  $B938  B8                         UDIV
  $B939  D0                         INC
  $B93A  CF                         RETURN
 >$B93B  A0 0B 00                   BYTE_LOADL_far         $000B
  $B93E  D8 D8 B8                   JUMPF_abs              $B8D8
  $B941  60                         PUSH_qimm   ; inline operand = 0
  $B942  39                         PUSH_quick   ; inline operand = 9
  $B943  3A                         PUSH_quick   ; inline operand = 10
  $B944  E9 FA B7 06                CALL_abs_imm1          $B7FA (draw_map_select_cursor) {bytecode}, $06
  $B948  AC 96 C8                   CALL_abs               $C896 (guarded_call_c958) {bytecode}
  $B94B  8E 57 DE                   PUSH_imm2              $DE57
  $B94E  65                         PUSH_qimm   ; inline operand = 5
  $B94F  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $B953  89 FF                      BYTE_LOADL_imm1        -1
  $B955  CF                         RETURN
 >$B956  09                         LOADL_quick   ; inline operand = 9
  $B957  53                         LOADR_qimm   ; inline operand = 3
  $B958  C8                         UCMPGT
  $B959  D8 61 B9                   JUMPF_abs              $B961
  $B95C  09                         LOADL_quick   ; inline operand = 9
  $B95D  D1                         DEC
  $B95E  D6 68 B9                   JUMP_abs               $B968
 >$B961  89 14                      BYTE_LOADL_imm1        +20
  $B963  D6 68 B9                   JUMP_abs               $B968
 >$B966  09                         LOADL_quick   ; inline operand = 9
  $B967  D0                         INC
 >$B968  29                         STORE_quick   ; inline operand = 9
  $B969  D6 D8 B8                   JUMP_abs               $B8D8
 >$B96C  09                         LOADL_quick   ; inline operand = 9
  $B96D  8B 14                      BYTE_LOADR_imm1        +20
  $B96F  C6                         UCMPLT
  $B970  D7 66 B9                   JUMPT_abs              $B966
  $B973  43                         LOADL_qimm   ; inline operand = 3
  $B974  D6 68 B9                   JUMP_abs               $B968
 >$B977  0A                         LOADL_quick   ; inline operand = 10
  $B978  52                         LOADR_qimm   ; inline operand = 2
  $B979  C8                         UCMPGT
  $B97A  D8 82 B9                   JUMPF_abs              $B982
  $B97D  0A                         LOADL_quick   ; inline operand = 10
  $B97E  D1                         DEC
  $B97F  D6 89 B9                   JUMP_abs               $B989
 >$B982  89 1D                      BYTE_LOADL_imm1        +29
  $B984  D6 89 B9                   JUMP_abs               $B989
 >$B987  0A                         LOADL_quick   ; inline operand = 10
  $B988  D0                         INC
 >$B989  2A                         STORE_quick   ; inline operand = 10
  $B98A  D6 D8 B8                   JUMP_abs               $B8D8
 >$B98D  0A                         LOADL_quick   ; inline operand = 10
  $B98E  8B 1D                      BYTE_LOADR_imm1        +29
  $B990  C6                         UCMPLT
  $B991  D7 87 B9                   JUMPT_abs              $B987
  $B994  42                         LOADL_qimm   ; inline operand = 2
  $B995  D6 89 B9                   JUMP_abs               $B989

; ============================================================
; sub $B998   (frame_off=-2, body @ $B99D)
; ============================================================
  $B99D  60                         PUSH_qimm   ; inline operand = 0
  $B99E  3D                         PUSH_quick   ; inline operand = 13
  $B99F  E9 C1 C0 04                CALL_abs_imm1          $C0C1 (get_entity_namefield_b847) {bytecode}, $04
  $B9A3  B3                         PUSHL
  $B9A4  60                         PUSH_qimm   ; inline operand = 0
  $B9A5  3C                         PUSH_quick   ; inline operand = 12
  $B9A6  E9 C1 C0 04                CALL_abs_imm1          $C0C1 (get_entity_namefield_b847) {bytecode}, $04
  $B9AA  B4                         POPR
  $B9AB  BC                         SUB
  $B9AC  2B                         STORE_quick   ; inline operand = 11
  $B9AD  0B                         LOADL_quick   ; inline operand = 11
  $B9AE  50                         LOADR_qimm   ; inline operand = 0
  $B9AF  C2                         SCMPLT
  $B9B0  D8 B8 B9                   JUMPF_abs              $B9B8
  $B9B3  0B                         LOADL_quick   ; inline operand = 11
  $B9B4  CB                         MINUS
  $B9B5  D6 B9 B9                   JUMP_abs               $B9B9
 >$B9B8  0B                         LOADL_quick   ; inline operand = 11
 >$B9B9  CF                         RETURN

; ============================================================
; sub $B9BA   (frame_off=-8, body @ $B9BF)
; ============================================================
  $B9BF  89 FF                      BYTE_LOADL_imm1        -1
  $B9C1  2A                         STORE_quick   ; inline operand = 10
  $B9C2  2B                         STORE_quick   ; inline operand = 11
  $B9C3  A4 5E 78                   LOADL_abs              $785E (sel_cursor)
  $B9C6  D8 E2 B9                   JUMPF_abs              $B9E2
  $B9C9  60                         PUSH_qimm   ; inline operand = 0
  $B9CA  AA 5E 78                   PUSH_abs               $785E (sel_cursor)
  $B9CD  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B9D1  54                         LOADR_qimm   ; inline operand = 4
  $B9D2  BE                         URSHIFT
  $B9D3  B3                         PUSHL
  $B9D4  61                         PUSH_qimm   ; inline operand = 1
  $B9D5  AA 5E 78                   PUSH_abs               $785E (sel_cursor)
  $B9D8  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B9DC  5C                         LOADR_qimm   ; inline operand = 12
  $B9DD  B8                         UDIV
  $B9DE  D2                         LSHIFT1
  $B9DF  B4                         POPR
  $B9E0  BB                         ADD
  $B9E1  2B                         STORE_quick   ; inline operand = 11
 >$B9E2  A4 60 78                   LOADL_abs              $7860 (map_sel_cursor)
  $B9E5  D8 01 BA                   JUMPF_abs              $BA01
  $B9E8  60                         PUSH_qimm   ; inline operand = 0
  $B9E9  AA 60 78                   PUSH_abs               $7860 (map_sel_cursor)
  $B9EC  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B9F0  54                         LOADR_qimm   ; inline operand = 4
  $B9F1  BE                         URSHIFT
  $B9F2  B3                         PUSHL
  $B9F3  61                         PUSH_qimm   ; inline operand = 1
  $B9F4  AA 60 78                   PUSH_abs               $7860 (map_sel_cursor)
  $B9F7  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $B9FB  5C                         LOADR_qimm   ; inline operand = 12
  $B9FC  B8                         UDIV
  $B9FD  D2                         LSHIFT1
  $B9FE  B4                         POPR
  $B9FF  BB                         ADD
  $BA00  2A                         STORE_quick   ; inline operand = 10
 >$BA01  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $BA04  D8 0B BA                   JUMPF_abs              $BA0B
  $BA07  42                         LOADL_qimm   ; inline operand = 2
  $BA08  D6 0C BA                   JUMP_abs               $BA0C
 >$BA0B  41                         LOADL_qimm   ; inline operand = 1
 >$BA0C  29                         STORE_quick   ; inline operand = 9
  $BA0D  40                         LOADL_qimm   ; inline operand = 0
  $BA0E  D6 22 BA                   JUMP_abs               $BA22
 >$BA11  0B                         LOADL_quick   ; inline operand = 11
  $BA12  18                         LOADR_quick   ; inline operand = 8
  $BA13  C1                         CMPNE
  $BA14  D8 20 BA                   JUMPF_abs              $BA20
  $BA17  0A                         LOADL_quick   ; inline operand = 10
  $BA18  18                         LOADR_quick   ; inline operand = 8
  $BA19  C1                         CMPNE
  $BA1A  D8 20 BA                   JUMPF_abs              $BA20
  $BA1D  09                         LOADL_quick   ; inline operand = 9
  $BA1E  D1                         DEC
  $BA1F  29                         STORE_quick   ; inline operand = 9
 >$BA20  08                         LOADL_quick   ; inline operand = 8
  $BA21  D0                         INC
 >$BA22  28                         STORE_quick   ; inline operand = 8
  $BA23  09                         LOADL_quick   ; inline operand = 9
  $BA24  D7 11 BA                   JUMPT_abs              $BA11
  $BA27  3C                         PUSH_quick   ; inline operand = 12
  $BA28  08                         LOADL_quick   ; inline operand = 8
  $BA29  D1                         DEC
  $BA2A  D2                         LSHIFT1
  $BA2B  8C D5 BF                   LOADR_imm2             $BFD5
  $BA2E  BB                         ADD
  $BA2F  D3                         BYTE_DEREF
  $BA30  D4                         BYTE_POPSTORE
  $BA31  3D                         PUSH_quick   ; inline operand = 13
  $BA32  08                         LOADL_quick   ; inline operand = 8
  $BA33  D1                         DEC
  $BA34  D2                         LSHIFT1
  $BA35  8C D6 BF                   LOADR_imm2             $BFD6
  $BA38  BB                         ADD
  $BA39  D3                         BYTE_DEREF
  $BA3A  D4                         BYTE_POPSTORE
  $BA3B  CF                         RETURN

; ============================================================
; sub $BA3C   (frame_off=-4, body @ $BA41)
; ============================================================
  $BA41  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $BA44  54                         LOADR_qimm   ; inline operand = 4
  $BA45  DA                         AND
  $BA46  D8 88 BA                   JUMPF_abs              $BA88
  $BA49  DE FC FF                   LEAL_far               $FFFC
  $BA4C  B3                         PUSHL
  $BA4D  DE FD FF                   LEAL_far               $FFFD
  $BA50  B3                         PUSHL
  $BA51  E9 BA B9 04                CALL_abs_imm1          $B9BA (find_free_popup_pos) {bytecode}, $04
  $BA55  64                         PUSH_qimm   ; inline operand = 4
  $BA56  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $BA59  B3                         PUSHL
  $BA5A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BA5D  B3                         PUSHL
  $BA5E  E9 6F AB 06                CALL_abs_imm1          $AB6F (open_window) {bytecode}, $06
  $BA62  8E F5 00                   PUSH_imm2              $00F5
  $BA65  0C                         LOADL_quick   ; inline operand = 12
  $BA66  8B 23                      BYTE_LOADR_imm1        +35
  $BA68  B5                         MULT
  $BA69  8C 3D BC                   LOADR_imm2             $BC3D
  $BA6C  BB                         ADD
  $BA6D  B3                         PUSHL
  $BA6E  0C                         LOADL_quick   ; inline operand = 12
  $BA6F  8B 23                      BYTE_LOADR_imm1        +35
  $BA71  B5                         MULT
  $BA72  8C BC BA                   LOADR_imm2             $BABC
  $BA75  BB                         ADD
  $BA76  B3                         PUSHL
  $BA77  65                         PUSH_qimm   ; inline operand = 5
  $BA78  67                         PUSH_qimm   ; inline operand = 7
  $BA79  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $BA7C  72                         ADD_qimm   ; inline operand = 2
  $BA7D  B3                         PUSHL
  $BA7E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $BA81  73                         ADD_qimm   ; inline operand = 3
  $BA82  B3                         PUSHL
  $BA83  68                         PUSH_qimm   ; inline operand = 8
  $BA84  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
 >$BA88  CF                         RETURN

