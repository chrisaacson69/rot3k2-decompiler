VM bytecode disassembly
  ROM:          Romance of the Three Kingdoms II (USA).nes
  mode:         bulk dump of bank 18
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 18: found 20 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=-6, body @ $8008)
; ============================================================
  $8008  40                         LOADL_qimm   ; inline operand = 0
  $8009  D6 8C 80                   JUMP_abs               $808C
 >$800C  0F                         LOADL_quick   ; inline operand = 15
  $800D  2A                         STORE_quick   ; inline operand = 10
  $800E  0D                         LOADL_quick   ; inline operand = 13
  $800F  1E                         LOADR_quick   ; inline operand = 14
  $8010  BB                         ADD
  $8011  2B                         STORE_quick   ; inline operand = 11
  $8012  D6 82 80                   JUMP_abs               $8082
 >$8015  0B                         LOADL_quick   ; inline operand = 11
  $8016  D1                         DEC
  $8017  5F                         LOADR_qimm   ; inline operand = 15
  $8018  DA                         AND
  $8019  B3                         PUSHL
  $801A  A0 0B 00                   BYTE_LOADL_far         $000B
  $801D  54                         LOADR_qimm   ; inline operand = 4
  $801E  BD                         LSHIFT
  $801F  B4                         POPR
  $8020  BB                         ADD
  $8021  8C B8 8C                   LOADR_imm2             $8CB8
  $8024  BB                         ADD
  $8025  D3                         BYTE_DEREF
  $8026  5F                         LOADR_qimm   ; inline operand = 15
  $8027  DA                         AND
  $8028  B3                         PUSHL
  $8029  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $802C  54                         LOADR_qimm   ; inline operand = 4
  $802D  BD                         LSHIFT
  $802E  B4                         POPR
  $802F  BB                         ADD
  $8030  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8033  0B                         LOADL_quick   ; inline operand = 11
  $8034  D1                         DEC
  $8035  5F                         LOADR_qimm   ; inline operand = 15
  $8036  DA                         AND
  $8037  B3                         PUSHL
  $8038  A0 0B 00                   BYTE_LOADL_far         $000B
  $803B  54                         LOADR_qimm   ; inline operand = 4
  $803C  BD                         LSHIFT
  $803D  B4                         POPR
  $803E  BB                         ADD
  $803F  8C B8 8C                   LOADR_imm2             $8CB8
  $8042  BB                         ADD
  $8043  D3                         BYTE_DEREF
  $8044  B3                         PUSHL
  $8045  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8048  B4                         POPR
  $8049  C8                         UCMPGT
  $804A  D8 61 80                   JUMPF_abs              $8061
  $804D  0B                         LOADL_quick   ; inline operand = 11
  $804E  D1                         DEC
  $804F  5F                         LOADR_qimm   ; inline operand = 15
  $8050  DA                         AND
  $8051  B3                         PUSHL
  $8052  A0 0B 00                   BYTE_LOADL_far         $000B
  $8055  54                         LOADR_qimm   ; inline operand = 4
  $8056  BD                         LSHIFT
  $8057  B4                         POPR
  $8058  BB                         ADD
  $8059  8C B8 8C                   LOADR_imm2             $8CB8
  $805C  BB                         ADD
  $805D  D3                         BYTE_DEREF
  $805E  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$8061  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8064  B3                         PUSHL
  $8065  0B                         LOADL_quick   ; inline operand = 11
  $8066  D1                         DEC
  $8067  B3                         PUSHL
  $8068  6A                         PUSH_qimm   ; inline operand = 10
  $8069  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $806D  D6 75 80                   JUMP_abs               $8075
 >$8070  6E                         PUSH_qimm   ; inline operand = 14
  $8071  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
 >$8075  0A                         LOADL_quick   ; inline operand = 10
  $8076  D1                         DEC
  $8077  2A                         STORE_quick   ; inline operand = 10
  $8078  D0                         INC
  $8079  D7 70 80                   JUMPT_abs              $8070
  $807C  0B                         LOADL_quick   ; inline operand = 11
  $807D  D1                         DEC
  $807E  2B                         STORE_quick   ; inline operand = 11
  $807F  D0                         INC
  $8080  0F                         LOADL_quick   ; inline operand = 15
  $8081  2A                         STORE_quick   ; inline operand = 10
 >$8082  0B                         LOADL_quick   ; inline operand = 11
  $8083  1D                         LOADR_quick   ; inline operand = 13
  $8084  C8                         UCMPGT
  $8085  D7 15 80                   JUMPT_abs              $8015
  $8088  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $808B  D0                         INC
 >$808C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $808F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8092  54                         LOADR_qimm   ; inline operand = 4
  $8093  C6                         UCMPLT
  $8094  D7 0C 80                   JUMPT_abs              $800C
  $8097  41                         LOADL_qimm   ; inline operand = 1
  $8098  A9 87 7C                   BYTE_STORE_abs         $7C87
  $809B  CF                         RETURN

; ============================================================
; sub $809C   (frame_off=+0, body @ $80A1)
; ============================================================
  $80A1  D6 C2 80                   JUMP_abs               $80C2
 >$80A4  60                         PUSH_qimm   ; inline operand = 0
  $80A5  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $80A9  58                         LOADR_qimm   ; inline operand = 8
  $80AA  C0                         CMPEQ
  $80AB  D7 B8 80                   JUMPT_abs              $80B8
  $80AE  60                         PUSH_qimm   ; inline operand = 0
  $80AF  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $80B3  59                         LOADR_qimm   ; inline operand = 9
  $80B4  C0                         CMPEQ
  $80B5  D8 BA 80                   JUMPF_abs              $80BA
 >$80B8  41                         LOADL_qimm   ; inline operand = 1
  $80B9  CF                         RETURN
 >$80BA  6E                         PUSH_qimm   ; inline operand = 14
  $80BB  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $80BF  0C                         LOADL_quick   ; inline operand = 12
  $80C0  D1                         DEC
  $80C1  2C                         STORE_quick   ; inline operand = 12
 >$80C2  0C                         LOADL_quick   ; inline operand = 12
  $80C3  D7 A4 80                   JUMPT_abs              $80A4
  $80C6  40                         LOADL_qimm   ; inline operand = 0
  $80C7  CF                         RETURN

; ============================================================
; sub $80C8   (frame_off=-1, body @ $80CD)
; ============================================================
  $80CD  89 11                      BYTE_LOADL_imm1        +17
  $80CF  D6 E3 80                   JUMP_abs               $80E3
 >$80D2  A0 0B 00                   BYTE_LOADL_far         $000B
  $80D5  B3                         PUSHL
  $80D6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80D9  B3                         PUSHL
  $80DA  6A                         PUSH_qimm   ; inline operand = 10
  $80DB  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $80DF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80E2  D0                         INC
 >$80E3  A2 FF FF                   BYTE_STORE_far         $FFFF
  $80E6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $80E9  8B 14                      BYTE_LOADR_imm1        +20
  $80EB  C6                         UCMPLT
  $80EC  D7 D2 80                   JUMPT_abs              $80D2
  $80EF  65                         PUSH_qimm   ; inline operand = 5
  $80F0  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $80F4  CF                         RETURN

; ============================================================
; sub $80F5   (frame_off=-6, body @ $80FA)
; ============================================================
  $80FA  40                         LOADL_qimm   ; inline operand = 0
  $80FB  29                         STORE_quick   ; inline operand = 9
  $80FC  40                         LOADL_qimm   ; inline operand = 0
  $80FD  D6 30 81                   JUMP_abs               $8130
 >$8100  40                         LOADL_qimm   ; inline operand = 0
  $8101  D6 27 81                   JUMP_abs               $8127
 >$8104  0A                         LOADL_quick   ; inline operand = 10
  $8105  1F                         LOADR_quick   ; inline operand = 15
  $8106  B5                         MULT
  $8107  1C                         LOADR_quick   ; inline operand = 12
  $8108  BB                         ADD
  $8109  1B                         LOADR_quick   ; inline operand = 11
  $810A  BB                         ADD
  $810B  D3                         BYTE_DEREF
  $810C  B3                         PUSHL
  $810D  60                         PUSH_qimm   ; inline operand = 0
  $810E  0A                         LOADL_quick   ; inline operand = 10
  $810F  53                         LOADR_qimm   ; inline operand = 3
  $8110  BD                         LSHIFT
  $8111  1E                         LOADR_quick   ; inline operand = 14
  $8112  BB                         ADD
  $8113  D1                         DEC
  $8114  B3                         PUSHL
  $8115  0B                         LOADL_quick   ; inline operand = 11
  $8116  53                         LOADR_qimm   ; inline operand = 3
  $8117  BD                         LSHIFT
  $8118  1D                         LOADR_quick   ; inline operand = 13
  $8119  BB                         ADD
  $811A  B3                         PUSHL
  $811B  09                         LOADL_quick   ; inline operand = 9
  $811C  D0                         INC
  $811D  29                         STORE_quick   ; inline operand = 9
  $811E  D1                         DEC
  $811F  B3                         PUSHL
  $8120  69                         PUSH_qimm   ; inline operand = 9
  $8121  E9 E6 EE 0C                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0C
  $8125  0B                         LOADL_quick   ; inline operand = 11
  $8126  D0                         INC
 >$8127  2B                         STORE_quick   ; inline operand = 11
  $8128  0B                         LOADL_quick   ; inline operand = 11
  $8129  1F                         LOADR_quick   ; inline operand = 15
  $812A  C6                         UCMPLT
  $812B  D7 04 81                   JUMPT_abs              $8104
  $812E  0A                         LOADL_quick   ; inline operand = 10
  $812F  D0                         INC
 >$8130  2A                         STORE_quick   ; inline operand = 10
  $8131  0A                         LOADL_quick   ; inline operand = 10
  $8132  83 13                      LOADR_near             $13
  $8134  C6                         UCMPLT
  $8135  D7 00 81                   JUMPT_abs              $8100
  $8138  CF                         RETURN

; ============================================================
; sub $8139   (frame_off=-5, body @ $813E)
; ============================================================
  $813E  8E F3 00                   PUSH_imm2              $00F3
  $8141  8E 40 BD                   PUSH_imm2              $BD40
  $8144  8E 04 BD                   PUSH_imm2              $BD04
  $8147  66                         PUSH_qimm   ; inline operand = 6
  $8148  6A                         PUSH_qimm   ; inline operand = 10
  $8149  69                         PUSH_qimm   ; inline operand = 9
  $814A  6B                         PUSH_qimm   ; inline operand = 11
  $814B  68                         PUSH_qimm   ; inline operand = 8
  $814C  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8150  60                         PUSH_qimm   ; inline operand = 0
  $8151  8D 10                      BYTE_PUSH_imm1         +16
  $8153  60                         PUSH_qimm   ; inline operand = 0
  $8154  61                         PUSH_qimm   ; inline operand = 1
  $8155  E9 03 80 08                CALL_abs_imm1          $8003 (reveal_image_palette_ramp) {bytecode}, $08
  $8159  8E F2 00                   PUSH_imm2              $00F2
  $815C  8E C8 9E                   PUSH_imm2              $9EC8
  $815F  8E A8 9E                   PUSH_imm2              $9EA8
  $8162  62                         PUSH_qimm   ; inline operand = 2
  $8163  8D 10                      BYTE_PUSH_imm1         +16
  $8165  8D 11                      BYTE_PUSH_imm1         +17
  $8167  68                         PUSH_qimm   ; inline operand = 8
  $8168  68                         PUSH_qimm   ; inline operand = 8
  $8169  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $816D  8D 78                      BYTE_PUSH_imm1         +120
  $816F  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $8173  D7 49 84                   JUMPT_abs              $8449
  $8176  8D 10                      BYTE_PUSH_imm1         +16
  $8178  60                         PUSH_qimm   ; inline operand = 0
  $8179  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $817D  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8180  60                         PUSH_qimm   ; inline operand = 0
  $8181  8D 10                      BYTE_PUSH_imm1         +16
  $8183  60                         PUSH_qimm   ; inline operand = 0
  $8184  61                         PUSH_qimm   ; inline operand = 1
  $8185  E9 03 80 08                CALL_abs_imm1          $8003 (reveal_image_palette_ramp) {bytecode}, $08
  $8189  8E F2 00                   PUSH_imm2              $00F2
  $818C  8E 8C 9F                   PUSH_imm2              $9F8C
  $818F  8E 58 9F                   PUSH_imm2              $9F58
  $8192  62                         PUSH_qimm   ; inline operand = 2
  $8193  8D 1A                      BYTE_PUSH_imm1         +26
  $8195  6E                         PUSH_qimm   ; inline operand = 14
  $8196  63                         PUSH_qimm   ; inline operand = 3
  $8197  68                         PUSH_qimm   ; inline operand = 8
  $8198  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $819C  8D 78                      BYTE_PUSH_imm1         +120
  $819E  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $81A2  D7 49 84                   JUMPT_abs              $8449
  $81A5  8D 10                      BYTE_PUSH_imm1         +16
  $81A7  60                         PUSH_qimm   ; inline operand = 0
  $81A8  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
  $81AC  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $81AF  60                         PUSH_qimm   ; inline operand = 0
  $81B0  8D 10                      BYTE_PUSH_imm1         +16
  $81B2  60                         PUSH_qimm   ; inline operand = 0
  $81B3  61                         PUSH_qimm   ; inline operand = 1
  $81B4  E9 03 80 08                CALL_abs_imm1          $8003 (reveal_image_palette_ramp) {bytecode}, $08
  $81B8  8E F2 00                   PUSH_imm2              $00F2
  $81BB  8E D5 9F                   PUSH_imm2              $9FD5
  $81BE  8E C0 9F                   PUSH_imm2              $9FC0
  $81C1  63                         PUSH_qimm   ; inline operand = 3
  $81C2  67                         PUSH_qimm   ; inline operand = 7
  $81C3  6A                         PUSH_qimm   ; inline operand = 10
  $81C4  6D                         PUSH_qimm   ; inline operand = 13
  $81C5  68                         PUSH_qimm   ; inline operand = 8
  $81C6  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $81CA  8E F2 00                   PUSH_imm2              $00F2
  $81CD  8E 20 9F                   PUSH_imm2              $9F20
  $81D0  8E E8 9E                   PUSH_imm2              $9EE8
  $81D3  62                         PUSH_qimm   ; inline operand = 2
  $81D4  8D 1C                      BYTE_PUSH_imm1         +28
  $81D6  6E                         PUSH_qimm   ; inline operand = 14
  $81D7  63                         PUSH_qimm   ; inline operand = 3
  $81D8  68                         PUSH_qimm   ; inline operand = 8
  $81D9  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $81DD  8D 78                      BYTE_PUSH_imm1         +120
  $81DF  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $81E3  D7 49 84                   JUMPT_abs              $8449
  $81E6  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $81E9  8D 3C                      BYTE_PUSH_imm1         +60
  $81EB  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $81EF  D7 49 84                   JUMPT_abs              $8449
  $81F2  8E B8 8C                   PUSH_imm2              $8CB8
  $81F5  8D 10                      BYTE_PUSH_imm1         +16
  $81F7  60                         PUSH_qimm   ; inline operand = 0
  $81F8  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $81FC  6E                         PUSH_qimm   ; inline operand = 14
  $81FD  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8201  8E F2 00                   PUSH_imm2              $00F2
  $8204  8E EB 9D                   PUSH_imm2              $9DEB
  $8207  8E 2E 9D                   PUSH_imm2              $9D2E
  $820A  69                         PUSH_qimm   ; inline operand = 9
  $820B  8D 15                      BYTE_PUSH_imm1         +21
  $820D  6A                         PUSH_qimm   ; inline operand = 10
  $820E  65                         PUSH_qimm   ; inline operand = 5
  $820F  68                         PUSH_qimm   ; inline operand = 8
  $8210  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8214  8E F3 00                   PUSH_imm2              $00F3
  $8217  8E 11 BF                   PUSH_imm2              $BF11
  $821A  8E D2 BE                   PUSH_imm2              $BED2
  $821D  69                         PUSH_qimm   ; inline operand = 9
  $821E  67                         PUSH_qimm   ; inline operand = 7
  $821F  63                         PUSH_qimm   ; inline operand = 3
  $8220  6D                         PUSH_qimm   ; inline operand = 13
  $8221  68                         PUSH_qimm   ; inline operand = 8
  $8222  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8226  8E F3 00                   PUSH_imm2              $00F3
  $8229  8E 64 BF                   PUSH_imm2              $BF64
  $822C  8E 50 BF                   PUSH_imm2              $BF50
  $822F  64                         PUSH_qimm   ; inline operand = 4
  $8230  65                         PUSH_qimm   ; inline operand = 5
  $8231  8D 12                      BYTE_PUSH_imm1         +18
  $8233  6E                         PUSH_qimm   ; inline operand = 14
  $8234  68                         PUSH_qimm   ; inline operand = 8
  $8235  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8239  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $823C  8D 11                      BYTE_PUSH_imm1         +17
  $823E  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $8242  60                         PUSH_qimm   ; inline operand = 0
  $8243  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $8247  43                         LOADL_qimm   ; inline operand = 3
  $8248  D6 60 82                   JUMP_abs               $8260
 >$824B  61                         PUSH_qimm   ; inline operand = 1
  $824C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $824F  B3                         PUSHL
  $8250  6A                         PUSH_qimm   ; inline operand = 10
  $8251  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8255  6E                         PUSH_qimm   ; inline operand = 14
  $8256  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $825A  44                         LOADL_qimm   ; inline operand = 4
  $825B  CD                         SWAP
  $825C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $825F  BB                         ADD
 >$8260  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8263  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8266  5C                         LOADR_qimm   ; inline operand = 12
  $8267  C6                         UCMPLT
  $8268  D7 4B 82                   JUMPT_abs              $824B
  $826B  40                         LOADL_qimm   ; inline operand = 0
  $826C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $826F  41                         LOADL_qimm   ; inline operand = 1
  $8270  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8273  D6 BC 82                   JUMP_abs               $82BC
 >$8276  8D 30                      BYTE_PUSH_imm1         +48
  $8278  67                         PUSH_qimm   ; inline operand = 7
  $8279  6A                         PUSH_qimm   ; inline operand = 10
  $827A  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $827E  6E                         PUSH_qimm   ; inline operand = 14
  $827F  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8283  8D 30                      BYTE_PUSH_imm1         +48
  $8285  63                         PUSH_qimm   ; inline operand = 3
  $8286  6A                         PUSH_qimm   ; inline operand = 10
  $8287  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $828B  6E                         PUSH_qimm   ; inline operand = 14
  $828C  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8290  6F                         PUSH_qimm   ; inline operand = 15
  $8291  67                         PUSH_qimm   ; inline operand = 7
  $8292  6A                         PUSH_qimm   ; inline operand = 10
  $8293  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $8297  6E                         PUSH_qimm   ; inline operand = 14
  $8298  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $829C  61                         PUSH_qimm   ; inline operand = 1
  $829D  63                         PUSH_qimm   ; inline operand = 3
  $829E  6A                         PUSH_qimm   ; inline operand = 10
  $829F  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $82A3  6E                         PUSH_qimm   ; inline operand = 14
  $82A4  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $82A8  8D 2D                      BYTE_PUSH_imm1         +45
  $82AA  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $82AE  D8 B5 82                   JUMPF_abs              $82B5
  $82B1  40                         LOADL_qimm   ; inline operand = 0
  $82B2  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$82B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82B8  D0                         INC
  $82B9  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$82BC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $82BF  53                         LOADR_qimm   ; inline operand = 3
  $82C0  C6                         UCMPLT
  $82C1  D8 CA 82                   JUMPF_abs              $82CA
  $82C4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $82C7  D7 76 82                   JUMPT_abs              $8276
 >$82CA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $82CD  D7 D6 82                   JUMPT_abs              $82D6
 >$82D0  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $82D3  D6 49 84                   JUMP_abs               $8449
 >$82D6  8D 78                      BYTE_PUSH_imm1         +120
  $82D8  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $82DC  D7 D0 82                   JUMPT_abs              $82D0
  $82DF  60                         PUSH_qimm   ; inline operand = 0
  $82E0  60                         PUSH_qimm   ; inline operand = 0
  $82E1  69                         PUSH_qimm   ; inline operand = 9
  $82E2  67                         PUSH_qimm   ; inline operand = 7
  $82E3  63                         PUSH_qimm   ; inline operand = 3
  $82E4  6D                         PUSH_qimm   ; inline operand = 13
  $82E5  67                         PUSH_qimm   ; inline operand = 7
  $82E6  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $82EA  60                         PUSH_qimm   ; inline operand = 0
  $82EB  60                         PUSH_qimm   ; inline operand = 0
  $82EC  64                         PUSH_qimm   ; inline operand = 4
  $82ED  65                         PUSH_qimm   ; inline operand = 5
  $82EE  8D 12                      BYTE_PUSH_imm1         +18
  $82F0  6E                         PUSH_qimm   ; inline operand = 14
  $82F1  67                         PUSH_qimm   ; inline operand = 7
  $82F2  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $82F6  8E 34 8D                   PUSH_imm2              $8D34
  $82F9  64                         PUSH_qimm   ; inline operand = 4
  $82FA  6C                         PUSH_qimm   ; inline operand = 12
  $82FB  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $82FF  6E                         PUSH_qimm   ; inline operand = 14
  $8300  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8304  8D 78                      BYTE_PUSH_imm1         +120
  $8306  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $830A  D7 D0 82                   JUMPT_abs              $82D0
  $830D  60                         PUSH_qimm   ; inline operand = 0
  $830E  6C                         PUSH_qimm   ; inline operand = 12
  $830F  60                         PUSH_qimm   ; inline operand = 0
  $8310  67                         PUSH_qimm   ; inline operand = 7
  $8311  E9 03 80 08                CALL_abs_imm1          $8003 (reveal_image_palette_ramp) {bytecode}, $08
 >$8315  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $8318  D7 15 83                   JUMPT_abs              $8315
  $831B  8D 3C                      BYTE_PUSH_imm1         +60
  $831D  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $8321  D7 49 84                   JUMPT_abs              $8449
  $8324  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $8327  60                         PUSH_qimm   ; inline operand = 0
  $8328  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $832C  61                         PUSH_qimm   ; inline operand = 1
  $832D  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $8331  8D 1E                      BYTE_PUSH_imm1         +30
  $8333  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $8337  D7 49 84                   JUMPT_abs              $8449
  $833A  40                         LOADL_qimm   ; inline operand = 0
  $833B  D6 C9 83                   JUMP_abs               $83C9
 >$833E  8E B8 8C                   PUSH_imm2              $8CB8
  $8341  8D 10                      BYTE_PUSH_imm1         +16
  $8343  60                         PUSH_qimm   ; inline operand = 0
  $8344  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8348  6E                         PUSH_qimm   ; inline operand = 14
  $8349  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $834D  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8350  8E F2 00                   PUSH_imm2              $00F2
  $8353  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8356  56                         LOADR_qimm   ; inline operand = 6
  $8357  BD                         LSHIFT
  $8358  8C 2E 9B                   LOADR_imm2             $9B2E
  $835B  BB                         ADD
  $835C  B3                         PUSHL
  $835D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8360  56                         LOADR_qimm   ; inline operand = 6
  $8361  BD                         LSHIFT
  $8362  8C 2E 9A                   LOADR_imm2             $9A2E
  $8365  BB                         ADD
  $8366  B3                         PUSHL
  $8367  68                         PUSH_qimm   ; inline operand = 8
  $8368  68                         PUSH_qimm   ; inline operand = 8
  $8369  67                         PUSH_qimm   ; inline operand = 7
  $836A  6C                         PUSH_qimm   ; inline operand = 12
  $836B  68                         PUSH_qimm   ; inline operand = 8
  $836C  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8370  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8373  72                         ADD_qimm   ; inline operand = 2
  $8374  54                         LOADR_qimm   ; inline operand = 4
  $8375  BD                         LSHIFT
  $8376  8C B8 8C                   LOADR_imm2             $8CB8
  $8379  BB                         ADD
  $837A  B3                         PUSHL
  $837B  8D 10                      BYTE_PUSH_imm1         +16
  $837D  60                         PUSH_qimm   ; inline operand = 0
  $837E  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8382  6E                         PUSH_qimm   ; inline operand = 14
  $8383  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8387  40                         LOADL_qimm   ; inline operand = 0
  $8388  D6 B0 83                   JUMP_abs               $83B0
 >$838B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $838E  8F 11                      BYTE_ADD_imm1          +17
  $8390  B3                         PUSHL
  $8391  67                         PUSH_qimm   ; inline operand = 7
  $8392  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8396  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8399  D2                         LSHIFT1
  $839A  B3                         PUSHL
  $839B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $839E  5C                         LOADR_qimm   ; inline operand = 12
  $839F  B5                         MULT
  $83A0  B4                         POPR
  $83A1  BB                         ADD
  $83A2  8C 58 8D                   LOADR_imm2             $8D58
  $83A5  BB                         ADD
  $83A6  B0                         DEREF
  $83A7  B3                         PUSHL
  $83A8  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $83AC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $83AF  D0                         INC
 >$83B0  A2 FD FF                   BYTE_STORE_far         $FFFD
  $83B3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $83B6  56                         LOADR_qimm   ; inline operand = 6
  $83B7  C6                         UCMPLT
  $83B8  D7 8B 83                   JUMPT_abs              $838B
  $83BB  8E 2C 01                   PUSH_imm2              $012C
  $83BE  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $83C2  D7 49 84                   JUMPT_abs              $8449
  $83C5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $83C8  D0                         INC
 >$83C9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $83CC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $83CF  54                         LOADR_qimm   ; inline operand = 4
  $83D0  C6                         UCMPLT
  $83D1  D7 3E 83                   JUMPT_abs              $833E
  $83D4  8E B8 8C                   PUSH_imm2              $8CB8
  $83D7  8D 10                      BYTE_PUSH_imm1         +16
  $83D9  60                         PUSH_qimm   ; inline operand = 0
  $83DA  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $83DE  6E                         PUSH_qimm   ; inline operand = 14
  $83DF  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $83E3  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $83E6  8E F2 00                   PUSH_imm2              $00F2
  $83E9  8E AE 9C                   PUSH_imm2              $9CAE
  $83EC  8E 2E 9C                   PUSH_imm2              $9C2E
  $83EF  68                         PUSH_qimm   ; inline operand = 8
  $83F0  8D 10                      BYTE_PUSH_imm1         +16
  $83F2  67                         PUSH_qimm   ; inline operand = 7
  $83F3  68                         PUSH_qimm   ; inline operand = 8
  $83F4  68                         PUSH_qimm   ; inline operand = 8
  $83F5  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $83F9  8E 18 8D                   PUSH_imm2              $8D18
  $83FC  8D 10                      BYTE_PUSH_imm1         +16
  $83FE  60                         PUSH_qimm   ; inline operand = 0
  $83FF  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8403  6E                         PUSH_qimm   ; inline operand = 14
  $8404  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8408  40                         LOADL_qimm   ; inline operand = 0
  $8409  D6 29 84                   JUMP_abs               $8429
 >$840C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $840F  8F 11                      BYTE_ADD_imm1          +17
  $8411  B3                         PUSHL
  $8412  67                         PUSH_qimm   ; inline operand = 7
  $8413  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $8417  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $841A  D2                         LSHIFT1
  $841B  8C 88 8D                   LOADR_imm2             $8D88
  $841E  BB                         ADD
  $841F  B0                         DEREF
  $8420  B3                         PUSHL
  $8421  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8425  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8428  D0                         INC
 >$8429  A2 FD FF                   BYTE_STORE_far         $FFFD
  $842C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $842F  56                         LOADR_qimm   ; inline operand = 6
  $8430  C6                         UCMPLT
  $8431  D7 0C 84                   JUMPT_abs              $840C
  $8434  8E 2C 01                   PUSH_imm2              $012C
  $8437  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $843B  D7 49 84                   JUMPT_abs              $8449
  $843E  41                         LOADL_qimm   ; inline operand = 1
  $843F  A9 87 7C                   BYTE_STORE_abs         $7C87
  $8442  8D 10                      BYTE_PUSH_imm1         +16
  $8444  60                         PUSH_qimm   ; inline operand = 0
  $8445  E9 AD D0 04                CALL_abs_imm1          $D0AD (fade_out_palette) {bytecode}, $04
 >$8449  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $844C  AC 25 D3                   CALL_abs               $D325 (audio_is_playing_wrap) {bytecode}
  $844F  D7 5C 84                   JUMPT_abs              $845C
  $8452  60                         PUSH_qimm   ; inline operand = 0
  $8453  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $8457  61                         PUSH_qimm   ; inline operand = 1
  $8458  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$845C  8D 78                      BYTE_PUSH_imm1         +120
  $845E  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8462  8E 28 8D                   PUSH_imm2              $8D28
  $8465  8D 10                      BYTE_PUSH_imm1         +16
  $8467  60                         PUSH_qimm   ; inline operand = 0
  $8468  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $846C  8E F2 00                   PUSH_imm2              $00F2
  $846F  8E EB 9D                   PUSH_imm2              $9DEB
  $8472  8E 2E 9D                   PUSH_imm2              $9D2E
  $8475  69                         PUSH_qimm   ; inline operand = 9
  $8476  8D 15                      BYTE_PUSH_imm1         +21
  $8478  69                         PUSH_qimm   ; inline operand = 9
  $8479  63                         PUSH_qimm   ; inline operand = 3
  $847A  68                         PUSH_qimm   ; inline operand = 8
  $847B  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $847F  8D 78                      BYTE_PUSH_imm1         +120
  $8481  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8485  8E F3 00                   PUSH_imm2              $00F3
  $8488  8E 5A BE                   PUSH_imm2              $BE5A
  $848B  8E 3C BE                   PUSH_imm2              $BE3C
  $848E  65                         PUSH_qimm   ; inline operand = 5
  $848F  66                         PUSH_qimm   ; inline operand = 6
  $8490  8D 15                      BYTE_PUSH_imm1         +21
  $8492  8D 12                      BYTE_PUSH_imm1         +18
  $8494  68                         PUSH_qimm   ; inline operand = 8
  $8495  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8499  8E F3 00                   PUSH_imm2              $00F3
  $849C  8E A5 BE                   PUSH_imm2              $BEA5
  $849F  8E 78 BE                   PUSH_imm2              $BE78
  $84A2  69                         PUSH_qimm   ; inline operand = 9
  $84A3  65                         PUSH_qimm   ; inline operand = 5
  $84A4  8D 11                      BYTE_PUSH_imm1         +17
  $84A6  8D 18                      BYTE_PUSH_imm1         +24
  $84A8  68                         PUSH_qimm   ; inline operand = 8
  $84A9  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $84AD  8D 78                      BYTE_PUSH_imm1         +120
  $84AF  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $84B3  8E F3 00                   PUSH_imm2              $00F3
  $84B6  8E DC BD                   PUSH_imm2              $BDDC
  $84B9  8E 7C BD                   PUSH_imm2              $BD7C
  $84BC  68                         PUSH_qimm   ; inline operand = 8
  $84BD  6C                         PUSH_qimm   ; inline operand = 12
  $84BE  62                         PUSH_qimm   ; inline operand = 2
  $84BF  64                         PUSH_qimm   ; inline operand = 4
  $84C0  68                         PUSH_qimm   ; inline operand = 8
  $84C1  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $84C5  8D 78                      BYTE_PUSH_imm1         +120
  $84C7  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $84CB  8E 38 8D                   PUSH_imm2              $8D38
  $84CE  8D 10                      BYTE_PUSH_imm1         +16
  $84D0  8D 10                      BYTE_PUSH_imm1         +16
  $84D2  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $84D6  40                         LOADL_qimm   ; inline operand = 0
  $84D7  D6 EF 84                   JUMP_abs               $84EF
 >$84DA  66                         PUSH_qimm   ; inline operand = 6
  $84DB  65                         PUSH_qimm   ; inline operand = 5
  $84DC  8D 58                      BYTE_PUSH_imm1         +88
  $84DE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $84E1  53                         LOADR_qimm   ; inline operand = 3
  $84E2  BD                         LSHIFT
  $84E3  B3                         PUSHL
  $84E4  8E 62 8F                   PUSH_imm2              $8F62
  $84E7  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $84EB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $84EE  D0                         INC
 >$84EF  A2 FE FF                   BYTE_STORE_far         $FFFE
  $84F2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $84F5  8B 19                      BYTE_LOADR_imm1        +25
  $84F7  C6                         UCMPLT
  $84F8  D7 DA 84                   JUMPT_abs              $84DA
  $84FB  8D 3C                      BYTE_PUSH_imm1         +60
  $84FD  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8501  8D 11                      BYTE_PUSH_imm1         +17
  $8503  E9 C8 80 02                CALL_abs_imm1          $80C8 (fill_palette_color) {bytecode}, $02
  $8507  8D 21                      BYTE_PUSH_imm1         +33
  $8509  E9 C8 80 02                CALL_abs_imm1          $80C8 (fill_palette_color) {bytecode}, $02
  $850D  8D 30                      BYTE_PUSH_imm1         +48
  $850F  E9 C8 80 02                CALL_abs_imm1          $80C8 (fill_palette_color) {bytecode}, $02
  $8513  8E F3 00                   PUSH_imm2              $00F3
  $8516  8E 96 BF                   PUSH_imm2              $BF96
  $8519  8E 78 BF                   PUSH_imm2              $BF78
  $851C  66                         PUSH_qimm   ; inline operand = 6
  $851D  65                         PUSH_qimm   ; inline operand = 5
  $851E  6B                         PUSH_qimm   ; inline operand = 11
  $851F  8D 18                      BYTE_PUSH_imm1         +24
  $8521  68                         PUSH_qimm   ; inline operand = 8
  $8522  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8526  8D 1E                      BYTE_PUSH_imm1         +30
  $8528  60                         PUSH_qimm   ; inline operand = 0
  $8529  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $852D  8E 48 8D                   PUSH_imm2              $8D48
  $8530  8D 10                      BYTE_PUSH_imm1         +16
  $8532  8D 10                      BYTE_PUSH_imm1         +16
  $8534  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8538  40                         LOADL_qimm   ; inline operand = 0
  $8539  D6 63 86                   JUMP_abs               $8663
 >$853C  40                         LOADL_qimm   ; inline operand = 0
  $853D  D6 47 86                   JUMP_abs               $8647
 >$8540  62                         PUSH_qimm   ; inline operand = 2
  $8541  63                         PUSH_qimm   ; inline operand = 3
  $8542  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8545  8B 22                      BYTE_LOADR_imm1        +34
  $8547  B5                         MULT
  $8548  8F 50                      BYTE_ADD_imm1          +80
  $854A  B3                         PUSHL
  $854B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $854E  8B 18                      BYTE_LOADR_imm1        +24
  $8550  B5                         MULT
  $8551  B3                         PUSHL
  $8552  8A D0 00                   LOADL_imm2             $00D0
  $8555  B4                         POPR
  $8556  BC                         SUB
  $8557  B3                         PUSHL
  $8558  8E 80 8F                   PUSH_imm2              $8F80
  $855B  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $855F  63                         PUSH_qimm   ; inline operand = 3
  $8560  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8564  62                         PUSH_qimm   ; inline operand = 2
  $8565  63                         PUSH_qimm   ; inline operand = 3
  $8566  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8569  8B 22                      BYTE_LOADR_imm1        +34
  $856B  B5                         MULT
  $856C  8F 50                      BYTE_ADD_imm1          +80
  $856E  B3                         PUSHL
  $856F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8572  8B 18                      BYTE_LOADR_imm1        +24
  $8574  B5                         MULT
  $8575  B3                         PUSHL
  $8576  8A D0 00                   LOADL_imm2             $00D0
  $8579  B4                         POPR
  $857A  BC                         SUB
  $857B  B3                         PUSHL
  $857C  8E 86 8F                   PUSH_imm2              $8F86
  $857F  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $8583  63                         PUSH_qimm   ; inline operand = 3
  $8584  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8588  64                         PUSH_qimm   ; inline operand = 4
  $8589  64                         PUSH_qimm   ; inline operand = 4
  $858A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $858D  8B 22                      BYTE_LOADR_imm1        +34
  $858F  B5                         MULT
  $8590  8F 48                      BYTE_ADD_imm1          +72
  $8592  B3                         PUSHL
  $8593  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8596  8B 18                      BYTE_LOADR_imm1        +24
  $8598  B5                         MULT
  $8599  B3                         PUSHL
  $859A  8A D0 00                   LOADL_imm2             $00D0
  $859D  B4                         POPR
  $859E  BC                         SUB
  $859F  B3                         PUSHL
  $85A0  8E 8C 8F                   PUSH_imm2              $8F8C
  $85A3  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $85A7  63                         PUSH_qimm   ; inline operand = 3
  $85A8  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $85AC  64                         PUSH_qimm   ; inline operand = 4
  $85AD  64                         PUSH_qimm   ; inline operand = 4
  $85AE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85B1  8B 22                      BYTE_LOADR_imm1        +34
  $85B3  B5                         MULT
  $85B4  8F 48                      BYTE_ADD_imm1          +72
  $85B6  B3                         PUSHL
  $85B7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85BA  8B 18                      BYTE_LOADR_imm1        +24
  $85BC  B5                         MULT
  $85BD  B3                         PUSHL
  $85BE  8A D0 00                   LOADL_imm2             $00D0
  $85C1  B4                         POPR
  $85C2  BC                         SUB
  $85C3  B3                         PUSHL
  $85C4  8E 9C 8F                   PUSH_imm2              $8F9C
  $85C7  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $85CB  63                         PUSH_qimm   ; inline operand = 3
  $85CC  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $85D0  64                         PUSH_qimm   ; inline operand = 4
  $85D1  64                         PUSH_qimm   ; inline operand = 4
  $85D2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85D5  8B 22                      BYTE_LOADR_imm1        +34
  $85D7  B5                         MULT
  $85D8  8F 48                      BYTE_ADD_imm1          +72
  $85DA  B3                         PUSHL
  $85DB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85DE  8B 18                      BYTE_LOADR_imm1        +24
  $85E0  B5                         MULT
  $85E1  B3                         PUSHL
  $85E2  8A D0 00                   LOADL_imm2             $00D0
  $85E5  B4                         POPR
  $85E6  BC                         SUB
  $85E7  B3                         PUSHL
  $85E8  8E 8C 8F                   PUSH_imm2              $8F8C
  $85EB  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $85EF  62                         PUSH_qimm   ; inline operand = 2
  $85F0  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $85F4  8D 40                      BYTE_PUSH_imm1         +64
  $85F6  60                         PUSH_qimm   ; inline operand = 0
  $85F7  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $85FB  62                         PUSH_qimm   ; inline operand = 2
  $85FC  63                         PUSH_qimm   ; inline operand = 3
  $85FD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8600  8B 22                      BYTE_LOADR_imm1        +34
  $8602  B5                         MULT
  $8603  8F 50                      BYTE_ADD_imm1          +80
  $8605  B3                         PUSHL
  $8606  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8609  8B 18                      BYTE_LOADR_imm1        +24
  $860B  B5                         MULT
  $860C  B3                         PUSHL
  $860D  8A D0 00                   LOADL_imm2             $00D0
  $8610  B4                         POPR
  $8611  BC                         SUB
  $8612  B3                         PUSHL
  $8613  8E 86 8F                   PUSH_imm2              $8F86
  $8616  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $861A  63                         PUSH_qimm   ; inline operand = 3
  $861B  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $861F  62                         PUSH_qimm   ; inline operand = 2
  $8620  63                         PUSH_qimm   ; inline operand = 3
  $8621  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8624  8B 22                      BYTE_LOADR_imm1        +34
  $8626  B5                         MULT
  $8627  8F 50                      BYTE_ADD_imm1          +80
  $8629  B3                         PUSHL
  $862A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $862D  8B 18                      BYTE_LOADR_imm1        +24
  $862F  B5                         MULT
  $8630  B3                         PUSHL
  $8631  8A D0 00                   LOADL_imm2             $00D0
  $8634  B4                         POPR
  $8635  BC                         SUB
  $8636  B3                         PUSHL
  $8637  8E 80 8F                   PUSH_imm2              $8F80
  $863A  E9 F5 80 0A                CALL_abs_imm1          $80F5 (draw_sprite_grid) {bytecode}, $0A
  $863E  63                         PUSH_qimm   ; inline operand = 3
  $863F  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8643  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8646  D0                         INC
 >$8647  A2 FF FF                   BYTE_STORE_far         $FFFF
  $864A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $864D  52                         LOADR_qimm   ; inline operand = 2
  $864E  C6                         UCMPLT
  $864F  D7 40 85                   JUMPT_abs              $8540
  $8652  8D 40                      BYTE_PUSH_imm1         +64
  $8654  60                         PUSH_qimm   ; inline operand = 0
  $8655  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $8659  8D 3C                      BYTE_PUSH_imm1         +60
  $865B  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $865F  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8662  D0                         INC
 >$8663  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8666  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8669  52                         LOADR_qimm   ; inline operand = 2
  $866A  C6                         UCMPLT
  $866B  D7 3C 85                   JUMPT_abs              $853C
  $866E  8E F3 00                   PUSH_imm2              $00F3
  $8671  8E D0 BF                   PUSH_imm2              $BFD0
  $8674  8E B4 BF                   PUSH_imm2              $BFB4
  $8677  61                         PUSH_qimm   ; inline operand = 1
  $8678  8D 1C                      BYTE_PUSH_imm1         +28
  $867A  8D 1A                      BYTE_PUSH_imm1         +26
  $867C  62                         PUSH_qimm   ; inline operand = 2
  $867D  68                         PUSH_qimm   ; inline operand = 8
  $867E  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8682  8D 78                      BYTE_PUSH_imm1         +120
  $8684  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
  $8688  A2 FB FF                   BYTE_STORE_far         $FFFB
  $868B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $868E  D8 97 86                   JUMPF_abs              $8697
  $8691  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8694  D6 9D 86                   JUMP_abs               $869D
 >$8697  8D 78                      BYTE_PUSH_imm1         +120
  $8699  E9 9C 80 02                CALL_abs_imm1          $809C (wait_or_skip_frames) {bytecode}, $02
 >$869D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $86A0  8D 64                      BYTE_PUSH_imm1         +100
  $86A2  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $86A6  8D 13                      BYTE_PUSH_imm1         +19
  $86A8  6A                         PUSH_qimm   ; inline operand = 10
  $86A9  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $86AD  8E AC 8F                   PUSH_imm2              $8FAC (msg_push_start)
  $86B0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $86B4  60                         PUSH_qimm   ; inline operand = 0
  $86B5  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
 >$86B9  60                         PUSH_qimm   ; inline operand = 0
  $86BA  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $86BE  58                         LOADR_qimm   ; inline operand = 8
  $86BF  C1                         CMPNE
  $86C0  D8 CD 86                   JUMPF_abs              $86CD
  $86C3  60                         PUSH_qimm   ; inline operand = 0
  $86C4  E9 2F C8 02                CALL_abs_imm1          $C82F (read_button) {bytecode}, $02
  $86C8  59                         LOADR_qimm   ; inline operand = 9
  $86C9  C1                         CMPNE
  $86CA  D7 B9 86                   JUMPT_abs              $86B9
 >$86CD  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $86D0  8D 40                      BYTE_PUSH_imm1         +64
  $86D2  60                         PUSH_qimm   ; inline operand = 0
  $86D3  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $86D7  8E B8 8C                   PUSH_imm2              $8CB8
  $86DA  8D 10                      BYTE_PUSH_imm1         +16
  $86DC  60                         PUSH_qimm   ; inline operand = 0
  $86DD  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $86E1  6E                         PUSH_qimm   ; inline operand = 14
  $86E2  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $86E6  8E B8 8C                   PUSH_imm2              $8CB8
  $86E9  8D 10                      BYTE_PUSH_imm1         +16
  $86EB  8D 10                      BYTE_PUSH_imm1         +16
  $86ED  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $86F1  6E                         PUSH_qimm   ; inline operand = 14
  $86F2  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $86F6  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $86F9  CF                         RETURN

; ============================================================
; sub $86FA   (frame_off=+0, body @ $86FF)
; ============================================================
  $86FF  89 4F                      BYTE_LOADL_imm1        +79
  $8701  A9 45 78                   BYTE_STORE_abs         $7845 (option_flags)
  $8704  45                         LOADL_qimm   ; inline operand = 5
  $8705  A9 46 78                   BYTE_STORE_abs         $7846 (msg_speed)
  $8708  A5 60 7C                   BYTE_LOADL_abs         $7C60 (boot_mode)
  $870B  D9 02 00 FF 00 18 87 FE 00 6F 87 6E ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 255=>$8718 254=>$876F default=>$876E
 >$8718  40                         LOADL_qimm   ; inline operand = 0
  $8719  A9 87 7C                   BYTE_STORE_abs         $7C87
  $871C  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $871F  8D 40                      BYTE_PUSH_imm1         +64
  $8721  60                         PUSH_qimm   ; inline operand = 0
  $8722  E9 46 D6 04                CALL_abs_imm1          $D646 (hide_sprites) {native}, $04
  $8726  61                         PUSH_qimm   ; inline operand = 1
  $8727  60                         PUSH_qimm   ; inline operand = 0
  $8728  61                         PUSH_qimm   ; inline operand = 1
  $8729  E9 E6 EE 06                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $06
  $872D  8E A8 8C                   PUSH_imm2              $8CA8
  $8730  65                         PUSH_qimm   ; inline operand = 5
  $8731  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $8735  8E B8 8C                   PUSH_imm2              $8CB8
  $8738  8D 10                      BYTE_PUSH_imm1         +16
  $873A  60                         PUSH_qimm   ; inline operand = 0
  $873B  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $873F  6E                         PUSH_qimm   ; inline operand = 14
  $8740  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8744  8E B8 8C                   PUSH_imm2              $8CB8
  $8747  8D 10                      BYTE_PUSH_imm1         +16
  $8749  8D 10                      BYTE_PUSH_imm1         +16
  $874B  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $874F  6E                         PUSH_qimm   ; inline operand = 14
  $8750  E9 E6 EE 02                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $02
  $8754  AC 39 81                   CALL_abs               $8139 (play_ending_cutscene) {bytecode}
  $8757  8E B0 8C                   PUSH_imm2              $8CB0
  $875A  65                         PUSH_qimm   ; inline operand = 5
  $875B  E9 E6 EE 04                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $04
  $875F  60                         PUSH_qimm   ; inline operand = 0
  $8760  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $8764  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $8767  40                         LOADL_qimm   ; inline operand = 0
  $8768  A9 87 7C                   BYTE_STORE_abs         $7C87
  $876B  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
 >$876E  CF                         RETURN
 >$876F  AC 92 8C                   CALL_abs               $8C92 (play_grand_ending) {bytecode}
  $8772  D6 6E 87                   JUMP_abs               $876E

; ============================================================
; sub $8775   (frame_off=-2, body @ $877A)
; ============================================================
  $877A  AC 0C D3                   CALL_abs               $D30C (maybe_reset_audio) {bytecode}
  $877D  40                         LOADL_qimm   ; inline operand = 0
  $877E  2B                         STORE_quick   ; inline operand = 11
 >$877F  0B                         LOADL_quick   ; inline operand = 11
  $8780  51                         LOADR_qimm   ; inline operand = 1
  $8781  DA                         AND
  $8782  D8 8D 87                   JUMPF_abs              $878D
  $8785  60                         PUSH_qimm   ; inline operand = 0
  $8786  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $878A  D6 97 87                   JUMP_abs               $8797
 >$878D  8E B8 8F                   PUSH_imm2              $8FB8
  $8790  8D 20                      BYTE_PUSH_imm1         +32
  $8792  60                         PUSH_qimm   ; inline operand = 0
  $8793  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
 >$8797  0B                         LOADL_quick   ; inline operand = 11
  $8798  D0                         INC
  $8799  2B                         STORE_quick   ; inline operand = 11
  $879A  0B                         LOADL_quick   ; inline operand = 11
  $879B  8C F4 01                   LOADR_imm2             $01F4
  $879E  C6                         UCMPLT
  $879F  D7 7F 87                   JUMPT_abs              $877F
  $87A2  CF                         RETURN

; ============================================================
; sub $87A3   (frame_off=+0, body @ $87A8)
; ============================================================
  $87A8  A5 02 74                   BYTE_LOADL_abs         $7402
  $87AB  8B 22                      BYTE_LOADR_imm1        +34
  $87AD  B5                         MULT
  $87AE  8C D4 71                   LOADR_imm2             $71D4 (ruler_array)
  $87B1  BB                         ADD
  $87B2  A8 02 7D                   STORE_abs              $7D02 (input_amount)
  $87B5  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $87B8  B0                         DEREF
  $87B9  A8 00 7D                   STORE_abs              $7D00
  $87BC  AC 75 87                   CALL_abs               $8775 (flash_screen_loop) {bytecode}
  $87BF  6C                         PUSH_qimm   ; inline operand = 12
  $87C0  E9 AB D2 02                CALL_abs_imm1          $D2AB (play_music_track) {bytecode}, $02
  $87C4  61                         PUSH_qimm   ; inline operand = 1
  $87C5  E9 F4 D2 02                CALL_abs_imm1          $D2F4 (set_sound_param_wrap) {bytecode}, $02
  $87C9  8D 3C                      BYTE_PUSH_imm1         +60
  $87CB  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $87CF  AC 50 D3                   CALL_abs               $D350 (draw_window_msg_df12) {bytecode}
  $87D2  61                         PUSH_qimm   ; inline operand = 1
  $87D3  AA 00 7D                   PUSH_abs               $7D00
  $87D6  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $87DA  B3                         PUSHL
  $87DB  8D 15                      BYTE_PUSH_imm1         +21
  $87DD  62                         PUSH_qimm   ; inline operand = 2
  $87DE  8E 4E A2                   PUSH_imm2              $A24E
  $87E1  8E E0 00                   PUSH_imm2              $00E0
  $87E4  62                         PUSH_qimm   ; inline operand = 2
  $87E5  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $87E9  8D 15                      BYTE_PUSH_imm1         +21
  $87EB  68                         PUSH_qimm   ; inline operand = 8
  $87EC  E9 1D C4 04                CALL_abs_imm1          $C41D (set_cursor_clamped) {bytecode}, $04
  $87F0  60                         PUSH_qimm   ; inline operand = 0
  $87F1  AA 00 7D                   PUSH_abs               $7D00
  $87F4  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $87F8  B3                         PUSHL
  $87F9  AA 06 60                   PUSH_abs               $6006 (cur_year)
  $87FC  8E D8 8F                   PUSH_imm2              $8FD8 (msg_in_a_d_unified_china)
  $87FF  E9 9D C6 06                CALL_abs_imm1          $C69D (draw_fmt_mode1_c69d) {bytecode}, $06
  $8803  8E 58 02                   PUSH_imm2              $0258
  $8806  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $880A  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $880D  CF                         RETURN

; ============================================================
; sub $880E   (frame_off=+0, body @ $8813)
; ============================================================
  $8813  8D 2C                      BYTE_PUSH_imm1         +44
  $8815  8D 68                      BYTE_PUSH_imm1         +104
  $8817  6A                         PUSH_qimm   ; inline operand = 10
  $8818  8D 1A                      BYTE_PUSH_imm1         +26
  $881A  8D 10                      BYTE_PUSH_imm1         +16
  $881C  63                         PUSH_qimm   ; inline operand = 3
  $881D  67                         PUSH_qimm   ; inline operand = 7
  $881E  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8822  60                         PUSH_qimm   ; inline operand = 0
  $8823  60                         PUSH_qimm   ; inline operand = 0
  $8824  68                         PUSH_qimm   ; inline operand = 8
  $8825  8D 18                      BYTE_PUSH_imm1         +24
  $8827  8D 11                      BYTE_PUSH_imm1         +17
  $8829  64                         PUSH_qimm   ; inline operand = 4
  $882A  67                         PUSH_qimm   ; inline operand = 7
  $882B  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $882F  CF                         RETURN

; ============================================================
; sub $8830   (frame_off=+0, body @ $8835)
; ============================================================
  $8835  61                         PUSH_qimm   ; inline operand = 1
  $8836  3C                         PUSH_quick   ; inline operand = 12
  $8837  E9 5F C0 04                CALL_abs_imm1          $C05F (get_entity_namefield_word) {bytecode}, $04
  $883B  B3                         PUSHL
  $883C  8D 12                      BYTE_PUSH_imm1         +18
  $883E  65                         PUSH_qimm   ; inline operand = 5
  $883F  8E 4E A2                   PUSH_imm2              $A24E
  $8842  8E E0 00                   PUSH_imm2              $00E0
  $8845  62                         PUSH_qimm   ; inline operand = 2
  $8846  E9 12 F4 0C                CALL_abs_imm1          $F412 (call_in_bank) {native}, $0C
  $884A  CF                         RETURN

; ============================================================
; sub $884B   (frame_off=+0, body @ $8850)
; ============================================================
  $8850  60                         PUSH_qimm   ; inline operand = 0
  $8851  60                         PUSH_qimm   ; inline operand = 0
  $8852  66                         PUSH_qimm   ; inline operand = 6
  $8853  8D 17                      BYTE_PUSH_imm1         +23
  $8855  8D 12                      BYTE_PUSH_imm1         +18
  $8857  65                         PUSH_qimm   ; inline operand = 5
  $8858  67                         PUSH_qimm   ; inline operand = 7
  $8859  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $885D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8860  D8 69 88                   JUMPF_abs              $8869
  $8863  8E F8 8F                   PUSH_imm2              $8FF8
  $8866  D6 6C 88                   JUMP_abs               $886C
 >$8869  8E 00 90                   PUSH_imm2              $9000
 >$886C  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $8870  CF                         RETURN

; ============================================================
; sub $8871   (frame_off=-10, body @ $8876)
; ============================================================
  $8876  0C                         LOADL_quick   ; inline operand = 12
  $8877  B0                         DEREF
  $8878  27                         STORE_quick   ; inline operand = 7
  $8879  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $887C  29                         STORE_quick   ; inline operand = 9
  $887D  40                         LOADL_qimm   ; inline operand = 0
  $887E  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8881  8A F4 73                   LOADL_imm2             $73F4 (province_array)
  $8884  2B                         STORE_quick   ; inline operand = 11
  $8885  40                         LOADL_qimm   ; inline operand = 0
  $8886  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8889  D6 BF 88                   JUMP_abs               $88BF
 >$888C  0B                         LOADL_quick   ; inline operand = 11
  $888D  72                         ADD_qimm   ; inline operand = 2
  $888E  B0                         DEREF
  $888F  28                         STORE_quick   ; inline operand = 8
  $8890  08                         LOADL_quick   ; inline operand = 8
  $8891  D8 B1 88                   JUMPF_abs              $88B1
  $8894  08                         LOADL_quick   ; inline operand = 8
  $8895  17                         LOADR_quick   ; inline operand = 7
  $8896  C1                         CMPNE
  $8897  D8 B1 88                   JUMPF_abs              $88B1
  $889A  0C                         LOADL_quick   ; inline operand = 12
  $889B  74                         ADD_qimm   ; inline operand = 4
  $889C  B0                         DEREF
  $889D  18                         LOADR_quick   ; inline operand = 8
  $889E  C1                         CMPNE
  $889F  D8 B1 88                   JUMPF_abs              $88B1
  $88A2  09                         LOADL_quick   ; inline operand = 9
  $88A3  72                         ADD_qimm   ; inline operand = 2
  $88A4  29                         STORE_quick   ; inline operand = 9
  $88A5  8F FE                      BYTE_ADD_imm1          -2
  $88A7  B3                         PUSHL
  $88A8  08                         LOADL_quick   ; inline operand = 8
  $88A9  B1                         POPSTORE
  $88AA  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $88AD  D0                         INC
  $88AE  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$88B1  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $88B4  D0                         INC
  $88B5  A2 FD FF                   BYTE_STORE_far         $FFFD
  $88B8  D1                         DEC
  $88B9  0B                         LOADL_quick   ; inline operand = 11
  $88BA  8F 19                      BYTE_ADD_imm1          +25
  $88BC  2B                         STORE_quick   ; inline operand = 11
  $88BD  8F E7                      BYTE_ADD_imm1          -25
 >$88BF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $88C2  8B 29                      BYTE_LOADR_imm1        +41
  $88C4  C6                         UCMPLT
  $88C5  D7 8C 88                   JUMPT_abs              $888C
  $88C8  39                         PUSH_quick   ; inline operand = 9
  $88C9  40                         LOADL_qimm   ; inline operand = 0
  $88CA  B1                         POPSTORE
  $88CB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $88CE  CF                         RETURN

; ============================================================
; sub $88CF   (frame_off=-10, body @ $88D4)
; ============================================================
  $88D4  A0 0B 00                   BYTE_LOADL_far         $000B
  $88D7  D1                         DEC
  $88D8  A2 0B 00                   BYTE_STORE_far         $000B
  $88DB  D0                         INC
  $88DC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $88DF  8A 0F 7A                   LOADL_imm2             $7A0F (officer_work_list)
  $88E2  29                         STORE_quick   ; inline operand = 9
  $88E3  40                         LOADL_qimm   ; inline operand = 0
  $88E4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $88E7  D6 5E 89                   JUMP_abs               $895E
 >$88EA  09                         LOADL_quick   ; inline operand = 9
  $88EB  B0                         DEREF
  $88EC  B3                         PUSHL
  $88ED  8E 7B B6                   PUSH_imm2              $B67B
  $88F0  8E E0 00                   PUSH_imm2              $00E0
  $88F3  62                         PUSH_qimm   ; inline operand = 2
  $88F4  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $88F8  A2 FC FF                   BYTE_STORE_far         $FFFC
  $88FB  09                         LOADL_quick   ; inline operand = 9
  $88FC  72                         ADD_qimm   ; inline operand = 2
  $88FD  28                         STORE_quick   ; inline operand = 8
  $88FE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8901  D0                         INC
  $8902  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8905  D6 45 89                   JUMP_abs               $8945
 >$8908  08                         LOADL_quick   ; inline operand = 8
  $8909  B0                         DEREF
  $890A  B3                         PUSHL
  $890B  8E 7B B6                   PUSH_imm2              $B67B
  $890E  8E E0 00                   PUSH_imm2              $00E0
  $8911  62                         PUSH_qimm   ; inline operand = 2
  $8912  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8916  B3                         PUSHL
  $8917  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $891A  B4                         POPR
  $891B  C6                         UCMPLT
  $891C  D8 38 89                   JUMPF_abs              $8938
  $891F  08                         LOADL_quick   ; inline operand = 8
  $8920  B0                         DEREF
  $8921  27                         STORE_quick   ; inline operand = 7
  $8922  38                         PUSH_quick   ; inline operand = 8
  $8923  09                         LOADL_quick   ; inline operand = 9
  $8924  B0                         DEREF
  $8925  B1                         POPSTORE
  $8926  39                         PUSH_quick   ; inline operand = 9
  $8927  07                         LOADL_quick   ; inline operand = 7
  $8928  B1                         POPSTORE
  $8929  37                         PUSH_quick   ; inline operand = 7
  $892A  8E 7B B6                   PUSH_imm2              $B67B
  $892D  8E E0 00                   PUSH_imm2              $00E0
  $8930  62                         PUSH_qimm   ; inline operand = 2
  $8931  E9 12 F4 08                CALL_abs_imm1          $F412 (call_in_bank) {native}, $08
  $8935  A2 FC FF                   BYTE_STORE_far         $FFFC
 >$8938  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $893B  D0                         INC
  $893C  A2 FD FF                   BYTE_STORE_far         $FFFD
  $893F  D1                         DEC
  $8940  08                         LOADL_quick   ; inline operand = 8
  $8941  72                         ADD_qimm   ; inline operand = 2
  $8942  28                         STORE_quick   ; inline operand = 8
  $8943  8F FE                      BYTE_ADD_imm1          -2
 >$8945  A0 0B 00                   BYTE_LOADL_far         $000B
  $8948  B3                         PUSHL
  $8949  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $894C  B4                         POPR
  $894D  C6                         UCMPLT
  $894E  D7 08 89                   JUMPT_abs              $8908
  $8951  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8954  D0                         INC
  $8955  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8958  D1                         DEC
  $8959  09                         LOADL_quick   ; inline operand = 9
  $895A  72                         ADD_qimm   ; inline operand = 2
  $895B  29                         STORE_quick   ; inline operand = 9
  $895C  8F FE                      BYTE_ADD_imm1          -2
 >$895E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8961  B3                         PUSHL
  $8962  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8965  B4                         POPR
  $8966  C6                         UCMPLT
  $8967  D7 EA 88                   JUMPT_abs              $88EA
  $896A  CF                         RETURN

; ============================================================
; sub $896B   (frame_off=-7, body @ $8970)
; ============================================================
  $8970  8D 20                      BYTE_PUSH_imm1         +32
  $8972  60                         PUSH_qimm   ; inline operand = 0
  $8973  E9 64 D6 04                CALL_abs_imm1          $D664 (palette_fill_black) {native}, $04
  $8977  AC 0E 88                   CALL_abs               $880E (draw_ending_frames_880e) {bytecode}
  $897A  8E F2 00                   PUSH_imm2              $00F2
  $897D  8E E6 94                   PUSH_imm2              $94E6
  $8980  8E 96 94                   PUSH_imm2              $9496
  $8983  68                         PUSH_qimm   ; inline operand = 8
  $8984  6A                         PUSH_qimm   ; inline operand = 10
  $8985  66                         PUSH_qimm   ; inline operand = 6
  $8986  6B                         PUSH_qimm   ; inline operand = 11
  $8987  68                         PUSH_qimm   ; inline operand = 8
  $8988  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $898C  60                         PUSH_qimm   ; inline operand = 0
  $898D  E9 18 D2 02                CALL_abs_imm1          $D218 (load_palette_set) {bytecode}, $02
  $8991  A4 02 7D                   LOADL_abs              $7D02 (input_amount)
  $8994  74                         ADD_qimm   ; inline operand = 4
  $8995  B0                         DEREF
  $8996  29                         STORE_quick   ; inline operand = 9
  $8997  09                         LOADL_quick   ; inline operand = 9
  $8998  D8 C3 89                   JUMPF_abs              $89C3
  $899B  61                         PUSH_qimm   ; inline operand = 1
  $899C  E9 4B 88 02                CALL_abs_imm1          $884B (draw_scene_with_prompt) {bytecode}, $02
  $89A0  39                         PUSH_quick   ; inline operand = 9
  $89A1  E9 30 88 02                CALL_abs_imm1          $8830 (draw_record_title_5_18) {bytecode}, $02
  $89A5  60                         PUSH_qimm   ; inline operand = 0
  $89A6  AA 00 7D                   PUSH_abs               $7D00
  $89A9  E9 2D C1 04                CALL_abs_imm1          $C12D (draw_entity_name) {bytecode}, $04
  $89AD  B3                         PUSHL
  $89AE  8E 87 90                   PUSH_imm2              $9087 (msg_master)
  $89B1  E9 8C C6 04                CALL_abs_imm1          $C68C (draw_fmt) {bytecode}, $04
  $89B5  8E 93 90                   PUSH_imm2              $9093 (msg_congratulations)
  $89B8  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $89BC  8E 2C 01                   PUSH_imm2              $012C
  $89BF  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
 >$89C3  AA 02 7D                   PUSH_abs               $7D02 (input_amount)
  $89C6  E9 71 88 02                CALL_abs_imm1          $8871 (collect_allied_provinces) {bytecode}, $02
  $89CA  B3                         PUSHL
  $89CB  E9 CF 88 02                CALL_abs_imm1          $88CF (sort_province_list) {bytecode}, $02
  $89CF  40                         LOADL_qimm   ; inline operand = 0
  $89D0  D6 FF 89                   JUMP_abs               $89FF
 >$89D3  60                         PUSH_qimm   ; inline operand = 0
  $89D4  E9 4B 88 02                CALL_abs_imm1          $884B (draw_scene_with_prompt) {bytecode}, $02
  $89D8  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $89DB  D2                         LSHIFT1
  $89DC  8C 0F 7A                   LOADR_imm2             $7A0F (officer_work_list)
  $89DF  BB                         ADD
  $89E0  B0                         DEREF
  $89E1  B3                         PUSHL
  $89E2  E9 30 88 02                CALL_abs_imm1          $8830 (draw_record_title_5_18) {bytecode}, $02
  $89E6  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $89E9  D2                         LSHIFT1
  $89EA  8C 08 90                   LOADR_imm2             $9008
  $89ED  BB                         ADD
  $89EE  B0                         DEREF
  $89EF  B3                         PUSHL
  $89F0  E9 4A C4 02                CALL_abs_imm1          $C44A (read_button_p0) {bytecode}, $02
  $89F4  8E 58 02                   PUSH_imm2              $0258
  $89F7  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $89FB  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $89FE  D0                         INC
 >$89FF  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8A02  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8A05  53                         LOADR_qimm   ; inline operand = 3
  $8A06  C6                         UCMPLT
  $8A07  D7 D3 89                   JUMPT_abs              $89D3
  $8A0A  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8A0D  8D 78                      BYTE_PUSH_imm1         +120
  $8A0F  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8A13  CF                         RETURN

; ============================================================
; sub $8A14   (frame_off=-1, body @ $8A19)
; ============================================================
  $8A19  40                         LOADL_qimm   ; inline operand = 0
  $8A1A  D6 6A 8A                   JUMP_abs               $8A6A
 >$8A1D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8A20  D8 3D 8A                   JUMPF_abs              $8A3D
  $8A23  8E F2 00                   PUSH_imm2              $00F2
  $8A26  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A29  8B 30                      BYTE_LOADR_imm1        +48
  $8A2B  B5                         MULT
  $8A2C  8C 26 96                   LOADR_imm2             $9626
  $8A2F  BB                         ADD
  $8A30  B3                         PUSHL
  $8A31  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A34  8B 30                      BYTE_LOADR_imm1        +48
  $8A36  B5                         MULT
  $8A37  8C 36 95                   LOADR_imm2             $9536
  $8A3A  D6 54 8A                   JUMP_abs               $8A54
 >$8A3D  8E F2 00                   PUSH_imm2              $00F2
  $8A40  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A43  8B 30                      BYTE_LOADR_imm1        +48
  $8A45  B5                         MULT
  $8A46  8C 06 98                   LOADR_imm2             $9806
  $8A49  BB                         ADD
  $8A4A  B3                         PUSHL
  $8A4B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A4E  8B 30                      BYTE_LOADR_imm1        +48
  $8A50  B5                         MULT
  $8A51  8C 16 97                   LOADR_imm2             $9716
 >$8A54  BB                         ADD
  $8A55  B3                         PUSHL
  $8A56  66                         PUSH_qimm   ; inline operand = 6
  $8A57  68                         PUSH_qimm   ; inline operand = 8
  $8A58  8D 13                      BYTE_PUSH_imm1         +19
  $8A5A  8D 14                      BYTE_PUSH_imm1         +20
  $8A5C  68                         PUSH_qimm   ; inline operand = 8
  $8A5D  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8A61  6A                         PUSH_qimm   ; inline operand = 10
  $8A62  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8A66  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A69  D0                         INC
 >$8A6A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8A6D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A70  54                         LOADR_qimm   ; inline operand = 4
  $8A71  C6                         UCMPLT
  $8A72  D7 1D 8A                   JUMPT_abs              $8A1D
  $8A75  CF                         RETURN

; ============================================================
; sub $8A76   (frame_off=-2, body @ $8A7B)
; ============================================================
  $8A7B  8E A5 90                   PUSH_imm2              $90A5
  $8A7E  8D 10                      BYTE_PUSH_imm1         +16
  $8A80  60                         PUSH_qimm   ; inline operand = 0
  $8A81  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8A85  40                         LOADL_qimm   ; inline operand = 0
  $8A86  D6 97 8A                   JUMP_abs               $8A97
 >$8A89  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A8C  56                         LOADR_qimm   ; inline operand = 6
  $8A8D  B8                         UDIV
  $8A8E  B3                         PUSHL
  $8A8F  E9 14 8A 02                CALL_abs_imm1          $8A14 (draw_ending_column) {bytecode}, $02
  $8A93  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A96  D0                         INC
 >$8A97  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8A9A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A9D  5C                         LOADR_qimm   ; inline operand = 12
  $8A9E  C6                         UCMPLT
  $8A9F  D7 89 8A                   JUMPT_abs              $8A89
  $8AA2  40                         LOADL_qimm   ; inline operand = 0
  $8AA3  D6 11 8B                   JUMP_abs               $8B11
 >$8AA6  8E F2 00                   PUSH_imm2              $00F2
  $8AA9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8AAC  8B 50                      BYTE_LOADR_imm1        +80
  $8AAE  B5                         MULT
  $8AAF  8C B6 92                   LOADR_imm2             $92B6
  $8AB2  BB                         ADD
  $8AB3  B3                         PUSHL
  $8AB4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8AB7  8B 50                      BYTE_LOADR_imm1        +80
  $8AB9  B5                         MULT
  $8ABA  8C D6 90                   LOADR_imm2             $90D6
  $8ABD  BB                         ADD
  $8ABE  B3                         PUSHL
  $8ABF  68                         PUSH_qimm   ; inline operand = 8
  $8AC0  6A                         PUSH_qimm   ; inline operand = 10
  $8AC1  65                         PUSH_qimm   ; inline operand = 5
  $8AC2  64                         PUSH_qimm   ; inline operand = 4
  $8AC3  68                         PUSH_qimm   ; inline operand = 8
  $8AC4  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8AC8  40                         LOADL_qimm   ; inline operand = 0
  $8AC9  D6 DA 8A                   JUMP_abs               $8ADA
 >$8ACC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8ACF  56                         LOADR_qimm   ; inline operand = 6
  $8AD0  B8                         UDIV
  $8AD1  B3                         PUSHL
  $8AD2  E9 14 8A 02                CALL_abs_imm1          $8A14 (draw_ending_column) {bytecode}, $02
  $8AD6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8AD9  D0                         INC
 >$8ADA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8ADD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8AE0  5C                         LOADR_qimm   ; inline operand = 12
  $8AE1  C6                         UCMPLT
  $8AE2  D7 CC 8A                   JUMPT_abs              $8ACC
  $8AE5  60                         PUSH_qimm   ; inline operand = 0
  $8AE6  60                         PUSH_qimm   ; inline operand = 0
  $8AE7  68                         PUSH_qimm   ; inline operand = 8
  $8AE8  6A                         PUSH_qimm   ; inline operand = 10
  $8AE9  65                         PUSH_qimm   ; inline operand = 5
  $8AEA  64                         PUSH_qimm   ; inline operand = 4
  $8AEB  67                         PUSH_qimm   ; inline operand = 7
  $8AEC  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8AF0  40                         LOADL_qimm   ; inline operand = 0
  $8AF1  D6 02 8B                   JUMP_abs               $8B02
 >$8AF4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8AF7  51                         LOADR_qimm   ; inline operand = 1
  $8AF8  BE                         URSHIFT
  $8AF9  B3                         PUSHL
  $8AFA  E9 14 8A 02                CALL_abs_imm1          $8A14 (draw_ending_column) {bytecode}, $02
  $8AFE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B01  D0                         INC
 >$8B02  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B05  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B08  52                         LOADR_qimm   ; inline operand = 2
  $8B09  C6                         UCMPLT
  $8B0A  D7 F4 8A                   JUMPT_abs              $8AF4
  $8B0D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B10  D0                         INC
 >$8B11  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8B14  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8B17  56                         LOADR_qimm   ; inline operand = 6
  $8B18  C6                         UCMPLT
  $8B19  D7 A6 8A                   JUMPT_abs              $8AA6
  $8B1C  CF                         RETURN

; ============================================================
; sub $8B1D   (frame_off=-1, body @ $8B22)
; ============================================================
  $8B22  A0 11 00                   BYTE_LOADL_far         $0011
  $8B25  D7 34 8B                   JUMPT_abs              $8B34
  $8B28  60                         PUSH_qimm   ; inline operand = 0
  $8B29  60                         PUSH_qimm   ; inline operand = 0
  $8B2A  66                         PUSH_qimm   ; inline operand = 6
  $8B2B  6D                         PUSH_qimm   ; inline operand = 13
  $8B2C  8D 13                      BYTE_PUSH_imm1         +19
  $8B2E  6F                         PUSH_qimm   ; inline operand = 15
  $8B2F  67                         PUSH_qimm   ; inline operand = 7
  $8B30  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
 >$8B34  40                         LOADL_qimm   ; inline operand = 0
  $8B35  D6 8B 8B                   JUMP_abs               $8B8B
 >$8B38  A0 0F 00                   BYTE_LOADL_far         $000F
  $8B3B  D8 5C 8B                   JUMPF_abs              $8B5C
  $8B3E  8E F2 00                   PUSH_imm2              $00F2
  $8B41  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B44  8B 18                      BYTE_LOADR_imm1        +24
  $8B46  B5                         MULT
  $8B47  8C 6E 99                   LOADR_imm2             $996E
  $8B4A  BB                         ADD
  $8B4B  B3                         PUSHL
  $8B4C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B4F  8B 18                      BYTE_LOADR_imm1        +24
  $8B51  B5                         MULT
  $8B52  8C F6 98                   LOADR_imm2             $98F6
  $8B55  BB                         ADD
  $8B56  B3                         PUSHL
  $8B57  66                         PUSH_qimm   ; inline operand = 6
  $8B58  64                         PUSH_qimm   ; inline operand = 4
  $8B59  D6 75 8B                   JUMP_abs               $8B75
 >$8B5C  8E F2 00                   PUSH_imm2              $00F2
  $8B5F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B62  5C                         LOADR_qimm   ; inline operand = 12
  $8B63  B5                         MULT
  $8B64  8C 0A 9A                   LOADR_imm2             $9A0A
  $8B67  BB                         ADD
  $8B68  B3                         PUSHL
  $8B69  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B6C  5C                         LOADR_qimm   ; inline operand = 12
  $8B6D  B5                         MULT
  $8B6E  8C E6 99                   LOADR_imm2             $99E6
  $8B71  BB                         ADD
  $8B72  B3                         PUSHL
  $8B73  64                         PUSH_qimm   ; inline operand = 4
  $8B74  63                         PUSH_qimm   ; inline operand = 3
 >$8B75  A0 0D 00                   BYTE_LOADL_far         $000D
  $8B78  B3                         PUSHL
  $8B79  A0 0B 00                   BYTE_LOADL_far         $000B
  $8B7C  B3                         PUSHL
  $8B7D  68                         PUSH_qimm   ; inline operand = 8
  $8B7E  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8B82  6A                         PUSH_qimm   ; inline operand = 10
  $8B83  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8B87  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B8A  D0                         INC
 >$8B8B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B8E  A0 0F 00                   BYTE_LOADL_far         $000F
  $8B91  D8 98 8B                   JUMPF_abs              $8B98
  $8B94  45                         LOADL_qimm   ; inline operand = 5
  $8B95  D6 99 8B                   JUMP_abs               $8B99
 >$8B98  43                         LOADL_qimm   ; inline operand = 3
 >$8B99  B3                         PUSHL
  $8B9A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B9D  B4                         POPR
  $8B9E  C6                         UCMPLT
  $8B9F  D7 38 8B                   JUMPT_abs              $8B38
  $8BA2  CF                         RETURN

; ============================================================
; sub $8BA3   (frame_off=-4, body @ $8BA8)
; ============================================================
  $8BA8  89 14                      BYTE_LOADL_imm1        +20
  $8BAA  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8BAD  89 13                      BYTE_LOADL_imm1        +19
  $8BAF  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8BB2  40                         LOADL_qimm   ; inline operand = 0
  $8BB3  D6 E5 8B                   JUMP_abs               $8BE5
 >$8BB6  40                         LOADL_qimm   ; inline operand = 0
  $8BB7  D6 CF 8B                   JUMP_abs               $8BCF
 >$8BBA  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8BBD  B3                         PUSHL
  $8BBE  61                         PUSH_qimm   ; inline operand = 1
  $8BBF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8BC2  B3                         PUSHL
  $8BC3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8BC6  B3                         PUSHL
  $8BC7  E9 1D 8B 08                CALL_abs_imm1          $8B1D (draw_ending_blocks) {bytecode}, $08
  $8BCB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8BCE  D0                         INC
 >$8BCF  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8BD2  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8BD5  53                         LOADR_qimm   ; inline operand = 3
  $8BD6  C6                         UCMPLT
  $8BD7  D7 BA 8B                   JUMPT_abs              $8BBA
  $8BDA  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8BDD  D1                         DEC
  $8BDE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8BE1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8BE4  D0                         INC
 >$8BE5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8BE8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8BEB  52                         LOADR_qimm   ; inline operand = 2
  $8BEC  C6                         UCMPLT
  $8BED  D7 B6 8B                   JUMPT_abs              $8BB6
  $8BF0  60                         PUSH_qimm   ; inline operand = 0
  $8BF1  60                         PUSH_qimm   ; inline operand = 0
  $8BF2  66                         PUSH_qimm   ; inline operand = 6
  $8BF3  6D                         PUSH_qimm   ; inline operand = 13
  $8BF4  8D 13                      BYTE_PUSH_imm1         +19
  $8BF6  6F                         PUSH_qimm   ; inline operand = 15
  $8BF7  67                         PUSH_qimm   ; inline operand = 7
  $8BF8  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8BFC  89 15                      BYTE_LOADL_imm1        +21
  $8BFE  A2 FC FF                   BYTE_STORE_far         $FFFC
  $8C01  40                         LOADL_qimm   ; inline operand = 0
  $8C02  D6 34 8C                   JUMP_abs               $8C34
 >$8C05  40                         LOADL_qimm   ; inline operand = 0
  $8C06  D6 1E 8C                   JUMP_abs               $8C1E
 >$8C09  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C0C  B3                         PUSHL
  $8C0D  60                         PUSH_qimm   ; inline operand = 0
  $8C0E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8C11  B3                         PUSHL
  $8C12  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8C15  B3                         PUSHL
  $8C16  E9 1D 8B 08                CALL_abs_imm1          $8B1D (draw_ending_blocks) {bytecode}, $08
  $8C1A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C1D  D0                         INC
 >$8C1E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8C21  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8C24  53                         LOADR_qimm   ; inline operand = 3
  $8C25  C6                         UCMPLT
  $8C26  D7 09 8C                   JUMPT_abs              $8C09
  $8C29  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8C2C  D1                         DEC
  $8C2D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8C30  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C33  D0                         INC
 >$8C34  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8C37  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8C3A  53                         LOADR_qimm   ; inline operand = 3
  $8C3B  C6                         UCMPLT
  $8C3C  D7 05 8C                   JUMPT_abs              $8C05
  $8C3F  60                         PUSH_qimm   ; inline operand = 0
  $8C40  60                         PUSH_qimm   ; inline operand = 0
  $8C41  66                         PUSH_qimm   ; inline operand = 6
  $8C42  6D                         PUSH_qimm   ; inline operand = 13
  $8C43  8D 13                      BYTE_PUSH_imm1         +19
  $8C45  6F                         PUSH_qimm   ; inline operand = 15
  $8C46  67                         PUSH_qimm   ; inline operand = 7
  $8C47  E9 E6 EE 0E                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $0E
  $8C4B  CF                         RETURN

; ============================================================
; sub $8C4C   (frame_off=+0, body @ $8C51)
; ============================================================
  $8C51  AC F2 E1                   CALL_abs               $E1F2 (clear_render_state) {bytecode}
  $8C54  8E C5 90                   PUSH_imm2              $90C5
  $8C57  8D 10                      BYTE_PUSH_imm1         +16
  $8C59  60                         PUSH_qimm   ; inline operand = 0
  $8C5A  E9 81 D6 06                CALL_abs_imm1          $D681 (palette_copy_to_shadow) {native}, $06
  $8C5E  8D 3C                      BYTE_PUSH_imm1         +60
  $8C60  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8C64  8E F3 00                   PUSH_imm2              $00F3
  $8C67  8E 40 BD                   PUSH_imm2              $BD40
  $8C6A  8E 04 BD                   PUSH_imm2              $BD04
  $8C6D  66                         PUSH_qimm   ; inline operand = 6
  $8C6E  6A                         PUSH_qimm   ; inline operand = 10
  $8C6F  6B                         PUSH_qimm   ; inline operand = 11
  $8C70  6B                         PUSH_qimm   ; inline operand = 11
  $8C71  68                         PUSH_qimm   ; inline operand = 8
  $8C72  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
  $8C76  8D 14                      BYTE_PUSH_imm1         +20
  $8C78  E9 59 C8 02                CALL_abs_imm1          $C859 (wait_n_frames) {bytecode}, $02
  $8C7C  8E F5 00                   PUSH_imm2              $00F5
  $8C7F  8E C8 A8                   PUSH_imm2              $A8C8
  $8C82  8E BA A8                   PUSH_imm2              $A8BA
  $8C85  61                         PUSH_qimm   ; inline operand = 1
  $8C86  6E                         PUSH_qimm   ; inline operand = 14
  $8C87  8D 13                      BYTE_PUSH_imm1         +19
  $8C89  69                         PUSH_qimm   ; inline operand = 9
  $8C8A  68                         PUSH_qimm   ; inline operand = 8
  $8C8B  E9 E6 EE 10                CALL_abs_imm1          $EEE6 (vm_syscall) {native}, $10
 >$8C8F  D6 8F 8C                   JUMP_abs               $8C8F

; ============================================================
; sub $8C92   (frame_off=+0, body @ $8C97)
; ============================================================
  $8C97  AC A3 87                   CALL_abs               $87A3 (show_victor_ruler) {bytecode}
  $8C9A  AC 6B 89                   CALL_abs               $896B (show_ending_lord_summary) {bytecode}
  $8C9D  AC 76 8A                   CALL_abs               $8A76 (draw_ending_mural) {bytecode}
  $8CA0  AC A3 8B                   CALL_abs               $8BA3 (draw_ending_scene) {bytecode}
  $8CA3  AC 4C 8C                   CALL_abs               $8C4C (show_final_the_end) {bytecode}
  $8CA6  CF                         RETURN

