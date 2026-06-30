VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 13
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 13: found 60 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=-2, body @ $8008)
; ============================================================
  $8008  62                         PUSH_qimm   ; inline operand = 2
  $8009  64                         PUSH_qimm   ; inline operand = 4
  $800A  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $800E  2B                         STORE_quick   ; inline operand = 11
  $800F  8E EE 00                   PUSH_imm2              $00EE
  $8012  62                         PUSH_qimm   ; inline operand = 2
  $8013  63                         PUSH_qimm   ; inline operand = 3
  $8014  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8018  AC 35 82                   CALL_abs               $8235 (process_world_turn) {bytecode}
  $801B  3B                         PUSH_quick   ; inline operand = 11
  $801C  62                         PUSH_qimm   ; inline operand = 2
  $801D  63                         PUSH_qimm   ; inline operand = 3
  $801E  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8022  CF                         RETURN

; ============================================================
; sub $8023   (frame_off=-3, body @ $8028)
; ============================================================
  $8028  8A 31 60                   LOADL_imm2             $6031 (officer_array)
  $802B  2B                         STORE_quick   ; inline operand = 11
  $802C  40                         LOADL_qimm   ; inline operand = 0
  $802D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8030  D6 5C 80                   JUMP_abs               $805C
 >$8033  0B                         LOADL_quick   ; inline operand = 11
  $8034  8F 13                      BYTE_ADD_imm1          +19
  $8036  B0                         DEREF
  $8037  8B FF                      BYTE_LOADR_imm1        -1
  $8039  C1                         CMPNE
  $803A  D8 4E 80                   JUMPF_abs              $804E
  $803D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8040  B3                         PUSHL
  $8041  61                         PUSH_qimm   ; inline operand = 1
  $8042  3B                         PUSH_quick   ; inline operand = 11
  $8043  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8047  B4                         POPR
  $8048  C0                         CMPEQ
  $8049  D8 4E 80                   JUMPF_abs              $804E
  $804C  0B                         LOADL_quick   ; inline operand = 11
  $804D  CF                         RETURN
 >$804E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8051  D0                         INC
  $8052  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8055  D1                         DEC
  $8056  0B                         LOADL_quick   ; inline operand = 11
  $8057  8F 15                      BYTE_ADD_imm1          +21
  $8059  2B                         STORE_quick   ; inline operand = 11
  $805A  8F EB                      BYTE_ADD_imm1          -21
 >$805C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $805F  8C D7 00                   LOADR_imm2             $00D7
  $8062  C6                         UCMPLT
  $8063  D7 33 80                   JUMPT_abs              $8033
  $8066  40                         LOADL_qimm   ; inline operand = 0
  $8067  CF                         RETURN

; ============================================================
; sub $8068   (frame_off=-9, body @ $806D)
; ============================================================
  $806D  40                         LOADL_qimm   ; inline operand = 0
  $806E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8071  40                         LOADL_qimm   ; inline operand = 0
  $8072  85 F9                      STORE_near             $F9
  $8074  40                         LOADL_qimm   ; inline operand = 0
  $8075  D6 FB 80                   JUMP_abs               $80FB
 >$8078  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $807B  B3                         PUSHL
  $807C  3C                         PUSH_quick   ; inline operand = 12
  $807D  8E CD A8                   PUSH_imm2              $A8CD
  $8080  8E E0 00                   PUSH_imm2              $00E0
  $8083  62                         PUSH_qimm   ; inline operand = 2
  $8084  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8088  A2 FB FF                   BYTE_STORE_far         $FFFB
  $808B  8C FF 00                   LOADR_imm2             $00FF
  $808E  C1                         CMPNE
  $808F  D8 F7 80                   JUMPF_abs              $80F7
  $8092  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8095  8B 19                      BYTE_LOADR_imm1        +25
  $8097  B5                         MULT
  $8098  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $809B  BB                         ADD
  $809C  85 F7                      STORE_near             $F7
  $809E  87 F7                      PUSH_near              $F7
  $80A0  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $80A4  D7 AB 80                   JUMPT_abs              $80AB
  $80A7  41                         LOADL_qimm   ; inline operand = 1
  $80A8  D6 AC 80                   JUMP_abs               $80AC
 >$80AB  40                         LOADL_qimm   ; inline operand = 0
 >$80AC  D8 B4 80                   JUMPF_abs              $80B4
  $80AF  89 14                      BYTE_LOADL_imm1        +20
  $80B1  D6 BC 80                   JUMP_abs               $80BC
 >$80B4  87 F7                      PUSH_near              $F7
  $80B6  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $80BA  76                         ADD_qimm   ; inline operand = 6
  $80BB  D3                         BYTE_DEREF
 >$80BC  A2 FD FF                   BYTE_STORE_far         $FFFD
  $80BF  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $80C2  B3                         PUSHL
  $80C3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $80C6  B3                         PUSHL
  $80C7  81 F7                      LOADL_near             $F7
  $80C9  8F 15                      BYTE_ADD_imm1          +21
  $80CB  D3                         BYTE_DEREF
  $80CC  51                         LOADR_qimm   ; inline operand = 1
  $80CD  BE                         URSHIFT
  $80CE  B4                         POPR
  $80CF  BB                         ADD
  $80D0  D0                         INC
  $80D1  A2 FC FF                   BYTE_STORE_far         $FFFC
  $80D4  B4                         POPR
  $80D5  C8                         UCMPGT
  $80D6  D8 F7 80                   JUMPF_abs              $80F7
  $80D9  8D 64                      BYTE_PUSH_imm1         +100
  $80DB  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $80DF  8B 32                      BYTE_LOADR_imm1        +50
  $80E1  C6                         UCMPLT
  $80E2  D8 E9 80                   JUMPF_abs              $80E9
  $80E5  41                         LOADL_qimm   ; inline operand = 1
  $80E6  D6 EA 80                   JUMP_abs               $80EA
 >$80E9  40                         LOADL_qimm   ; inline operand = 0
 >$80EA  D8 F7 80                   JUMPF_abs              $80F7
  $80ED  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $80F0  A2 FE FF                   BYTE_STORE_far         $FFFE
  $80F3  81 F7                      LOADL_near             $F7
  $80F5  85 F9                      STORE_near             $F9
 >$80F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80FA  D0                         INC
 >$80FB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $80FE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8101  56                         LOADR_qimm   ; inline operand = 6
  $8102  C6                         UCMPLT
  $8103  D7 78 80                   JUMPT_abs              $8078
  $8106  81 F9                      LOADL_near             $F9
  $8108  CF                         RETURN

; ============================================================
; sub $8109   (frame_off=-4, body @ $810E)
; ============================================================
  $810E  0D                         LOADL_quick   ; inline operand = 13
  $810F  B0                         DEREF
  $8110  2B                         STORE_quick   ; inline operand = 11
  $8111  3D                         PUSH_quick   ; inline operand = 13
  $8112  0C                         LOADL_quick   ; inline operand = 12
  $8113  76                         ADD_qimm   ; inline operand = 6
  $8114  B0                         DEREF
  $8115  B3                         PUSHL
  $8116  8E C7 BA                   PUSH_imm2              $BAC7
  $8119  8E E0 00                   PUSH_imm2              $00E0
  $811C  62                         PUSH_qimm   ; inline operand = 2
  $811D  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8121  2A                         STORE_quick   ; inline operand = 10
  $8122  0A                         LOADL_quick   ; inline operand = 10
  $8123  D7 2C 81                   JUMPT_abs              $812C
  $8126  0C                         LOADL_quick   ; inline operand = 12
  $8127  76                         ADD_qimm   ; inline operand = 6
  $8128  B3                         PUSHL
  $8129  D6 2D 81                   JUMP_abs               $812D
 >$812C  3A                         PUSH_quick   ; inline operand = 10
 >$812D  0B                         LOADL_quick   ; inline operand = 11
  $812E  B1                         POPSTORE
  $812F  CF                         RETURN

; ============================================================
; sub $8130   (frame_off=+0, body @ $8135)
; ============================================================
  $8135  AC 3B 97                   CALL_abs               $973B (run_monthly_upkeep) {bytecode}
  $8138  AC 95 9D                   CALL_abs               $9D95 (spawn_free_officer) {bytecode}
  $813B  AC 96 9B                   CALL_abs               $9B96 (run_annual_officer_processing) {bytecode}
  $813E  CF                         RETURN

; ============================================================
; sub $813F   (frame_off=+0, body @ $8144)
; ============================================================
  $8144  A0 0B 00                   BYTE_LOADL_far         $000B
  $8147  D5 00 00 04 00 6F 81 56 81 8E 81 AE ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$8156 1=>$818E 2=>$81AE 3=>$81A8 default=>$816F
 >$8156  AC 1B 96                   CALL_abs               $961B (run_gold_tax) {bytecode}
  $8159  8E FF 00                   PUSH_imm2              $00FF
  $815C  69                         PUSH_qimm   ; inline operand = 9
  $815D  8E 3B 78                   PUSH_imm2              $783B
  $8160  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8164  8E FF 00                   PUSH_imm2              $00FF
  $8167  69                         PUSH_qimm   ; inline operand = 9
  $8168  8E 32 78                   PUSH_imm2              $7832 (event_province)
  $816B  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
 >$816F  A0 0B 00                   BYTE_LOADL_far         $000B
  $8172  52                         LOADR_qimm   ; inline operand = 2
  $8173  C6                         UCMPLT
  $8174  D8 7F 81                   JUMPF_abs              $817F
  $8177  A0 0B 00                   BYTE_LOADL_far         $000B
  $817A  B3                         PUSHL
  $817B  E9 18 93 02                CALL_abs_imm1          $9318 (roll_random_event) {bytecode}, $02
 >$817F  A0 0B 00                   BYTE_LOADL_far         $000B
  $8182  51                         LOADR_qimm   ; inline operand = 1
  $8183  DA                         AND
  $8184  D7 8A 81                   JUMPT_abs              $818A
  $8187  AC 8B 8C                   CALL_abs               $8C8B (run_revolt_event) {bytecode}
 >$818A  AC 90 93                   CALL_abs               $9390 (run_officer_migration) {bytecode}
  $818D  CF                         RETURN
 >$818E  A5 3B 78                   BYTE_LOADL_abs         $783B
  $8191  8C FF 00                   LOADR_imm2             $00FF
  $8194  C1                         CMPNE
  $8195  D8 9E 81                   JUMPF_abs              $819E
  $8198  AC C8 90                   CALL_abs               $90C8 (event_flood) {bytecode}
  $819B  D6 6F 81                   JUMP_abs               $816F
 >$819E  A5 32 78                   BYTE_LOADL_abs         $7832 (event_province)
  $81A1  8C FF 00                   LOADR_imm2             $00FF
  $81A4  C1                         CMPNE
  $81A5  D8 6F 81                   JUMPF_abs              $816F
 >$81A8  AC B7 90                   CALL_abs               $90B7 (event_plague) {bytecode}
  $81AB  D6 6F 81                   JUMP_abs               $816F
 >$81AE  AC 3C 95                   CALL_abs               $953C (run_food_harvest) {bytecode}
  $81B1  AC C8 90                   CALL_abs               $90C8 (event_flood) {bytecode}
  $81B4  D6 A8 81                   JUMP_abs               $81A8

; ============================================================
; sub $81B7   (frame_off=+0, body @ $81BC)
; ============================================================
  $81BC  AC 35 89                   CALL_abs               $8935 (run_defection_sweep) {bytecode}
  $81BF  AC 18 A1                   CALL_abs               $A118 {native}
  $81C2  CF                         RETURN

; ============================================================
; sub $81C3   (frame_off=-7, body @ $81C8)
; ============================================================
  $81C8  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $81CB  2B                         STORE_quick   ; inline operand = 11
  $81CC  3B                         PUSH_quick   ; inline operand = 11
  $81CD  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $81D1  85 FB                      STORE_near             $FB
  $81D3  40                         LOADL_qimm   ; inline operand = 0
  $81D4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $81D7  D6 19 82                   JUMP_abs               $8219
 >$81DA  3B                         PUSH_quick   ; inline operand = 11
  $81DB  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $81DF  D7 E6 81                   JUMPT_abs              $81E6
  $81E2  41                         LOADL_qimm   ; inline operand = 1
  $81E3  D6 E7 81                   JUMP_abs               $81E7
 >$81E6  40                         LOADL_qimm   ; inline operand = 0
 >$81E7  D7 FC 81                   JUMPT_abs              $81FC
  $81EA  0B                         LOADL_quick   ; inline operand = 11
  $81EB  7F                         ADD_qimm   ; inline operand = 15
  $81EC  D3                         BYTE_DEREF
  $81ED  8C FF 00                   LOADR_imm2             $00FF
  $81F0  C1                         CMPNE
  $81F1  D8 F8 81                   JUMPF_abs              $81F8
  $81F4  41                         LOADL_qimm   ; inline operand = 1
  $81F5  D6 F9 81                   JUMP_abs               $81F9
 >$81F8  40                         LOADL_qimm   ; inline operand = 0
 >$81F9  D8 FE 81                   JUMPF_abs              $81FE
 >$81FC  40                         LOADL_qimm   ; inline operand = 0
  $81FD  CF                         RETURN
 >$81FE  3B                         PUSH_quick   ; inline operand = 11
  $81FF  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8203  83 FB                      LOADR_near             $FB
  $8205  C1                         CMPNE
  $8206  D8 0B 82                   JUMPF_abs              $820B
  $8209  40                         LOADL_qimm   ; inline operand = 0
  $820A  CF                         RETURN
 >$820B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $820E  D0                         INC
  $820F  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8212  D1                         DEC
  $8213  0B                         LOADL_quick   ; inline operand = 11
  $8214  8F 19                      BYTE_ADD_imm1          +25
  $8216  2B                         STORE_quick   ; inline operand = 11
  $8217  8F E7                      BYTE_ADD_imm1          -25
 >$8219  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $821C  8B 29                      BYTE_LOADR_imm1        +41
  $821E  C6                         UCMPLT
  $821F  D7 DA 81                   JUMPT_abs              $81DA
  $8222  41                         LOADL_qimm   ; inline operand = 1
  $8223  CF                         RETURN

; ============================================================
; sub $8224   (frame_off=+0, body @ $8229)
; ============================================================
  $8229  8E A8 A4                   PUSH_imm2              $A4A8
  $822C  8E E0 00                   PUSH_imm2              $00E0
  $822F  62                         PUSH_qimm   ; inline operand = 2
  $8230  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
  $8234  CF                         RETURN

; ============================================================
; sub $8235   (frame_off=-2, body @ $823A)
; ============================================================
  $823A  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $823D  8B 20                      BYTE_LOADR_imm1        +32
  $823F  DA                         AND
  $8240  D8 44 82                   JUMPF_abs              $8244
  $8243  CF                         RETURN
 >$8244  AC C3 81                   CALL_abs               $81C3 (check_unification) {bytecode}
  $8247  D8 50 82                   JUMPF_abs              $8250
  $824A  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $824D  AC 37 E0                   CALL_abs               $E037 (os_enter_mode_242) {bytecode}
 >$8250  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $8253  D0                         INC
  $8254  A9 08 60                   BYTE_STORE_abs         $6008 (cur_month)
  $8257  5C                         LOADR_qimm   ; inline operand = 12
  $8258  C0                         CMPEQ
  $8259  D8 67 82                   JUMPF_abs              $8267
  $825C  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $825F  D0                         INC
  $8260  A8 06 60                   STORE_abs              $6006 (cur_year)
  $8263  40                         LOADL_qimm   ; inline operand = 0
  $8264  A9 08 60                   BYTE_STORE_abs         $6008 (cur_month)
 >$8267  AC 71 D3                   CALL_abs               $D371 (draw_date_header) {bytecode}
  $826A  60                         PUSH_qimm   ; inline operand = 0
  $826B  8E 7A A5                   PUSH_imm2              $A57A
  $826E  8E E0 00                   PUSH_imm2              $00E0
  $8271  62                         PUSH_qimm   ; inline operand = 2
  $8272  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8276  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $8279  D7 7F 82                   JUMPT_abs              $827F
  $827C  AC 30 81                   CALL_abs               $8130 (run_recruit_and_events) {bytecode}
 >$827F  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $8282  53                         LOADR_qimm   ; inline operand = 3
  $8283  BA                         UMOD
  $8284  D7 94 82                   JUMPT_abs              $8294
  $8287  A5 08 60                   BYTE_LOADL_abs         $6008 (cur_month)
  $828A  53                         LOADR_qimm   ; inline operand = 3
  $828B  B8                         UDIV
  $828C  B3                         PUSHL
  $828D  E9 3F 81 02                CALL_abs_imm1          $813F (run_seasonal_event) {bytecode}, $02
  $8291  AC 24 82                   CALL_abs               $8224 (redraw_map_wrap) {bytecode}
 >$8294  AC B7 81                   CALL_abs               $81B7 (run_officer_aging) {bytecode}
  $8297  AC 00 84                   CALL_abs               $8400 (recompute_province_power) {bytecode}
  $829A  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $829D  8B 40                      BYTE_LOADR_imm1        +64
  $829F  DA                         AND
  $82A0  D8 BC 82                   JUMPF_abs              $82BC
  $82A3  8A BF 00                   LOADL_imm2             $00BF
  $82A6  CD                         SWAP
  $82A7  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $82AA  DA                         AND
  $82AB  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $82AE  D6 BC 82                   JUMP_abs               $82BC
 >$82B1  8E FD AB                   PUSH_imm2              $ABFD
  $82B4  8E E0 00                   PUSH_imm2              $00E0
  $82B7  62                         PUSH_qimm   ; inline operand = 2
  $82B8  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$82BC  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $82BF  D7 B1 82                   JUMPT_abs              $82B1
  $82C2  CF                         RETURN

; ============================================================
; sub $82C3   (frame_off=-98, body @ $82C8)
; ============================================================
  $82C8  DE A2 FF                   LEAL_far               $FFA2
  $82CB  85 A0                      STORE_near             $A0
  $82CD  40                         LOADL_qimm   ; inline operand = 0
  $82CE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $82D1  0C                         LOADL_quick   ; inline operand = 12
  $82D2  72                         ADD_qimm   ; inline operand = 2
  $82D3  D6 E8 82                   JUMP_abs               $82E8
 >$82D6  81 A0                      LOADL_near             $A0
  $82D8  72                         ADD_qimm   ; inline operand = 2
  $82D9  85 A0                      STORE_near             $A0
  $82DB  8F FE                      BYTE_ADD_imm1          -2
  $82DD  B3                         PUSHL
  $82DE  08                         LOADL_quick   ; inline operand = 8
  $82DF  B1                         POPSTORE
  $82E0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $82E3  D0                         INC
  $82E4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $82E7  08                         LOADL_quick   ; inline operand = 8
 >$82E8  B0                         DEREF
  $82E9  28                         STORE_quick   ; inline operand = 8
  $82EA  08                         LOADL_quick   ; inline operand = 8
  $82EB  D7 D6 82                   JUMPT_abs              $82D6
  $82EE  87 A0                      PUSH_near              $A0
  $82F0  40                         LOADL_qimm   ; inline operand = 0
  $82F1  B1                         POPSTORE
  $82F2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $82F5  52                         LOADR_qimm   ; inline operand = 2
  $82F6  C6                         UCMPLT
  $82F7  D8 FB 82                   JUMPF_abs              $82FB
  $82FA  CF                         RETURN
 >$82FB  DE A2 FF                   LEAL_far               $FFA2
  $82FE  85 A0                      STORE_near             $A0
  $8300  81 A2                      LOADL_near             $A2
  $8302  7F                         ADD_qimm   ; inline operand = 15
  $8303  D3                         BYTE_DEREF
  $8304  8C FF 00                   LOADR_imm2             $00FF
  $8307  C1                         CMPNE
  $8308  D8 0F 83                   JUMPF_abs              $830F
  $830B  41                         LOADL_qimm   ; inline operand = 1
  $830C  D6 10 83                   JUMP_abs               $8310
 >$830F  40                         LOADL_qimm   ; inline operand = 0
 >$8310  D7 1F 83                   JUMPT_abs              $831F
  $8313  81 A2                      LOADL_near             $A2
  $8315  72                         ADD_qimm   ; inline operand = 2
  $8316  B0                         DEREF
  $8317  B3                         PUSHL
  $8318  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $831C  D7 20 83                   JUMPT_abs              $8320
 >$831F  CF                         RETURN
 >$8320  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8323  D1                         DEC
  $8324  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8327  81 A0                      LOADL_near             $A0
  $8329  72                         ADD_qimm   ; inline operand = 2
  $832A  85 A0                      STORE_near             $A0
  $832C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $832F  52                         LOADR_qimm   ; inline operand = 2
  $8330  C6                         UCMPLT
  $8331  D8 35 83                   JUMPF_abs              $8335
  $8334  CF                         RETURN
 >$8335  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8338  D1                         DEC
  $8339  A2 FC FF                   BYTE_STORE_far         $FFFC
  $833C  40                         LOADL_qimm   ; inline operand = 0
  $833D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8340  D6 E4 83                   JUMP_abs               $83E4
 >$8343  81 A0                      LOADL_near             $A0
  $8345  B0                         DEREF
  $8346  72                         ADD_qimm   ; inline operand = 2
  $8347  B0                         DEREF
  $8348  D8 5F 83                   JUMPF_abs              $835F
  $834B  81 A0                      LOADL_near             $A0
  $834D  B0                         DEREF
  $834E  72                         ADD_qimm   ; inline operand = 2
  $834F  B0                         DEREF
  $8350  B3                         PUSHL
  $8351  8E 98 B6                   PUSH_imm2              $B698
  $8354  8E E0 00                   PUSH_imm2              $00E0
  $8357  62                         PUSH_qimm   ; inline operand = 2
  $8358  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $835C  D6 60 83                   JUMP_abs               $8360
 >$835F  40                         LOADL_qimm   ; inline operand = 0
 >$8360  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8363  81 A0                      LOADL_near             $A0
  $8365  72                         ADD_qimm   ; inline operand = 2
  $8366  85 9E                      STORE_near             $9E
  $8368  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $836B  D0                         INC
  $836C  A2 FA FF                   BYTE_STORE_far         $FFFA
  $836F  D6 C9 83                   JUMP_abs               $83C9
 >$8372  81 9E                      LOADL_near             $9E
  $8374  B0                         DEREF
  $8375  28                         STORE_quick   ; inline operand = 8
  $8376  08                         LOADL_quick   ; inline operand = 8
  $8377  7F                         ADD_qimm   ; inline operand = 15
  $8378  D3                         BYTE_DEREF
  $8379  8C FF 00                   LOADR_imm2             $00FF
  $837C  C1                         CMPNE
  $837D  D8 84 83                   JUMPF_abs              $8384
  $8380  41                         LOADL_qimm   ; inline operand = 1
  $8381  D6 85 83                   JUMP_abs               $8385
 >$8384  40                         LOADL_qimm   ; inline operand = 0
 >$8385  D8 8C 83                   JUMPF_abs              $838C
  $8388  40                         LOADL_qimm   ; inline operand = 0
  $8389  D6 9B 83                   JUMP_abs               $839B
 >$838C  08                         LOADL_quick   ; inline operand = 8
  $838D  72                         ADD_qimm   ; inline operand = 2
  $838E  B0                         DEREF
  $838F  B3                         PUSHL
  $8390  8E 98 B6                   PUSH_imm2              $B698
  $8393  8E E0 00                   PUSH_imm2              $00E0
  $8396  62                         PUSH_qimm   ; inline operand = 2
  $8397  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$839B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $839E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $83A1  B3                         PUSHL
  $83A2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $83A5  B4                         POPR
  $83A6  C6                         UCMPLT
  $83A7  D8 BA 83                   JUMPF_abs              $83BA
  $83AA  87 9E                      PUSH_near              $9E
  $83AC  81 A0                      LOADL_near             $A0
  $83AE  B0                         DEREF
  $83AF  B1                         POPSTORE
  $83B0  87 A0                      PUSH_near              $A0
  $83B2  08                         LOADL_quick   ; inline operand = 8
  $83B3  B1                         POPSTORE
  $83B4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $83B7  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$83BA  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $83BD  D0                         INC
  $83BE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $83C1  D1                         DEC
  $83C2  81 9E                      LOADL_near             $9E
  $83C4  72                         ADD_qimm   ; inline operand = 2
  $83C5  85 9E                      STORE_near             $9E
  $83C7  8F FE                      BYTE_ADD_imm1          -2
 >$83C9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $83CC  B3                         PUSHL
  $83CD  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $83D0  B4                         POPR
  $83D1  C6                         UCMPLT
  $83D2  D7 72 83                   JUMPT_abs              $8372
  $83D5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $83D8  D0                         INC
  $83D9  A2 FB FF                   BYTE_STORE_far         $FFFB
  $83DC  D1                         DEC
  $83DD  81 A0                      LOADL_near             $A0
  $83DF  72                         ADD_qimm   ; inline operand = 2
  $83E0  85 A0                      STORE_near             $A0
  $83E2  8F FE                      BYTE_ADD_imm1          -2
 >$83E4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $83E7  B3                         PUSHL
  $83E8  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $83EB  B4                         POPR
  $83EC  C6                         UCMPLT
  $83ED  D7 43 83                   JUMPT_abs              $8343
  $83F0  DE A2 FF                   LEAL_far               $FFA2
  $83F3  B3                         PUSHL
  $83F4  8E 3E BD                   PUSH_imm2              $BD3E
  $83F7  8E E0 00                   PUSH_imm2              $00E0
  $83FA  62                         PUSH_qimm   ; inline operand = 2
  $83FB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $83FF  CF                         RETURN

; ============================================================
; sub $8400   (frame_off=-11, body @ $8405)
; ============================================================
  $8405  40                         LOADL_qimm   ; inline operand = 0
  $8406  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8409  8A D4 71                   LOADL_imm2             $71D4 (ruler_array)
  $840C  85 F7                      STORE_near             $F7
  $840E  8A 07 78                   LOADL_imm2             $7807 (province_turn_order)
  $8411  85 FB                      STORE_near             $FB
  $8413  D6 44 84                   JUMP_abs               $8444
 >$8416  81 F7                      LOADL_near             $F7
  $8418  B0                         DEREF
  $8419  D8 34 84                   JUMPF_abs              $8434
  $841C  81 F7                      LOADL_near             $F7
  $841E  72                         ADD_qimm   ; inline operand = 2
  $841F  B0                         DEREF
  $8420  D8 34 84                   JUMPF_abs              $8434
  $8423  81 FB                      LOADL_near             $FB
  $8425  72                         ADD_qimm   ; inline operand = 2
  $8426  85 FB                      STORE_near             $FB
  $8428  8F FE                      BYTE_ADD_imm1          -2
  $842A  B3                         PUSHL
  $842B  81 F7                      LOADL_near             $F7
  $842D  B1                         POPSTORE
  $842E  87 F7                      PUSH_near              $F7
  $8430  E9 C3 82 02                CALL_abs_imm1          $82C3 (sort_province_officers) {bytecode}, $02
 >$8434  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8437  D0                         INC
  $8438  A2 FF FF                   BYTE_STORE_far         $FFFF
  $843B  D1                         DEC
  $843C  81 F7                      LOADL_near             $F7
  $843E  8F 22                      BYTE_ADD_imm1          +34
  $8440  85 F7                      STORE_near             $F7
  $8442  8F DE                      BYTE_ADD_imm1          -34
 >$8444  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8447  8B 10                      BYTE_LOADR_imm1        +16
  $8449  C6                         UCMPLT
  $844A  D7 16 84                   JUMPT_abs              $8416
  $844D  87 FB                      PUSH_near              $FB
  $844F  40                         LOADL_qimm   ; inline operand = 0
  $8450  B1                         POPSTORE
  $8451  8A 07 78                   LOADL_imm2             $7807 (province_turn_order)
  $8454  D6 A1 84                   JUMP_abs               $84A1
 >$8457  40                         LOADL_qimm   ; inline operand = 0
  $8458  85 FD                      STORE_near             $FD
  $845A  81 F7                      LOADL_near             $F7
  $845C  72                         ADD_qimm   ; inline operand = 2
  $845D  D6 8F 84                   JUMP_abs               $848F
 >$8460  81 F5                      LOADL_near             $F5
  $8462  7F                         ADD_qimm   ; inline operand = 15
  $8463  D3                         BYTE_DEREF
  $8464  8C FF 00                   LOADR_imm2             $00FF
  $8467  C1                         CMPNE
  $8468  D8 6F 84                   JUMPF_abs              $846F
  $846B  41                         LOADL_qimm   ; inline operand = 1
  $846C  D6 70 84                   JUMP_abs               $8470
 >$846F  40                         LOADL_qimm   ; inline operand = 0
 >$8470  D7 8D 84                   JUMPT_abs              $848D
  $8473  81 F5                      LOADL_near             $F5
  $8475  72                         ADD_qimm   ; inline operand = 2
  $8476  B0                         DEREF
  $8477  B3                         PUSHL
  $8478  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $847C  5A                         LOADR_qimm   ; inline operand = 10
  $847D  B5                         MULT
  $847E  B3                         PUSHL
  $847F  87 F5                      PUSH_near              $F5
  $8481  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $8485  B4                         POPR
  $8486  BB                         ADD
  $8487  CD                         SWAP
  $8488  81 FD                      LOADL_near             $FD
  $848A  BB                         ADD
  $848B  85 FD                      STORE_near             $FD
 >$848D  81 F5                      LOADL_near             $F5
 >$848F  B0                         DEREF
  $8490  85 F5                      STORE_near             $F5
  $8492  81 F5                      LOADL_near             $F5
  $8494  D7 60 84                   JUMPT_abs              $8460
  $8497  81 F7                      LOADL_near             $F7
  $8499  7C                         ADD_qimm   ; inline operand = 12
  $849A  B3                         PUSHL
  $849B  81 FD                      LOADL_near             $FD
  $849D  B1                         POPSTORE
  $849E  81 FB                      LOADL_near             $FB
  $84A0  72                         ADD_qimm   ; inline operand = 2
 >$84A1  85 FB                      STORE_near             $FB
  $84A3  81 FB                      LOADL_near             $FB
  $84A5  B0                         DEREF
  $84A6  85 F7                      STORE_near             $F7
  $84A8  D7 57 84                   JUMPT_abs              $8457
  $84AB  8A 07 78                   LOADL_imm2             $7807 (province_turn_order)
  $84AE  D6 E4 84                   JUMP_abs               $84E4
 >$84B1  81 FB                      LOADL_near             $FB
  $84B3  D6 D8 84                   JUMP_abs               $84D8
 >$84B6  81 F9                      LOADL_near             $F9
  $84B8  B0                         DEREF
  $84B9  7C                         ADD_qimm   ; inline operand = 12
  $84BA  B0                         DEREF
  $84BB  B3                         PUSHL
  $84BC  81 FB                      LOADL_near             $FB
  $84BE  B0                         DEREF
  $84BF  7C                         ADD_qimm   ; inline operand = 12
  $84C0  B0                         DEREF
  $84C1  B4                         POPR
  $84C2  C8                         UCMPGT
  $84C3  D8 D6 84                   JUMPF_abs              $84D6
  $84C6  81 FB                      LOADL_near             $FB
  $84C8  B0                         DEREF
  $84C9  85 F7                      STORE_near             $F7
  $84CB  87 FB                      PUSH_near              $FB
  $84CD  81 F9                      LOADL_near             $F9
  $84CF  B0                         DEREF
  $84D0  B1                         POPSTORE
  $84D1  87 F9                      PUSH_near              $F9
  $84D3  81 F7                      LOADL_near             $F7
  $84D5  B1                         POPSTORE
 >$84D6  81 F9                      LOADL_near             $F9
 >$84D8  72                         ADD_qimm   ; inline operand = 2
  $84D9  85 F9                      STORE_near             $F9
  $84DB  81 F9                      LOADL_near             $F9
  $84DD  B0                         DEREF
  $84DE  D7 B6 84                   JUMPT_abs              $84B6
  $84E1  81 FB                      LOADL_near             $FB
  $84E3  72                         ADD_qimm   ; inline operand = 2
 >$84E4  85 FB                      STORE_near             $FB
  $84E6  81 FB                      LOADL_near             $FB
  $84E8  B0                         DEREF
  $84E9  D7 B1 84                   JUMPT_abs              $84B1
  $84EC  CF                         RETURN

; ============================================================
; sub $84ED   (frame_off=-2, body @ $84F2)
; ============================================================
  $84F2  3D                         PUSH_quick   ; inline operand = 13
  $84F3  3C                         PUSH_quick   ; inline operand = 12
  $84F4  8E C1 AA                   PUSH_imm2              $AAC1
  $84F7  8E E0 00                   PUSH_imm2              $00E0
  $84FA  62                         PUSH_qimm   ; inline operand = 2
  $84FB  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $84FF  3D                         PUSH_quick   ; inline operand = 13
  $8500  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8504  2B                         STORE_quick   ; inline operand = 11
  $8505  B3                         PUSHL
  $8506  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $850A  D8 40 85                   JUMPF_abs              $8540
  $850D  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $8510  60                         PUSH_qimm   ; inline operand = 0
  $8511  0B                         LOADL_quick   ; inline operand = 11
  $8512  B0                         DEREF
  $8513  B3                         PUSHL
  $8514  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8518  B3                         PUSHL
  $8519  8E E0 A7                   PUSH_imm2              $A7E0 (msg_c1_master)
  $851C  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $8520  0C                         LOADL_quick   ; inline operand = 12
  $8521  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8524  BC                         SUB
  $8525  8B 19                      BYTE_LOADR_imm1        +25
  $8527  B8                         UDIV
  $8528  D0                         INC
  $8529  B3                         PUSHL
  $852A  60                         PUSH_qimm   ; inline operand = 0
  $852B  3D                         PUSH_quick   ; inline operand = 13
  $852C  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8530  B3                         PUSHL
  $8531  8E F0 A7                   PUSH_imm2              $A7F0 (msg_of_province_has_become_a)
  $8534  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $8538  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $853B  6A                         PUSH_qimm   ; inline operand = 10
  $853C  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
 >$8540  3D                         PUSH_quick   ; inline operand = 13
  $8541  3C                         PUSH_quick   ; inline operand = 12
  $8542  8E 09 A9                   PUSH_imm2              $A909
  $8545  8E E0 00                   PUSH_imm2              $00E0
  $8548  62                         PUSH_qimm   ; inline operand = 2
  $8549  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $854D  B3                         PUSHL
  $854E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8552  D2                         LSHIFT1
  $8553  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $8556  BB                         ADD
  $8557  B0                         DEREF
  $8558  B3                         PUSHL
  $8559  8E 84 A7                   PUSH_imm2              $A784
  $855C  8E E0 00                   PUSH_imm2              $00E0
  $855F  62                         PUSH_qimm   ; inline operand = 2
  $8560  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8564  CF                         RETURN

; ============================================================
; sub $8565   (frame_off=+0, body @ $856A)
; ============================================================
  $856A  0C                         LOADL_quick   ; inline operand = 12
  $856B  8F 18                      BYTE_ADD_imm1          +24
  $856D  B3                         PUSHL
  $856E  8D 50                      BYTE_PUSH_imm1         +80
  $8570  0C                         LOADL_quick   ; inline operand = 12
  $8571  8F 18                      BYTE_ADD_imm1          +24
  $8573  D3                         BYTE_DEREF
  $8574  B3                         PUSHL
  $8575  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8579  B3                         PUSHL
  $857A  65                         PUSH_qimm   ; inline operand = 5
  $857B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $857F  7A                         ADD_qimm   ; inline operand = 10
  $8580  B3                         PUSHL
  $8581  E9 6C F3 04                CALL_abs_imm1          $F36C (max16) {native}, $04
  $8585  D4                         BYTE_POPSTORE
  $8586  CF                         RETURN

; ============================================================
; sub $8587   (frame_off=-4, body @ $858C)
; ============================================================
  $858C  3C                         PUSH_quick   ; inline operand = 12
  $858D  8E 09 A9                   PUSH_imm2              $A909
  $8590  8E E0 00                   PUSH_imm2              $00E0
  $8593  62                         PUSH_qimm   ; inline operand = 2
  $8594  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8598  8A E1 7B                   LOADL_imm2             $7BE1 (target_prov_list)
  $859B  D6 E6 85                   JUMP_abs               $85E6
 >$859E  3B                         PUSH_quick   ; inline operand = 11
  $859F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $85A3  D7 AA 85                   JUMPT_abs              $85AA
  $85A6  41                         LOADL_qimm   ; inline operand = 1
  $85A7  D6 AB 85                   JUMP_abs               $85AB
 >$85AA  40                         LOADL_qimm   ; inline operand = 0
 >$85AB  D7 E4 85                   JUMPT_abs              $85E4
  $85AE  0D                         LOADL_quick   ; inline operand = 13
  $85AF  77                         ADD_qimm   ; inline operand = 7
  $85B0  D3                         BYTE_DEREF
  $85B1  B3                         PUSHL
  $85B2  3B                         PUSH_quick   ; inline operand = 11
  $85B3  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $85B7  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $85BA  BC                         SUB
  $85BB  8B 22                      BYTE_LOADR_imm1        +34
  $85BD  B8                         UDIV
  $85BE  B4                         POPR
  $85BF  C0                         CMPEQ
  $85C0  D8 E4 85                   JUMPF_abs              $85E4
  $85C3  0B                         LOADL_quick   ; inline operand = 11
  $85C4  7F                         ADD_qimm   ; inline operand = 15
  $85C5  D3                         BYTE_DEREF
  $85C6  8C FF 00                   LOADR_imm2             $00FF
  $85C9  C1                         CMPNE
  $85CA  D8 D1 85                   JUMPF_abs              $85D1
  $85CD  41                         LOADL_qimm   ; inline operand = 1
  $85CE  D6 D2 85                   JUMP_abs               $85D2
 >$85D1  40                         LOADL_qimm   ; inline operand = 0
 >$85D2  D7 E4 85                   JUMPT_abs              $85E4
  $85D5  3D                         PUSH_quick   ; inline operand = 13
  $85D6  3B                         PUSH_quick   ; inline operand = 11
  $85D7  8E 33 AA                   PUSH_imm2              $AA33
  $85DA  8E E0 00                   PUSH_imm2              $00E0
  $85DD  62                         PUSH_qimm   ; inline operand = 2
  $85DE  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $85E2  41                         LOADL_qimm   ; inline operand = 1
  $85E3  CF                         RETURN
 >$85E4  0A                         LOADL_quick   ; inline operand = 10
  $85E5  72                         ADD_qimm   ; inline operand = 2
 >$85E6  2A                         STORE_quick   ; inline operand = 10
  $85E7  0A                         LOADL_quick   ; inline operand = 10
  $85E8  B0                         DEREF
  $85E9  2B                         STORE_quick   ; inline operand = 11
  $85EA  D7 9E 85                   JUMPT_abs              $859E
  $85ED  40                         LOADL_qimm   ; inline operand = 0
  $85EE  CF                         RETURN

; ============================================================
; sub $85EF   (frame_off=-2, body @ $85F4)
; ============================================================
  $85F4  60                         PUSH_qimm   ; inline operand = 0
  $85F5  3D                         PUSH_quick   ; inline operand = 13
  $85F6  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $85FA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $85FD  0D                         LOADL_quick   ; inline operand = 13
  $85FE  72                         ADD_qimm   ; inline operand = 2
  $85FF  D3                         BYTE_DEREF
  $8600  52                         LOADR_qimm   ; inline operand = 2
  $8601  DA                         AND
  $8602  D8 41 86                   JUMPF_abs              $8641
  $8605  3D                         PUSH_quick   ; inline operand = 13
  $8606  0C                         LOADL_quick   ; inline operand = 12
  $8607  B0                         DEREF
  $8608  B3                         PUSHL
  $8609  8E 98 B9                   PUSH_imm2              $B998
  $860C  8E E0 00                   PUSH_imm2              $00E0
  $860F  62                         PUSH_qimm   ; inline operand = 2
  $8610  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8614  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8617  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $861A  B3                         PUSHL
  $861B  3D                         PUSH_quick   ; inline operand = 13
  $861C  0D                         LOADL_quick   ; inline operand = 13
  $861D  7A                         ADD_qimm   ; inline operand = 10
  $861E  D3                         BYTE_DEREF
  $861F  8B 22                      BYTE_LOADR_imm1        +34
  $8621  B5                         MULT
  $8622  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8625  BB                         ADD
  $8626  B0                         DEREF
  $8627  B3                         PUSHL
  $8628  8E 98 B9                   PUSH_imm2              $B998
  $862B  8E E0 00                   PUSH_imm2              $00E0
  $862E  62                         PUSH_qimm   ; inline operand = 2
  $862F  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8633  B4                         POPR
  $8634  BB                         ADD
  $8635  B3                         PUSHL
  $8636  DE FF FF                   LEAL_far               $FFFF
  $8639  B3                         PUSHL
  $863A  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $863E  D6 80 86                   JUMP_abs               $8680
 >$8641  60                         PUSH_qimm   ; inline operand = 0
  $8642  3D                         PUSH_quick   ; inline operand = 13
  $8643  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8647  B3                         PUSHL
  $8648  60                         PUSH_qimm   ; inline operand = 0
  $8649  3D                         PUSH_quick   ; inline operand = 13
  $864A  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $864E  B0                         DEREF
  $864F  B3                         PUSHL
  $8650  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $8654  B4                         POPR
  $8655  DA                         AND
  $8656  D8 5D 86                   JUMPF_abs              $865D
  $8659  40                         LOADL_qimm   ; inline operand = 0
  $865A  D6 7D 86                   JUMP_abs               $867D
 >$865D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8660  B3                         PUSHL
  $8661  3D                         PUSH_quick   ; inline operand = 13
  $8662  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $8666  B0                         DEREF
  $8667  B3                         PUSHL
  $8668  3D                         PUSH_quick   ; inline operand = 13
  $8669  8E 98 B9                   PUSH_imm2              $B998
  $866C  8E E0 00                   PUSH_imm2              $00E0
  $866F  62                         PUSH_qimm   ; inline operand = 2
  $8670  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8674  B4                         POPR
  $8675  BB                         ADD
  $8676  52                         LOADR_qimm   ; inline operand = 2
  $8677  BE                         URSHIFT
  $8678  B3                         PUSHL
  $8679  89 64                      BYTE_LOADL_imm1        +100
  $867B  B4                         POPR
  $867C  BC                         SUB
 >$867D  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$8680  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8683  CF                         RETURN

; ============================================================
; sub $8684   (frame_off=-6, body @ $8689)
; ============================================================
  $8689  0D                         LOADL_quick   ; inline operand = 13
  $868A  72                         ADD_qimm   ; inline operand = 2
  $868B  B0                         DEREF
  $868C  29                         STORE_quick   ; inline operand = 9
  $868D  09                         LOADL_quick   ; inline operand = 9
  $868E  B0                         DEREF
  $868F  D6 F3 86                   JUMP_abs               $86F3
 >$8692  0B                         LOADL_quick   ; inline operand = 11
  $8693  B0                         DEREF
  $8694  2A                         STORE_quick   ; inline operand = 10
  $8695  3B                         PUSH_quick   ; inline operand = 11
  $8696  3C                         PUSH_quick   ; inline operand = 12
  $8697  E9 EF 85 04                CALL_abs_imm1          $85EF (calc_officer_affinity) {bytecode}, $04
  $869B  B3                         PUSHL
  $869C  8D 64                      BYTE_PUSH_imm1         +100
  $869E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $86A2  B4                         POPR
  $86A3  C6                         UCMPLT
  $86A4  D8 AB 86                   JUMPF_abs              $86AB
  $86A7  41                         LOADL_qimm   ; inline operand = 1
  $86A8  D6 AC 86                   JUMP_abs               $86AC
 >$86AB  40                         LOADL_qimm   ; inline operand = 0
 >$86AC  D7 D5 86                   JUMPT_abs              $86D5
  $86AF  3B                         PUSH_quick   ; inline operand = 11
  $86B0  3D                         PUSH_quick   ; inline operand = 13
  $86B1  8E C1 AA                   PUSH_imm2              $AAC1
  $86B4  8E E0 00                   PUSH_imm2              $00E0
  $86B7  62                         PUSH_qimm   ; inline operand = 2
  $86B8  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $86BC  3B                         PUSH_quick   ; inline operand = 11
  $86BD  3D                         PUSH_quick   ; inline operand = 13
  $86BE  E9 87 85 04                CALL_abs_imm1          $8587 (find_replacement_officer) {bytecode}, $04
  $86C2  D7 F2 86                   JUMPT_abs              $86F2
  $86C5  3B                         PUSH_quick   ; inline operand = 11
  $86C6  3D                         PUSH_quick   ; inline operand = 13
  $86C7  8E 84 A7                   PUSH_imm2              $A784
  $86CA  8E E0 00                   PUSH_imm2              $00E0
  $86CD  62                         PUSH_qimm   ; inline operand = 2
  $86CE  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $86D2  D6 F2 86                   JUMP_abs               $86F2
 >$86D5  3C                         PUSH_quick   ; inline operand = 12
  $86D6  3B                         PUSH_quick   ; inline operand = 11
  $86D7  8E F5 A7                   PUSH_imm2              $A7F5
  $86DA  8E E0 00                   PUSH_imm2              $00E0
  $86DD  62                         PUSH_qimm   ; inline operand = 2
  $86DE  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $86E2  8D 64                      BYTE_PUSH_imm1         +100
  $86E4  8D 14                      BYTE_PUSH_imm1         +20
  $86E6  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $86EA  B3                         PUSHL
  $86EB  0B                         LOADL_quick   ; inline operand = 11
  $86EC  78                         ADD_qimm   ; inline operand = 8
  $86ED  B3                         PUSHL
  $86EE  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
 >$86F2  0A                         LOADL_quick   ; inline operand = 10
 >$86F3  2B                         STORE_quick   ; inline operand = 11
  $86F4  0B                         LOADL_quick   ; inline operand = 11
  $86F5  D7 92 86                   JUMPT_abs              $8692
  $86F8  CF                         RETURN

; ============================================================
; sub $86F9   (frame_off=-6, body @ $86FE)
; ============================================================
  $86FE  8D 32                      BYTE_PUSH_imm1         +50
  $8700  8D 10                      BYTE_PUSH_imm1         +16
  $8702  0C                         LOADL_quick   ; inline operand = 12
  $8703  7E                         ADD_qimm   ; inline operand = 14
  $8704  B3                         PUSHL
  $8705  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8709  0C                         LOADL_quick   ; inline operand = 12
  $870A  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $870D  BC                         SUB
  $870E  8B 22                      BYTE_LOADR_imm1        +34
  $8710  B8                         UDIV
  $8711  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8714  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8717  B3                         PUSHL
  $8718  41                         LOADL_qimm   ; inline operand = 1
  $8719  B4                         POPR
  $871A  BD                         LSHIFT
  $871B  CC                         COMPL
  $871C  29                         STORE_quick   ; inline operand = 9
  $871D  8A D4 71                   LOADL_imm2             $71D4 (ruler_array)
  $8720  2B                         STORE_quick   ; inline operand = 11
  $8721  40                         LOADL_qimm   ; inline operand = 0
  $8722  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8725  D6 5E 87                   JUMP_abs               $875E
 >$8728  39                         PUSH_quick   ; inline operand = 9
  $8729  0B                         LOADL_quick   ; inline operand = 11
  $872A  7A                         ADD_qimm   ; inline operand = 10
  $872B  B4                         POPR
  $872C  B3                         PUSHL
  $872D  B0                         DEREF
  $872E  DA                         AND
  $872F  B1                         POPSTORE
  $8730  0B                         LOADL_quick   ; inline operand = 11
  $8731  B0                         DEREF
  $8732  D8 50 87                   JUMPF_abs              $8750
  $8735  0B                         LOADL_quick   ; inline operand = 11
  $8736  1C                         LOADR_quick   ; inline operand = 12
  $8737  C1                         CMPNE
  $8738  D8 50 87                   JUMPF_abs              $8750
  $873B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $873E  1B                         LOADR_quick   ; inline operand = 11
  $873F  BB                         ADD
  $8740  7E                         ADD_qimm   ; inline operand = 14
  $8741  B3                         PUSHL
  $8742  0B                         LOADL_quick   ; inline operand = 11
  $8743  1D                         LOADR_quick   ; inline operand = 13
  $8744  C0                         CMPEQ
  $8745  D8 4D 87                   JUMPF_abs              $874D
  $8748  89 64                      BYTE_LOADL_imm1        +100
  $874A  D6 4F 87                   JUMP_abs               $874F
 >$874D  89 32                      BYTE_LOADL_imm1        +50
 >$874F  D4                         BYTE_POPSTORE
 >$8750  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8753  D0                         INC
  $8754  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8757  D1                         DEC
  $8758  0B                         LOADL_quick   ; inline operand = 11
  $8759  8F 22                      BYTE_ADD_imm1          +34
  $875B  2B                         STORE_quick   ; inline operand = 11
  $875C  8F DE                      BYTE_ADD_imm1          -34
 >$875E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8761  8B 10                      BYTE_LOADR_imm1        +16
  $8763  C6                         UCMPLT
  $8764  D7 28 87                   JUMPT_abs              $8728
  $8767  CF                         RETURN

; ============================================================
; sub $8768   (frame_off=+0, body @ $876D)
; ============================================================
  $876D  0D                         LOADL_quick   ; inline operand = 13
  $876E  7E                         ADD_qimm   ; inline operand = 14
  $876F  B3                         PUSHL
  $8770  0C                         LOADL_quick   ; inline operand = 12
  $8771  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8774  BC                         SUB
  $8775  8B 22                      BYTE_LOADR_imm1        +34
  $8777  B8                         UDIV
  $8778  D4                         BYTE_POPSTORE
  $8779  0D                         LOADL_quick   ; inline operand = 13
  $877A  8F 12                      BYTE_ADD_imm1          +18
  $877C  B3                         PUSHL
  $877D  8A FF 00                   LOADL_imm2             $00FF
  $8780  D4                         BYTE_POPSTORE
  $8781  0D                         LOADL_quick   ; inline operand = 13
  $8782  8F 13                      BYTE_ADD_imm1          +19
  $8784  B3                         PUSHL
  $8785  8A FF 00                   LOADL_imm2             $00FF
  $8788  D4                         BYTE_POPSTORE
  $8789  8E FB 00                   PUSH_imm2              $00FB
  $878C  0D                         LOADL_quick   ; inline operand = 13
  $878D  8F 10                      BYTE_ADD_imm1          +16
  $878F  B4                         POPR
  $8790  B3                         PUSHL
  $8791  D3                         BYTE_DEREF
  $8792  DA                         AND
  $8793  D4                         BYTE_POPSTORE
  $8794  CF                         RETURN

; ============================================================
; sub $8795   (frame_off=+0, body @ $879A)
; ============================================================
  $879A  3C                         PUSH_quick   ; inline operand = 12
  $879B  0D                         LOADL_quick   ; inline operand = 13
  $879C  B1                         POPSTORE
  $879D  0C                         LOADL_quick   ; inline operand = 12
  $879E  74                         ADD_qimm   ; inline operand = 4
  $879F  B3                         PUSHL
  $87A0  40                         LOADL_qimm   ; inline operand = 0
  $87A1  B1                         POPSTORE
  $87A2  0C                         LOADL_quick   ; inline operand = 12
  $87A3  76                         ADD_qimm   ; inline operand = 6
  $87A4  B3                         PUSHL
  $87A5  89 32                      BYTE_LOADL_imm1        +50
  $87A7  D4                         BYTE_POPSTORE
  $87A8  0C                         LOADL_quick   ; inline operand = 12
  $87A9  77                         ADD_qimm   ; inline operand = 7
  $87AA  B3                         PUSHL
  $87AB  40                         LOADL_qimm   ; inline operand = 0
  $87AC  D4                         BYTE_POPSTORE
  $87AD  0C                         LOADL_quick   ; inline operand = 12
  $87AE  78                         ADD_qimm   ; inline operand = 8
  $87AF  B3                         PUSHL
  $87B0  8A FF 00                   LOADL_imm2             $00FF
  $87B3  D4                         BYTE_POPSTORE
  $87B4  0C                         LOADL_quick   ; inline operand = 12
  $87B5  79                         ADD_qimm   ; inline operand = 9
  $87B6  B3                         PUSHL
  $87B7  8A FF 00                   LOADL_imm2             $00FF
  $87BA  D4                         BYTE_POPSTORE
  $87BB  0C                         LOADL_quick   ; inline operand = 12
  $87BC  7A                         ADD_qimm   ; inline operand = 10
  $87BD  B3                         PUSHL
  $87BE  40                         LOADL_qimm   ; inline operand = 0
  $87BF  B1                         POPSTORE
  $87C0  0C                         LOADL_quick   ; inline operand = 12
  $87C1  8F 1E                      BYTE_ADD_imm1          +30
  $87C3  B3                         PUSHL
  $87C4  8A FF 00                   LOADL_imm2             $00FF
  $87C7  D4                         BYTE_POPSTORE
  $87C8  0C                         LOADL_quick   ; inline operand = 12
  $87C9  8F 1F                      BYTE_ADD_imm1          +31
  $87CB  B3                         PUSHL
  $87CC  8A FF 00                   LOADL_imm2             $00FF
  $87CF  D4                         BYTE_POPSTORE
  $87D0  0C                         LOADL_quick   ; inline operand = 12
  $87D1  8F 20                      BYTE_ADD_imm1          +32
  $87D3  B3                         PUSHL
  $87D4  8A FF 00                   LOADL_imm2             $00FF
  $87D7  D4                         BYTE_POPSTORE
  $87D8  0C                         LOADL_quick   ; inline operand = 12
  $87D9  8F 21                      BYTE_ADD_imm1          +33
  $87DB  B3                         PUSHL
  $87DC  8A FF 00                   LOADL_imm2             $00FF
  $87DF  D4                         BYTE_POPSTORE
  $87E0  CF                         RETURN

; ============================================================
; sub $87E1   (frame_off=-3, body @ $87E6)
; ============================================================
  $87E6  40                         LOADL_qimm   ; inline operand = 0
  $87E7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $87EA  8A D4 71                   LOADL_imm2             $71D4 (ruler_array)
  $87ED  2B                         STORE_quick   ; inline operand = 11
  $87EE  D6 06 88                   JUMP_abs               $8806
 >$87F1  0B                         LOADL_quick   ; inline operand = 11
  $87F2  B0                         DEREF
  $87F3  D7 F8 87                   JUMPT_abs              $87F8
  $87F6  0B                         LOADL_quick   ; inline operand = 11
  $87F7  CF                         RETURN
 >$87F8  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $87FB  D0                         INC
  $87FC  A2 FD FF                   BYTE_STORE_far         $FFFD
  $87FF  D1                         DEC
  $8800  0B                         LOADL_quick   ; inline operand = 11
  $8801  8F 22                      BYTE_ADD_imm1          +34
  $8803  2B                         STORE_quick   ; inline operand = 11
  $8804  8F DE                      BYTE_ADD_imm1          -34
 >$8806  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8809  8B 10                      BYTE_LOADR_imm1        +16
  $880B  C6                         UCMPLT
  $880C  D7 F1 87                   JUMPT_abs              $87F1
  $880F  CF                         RETURN

; ============================================================
; sub $8810   (frame_off=-5, body @ $8815)
; ============================================================
  $8815  0D                         LOADL_quick   ; inline operand = 13
  $8816  72                         ADD_qimm   ; inline operand = 2
  $8817  D3                         BYTE_DEREF
  $8818  58                         LOADR_qimm   ; inline operand = 8
  $8819  DA                         AND
  $881A  D8 21 88                   JUMPF_abs              $8821
  $881D  41                         LOADL_qimm   ; inline operand = 1
  $881E  D6 22 88                   JUMP_abs               $8822
 >$8821  40                         LOADL_qimm   ; inline operand = 0
 >$8822  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8825  3C                         PUSH_quick   ; inline operand = 12
  $8826  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $882A  2A                         STORE_quick   ; inline operand = 10
  $882B  AC E1 87                   CALL_abs               $87E1 (find_free_ruler_slot) {bytecode}
  $882E  2B                         STORE_quick   ; inline operand = 11
  $882F  3C                         PUSH_quick   ; inline operand = 12
  $8830  3A                         PUSH_quick   ; inline operand = 10
  $8831  8E CE A9                   PUSH_imm2              $A9CE
  $8834  8E E0 00                   PUSH_imm2              $00E0
  $8837  62                         PUSH_qimm   ; inline operand = 2
  $8838  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $883C  0D                         LOADL_quick   ; inline operand = 13
  $883D  77                         ADD_qimm   ; inline operand = 7
  $883E  B3                         PUSHL
  $883F  0B                         LOADL_quick   ; inline operand = 11
  $8840  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8843  BC                         SUB
  $8844  8B 22                      BYTE_LOADR_imm1        +34
  $8846  B8                         UDIV
  $8847  D4                         BYTE_POPSTORE
  $8848  3D                         PUSH_quick   ; inline operand = 13
  $8849  8E E2 A6                   PUSH_imm2              $A6E2
  $884C  8E E0 00                   PUSH_imm2              $00E0
  $884F  62                         PUSH_qimm   ; inline operand = 2
  $8850  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8854  0B                         LOADL_quick   ; inline operand = 11
  $8855  72                         ADD_qimm   ; inline operand = 2
  $8856  B3                         PUSHL
  $8857  40                         LOADL_qimm   ; inline operand = 0
  $8858  B1                         POPSTORE
  $8859  3C                         PUSH_quick   ; inline operand = 12
  $885A  3B                         PUSH_quick   ; inline operand = 11
  $885B  8E 5B A9                   PUSH_imm2              $A95B
  $885E  8E E0 00                   PUSH_imm2              $00E0
  $8861  62                         PUSH_qimm   ; inline operand = 2
  $8862  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $8866  3D                         PUSH_quick   ; inline operand = 13
  $8867  3B                         PUSH_quick   ; inline operand = 11
  $8868  E9 95 87 04                CALL_abs_imm1          $8795 (init_province_record) {bytecode}, $04
  $886C  3C                         PUSH_quick   ; inline operand = 12
  $886D  3B                         PUSH_quick   ; inline operand = 11
  $886E  E9 68 87 04                CALL_abs_imm1          $8768 (init_province_owner) {bytecode}, $04
  $8872  3C                         PUSH_quick   ; inline operand = 12
  $8873  3B                         PUSH_quick   ; inline operand = 11
  $8874  E9 84 86 04                CALL_abs_imm1          $8684 (process_officer_loyalty) {bytecode}, $04
  $8878  3A                         PUSH_quick   ; inline operand = 10
  $8879  3B                         PUSH_quick   ; inline operand = 11
  $887A  E9 F9 86 04                CALL_abs_imm1          $86F9 (init_ruler_relations) {bytecode}, $04
  $887E  0B                         LOADL_quick   ; inline operand = 11
  $887F  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $8882  BC                         SUB
  $8883  8B 22                      BYTE_LOADR_imm1        +34
  $8885  B8                         UDIV
  $8886  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $8889  BB                         ADD
  $888A  B3                         PUSHL
  $888B  40                         LOADL_qimm   ; inline operand = 0
  $888C  D4                         BYTE_POPSTORE
  $888D  A0 0F 00                   BYTE_LOADL_far         $000F
  $8890  D7 AF 88                   JUMPT_abs              $88AF
  $8893  65                         PUSH_qimm   ; inline operand = 5
  $8894  8E 3C BA                   PUSH_imm2              $BA3C
  $8897  8E E0 00                   PUSH_imm2              $00E0
  $889A  62                         PUSH_qimm   ; inline operand = 2
  $889B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $889F  61                         PUSH_qimm   ; inline operand = 1
  $88A0  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $88A4  8E FD AB                   PUSH_imm2              $ABFD
  $88A7  8E E0 00                   PUSH_imm2              $00E0
  $88AA  62                         PUSH_qimm   ; inline operand = 2
  $88AB  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$88AF  3C                         PUSH_quick   ; inline operand = 12
  $88B0  8E 2C A4                   PUSH_imm2              $A42C
  $88B3  8E E0 00                   PUSH_imm2              $00E0
  $88B6  62                         PUSH_qimm   ; inline operand = 2
  $88B7  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $88BB  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $88BE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $88C1  D8 F8 88                   JUMPF_abs              $88F8
  $88C4  60                         PUSH_qimm   ; inline operand = 0
  $88C5  0B                         LOADL_quick   ; inline operand = 11
  $88C6  B0                         DEREF
  $88C7  B3                         PUSHL
  $88C8  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $88CC  B3                         PUSHL
  $88CD  8E 23 A8                   PUSH_imm2              $A823 (msg_c1_someone_tricked_of)
  $88D0  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $88D4  0C                         LOADL_quick   ; inline operand = 12
  $88D5  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $88D8  BC                         SUB
  $88D9  8B 19                      BYTE_LOADR_imm1        +25
  $88DB  B8                         UDIV
  $88DC  D0                         INC
  $88DD  B3                         PUSHL
  $88DE  8E 3D A8                   PUSH_imm2              $A83D
  $88E1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $88E5  60                         PUSH_qimm   ; inline operand = 0
  $88E6  0A                         LOADL_quick   ; inline operand = 10
  $88E7  B0                         DEREF
  $88E8  B3                         PUSHL
  $88E9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $88ED  B3                         PUSHL
  $88EE  8E 56 A8                   PUSH_imm2              $A856 (msg_against)
  $88F1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $88F5  D6 12 89                   JUMP_abs               $8912
 >$88F8  0C                         LOADL_quick   ; inline operand = 12
  $88F9  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $88FC  BC                         SUB
  $88FD  8B 19                      BYTE_LOADR_imm1        +25
  $88FF  B8                         UDIV
  $8900  D0                         INC
  $8901  B3                         PUSHL
  $8902  60                         PUSH_qimm   ; inline operand = 0
  $8903  0B                         LOADL_quick   ; inline operand = 11
  $8904  B0                         DEREF
  $8905  B3                         PUSHL
  $8906  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $890A  B3                         PUSHL
  $890B  8E 62 A8                   PUSH_imm2              $A862 (msg_c1_of_province_has_started)
  $890E  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
 >$8912  8D 19                      BYTE_PUSH_imm1         +25
  $8914  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $8918  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $891B  60                         PUSH_qimm   ; inline operand = 0
  $891C  0C                         LOADL_quick   ; inline operand = 12
  $891D  72                         ADD_qimm   ; inline operand = 2
  $891E  B0                         DEREF
  $891F  B3                         PUSHL
  $8920  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $8924  B3                         PUSHL
  $8925  8E 93 A8                   PUSH_imm2              $A893 (msg_c1_has_overthrown_the_ruler)
  $8928  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $892C  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $892F  6A                         PUSH_qimm   ; inline operand = 10
  $8930  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $8934  CF                         RETURN

; ============================================================
; sub $8935   (frame_off=-8, body @ $893A)
; ============================================================
  $893A  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $893D  5A                         LOADR_qimm   ; inline operand = 10
  $893E  B5                         MULT
  $893F  B3                         PUSHL
  $8940  89 3C                      BYTE_LOADL_imm1        +60
  $8942  B4                         POPR
  $8943  BC                         SUB
  $8944  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8947  40                         LOADL_qimm   ; inline operand = 0
  $8948  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $894B  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $894E  2B                         STORE_quick   ; inline operand = 11
  $894F  40                         LOADL_qimm   ; inline operand = 0
  $8950  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8953  D6 66 8A                   JUMP_abs               $8A66
 >$8956  8D 77                      BYTE_PUSH_imm1         +119
  $8958  0B                         LOADL_quick   ; inline operand = 11
  $8959  8F 10                      BYTE_ADD_imm1          +16
  $895B  B4                         POPR
  $895C  B3                         PUSHL
  $895D  D3                         BYTE_DEREF
  $895E  DA                         AND
  $895F  D4                         BYTE_POPSTORE
  $8960  8E FB 00                   PUSH_imm2              $00FB
  $8963  0B                         LOADL_quick   ; inline operand = 11
  $8964  8F 11                      BYTE_ADD_imm1          +17
  $8966  B4                         POPR
  $8967  B3                         PUSHL
  $8968  D3                         BYTE_DEREF
  $8969  DA                         AND
  $896A  D4                         BYTE_POPSTORE
  $896B  3B                         PUSH_quick   ; inline operand = 11
  $896C  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8970  D8 AC 89                   JUMPF_abs              $89AC
  $8973  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8976  B3                         PUSHL
  $8977  3B                         PUSH_quick   ; inline operand = 11
  $8978  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $897C  76                         ADD_qimm   ; inline operand = 6
  $897D  D3                         BYTE_DEREF
  $897E  52                         LOADR_qimm   ; inline operand = 2
  $897F  BE                         URSHIFT
  $8980  B4                         POPR
  $8981  BB                         ADD
  $8982  B3                         PUSHL
  $8983  8D 64                      BYTE_PUSH_imm1         +100
  $8985  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8989  B4                         POPR
  $898A  C6                         UCMPLT
  $898B  D8 92 89                   JUMPF_abs              $8992
  $898E  41                         LOADL_qimm   ; inline operand = 1
  $898F  D6 93 89                   JUMP_abs               $8993
 >$8992  40                         LOADL_qimm   ; inline operand = 0
 >$8993  D8 A1 89                   JUMPF_abs              $89A1
  $8996  62                         PUSH_qimm   ; inline operand = 2
  $8997  0B                         LOADL_quick   ; inline operand = 11
  $8998  8F 11                      BYTE_ADD_imm1          +17
  $899A  B4                         POPR
  $899B  B3                         PUSHL
  $899C  D3                         BYTE_DEREF
  $899D  DB                         OR
  $899E  D6 AB 89                   JUMP_abs               $89AB
 >$89A1  8E FD 00                   PUSH_imm2              $00FD
  $89A4  0B                         LOADL_quick   ; inline operand = 11
  $89A5  8F 11                      BYTE_ADD_imm1          +17
  $89A7  B4                         POPR
  $89A8  B3                         PUSHL
  $89A9  D3                         BYTE_DEREF
  $89AA  DA                         AND
 >$89AB  D4                         BYTE_POPSTORE
 >$89AC  0B                         LOADL_quick   ; inline operand = 11
  $89AD  74                         ADD_qimm   ; inline operand = 4
  $89AE  D6 B8 89                   JUMP_abs               $89B8
 >$89B1  60                         PUSH_qimm   ; inline operand = 0
  $89B2  3A                         PUSH_quick   ; inline operand = 10
  $89B3  E9 D6 9D 04                CALL_abs_imm1          $9DD6 {native}, $04
  $89B7  0A                         LOADL_quick   ; inline operand = 10
 >$89B8  B0                         DEREF
  $89B9  2A                         STORE_quick   ; inline operand = 10
  $89BA  0A                         LOADL_quick   ; inline operand = 10
  $89BB  D7 B1 89                   JUMPT_abs              $89B1
  $89BE  A5 09 60                   BYTE_LOADL_abs         $6009 (active_officer_count)
  $89C1  8B 10                      BYTE_LOADR_imm1        +16
  $89C3  C9                         UCMPGE
  $89C4  D7 58 8A                   JUMPT_abs              $8A58
  $89C7  3B                         PUSH_quick   ; inline operand = 11
  $89C8  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $89CC  D7 D3 89                   JUMPT_abs              $89D3
  $89CF  41                         LOADL_qimm   ; inline operand = 1
  $89D0  D6 D4 89                   JUMP_abs               $89D4
 >$89D3  40                         LOADL_qimm   ; inline operand = 0
 >$89D4  D7 58 8A                   JUMPT_abs              $8A58
  $89D7  0B                         LOADL_quick   ; inline operand = 11
  $89D8  7F                         ADD_qimm   ; inline operand = 15
  $89D9  D3                         BYTE_DEREF
  $89DA  8C FF 00                   LOADR_imm2             $00FF
  $89DD  C1                         CMPNE
  $89DE  D8 E5 89                   JUMPF_abs              $89E5
  $89E1  41                         LOADL_qimm   ; inline operand = 1
  $89E2  D6 E6 89                   JUMP_abs               $89E6
 >$89E5  40                         LOADL_qimm   ; inline operand = 0
 >$89E6  D7 58 8A                   JUMPT_abs              $8A58
  $89E9  0B                         LOADL_quick   ; inline operand = 11
  $89EA  72                         ADD_qimm   ; inline operand = 2
  $89EB  B0                         DEREF
  $89EC  2A                         STORE_quick   ; inline operand = 10
  $89ED  3A                         PUSH_quick   ; inline operand = 10
  $89EE  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $89F2  D7 58 8A                   JUMPT_abs              $8A58
  $89F5  0A                         LOADL_quick   ; inline operand = 10
  $89F6  72                         ADD_qimm   ; inline operand = 2
  $89F7  D3                         BYTE_DEREF
  $89F8  52                         LOADR_qimm   ; inline operand = 2
  $89F9  DA                         AND
  $89FA  D7 58 8A                   JUMPT_abs              $8A58
  $89FD  62                         PUSH_qimm   ; inline operand = 2
  $89FE  3A                         PUSH_quick   ; inline operand = 10
  $89FF  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $8A03  B3                         PUSHL
  $8A04  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $8A07  5A                         LOADR_qimm   ; inline operand = 10
  $8A08  B5                         MULT
  $8A09  B4                         POPR
  $8A0A  BB                         ADD
  $8A0B  75                         ADD_qimm   ; inline operand = 5
  $8A0C  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8A0F  60                         PUSH_qimm   ; inline operand = 0
  $8A10  3A                         PUSH_quick   ; inline operand = 10
  $8A11  E9 19 C0 04                CALL_abs_imm1          $C019 (get_entity_namefield_byte) {bytecode}, $04
  $8A15  B3                         PUSHL
  $8A16  0A                         LOADL_quick   ; inline operand = 10
  $8A17  78                         ADD_qimm   ; inline operand = 8
  $8A18  D3                         BYTE_DEREF
  $8A19  B4                         POPR
  $8A1A  BB                         ADD
  $8A1B  B3                         PUSHL
  $8A1C  DE F9 FF                   LEAL_far               $FFF9
  $8A1F  B3                         PUSHL
  $8A20  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $8A24  0A                         LOADL_quick   ; inline operand = 10
  $8A25  72                         ADD_qimm   ; inline operand = 2
  $8A26  D3                         BYTE_DEREF
  $8A27  58                         LOADR_qimm   ; inline operand = 8
  $8A28  DA                         AND
  $8A29  D7 43 8A                   JUMPT_abs              $8A43
  $8A2C  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8A2F  B3                         PUSHL
  $8A30  8D 64                      BYTE_PUSH_imm1         +100
  $8A32  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8A36  B4                         POPR
  $8A37  C6                         UCMPLT
  $8A38  D8 3F 8A                   JUMPF_abs              $8A3F
  $8A3B  41                         LOADL_qimm   ; inline operand = 1
  $8A3C  D6 40 8A                   JUMP_abs               $8A40
 >$8A3F  40                         LOADL_qimm   ; inline operand = 0
 >$8A40  D8 58 8A                   JUMPF_abs              $8A58
 >$8A43  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $8A46  B3                         PUSHL
  $8A47  3A                         PUSH_quick   ; inline operand = 10
  $8A48  3B                         PUSH_quick   ; inline operand = 11
  $8A49  E9 10 88 06                CALL_abs_imm1          $8810 (officer_declares_independence) {bytecode}, $06
  $8A4D  41                         LOADL_qimm   ; inline operand = 1
  $8A4E  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $8A51  A5 09 60                   BYTE_LOADL_abs         $6009 (active_officer_count)
  $8A54  D0                         INC
  $8A55  A9 09 60                   BYTE_STORE_abs         $6009 (active_officer_count)
 >$8A58  0B                         LOADL_quick   ; inline operand = 11
  $8A59  8F 19                      BYTE_ADD_imm1          +25
  $8A5B  2B                         STORE_quick   ; inline operand = 11
  $8A5C  8F E7                      BYTE_ADD_imm1          -25
  $8A5E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8A61  D0                         INC
  $8A62  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8A65  D1                         DEC
 >$8A66  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8A69  8B 29                      BYTE_LOADR_imm1        +41
  $8A6B  C6                         UCMPLT
  $8A6C  D7 56 89                   JUMPT_abs              $8956
  $8A6F  CF                         RETURN

; ============================================================
; sub $8A70   (frame_off=-1, body @ $8A75)
; ============================================================
  $8A75  40                         LOADL_qimm   ; inline operand = 0
  $8A76  D6 88 8A                   JUMP_abs               $8A88
 >$8A79  61                         PUSH_qimm   ; inline operand = 1
  $8A7A  67                         PUSH_qimm   ; inline operand = 7
  $8A7B  E9 83 D2 04                CALL_abs_imm1          $D283 (play_sfx) {bytecode}, $04
  $8A7F  6A                         PUSH_qimm   ; inline operand = 10
  $8A80  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8A84  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A87  D0                         INC
 >$8A88  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8A8B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A8E  56                         LOADR_qimm   ; inline operand = 6
  $8A8F  C6                         UCMPLT
  $8A90  D7 79 8A                   JUMPT_abs              $8A79
  $8A93  CF                         RETURN

; ============================================================
; sub $8A94   (frame_off=-13, body @ $8A99)
; ============================================================
  $8A99  40                         LOADL_qimm   ; inline operand = 0
  $8A9A  2A                         STORE_quick   ; inline operand = 10
  $8A9B  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8A9E  2B                         STORE_quick   ; inline operand = 11
  $8A9F  D6 1E 8B                   JUMP_abs               $8B1E
 >$8AA2  60                         PUSH_qimm   ; inline operand = 0
  $8AA3  3B                         PUSH_quick   ; inline operand = 11
  $8AA4  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $8AA8  29                         STORE_quick   ; inline operand = 9
  $8AA9  61                         PUSH_qimm   ; inline operand = 1
  $8AAA  3B                         PUSH_quick   ; inline operand = 11
  $8AAB  E9 34 C2 04                CALL_abs_imm1          $C234 (get_record_map_coord) {bytecode}, $04
  $8AAF  28                         STORE_quick   ; inline operand = 8
  $8AB0  0B                         LOADL_quick   ; inline operand = 11
  $8AB1  7E                         ADD_qimm   ; inline operand = 14
  $8AB2  D3                         BYTE_DEREF
  $8AB3  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $8AB6  8C FF 00                   LOADR_imm2             $00FF
  $8AB9  C1                         CMPNE
  $8ABA  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $8ABD  0B                         LOADL_quick   ; inline operand = 11
  $8ABE  8F 11                      BYTE_ADD_imm1          +17
  $8AC0  D3                         BYTE_DEREF
  $8AC1  8B 40                      BYTE_LOADR_imm1        +64
  $8AC3  DA                         AND
  $8AC4  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $8AC7  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $8ACA  D8 FA 8A                   JUMPF_abs              $8AFA
  $8ACD  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $8AD0  D8 F2 8A                   JUMPF_abs              $8AF2
  $8AD3  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $8AD6  8C 0A 60                   LOADR_imm2             $600A
  $8AD9  BB                         ADD
  $8ADA  D3                         BYTE_DEREF
  $8ADB  5F                         LOADR_qimm   ; inline operand = 15
  $8ADC  DA                         AND
  $8ADD  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $8AE0  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $8AE3  8C 0A 60                   LOADR_imm2             $600A
  $8AE6  BB                         ADD
  $8AE7  D3                         BYTE_DEREF
  $8AE8  8C C0 00                   LOADR_imm2             $00C0
  $8AEB  DA                         AND
  $8AEC  8B 2D                      BYTE_LOADR_imm1        +45
  $8AEE  DB                         OR
  $8AEF  D6 00 8B                   JUMP_abs               $8B00
 >$8AF2  40                         LOADL_qimm   ; inline operand = 0
  $8AF3  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $8AF6  40                         LOADL_qimm   ; inline operand = 0
  $8AF7  D6 00 8B                   JUMP_abs               $8B00
 >$8AFA  89 38                      BYTE_LOADL_imm1        +56
  $8AFC  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $8AFF  48                         LOADL_qimm   ; inline operand = 8
 >$8B00  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $8B03  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $8B06  B3                         PUSHL
  $8B07  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $8B0A  B3                         PUSHL
  $8B0B  61                         PUSH_qimm   ; inline operand = 1
  $8B0C  61                         PUSH_qimm   ; inline operand = 1
  $8B0D  38                         PUSH_quick   ; inline operand = 8
  $8B0E  39                         PUSH_quick   ; inline operand = 9
  $8B0F  67                         PUSH_qimm   ; inline operand = 7
  $8B10  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8B14  0A                         LOADL_quick   ; inline operand = 10
  $8B15  D0                         INC
  $8B16  2A                         STORE_quick   ; inline operand = 10
  $8B17  D1                         DEC
  $8B18  0B                         LOADL_quick   ; inline operand = 11
  $8B19  8F 19                      BYTE_ADD_imm1          +25
  $8B1B  2B                         STORE_quick   ; inline operand = 11
  $8B1C  8F E7                      BYTE_ADD_imm1          -25
 >$8B1E  0A                         LOADL_quick   ; inline operand = 10
  $8B1F  8B 29                      BYTE_LOADR_imm1        +41
  $8B21  C6                         UCMPLT
  $8B22  D7 A2 8A                   JUMPT_abs              $8AA2
  $8B25  CF                         RETURN

; ============================================================
; sub $8B26   (frame_off=-5, body @ $8B2B)
; ============================================================
  $8B2B  AC 70 8A                   CALL_abs               $8A70 (play_alert_sfx) {bytecode}
  $8B2E  D6 3C 8B                   JUMP_abs               $8B3C
 >$8B31  8E FD AB                   PUSH_imm2              $ABFD
  $8B34  8E E0 00                   PUSH_imm2              $00E0
  $8B37  62                         PUSH_qimm   ; inline operand = 2
  $8B38  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$8B3C  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $8B3F  D7 31 8B                   JUMPT_abs              $8B31
  $8B42  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8B45  85 FD                      STORE_near             $FD
  $8B47  40                         LOADL_qimm   ; inline operand = 0
  $8B48  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B4B  D6 6A 8B                   JUMP_abs               $8B6A
 >$8B4E  8E BF 00                   PUSH_imm2              $00BF
  $8B51  81 FD                      LOADL_near             $FD
  $8B53  8F 11                      BYTE_ADD_imm1          +17
  $8B55  B4                         POPR
  $8B56  B3                         PUSHL
  $8B57  D3                         BYTE_DEREF
  $8B58  DA                         AND
  $8B59  D4                         BYTE_POPSTORE
  $8B5A  81 FD                      LOADL_near             $FD
  $8B5C  8F 19                      BYTE_ADD_imm1          +25
  $8B5E  85 FD                      STORE_near             $FD
  $8B60  8F E7                      BYTE_ADD_imm1          -25
  $8B62  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B65  D0                         INC
  $8B66  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B69  D1                         DEC
 >$8B6A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B6D  8B 29                      BYTE_LOADR_imm1        +41
  $8B6F  C6                         UCMPLT
  $8B70  D7 4E 8B                   JUMPT_abs              $8B4E
  $8B73  A0 0B 00                   BYTE_LOADL_far         $000B
  $8B76  D9 02 00 00 00 83 8B 01 00 89 8B 8F ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$8B83 1=>$8B89 default=>$8B8F
 >$8B83  8A 3B 78                   LOADL_imm2             $783B
  $8B86  D6 A4 8B                   JUMP_abs               $8BA4
 >$8B89  8A 32 78                   LOADL_imm2             $7832 (event_province)
  $8B8C  D6 A4 8B                   JUMP_abs               $8BA4
 >$8B8F  CF                         RETURN
 >$8B90  8D 40                      BYTE_PUSH_imm1         +64
  $8B92  81 FB                      LOADL_near             $FB
  $8B94  D3                         BYTE_DEREF
  $8B95  8B 19                      BYTE_LOADR_imm1        +25
  $8B97  B5                         MULT
  $8B98  8C 05 74                   LOADR_imm2             $7405
  $8B9B  BB                         ADD
  $8B9C  B4                         POPR
  $8B9D  B3                         PUSHL
  $8B9E  D3                         BYTE_DEREF
  $8B9F  DB                         OR
  $8BA0  D4                         BYTE_POPSTORE
  $8BA1  81 FB                      LOADL_near             $FB
  $8BA3  D0                         INC
 >$8BA4  85 FB                      STORE_near             $FB
  $8BA6  81 FB                      LOADL_near             $FB
  $8BA8  D3                         BYTE_DEREF
  $8BA9  8C FF 00                   LOADR_imm2             $00FF
  $8BAC  C1                         CMPNE
  $8BAD  D7 90 8B                   JUMPT_abs              $8B90
  $8BB0  AC 94 8A                   CALL_abs               $8A94 (redraw_province_owners) {bytecode}
  $8BB3  CF                         RETURN

; ============================================================
; sub $8BB4   (frame_off=-4, body @ $8BB9)
; ============================================================
  $8BB9  0C                         LOADL_quick   ; inline operand = 12
  $8BBA  8F 15                      BYTE_ADD_imm1          +21
  $8BBC  B3                         PUSHL
  $8BBD  8D 15                      BYTE_PUSH_imm1         +21
  $8BBF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8BC3  7A                         ADD_qimm   ; inline operand = 10
  $8BC4  B3                         PUSHL
  $8BC5  0C                         LOADL_quick   ; inline operand = 12
  $8BC6  8F 15                      BYTE_ADD_imm1          +21
  $8BC8  D3                         BYTE_DEREF
  $8BC9  B3                         PUSHL
  $8BCA  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8BCE  D4                         BYTE_POPSTORE
  $8BCF  0C                         LOADL_quick   ; inline operand = 12
  $8BD0  8F 14                      BYTE_ADD_imm1          +20
  $8BD2  B3                         PUSHL
  $8BD3  8D 15                      BYTE_PUSH_imm1         +21
  $8BD5  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8BD9  8F 32                      BYTE_ADD_imm1          +50
  $8BDB  B3                         PUSHL
  $8BDC  0C                         LOADL_quick   ; inline operand = 12
  $8BDD  8F 14                      BYTE_ADD_imm1          +20
  $8BDF  D3                         BYTE_DEREF
  $8BE0  B3                         PUSHL
  $8BE1  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8BE5  D4                         BYTE_POPSTORE
  $8BE6  0C                         LOADL_quick   ; inline operand = 12
  $8BE7  78                         ADD_qimm   ; inline operand = 8
  $8BE8  B3                         PUSHL
  $8BE9  8D 15                      BYTE_PUSH_imm1         +21
  $8BEB  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8BEF  8F 32                      BYTE_ADD_imm1          +50
  $8BF1  B3                         PUSHL
  $8BF2  0C                         LOADL_quick   ; inline operand = 12
  $8BF3  78                         ADD_qimm   ; inline operand = 8
  $8BF4  B0                         DEREF
  $8BF5  B3                         PUSHL
  $8BF6  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8BFA  B1                         POPSTORE
  $8BFB  0C                         LOADL_quick   ; inline operand = 12
  $8BFC  7A                         ADD_qimm   ; inline operand = 10
  $8BFD  B3                         PUSHL
  $8BFE  8D 15                      BYTE_PUSH_imm1         +21
  $8C00  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8C04  8F 32                      BYTE_ADD_imm1          +50
  $8C06  B3                         PUSHL
  $8C07  0C                         LOADL_quick   ; inline operand = 12
  $8C08  7A                         ADD_qimm   ; inline operand = 10
  $8C09  B0                         DEREF
  $8C0A  B3                         PUSHL
  $8C0B  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8C0F  B1                         POPSTORE
  $8C10  0C                         LOADL_quick   ; inline operand = 12
  $8C11  72                         ADD_qimm   ; inline operand = 2
  $8C12  D6 38 8C                   JUMP_abs               $8C38
 >$8C15  0B                         LOADL_quick   ; inline operand = 11
  $8C16  7C                         ADD_qimm   ; inline operand = 12
  $8C17  B3                         PUSHL
  $8C18  8D 15                      BYTE_PUSH_imm1         +21
  $8C1A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8C1E  8F 3C                      BYTE_ADD_imm1          +60
  $8C20  B3                         PUSHL
  $8C21  0B                         LOADL_quick   ; inline operand = 11
  $8C22  7C                         ADD_qimm   ; inline operand = 12
  $8C23  B0                         DEREF
  $8C24  B3                         PUSHL
  $8C25  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8C29  B1                         POPSTORE
  $8C2A  0B                         LOADL_quick   ; inline operand = 11
  $8C2B  7C                         ADD_qimm   ; inline operand = 12
  $8C2C  B0                         DEREF
  $8C2D  D7 37 8C                   JUMPT_abs              $8C37
  $8C30  0B                         LOADL_quick   ; inline operand = 11
  $8C31  8F 10                      BYTE_ADD_imm1          +16
  $8C33  B3                         PUSHL
  $8C34  89 64                      BYTE_LOADL_imm1        +100
  $8C36  D4                         BYTE_POPSTORE
 >$8C37  0B                         LOADL_quick   ; inline operand = 11
 >$8C38  B0                         DEREF
  $8C39  2B                         STORE_quick   ; inline operand = 11
  $8C3A  0B                         LOADL_quick   ; inline operand = 11
  $8C3B  D7 15 8C                   JUMPT_abs              $8C15
  $8C3E  0C                         LOADL_quick   ; inline operand = 12
  $8C3F  7C                         ADD_qimm   ; inline operand = 12
  $8C40  B0                         DEREF
  $8C41  2A                         STORE_quick   ; inline operand = 10
  $8C42  0C                         LOADL_quick   ; inline operand = 12
  $8C43  7C                         ADD_qimm   ; inline operand = 12
  $8C44  B3                         PUSHL
  $8C45  8D 15                      BYTE_PUSH_imm1         +21
  $8C47  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8C4B  8F 3C                      BYTE_ADD_imm1          +60
  $8C4D  B3                         PUSHL
  $8C4E  0C                         LOADL_quick   ; inline operand = 12
  $8C4F  7C                         ADD_qimm   ; inline operand = 12
  $8C50  B0                         DEREF
  $8C51  B3                         PUSHL
  $8C52  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8C56  D0                         INC
  $8C57  B1                         POPSTORE
  $8C58  8E 30 75                   PUSH_imm2              $7530
  $8C5B  0C                         LOADL_quick   ; inline operand = 12
  $8C5C  7C                         ADD_qimm   ; inline operand = 12
  $8C5D  B0                         DEREF
  $8C5E  B3                         PUSHL
  $8C5F  0A                         LOADL_quick   ; inline operand = 10
  $8C60  B4                         POPR
  $8C61  BC                         SUB
  $8C62  B3                         PUSHL
  $8C63  3C                         PUSH_quick   ; inline operand = 12
  $8C64  8E 09 A9                   PUSH_imm2              $A909
  $8C67  8E E0 00                   PUSH_imm2              $00E0
  $8C6A  62                         PUSH_qimm   ; inline operand = 2
  $8C6B  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8C6F  B3                         PUSHL
  $8C70  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8C74  D2                         LSHIFT1
  $8C75  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $8C78  BB                         ADD
  $8C79  B0                         DEREF
  $8C7A  7C                         ADD_qimm   ; inline operand = 12
  $8C7B  B3                         PUSHL
  $8C7C  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $8C80  8D 30                      BYTE_PUSH_imm1         +48
  $8C82  0C                         LOADL_quick   ; inline operand = 12
  $8C83  8F 11                      BYTE_ADD_imm1          +17
  $8C85  B4                         POPR
  $8C86  B3                         PUSHL
  $8C87  D3                         BYTE_DEREF
  $8C88  DB                         OR
  $8C89  D4                         BYTE_POPSTORE
  $8C8A  CF                         RETURN

; ============================================================
; sub $8C8B   (frame_off=-5, body @ $8C90)
; ============================================================
  $8C90  60                         PUSH_qimm   ; inline operand = 0
  $8C91  8D 29                      BYTE_PUSH_imm1         +41
  $8C93  8E 00 7D                   PUSH_imm2              $7D00
  $8C96  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $8C9A  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $8C9D  55                         LOADR_qimm   ; inline operand = 5
  $8C9E  B5                         MULT
  $8C9F  8F 2D                      BYTE_ADD_imm1          +45
  $8CA1  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8CA4  40                         LOADL_qimm   ; inline operand = 0
  $8CA5  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8CA8  40                         LOADL_qimm   ; inline operand = 0
  $8CA9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8CAC  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8CAF  2B                         STORE_quick   ; inline operand = 11
  $8CB0  D6 27 8D                   JUMP_abs               $8D27
 >$8CB3  3B                         PUSH_quick   ; inline operand = 11
  $8CB4  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8CB8  D7 BF 8C                   JUMPT_abs              $8CBF
  $8CBB  41                         LOADL_qimm   ; inline operand = 1
  $8CBC  D6 C0 8C                   JUMP_abs               $8CC0
 >$8CBF  40                         LOADL_qimm   ; inline operand = 0
 >$8CC0  D7 19 8D                   JUMPT_abs              $8D19
  $8CC3  0B                         LOADL_quick   ; inline operand = 11
  $8CC4  7F                         ADD_qimm   ; inline operand = 15
  $8CC5  D3                         BYTE_DEREF
  $8CC6  8C FF 00                   LOADR_imm2             $00FF
  $8CC9  C1                         CMPNE
  $8CCA  D8 D1 8C                   JUMPF_abs              $8CD1
  $8CCD  41                         LOADL_qimm   ; inline operand = 1
  $8CCE  D6 D2 8C                   JUMP_abs               $8CD2
 >$8CD1  40                         LOADL_qimm   ; inline operand = 0
 >$8CD2  D7 19 8D                   JUMPT_abs              $8D19
  $8CD5  0B                         LOADL_quick   ; inline operand = 11
  $8CD6  8F 11                      BYTE_ADD_imm1          +17
  $8CD8  D3                         BYTE_DEREF
  $8CD9  8B 30                      BYTE_LOADR_imm1        +48
  $8CDB  DA                         AND
  $8CDC  D7 19 8D                   JUMPT_abs              $8D19
  $8CDF  0B                         LOADL_quick   ; inline operand = 11
  $8CE0  8F 15                      BYTE_ADD_imm1          +21
  $8CE2  D3                         BYTE_DEREF
  $8CE3  53                         LOADR_qimm   ; inline operand = 3
  $8CE4  B8                         UDIV
  $8CE5  B3                         PUSHL
  $8CE6  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8CE9  B4                         POPR
  $8CEA  BC                         SUB
  $8CEB  B3                         PUSHL
  $8CEC  8D 19                      BYTE_PUSH_imm1         +25
  $8CEE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8CF2  B3                         PUSHL
  $8CF3  0B                         LOADL_quick   ; inline operand = 11
  $8CF4  72                         ADD_qimm   ; inline operand = 2
  $8CF5  B0                         DEREF
  $8CF6  76                         ADD_qimm   ; inline operand = 6
  $8CF7  D3                         BYTE_DEREF
  $8CF8  B3                         PUSHL
  $8CF9  3B                         PUSH_quick   ; inline operand = 11
  $8CFA  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $8CFE  76                         ADD_qimm   ; inline operand = 6
  $8CFF  D3                         BYTE_DEREF
  $8D00  B4                         POPR
  $8D01  BB                         ADD
  $8D02  53                         LOADR_qimm   ; inline operand = 3
  $8D03  B8                         UDIV
  $8D04  B4                         POPR
  $8D05  BB                         ADD
  $8D06  B4                         POPR
  $8D07  C6                         UCMPLT
  $8D08  D8 19 8D                   JUMPF_abs              $8D19
  $8D0B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D0E  8C 00 7D                   LOADR_imm2             $7D00
  $8D11  BB                         ADD
  $8D12  B3                         PUSHL
  $8D13  41                         LOADL_qimm   ; inline operand = 1
  $8D14  D4                         BYTE_POPSTORE
  $8D15  41                         LOADL_qimm   ; inline operand = 1
  $8D16  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$8D19  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D1C  D0                         INC
  $8D1D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8D20  D1                         DEC
  $8D21  0B                         LOADL_quick   ; inline operand = 11
  $8D22  8F 19                      BYTE_ADD_imm1          +25
  $8D24  2B                         STORE_quick   ; inline operand = 11
  $8D25  8F E7                      BYTE_ADD_imm1          -25
 >$8D27  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D2A  8B 29                      BYTE_LOADR_imm1        +41
  $8D2C  C6                         UCMPLT
  $8D2D  D7 B3 8C                   JUMPT_abs              $8CB3
  $8D30  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8D33  D8 B7 8D                   JUMPF_abs              $8DB7
  $8D36  64                         PUSH_qimm   ; inline operand = 4
  $8D37  8E 3C BA                   PUSH_imm2              $BA3C
  $8D3A  8E E0 00                   PUSH_imm2              $00E0
  $8D3D  62                         PUSH_qimm   ; inline operand = 2
  $8D3E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8D42  AC 70 8A                   CALL_abs               $8A70 (play_alert_sfx) {bytecode}
  $8D45  D6 53 8D                   JUMP_abs               $8D53
 >$8D48  8E FD AB                   PUSH_imm2              $ABFD
  $8D4B  8E E0 00                   PUSH_imm2              $00E0
  $8D4E  62                         PUSH_qimm   ; inline operand = 2
  $8D4F  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$8D53  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $8D56  D7 48 8D                   JUMPT_abs              $8D48
  $8D59  40                         LOADL_qimm   ; inline operand = 0
  $8D5A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8D5D  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8D60  2B                         STORE_quick   ; inline operand = 11
  $8D61  D6 9C 8D                   JUMP_abs               $8D9C
 >$8D64  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D67  8C 00 7D                   LOADR_imm2             $7D00
  $8D6A  BB                         ADD
  $8D6B  D3                         BYTE_DEREF
  $8D6C  51                         LOADR_qimm   ; inline operand = 1
  $8D6D  C0                         CMPEQ
  $8D6E  D8 83 8D                   JUMPF_abs              $8D83
  $8D71  8D 40                      BYTE_PUSH_imm1         +64
  $8D73  0B                         LOADL_quick   ; inline operand = 11
  $8D74  8F 11                      BYTE_ADD_imm1          +17
  $8D76  B4                         POPR
  $8D77  B3                         PUSHL
  $8D78  D3                         BYTE_DEREF
  $8D79  DB                         OR
  $8D7A  D4                         BYTE_POPSTORE
  $8D7B  3B                         PUSH_quick   ; inline operand = 11
  $8D7C  E9 B4 8B 02                CALL_abs_imm1          $8BB4 (boost_province_stats) {bytecode}, $02
  $8D80  D6 8E 8D                   JUMP_abs               $8D8E
 >$8D83  8E BF 00                   PUSH_imm2              $00BF
  $8D86  0B                         LOADL_quick   ; inline operand = 11
  $8D87  8F 11                      BYTE_ADD_imm1          +17
  $8D89  B4                         POPR
  $8D8A  B3                         PUSHL
  $8D8B  D3                         BYTE_DEREF
  $8D8C  DA                         AND
  $8D8D  D4                         BYTE_POPSTORE
 >$8D8E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D91  D0                         INC
  $8D92  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8D95  D1                         DEC
  $8D96  0B                         LOADL_quick   ; inline operand = 11
  $8D97  8F 19                      BYTE_ADD_imm1          +25
  $8D99  2B                         STORE_quick   ; inline operand = 11
  $8D9A  8F E7                      BYTE_ADD_imm1          -25
 >$8D9C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8D9F  8B 29                      BYTE_LOADR_imm1        +41
  $8DA1  C6                         UCMPLT
  $8DA2  D7 64 8D                   JUMPT_abs              $8D64
  $8DA5  AC 94 8A                   CALL_abs               $8A94 (redraw_province_owners) {bytecode}
  $8DA8  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $8DAB  8E C2 A8                   PUSH_imm2              $A8C2 (msg_c1the_people_are_rioting)
  $8DAE  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $8DB2  63                         PUSH_qimm   ; inline operand = 3
  $8DB3  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
 >$8DB7  CF                         RETURN

; ============================================================
; sub $8DB8   (frame_off=-2, body @ $8DBD)
; ============================================================
  $8DBD  0C                         LOADL_quick   ; inline operand = 12
  $8DBE  7F                         ADD_qimm   ; inline operand = 15
  $8DBF  D3                         BYTE_DEREF
  $8DC0  8C FF 00                   LOADR_imm2             $00FF
  $8DC3  C1                         CMPNE
  $8DC4  D8 CB 8D                   JUMPF_abs              $8DCB
  $8DC7  41                         LOADL_qimm   ; inline operand = 1
  $8DC8  D6 CC 8D                   JUMP_abs               $8DCC
 >$8DCB  40                         LOADL_qimm   ; inline operand = 0
 >$8DCC  D8 D0 8D                   JUMPF_abs              $8DD0
  $8DCF  CF                         RETURN
 >$8DD0  0C                         LOADL_quick   ; inline operand = 12
  $8DD1  72                         ADD_qimm   ; inline operand = 2
  $8DD2  D6 18 8E                   JUMP_abs               $8E18
 >$8DD5  0B                         LOADL_quick   ; inline operand = 11
  $8DD6  7C                         ADD_qimm   ; inline operand = 12
  $8DD7  B3                         PUSHL
  $8DD8  A0 0F 00                   BYTE_LOADL_far         $000F
  $8DDB  B3                         PUSHL
  $8DDC  66                         PUSH_qimm   ; inline operand = 6
  $8DDD  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8DE1  B4                         POPR
  $8DE2  BB                         ADD
  $8DE3  8F 46                      BYTE_ADD_imm1          +70
  $8DE5  B3                         PUSHL
  $8DE6  0B                         LOADL_quick   ; inline operand = 11
  $8DE7  7C                         ADD_qimm   ; inline operand = 12
  $8DE8  B0                         DEREF
  $8DE9  B3                         PUSHL
  $8DEA  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8DEE  B1                         POPSTORE
  $8DEF  0B                         LOADL_quick   ; inline operand = 11
  $8DF0  7C                         ADD_qimm   ; inline operand = 12
  $8DF1  B0                         DEREF
  $8DF2  D7 FC 8D                   JUMPT_abs              $8DFC
  $8DF5  0B                         LOADL_quick   ; inline operand = 11
  $8DF6  8F 10                      BYTE_ADD_imm1          +16
  $8DF8  B3                         PUSHL
  $8DF9  89 64                      BYTE_LOADL_imm1        +100
  $8DFB  D4                         BYTE_POPSTORE
 >$8DFC  A0 0D 00                   BYTE_LOADL_far         $000D
  $8DFF  D8 17 8E                   JUMPF_abs              $8E17
  $8E02  6F                         PUSH_qimm   ; inline operand = 15
  $8E03  0B                         LOADL_quick   ; inline operand = 11
  $8E04  73                         ADD_qimm   ; inline operand = 3
  $8E05  B4                         POPR
  $8E06  B3                         PUSHL
  $8E07  D3                         BYTE_DEREF
  $8E08  DA                         AND
  $8E09  D4                         BYTE_POPSTORE
  $8E0A  64                         PUSH_qimm   ; inline operand = 4
  $8E0B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8E0F  B3                         PUSHL
  $8E10  0B                         LOADL_quick   ; inline operand = 11
  $8E11  73                         ADD_qimm   ; inline operand = 3
  $8E12  B4                         POPR
  $8E13  B3                         PUSHL
  $8E14  D3                         BYTE_DEREF
  $8E15  DB                         OR
  $8E16  D4                         BYTE_POPSTORE
 >$8E17  0B                         LOADL_quick   ; inline operand = 11
 >$8E18  B0                         DEREF
  $8E19  2B                         STORE_quick   ; inline operand = 11
  $8E1A  0B                         LOADL_quick   ; inline operand = 11
  $8E1B  D7 D5 8D                   JUMPT_abs              $8DD5
  $8E1E  CF                         RETURN

; ============================================================
; sub $8E1F   (frame_off=-2, body @ $8E24)
; ============================================================
  $8E24  A0 0D 00                   BYTE_LOADL_far         $000D
  $8E27  8B 19                      BYTE_LOADR_imm1        +25
  $8E29  B5                         MULT
  $8E2A  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8E2D  BB                         ADD
  $8E2E  2B                         STORE_quick   ; inline operand = 11
  $8E2F  A0 0B 00                   BYTE_LOADL_far         $000B
  $8E32  D5 00 00 04 00 8F 8E 41 8E 90 8E C7 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$8E41 1=>$8E90 2=>$8EC7 3=>$8F4A default=>$8E8F
 >$8E41  0B                         LOADL_quick   ; inline operand = 11
  $8E42  8F 15                      BYTE_ADD_imm1          +21
  $8E44  B3                         PUSHL
  $8E45  8D 15                      BYTE_PUSH_imm1         +21
  $8E47  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8E4B  8F 46                      BYTE_ADD_imm1          +70
  $8E4D  B3                         PUSHL
  $8E4E  0B                         LOADL_quick   ; inline operand = 11
  $8E4F  8F 15                      BYTE_ADD_imm1          +21
  $8E51  D3                         BYTE_DEREF
  $8E52  B3                         PUSHL
  $8E53  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8E57  D4                         BYTE_POPSTORE
  $8E58  0B                         LOADL_quick   ; inline operand = 11
  $8E59  8F 14                      BYTE_ADD_imm1          +20
  $8E5B  B3                         PUSHL
  $8E5C  8D 15                      BYTE_PUSH_imm1         +21
  $8E5E  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8E62  8F 32                      BYTE_ADD_imm1          +50
  $8E64  B3                         PUSHL
  $8E65  0B                         LOADL_quick   ; inline operand = 11
  $8E66  8F 14                      BYTE_ADD_imm1          +20
  $8E68  D3                         BYTE_DEREF
  $8E69  B3                         PUSHL
  $8E6A  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8E6E  D4                         BYTE_POPSTORE
  $8E6F  0B                         LOADL_quick   ; inline operand = 11
  $8E70  7A                         ADD_qimm   ; inline operand = 10
  $8E71  B3                         PUSHL
  $8E72  0B                         LOADL_quick   ; inline operand = 11
  $8E73  7A                         ADD_qimm   ; inline operand = 10
  $8E74  B0                         DEREF
  $8E75  51                         LOADR_qimm   ; inline operand = 1
  $8E76  BE                         URSHIFT
  $8E77  B3                         PUSHL
  $8E78  0B                         LOADL_quick   ; inline operand = 11
  $8E79  7A                         ADD_qimm   ; inline operand = 10
  $8E7A  B0                         DEREF
  $8E7B  8B 64                      BYTE_LOADR_imm1        +100
  $8E7D  B8                         UDIV
  $8E7E  B3                         PUSHL
  $8E7F  8D 15                      BYTE_PUSH_imm1         +21
  $8E81  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8E85  B4                         POPR
  $8E86  B5                         MULT
  $8E87  B4                         POPR
  $8E88  BB                         ADD
  $8E89  B1                         POPSTORE
 >$8E8A  3B                         PUSH_quick   ; inline operand = 11
  $8E8B  E9 65 85 02                CALL_abs_imm1          $8565 (grow_population) {bytecode}, $02
 >$8E8F  CF                         RETURN
 >$8E90  0B                         LOADL_quick   ; inline operand = 11
  $8E91  8F 15                      BYTE_ADD_imm1          +21
  $8E93  B3                         PUSHL
  $8E94  8D 15                      BYTE_PUSH_imm1         +21
  $8E96  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8E9A  8F 32                      BYTE_ADD_imm1          +50
  $8E9C  B3                         PUSHL
  $8E9D  0B                         LOADL_quick   ; inline operand = 11
  $8E9E  8F 15                      BYTE_ADD_imm1          +21
  $8EA0  D3                         BYTE_DEREF
  $8EA1  B3                         PUSHL
  $8EA2  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8EA6  D4                         BYTE_POPSTORE
  $8EA7  0B                         LOADL_quick   ; inline operand = 11
  $8EA8  7C                         ADD_qimm   ; inline operand = 12
  $8EA9  B3                         PUSHL
  $8EAA  8D 10                      BYTE_PUSH_imm1         +16
  $8EAC  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8EB0  8F 4B                      BYTE_ADD_imm1          +75
  $8EB2  B3                         PUSHL
  $8EB3  0B                         LOADL_quick   ; inline operand = 11
  $8EB4  7C                         ADD_qimm   ; inline operand = 12
  $8EB5  B0                         DEREF
  $8EB6  B3                         PUSHL
  $8EB7  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8EBB  D0                         INC
  $8EBC  B1                         POPSTORE
  $8EBD  6A                         PUSH_qimm   ; inline operand = 10
  $8EBE  61                         PUSH_qimm   ; inline operand = 1
  $8EBF  3B                         PUSH_quick   ; inline operand = 11
  $8EC0  E9 B8 8D 06                CALL_abs_imm1          $8DB8 (damage_province_troops) {bytecode}, $06
  $8EC4  D6 8F 8E                   JUMP_abs               $8E8F
 >$8EC7  0B                         LOADL_quick   ; inline operand = 11
  $8EC8  8F 16                      BYTE_ADD_imm1          +22
  $8ECA  D3                         BYTE_DEREF
  $8ECB  52                         LOADR_qimm   ; inline operand = 2
  $8ECC  BE                         URSHIFT
  $8ECD  B3                         PUSHL
  $8ECE  60                         PUSH_qimm   ; inline operand = 0
  $8ECF  3B                         PUSH_quick   ; inline operand = 11
  $8ED0  E9 B8 8D 06                CALL_abs_imm1          $8DB8 (damage_province_troops) {bytecode}, $06
  $8ED4  0B                         LOADL_quick   ; inline operand = 11
  $8ED5  7C                         ADD_qimm   ; inline operand = 12
  $8ED6  B3                         PUSHL
  $8ED7  0B                         LOADL_quick   ; inline operand = 11
  $8ED8  8F 16                      BYTE_ADD_imm1          +22
  $8EDA  D3                         BYTE_DEREF
  $8EDB  55                         LOADR_qimm   ; inline operand = 5
  $8EDC  B8                         UDIV
  $8EDD  B3                         PUSHL
  $8EDE  66                         PUSH_qimm   ; inline operand = 6
  $8EDF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8EE3  B4                         POPR
  $8EE4  BB                         ADD
  $8EE5  8F 4B                      BYTE_ADD_imm1          +75
  $8EE7  B3                         PUSHL
  $8EE8  0B                         LOADL_quick   ; inline operand = 11
  $8EE9  7C                         ADD_qimm   ; inline operand = 12
  $8EEA  B0                         DEREF
  $8EEB  B3                         PUSHL
  $8EEC  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8EF0  D0                         INC
  $8EF1  B1                         POPSTORE
  $8EF2  0B                         LOADL_quick   ; inline operand = 11
  $8EF3  8F 15                      BYTE_ADD_imm1          +21
  $8EF5  B3                         PUSHL
  $8EF6  0B                         LOADL_quick   ; inline operand = 11
  $8EF7  8F 16                      BYTE_ADD_imm1          +22
  $8EF9  D3                         BYTE_DEREF
  $8EFA  53                         LOADR_qimm   ; inline operand = 3
  $8EFB  B8                         UDIV
  $8EFC  B3                         PUSHL
  $8EFD  68                         PUSH_qimm   ; inline operand = 8
  $8EFE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F02  B4                         POPR
  $8F03  BB                         ADD
  $8F04  8F 3C                      BYTE_ADD_imm1          +60
  $8F06  B3                         PUSHL
  $8F07  0B                         LOADL_quick   ; inline operand = 11
  $8F08  8F 15                      BYTE_ADD_imm1          +21
  $8F0A  D3                         BYTE_DEREF
  $8F0B  B3                         PUSHL
  $8F0C  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F10  D4                         BYTE_POPSTORE
  $8F11  0B                         LOADL_quick   ; inline operand = 11
  $8F12  8F 14                      BYTE_ADD_imm1          +20
  $8F14  B3                         PUSHL
  $8F15  0B                         LOADL_quick   ; inline operand = 11
  $8F16  8F 16                      BYTE_ADD_imm1          +22
  $8F18  D3                         BYTE_DEREF
  $8F19  51                         LOADR_qimm   ; inline operand = 1
  $8F1A  BE                         URSHIFT
  $8F1B  B3                         PUSHL
  $8F1C  66                         PUSH_qimm   ; inline operand = 6
  $8F1D  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F21  B4                         POPR
  $8F22  BB                         ADD
  $8F23  8F 2D                      BYTE_ADD_imm1          +45
  $8F25  B3                         PUSHL
  $8F26  0B                         LOADL_quick   ; inline operand = 11
  $8F27  8F 14                      BYTE_ADD_imm1          +20
  $8F29  D3                         BYTE_DEREF
  $8F2A  B3                         PUSHL
  $8F2B  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F2F  D4                         BYTE_POPSTORE
  $8F30  0B                         LOADL_quick   ; inline operand = 11
  $8F31  8F 16                      BYTE_ADD_imm1          +22
  $8F33  B3                         PUSHL
  $8F34  8D 10                      BYTE_PUSH_imm1         +16
  $8F36  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F3A  8F 4B                      BYTE_ADD_imm1          +75
  $8F3C  B3                         PUSHL
  $8F3D  0B                         LOADL_quick   ; inline operand = 11
  $8F3E  8F 16                      BYTE_ADD_imm1          +22
  $8F40  D3                         BYTE_DEREF
  $8F41  B3                         PUSHL
  $8F42  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F46  D4                         BYTE_POPSTORE
  $8F47  D6 8A 8E                   JUMP_abs               $8E8A
 >$8F4A  0B                         LOADL_quick   ; inline operand = 11
  $8F4B  8F 15                      BYTE_ADD_imm1          +21
  $8F4D  B3                         PUSHL
  $8F4E  6A                         PUSH_qimm   ; inline operand = 10
  $8F4F  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F53  8F 5A                      BYTE_ADD_imm1          +90
  $8F55  B3                         PUSHL
  $8F56  0B                         LOADL_quick   ; inline operand = 11
  $8F57  8F 15                      BYTE_ADD_imm1          +21
  $8F59  D3                         BYTE_DEREF
  $8F5A  B3                         PUSHL
  $8F5B  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F5F  D4                         BYTE_POPSTORE
  $8F60  0B                         LOADL_quick   ; inline operand = 11
  $8F61  8F 14                      BYTE_ADD_imm1          +20
  $8F63  B3                         PUSHL
  $8F64  0B                         LOADL_quick   ; inline operand = 11
  $8F65  8F 16                      BYTE_ADD_imm1          +22
  $8F67  D3                         BYTE_DEREF
  $8F68  53                         LOADR_qimm   ; inline operand = 3
  $8F69  B8                         UDIV
  $8F6A  B3                         PUSHL
  $8F6B  68                         PUSH_qimm   ; inline operand = 8
  $8F6C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F70  B4                         POPR
  $8F71  BB                         ADD
  $8F72  8F 3C                      BYTE_ADD_imm1          +60
  $8F74  B3                         PUSHL
  $8F75  0B                         LOADL_quick   ; inline operand = 11
  $8F76  8F 14                      BYTE_ADD_imm1          +20
  $8F78  D3                         BYTE_DEREF
  $8F79  B3                         PUSHL
  $8F7A  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F7E  D4                         BYTE_POPSTORE
  $8F7F  0B                         LOADL_quick   ; inline operand = 11
  $8F80  8F 16                      BYTE_ADD_imm1          +22
  $8F82  B3                         PUSHL
  $8F83  8D 15                      BYTE_PUSH_imm1         +21
  $8F85  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8F89  8F 3C                      BYTE_ADD_imm1          +60
  $8F8B  B3                         PUSHL
  $8F8C  0B                         LOADL_quick   ; inline operand = 11
  $8F8D  8F 16                      BYTE_ADD_imm1          +22
  $8F8F  D3                         BYTE_DEREF
  $8F90  B3                         PUSHL
  $8F91  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $8F95  D4                         BYTE_POPSTORE
  $8F96  D6 8F 8E                   JUMP_abs               $8E8F

; ============================================================
; sub $8F99   (frame_off=+0, body @ $8F9E)
; ============================================================
  $8F9E  D6 B0 8F                   JUMP_abs               $8FB0
 >$8FA1  A0 0D 00                   BYTE_LOADL_far         $000D
  $8FA4  B3                         PUSHL
  $8FA5  0C                         LOADL_quick   ; inline operand = 12
  $8FA6  D3                         BYTE_DEREF
  $8FA7  B4                         POPR
  $8FA8  C0                         CMPEQ
  $8FA9  D8 AD 8F                   JUMPF_abs              $8FAD
  $8FAC  CF                         RETURN
 >$8FAD  0C                         LOADL_quick   ; inline operand = 12
  $8FAE  D0                         INC
  $8FAF  2C                         STORE_quick   ; inline operand = 12
 >$8FB0  0C                         LOADL_quick   ; inline operand = 12
  $8FB1  D3                         BYTE_DEREF
  $8FB2  8C FF 00                   LOADR_imm2             $00FF
  $8FB5  C1                         CMPNE
  $8FB6  D7 A1 8F                   JUMPT_abs              $8FA1
  $8FB9  3C                         PUSH_quick   ; inline operand = 12
  $8FBA  A0 0D 00                   BYTE_LOADL_far         $000D
  $8FBD  D4                         BYTE_POPSTORE
  $8FBE  CF                         RETURN

; ============================================================
; sub $8FBF   (frame_off=-3, body @ $8FC4)
; ============================================================
  $8FC4  A0 0B 00                   BYTE_LOADL_far         $000B
  $8FC7  8B 19                      BYTE_LOADR_imm1        +25
  $8FC9  B5                         MULT
  $8FCA  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8FCD  BB                         ADD
  $8FCE  85 FD                      STORE_near             $FD
  $8FD0  40                         LOADL_qimm   ; inline operand = 0
  $8FD1  D6 FD 8F                   JUMP_abs               $8FFD
 >$8FD4  87 FD                      PUSH_near              $FD
  $8FD6  8E 09 A9                   PUSH_imm2              $A909
  $8FD9  8E E0 00                   PUSH_imm2              $00E0
  $8FDC  62                         PUSH_qimm   ; inline operand = 2
  $8FDD  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8FE1  B3                         PUSHL
  $8FE2  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $8FE6  D2                         LSHIFT1
  $8FE7  8C E1 7B                   LOADR_imm2             $7BE1 (target_prov_list)
  $8FEA  BB                         ADD
  $8FEB  B0                         DEREF
  $8FEC  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $8FEF  BC                         SUB
  $8FF0  8B 19                      BYTE_LOADR_imm1        +25
  $8FF2  B8                         UDIV
  $8FF3  B3                         PUSHL
  $8FF4  3D                         PUSH_quick   ; inline operand = 13
  $8FF5  E9 99 8F 04                CALL_abs_imm1          $8F99 (list_add_unique) {bytecode}, $04
  $8FF9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8FFC  D0                         INC
 >$8FFD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9000  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9003  D8 1A 90                   JUMPF_abs              $901A
  $9006  8D 64                      BYTE_PUSH_imm1         +100
  $9008  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $900C  8B 14                      BYTE_LOADR_imm1        +20
  $900E  C6                         UCMPLT
  $900F  D8 16 90                   JUMPF_abs              $9016
  $9012  41                         LOADL_qimm   ; inline operand = 1
  $9013  D6 17 90                   JUMP_abs               $9017
 >$9016  40                         LOADL_qimm   ; inline operand = 0
 >$9017  D7 22 90                   JUMPT_abs              $9022
 >$901A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $901D  52                         LOADR_qimm   ; inline operand = 2
  $901E  C9                         UCMPGE
  $901F  D8 D4 8F                   JUMPF_abs              $8FD4
 >$9022  CF                         RETURN

; ============================================================
; sub $9023   (frame_off=-11, body @ $9028)
; ============================================================
  $9028  0D                         LOADL_quick   ; inline operand = 13
  $9029  D3                         BYTE_DEREF
  $902A  8C FF 00                   LOADR_imm2             $00FF
  $902D  C0                         CMPEQ
  $902E  D8 32 90                   JUMPF_abs              $9032
  $9031  CF                         RETURN
 >$9032  8E FF 00                   PUSH_imm2              $00FF
  $9035  69                         PUSH_qimm   ; inline operand = 9
  $9036  DE F7 FF                   LEAL_far               $FFF7
  $9039  B3                         PUSHL
  $903A  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $903E  0D                         LOADL_quick   ; inline operand = 13
  $903F  D6 51 90                   JUMP_abs               $9051
 >$9042  DE F7 FF                   LEAL_far               $FFF7
  $9045  B3                         PUSHL
  $9046  81 F5                      LOADL_near             $F5
  $9048  D3                         BYTE_DEREF
  $9049  B3                         PUSHL
  $904A  E9 BF 8F 04                CALL_abs_imm1          $8FBF (collect_affected_provinces) {bytecode}, $04
  $904E  81 F5                      LOADL_near             $F5
  $9050  D0                         INC
 >$9051  85 F5                      STORE_near             $F5
  $9053  81 F5                      LOADL_near             $F5
  $9055  D3                         BYTE_DEREF
  $9056  8C FF 00                   LOADR_imm2             $00FF
  $9059  C1                         CMPNE
  $905A  D7 42 90                   JUMPT_abs              $9042
  $905D  A0 0B 00                   BYTE_LOADL_far         $000B
  $9060  51                         LOADR_qimm   ; inline operand = 1
  $9061  C0                         CMPEQ
  $9062  D8 69 90                   JUMPF_abs              $9069
  $9065  43                         LOADL_qimm   ; inline operand = 3
  $9066  D6 6A 90                   JUMP_abs               $906A
 >$9069  40                         LOADL_qimm   ; inline operand = 0
 >$906A  B3                         PUSHL
  $906B  8E 3C BA                   PUSH_imm2              $BA3C
  $906E  8E E0 00                   PUSH_imm2              $00E0
  $9071  62                         PUSH_qimm   ; inline operand = 2
  $9072  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9076  DE F7 FF                   LEAL_far               $FFF7
  $9079  D6 8B 90                   JUMP_abs               $908B
 >$907C  81 F5                      LOADL_near             $F5
  $907E  D3                         BYTE_DEREF
  $907F  B3                         PUSHL
  $9080  A0 0B 00                   BYTE_LOADL_far         $000B
  $9083  B3                         PUSHL
  $9084  E9 1F 8E 04                CALL_abs_imm1          $8E1F (apply_event_to_province) {bytecode}, $04
  $9088  81 F5                      LOADL_near             $F5
  $908A  D0                         INC
 >$908B  85 F5                      STORE_near             $F5
  $908D  81 F5                      LOADL_near             $F5
  $908F  D3                         BYTE_DEREF
  $9090  8C FF 00                   LOADR_imm2             $00FF
  $9093  C1                         CMPNE
  $9094  D7 7C 90                   JUMPT_abs              $907C
  $9097  69                         PUSH_qimm   ; inline operand = 9
  $9098  3D                         PUSH_quick   ; inline operand = 13
  $9099  DE F7 FF                   LEAL_far               $FFF7
  $909C  B3                         PUSHL
  $909D  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $90A1  A0 0B 00                   BYTE_LOADL_far         $000B
  $90A4  B3                         PUSHL
  $90A5  E9 26 8B 02                CALL_abs_imm1          $8B26 (highlight_event_provinces) {bytecode}, $02
  $90A9  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $90AC  3E                         PUSH_quick   ; inline operand = 14
  $90AD  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $90B1  63                         PUSH_qimm   ; inline operand = 3
  $90B2  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $90B6  CF                         RETURN

; ============================================================
; sub $90B7   (frame_off=+0, body @ $90BC)
; ============================================================
  $90BC  8E DD A8                   PUSH_imm2              $A8DD
  $90BF  8E 32 78                   PUSH_imm2              $7832 (event_province)
  $90C2  61                         PUSH_qimm   ; inline operand = 1
  $90C3  E9 23 90 06                CALL_abs_imm1          $9023 (run_spreading_event) {bytecode}, $06
  $90C7  CF                         RETURN

; ============================================================
; sub $90C8   (frame_off=+0, body @ $90CD)
; ============================================================
  $90CD  8E FA A8                   PUSH_imm2              $A8FA
  $90D0  8E 3B 78                   PUSH_imm2              $783B
  $90D3  60                         PUSH_qimm   ; inline operand = 0
  $90D4  E9 23 90 06                CALL_abs_imm1          $9023 (run_spreading_event) {bytecode}, $06
  $90D8  CF                         RETURN

; ============================================================
; sub $90D9   (frame_off=-5, body @ $90DE)
; ============================================================
  $90DE  60                         PUSH_qimm   ; inline operand = 0
  $90DF  8D 29                      BYTE_PUSH_imm1         +41
  $90E1  8E 00 7D                   PUSH_imm2              $7D00
  $90E4  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $90E8  6A                         PUSH_qimm   ; inline operand = 10
  $90E9  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $90ED  D0                         INC
  $90EE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $90F1  40                         LOADL_qimm   ; inline operand = 0
  $90F2  D6 0C 91                   JUMP_abs               $910C
 >$90F5  8D 29                      BYTE_PUSH_imm1         +41
  $90F7  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $90FB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $90FE  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9101  8C 00 7D                   LOADR_imm2             $7D00
  $9104  BB                         ADD
  $9105  B3                         PUSHL
  $9106  41                         LOADL_qimm   ; inline operand = 1
  $9107  D4                         BYTE_POPSTORE
  $9108  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $910B  D0                         INC
 >$910C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $910F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9112  B3                         PUSHL
  $9113  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9116  B4                         POPR
  $9117  C6                         UCMPLT
  $9118  D7 F5 90                   JUMPT_abs              $90F5
  $911B  61                         PUSH_qimm   ; inline operand = 1
  $911C  8E 3C BA                   PUSH_imm2              $BA3C
  $911F  8E E0 00                   PUSH_imm2              $00E0
  $9122  62                         PUSH_qimm   ; inline operand = 2
  $9123  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9127  63                         PUSH_qimm   ; inline operand = 3
  $9128  E9 26 8B 02                CALL_abs_imm1          $8B26 (highlight_event_provinces) {bytecode}, $02
  $912C  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $912F  85 FB                      STORE_near             $FB
  $9131  40                         LOADL_qimm   ; inline operand = 0
  $9132  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9135  D6 69 91                   JUMP_abs               $9169
 >$9138  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $913B  8C 00 7D                   LOADR_imm2             $7D00
  $913E  BB                         ADD
  $913F  D3                         BYTE_DEREF
  $9140  51                         LOADR_qimm   ; inline operand = 1
  $9141  C0                         CMPEQ
  $9142  D8 59 91                   JUMPF_abs              $9159
  $9145  8D 40                      BYTE_PUSH_imm1         +64
  $9147  81 FB                      LOADL_near             $FB
  $9149  8F 11                      BYTE_ADD_imm1          +17
  $914B  B4                         POPR
  $914C  B3                         PUSHL
  $914D  D3                         BYTE_DEREF
  $914E  DB                         OR
  $914F  D4                         BYTE_POPSTORE
  $9150  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9153  B3                         PUSHL
  $9154  63                         PUSH_qimm   ; inline operand = 3
  $9155  E9 1F 8E 04                CALL_abs_imm1          $8E1F (apply_event_to_province) {bytecode}, $04
 >$9159  81 FB                      LOADL_near             $FB
  $915B  8F 19                      BYTE_ADD_imm1          +25
  $915D  85 FB                      STORE_near             $FB
  $915F  8F E7                      BYTE_ADD_imm1          -25
  $9161  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9164  D0                         INC
  $9165  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9168  D1                         DEC
 >$9169  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $916C  8B 29                      BYTE_LOADR_imm1        +41
  $916E  C6                         UCMPLT
  $916F  D7 38 91                   JUMPT_abs              $9138
  $9172  AC 94 8A                   CALL_abs               $8A94 (redraw_province_owners) {bytecode}
  $9175  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9178  8E 25 A9                   PUSH_imm2              $A925 (msg_c1a_typhoon_has_caused_great)
  $917B  E9 56 C4 02                CALL_abs_imm1          $C456 (draw_fmt_mode1) {bytecode}, $02
  $917F  63                         PUSH_qimm   ; inline operand = 3
  $9180  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $9184  CF                         RETURN

; ============================================================
; sub $9185   (frame_off=-5, body @ $918A)
; ============================================================
  $918A  60                         PUSH_qimm   ; inline operand = 0
  $918B  8D 29                      BYTE_PUSH_imm1         +41
  $918D  8E 00 7D                   PUSH_imm2              $7D00
  $9190  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $9194  6A                         PUSH_qimm   ; inline operand = 10
  $9195  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9199  D0                         INC
  $919A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $919D  40                         LOADL_qimm   ; inline operand = 0
  $919E  D6 BD 91                   JUMP_abs               $91BD
 >$91A1  8D 10                      BYTE_PUSH_imm1         +16
  $91A3  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $91A7  8C 4F A9                   LOADR_imm2             $A94F
  $91AA  BB                         ADD
  $91AB  D3                         BYTE_DEREF
  $91AC  A2 FB FF                   BYTE_STORE_far         $FFFB
  $91AF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $91B2  8C 00 7D                   LOADR_imm2             $7D00
  $91B5  BB                         ADD
  $91B6  B3                         PUSHL
  $91B7  41                         LOADL_qimm   ; inline operand = 1
  $91B8  D4                         BYTE_POPSTORE
  $91B9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $91BC  D0                         INC
 >$91BD  A2 FC FF                   BYTE_STORE_far         $FFFC
  $91C0  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $91C3  B3                         PUSHL
  $91C4  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $91C7  B4                         POPR
  $91C8  C6                         UCMPLT
  $91C9  D7 A1 91                   JUMPT_abs              $91A1
  $91CC  62                         PUSH_qimm   ; inline operand = 2
  $91CD  8E 3C BA                   PUSH_imm2              $BA3C
  $91D0  8E E0 00                   PUSH_imm2              $00E0
  $91D3  62                         PUSH_qimm   ; inline operand = 2
  $91D4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $91D8  62                         PUSH_qimm   ; inline operand = 2
  $91D9  E9 26 8B 02                CALL_abs_imm1          $8B26 (highlight_event_provinces) {bytecode}, $02
  $91DD  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $91E0  2B                         STORE_quick   ; inline operand = 11
  $91E1  40                         LOADL_qimm   ; inline operand = 0
  $91E2  A2 FC FF                   BYTE_STORE_far         $FFFC
  $91E5  D6 16 92                   JUMP_abs               $9216
 >$91E8  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $91EB  8C 00 7D                   LOADR_imm2             $7D00
  $91EE  BB                         ADD
  $91EF  D3                         BYTE_DEREF
  $91F0  51                         LOADR_qimm   ; inline operand = 1
  $91F1  C0                         CMPEQ
  $91F2  D8 08 92                   JUMPF_abs              $9208
  $91F5  8D 40                      BYTE_PUSH_imm1         +64
  $91F7  0B                         LOADL_quick   ; inline operand = 11
  $91F8  8F 11                      BYTE_ADD_imm1          +17
  $91FA  B4                         POPR
  $91FB  B3                         PUSHL
  $91FC  D3                         BYTE_DEREF
  $91FD  DB                         OR
  $91FE  D4                         BYTE_POPSTORE
  $91FF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9202  B3                         PUSHL
  $9203  62                         PUSH_qimm   ; inline operand = 2
  $9204  E9 1F 8E 04                CALL_abs_imm1          $8E1F (apply_event_to_province) {bytecode}, $04
 >$9208  0B                         LOADL_quick   ; inline operand = 11
  $9209  8F 19                      BYTE_ADD_imm1          +25
  $920B  2B                         STORE_quick   ; inline operand = 11
  $920C  8F E7                      BYTE_ADD_imm1          -25
  $920E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9211  D0                         INC
  $9212  A2 FC FF                   BYTE_STORE_far         $FFFC
  $9215  D1                         DEC
 >$9216  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9219  8B 29                      BYTE_LOADR_imm1        +41
  $921B  C6                         UCMPLT
  $921C  D7 E8 91                   JUMPT_abs              $91E8
  $921F  AC 94 8A                   CALL_abs               $8A94 (redraw_province_owners) {bytecode}
  $9222  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9225  8E 5F A9                   PUSH_imm2              $A95F (msg_c1_a_terrible_flood_has)
  $9228  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $922C  63                         PUSH_qimm   ; inline operand = 3
  $922D  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $9231  CF                         RETURN

; ============================================================
; sub $9232   (frame_off=-4, body @ $9237)
; ============================================================
  $9237  8D 29                      BYTE_PUSH_imm1         +41
  $9239  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $923D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9240  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9243  A9 3B 78                   BYTE_STORE_abs         $783B
  $9246  60                         PUSH_qimm   ; inline operand = 0
  $9247  8E 3C BA                   PUSH_imm2              $BA3C
  $924A  8E E0 00                   PUSH_imm2              $00E0
  $924D  62                         PUSH_qimm   ; inline operand = 2
  $924E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9252  60                         PUSH_qimm   ; inline operand = 0
  $9253  E9 26 8B 02                CALL_abs_imm1          $8B26 (highlight_event_provinces) {bytecode}, $02
  $9257  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $925A  B3                         PUSHL
  $925B  60                         PUSH_qimm   ; inline operand = 0
  $925C  E9 1F 8E 04                CALL_abs_imm1          $8E1F (apply_event_to_province) {bytecode}, $04
  $9260  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9263  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9266  D0                         INC
  $9267  B3                         PUSHL
  $9268  8E A5 A9                   PUSH_imm2              $A9A5 (msg_c1_a_terrible_locust_plague)
  $926B  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $926F  63                         PUSH_qimm   ; inline operand = 3
  $9270  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $9274  CF                         RETURN

; ============================================================
; sub $9275   (frame_off=-48, body @ $927A)
; ============================================================
  $927A  40                         LOADL_qimm   ; inline operand = 0
  $927B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $927E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9281  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $9284  85 F9                      STORE_near             $F9
  $9286  D6 B9 92                   JUMP_abs               $92B9
 >$9289  81 F9                      LOADL_near             $F9
  $928B  7C                         ADD_qimm   ; inline operand = 12
  $928C  B0                         DEREF
  $928D  8C 20 4E                   LOADR_imm2             $4E20
  $9290  C9                         UCMPGE
  $9291  D8 A9 92                   JUMPF_abs              $92A9
  $9294  DE D0 FF                   LEAL_far               $FFD0
  $9297  B3                         PUSHL
  $9298  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $929B  B4                         POPR
  $929C  BB                         ADD
  $929D  B3                         PUSHL
  $929E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92A1  D4                         BYTE_POPSTORE
  $92A2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $92A5  D0                         INC
  $92A6  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$92A9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92AC  D0                         INC
  $92AD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $92B0  D1                         DEC
  $92B1  81 F9                      LOADL_near             $F9
  $92B3  8F 19                      BYTE_ADD_imm1          +25
  $92B5  85 F9                      STORE_near             $F9
  $92B7  8F E7                      BYTE_ADD_imm1          -25
 >$92B9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $92BC  8B 29                      BYTE_LOADR_imm1        +41
  $92BE  C6                         UCMPLT
  $92BF  D7 89 92                   JUMPT_abs              $9289
  $92C2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $92C5  D8 DA 92                   JUMPF_abs              $92DA
  $92C8  DE D0 FF                   LEAL_far               $FFD0
  $92CB  B3                         PUSHL
  $92CC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $92CF  B3                         PUSHL
  $92D0  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $92D4  B4                         POPR
  $92D5  BB                         ADD
  $92D6  D3                         BYTE_DEREF
  $92D7  D6 E0 92                   JUMP_abs               $92E0
 >$92DA  8D 29                      BYTE_PUSH_imm1         +41
  $92DC  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
 >$92E0  A2 FD FF                   BYTE_STORE_far         $FFFD
  $92E3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $92E6  A9 32 78                   BYTE_STORE_abs         $7832 (event_province)
  $92E9  63                         PUSH_qimm   ; inline operand = 3
  $92EA  8E 3C BA                   PUSH_imm2              $BA3C
  $92ED  8E E0 00                   PUSH_imm2              $00E0
  $92F0  62                         PUSH_qimm   ; inline operand = 2
  $92F1  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $92F5  61                         PUSH_qimm   ; inline operand = 1
  $92F6  E9 26 8B 02                CALL_abs_imm1          $8B26 (highlight_event_provinces) {bytecode}, $02
  $92FA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $92FD  B3                         PUSHL
  $92FE  61                         PUSH_qimm   ; inline operand = 1
  $92FF  E9 1F 8E 04                CALL_abs_imm1          $8E1F (apply_event_to_province) {bytecode}, $04
  $9303  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9306  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9309  D0                         INC
  $930A  B3                         PUSHL
  $930B  8E D9 A9                   PUSH_imm2              $A9D9 (msg_c1_epidemic_has_broken_out)
  $930E  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $9312  63                         PUSH_qimm   ; inline operand = 3
  $9313  E9 53 D1 02                CALL_abs_imm1          $D153 (wait_blink) {bytecode}, $02
  $9317  CF                         RETURN

; ============================================================
; sub $9318   (frame_off=-1, body @ $931D)
; ============================================================
  $931D  A5 44 78                   BYTE_LOADL_abs         $7844 (difficulty)
  $9320  55                         LOADR_qimm   ; inline operand = 5
  $9321  B5                         MULT
  $9322  8F 14                      BYTE_ADD_imm1          +20
  $9324  B3                         PUSHL
  $9325  8D 64                      BYTE_PUSH_imm1         +100
  $9327  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $932B  B4                         POPR
  $932C  C6                         UCMPLT
  $932D  D8 34 93                   JUMPF_abs              $9334
  $9330  41                         LOADL_qimm   ; inline operand = 1
  $9331  D6 35 93                   JUMP_abs               $9335
 >$9334  40                         LOADL_qimm   ; inline operand = 0
 >$9335  D8 8F 93                   JUMPF_abs              $938F
  $9338  62                         PUSH_qimm   ; inline operand = 2
  $9339  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $933D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9340  A0 0B 00                   BYTE_LOADL_far         $000B
  $9343  D8 85 93                   JUMPF_abs              $9385
  $9346  8D 64                      BYTE_PUSH_imm1         +100
  $9348  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $934C  8B 50                      BYTE_LOADR_imm1        +80
  $934E  C6                         UCMPLT
  $934F  D8 56 93                   JUMPF_abs              $9356
  $9352  41                         LOADL_qimm   ; inline operand = 1
  $9353  D6 57 93                   JUMP_abs               $9357
 >$9356  40                         LOADL_qimm   ; inline operand = 0
 >$9357  D8 63 93                   JUMPF_abs              $9363
  $935A  42                         LOADL_qimm   ; inline operand = 2
  $935B  CD                         SWAP
  $935C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $935F  BB                         ADD
  $9360  D6 82 93                   JUMP_abs               $9382
 >$9363  A5 3B 78                   BYTE_LOADL_abs         $783B
  $9366  8C FF 00                   LOADR_imm2             $00FF
  $9369  C1                         CMPNE
  $936A  D8 71 93                   JUMPF_abs              $9371
  $936D  41                         LOADL_qimm   ; inline operand = 1
  $936E  D6 82 93                   JUMP_abs               $9382
 >$9371  A5 32 78                   BYTE_LOADL_abs         $7832 (event_province)
  $9374  8C FF 00                   LOADR_imm2             $00FF
  $9377  C1                         CMPNE
  $9378  D8 7F 93                   JUMPF_abs              $937F
  $937B  40                         LOADL_qimm   ; inline operand = 0
  $937C  D6 82 93                   JUMP_abs               $9382
 >$937F  A0 FF FF                   BYTE_LOADL_far         $FFFF
 >$9382  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$9385  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9388  D2                         LSHIFT1
  $9389  8C 05 AA                   LOADR_imm2             $AA05
  $938C  BB                         ADD
  $938D  B0                         DEREF
  $938E  DD                         CALLPTR
 >$938F  CF                         RETURN

; ============================================================
; sub $9390   (frame_off=-7, body @ $9395)
; ============================================================
  $9395  40                         LOADL_qimm   ; inline operand = 0
  $9396  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9399  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $939C  85 FD                      STORE_near             $FD
  $939E  D6 39 94                   JUMP_abs               $9439
 >$93A1  81 FD                      LOADL_near             $FD
  $93A3  74                         ADD_qimm   ; inline operand = 4
  $93A4  D6 21 94                   JUMP_abs               $9421
 >$93A7  87 F9                      PUSH_near              $F9
  $93A9  E9 8B D4 02                CALL_abs_imm1          $D48B (pred_active_undammed) {bytecode}, $02
  $93AD  D8 1F 94                   JUMPF_abs              $941F
  $93B0  8D 64                      BYTE_PUSH_imm1         +100
  $93B2  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $93B6  8B 32                      BYTE_LOADR_imm1        +50
  $93B8  C6                         UCMPLT
  $93B9  D8 C0 93                   JUMPF_abs              $93C0
  $93BC  41                         LOADL_qimm   ; inline operand = 1
  $93BD  D6 C1 93                   JUMP_abs               $93C1
 >$93C0  40                         LOADL_qimm   ; inline operand = 0
 >$93C1  D7 1F 94                   JUMPT_abs              $941F
  $93C4  81 F9                      LOADL_near             $F9
  $93C6  72                         ADD_qimm   ; inline operand = 2
  $93C7  D3                         BYTE_DEREF
  $93C8  52                         LOADR_qimm   ; inline operand = 2
  $93C9  DA                         AND
  $93CA  D8 ED 93                   JUMPF_abs              $93ED
  $93CD  81 F9                      LOADL_near             $F9
  $93CF  7A                         ADD_qimm   ; inline operand = 10
  $93D0  D3                         BYTE_DEREF
  $93D1  8C F7 77                   LOADR_imm2             $77F7 (adjacency_table)
  $93D4  BB                         ADD
  $93D5  D3                         BYTE_DEREF
  $93D6  D7 1F 94                   JUMPT_abs              $941F
  $93D9  8D 64                      BYTE_PUSH_imm1         +100
  $93DB  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $93DF  8B 46                      BYTE_LOADR_imm1        +70
  $93E1  C6                         UCMPLT
  $93E2  D8 E9 93                   JUMPF_abs              $93E9
  $93E5  41                         LOADL_qimm   ; inline operand = 1
  $93E6  D6 EA 93                   JUMP_abs               $93EA
 >$93E9  40                         LOADL_qimm   ; inline operand = 0
 >$93EA  D7 1F 94                   JUMPT_abs              $941F
 >$93ED  87 FD                      PUSH_near              $FD
  $93EF  E9 68 80 02                CALL_abs_imm1          $8068 (pick_free_officer) {bytecode}, $02
  $93F3  85 FB                      STORE_near             $FB
  $93F5  D8 1F 94                   JUMPF_abs              $941F
  $93F8  87 F9                      PUSH_near              $F9
  $93FA  87 FD                      PUSH_near              $FD
  $93FC  8E 70 A6                   PUSH_imm2              $A670
  $93FF  8E E0 00                   PUSH_imm2              $00E0
  $9402  62                         PUSH_qimm   ; inline operand = 2
  $9403  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9407  87 F9                      PUSH_near              $F9
  $9409  87 FB                      PUSH_near              $FB
  $940B  8E 01 AA                   PUSH_imm2              $AA01
  $940E  8E E0 00                   PUSH_imm2              $00E0
  $9411  62                         PUSH_qimm   ; inline operand = 2
  $9412  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9416  61                         PUSH_qimm   ; inline operand = 1
  $9417  81 F9                      LOADL_near             $F9
  $9419  72                         ADD_qimm   ; inline operand = 2
  $941A  B4                         POPR
  $941B  B3                         PUSHL
  $941C  D3                         BYTE_DEREF
  $941D  DB                         OR
  $941E  D4                         BYTE_POPSTORE
 >$941F  81 F9                      LOADL_near             $F9
 >$9421  B0                         DEREF
  $9422  85 F9                      STORE_near             $F9
  $9424  81 F9                      LOADL_near             $F9
  $9426  D7 A7 93                   JUMPT_abs              $93A7
  $9429  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $942C  D0                         INC
  $942D  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9430  D1                         DEC
  $9431  81 FD                      LOADL_near             $FD
  $9433  8F 19                      BYTE_ADD_imm1          +25
  $9435  85 FD                      STORE_near             $FD
  $9437  8F E7                      BYTE_ADD_imm1          -25
 >$9439  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $943C  8B 29                      BYTE_LOADR_imm1        +41
  $943E  C6                         UCMPLT
  $943F  D7 A1 93                   JUMPT_abs              $93A1
  $9442  CF                         RETURN

; ============================================================
; sub $9443   (frame_off=-2, body @ $9448)
; ============================================================
  $9448  A0 0D 00                   BYTE_LOADL_far         $000D
  $944B  8B 1E                      BYTE_LOADR_imm1        +30
  $944D  C8                         UCMPGT
  $944E  D8 56 94                   JUMPF_abs              $9456
  $9451  89 1E                      BYTE_LOADL_imm1        +30
  $9453  A2 0D 00                   BYTE_STORE_far         $000D
 >$9456  0C                         LOADL_quick   ; inline operand = 12
  $9457  72                         ADD_qimm   ; inline operand = 2
  $9458  D6 99 94                   JUMP_abs               $9499
 >$945B  65                         PUSH_qimm   ; inline operand = 5
  $945C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9460  B3                         PUSHL
  $9461  A0 0D 00                   BYTE_LOADL_far         $000D
  $9464  B4                         POPR
  $9465  BB                         ADD
  $9466  B3                         PUSHL
  $9467  0B                         LOADL_quick   ; inline operand = 11
  $9468  78                         ADD_qimm   ; inline operand = 8
  $9469  B3                         PUSHL
  $946A  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $946E  0B                         LOADL_quick   ; inline operand = 11
  $946F  7C                         ADD_qimm   ; inline operand = 12
  $9470  B3                         PUSHL
  $9471  65                         PUSH_qimm   ; inline operand = 5
  $9472  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9476  B3                         PUSHL
  $9477  A0 0D 00                   BYTE_LOADL_far         $000D
  $947A  B3                         PUSHL
  $947B  89 64                      BYTE_LOADL_imm1        +100
  $947D  B4                         POPR
  $947E  BC                         SUB
  $947F  B4                         POPR
  $9480  BC                         SUB
  $9481  B3                         PUSHL
  $9482  0B                         LOADL_quick   ; inline operand = 11
  $9483  7C                         ADD_qimm   ; inline operand = 12
  $9484  B0                         DEREF
  $9485  B3                         PUSHL
  $9486  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $948A  B1                         POPSTORE
  $948B  0B                         LOADL_quick   ; inline operand = 11
  $948C  7C                         ADD_qimm   ; inline operand = 12
  $948D  B0                         DEREF
  $948E  D7 98 94                   JUMPT_abs              $9498
  $9491  0B                         LOADL_quick   ; inline operand = 11
  $9492  8F 10                      BYTE_ADD_imm1          +16
  $9494  B3                         PUSHL
  $9495  89 64                      BYTE_LOADL_imm1        +100
  $9497  D4                         BYTE_POPSTORE
 >$9498  0B                         LOADL_quick   ; inline operand = 11
 >$9499  B0                         DEREF
  $949A  2B                         STORE_quick   ; inline operand = 11
  $949B  0B                         LOADL_quick   ; inline operand = 11
  $949C  D7 5B 94                   JUMPT_abs              $945B
  $949F  CF                         RETURN

; ============================================================
; sub $94A0   (frame_off=-2, body @ $94A5)
; ============================================================
  $94A5  6A                         PUSH_qimm   ; inline operand = 10
  $94A6  0C                         LOADL_quick   ; inline operand = 12
  $94A7  7C                         ADD_qimm   ; inline operand = 12
  $94A8  B0                         DEREF
  $94A9  B3                         PUSHL
  $94AA  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $94AE  52                         LOADR_qimm   ; inline operand = 2
  $94AF  B6                         SDIV
  $94B0  B3                         PUSHL
  $94B1  8D 14                      BYTE_PUSH_imm1         +20
  $94B3  0C                         LOADL_quick   ; inline operand = 12
  $94B4  72                         ADD_qimm   ; inline operand = 2
  $94B5  B0                         DEREF
  $94B6  B3                         PUSHL
  $94B7  E9 2F D9 02                CALL_abs_imm1          $D92F (list_count) {native}, $02
  $94BB  B3                         PUSHL
  $94BC  E9 4C F3 04                CALL_abs_imm1          $F34C (min16) {native}, $04
  $94C0  55                         LOADR_qimm   ; inline operand = 5
  $94C1  B5                         MULT
  $94C2  B4                         POPR
  $94C3  BB                         ADD
  $94C4  B3                         PUSHL
  $94C5  0C                         LOADL_quick   ; inline operand = 12
  $94C6  8F 14                      BYTE_ADD_imm1          +20
  $94C8  D3                         BYTE_DEREF
  $94C9  B3                         PUSHL
  $94CA  0C                         LOADL_quick   ; inline operand = 12
  $94CB  8F 16                      BYTE_ADD_imm1          +22
  $94CD  D3                         BYTE_DEREF
  $94CE  51                         LOADR_qimm   ; inline operand = 1
  $94CF  BE                         URSHIFT
  $94D0  B4                         POPR
  $94D1  BB                         ADD
  $94D2  7F                         ADD_qimm   ; inline operand = 15
  $94D3  B3                         PUSHL
  $94D4  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $94D8  2B                         STORE_quick   ; inline operand = 11
  $94D9  0C                         LOADL_quick   ; inline operand = 12
  $94DA  72                         ADD_qimm   ; inline operand = 2
  $94DB  B0                         DEREF
  $94DC  76                         ADD_qimm   ; inline operand = 6
  $94DD  D3                         BYTE_DEREF
  $94DE  B3                         PUSHL
  $94DF  0C                         LOADL_quick   ; inline operand = 12
  $94E0  8F 15                      BYTE_ADD_imm1          +21
  $94E2  D3                         BYTE_DEREF
  $94E3  B4                         POPR
  $94E4  BB                         ADD
  $94E5  75                         ADD_qimm   ; inline operand = 5
  $94E6  B3                         PUSHL
  $94E7  3B                         PUSH_quick   ; inline operand = 11
  $94E8  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $94EC  CF                         RETURN

; ============================================================
; sub $94ED   (frame_off=-4, body @ $94F2)
; ============================================================
  $94F2  3C                         PUSH_quick   ; inline operand = 12
  $94F3  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $94F7  2A                         STORE_quick   ; inline operand = 10
  $94F8  6A                         PUSH_qimm   ; inline operand = 10
  $94F9  0C                         LOADL_quick   ; inline operand = 12
  $94FA  7C                         ADD_qimm   ; inline operand = 12
  $94FB  B0                         DEREF
  $94FC  B3                         PUSHL
  $94FD  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $9501  52                         LOADR_qimm   ; inline operand = 2
  $9502  B6                         SDIV
  $9503  7F                         ADD_qimm   ; inline operand = 15
  $9504  B3                         PUSHL
  $9505  0C                         LOADL_quick   ; inline operand = 12
  $9506  8F 14                      BYTE_ADD_imm1          +20
  $9508  D3                         BYTE_DEREF
  $9509  7A                         ADD_qimm   ; inline operand = 10
  $950A  B3                         PUSHL
  $950B  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $950F  2B                         STORE_quick   ; inline operand = 11
  $9510  0A                         LOADL_quick   ; inline operand = 10
  $9511  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9514  BC                         SUB
  $9515  8B 22                      BYTE_LOADR_imm1        +34
  $9517  B8                         UDIV
  $9518  52                         LOADR_qimm   ; inline operand = 2
  $9519  C7                         UCMPLE
  $951A  D8 25 95                   JUMPF_abs              $9525
  $951D  8D 7D                      BYTE_PUSH_imm1         +125
  $951F  3B                         PUSH_quick   ; inline operand = 11
  $9520  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $9524  2B                         STORE_quick   ; inline operand = 11
 >$9525  6C                         PUSH_qimm   ; inline operand = 12
  $9526  0A                         LOADL_quick   ; inline operand = 10
  $9527  76                         ADD_qimm   ; inline operand = 6
  $9528  D3                         BYTE_DEREF
  $9529  52                         LOADR_qimm   ; inline operand = 2
  $952A  BE                         URSHIFT
  $952B  B3                         PUSHL
  $952C  0C                         LOADL_quick   ; inline operand = 12
  $952D  8F 15                      BYTE_ADD_imm1          +21
  $952F  D3                         BYTE_DEREF
  $9530  51                         LOADR_qimm   ; inline operand = 1
  $9531  BE                         URSHIFT
  $9532  B4                         POPR
  $9533  BB                         ADD
  $9534  7A                         ADD_qimm   ; inline operand = 10
  $9535  B3                         PUSHL
  $9536  3B                         PUSH_quick   ; inline operand = 11
  $9537  E9 63 D7 06                CALL_abs_imm1          $D763 (mul_div) {native}, $06
  $953B  CF                         RETURN

; ============================================================
; sub $953C   (frame_off=-9, body @ $9541)
; ============================================================
  $9541  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $9544  85 FD                      STORE_near             $FD
  $9546  40                         LOADL_qimm   ; inline operand = 0
  $9547  A2 FF FF                   BYTE_STORE_far         $FFFF
  $954A  D6 11 96                   JUMP_abs               $9611
 >$954D  87 FD                      PUSH_near              $FD
  $954F  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $9553  D7 5A 95                   JUMPT_abs              $955A
  $9556  41                         LOADL_qimm   ; inline operand = 1
  $9557  D6 5B 95                   JUMP_abs               $955B
 >$955A  40                         LOADL_qimm   ; inline operand = 0
 >$955B  D7 01 96                   JUMPT_abs              $9601
  $955E  81 FD                      LOADL_near             $FD
  $9560  7F                         ADD_qimm   ; inline operand = 15
  $9561  D3                         BYTE_DEREF
  $9562  8C FF 00                   LOADR_imm2             $00FF
  $9565  C1                         CMPNE
  $9566  D8 6D 95                   JUMPF_abs              $956D
  $9569  41                         LOADL_qimm   ; inline operand = 1
  $956A  D6 6E 95                   JUMP_abs               $956E
 >$956D  40                         LOADL_qimm   ; inline operand = 0
 >$956E  D7 01 96                   JUMPT_abs              $9601
  $9571  87 FD                      PUSH_near              $FD
  $9573  E9 A0 94 02                CALL_abs_imm1          $94A0 (calc_gold_income) {bytecode}, $02
  $9577  85 F9                      STORE_near             $F9
  $9579  6A                         PUSH_qimm   ; inline operand = 10
  $957A  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $957E  B3                         PUSHL
  $957F  81 FD                      LOADL_near             $FD
  $9581  8F 15                      BYTE_ADD_imm1          +21
  $9583  B3                         PUSHL
  $9584  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $9588  87 F9                      PUSH_near              $F9
  $958A  81 FD                      LOADL_near             $FD
  $958C  7A                         ADD_qimm   ; inline operand = 10
  $958D  B4                         POPR
  $958E  B3                         PUSHL
  $958F  B0                         DEREF
  $9590  BB                         ADD
  $9591  B1                         POPSTORE
  $9592  87 FD                      PUSH_near              $FD
  $9594  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $9598  85 FB                      STORE_near             $FB
  $959A  81 FB                      LOADL_near             $FB
  $959C  51                         LOADR_qimm   ; inline operand = 1
  $959D  BE                         URSHIFT
  $959E  B3                         PUSHL
  $959F  87 FB                      PUSH_near              $FB
  $95A1  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $95A5  B4                         POPR
  $95A6  BB                         ADD
  $95A7  85 FB                      STORE_near             $FB
  $95A9  81 FB                      LOADL_near             $FB
  $95AB  85 F7                      STORE_near             $F7
  $95AD  81 FD                      LOADL_near             $FD
  $95AF  7A                         ADD_qimm   ; inline operand = 10
  $95B0  B0                         DEREF
  $95B1  83 F7                      LOADR_near             $F7
  $95B3  C6                         UCMPLT
  $95B4  D8 E4 95                   JUMPF_abs              $95E4
  $95B7  81 FD                      LOADL_near             $FD
  $95B9  7A                         ADD_qimm   ; inline operand = 10
  $95BA  B0                         DEREF
  $95BB  B3                         PUSHL
  $95BC  81 F7                      LOADL_near             $F7
  $95BE  B4                         POPR
  $95BF  BC                         SUB
  $95C0  5A                         LOADR_qimm   ; inline operand = 10
  $95C1  B8                         UDIV
  $95C2  B3                         PUSHL
  $95C3  87 FD                      PUSH_near              $FD
  $95C5  E9 43 94 04                CALL_abs_imm1          $9443 (reduce_province_troops) {bytecode}, $04
  $95C9  81 FD                      LOADL_near             $FD
  $95CB  7A                         ADD_qimm   ; inline operand = 10
  $95CC  B3                         PUSHL
  $95CD  8D 47                      BYTE_PUSH_imm1         +71
  $95CF  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $95D3  8F 1E                      BYTE_ADD_imm1          +30
  $95D5  B3                         PUSHL
  $95D6  87 FD                      PUSH_near              $FD
  $95D8  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $95DC  B3                         PUSHL
  $95DD  E9 A8 D7 04                CALL_abs_imm1          $D7A8 (scale_pct) {native}, $04
  $95E1  D6 00 96                   JUMP_abs               $9600
 >$95E4  87 F7                      PUSH_near              $F7
  $95E6  81 FD                      LOADL_near             $FD
  $95E8  7A                         ADD_qimm   ; inline operand = 10
  $95E9  B4                         POPR
  $95EA  B3                         PUSHL
  $95EB  B0                         DEREF
  $95EC  BC                         SUB
  $95ED  B1                         POPSTORE
  $95EE  81 FD                      LOADL_near             $FD
  $95F0  7A                         ADD_qimm   ; inline operand = 10
  $95F1  B0                         DEREF
  $95F2  8C 30 75                   LOADR_imm2             $7530
  $95F5  C8                         UCMPGT
  $95F6  D8 01 96                   JUMPF_abs              $9601
  $95F9  81 FD                      LOADL_near             $FD
  $95FB  7A                         ADD_qimm   ; inline operand = 10
  $95FC  B3                         PUSHL
  $95FD  8A 30 75                   LOADL_imm2             $7530
 >$9600  B1                         POPSTORE
 >$9601  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9604  D0                         INC
  $9605  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9608  D1                         DEC
  $9609  81 FD                      LOADL_near             $FD
  $960B  8F 19                      BYTE_ADD_imm1          +25
  $960D  85 FD                      STORE_near             $FD
  $960F  8F E7                      BYTE_ADD_imm1          -25
 >$9611  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9614  8B 29                      BYTE_LOADR_imm1        +41
  $9616  C6                         UCMPLT
  $9617  D7 4D 95                   JUMPT_abs              $954D
  $961A  CF                         RETURN

; ============================================================
; sub $961B   (frame_off=-7, body @ $9620)
; ============================================================
  $9620  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $9623  8B 40                      BYTE_LOADR_imm1        +64
  $9625  DA                         AND
  $9626  D8 2A 96                   JUMPF_abs              $962A
  $9629  CF                         RETURN
 >$962A  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $962D  85 FD                      STORE_near             $FD
  $962F  40                         LOADL_qimm   ; inline operand = 0
  $9630  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9633  D6 F2 96                   JUMP_abs               $96F2
 >$9636  87 FD                      PUSH_near              $FD
  $9638  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $963C  D7 43 96                   JUMPT_abs              $9643
  $963F  41                         LOADL_qimm   ; inline operand = 1
  $9640  D6 44 96                   JUMP_abs               $9644
 >$9643  40                         LOADL_qimm   ; inline operand = 0
 >$9644  D7 E2 96                   JUMPT_abs              $96E2
  $9647  81 FD                      LOADL_near             $FD
  $9649  7F                         ADD_qimm   ; inline operand = 15
  $964A  D3                         BYTE_DEREF
  $964B  8C FF 00                   LOADR_imm2             $00FF
  $964E  C1                         CMPNE
  $964F  D8 56 96                   JUMPF_abs              $9656
  $9652  41                         LOADL_qimm   ; inline operand = 1
  $9653  D6 57 96                   JUMP_abs               $9657
 >$9656  40                         LOADL_qimm   ; inline operand = 0
 >$9657  D7 E2 96                   JUMPT_abs              $96E2
  $965A  8D 64                      BYTE_PUSH_imm1         +100
  $965C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9660  B3                         PUSHL
  $9661  87 FD                      PUSH_near              $FD
  $9663  E9 ED 94 02                CALL_abs_imm1          $94ED (calc_food_income) {bytecode}, $02
  $9667  B4                         POPR
  $9668  BB                         ADD
  $9669  85 FB                      STORE_near             $FB
  $966B  6A                         PUSH_qimm   ; inline operand = 10
  $966C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9670  B3                         PUSHL
  $9671  81 FD                      LOADL_near             $FD
  $9673  8F 15                      BYTE_ADD_imm1          +21
  $9675  B3                         PUSHL
  $9676  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $967A  87 FB                      PUSH_near              $FB
  $967C  81 FD                      LOADL_near             $FD
  $967E  78                         ADD_qimm   ; inline operand = 8
  $967F  B4                         POPR
  $9680  B3                         PUSHL
  $9681  B0                         DEREF
  $9682  BB                         ADD
  $9683  B1                         POPSTORE
  $9684  87 FD                      PUSH_near              $FD
  $9686  E9 F0 D8 02                CALL_abs_imm1          $D8F0 (province_total_troops) {native}, $02
  $968A  85 F9                      STORE_near             $F9
  $968C  81 F9                      LOADL_near             $F9
  $968E  51                         LOADR_qimm   ; inline operand = 1
  $968F  BE                         URSHIFT
  $9690  B3                         PUSHL
  $9691  87 F9                      PUSH_near              $F9
  $9693  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9697  B4                         POPR
  $9698  BB                         ADD
  $9699  85 F9                      STORE_near             $F9
  $969B  81 FD                      LOADL_near             $FD
  $969D  78                         ADD_qimm   ; inline operand = 8
  $969E  B0                         DEREF
  $969F  83 F9                      LOADR_near             $F9
  $96A1  C6                         UCMPLT
  $96A2  D8 C5 96                   JUMPF_abs              $96C5
  $96A5  81 FD                      LOADL_near             $FD
  $96A7  78                         ADD_qimm   ; inline operand = 8
  $96A8  B0                         DEREF
  $96A9  B3                         PUSHL
  $96AA  81 F9                      LOADL_near             $F9
  $96AC  B4                         POPR
  $96AD  BC                         SUB
  $96AE  8B 14                      BYTE_LOADR_imm1        +20
  $96B0  B8                         UDIV
  $96B1  B3                         PUSHL
  $96B2  87 FD                      PUSH_near              $FD
  $96B4  E9 43 94 04                CALL_abs_imm1          $9443 (reduce_province_troops) {bytecode}, $04
  $96B8  81 FD                      LOADL_near             $FD
  $96BA  78                         ADD_qimm   ; inline operand = 8
  $96BB  B3                         PUSHL
  $96BC  87 F9                      PUSH_near              $F9
  $96BE  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $96C2  D6 E1 96                   JUMP_abs               $96E1
 >$96C5  87 F9                      PUSH_near              $F9
  $96C7  81 FD                      LOADL_near             $FD
  $96C9  78                         ADD_qimm   ; inline operand = 8
  $96CA  B4                         POPR
  $96CB  B3                         PUSHL
  $96CC  B0                         DEREF
  $96CD  BC                         SUB
  $96CE  B1                         POPSTORE
  $96CF  81 FD                      LOADL_near             $FD
  $96D1  78                         ADD_qimm   ; inline operand = 8
  $96D2  B0                         DEREF
  $96D3  8C 30 75                   LOADR_imm2             $7530
  $96D6  C8                         UCMPGT
  $96D7  D8 E2 96                   JUMPF_abs              $96E2
  $96DA  81 FD                      LOADL_near             $FD
  $96DC  78                         ADD_qimm   ; inline operand = 8
  $96DD  B3                         PUSHL
  $96DE  8A 30 75                   LOADL_imm2             $7530
 >$96E1  B1                         POPSTORE
 >$96E2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $96E5  D0                         INC
  $96E6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $96E9  D1                         DEC
  $96EA  81 FD                      LOADL_near             $FD
  $96EC  8F 19                      BYTE_ADD_imm1          +25
  $96EE  85 FD                      STORE_near             $FD
  $96F0  8F E7                      BYTE_ADD_imm1          -25
 >$96F2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $96F5  8B 29                      BYTE_LOADR_imm1        +41
  $96F7  C6                         UCMPLT
  $96F8  D7 36 96                   JUMPT_abs              $9636
  $96FB  CF                         RETURN

; ============================================================
; sub $96FC   (frame_off=-21, body @ $9701)
; ============================================================
  $9701  60                         PUSH_qimm   ; inline operand = 0
  $9702  8D 15                      BYTE_PUSH_imm1         +21
  $9704  DE EB FF                   LEAL_far               $FFEB
  $9707  B3                         PUSHL
  $9708  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $970C  8E FF 00                   PUSH_imm2              $00FF
  $970F  65                         PUSH_qimm   ; inline operand = 5
  $9710  DE F2 FF                   LEAL_far               $FFF2
  $9713  B3                         PUSHL
  $9714  E9 95 F3 06                CALL_abs_imm1          $F395 (memset) {native}, $06
  $9718  63                         PUSH_qimm   ; inline operand = 3
  $9719  DE EF FF                   LEAL_far               $FFEF
  $971C  B3                         PUSHL
  $971D  0D                         LOADL_quick   ; inline operand = 13
  $971E  53                         LOADR_qimm   ; inline operand = 3
  $971F  B5                         MULT
  $9720  8C A4 B4                   LOADR_imm2             $B4A4
  $9723  BB                         ADD
  $9724  B3                         PUSHL
  $9725  8E F9 00                   PUSH_imm2              $00F9
  $9728  62                         PUSH_qimm   ; inline operand = 2
  $9729  E9 FE DC 0A                CALL_abs_imm1          $DCFE (read_banked_data) {native}, $0A
  $972D  0D                         LOADL_quick   ; inline operand = 13
  $972E  2B                         STORE_quick   ; inline operand = 11
  $972F  8D 15                      BYTE_PUSH_imm1         +21
  $9731  3C                         PUSH_quick   ; inline operand = 12
  $9732  DE EB FF                   LEAL_far               $FFEB
  $9735  B3                         PUSHL
  $9736  E9 B8 F3 06                CALL_abs_imm1          $F3B8 (memcpy3) {native}, $06
  $973A  CF                         RETURN

; ============================================================
; sub $973B   (frame_off=-6, body @ $9740)
; ============================================================
  $9740  A5 45 78                   BYTE_LOADL_abs         $7845 (option_flags)
  $9743  8B 40                      BYTE_LOADR_imm1        +64
  $9745  DA                         AND
  $9746  D8 4A 97                   JUMPF_abs              $974A
  $9749  CF                         RETURN
 >$974A  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $974D  2A                         STORE_quick   ; inline operand = 10
  $974E  40                         LOADL_qimm   ; inline operand = 0
  $974F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9752  D6 CB 97                   JUMP_abs               $97CB
 >$9755  0A                         LOADL_quick   ; inline operand = 10
  $9756  8F 11                      BYTE_ADD_imm1          +17
  $9758  D3                         BYTE_DEREF
  $9759  8B 30                      BYTE_LOADR_imm1        +48
  $975B  DA                         AND
  $975C  54                         LOADR_qimm   ; inline operand = 4
  $975D  BE                         URSHIFT
  $975E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $9761  8E CF 00                   PUSH_imm2              $00CF
  $9764  0A                         LOADL_quick   ; inline operand = 10
  $9765  8F 11                      BYTE_ADD_imm1          +17
  $9767  B4                         POPR
  $9768  B3                         PUSHL
  $9769  D3                         BYTE_DEREF
  $976A  DA                         AND
  $976B  D4                         BYTE_POPSTORE
  $976C  61                         PUSH_qimm   ; inline operand = 1
  $976D  DE FE FF                   LEAL_far               $FFFE
  $9770  B3                         PUSHL
  $9771  E9 3B D8 04                CALL_abs_imm1          $D83B (sub_byte_floored) {native}, $04
  $9775  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $9778  54                         LOADR_qimm   ; inline operand = 4
  $9779  BD                         LSHIFT
  $977A  8B 30                      BYTE_LOADR_imm1        +48
  $977C  DA                         AND
  $977D  B3                         PUSHL
  $977E  0A                         LOADL_quick   ; inline operand = 10
  $977F  8F 11                      BYTE_ADD_imm1          +17
  $9781  B4                         POPR
  $9782  B3                         PUSHL
  $9783  D3                         BYTE_DEREF
  $9784  DB                         OR
  $9785  D4                         BYTE_POPSTORE
  $9786  8E 30 75                   PUSH_imm2              $7530
  $9789  8D 14                      BYTE_PUSH_imm1         +20
  $978B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $978F  B3                         PUSHL
  $9790  0A                         LOADL_quick   ; inline operand = 10
  $9791  7C                         ADD_qimm   ; inline operand = 12
  $9792  B0                         DEREF
  $9793  B3                         PUSHL
  $9794  E9 D1 D5 02                CALL_abs_imm1          $D5D1 (isqrt) {native}, $02
  $9798  53                         LOADR_qimm   ; inline operand = 3
  $9799  B5                         MULT
  $979A  B4                         POPR
  $979B  BB                         ADD
  $979C  8F 32                      BYTE_ADD_imm1          +50
  $979E  B3                         PUSHL
  $979F  0A                         LOADL_quick   ; inline operand = 10
  $97A0  7C                         ADD_qimm   ; inline operand = 12
  $97A1  B3                         PUSHL
  $97A2  E9 F8 D7 06                CALL_abs_imm1          $D7F8 (add_word_capped) {native}, $06
  $97A6  0A                         LOADL_quick   ; inline operand = 10
  $97A7  72                         ADD_qimm   ; inline operand = 2
  $97A8  D6 B7 97                   JUMP_abs               $97B7
 >$97AB  8E FF 00                   PUSH_imm2              $00FF
  $97AE  61                         PUSH_qimm   ; inline operand = 1
  $97AF  09                         LOADL_quick   ; inline operand = 9
  $97B0  79                         ADD_qimm   ; inline operand = 9
  $97B1  B3                         PUSHL
  $97B2  E9 02 D8 06                CALL_abs_imm1          $D802 (add_byte_capped) {native}, $06
  $97B6  09                         LOADL_quick   ; inline operand = 9
 >$97B7  B0                         DEREF
  $97B8  29                         STORE_quick   ; inline operand = 9
  $97B9  09                         LOADL_quick   ; inline operand = 9
  $97BA  D7 AB 97                   JUMPT_abs              $97AB
  $97BD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $97C0  D0                         INC
  $97C1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $97C4  D1                         DEC
  $97C5  0A                         LOADL_quick   ; inline operand = 10
  $97C6  8F 19                      BYTE_ADD_imm1          +25
  $97C8  2A                         STORE_quick   ; inline operand = 10
  $97C9  8F E7                      BYTE_ADD_imm1          -25
 >$97CB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $97CE  8B 29                      BYTE_LOADR_imm1        +41
  $97D0  C6                         UCMPLT
  $97D1  D7 55 97                   JUMPT_abs              $9755
  $97D4  CF                         RETURN

; ============================================================
; sub $97D5   (frame_off=-4, body @ $97DA)
; ============================================================
  $97DA  3D                         PUSH_quick   ; inline operand = 13
  $97DB  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $97DF  2B                         STORE_quick   ; inline operand = 11
  $97E0  3B                         PUSH_quick   ; inline operand = 11
  $97E1  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $97E5  D8 42 98                   JUMPF_abs              $9842
  $97E8  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $97EB  0C                         LOADL_quick   ; inline operand = 12
  $97EC  72                         ADD_qimm   ; inline operand = 2
  $97ED  B0                         DEREF
  $97EE  1D                         LOADR_quick   ; inline operand = 13
  $97EF  C0                         CMPEQ
  $97F0  D8 F9 97                   JUMPF_abs              $97F9
  $97F3  8A 2D AA                   LOADL_imm2             $AA2D
  $97F6  D6 FC 97                   JUMP_abs               $97FC
 >$97F9  8A 36 AA                   LOADL_imm2             $AA36
 >$97FC  B3                         PUSHL
  $97FD  0C                         LOADL_quick   ; inline operand = 12
  $97FE  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9801  BC                         SUB
  $9802  8B 19                      BYTE_LOADR_imm1        +25
  $9804  B8                         UDIV
  $9805  D0                         INC
  $9806  B3                         PUSHL
  $9807  60                         PUSH_qimm   ; inline operand = 0
  $9808  0B                         LOADL_quick   ; inline operand = 11
  $9809  B0                         DEREF
  $980A  B3                         PUSHL
  $980B  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $980F  B3                         PUSHL
  $9810  8E 0E AA                   PUSH_imm2              $AA0E
  $9813  E9 9D C6 08                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $08
  $9817  60                         PUSH_qimm   ; inline operand = 0
  $9818  3D                         PUSH_quick   ; inline operand = 13
  $9819  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $981D  B3                         PUSHL
  $981E  8E 3E AA                   PUSH_imm2              $AA3E (msg_has_died_c0)
  $9821  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9825  61                         PUSH_qimm   ; inline operand = 1
  $9826  3D                         PUSH_quick   ; inline operand = 13
  $9827  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $982B  B3                         PUSHL
  $982C  8D 15                      BYTE_PUSH_imm1         +21
  $982E  62                         PUSH_qimm   ; inline operand = 2
  $982F  8E 4E A2                   PUSH_imm2              $A24E
  $9832  8E E0 00                   PUSH_imm2              $00E0
  $9835  62                         PUSH_qimm   ; inline operand = 2
  $9836  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $983A  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $983D  6A                         PUSH_qimm   ; inline operand = 10
  $983E  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
 >$9842  3D                         PUSH_quick   ; inline operand = 13
  $9843  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $9847  51                         LOADR_qimm   ; inline operand = 1
  $9848  C0                         CMPEQ
  $9849  A2 FD FF                   BYTE_STORE_far         $FFFD
  $984C  0B                         LOADL_quick   ; inline operand = 11
  $984D  74                         ADD_qimm   ; inline operand = 4
  $984E  B0                         DEREF
  $984F  1D                         LOADR_quick   ; inline operand = 13
  $9850  C0                         CMPEQ
  $9851  D8 59 98                   JUMPF_abs              $9859
  $9854  0B                         LOADL_quick   ; inline operand = 11
  $9855  74                         ADD_qimm   ; inline operand = 4
  $9856  B3                         PUSHL
  $9857  40                         LOADL_qimm   ; inline operand = 0
  $9858  B1                         POPSTORE
 >$9859  3D                         PUSH_quick   ; inline operand = 13
  $985A  3C                         PUSH_quick   ; inline operand = 12
  $985B  8E C1 AA                   PUSH_imm2              $AAC1
  $985E  8E E0 00                   PUSH_imm2              $00E0
  $9861  62                         PUSH_qimm   ; inline operand = 2
  $9862  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9866  3D                         PUSH_quick   ; inline operand = 13
  $9867  8E AB AA                   PUSH_imm2              $AAAB
  $986A  8E E0 00                   PUSH_imm2              $00E0
  $986D  62                         PUSH_qimm   ; inline operand = 2
  $986E  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9872  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9875  D8 C9 98                   JUMPF_abs              $98C9
  $9878  0C                         LOADL_quick   ; inline operand = 12
  $9879  72                         ADD_qimm   ; inline operand = 2
  $987A  B0                         DEREF
  $987B  D7 BD 98                   JUMPT_abs              $98BD
  $987E  3C                         PUSH_quick   ; inline operand = 12
  $987F  8E 9D A9                   PUSH_imm2              $A99D
  $9882  8E E0 00                   PUSH_imm2              $00E0
  $9885  62                         PUSH_qimm   ; inline operand = 2
  $9886  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $988A  3C                         PUSH_quick   ; inline operand = 12
  $988B  8E 2C A4                   PUSH_imm2              $A42C
  $988E  8E E0 00                   PUSH_imm2              $00E0
  $9891  62                         PUSH_qimm   ; inline operand = 2
  $9892  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9896  3B                         PUSH_quick   ; inline operand = 11
  $9897  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $989B  D8 C9 98                   JUMPF_abs              $98C9
  $989E  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $98A1  0C                         LOADL_quick   ; inline operand = 12
  $98A2  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $98A5  BC                         SUB
  $98A6  8B 19                      BYTE_LOADR_imm1        +25
  $98A8  B8                         UDIV
  $98A9  D0                         INC
  $98AA  B3                         PUSHL
  $98AB  8E 4E AA                   PUSH_imm2              $AA4E
  $98AE  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $98B2  AC 91 D1                   CALL_abs               $D191 (sfx_confirm) {bytecode}
  $98B5  6A                         PUSH_qimm   ; inline operand = 10
  $98B6  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $98BA  D6 C9 98                   JUMP_abs               $98C9
 >$98BD  3C                         PUSH_quick   ; inline operand = 12
  $98BE  8E 58 B7                   PUSH_imm2              $B758
  $98C1  8E E0 00                   PUSH_imm2              $00E0
  $98C4  62                         PUSH_qimm   ; inline operand = 2
  $98C5  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$98C9  CF                         RETURN

; ============================================================
; sub $98CA   (frame_off=+0, body @ $98CF)
; ============================================================
  $98CF  3C                         PUSH_quick   ; inline operand = 12
  $98D0  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $98D4  D7 E9 98                   JUMPT_abs              $98E9
  $98D7  3C                         PUSH_quick   ; inline operand = 12
  $98D8  8E 7B B6                   PUSH_imm2              $B67B
  $98DB  8E E0 00                   PUSH_imm2              $00E0
  $98DE  62                         PUSH_qimm   ; inline operand = 2
  $98DF  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $98E3  8B 5A                      BYTE_LOADR_imm1        +90
  $98E5  C9                         UCMPGE
  $98E6  D8 34 99                   JUMPF_abs              $9934
 >$98E9  A5 29 7D                   BYTE_LOADL_abs         $7D29
  $98EC  D7 FF 98                   JUMPT_abs              $98FF
  $98EF  41                         LOADL_qimm   ; inline operand = 1
  $98F0  A9 29 7D                   BYTE_STORE_abs         $7D29
  $98F3  66                         PUSH_qimm   ; inline operand = 6
  $98F4  8E 3C BA                   PUSH_imm2              $BA3C
  $98F7  8E E0 00                   PUSH_imm2              $00E0
  $98FA  62                         PUSH_qimm   ; inline operand = 2
  $98FB  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
 >$98FF  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9902  8E 6D AA                   PUSH_imm2              $AA6D (msg_c1_a_star_has_fallen)
  $9905  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $9909  6A                         PUSH_qimm   ; inline operand = 10
  $990A  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
  $990E  60                         PUSH_qimm   ; inline operand = 0
  $990F  3C                         PUSH_quick   ; inline operand = 12
  $9910  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9914  B3                         PUSHL
  $9915  8E 94 AA                   PUSH_imm2              $AA94 (msg_bringing_an_evil_omen_to)
  $9918  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $991C  61                         PUSH_qimm   ; inline operand = 1
  $991D  3C                         PUSH_quick   ; inline operand = 12
  $991E  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9922  B3                         PUSHL
  $9923  8D 15                      BYTE_PUSH_imm1         +21
  $9925  62                         PUSH_qimm   ; inline operand = 2
  $9926  8E 4E A2                   PUSH_imm2              $A24E
  $9929  8E E0 00                   PUSH_imm2              $00E0
  $992C  62                         PUSH_qimm   ; inline operand = 2
  $992D  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9931  AC 70 8A                   CALL_abs               $8A70 (play_alert_sfx) {bytecode}
 >$9934  CF                         RETURN

; ============================================================
; sub $9935   (frame_off=-3, body @ $993A)
; ============================================================
  $993A  61                         PUSH_qimm   ; inline operand = 1
  $993B  3C                         PUSH_quick   ; inline operand = 12
  $993C  E9 C1 C0 04                CALL_abs_imm1          $C0C1 (get_entity_namefield_b847) {bytecode}, $04
  $9940  B3                         PUSHL
  $9941  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $9944  B4                         POPR
  $9945  BC                         SUB
  $9946  D0                         INC
  $9947  A2 FD FF                   BYTE_STORE_far         $FFFD
  $994A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $994D  8B 41                      BYTE_LOADR_imm1        +65
  $994F  C8                         UCMPGT
  $9950  D8 82 99                   JUMPF_abs              $9982
  $9953  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9956  8F BF                      BYTE_ADD_imm1          -65
  $9958  D2                         LSHIFT1
  $9959  B3                         PUSHL
  $995A  8D 64                      BYTE_PUSH_imm1         +100
  $995C  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9960  B4                         POPR
  $9961  C6                         UCMPLT
  $9962  D8 69 99                   JUMPF_abs              $9969
  $9965  41                         LOADL_qimm   ; inline operand = 1
  $9966  D6 6A 99                   JUMP_abs               $996A
 >$9969  40                         LOADL_qimm   ; inline operand = 0
 >$996A  D8 82 99                   JUMPF_abs              $9982
  $996D  8D 10                      BYTE_PUSH_imm1         +16
  $996F  0C                         LOADL_quick   ; inline operand = 12
  $9970  72                         ADD_qimm   ; inline operand = 2
  $9971  B4                         POPR
  $9972  B3                         PUSHL
  $9973  D3                         BYTE_DEREF
  $9974  DB                         OR
  $9975  D4                         BYTE_POPSTORE
  $9976  A0 0D 00                   BYTE_LOADL_far         $000D
  $9979  D8 81 99                   JUMPF_abs              $9981
  $997C  3C                         PUSH_quick   ; inline operand = 12
  $997D  E9 CA 98 02                CALL_abs_imm1          $98CA (announce_officer_event) {bytecode}, $02
 >$9981  CF                         RETURN
 >$9982  61                         PUSH_qimm   ; inline operand = 1
  $9983  3C                         PUSH_quick   ; inline operand = 12
  $9984  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9988  D1                         DEC
  $9989  2B                         STORE_quick   ; inline operand = 11
  $998A  0B                         LOADL_quick   ; inline operand = 11
  $998B  59                         LOADR_qimm   ; inline operand = 9
  $998C  C6                         UCMPLT
  $998D  D8 C6 99                   JUMPF_abs              $99C6
  $9990  0B                         LOADL_quick   ; inline operand = 11
  $9991  D2                         LSHIFT1
  $9992  8C B6 AA                   LOADR_imm2             $AAB6
  $9995  BB                         ADD
  $9996  B0                         DEREF
  $9997  A6 06 60                   LOADR_abs              $6006 (cur_year)
  $999A  C7                         UCMPLE
  $999B  D8 C6 99                   JUMPF_abs              $99C6
  $999E  8D 64                      BYTE_PUSH_imm1         +100
  $99A0  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $99A4  8B 32                      BYTE_LOADR_imm1        +50
  $99A6  C6                         UCMPLT
  $99A7  D8 AE 99                   JUMPF_abs              $99AE
  $99AA  41                         LOADL_qimm   ; inline operand = 1
  $99AB  D6 AF 99                   JUMP_abs               $99AF
 >$99AE  40                         LOADL_qimm   ; inline operand = 0
 >$99AF  D8 C6 99                   JUMPF_abs              $99C6
  $99B2  A0 0D 00                   BYTE_LOADL_far         $000D
  $99B5  D8 BD 99                   JUMPF_abs              $99BD
  $99B8  3C                         PUSH_quick   ; inline operand = 12
  $99B9  E9 CA 98 02                CALL_abs_imm1          $98CA (announce_officer_event) {bytecode}, $02
 >$99BD  8D 10                      BYTE_PUSH_imm1         +16
  $99BF  0C                         LOADL_quick   ; inline operand = 12
  $99C0  72                         ADD_qimm   ; inline operand = 2
  $99C1  B4                         POPR
  $99C2  B3                         PUSHL
  $99C3  D3                         BYTE_DEREF
  $99C4  DB                         OR
  $99C5  D4                         BYTE_POPSTORE
 >$99C6  CF                         RETURN

; ============================================================
; sub $99C7   (frame_off=-5, body @ $99CC)
; ============================================================
  $99CC  3C                         PUSH_quick   ; inline operand = 12
  $99CD  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $99D1  85 FB                      STORE_near             $FB
  $99D3  40                         LOADL_qimm   ; inline operand = 0
  $99D4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $99D7  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $99DA  85 FD                      STORE_near             $FD
  $99DC  D6 42 9A                   JUMP_abs               $9A42
 >$99DF  81 FD                      LOADL_near             $FD
  $99E1  7F                         ADD_qimm   ; inline operand = 15
  $99E2  D3                         BYTE_DEREF
  $99E3  8C FF 00                   LOADR_imm2             $00FF
  $99E6  C1                         CMPNE
  $99E7  D8 EE 99                   JUMPF_abs              $99EE
  $99EA  41                         LOADL_qimm   ; inline operand = 1
  $99EB  D6 EF 99                   JUMP_abs               $99EF
 >$99EE  40                         LOADL_qimm   ; inline operand = 0
 >$99EF  D8 32 9A                   JUMPF_abs              $9A32
  $99F2  87 FD                      PUSH_near              $FD
  $99F4  E9 BA D8 02                CALL_abs_imm1          $D8BA (get_province_owner) {native}, $02
  $99F8  83 FB                      LOADR_near             $FB
  $99FA  C1                         CMPNE
  $99FB  D8 32 9A                   JUMPF_abs              $9A32
  $99FE  81 FB                      LOADL_near             $FB
  $9A00  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $9A03  BC                         SUB
  $9A04  8B 22                      BYTE_LOADR_imm1        +34
  $9A06  B8                         UDIV
  $9A07  B3                         PUSHL
  $9A08  81 FD                      LOADL_near             $FD
  $9A0A  7F                         ADD_qimm   ; inline operand = 15
  $9A0B  D3                         BYTE_DEREF
  $9A0C  B4                         POPR
  $9A0D  C1                         CMPNE
  $9A0E  D8 32 9A                   JUMPF_abs              $9A32
  $9A11  87 FD                      PUSH_near              $FD
  $9A13  8E 90 A6                   PUSH_imm2              $A690
  $9A16  8E E0 00                   PUSH_imm2              $00E0
  $9A19  62                         PUSH_qimm   ; inline operand = 2
  $9A1A  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9A1E  A4 FE 7B                   LOADL_abs              $7BFE
  $9A21  83 FB                      LOADR_near             $FB
  $9A23  C0                         CMPEQ
  $9A24  D7 30 9A                   JUMPT_abs              $9A30
  $9A27  A4 10 7C                   LOADL_abs              $7C10
  $9A2A  83 FB                      LOADR_near             $FB
  $9A2C  C0                         CMPEQ
  $9A2D  D8 32 9A                   JUMPF_abs              $9A32
 >$9A30  41                         LOADL_qimm   ; inline operand = 1
  $9A31  CF                         RETURN
 >$9A32  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9A35  D0                         INC
  $9A36  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9A39  D1                         DEC
  $9A3A  81 FD                      LOADL_near             $FD
  $9A3C  8F 19                      BYTE_ADD_imm1          +25
  $9A3E  85 FD                      STORE_near             $FD
  $9A40  8F E7                      BYTE_ADD_imm1          -25
 >$9A42  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9A45  8B 29                      BYTE_LOADR_imm1        +41
  $9A47  C6                         UCMPLT
  $9A48  D7 DF 99                   JUMPT_abs              $99DF
  $9A4B  40                         LOADL_qimm   ; inline operand = 0
  $9A4C  CF                         RETURN

; ============================================================
; sub $9A4D   (frame_off=+0, body @ $9A52)
; ============================================================
  $9A52  0D                         LOADL_quick   ; inline operand = 13
  $9A53  72                         ADD_qimm   ; inline operand = 2
  $9A54  D3                         BYTE_DEREF
  $9A55  8B 10                      BYTE_LOADR_imm1        +16
  $9A57  DA                         AND
  $9A58  D8 97 9A                   JUMPF_abs              $9A97
  $9A5B  3D                         PUSH_quick   ; inline operand = 13
  $9A5C  E9 B3 D5 02                CALL_abs_imm1          $D5B3 (is_list_head) {bytecode}, $02
  $9A60  D8 85 9A                   JUMPF_abs              $9A85
  $9A63  3D                         PUSH_quick   ; inline operand = 13
  $9A64  E9 C7 99 02                CALL_abs_imm1          $99C7 (has_province_heir) {bytecode}, $02
  $9A68  D8 6D 9A                   JUMPF_abs              $9A6D
  $9A6B  40                         LOADL_qimm   ; inline operand = 0
  $9A6C  CF                         RETURN
 >$9A6D  8E EF 00                   PUSH_imm2              $00EF
  $9A70  0D                         LOADL_quick   ; inline operand = 13
  $9A71  72                         ADD_qimm   ; inline operand = 2
  $9A72  B4                         POPR
  $9A73  B3                         PUSHL
  $9A74  D3                         BYTE_DEREF
  $9A75  DA                         AND
  $9A76  D4                         BYTE_POPSTORE
  $9A77  3D                         PUSH_quick   ; inline operand = 13
  $9A78  8E D5 A6                   PUSH_imm2              $A6D5
  $9A7B  8E E0 00                   PUSH_imm2              $00E0
  $9A7E  62                         PUSH_qimm   ; inline operand = 2
  $9A7F  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9A83  41                         LOADL_qimm   ; inline operand = 1
  $9A84  CF                         RETURN
 >$9A85  8E EF 00                   PUSH_imm2              $00EF
  $9A88  0D                         LOADL_quick   ; inline operand = 13
  $9A89  72                         ADD_qimm   ; inline operand = 2
  $9A8A  B4                         POPR
  $9A8B  B3                         PUSHL
  $9A8C  D3                         BYTE_DEREF
  $9A8D  DA                         AND
  $9A8E  D4                         BYTE_POPSTORE
  $9A8F  3D                         PUSH_quick   ; inline operand = 13
  $9A90  3C                         PUSH_quick   ; inline operand = 12
  $9A91  E9 D5 97 04                CALL_abs_imm1          $97D5 (officer_dies) {bytecode}, $04
  $9A95  40                         LOADL_qimm   ; inline operand = 0
  $9A96  CF                         RETURN
 >$9A97  61                         PUSH_qimm   ; inline operand = 1
  $9A98  3D                         PUSH_quick   ; inline operand = 13
  $9A99  E9 35 99 04                CALL_abs_imm1          $9935 (check_officer_death) {bytecode}, $04
  $9A9D  40                         LOADL_qimm   ; inline operand = 0
  $9A9E  CF                         RETURN

; ============================================================
; sub $9A9F   (frame_off=-7, body @ $9AA4)
; ============================================================
  $9AA4  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $9AA7  85 FD                      STORE_near             $FD
  $9AA9  40                         LOADL_qimm   ; inline operand = 0
  $9AAA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9AAD  D6 43 9B                   JUMP_abs               $9B43
 >$9AB0  81 FD                      LOADL_near             $FD
  $9AB2  74                         ADD_qimm   ; inline operand = 4
  $9AB3  B0                         DEREF
  $9AB4  D6 EE 9A                   JUMP_abs               $9AEE
 >$9AB7  81 FB                      LOADL_near             $FB
  $9AB9  B0                         DEREF
  $9ABA  85 F9                      STORE_near             $F9
  $9ABC  81 FB                      LOADL_near             $FB
  $9ABE  72                         ADD_qimm   ; inline operand = 2
  $9ABF  D3                         BYTE_DEREF
  $9AC0  8B 10                      BYTE_LOADR_imm1        +16
  $9AC2  DA                         AND
  $9AC3  D8 E5 9A                   JUMPF_abs              $9AE5
  $9AC6  87 FB                      PUSH_near              $FB
  $9AC8  87 FD                      PUSH_near              $FD
  $9ACA  8E 70 A6                   PUSH_imm2              $A670
  $9ACD  8E E0 00                   PUSH_imm2              $00E0
  $9AD0  62                         PUSH_qimm   ; inline operand = 2
  $9AD1  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9AD5  87 FB                      PUSH_near              $FB
  $9AD7  8E AB AA                   PUSH_imm2              $AAAB
  $9ADA  8E E0 00                   PUSH_imm2              $00E0
  $9ADD  62                         PUSH_qimm   ; inline operand = 2
  $9ADE  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9AE2  D6 EC 9A                   JUMP_abs               $9AEC
 >$9AE5  60                         PUSH_qimm   ; inline operand = 0
  $9AE6  87 FB                      PUSH_near              $FB
  $9AE8  E9 35 99 04                CALL_abs_imm1          $9935 (check_officer_death) {bytecode}, $04
 >$9AEC  81 F9                      LOADL_near             $F9
 >$9AEE  85 FB                      STORE_near             $FB
  $9AF0  81 FB                      LOADL_near             $FB
  $9AF2  D7 B7 9A                   JUMPT_abs              $9AB7
  $9AF5  81 FD                      LOADL_near             $FD
  $9AF7  76                         ADD_qimm   ; inline operand = 6
  $9AF8  B0                         DEREF
  $9AF9  D6 2C 9B                   JUMP_abs               $9B2C
 >$9AFC  81 FB                      LOADL_near             $FB
  $9AFE  B0                         DEREF
  $9AFF  85 F9                      STORE_near             $F9
  $9B01  81 FB                      LOADL_near             $FB
  $9B03  72                         ADD_qimm   ; inline operand = 2
  $9B04  D3                         BYTE_DEREF
  $9B05  8B 10                      BYTE_LOADR_imm1        +16
  $9B07  DA                         AND
  $9B08  D8 23 9B                   JUMPF_abs              $9B23
  $9B0B  87 FB                      PUSH_near              $FB
  $9B0D  87 FD                      PUSH_near              $FD
  $9B0F  E9 09 81 04                CALL_abs_imm1          $8109 (relink_rice_record) {bytecode}, $04
  $9B13  87 FB                      PUSH_near              $FB
  $9B15  8E AB AA                   PUSH_imm2              $AAAB
  $9B18  8E E0 00                   PUSH_imm2              $00E0
  $9B1B  62                         PUSH_qimm   ; inline operand = 2
  $9B1C  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9B20  D6 2A 9B                   JUMP_abs               $9B2A
 >$9B23  60                         PUSH_qimm   ; inline operand = 0
  $9B24  87 FB                      PUSH_near              $FB
  $9B26  E9 35 99 04                CALL_abs_imm1          $9935 (check_officer_death) {bytecode}, $04
 >$9B2A  81 F9                      LOADL_near             $F9
 >$9B2C  85 FB                      STORE_near             $FB
  $9B2E  81 FB                      LOADL_near             $FB
  $9B30  D7 FC 9A                   JUMPT_abs              $9AFC
  $9B33  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9B36  D0                         INC
  $9B37  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9B3A  D1                         DEC
  $9B3B  81 FD                      LOADL_near             $FD
  $9B3D  8F 19                      BYTE_ADD_imm1          +25
  $9B3F  85 FD                      STORE_near             $FD
  $9B41  8F E7                      BYTE_ADD_imm1          -25
 >$9B43  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9B46  8B 29                      BYTE_LOADR_imm1        +41
  $9B48  C6                         UCMPLT
  $9B49  D7 B0 9A                   JUMPT_abs              $9AB0
  $9B4C  CF                         RETURN

; ============================================================
; sub $9B4D   (frame_off=-8, body @ $9B52)
; ============================================================
  $9B52  0C                         LOADL_quick   ; inline operand = 12
  $9B53  72                         ADD_qimm   ; inline operand = 2
  $9B54  B0                         DEREF
  $9B55  D6 90 9B                   JUMP_abs               $9B90
 >$9B58  0B                         LOADL_quick   ; inline operand = 11
  $9B59  B0                         DEREF
  $9B5A  2A                         STORE_quick   ; inline operand = 10
  $9B5B  0B                         LOADL_quick   ; inline operand = 11
  $9B5C  7F                         ADD_qimm   ; inline operand = 15
  $9B5D  D3                         BYTE_DEREF
  $9B5E  8C FF 00                   LOADR_imm2             $00FF
  $9B61  C1                         CMPNE
  $9B62  D8 69 9B                   JUMPF_abs              $9B69
  $9B65  41                         LOADL_qimm   ; inline operand = 1
  $9B66  D6 6A 9B                   JUMP_abs               $9B6A
 >$9B69  40                         LOADL_qimm   ; inline operand = 0
 >$9B6A  D7 8F 9B                   JUMPT_abs              $9B8F
  $9B6D  0B                         LOADL_quick   ; inline operand = 11
  $9B6E  72                         ADD_qimm   ; inline operand = 2
  $9B6F  B0                         DEREF
  $9B70  B0                         DEREF
  $9B71  D6 7E 9B                   JUMP_abs               $9B7E
 >$9B74  09                         LOADL_quick   ; inline operand = 9
  $9B75  B0                         DEREF
  $9B76  28                         STORE_quick   ; inline operand = 8
  $9B77  39                         PUSH_quick   ; inline operand = 9
  $9B78  3B                         PUSH_quick   ; inline operand = 11
  $9B79  E9 4D 9A 04                CALL_abs_imm1          $9A4D (process_officer_annual) {bytecode}, $04
  $9B7D  08                         LOADL_quick   ; inline operand = 8
 >$9B7E  29                         STORE_quick   ; inline operand = 9
  $9B7F  09                         LOADL_quick   ; inline operand = 9
  $9B80  D7 74 9B                   JUMPT_abs              $9B74
  $9B83  0B                         LOADL_quick   ; inline operand = 11
  $9B84  72                         ADD_qimm   ; inline operand = 2
  $9B85  B0                         DEREF
  $9B86  B3                         PUSHL
  $9B87  3B                         PUSH_quick   ; inline operand = 11
  $9B88  E9 4D 9A 04                CALL_abs_imm1          $9A4D (process_officer_annual) {bytecode}, $04
  $9B8C  D7 95 9B                   JUMPT_abs              $9B95
 >$9B8F  0A                         LOADL_quick   ; inline operand = 10
 >$9B90  2B                         STORE_quick   ; inline operand = 11
  $9B91  0B                         LOADL_quick   ; inline operand = 11
  $9B92  D7 58 9B                   JUMPT_abs              $9B58
 >$9B95  CF                         RETURN

; ============================================================
; sub $9B96   (frame_off=-3, body @ $9B9B)
; ============================================================
  $9B9B  40                         LOADL_qimm   ; inline operand = 0
  $9B9C  A9 29 7D                   BYTE_STORE_abs         $7D29
  $9B9F  8A D4 71                   LOADL_imm2             $71D4 (ruler_array)
  $9BA2  2B                         STORE_quick   ; inline operand = 11
  $9BA3  40                         LOADL_qimm   ; inline operand = 0
  $9BA4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9BA7  D6 C2 9B                   JUMP_abs               $9BC2
 >$9BAA  0B                         LOADL_quick   ; inline operand = 11
  $9BAB  B0                         DEREF
  $9BAC  D8 B4 9B                   JUMPF_abs              $9BB4
  $9BAF  3B                         PUSH_quick   ; inline operand = 11
  $9BB0  E9 4D 9B 02                CALL_abs_imm1          $9B4D (process_ruler_officers) {bytecode}, $02
 >$9BB4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9BB7  D0                         INC
  $9BB8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9BBB  D1                         DEC
  $9BBC  0B                         LOADL_quick   ; inline operand = 11
  $9BBD  8F 22                      BYTE_ADD_imm1          +34
  $9BBF  2B                         STORE_quick   ; inline operand = 11
  $9BC0  8F DE                      BYTE_ADD_imm1          -34
 >$9BC2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9BC5  8B 10                      BYTE_LOADR_imm1        +16
  $9BC7  C6                         UCMPLT
  $9BC8  D7 AA 9B                   JUMPT_abs              $9BAA
  $9BCB  AC 9F 9A                   CALL_abs               $9A9F (sweep_free_officers) {bytecode}
  $9BCE  A5 29 7D                   BYTE_LOADL_abs         $7D29
  $9BD1  D8 E8 9B                   JUMPF_abs              $9BE8
  $9BD4  D6 E2 9B                   JUMP_abs               $9BE2
 >$9BD7  8E FD AB                   PUSH_imm2              $ABFD
  $9BDA  8E E0 00                   PUSH_imm2              $00E0
  $9BDD  62                         PUSH_qimm   ; inline operand = 2
  $9BDE  E9 12 F4 06                CALL_abs_imm1          $F412 (call_in_bank) {native}, $06
 >$9BE2  A5 20 79                   BYTE_LOADL_abs         $7920 (open_window_count)
  $9BE5  D7 D7 9B                   JUMPT_abs              $9BD7
 >$9BE8  CF                         RETURN

; ============================================================
; sub $9BE9   (frame_off=-4, body @ $9BEE)
; ============================================================
  $9BEE  0C                         LOADL_quick   ; inline operand = 12
  $9BEF  76                         ADD_qimm   ; inline operand = 6
  $9BF0  B0                         DEREF
  $9BF1  2B                         STORE_quick   ; inline operand = 11
  $9BF2  D7 FB 9B                   JUMPT_abs              $9BFB
  $9BF5  0C                         LOADL_quick   ; inline operand = 12
  $9BF6  76                         ADD_qimm   ; inline operand = 6
  $9BF7  B3                         PUSHL
  $9BF8  D6 09 9C                   JUMP_abs               $9C09
 >$9BFB  3B                         PUSH_quick   ; inline operand = 11
  $9BFC  8E 89 BA                   PUSH_imm2              $BA89
  $9BFF  8E E0 00                   PUSH_imm2              $00E0
  $9C02  62                         PUSH_qimm   ; inline operand = 2
  $9C03  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $9C07  2A                         STORE_quick   ; inline operand = 10
  $9C08  3A                         PUSH_quick   ; inline operand = 10
 >$9C09  0D                         LOADL_quick   ; inline operand = 13
  $9C0A  B1                         POPSTORE
  $9C0B  3D                         PUSH_quick   ; inline operand = 13
  $9C0C  40                         LOADL_qimm   ; inline operand = 0
  $9C0D  B1                         POPSTORE
  $9C0E  CF                         RETURN

; ============================================================
; sub $9C0F   (frame_off=-5, body @ $9C14)
; ============================================================
  $9C14  40                         LOADL_qimm   ; inline operand = 0
  $9C15  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9C18  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $9C1B  85 FD                      STORE_near             $FD
  $9C1D  D6 7E 9C                   JUMP_abs               $9C7E
 >$9C20  81 FD                      LOADL_near             $FD
  $9C22  72                         ADD_qimm   ; inline operand = 2
  $9C23  D6 32 9C                   JUMP_abs               $9C32
 >$9C26  81 FB                      LOADL_near             $FB
  $9C28  1C                         LOADR_quick   ; inline operand = 12
  $9C29  C0                         CMPEQ
  $9C2A  D8 30 9C                   JUMPF_abs              $9C30
  $9C2D  81 FD                      LOADL_near             $FD
  $9C2F  CF                         RETURN
 >$9C30  81 FB                      LOADL_near             $FB
 >$9C32  B0                         DEREF
  $9C33  85 FB                      STORE_near             $FB
  $9C35  81 FB                      LOADL_near             $FB
  $9C37  D7 26 9C                   JUMPT_abs              $9C26
  $9C3A  81 FD                      LOADL_near             $FD
  $9C3C  74                         ADD_qimm   ; inline operand = 4
  $9C3D  D6 4C 9C                   JUMP_abs               $9C4C
 >$9C40  81 FB                      LOADL_near             $FB
  $9C42  1C                         LOADR_quick   ; inline operand = 12
  $9C43  C0                         CMPEQ
  $9C44  D8 4A 9C                   JUMPF_abs              $9C4A
  $9C47  81 FD                      LOADL_near             $FD
  $9C49  CF                         RETURN
 >$9C4A  81 FB                      LOADL_near             $FB
 >$9C4C  B0                         DEREF
  $9C4D  85 FB                      STORE_near             $FB
  $9C4F  81 FB                      LOADL_near             $FB
  $9C51  D7 40 9C                   JUMPT_abs              $9C40
  $9C54  81 FD                      LOADL_near             $FD
  $9C56  76                         ADD_qimm   ; inline operand = 6
  $9C57  D6 66 9C                   JUMP_abs               $9C66
 >$9C5A  81 FB                      LOADL_near             $FB
  $9C5C  1C                         LOADR_quick   ; inline operand = 12
  $9C5D  C0                         CMPEQ
  $9C5E  D8 64 9C                   JUMPF_abs              $9C64
  $9C61  81 FD                      LOADL_near             $FD
  $9C63  CF                         RETURN
 >$9C64  81 FB                      LOADL_near             $FB
 >$9C66  B0                         DEREF
  $9C67  85 FB                      STORE_near             $FB
  $9C69  81 FB                      LOADL_near             $FB
  $9C6B  D7 5A 9C                   JUMPT_abs              $9C5A
  $9C6E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C71  D0                         INC
  $9C72  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9C75  D1                         DEC
  $9C76  81 FD                      LOADL_near             $FD
  $9C78  8F 19                      BYTE_ADD_imm1          +25
  $9C7A  85 FD                      STORE_near             $FD
  $9C7C  8F E7                      BYTE_ADD_imm1          -25
 >$9C7E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9C81  8B 29                      BYTE_LOADR_imm1        +41
  $9C83  C6                         UCMPLT
  $9C84  D7 20 9C                   JUMPT_abs              $9C20
  $9C87  40                         LOADL_qimm   ; inline operand = 0
  $9C88  CF                         RETURN

; ============================================================
; sub $9C89   (frame_off=-8, body @ $9C8E)
; ============================================================
  $9C8E  A5 48 78                   BYTE_LOADL_abs         $7848
  $9C91  2B                         STORE_quick   ; inline operand = 11
  $9C92  8C FF 00                   LOADR_imm2             $00FF
  $9C95  C1                         CMPNE
  $9C96  D8 7A 9D                   JUMPF_abs              $9D7A
  $9C99  3B                         PUSH_quick   ; inline operand = 11
  $9C9A  E9 23 80 02                CALL_abs_imm1          $8023 (find_officer_by_id) {bytecode}, $02
  $9C9E  2A                         STORE_quick   ; inline operand = 10
  $9C9F  0A                         LOADL_quick   ; inline operand = 10
  $9CA0  D8 7A 9D                   JUMPF_abs              $9D7A
  $9CA3  3A                         PUSH_quick   ; inline operand = 10
  $9CA4  E9 0F 9C 02                CALL_abs_imm1          $9C0F (find_officer_province) {bytecode}, $02
  $9CA8  29                         STORE_quick   ; inline operand = 9
  $9CA9  09                         LOADL_quick   ; inline operand = 9
  $9CAA  D8 BF 9C                   JUMPF_abs              $9CBF
  $9CAD  09                         LOADL_quick   ; inline operand = 9
  $9CAE  7F                         ADD_qimm   ; inline operand = 15
  $9CAF  D3                         BYTE_DEREF
  $9CB0  8C FF 00                   LOADR_imm2             $00FF
  $9CB3  C1                         CMPNE
  $9CB4  D8 BB 9C                   JUMPF_abs              $9CBB
  $9CB7  41                         LOADL_qimm   ; inline operand = 1
  $9CB8  D6 BC 9C                   JUMP_abs               $9CBC
 >$9CBB  40                         LOADL_qimm   ; inline operand = 0
 >$9CBC  D8 D5 9C                   JUMPF_abs              $9CD5
 >$9CBF  A4 06 60                   LOADL_abs              $6006 (cur_year)
  $9CC2  8F FD                      BYTE_ADD_imm1          -3
  $9CC4  B3                         PUSHL
  $9CC5  A5 47 78                   BYTE_LOADL_abs         $7847
  $9CC8  B4                         POPR
  $9CC9  C6                         UCMPLT
  $9CCA  D8 D3 9C                   JUMPF_abs              $9CD3
  $9CCD  8A FF 00                   LOADL_imm2             $00FF
  $9CD0  A9 48 78                   BYTE_STORE_abs         $7848
 >$9CD3  40                         LOADL_qimm   ; inline operand = 0
  $9CD4  CF                         RETURN
 >$9CD5  AA 4A 78                   PUSH_abs               $784A
  $9CD8  3C                         PUSH_quick   ; inline operand = 12
  $9CD9  E9 FC 96 04                CALL_abs_imm1          $96FC (init_officer_record) {bytecode}, $04
  $9CDD  0C                         LOADL_quick   ; inline operand = 12
  $9CDE  8F 10                      BYTE_ADD_imm1          +16
  $9CE0  B3                         PUSHL
  $9CE1  89 64                      BYTE_LOADL_imm1        +100
  $9CE3  D4                         BYTE_POPSTORE
  $9CE4  3A                         PUSH_quick   ; inline operand = 10
  $9CE5  E9 11 C3 02                CALL_abs_imm1          $C311 (list_position_status) {bytecode}, $02
  $9CE9  54                         LOADR_qimm   ; inline operand = 4
  $9CEA  C0                         CMPEQ
  $9CEB  D8 FE 9C                   JUMPF_abs              $9CFE
  $9CEE  3C                         PUSH_quick   ; inline operand = 12
  $9CEF  39                         PUSH_quick   ; inline operand = 9
  $9CF0  E9 E9 9B 04                CALL_abs_imm1          $9BE9 (relink_to_rice_list) {bytecode}, $04
  $9CF4  0C                         LOADL_quick   ; inline operand = 12
  $9CF5  77                         ADD_qimm   ; inline operand = 7
  $9CF6  B3                         PUSHL
  $9CF7  8A FF 00                   LOADL_imm2             $00FF
  $9CFA  D4                         BYTE_POPSTORE
  $9CFB  D6 78 9D                   JUMP_abs               $9D78
 >$9CFE  3C                         PUSH_quick   ; inline operand = 12
  $9CFF  39                         PUSH_quick   ; inline operand = 9
  $9D00  8E 33 AA                   PUSH_imm2              $AA33
  $9D03  8E E0 00                   PUSH_imm2              $00E0
  $9D06  62                         PUSH_qimm   ; inline operand = 2
  $9D07  E9 12 F4 0A                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0A
  $9D0B  0C                         LOADL_quick   ; inline operand = 12
  $9D0C  77                         ADD_qimm   ; inline operand = 7
  $9D0D  B3                         PUSHL
  $9D0E  0A                         LOADL_quick   ; inline operand = 10
  $9D0F  77                         ADD_qimm   ; inline operand = 7
  $9D10  D3                         BYTE_DEREF
  $9D11  D4                         BYTE_POPSTORE
  $9D12  0C                         LOADL_quick   ; inline operand = 12
  $9D13  79                         ADD_qimm   ; inline operand = 9
  $9D14  B3                         PUSHL
  $9D15  41                         LOADL_qimm   ; inline operand = 1
  $9D16  D4                         BYTE_POPSTORE
  $9D17  0C                         LOADL_quick   ; inline operand = 12
  $9D18  78                         ADD_qimm   ; inline operand = 8
  $9D19  B3                         PUSHL
  $9D1A  66                         PUSH_qimm   ; inline operand = 6
  $9D1B  E9 C5 D7 02                CALL_abs_imm1          $D7C5 (vm_rng_mod) {native}, $02
  $9D1F  8F 5F                      BYTE_ADD_imm1          +95
  $9D21  D4                         BYTE_POPSTORE
  $9D22  3A                         PUSH_quick   ; inline operand = 10
  $9D23  E9 A3 D8 02                CALL_abs_imm1          $D8A3 (get_officer_liege) {native}, $02
  $9D27  28                         STORE_quick   ; inline operand = 8
  $9D28  B3                         PUSHL
  $9D29  E9 E2 D4 02                CALL_abs_imm1          $D4E2 (is_province_flag_set) {bytecode}, $02
  $9D2D  D8 78 9D                   JUMPF_abs              $9D78
  $9D30  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $9D33  60                         PUSH_qimm   ; inline operand = 0
  $9D34  08                         LOADL_quick   ; inline operand = 8
  $9D35  B0                         DEREF
  $9D36  B3                         PUSHL
  $9D37  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9D3B  B3                         PUSHL
  $9D3C  8E C8 AA                   PUSH_imm2              $AAC8 (msg_c1master)
  $9D3F  E9 9D C6 04                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $04
  $9D43  09                         LOADL_quick   ; inline operand = 9
  $9D44  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9D47  BC                         SUB
  $9D48  8B 19                      BYTE_LOADR_imm1        +25
  $9D4A  B8                         UDIV
  $9D4B  D0                         INC
  $9D4C  B3                         PUSHL
  $9D4D  60                         PUSH_qimm   ; inline operand = 0
  $9D4E  3C                         PUSH_quick   ; inline operand = 12
  $9D4F  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $9D53  B3                         PUSHL
  $9D54  8E D6 AA                   PUSH_imm2              $AAD6 (msg_has_joined_your_followers_in)
  $9D57  E9 8C C6 06                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $06
  $9D5B  61                         PUSH_qimm   ; inline operand = 1
  $9D5C  3C                         PUSH_quick   ; inline operand = 12
  $9D5D  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $9D61  B3                         PUSHL
  $9D62  8D 15                      BYTE_PUSH_imm1         +21
  $9D64  62                         PUSH_qimm   ; inline operand = 2
  $9D65  8E 4E A2                   PUSH_imm2              $A24E
  $9D68  8E E0 00                   PUSH_imm2              $00E0
  $9D6B  62                         PUSH_qimm   ; inline operand = 2
  $9D6C  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $9D70  AC A2 D1                   CALL_abs               $D1A2 (sfx_cancel) {bytecode}
  $9D73  6A                         PUSH_qimm   ; inline operand = 10
  $9D74  E9 43 D1 02                CALL_abs_imm1          $D143 (wait_for_button_x6) {bytecode}, $02
 >$9D78  41                         LOADL_qimm   ; inline operand = 1
  $9D79  CF                         RETURN
 >$9D7A  AA 4A 78                   PUSH_abs               $784A
  $9D7D  3C                         PUSH_quick   ; inline operand = 12
  $9D7E  E9 FC 96 04                CALL_abs_imm1          $96FC (init_officer_record) {bytecode}, $04
  $9D82  A5 49 78                   BYTE_LOADL_abs         $7849
  $9D85  8B 19                      BYTE_LOADR_imm1        +25
  $9D87  B5                         MULT
  $9D88  8C F4 73                   LOADR_imm2             $73F4 (province_array)
  $9D8B  BB                         ADD
  $9D8C  29                         STORE_quick   ; inline operand = 9
  $9D8D  3C                         PUSH_quick   ; inline operand = 12
  $9D8E  39                         PUSH_quick   ; inline operand = 9
  $9D8F  E9 E9 9B 04                CALL_abs_imm1          $9BE9 (relink_to_rice_list) {bytecode}, $04
  $9D93  41                         LOADL_qimm   ; inline operand = 1
  $9D94  CF                         RETURN

; ============================================================
; sub $9D95   (frame_off=-2, body @ $9D9A)
; ============================================================
  $9D9A  A4 4C 78                   LOADL_abs              $784C
  $9D9D  8B FF                      BYTE_LOADR_imm1        -1
  $9D9F  C0                         CMPEQ
  $9DA0  D8 B0 9D                   JUMPF_abs              $9DB0
  $9DA3  CF                         RETURN
 >$9DA4  A4 4C 78                   LOADL_abs              $784C
  $9DA7  8B FF                      BYTE_LOADR_imm1        -1
  $9DA9  C0                         CMPEQ
  $9DAA  D7 D5 9D                   JUMPT_abs              $9DD5
  $9DAD  AC CA A6                   CALL_abs               $A6CA {native}
 >$9DB0  A4 F5 77                   LOADL_abs              $77F5 (free_officer_pool)
  $9DB3  D8 D5 9D                   JUMPF_abs              $9DD5
  $9DB6  A5 47 78                   BYTE_LOADL_abs         $7847
  $9DB9  A6 06 60                   LOADR_abs              $6006 (cur_year)
  $9DBC  C8                         UCMPGT
  $9DBD  D7 D5 9D                   JUMPT_abs              $9DD5
  $9DC0  A4 F5 77                   LOADL_abs              $77F5 (free_officer_pool)
  $9DC3  2B                         STORE_quick   ; inline operand = 11
  $9DC4  0B                         LOADL_quick   ; inline operand = 11
  $9DC5  B0                         DEREF
  $9DC6  A8 F5 77                   STORE_abs              $77F5 (free_officer_pool)
  $9DC9  3B                         PUSH_quick   ; inline operand = 11
  $9DCA  E9 89 9C 02                CALL_abs_imm1          $9C89 (process_officer_appearance) {bytecode}, $02
  $9DCE  D7 A4 9D                   JUMPT_abs              $9DA4
  $9DD1  0B                         LOADL_quick   ; inline operand = 11
  $9DD2  A8 F5 77                   STORE_abs              $77F5 (free_officer_pool)
 >$9DD5  CF                         RETURN

