// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8003
// (body @ $8008)

word sub_8003(void) {
    *(byte*)(fp - 1) = ((unsigned)(mem_782E & 240) >> 4);    // $8011
    *(byte*)&local11 = (mem_782E & 15);    // $8019
    if ((*(byte*)(fp - 1) == 2)) {    // $8021
    if (!((*(byte*)&local11 == 5))) goto L_8032;    // $8029
    phi_8051_0 = 231;    // $802F
    } else {
    if (!((*(byte*)(fp - 1) == 5))) goto L_8048;    // $8037
    if (!((*(byte*)&local11 == 5))) goto L_8048;    // $803F
    phi_8051_0 = 245;    // $8045
    goto L_8051;    // $8045
L_8048:
    phi_8051_0 = *(byte*)((*(byte*)(fp - 1) + 0x9E4E));    // $8050
    }
L_8051:
    return vm_syscall(2, 2, phi_8051_0);    // $8057
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8058
// (body @ $805D)

word sub_8058(void) {
    play_record_theme(mem_782F);    // $8060
    mem_7C82 = 255;    // $8067
    sub_8C60(mem_782F, 1);    // $806E
    mem_782E = 255;    // $8075
    goto L_8152;    // $8078
L_807B:
    local11 = *(word*)((mem_782A + 4));    // $8080
    if (*(word*)((mem_782A + 4))) goto L_808A;    // $8081
    sub_9712();    // $8084
    goto L_80A4;    // $8087
L_808A:
    if (list_contains(local11, mem_782F)) {    // $8092
    mem_782E = 128;    // $8098
    sub_8003();    // $809B
    mem_782E = 255;    // $80A1
    }
L_80A4:
    sub_96E5();    // $80A4
    draw_fmt_mode1_c69d(0x9E58, draw_entity_name(mem_782C, 0), (((unsigned)(mem_782F - 0x73F4) / (unsigned)25) + 1));    // $80BF
    sub_998E();    // $80C3
    switch (mem_782E) {    // $80C9
    case 255:
        if (!(sub_F412(2, 240, 0xAE65))) goto L_8104;    // $80DD
        sub_96E5();    // $80E0
        sub_8DE3(mem_782F);    // $80E6
        goto L_8104;    // $80EA
L_80ED:
        phi_val_8129 = 1;    // $80EE
        goto L_8129;    // $80EE
    default:
        sub_8003();    // $80F1
        if ((mem_782E == 144)) {    // $80FB
        mem_782E = 255;    // $8101
        }
    }
L_8104:
    if (!((mem_7831 & 1))) goto L_8152;    // $8109
    play_current_record_theme();    // $810C
    sub_9C38();    // $810F
    reset_turn_counters();    // $8112
    sub_97A3();    // $8115
    sub_E0B4();    // $8118
    if ((*(byte*)((mem_782F + 16)) & 128)) goto L_80ED;    // $8125
    phi_val_8129 = 0;    // $8128
L_8129:
    if (phi_val_8129) goto L_813A;    // $8129
    mem_7C82 = 255;    // $812F
L_813A:
    sub_8C60(mem_782F, 1);    // $8136
    mem_785E = mem_782F;    // $813D
    mem_7831 = (mem_7831 & 254);    // $8148
L_8152:
    play_record_theme(mem_782F);    // $814E
    if (((*(byte*)((mem_782F + 16)) & 128) ? 1 : 0)) goto L_818D;    // $8164
    if ((sub_D8BA(mem_782F) ? 0 : 1)) goto L_818D;    // $8176
    if (sub_8E59()) goto L_818D;    // $817C
    if ((sub_D8BA(mem_782F) == mem_782A)) goto L_807B;    // $818A
L_818D:
    mem_782E = 255;    // $8190
    return 255;    // $8193
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8194
// (body @ $8199)

word sub_8194(void) {
    local11 = 0x7807;    // $819C
    if ((mem_7845 & 32)) {    // $81A3
    local11 = (local11 + (mem_7829 << 1));    // $81AD
    mem_7845 = (mem_7845 & 223);    // $81B6
    } else {
    mem_7829 = 0;    // $81BD
    goto L_8283;    // $81C0
L_81C3:
    if (!(*(word*)(mem_782A))) goto L_8276;    // $81C7
    if (!(sub_8E59())) goto L_81DC;    // $81CD
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 254);    // $81DB
L_81DC:
    sub_F412(2, 224, 0xA57A, 4);    // $81E4
    draw_fmt_mode1_c69d(0x9E82, (mem_7829 + 1), draw_entity_name(*(word*)(mem_782A), 0));    // $81FB
    if (!(is_province_flag_set(mem_782A))) goto L_820C;    // $8206
L_820C:
    reset_turn_counters();    // $8209
    phi_val_8254 = (mem_782A + 2);    // $8210
    goto L_8254;    // $8210
L_8213:
    if ((sub_D8BA(mem_782F) != mem_782A)) goto L_825E;    // $821E
    mem_782C = *(word*)(mem_782A);    // $8225
    if (((*(byte*)((mem_782F + 16)) & 128) ? 1 : 0)) goto L_8251;    // $823A
    if (!(((*(byte*)((mem_782F + 15)) != 255) ? 1 : 0))) goto L_828C;    // $824E
L_8251:
    phi_val_8254 = mem_782F;    // $8251
L_8254:
    mem_782F = *(word*)(phi_val_8254);    // $8255
    if (mem_782F) goto L_8213;    // $825B
L_825E:
    if (!(is_province_flag_set(mem_782A))) goto L_8276;    // $8265
    if (!((mem_7C81 & 15))) goto L_8273;    // $826D
L_8273:
    reset_turn_counters();    // $8270
L_8276:
    sub_9779();    // $8273
    local11 = (local11 + 2);    // $8278
    mem_7829 = (mem_7829 + 1);    // $827F
    }
L_8283:
    mem_782A = *(word*)(local11);    // $8285
    if (*(word*)(local11)) goto L_81C3;    // $8288
    return *(word*)(local11);    // $828B
L_828C:
    mem_785E = mem_782F;    // $828F
    if (is_province_flag_set(mem_782A)) {    // $8299
    if (((*(byte*)((mem_782F + 16)) & 4) ? 1 : 0)) goto L_82B5;    // $82AC
    sub_8058();    // $82AF
    } else {
    *(byte*)&local9 = 0;    // $82B6
    if ((mem_7C81 & 15)) goto L_830B;    // $82BE
    local8 = get_record_map_coord(mem_782F, 0);    // $82C9
    local7 = get_record_map_coord(mem_782F, 1);    // $82D2
    vm_syscall(24, (local8 - 1), local7, 1, 1, 0, (fp - 5), 255);    // $82E3
    *(byte*)&local10 = (*(byte*)(fp - 5) ^ 192);    // $82EE
    vm_syscall(8, (local8 - 1), local7, 1, 1, 0, &local10, 255);    // $8300
    *(byte*)&local9 = 1;    // $8305
    goto L_8316;    // $8308
L_830B:
L_8316:
    sub_F412(2, 240, 0xAF3A);    // $8312
    *(byte*)(fp - 3) = mem_782E;    // $8319
    mem_782E = 240;    // $831F
    vm_syscall(2, 2, 228);    // $8327
    mem_782E = *(byte*)(fp - 3);    // $832E
    if ((mem_7C81 & 15)) goto L_8352;    // $8336
    if (!(*(byte*)&local9)) goto L_8352;    // $833C
    }
L_8352:
    vm_syscall(8, (local8 - 1), local7, 1, 1, 0, (fp - 5), 255);    // $834E
    mem_785E = 0;    // $8353
    if (!(sub_8E59())) goto L_836B;    // $8359
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 254);    // $8367
    goto L_825E;    // $8368
L_836B:
    if ((sub_D8BA(mem_782F) ? 0 : 1)) goto L_8388;    // $837A
    if (!((*(byte*)((mem_782A + 7)) & 16))) goto L_8251;    // $8385
L_8388:
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 239);    // $8393
    goto L_820C;    // $8394
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8397
// (body @ $839C)

word sub_8397(void) {
    draw_date_header();    // $839C
    return sub_8194();    // $83A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83A3
// (body @ $83A8)

word sub_83A3(word arg1, word arg2) {
    if ((arg2 < 0)) {    // $83AB
    phi_ret_83c2 = sub_D83B(arg1, (-arg2));    // $83B6
    } else {
    phi_ret_83c2 = sub_D802(arg1, arg2, 100);    // $83BE
    }
L_83C2:
    return phi_ret_83c2;    // $83C2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83C3
// (body @ $83C8)

word sub_83C3(word arg1, word arg2) {
    return sub_83A3((arg1 + 6), arg2);    // $83D0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83D1
// (body @ $83D6)

word sub_83D1(word arg1, word arg2, word arg3) {
    return sub_83A3(((((unsigned)(arg2 - 0x71D4) / (unsigned)34) + arg1) + 14), arg3);    // $83E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83E8
// (body @ $83ED)

word sub_83E8(void) {
    *(byte*)(fp - 1) = 0;    // $83EE
    phi_val_840a = (mem_782F + 2);    // $83F5
    while (*(word*)(fp - 3)) {    // $840A
        if (pred_active_undammed(*(word*)(fp - 3))) {    // $83FE
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8405
        }
L_8408:
        phi_val_840a = *(word*)(fp - 3);    // $8408
        *(word*)(fp - 3) = *(word*)(phi_val_840a);    // $840B
    }
    return *(byte*)(fp - 1);    // $8415
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8416
// (body @ $841B)

word sub_8416(word arg1) {
    if (!(arg1->town)) return sub_D7A8(*(byte*)((*(word*)(arg1) + 4)), 80);    // $841E
    return *(byte*)((arg1->town + 4));    // $8432
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8433
// (body @ $8438)

word sub_8433(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)((((unsigned)*(byte*)((mem_782A + 6)) >> 1) + ((unsigned)*(byte*)((arg3 + 4)) >> 1)) + sub_8416(mem_782A)) >> 1) + sub_D7C5(20));    // $845C
    sub_D83B((fp - 1), (((unsigned)(((((unsigned)*(byte*)((arg1 + 6)) >> 1) + ((unsigned)*(byte*)((arg2 + 8)) >> 1)) + ((unsigned)*(byte*)((mem_7D42 + 4)) >> 1)) + sub_8416(arg1)) / (unsigned)3) + (mem_7844 * 3)));    // $848D
    return *(byte*)(fp - 1);    // $8494
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8495
// (body @ $849A)

word sub_8495(word arg1, word arg2) {
    return sub_F412(2, 224, 0xB998, arg1, arg2);    // $84A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $84A8
// (body @ $84AD)

word sub_84A8(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)((((sub_8495(arg2, *(word*)(sub_D8A3(arg2))) << 1) + *(byte*)((mem_782A + 6))) + *(byte*)((arg3 + 6))) + sub_8416(mem_782A)) >> 2) + sub_D7C5(20));    // $84DD
    sub_D83B((fp - 1), (((unsigned)((((unsigned)get_entity_namefield_byte(arg2, 0) >> 1) + *(byte*)((arg2 + 8))) + *(byte*)((arg1 + 6))) / (unsigned)3) + (mem_7844 * 3)));    // $8503
    return *(byte*)(fp - 1);    // $850A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $850B
// (body @ $8510)

word sub_850B(word arg1, word arg2, word arg3) {
    if ((((unsigned)mem_6009 >= (unsigned)16) || (*(byte*)((arg2 + 2)) & 2))) {    // $851E
    *(byte*)(fp - 1) = 0;    // $8522
    } else {
    *(byte*)(fp - 1) = ((((unsigned)*(byte*)((arg3 + 6)) / (unsigned)5) + get_entity_namefield_byte(arg2, 2)) + 100);    // $8538
    }
L_8558:
    sub_D83B((fp - 1), (((mem_7844 * 5) + *(byte*)((arg2 + 8))) + get_entity_namefield_byte(arg2, 0)));    // $8554
    return *(byte*)(fp - 1);    // $855B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $855C
// (body @ $8561)

word sub_855C(word arg1, word arg2) {
    *(byte*)(fp - 1) = (((((unsigned)(*(byte*)((mem_782A + 6)) + *(byte*)((arg2 + 4))) >> 1) + sub_8416(mem_782A)) + sub_D7C5(30)) + 25);    // $8583
    sub_D83B((fp - 1), ((sub_8416(arg1) << 1) + (mem_7844 * 3)));    // $8599
    return *(byte*)(fp - 1);    // $85A0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $85A1
// (body @ $85A6)

word sub_85A1(word arg1, word arg2) {
    *(byte*)(fp - 1) = ((((unsigned)(*(byte*)((mem_782A + 6)) + *(byte*)((mem_782C + 6))) >> 1) + (50 - ((unsigned)sub_8495(mem_782C, *(word*)(arg1)) >> 1))) + ((unsigned)*(byte*)((arg2 + 6)) / (unsigned)3));    // $85D1
    sub_D83B((fp - 1), ((mem_7844 * 5) + *(byte*)(((((unsigned)(mem_782A - 0x71D4) / (unsigned)34) + arg1) + 14))));    // $85EF
    return *(byte*)(fp - 1);    // $85F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $85F7
// (body @ $85FC)

word sub_85F7(word arg1, word arg2, word arg3, word arg4) {
    if (!(sub_96A1(arg1, 1))) return 0;    // $8602
    *(byte*)(fp - 1) = (((unsigned)((((*(byte*)(((((unsigned)(arg4 - 0x71D4) / (unsigned)34) + arg1) + 14)) << 1) + *(byte*)((mem_782A + 6))) + *(byte*)((arg2 + 6))) + get_entity_namefield_byte(*(word*)(arg1), *(byte*)&arg3)) / (unsigned)3) + ((4 - mem_7844) * 3));    // $863E
    sub_D83B((fp - 1), *(byte*)(((((unsigned)(mem_782A - 0x71D4) / (unsigned)34) + arg1) + 14)));    // $8654
    return *(byte*)(fp - 1);    // $865B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $865C
// (body @ $8661)

word sub_865C(word arg1, word arg2) {
    return sub_85F7(arg1, arg2, 2, sub_D8BA(mem_7BF2));    // $8670
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8671
// (body @ $8676)

word sub_8671(word arg1, word arg2) {
    if ((arg1 == mem_7C10)) {    // $867B
    } else {
    }
L_868C:
    *(byte*)(fp - 1) = sub_85F7(arg1, arg2, 1, mem_7C07);    // $868C
    return *(byte*)(fp - 1);    // $8692
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8693
// (body @ $8698)

word sub_8693(word arg1, word arg2) {
    *(byte*)&local11 = ((unsigned)(mem_782A - 0x71D4) / (unsigned)34);    // $86A2
    *(byte*)(fp - 1) = ((unsigned)(*(byte*)((mem_782A + 6)) + *(byte*)((arg2 + 6))) >> 1);    // $86B2
    sub_D83B((fp - 1), (((unsigned)*(byte*)(((*(byte*)&local11 + arg1) + 14)) / (unsigned)3) + (mem_7844 * 5)));    // $86CB
    if ((*(byte*)((arg1 + 8)) == *(byte*)&local11)) {    // $86D8
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) * 2);    // $86E1
    }
L_86E4:
    if ((*(byte*)((arg1 + 9)) == *(byte*)&local11)) {    // $86ED
    *(byte*)(fp - 1) = ((unsigned)*(byte*)(fp - 1) / (unsigned)3);    // $86F6
    }
L_86F9:
    return *(byte*)(fp - 1);    // $86FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $86FD
// (body @ $8702)

word sub_86FD(word arg1) {
    local11 = arg1->rice;    // $8705
    *(byte*)(fp - 3) = 0;    // $8707
    while (local11) {    // $8718
        local11 = *(word*)(local11);    // $870F
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8714
    }
    return *(byte*)(fp - 3);    // $871F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8720
// (body @ $8725)

word sub_8720(word arg1, word arg2) {
    *(byte*)(fp - 1) = (((unsigned)*(byte*)((arg2 + 4)) / (unsigned)3) + ((unsigned)*(byte*)((arg2 + 6)) >> 1));    // $8732
    sub_D83B((fp - 1), sub_D7C5(20));    // $8740
    if (arg1->rice) goto L_874E;    // $8747
    phi_ret_8751 = 0;    // $874B
    goto L_8751;    // $874B
L_874E:
    phi_ret_8751 = *(byte*)(fp - 1);    // $874E
L_8751:
    return phi_ret_8751;    // $8751
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8752
// (body @ $8757)

word sub_8752(word arg1, word arg2, word arg3, word arg4) {
    local11 = (arg1 + 4);    // $8759
    switch (*(byte*)&arg3) {    // $875D
    case 0:
L_8774:
        phi_val_8776 = (*(byte*)(local11) + *(byte*)((local11 + 2)));    // $8775
L_8776:
        local10 = phi_val_8776;    // $8776
        return sub_D763(*(byte*)&arg4, (*(byte*)((mem_782A + 6)) + local10), ((mem_7844 + 3) * 50));    // $878F
    case 1:
L_8799:
        phi_val_8776 = ((*(byte*)((local11 + 1)) * 3) - *(byte*)((local11 + 2)));    // $879B
        goto L_8776;    // $879B
    case 2:
        goto L_8799;    // $87B7
    default:
        goto L_8774;    // $87C4
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $87C7
// (body @ $87CC)

word sub_87C7(word arg1, word arg2, word arg3) {
    if (!((*(byte*)((arg1 + 2)) & 2))) goto L_87F0;    // $87D1
    goto L_883D;    // $87ED
L_87F0:
    if (!(((get_entity_namefield_word(*(word*)(sub_D8A3(arg1)), 0) & get_entity_namefield_word(arg1, 0)) || (*(byte*)((arg1 + 8)) == 100)))) goto L_8815;    // $880E
    goto L_8828;    // $8812
L_8815:
L_8828:
    *(byte*)(fp - 1) = sub_8752(arg1, arg2, *(byte*)&arg3, (100 - *(byte*)((arg1 + 8))));    // $8828
    if (!(is_list_head(arg2))) goto L_8840;    // $8830
L_883D:
    dsel_883d = (*(byte*)((arg1 + 10)) == ((unsigned)(mem_782A - 0x71D4) / (unsigned)34));    // $883D
    *(byte*)(fp - 1) = (dsel_883d ? 100 : sub_D7A8(*(byte*)(fp - 1), 110));    // $883D
L_8840:
    return *(byte*)(fp - 1);    // $8843
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8844
// (body @ $8849)

word sub_8844(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = sub_8752(arg1, arg2, *(byte*)&arg3, ((120 - ((unsigned)sub_8495(arg1, mem_782C) >> 1)) - sub_D7C5(10)));    // $886B
    if ((*(byte*)((arg1 + 2)) & 2)) {    // $8873
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) * 2);    // $887C
    }
L_887F:
    return *(byte*)(fp - 1);    // $8882
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8883
// (body @ $8888)

word sub_8883(word arg1, word arg2, word arg3, word arg4) {
    mem_7D2F = (mem_7D2F + 1);    // $888C
    *(byte*)&local11 = ((((unsigned)((unsigned)mem_7D2F >> 3) % (unsigned)3) << 1) << 1);    // $8898
    *(byte*)(fp - 1) = (mem_7BF1 | (*(byte*)&arg3 ? 64 : 0));    // $88AD
    if (*(byte*)&arg4) {    // $88B3
    phi_push_88cd = (*(byte*)&local11 + (*(byte*)&arg3 ? 108 : 107));    // $88C9
    } else {
    phi_push_88cd = 0;    // $88CC
    }
L_88CD:
    vm_syscall(9, 60, (arg1 + -4), (*(byte*)&arg4 ? (arg2 + -8) : 248), *(byte*)(fp - 1), phi_push_88cd);    // $88E9
    if (*(byte*)&arg4) {    // $88F0
    phi_push_890a = (*(byte*)&local11 + (*(byte*)&arg3 ? 107 : 108));    // $8906
    } else {
    phi_push_890a = 0;    // $8909
    }
L_890A:
    vm_syscall(9, 61, (arg1 + 4), (*(byte*)&arg4 ? (arg2 + -8) : 248), *(byte*)(fp - 1), phi_push_890a);    // $8925
    if (*(byte*)&arg4) {    // $892C
    phi_push_8946 = (*(byte*)&local11 + (*(byte*)&arg3 ? 110 : 109));    // $8942
    } else {
    phi_push_8946 = 0;    // $8945
    }
L_8946:
    vm_syscall(9, 62, (arg1 + -4), (*(byte*)&arg4 ? arg2 : 248), *(byte*)(fp - 1), phi_push_8946);    // $8960
    if (*(byte*)&arg4) {    // $8967
    phi_push_8981 = (*(byte*)&local11 + (*(byte*)&arg3 ? 109 : 110));    // $897D
    } else {
    phi_push_8981 = 0;    // $8980
    }
L_8981:
    return vm_syscall(9, 63, (arg1 + 4), (*(byte*)&arg4 ? arg2 : 248), *(byte*)(fp - 1), phi_push_8981);    // $899E
    }
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $899F
// (body @ $89A4)

word sub_899F(word arg1) {
    sub_96E5();    // $89A4
    set_text_color_clamp3(1);    // $89A8
    if (((unsigned)arg1 > (unsigned)30)) {    // $89B0
    draw_fmt_mode1(*(word*)((((arg1 + -31) << 1) + 0xDE5F)));    // $89BD
    } else {
    *(byte*)(fp - 1) = vm_syscall(4, 2);    // $89CA
    vm_syscall(3, 2, 250);    // $89D2
    draw_fmt_mode1(*(word*)(((arg1 << 1) + 0xB33A)));    // $89DE
    }
L_89EC:
    vm_syscall(3, 2, *(byte*)(fp - 1));    // $89E8
    return sfx_confirm();    // $89EF
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $89F0
// (body @ $89F5)

word sub_89F0(void) {
    sub_F412(2, 224, 0xA57A, 3);    // $89FD
    return read_button_p0(0x7D7A);    // $8A08
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A09
// (body @ $8A0E)

word sub_8A09(word arg1) {
    sub_F412(2, 224, 0xA24E, 2, 21, arg1);    // $8A19
    return sub_89F0();    // $8A20
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A21
// (body @ $8A26)

word sub_8A21(word arg1) {
    read_banked_data(2, 245, ((*(byte*)&arg1 << 1) + 0xAF04), (fp - 92), 2);    // $8A38
    read_banked_data(2, 245, *(word*)(fp - 92), (fp - 90), 85);    // $8A48
    return sub_E157(0x7D7A, (fp - 90));    // $8A57
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A58
// (body @ $8A5D)

word sub_8A58(void) {
    if (mem_7D4F) goto L_8A7E;    // $8A60
    sub_F412(2, 224, 0xA24E, 2, 21, get_entity_namefield_word(mem_7D38, 1));    // $8A76
    mem_7D4F = 1;    // $8A7B
L_8A7E:
    return sub_89F0();    // $8A81
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A82
// (body @ $8A87)

word sub_8A82(word arg1, word arg2) {
    sub_E140(0x7D7A, 0x9EA6);    // $8A8D
    sub_E157(0x7D7A, draw_entity_name(*(word*)(sub_D8BA(arg2)), 0));    // $8AA1
    switch ((*(byte*)&arg1 - 1)) {    // $8AA9
    case 0:
    case 1:
    case 2:
        phi_8ac3_0 = *(word*)((((*(byte*)&arg1 - 1) << 1) + 0xDEA0));    // $8AC2
L_8AC3:
        sub_E157(0x7D7A, phi_8ac3_0);    // $8AC6
        sub_8A58();    // $8ACA
        return sfx_confirm();    // $8AD0
    case 3:
        phi_8ac3_0 = mem_DEA4;    // $8AD4
        goto L_8AC3;    // $8AD4
    default:
        return sfx_confirm();    // $8AD7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8AD8
// (body @ $8ADD)

word sub_8AD8(word arg1) {
    *(byte*)(fp - 1) = mem_782E;    // $8AE0
    mem_782E = 192;    // $8AE6
    mem_782E = (mem_782E | ((unsigned)(arg1 - 0x73F4) / (unsigned)25));    // $8AF7
    vm_syscall(2, 2, 230);    // $8AFF
    mem_782E = *(byte*)(fp - 1);    // $8B06
    return *(byte*)(fp - 1);    // $8B09
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8B0A
// (body @ $8B0F)

word sub_8B0A(word arg1) {
    sub_F412(2, 240, 0xB1F5);    // $8B16
    set_cursor_clamped(2, 9);    // $8B1C
    draw_fmt(0x9EA8, draw_record_icon(arg1, 0), (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $8B34
    if ((sub_D8BA(arg1) ? 0 : 1)) {    // $8B45
    vm_syscall(7, 9, 5, 22, 6, 0, 0);    // $8B50
    set_cursor_clamped(14, 6);    // $8B56
    read_button_p0(0x9EB9);    // $8B5D
    set_cursor_clamped(14, 7);    // $8B63
    read_button_p0(0x9EBE);    // $8B6A
    } else {
    sub_F412(2, 224, 0xA24E, 9, 5, get_entity_namefield_word(arg1->debt, 1));    // $8B84
    set_cursor_clamped(14, 5);    // $8B8A
    draw_fmt(0x9EC8);    // $8B91
    set_cursor_clamped(15, 6);    // $8B97
    local11 = *(word*)(sub_D8BA(arg1));    // $8BA2
    draw_fmt(0x9ECE, draw_entity_name(*(word*)(sub_D8BA(arg1)), 2));    // $8BAC
    set_cursor_clamped(15, 7);    // $8BB2
    local11 = *(word*)(sub_D8BA(arg1));    // $8BBD
    draw_fmt(0x9ED3, draw_entity_name(*(word*)(sub_D8BA(arg1)), 3));    // $8BC7
    set_cursor_clamped(14, 8);    // $8BCD
    draw_fmt(0x9ED8);    // $8BD4
    set_cursor_clamped(15, 9);    // $8BDA
    local11 = arg1->debt;    // $8BE2
    draw_fmt(0x9EE1, draw_entity_name(arg1->debt, 2));    // $8BEC
    set_cursor_clamped(15, 10);    // $8BF2
    local11 = arg1->debt;    // $8BFA
    draw_fmt(0x9EE6, draw_entity_name(arg1->debt, 3));    // $8C04
    local11 = *(word*)((sub_D8BA(arg1) + 4));    // $8C0F
    if (!(*(word*)((sub_D8BA(arg1) + 4)))) goto L_8C57;    // $8C10
    if (!(list_contains(local11, arg1))) goto L_8C57;    // $8C19
    set_cursor_clamped(22, 5);    // $8C1F
    draw_fmt(0x9EEB);    // $8C26
    set_cursor_clamped(23, 6);    // $8C2D
    draw_fmt(0x9EF3, draw_entity_name(local11, 2));    // $8C3B
    set_cursor_clamped(23, 7);    // $8C42
    draw_fmt(0x9EF8, draw_entity_name(local11, 3));    // $8C50
    goto L_8C5A;    // $8C54
L_8C57:
    }
L_8C5A:
    sub_9712();    // $8C57
    return sub_978A(1);    // $8C5F
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8C60
// (body @ $8C65)

word sub_8C60(word arg1, word arg2) {
    sub_97A3();    // $8C65
    read_button_p0(0x9EFD);    // $8C6B
    *(byte*)(fp - 1) = (mem_7C81 & 15);    // $8C74
    *(byte*)&local11 = ((unsigned)(mem_7C81 & 240) >> 4);    // $8C80
    if ((*(byte*)(fp - 1) != 1)) {    // $8C88
    fade_out_palette(0, 16);    // $8C8E
    }
L_8C95:
    sub_E1F2();    // $8C92
    if (*(byte*)&local11) goto L_8CA8;    // $8C98
    vram_buffer_free(2, 3, 28, 24);    // $8CA1
    goto L_8CBB;    // $8CA5
L_8CA8:
    if ((*(byte*)(fp - 1) != 1)) {    // $8CAD
    }
L_8CBB:
    sub_F412(2, 240, 0xB23B);    // $8CB7
    if (*(byte*)&arg2) {    // $8CBE
    }
L_8CC6:
    sub_8B0A(arg1);    // $8CC2
    sub_8AD8(arg1);    // $8CC7
    if ((*(byte*)(fp - 1) != 1)) {    // $8CD0
    }
L_8CDA:
    fade_in_palette(0, 16);    // $8CD6
    mem_7C81 = 241;    // $8CDD
    return read_button_p0(0x9F04);    // $8CE7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8CE8
// (body @ $8CED)

word sub_8CE8(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 1);    // $8CF4
    return *(byte*)((arg1 + 2));    // $8CF5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8CF6
// (body @ $8CFB)

word sub_8CF6(word arg1, word arg2, word arg3, word arg4) {
    local11 = *(word*)((sub_D8BA(mem_782F) + 4));    // $8D04
    if (!(local11)) goto L_8D14;    // $8D06
    if (list_contains(local11, mem_782F)) goto L_8D16;    // $8D11
L_8D14:
    return 1;    // $8D15
L_8D16:
    if ((((unsigned)sub_D7C5(100) < (unsigned)((100 - *(byte*)((local11 + 4))) << 1)) ? 1 : 0)) {    // $8D30
    if (!(*(byte*)&arg4)) goto L_8D4D;    // $8D36
    if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $8D4A
L_8D4D:
    *(byte*)&arg1 = (*(byte*)&arg1 ? 0 : 1);    // $8D58
    }
    }
L_8D5B:
    *(byte*)(fp - 3) = vm_syscall(4, 2);    // $8D61
    vm_syscall(3, 2, 249);    // $8D69
    sub_E140(0x7D7A, *(word*)(((((*(byte*)&arg1 ? 1 : 0) + arg2) << 1) + 0xB8C4)));    // $8D84
    sub_8A09(get_entity_namefield_word(local11, 1));    // $8D8F
    wait_blink(1);    // $8D94
    sub_F412(2, 224, 0xAB6F, 10, 8, 4);    // $8DA2
    set_cursor_in_window(0, 0);    // $8DA8
    read_button_p0(0x9F0C);    // $8DAF
    draw_fmt_mode1(*(word*)(((arg3 << 1) + 0xB8C4)));    // $8DBB
    vm_syscall(3, 2, *(byte*)(fp - 3));    // $8DC5
    set_cursor_in_window(0, 6);    // $8DCB
    *(byte*)&local10 = prompt_confirm();    // $8DD2
    sub_97A3();    // $8DD5
    read_button_p0(0x9F13);    // $8DDB
    return *(byte*)&local10;    // $8DE2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8DE3
// (body @ $8DE8)

word sub_8DE3(word arg1) {
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 128);    // $8DF2
    return *(byte*)((arg1 + 16));    // $8DF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8DF4
// (body @ $8DF9)

word sub_8DF4(word arg1) {
    *(byte*)(fp - 1) = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $8E08
    if ((!(((unsigned)sub_F412(2, 224, 0xBB75, mem_782F, 1) > (unsigned)2)))) return ((unsigned)sub_F412(2, 224, 0xBB75, mem_782F, 1) <= (unsigned)2);    // $8E0D
    mem_7916 = 1;    // $8E12
    return sub_F412(2, 224, 0xB1D6, *(byte*)&arg1, *(byte*)(fp - 1), 1);    // $8E29
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E2A
// (body @ $8E2F)

word sub_8E2A(word arg1, word arg2) {
    return ((*(byte*)((arg1 + 33)) == ((unsigned)(arg2 - 0x71D4) / (unsigned)34)) || (*(byte*)((arg2 + 33)) == ((unsigned)(arg1 - 0x71D4) / (unsigned)34)));    // $8E58
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E59
// (body @ $8E5E)

word sub_8E59(void) {
    return ((*(byte*)((mem_782A + 7)) & 1) ? 1 : 0);    // $8E6D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E6E
// (body @ $8E73)

word sub_8E6E(word arg1, word arg2) {
    read_banked_data(2, 244, ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) * 6) + 0xA004), &local9, 6);    // $8E8B
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)6)) {    // $8EAD
        if ((!(((*(byte*)&arg2 + 1) != *(byte*)((*(byte*)(fp - 7) + &local9)))))) return 1;    // $8EA4
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $8EAD
    }
    return 0;    // $8EB9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8EBA
// (body @ $8EBF)

word sub_8EBA(word arg1) {
    if ((sub_D8BA(arg1) ? 0 : 1)) goto L_8EFB;    // $8ECC
    if (((sub_D8BA(arg1) == sub_D8BA(mem_782F)) ? 1 : 0)) goto L_8EFB;    // $8EE6
    if (((*(byte*)((arg1 + 15)) != 255) ? 1 : 0)) {    // $8EF8
L_8EFB:
    phi_ret_8f00 = 0;    // $8EFC
    } else {
    phi_ret_8f00 = 1;    // $8EFF
    }
L_8F00:
    return phi_ret_8f00;    // $8F00
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F01
// (body @ $8F06)

word sub_8F01(void) {
    return ((*(byte*)((mem_782F + 17)) & 3) ? 1 : 0);    // $8F16
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F17
// (body @ $8F1C)

word sub_8F17(void) {
    if (sub_8E59()) goto L_8F34;    // $8F1F
    if ((sub_D8BA(mem_782F) ? 0 : 1)) {    // $8F31
L_8F34:
    phi_ret_8f39 = 1;    // $8F35
    } else {
    phi_ret_8f39 = 0;    // $8F38
    }
L_8F39:
    return phi_ret_8f39;    // $8F39
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F3A
// (body @ $8F3F)

word sub_8F3A(void) {
    phi_ret_8f87 = (*(byte*)((mem_782A + 30)) != 255);    // $8F49
    if (phi_ret_8f87) {    // $8F49
    phi_ret_8f87 = (((unsigned)(sub_D8BA(((*(byte*)((mem_782A + 31)) * 25) + 0x73F4)) - 0x71D4) / (unsigned)34) != *(byte*)((mem_782A + 32)));    // $8F6E
    if (phi_ret_8f87) {    // $8F6E
    *(byte*)((mem_782A + 30)) = 255;    // $8F7A
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 247);    // $8F86
    phi_ret_8f87 = *(byte*)((mem_782A + 7));    // $8F86
    }
    }
L_8F87:
    return phi_ret_8f87;    // $8F87
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F88
// (body @ $8F8D)

word sub_8F88(void) {
    *(byte*)(fp - 1) = 0;    // $8F8E
    *(word*)(fp - 3) = 0x73F4;    // $8F94
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $8FBE
        if ((!(((*(byte*)((*(word*)(fp - 3) + 15)) == 255) ? 1 : 0)))) return 0;    // $8FA9
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8FB2
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $8FBA
    }
    return 1;    // $8FC8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8FC9
// (body @ $8FCE)

word sub_8FC9(word arg1) {
    // ext_op ext_op_F4EF
    // ext_op ext_op_F5A3
    // ext_op ext_op_F4EF
    // ext_op ext_op_F2C1
    // ext_op ext_op_F5AC
    // ext_op ext_op_F37F
    // ext_op ext_op_F569
    // TODO: UNK
    // TODO: op_FF
    // ext_op ext_op_F4EF
    // ext_op ext_op_F5A3
    // ext_op ext_op_F54D
    // TODO: UNK
    // TODO: op_FF
    // ext_op ext_op_F5AC
    // ext_op ext_op_F2F0
    // ext_op ext_op_F4F3
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - *(byte*)((mem_782F + 24)));    // $9009
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) + arg1);    // $9013
    return *(word*)((mem_782F + 10));    // $9014
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9015
// (body @ $901A)

word sub_9015(word arg1, word arg2) {
    if ((!((*(byte*)((arg1 + 8)) != 100)))) return 0;    // $9020
    if (arg2) goto L_902C;    // $9026
    arg2 = 100;    // $902B
L_902C:
    return (((unsigned)(*(byte*)((*(word*)((mem_782F + 2)) + 6)) * arg2) / (unsigned)0x0190) + sub_D7C5(2));    // $9041
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9042
// (body @ $9047)

word sub_9042(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)*(byte*)((arg1 + 6)) >> 1) + *(byte*)((arg1 + 4)));    // $9052
    arg2 = sub_D7A8(arg2, (100 - ((unsigned)*(byte*)&arg3 >> 1)));    // $9065
    *(byte*)(fp - 1) = sub_D5D1(((unsigned)sub_D5D1((*(byte*)(fp - 1) * arg2)) / (unsigned)((unsigned)(mem_7844 + 1) >> 1)));    // $907E
    sub_D83B((fp - 1), mem_7844);    // $9089
    return *(byte*)(fp - 1);    // $9090
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9091
// (body @ $9096)

word sub_9091(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((mem_782F + 22)) < (unsigned)100)))) return 0;    // $909F
    return sub_9042(arg1, arg2, *(byte*)((mem_782F + 22)));    // $90B1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $90B2
// (body @ $90B7)

word sub_90B2(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((mem_782F + 20)) < (unsigned)100)))) return 0;    // $90C0
    return sub_9042(arg1, arg2, *(byte*)((mem_782F + 20)));    // $90D2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $90D3
// (body @ $90D8)

word sub_90D3(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = ((unsigned)(arg2 - 0x71D4) / (unsigned)34);    // $90E0
    *(byte*)&local11 = ((unsigned)(arg1 - 0x71D4) / (unsigned)34);    // $90EB
    // TODO: COMPL
    arg2->dams = (arg2->dams & (1 << *(byte*)&local11));    // $90FD
    // TODO: COMPL
    arg1->dams = (arg1->dams & (1 << *(byte*)(fp - 1)));    // $910D
    if ((*(byte*)((arg2 + 30)) == *(byte*)&local11)) {    // $9118
    *(byte*)((arg2 + 30)) = 255;    // $9122
    }
L_9123:
    if ((*(byte*)((arg1 + 30)) == *(byte*)(fp - 1))) {    // $912D
    *(byte*)((arg1 + 30)) = 255;    // $9137
    }
L_9138:
    sub_83D1(arg2, arg1, 20);    // $913C
    sub_83D1(arg1, arg2, 20);    // $9144
    phi_ret_917c = *(byte*)&arg3;    // $914B
    if (phi_ret_917c) {    // $914B
    phi_ret_917c = is_province_flag_set(arg2);    // $9153
    if (phi_ret_917c) {    // $9153
    sub_96E5();    // $9156
    draw_fmt_mode1_c69d(0x9F1A, draw_entity_name(*(word*)(arg2), 0));    // $9165
    draw_fmt_mode1_c69d(0x9F26, draw_entity_name(*(word*)(arg1), 0));    // $9175
    phi_ret_917c = sfx_confirm();    // $9179
    }
    }
L_917C:
    return phi_ret_917c;    // $917C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $917D
// (body @ $9182)

word sub_917D(word arg1, word arg2) {
    return sub_D763(arg1, (*(byte*)((arg2 + 6)) + 50), 0x2710);    // $9190
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9191
// (body @ $9196)

word sub_9191(void) {
    sub_D7F8((*(word*)((mem_7D4C + 2)) + 8), mem_7D44, 0x7530);    // $91A3
    *(byte*)(fp - 1) = (sub_917D(mem_7D44, mem_7D38) + sub_D7C5(3));    // $91B9
    sub_83D1(mem_782A, mem_7D4C, (-*(byte*)(fp - 1)));    // $91C7
    return sub_83D1(mem_7D4C, mem_782A, (-*(byte*)(fp - 1)));    // $91DA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $91DB
// (body @ $91E0)

word sub_91DB(word arg1, word arg2) {
    *(byte*)((arg1 + 9)) = 255;    // $91E6
    phi_val_9215 = (arg1 + 2);    // $91E9
    while (local11) {    // $9215
        if ((*(byte*)((local11 + 19)) != 255)) {    // $91F4
        if ((sub_D8BA(((*(byte*)((local11 + 19)) * 25) + 0x73F4)) == arg2)) {    // $9209
        *(byte*)((local11 + 19)) = 255;    // $9213
        }
        }
L_9214:
        phi_val_9215 = local11;    // $9214
        local11 = *(word*)(phi_val_9215);    // $9216
    }
    return local11;    // $921B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $921C
// (body @ $9221)

word sub_921C(void) {
    *(byte*)(fp - 1) = ((unsigned)(mem_782A - 0x71D4) / (unsigned)34);    // $922B
    *(byte*)&local11 = ((unsigned)(mem_7D4C - 0x71D4) / (unsigned)34);    // $9238
    *(byte*)((mem_782A + 33)) = *(byte*)&local11;    // $9244
    local10 = ((*(byte*)&local11 + mem_782A) + 14);    // $924D
    *(byte*)(local10) = sub_D7A8(*(byte*)(local10), 10);    // $9257
    local10 = ((*(byte*)(fp - 1) + mem_7D4C) + 14);    // $9260
    *(byte*)(local10) = sub_D7A8(*(byte*)(local10), 10);    // $926A
    sub_91DB(mem_782A, mem_7D4C);    // $9271
    return sub_91DB(mem_7D4C, mem_782A);    // $927F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9280
// (body @ $9285)

word sub_9280(void) {
    *(byte*)((mem_782A + 30)) = ((unsigned)(mem_7D4C - 0x71D4) / (unsigned)34);    // $9295
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 247);    // $92A1
    *(byte*)((mem_782A + 31)) = ((unsigned)(mem_7D3E - 0x73F4) / (unsigned)25);    // $92B2
    *(byte*)((mem_782A + 32)) = ((unsigned)(sub_D8BA(mem_7D3E) - 0x71D4) / (unsigned)34);    // $92C7
    return ((unsigned)(sub_D8BA(mem_7D3E) - 0x71D4) / (unsigned)34);    // $92C8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $92C9
// (body @ $92CE)

word sub_92C9(void) {
    *(word*)((mem_782A + 10)) = (*(word*)((mem_782A + 10)) | (1 << ((unsigned)(mem_7D4C - 0x71D4) / (unsigned)34)));    // $92E5
    *(word*)((mem_7D4C + 10)) = (*(word*)((mem_7D4C + 10)) | (1 << ((unsigned)(mem_782A - 0x71D4) / (unsigned)34)));    // $92FD
    sub_83D1(mem_782A, mem_7D4C, -20);    // $9306
    sub_83D1(mem_7D4C, mem_782A, -20);    // $9312
    sub_91DB(mem_782A, mem_7D4C);    // $931C
    return sub_91DB(mem_7D4C, mem_782A);    // $932A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $932B
// (body @ $9330)

word sub_932B(word arg1, word arg2) {
    sub_F412(2, 224, 0xA909, arg1);    // $9338
    phi_val_939a = 0x7BE1;    // $933F
    while (*(word*)(local10)) {    // $939A
        if ((sub_D8BA(local11) ? 0 : 1)) goto L_9398;    // $934F
        if (((sub_D8BA(arg1) == sub_D8BA(local11)) ? 1 : 0)) {    // $9367
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_9398;    // $9379
        sub_F412(2, 224, 0xAAC1, arg1, arg2);    // $9385
        sub_F412(2, 224, 0xAA33, local11, arg2);    // $9392
        return 1;    // $9397
        }
L_9398:
        phi_val_939a = (local10 + 2);    // $9399
        local10 = phi_val_939a;    // $939A
        local11 = *(word*)(local10);    // $939D
    }
    return 0;    // $93A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $93A3
// (body @ $93A8)

word sub_93A3(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 7) = list_position_status(arg2);    // $93AD
    if ((*(byte*)(fp - 7) == 4)) {    // $93B5
    sub_F412(2, 224, 0xA670, mem_782F, arg2);    // $93C3
    *(byte*)((arg2 + 7)) = *(byte*)((arg3 + 7));    // $93CD
    *(byte*)((arg2 + 8)) = 40;    // $93D3
    sub_F412(2, 224, 0xA7C9, arg2, sub_D8A3(arg3));    // $93E2
    if (!((*(byte*)((arg2 + 2)) & 2))) goto L_9487;    // $93EB
    local9 = ((*(byte*)((arg2 + 10)) * 34) + 0x71D4);    // $93F8
    if ((local9 != mem_782A)) goto L_9416;    // $93FE
    *(byte*)((arg2 + 8)) = 100;    // $9406
    sub_F412(2, 224, 0xA6E2, arg2);    // $940F
    goto L_9487;    // $9413
L_9416:
    if ((get_entity_namefield_word(arg2, 0) & get_entity_namefield_word(mem_782C, 0))) goto L_9461;    // $9427
    if (!(((unsigned)sub_8495(mem_782C, arg2) < (unsigned)sub_8495(*(word*)(local9), arg2)))) goto L_946E;    // $943D
    if (!((((unsigned)sub_D7C5(100) < (unsigned)(33 - ((unsigned)get_entity_namefield_byte(arg2, 0) / (unsigned)3))) ? 1 : 0))) goto L_946E;    // $945E
L_9461:
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 253);    // $946A
    goto L_9487;    // $946B
L_946E:
L_9487:
    sub_D802((arg2 + 8), sub_D7C5(20), (95 - sub_D7C5(10)));    // $9483
    *(byte*)((arg2 + 9)) = 1;    // $948B
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $9493
    phi_ret_958a = sub_F412(2, 224, 0xAA33, mem_782F, arg2);    // $94A3
    } else {
    if (!((*(byte*)(fp - 7) == 1))) goto L_9528;    // $94AB
    phi_val_94ff = *(word*)(arg2);    // $94B0
    while (local11) {    // $94FF
        local10 = *(word*)(local11);    // $94B5
        if ((((unsigned)sub_D7C5(100) < (unsigned)sub_87C7(local11, arg3, 3)) ? 1 : 0)) goto L_94EF;    // $94CE
        if (sub_932B(arg1, local11)) goto L_94FE;    // $94D7
        phi_94f6_0 = 0xA784;    // $94EC
        phi_94f6_1 = arg1;    // $94EC
        phi_94f6_2 = local11;    // $94EC
        sub_F412(2, 224, 0xAAC1, arg1, local11);    // $94E3
        goto L_94F6;    // $94EC
L_94EF:
        phi_94f6_0 = 0xA7F5;    // $94F3
        phi_94f6_1 = local11;    // $94F3
        phi_94f6_2 = mem_782A;    // $94F3
L_94F6:
L_94FE:
        sub_F412(2, 224, phi_94f6_0, phi_94f6_1, phi_94f6_2);    // $94FA
        phi_val_94ff = local10;    // $94FE
        local11 = phi_val_94ff;    // $94FF
    }
    sub_F412(2, 224, 0xA9CE, sub_D8BA(arg1), arg1);    // $9512
    sub_F412(2, 224, 0xA95B, mem_782A, arg1);    // $9521
    goto L_954C;    // $9525
L_9528:
    sub_F412(2, 224, 0xAAC1, arg1, arg2);    // $9531
    sub_F412(2, 224, 0xAA33, mem_782F, arg2);    // $9540
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $954B
L_954C:
    sub_F412(2, 224, 0xA7F5, arg2, mem_782A);    // $9557
    phi_ret_958a = (*(byte*)(fp - 7) == 1);    // $9560
    if (!(phi_ret_958a)) goto L_958A;    // $9560
    sub_F412(2, 224, 0xA42C, arg1);    // $956B
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $9579
    *(byte*)((arg1 + 18)) = 255;    // $9581
    *(byte*)((arg1 + 19)) = 255;    // $9589
    phi_ret_958a = 255;    // $9589
    }
L_958A:
    return phi_ret_958a;    // $958A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $958B
// (body @ $9590)

word sub_958B(void) {
    local11 = 0;    // $9591
    phi_val_95af = (mem_782F + 2);    // $9596
    while (local10) {    // $95AF
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)100)) {    // $959F
        local11 = (local11 + (100 - *(word*)((local10 + 12))));    // $95AD
        }
L_95AE:
        phi_val_95af = local10;    // $95AE
        local10 = *(word*)(phi_val_95af);    // $95B0
    }
    return local11;    // $95B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95B7
// (body @ $95BC)

word sub_95B7(word arg1) {
    return ((unsigned)(*(byte*)((arg1 + 5)) << 1) / (unsigned)sub_D5D1((sub_D8F0(mem_782F) + 1)));    // $95D0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95D1
// (body @ $95D6)

word sub_95D1(word arg1) {
    return sub_F34C(*(word*)((mem_782F + 8)), (0x7530 - arg1->output));    // $95EA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95EB
// (body @ $95F0)

word sub_95EB(word arg1) {
    return sub_F34C(*(word*)((mem_782F + 10)), (0x7530 - arg1->dams));    // $9604
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9605
// (body @ $960A)

word sub_9605(word arg1) {
    arg1->output = (arg1->output - mem_7D44);    // $9613
    arg1->dams = (arg1->dams - mem_7D46);    // $961D
    return arg1->dams;    // $961E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $961F
// (body @ $9624)

word sub_961F(word arg1) {
    sub_D7F8((arg1 + 8), mem_7D44, 0x7530);    // $962D
    return sub_D7F8((arg1 + 10), mem_7D46, 0x7530);    // $963E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $963F
// (body @ $9644)

word sub_963F(word arg1, word arg2) {
    local11 = sub_D8BA(arg1);    // $9649
    if (((*(byte*)((arg1 + 15)) != 255) ? 1 : 0)) goto L_966F;    // $9659
    if (sub_8E6E(mem_7BF2, ((unsigned)(arg1 - 0x73F4) / (unsigned)25))) goto L_9671;    // $966C
L_966F:
    return 0;    // $9670
L_9671:
    phi_val_9699 = arg1->debt;    // $9674
    while (local10) {    // $9699
        if (!(*(byte*)&arg2)) goto L_9686;    // $967A
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)30)) goto L_9698;    // $9683
L_9686:
        if (!(!(((*(byte*)((local10 + 3)) & 15) ? 0 : 1)))) return 1;    // $9693
        phi_val_9699 = local10;    // $9698
        local10 = *(word*)(phi_val_9699);    // $969A
    }
    return 0;    // $96A0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96A1
// (body @ $96A6)

word sub_96A1(word arg1, word arg2) {
    *(word*)(fp - 5) = 0x7BE1;    // $96A9
    *(byte*)(fp - 1) = 0;    // $96AC
    phi_val_96d5 = (arg1 + 2);    // $96B1
    while (*(word*)(fp - 3)) {    // $96D5
        if (sub_963F(*(word*)(fp - 3), *(byte*)&arg2)) {    // $96BE
        *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $96C4
        *(word*)((*(word*)(fp - 5) + -2)) = *(word*)(fp - 3);    // $96CB
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $96D0
        }
L_96D3:
        phi_val_96d5 = *(word*)(fp - 3);    // $96D3
        *(word*)(fp - 3) = *(word*)(phi_val_96d5);    // $96D6
    }
    *(word*)(*(word*)(fp - 5)) = 0;    // $96E0
    return *(byte*)(fp - 1);    // $96E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96E5
// (body @ $96EA)

word sub_96E5(void) {
    return sub_F412(2, 224, 0xA57A, 2);    // $96F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96F7
// (body @ $96FC)

word sub_96F7(void) {
    draw_selection_cursors();    // $96FC
    while (!(wait_frames_or_input(30))) {    // $9705
        blink_selection_cursors();    // $9702
    }
    return guarded_call_c958();    // $9711
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9712
// (body @ $9717)

word sub_9712(void) {
    return vm_syscall(7, 22, 5, 8, 3, 0, 0);    // $9723
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9724
// (body @ $9729)

word sub_9724(void) {
    reset_turn_counters();    // $9729
    fade_out_palette(0, 16);    // $972F
    sub_E1F2();    // $9733
    return set_screen_enable(0);    // $973B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $973C
// (body @ $9741)

word sub_973C(word arg1) {
    if (arg1) goto L_974A;    // $9742
    sub_9724();    // $9745
    return 1;    // $9749
L_974A:
    sub_F412(2, 224, 0xAFC0);    // $9751
    return 0;    // $9756
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9757
// (body @ $975C)

word sub_9757(word arg1) {
    if (sub_83E8()) goto L_9777;    // $975F
    if (*(byte*)&arg1) {    // $9765
    }
L_9770:
    sub_8C60(mem_782F, 1);    // $976C
    sub_899F(1);    // $9771
    return 1;    // $9776
L_9777:
    return 0;    // $9778
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9779
// (body @ $977E)

word sub_9779(void) {
    return sub_F412(2, 224, 0xA4A8);    // $9789
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $978A
// (body @ $978F)

word sub_978A(word arg1) {
    return sub_F412(2, 224, 0xB015, 23, 9, 6, *(byte*)&arg1);    // $97A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $97A3
// (body @ $97A8)

word sub_97A3(void) {
    while (mem_7920) {    // $97B6
        sub_F412(2, 224, 0xABFD);    // $97B2
    }
    return mem_7920;    // $97BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $97BD
// (body @ $97C2)

word sub_97BD(void) {
    set_cursor_clamped(3, 24);    // $97C5
    read_button_p0(0x9F42);    // $97CC
    set_cursor_clamped(3, 25);    // $97D3
    if (!(prompt_confirm())) return 1;    // $97DA
    phi_val_983e = (mem_782F + 2);    // $97E3
    while (local11) {    // $983E
        local10 = *(word*)((local11 + 12));    // $97E9
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5A3
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5AC
        // ext_op ext_op_F37F
        // ext_op ext_op_F5A3
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5A3
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5AC
        // ext_op ext_op_F2C1
        // ext_op ext_op_F5A3
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5A3
        // ext_op ext_op_F4EF
        // ext_op ext_op_F5AC
        // ext_op ext_op_F2C1
        // ext_op ext_op_F5AC
        // ext_op ext_op_F37F
        // ext_op ext_op_F5AC
        // ext_op ext_op_F2FB
        // ext_op ext_op_F4F3
        mem_7D04 = *(byte*)((local11 + 16));    // $9825
        mem_7D02 = (mem_7D02 + local10);    // $982E
        *(byte*)((local11 + 16)) = 100;    // $9837
        *(word*)((local11 + 12)) = 0;    // $983C
        phi_val_983e = local11;    // $983D
        local11 = *(word*)(phi_val_983e);    // $983F
    }
    return 0;    // $9845
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9846
// (body @ $984B)

word sub_9846(word arg1) {
    phi_ret_9882 = ((unsigned)mem_7915 <= (unsigned)*(byte*)&arg1);    // $9854
    if (phi_ret_9882) {    // $9854
    *(byte*)(fp - 1) = (((*(byte*)&arg1 - mem_7915) * 7) + 2);    // $9863
    phi_ret_9882 = vm_syscall(8, *(byte*)(fp - 1), 3, 7, 2, ((*(byte*)&arg1 * 14) + 0xB7F4), 0xB864, 245);    // $987E
    }
L_9882:
    return phi_ret_9882;    // $9882
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9883
// (body @ $9888)

word sub_9883(word arg1, word arg2) {
    if ((*(byte*)&arg1 == *(byte*)&arg2)) {    // $9891
    phi_push_98bd = *(byte*)&arg1;    // $9897
    } else {
    vm_syscall(8, ((*(byte*)&arg1 * 7) + 2), 3, 7, 2, 0, 0xB872, 245);    // $98AC
    phi_ret_98c8 = (*(byte*)&arg2 != 255);    // $98B7
    if (!(phi_ret_98c8)) goto L_98C8;    // $98B7
    phi_push_98bd = *(byte*)&arg2;    // $98BA
    }
L_98BD:
    phi_ret_98c8 = sub_9846((mem_7915 + phi_push_98bd));    // $98C4
L_98C8:
    return phi_ret_98c8;    // $98C8
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $98C9
// (body @ $98CE)

word sub_98C9(word arg1) {
    *(byte*)(fp - 7) = (mem_7915 + *(byte*)&arg1);    // $98D7
    local10 = *(byte*)((*(byte*)(fp - 7) + 0x9F57));    // $98E2
    local9 = *(byte*)((*(byte*)(fp - 7) + 0x9F5F));    // $98EB
    *(word*)(fp - 9) = (((*(byte*)&arg1 == 3) ? 0 : 2) + (*(byte*)&arg1 * 7));    // $9901
    vram_buffer_alloc(*(word*)(fp - 9), 5, 9, local10);    // $9908
    phi_val_9943 = 1;    // $990D
    while (((unsigned)local11 <= (unsigned)local10)) {    // $9943
        vm_syscall(8, *(word*)(fp - 9), 5, 9, local11, (*(word*)(((*(byte*)(fp - 7) << 1) + 0x9F67)) + ((local10 - local11) * 9)), (*(word*)(((*(byte*)(fp - 7) << 1) + 0x9F77)) + ((local10 - local11) * 9)), 250);    // $993D
        phi_val_9943 = (local11 + 1);    // $9942
        local11 = phi_val_9943;    // $9943
    }
    do {    // $994A
    } while (read_button(0));    // $994F
    *(word*)(fp - 11) = menu_grid_select(0x9F87, *(byte*)((*(byte*)(fp - 7) + 0x9F57)), *(word*)(fp - 9), 5, 0, 2, local9, 1);    // $9969
    vram_buffer_free(*(word*)(fp - 9), 5, 9, local10);    // $9970
    if ((!((*(word*)(fp - 11) != 1)))) return 0;    // $9979
    mem_782E = ((*(byte*)(fp - 7) << 4) | (*(word*)(fp - 11) - 1));    // $9989
    return 1;    // $998D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $998E
// (body @ $9993)

word sub_998E(void) {
    read_banked_data(2, 245, 0xB864, (fp - 36), 14);    // $999F
    mem_782E = 255;    // $99A6
    local8 = mem_782F;    // $99AC
    mem_7D2E = (mem_7D2E & 3);    // $99B2
    *(byte*)(fp - 1) = 255;    // $99B8
    *(byte*)&local11 = 0;    // $99BC
L_99BF:
    if (!(*(byte*)&local11)) goto L_99CD;    // $99C2
    sub_978A(0);    // $99C6
    goto L_9A1E;    // $99CA
L_99CD:
    if (!((mem_7D2E != *(byte*)(fp - 1)))) goto L_99EB;    // $99D6
    sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $99E1
    *(byte*)(fp - 1) = mem_7D2E;    // $99E8
L_99EB:
    vm_syscall(7, 1, 3, 1, 1, (mem_7915 ? 226 : 0), 0);    // $99FF
L_9A1E:
    vm_syscall(7, 30, 3, 1, 1, ((mem_7915 == 4) ? 0 : 225), 0);    // $9A1A
    local10 = read_button(0);    // $9A23
    if (!(read_button(0))) goto L_9A1E;    // $9A24
    switch (local10) {    // $9A28
        case 1: goto L_9A4D;    // $9A28
        case 2: goto L_9A77;    // $9A28
        case 4: goto L_9A89;    // $9A28
        case 6: goto L_9A89;    // $9A28
        case 16: goto L_9AAA;    // $9A28
        case 32: goto L_9AC2;    // $9A28
        case 64: goto L_9AD8;    // $9A28
        case 128: goto L_9B8B;    // $9A28
        default: goto L_99BF;    // $9A28
    }    // $9A28
L_9A4D:
    if (!(*(byte*)&local11)) goto L_9A5F;    // $9A50
    sub_978A(1);    // $9A54
    mem_782E = 255;    // $9A5B
    return 255;    // $9A5E
L_9A5F:
    if (!(sub_98C9(mem_7D2E))) goto L_99BF;    // $9A67
    return sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $9A76
L_9A77:
    sub_9779();    // $9A77
    sub_96E5();    // $9A7A
    sub_96F7();    // $9A7D
    sub_8C60(local8, 0);    // $9A82
    goto L_99BF;    // $9A86
L_9A89:
    if (!(*(byte*)&local11)) goto L_9A97;    // $9A8C
    sub_978A(1);    // $9A90
    goto L_9AA3;    // $9A94
L_9A97:
L_9AA3:
    sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $9A9F
    mem_782E = 144;    // $9AA6
    return 144;    // $9AA9
L_9AAA:
    if (!(*(byte*)&local11)) goto L_99BF;    // $9AAD
    sub_978A(1);    // $9AB1
L_9AB6:
    *(byte*)&local11 = 0;    // $9AB6
L_9AB9:
    *(byte*)(fp - 1) = 255;    // $9ABC
    goto L_99BF;    // $9ABF
L_9AC2:
    if (*(byte*)&local11) goto L_99BF;    // $9AC5
    sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $9AD0
    goto L_9AB6;    // $9AD5
L_9AD8:
    if (*(byte*)&local11) goto L_99BF;    // $9ADB
    if (mem_7D2E) goto L_9B7C;    // $9AE1
    if (!(mem_7915)) goto L_99BF;    // $9AE7
    sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $9AF2
    mem_7915 = (mem_7915 - 1);    // $9AFA
    read_banked_data(2, 245, ((mem_7915 * 14) + 0xB7F4), &local1, 14);    // $9B10
    local9 = 7;    // $9B15
L_9B16:
    *(byte*)(fp - 38) = *(byte*)((local9 + (fp - 23)));    // $9B1E
    *(byte*)(fp - 37) = *(byte*)((local9 + &local4));    // $9B29
    *(byte*)(fp - 40) = *(byte*)((local9 + (fp - 37)));    // $9B34
    *(byte*)(fp - 39) = *(byte*)((local9 + (fp - 30)));    // $9B3F
    vram_buffer_alloc(2, 3, 27, 2);    // $9B47
    vram_buffer_free(3, 3, 27, 2);    // $9B50
    vm_syscall(8, 2, 3, 1, 2, (fp - 38), (fp - 40), 255);    // $9B64
    local9 = (local9 - 1);    // $9B6A
    if ((local9 > 0)) goto L_9B16;    // $9B6E
    phi_push_9b74 = mem_7915;    // $9B71
L_9B74:
    sub_9846(phi_push_9b74);    // $9B75
    goto L_9AB9;    // $9B79
L_9B7C:
    phi_val_9b80 = (mem_7D2E - 1);    // $9B7F
L_9B80:
    mem_7D2E = phi_val_9b80;    // $9B80
    wait_n_frames(10);    // $9B84
    goto L_99BF;    // $9B88
L_9B8B:
    if (*(byte*)&local11) goto L_99BF;    // $9B8E
    if ((mem_7D2E != 3)) goto L_9C31;    // $9B96
    if (!(((unsigned)mem_7915 < (unsigned)4))) goto L_99BF;    // $9B9E
    sub_9883(mem_7D2E, *(byte*)(fp - 1));    // $9BA9
    mem_7915 = (mem_7915 + 1);    // $9BB1
    read_banked_data(2, 245, (((mem_7915 + 3) * 14) + 0xB7F4), &local1, 14);    // $9BC8
    local9 = 0;    // $9BCD
L_9BCE:
    *(byte*)(fp - 38) = *(byte*)((local9 + &local1));    // $9BD6
    *(byte*)(fp - 37) = *(byte*)((local9 + (fp - 15)));    // $9BE1
    *(byte*)(fp - 40) = *(byte*)((local9 + (fp - 36)));    // $9BEC
    *(byte*)(fp - 39) = *(byte*)((local9 + (fp - 29)));    // $9BF7
    vram_buffer_alloc(3, 3, 27, 2);    // $9BFF
    vram_buffer_free(2, 3, 27, 2);    // $9C08
    vm_syscall(8, 29, 3, 1, 2, (fp - 38), (fp - 40), 255);    // $9C1D
    local9 = (local9 + 1);    // $9C23
    if ((local9 < 7)) goto L_9BCE;    // $9C27
    phi_push_9b74 = (mem_7915 + 3);    // $9C2E
    goto L_9B74;    // $9C2E
L_9C31:
    phi_val_9b80 = (mem_7D2E + 1);    // $9C35
    goto L_9B80;    // $9C35
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C38
// (body @ $9C3D)

word sub_9C38(void) {
    *(byte*)(fp - 1) = mem_782E;    // $9C40
    mem_782E = 224;    // $9C46
    vm_syscall(2, 2, 231);    // $9C4E
    mem_782E = *(byte*)(fp - 1);    // $9C55
    return *(byte*)(fp - 1);    // $9C58
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C59
// (body @ $9C5E)

word sub_9C59(word arg1, word arg2, word arg3) {
    return (((((arg2 - arg1) << 3) * arg3) / mem_7BEF) + (arg1 << 3));    // $9C6F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C70
// (body @ $9C75)

word sub_9C70(word arg1) {
    return vm_syscall(5, (*(byte*)&arg1 ? 0x9F88 : 0x9F90));    // $9C8A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C8B
// (body @ $9C90)

word sub_9C8B(word arg1, word arg2) {
    if (((mem_7C81 & 15) == 1)) {    // $9C97
    reset_turn_counters();    // $9C9A
    }
L_9CA0:
    sub_9779();    // $9C9D
    sub_9C70(1);    // $9CA1
    sub_D681(16, 16, 0x9F98);    // $9CAC
    vm_syscall(14);    // $9CB1
    *(byte*)(fp - 7) = (((unsigned)get_record_map_coord(arg1, 0) > (unsigned)get_record_map_coord(arg2, 0)) ? 0 : 1);    // $9CCC
    phi_val_9d08 = 0;    // $9CD0
    while ((local11 < mem_7BEF)) {    // $9D08
        local10 = sub_9C59(get_record_map_coord(arg1, 0), get_record_map_coord(arg2, 0), local11);    // $9CE6
        local9 = sub_9C59(get_record_map_coord(arg1, 1), get_record_map_coord(arg2, 1), local11);    // $9CFA
        sub_8883(local10, local9, *(byte*)(fp - 7), 1);    // $9D02
        phi_val_9d08 = (local11 + 1);    // $9D07
        local11 = phi_val_9d08;    // $9D08
    }
    sub_8883(local10, local9, *(byte*)(fp - 7), 0);    // $9D18
    sub_D681(16, 16, 0x9FA8);    // $9D23
    vm_syscall(14);    // $9D28
    return sub_9C70(0);    // $9D31
}
