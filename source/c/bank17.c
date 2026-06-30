// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8003
// (body @ $8008)

word sub_8003(void) {
    return sub_F412(2, 224, 0xA57A, 1);    // $8014
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8015
// (body @ $801A)

word sub_8015(word arg1, word arg2, word arg3) {
    return sub_F412(2, 224, 0xA24E, arg1, arg2, arg3);    // $8028
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8029
// (body @ $802E)

word sub_8029(word arg1, word arg2, word arg3) {
    return sub_F412(2, 224, 0xAB6F, *(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3);    // $8045
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8046
// (body @ $804B)

word sub_8046(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) {    // $8067
        *(byte*)((*(byte*)(fp - 1) + 0x7D10)) = 3;    // $8058
        *(byte*)((*(byte*)(fp - 1) + 0x7D04)) = 0;    // $8062
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8067
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)12);    // $8072
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8073
// (body @ $8078)

word sub_8073(void) {
    mem_7846 = 5;    // $8079
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $8090
        *(byte*)((*(byte*)(fp - 1) + 0x78FF)) = *(byte*)(fp - 1);    // $808B
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8090
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)6);    // $809B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $809C
// (body @ $80A1)

word sub_809C(void) {
    sub_8073();    // $80A1
    sub_E1F2();    // $80A4
    mem_6005 = 0;    // $80A8
    mem_7D02 = 0;    // $80AC
    return sub_8046();    // $80B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $80B3
// (body @ $80B8)

word sub_80B3(void) {
    return sub_F412(2, 224, 0xA4A8);    // $80C3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $80C4
// (body @ $80C9)

word sub_80C4(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)mem_7D02)) {    // $810A
        if ((*(byte*)((*(byte*)(fp - 1) + 0x7D04)) == *(byte*)((mem_6005 + 0xBF0C)))) {    // $80E0
        mem_7806 = (*(byte*)(fp - 1) + 1);    // $80E7
        mem_6009 = (mem_6009 + 1);    // $80EE
        } else {
        *(byte*)((*(byte*)((*(byte*)(fp - 1) + 0x7D04)) + 0x77F6)) = (*(byte*)(fp - 1) + 1);    // $8105
        }
L_8106:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $810A
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)mem_7D02);    // $8119
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $811A
// (body @ $811F)

word sub_811A(void) {
    local10 = 0x71AA;    // $8122
    if ((*(word*)((local10 + 19)) == 1)) {    // $812A
    *(word*)(local10) = 0;    // $812F
    } else {
    mem_77F5 = 0;    // $8134
    }
L_8137:
    local10 = 0x71BF;    // $813A
    *(word*)(local10) = 0;    // $813D
    local9 = ((mem_7D3A * 25) + 0x73F4);    // $8148
    *(word*)(local9) = 0;    // $814B
    local11 = 0x73D2;    // $814F
    *(word*)(local11) = local10;    // $8152
    *(word*)((local11 + 2)) = local9;    // $8157
    *(byte*)((local9 + 14)) = 15;    // $815C
    *(word*)((local9 + 2)) = local10;    // $8161
    sub_E140(0x6023, 0x7D3B);    // $8168
    sub_E140(0x602A, 0x7D42);    // $8172
    mem_601D = ((unsigned)(mem_7D4A * mem_7D49) % (unsigned)101);    // $8182
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)3)) {    // $81AE
        *(byte*)((*(byte*)(fp - 7) + 0x601A)) = (wait_for_button_x6_d183(21) + 80);    // $8199
        *(byte*)(((*(byte*)(fp - 7) + local10) + 4)) = *(byte*)((*(byte*)(fp - 7) + 0x7D4B));    // $81A9
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $81AE
    }
    *(byte*)((local10 + 7)) = 15;    // $81BD
    mem_6020 = ((mem_6006 - mem_7D4E) + 2);    // $81C8
    *(word*)((local10 + 12)) = 100;    // $81D0
    mem_6021 = mem_7D4F;    // $81D4
    *(word*)((local10 + 14)) = 0x1388;    // $81DD
    *(byte*)((local10 + 16)) = 50;    // $81E4
    *(byte*)((local11 + 6)) = 50;    // $81EA
    *(word*)((local9 + 8)) = 0x07D0;    // $81F1
    *(word*)((local9 + 10)) = 200;    // $81F8
    *(byte*)((local9 + 21)) = 65;    // $81FF
    *(word*)((local10 + 19)) = -2;    // $8206
    return -2;    // $8207
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8208
// (body @ $820D)

word sub_8208(void) {
    phi_val_822d = 0;    // $820E
    while (((unsigned)local11 < (unsigned)mem_7D02)) {    // $822D
        if ((*(byte*)((local11 + 0x7D04)) == *(byte*)((mem_6005 + 0xBF0C)))) {    // $8222
        sub_811A();    // $8225
        } else {
        phi_val_822d = (local11 + 1);    // $822C
        local11 = phi_val_822d;    // $822D
    }
        }
L_8238:
    return ((unsigned)local11 < (unsigned)mem_7D02);    // $8238
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8239
// (body @ $823E)

word sub_8239(word arg1, word arg2, word arg3) {
    local9 = 0x71BF;    // $8241
    local11 = *(word*)((local9 + 19));    // $8246
    *(word*)((local9 + 19)) = *(word*)((((mem_7D1C + *(byte*)&arg1) << 1) + 0xBF12));    // $825A
    set_text_color_clamp3(((*(byte*)((*(byte*)&arg1 + 0x7D10)) == 1) ? 1 : 0));    // $826E
    if ((*(word*)((local9 + 19)) == 2)) {    // $8279
    set_cursor_clamped(arg2, arg3);    // $827E
    read_button_p0(0x9C34);    // $8285
    phi_82b7_0 = 0x9C38;    // $8294
    set_cursor_clamped(arg2, (arg3 + 1));    // $828D
    } else {
    set_cursor_clamped(arg2, arg3);    // $8299
    read_button_p0(draw_entity_name(local9, 2));    // $82A4
    set_cursor_clamped(arg2, (arg3 + 1));    // $82AC
    phi_82b7_0 = draw_entity_name(local9, 3);    // $82B6
    }
L_82B7:
    read_button_p0(phi_82b7_0);    // $82B7
    set_text_color_clamp3(0);    // $82BC
    *(word*)((local9 + 19)) = local11;    // $82C5
    return local11;    // $82C6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $82C7
// (body @ $82CC)

word sub_82C7(word arg1, word arg2) {
    sub_8003();    // $82CC
    *(byte*)(fp - 1) = (*(byte*)&arg1 - 1);    // $82D3
    do {    // $82D6
        *(word*)(fp - 3) = (((*(byte*)(fp - 1) % 3) * 9) + 5);    // $82DE
        *(word*)(fp - 5) = (((((unsigned)*(byte*)(fp - 1) / (unsigned)3) % 2) << 1) + 23);    // $82EA
        sub_8239(*(byte*)(fp - 1), *(word*)(fp - 3), *(word*)(fp - 5));    // $82F4
        if (((unsigned)*(byte*)(fp - 1) < (unsigned)(*(byte*)((mem_6005 + 0xBF0C)) - 1))) {    // $8307
        *(byte*)&local9 = (*(byte*)((*(byte*)(fp - 1) + 0x600A)) & 15);    // $8314
        }
L_832D:
        sub_F412(2, 240, 0xB2FE, (*(word*)(fp - 3) + -2), *(word*)(fp - 5), *(byte*)&local9);    // $8329
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8331
        if (((unsigned)*(byte*)(fp - 1) >= (unsigned)*(byte*)&arg2)) break;    // $833D
    } while (((unsigned)*(byte*)(fp - 1) % (unsigned)6));    // $8345
L_8348:
    return *(byte*)(fp - 1);    // $834B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $834C
// (body @ $8351)

word sub_834C(void) {
    do {    // $8351
        if (!(!(sub_91C4()))) return 255;    // $8354
        sub_8003();    // $835B
        mem_7C90 = 4;    // $835F
        set_cursor_clamped(4, 23);    // $8365
        read_button_p0(0x9C3E);    // $836C
        mem_7C90 = 2;    // $8371
        set_cursor_clamped(3, 22);    // $8377
        local11 = menu_grid_select(0x9C62, 4, 3, 23, 13, 1, 3, 1);    // $838A
    } while ((local11 == 1));    // $838F
    return local11;    // $8393
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8394
// (body @ $8399)

word sub_8394(void) {
    sub_8046();    // $8399
    sub_80B3();    // $839C
    sub_8003();    // $839F
    read_button_p0(0x9C6F);    // $83A5
    local10 = mem_7C8C;    // $83AC
    do {    // $83AD
        mem_7C8C = local10;    // $83AE
        local11 = prompt_number_input(0, *(byte*)((mem_6005 + 0xBF0C)));    // $83BF
    } while ((local11 == 1));    // $83C4
    mem_7D02 = local11;    // $83C8
    return local11;    // $83CB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $83CC
// (body @ $83D1)

word sub_83CC(word arg1) {
    if ((*(byte*)&arg1 != *(byte*)((mem_6005 + 0xBF0C)))) {    // $83DF
    sub_8029(16, 11, 3);    // $83E6
    local11 = *(word*)((((*(byte*)&arg1 - 1) * 34) + 0x71D4));    // $83F6
    local10 = get_entity_namefield_word(local11, 1);    // $83FD
    sub_8015(17, 12, local10);    // $8402
    *(word*)(fp - 7) = 0;    // $8407
    do {    // $8409
        set_cursor_clamped(22, ((*(word*)(fp - 7) << 1) + 12));    // $8410
        read_button_p0(*(word*)(((*(word*)(fp - 7) << 1) + 0x9C80)));    // $841D
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 1);    // $8424
    } while ((*(word*)(fp - 7) < 3));    // $842A
    set_cursor_clamped(24, 13);    // $8430
    draw_fmt(0x9C96, *(byte*)((local11 + 4)));    // $843B
    set_cursor_clamped(24, 15);    // $8442
    draw_fmt(0x9C9A, *(byte*)((local11 + 5)));    // $844D
    set_cursor_clamped(24, 17);    // $8455
    draw_fmt(0x9C9E, *(byte*)((local11 + 6)));    // $8460
    sub_8003();    // $8464
    draw_fmt_mode1_c69d(0x9CA2, draw_entity_name(local11, 0));    // $8471
    *(byte*)(fp - 5) = read_button_p0_cc69();    // $8478
    sub_F412(2, 224, 0xABFD);    // $8482
    } else {
    sub_8003();    // $8489
    draw_fmt_mode1(0x9CA9);    // $848F
    *(byte*)(fp - 5) = read_button_p0_cc69();    // $8496
    }
L_8499:
    return *(byte*)(fp - 5);    // $849C
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $849D
// (body @ $84A2)

word sub_849D(word arg1) {
    *(byte*)&local11 = 1;    // $84A3
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg1)) {    // $84CB
        if ((*(byte*)((*(byte*)(fp - 1) + 0x7D04)) == *(byte*)((mem_6005 + 0xBF0C)))) {    // $84BD
        *(byte*)&local11 = 0;    // $84C1
        } else {
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $84CB
    }
        }
L_84DA:
    return *(byte*)&local11;    // $84DD
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $84DE
// (body @ $84E3)

word sub_84DE(word arg1) {
    *(byte*)(fp - 7) = sub_849D(*(byte*)&arg1);    // $84EB
    local11 = 0x73F4;    // $84F1
    *(byte*)(fp - 3) = 0;    // $84F3
    goto L_857D;    // $84F6
L_84F9:
    *(byte*)(fp - 5) = *(byte*)((local11 + 14));    // $84FC
    if (!((*(byte*)((local11 + 14)) != 255))) goto L_854C;    // $8503
    if (((unsigned)*(byte*)(fp - 5) >= (unsigned)(*(byte*)((mem_6005 + 0xBF0C)) - 1))) {    // $8515
L_8518:
    } else {
    *(byte*)&local9 = 1;    // $851D
    goto L_853A;    // $8521
L_8524:
    if (((*(byte*)((*(byte*)&local10 + 0x7D04)) - 1) == *(byte*)(fp - 5))) goto L_8518;    // $8533
L_853A:
    *(byte*)&local10 = (*(byte*)&local10 + 1);    // $853A
    if (((unsigned)*(byte*)&local10 < (unsigned)*(byte*)&arg1)) goto L_8524;    // $8546
    goto L_8552;    // $8549
L_854C:
    }
L_854F:
    *(byte*)&local9 = *(byte*)(fp - 7);    // $854F
L_8552:
    if (*(byte*)&local9) {    // $8555
    } else {
    }
L_856E:
    *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $856E
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8573
    local11 = (local11 + 25);    // $857A
L_857D:
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) goto L_84F9;    // $8583
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)41);    // $8586
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8587
// (body @ $858C)

word sub_8587(void) {
    sub_8394();    // $858C
    if (!(mem_7D02)) return mem_7D02;    // $8592
    *(byte*)&local10 = *(byte*)((mem_6005 + 0xBF0C));    // $859E
    *(byte*)&local9 = (((unsigned)*(byte*)&local10 > (unsigned)6) ? 0 : 1);    // $85AE
    *(byte*)(fp - 3) = sub_82C7(1, *(byte*)((mem_6005 + 0xBF0C)));    // $85BF
    *(byte*)&local11 = 1;    // $85C3
    *(byte*)(fp - 5) = 1;    // $85C7
    goto L_86D3;    // $85CA
L_85CD:
    if ((*(byte*)(fp - 3) == *(byte*)&local10)) {    // $85D6
    } else {
    }
L_85E1:
    *(byte*)(fp - 5) = (*(byte*)(fp - 3) + 1);    // $85E1
L_85E4:
    *(byte*)(fp - 3) = sub_82C7(*(byte*)(fp - 5), *(byte*)&local10);    // $85F0
L_85F3:
    set_cursor_clamped(2, 21);    // $85F6
    draw_fmt(0x9CB7, *(byte*)&local11);    // $8601
    set_cursor_clamped(2, 22);    // $8608
    read_button_p0(0x9CD5);    // $860F
    sub_84DE((*(byte*)&local11 - 1));    // $8618
    *(word*)(fp - 9) = sub_F412(2, 224, 0xB8A5, 1);    // $8628
    *(word*)(fp - 11) = sub_F412(2, 224, 0xB8A5, 1);    // $862A
    switch (*(word*)(fp - 9)) {    // $862E
        case 65535: goto L_85CD;    // $862E
        default: goto L_8637;    // $862E
    }    // $862E
L_8637:
    *(word*)(fp - 9) = *(byte*)((((*(word*)(fp - 9) - 1) * 25) + 0x7402));    // $8642
    if ((*(word*)(fp - 9) == 255)) {    // $864A
    *(word*)(fp - 9) = *(byte*)((mem_6005 + 0xBF0C));    // $8655
    mem_7D3A = (*(word*)(fp - 11) - 1);    // $865A
    } else {
    *(word*)(fp - 9) = (*(word*)(fp - 9) + 1);    // $8663
    }
L_8665:
    *(byte*)(fp - 1) = 1;    // $8666
    *(byte*)(fp - 7) = 0;    // $866A
    goto L_868E;    // $866D
L_8670:
    if ((*(word*)(fp - 9) == *(byte*)((*(byte*)(fp - 1) + 0x7D03)))) {    // $867D
    *(byte*)(fp - 7) = 1;    // $8681
    } else {
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $868B
L_868E:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) goto L_8670;    // $8697
    }
L_869A:
    if (*(byte*)(fp - 7)) goto L_85F3;    // $869D
    if (!(sub_83CC(*(word*)(fp - 9)))) goto L_85E4;    // $86A6
    *(byte*)((*(byte*)&local11 + 0x7D03)) = *(word*)(fp - 9);    // $86B3
    *(byte*)((*(word*)(fp - 9) + 0x7D0F)) = 1;    // $86BC
    *(byte*)(fp - 3) = sub_82C7(*(byte*)(fp - 5), *(byte*)&local10);    // $86C9
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $86D0
L_86D3:
    if (((unsigned)*(byte*)&local11 <= (unsigned)mem_7D02)) goto L_85F3;    // $86DC
    sub_F412(2, 224, 0xA48D);    // $86E6
    goto L_870B;    // $86EB
L_86EE:
    if ((*(byte*)((*(byte*)(fp - 1) + 0x7D04)) == *(byte*)((mem_6005 + 0xBF0C)))) {    // $8701
    }
L_8707:
    sub_8F26();    // $8704
L_870B:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $870B
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)mem_7D02)) goto L_86EE;    // $8717
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)mem_7D02);    // $871A
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $871B
// (body @ $8720)

word sub_871B(word arg1) {
    phi_val_8757 = ((*(byte*)(arg1) * 25) + 0x73F6);    // $8729
    while (local11) {    // $8757
        if ((*(word*)((local11 + 19)) == arg1->field_1)) {    // $8736
        *(byte*)(fp - 3) = *(byte*)((arg1 + 3));    // $873C
        *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) * *(byte*)(fp - 3));    // $8749
        *(word*)((local11 + 14)) = (*(word*)((local11 + 14)) * *(byte*)(fp - 3));    // $8754
        return *(word*)((local11 + 14));    // $8755
        }
L_8756:
        phi_val_8757 = local11;    // $8756
        local11 = *(word*)(phi_val_8757);    // $8758
    }
    return local11;    // $875D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $875E
// (body @ $8763)

word sub_875E(void) {
    if (((unsigned)mem_6005 < (unsigned)2)) {    // $8768
    goto L_879C;    // $8776
L_8779:
    read_banked_data(2, 248, (((*(byte*)(fp - 5) << 1) << 1) + 0xBB36), &local10, 4);    // $878C
    sub_871B(&local10);    // $8794
L_879C:
    dsel_879c = mem_6005;    // $879C
    *(byte*)(fp - 5) = (dsel_879c ? (*(byte*)(fp - 5) + 1) : 0);    // $879C
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)(mem_6005 ? 14 : 10))) goto L_8779;    // $87B0
    }
L_87B3:
    return ((unsigned)*(byte*)(fp - 5) < (unsigned)(mem_6005 ? 14 : 10));    // $87B3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $87B4
// (body @ $87B9)

word sub_87B4(void) {
    reset_turn_counters();    // $87B9
    sub_E1F2();    // $87BC
    local10 = 0;    // $87C0
    do {    // $87C1
        sub_F412(2, 240, 0xB26C, local10, 0);    // $87CA
        local10 = (local10 + 1);    // $87D0
    } while (((unsigned)local10 < (unsigned)6));    // $87D4
    set_cursor_clamped(5, 22);    // $87DA
    set_text_color_clamp3(0);    // $87DF
    read_button_p0(0x9CE0);    // $87E6
    do {    // $87EA
        vm_syscall(7, 6, 24, 20, 3, 0, 0);    // $87F3
        set_cursor_clamped(7, 25);    // $87FA
        local11 = menu_grid_select(0x9CF2, 7, 3, 4, 0, 3, 7, 0);    // $880C
        if (((unsigned)local11 > (unsigned)0)) {    // $8810
        if (((unsigned)local11 < (unsigned)7)) {    // $8816
        mem_6005 = (local11 - 1);    // $881B
        local10 = 0;    // $881F
        mem_7D1C = 0;    // $8820
        while (((unsigned)local10 < (unsigned)mem_6005)) {    // $8837
            mem_7D1C = (mem_7D1C + *(byte*)((local10 + 0xBF0C)));    // $8831
            local10 = (local10 + 1);    // $8836
        }
        sub_F412(2, 240, 0xB26C, mem_6005, 2);    // $884D
        sub_982F();    // $8851
        sub_875E();    // $8854
        return 1;    // $8858
        }
        }
L_8859:
    } while ((local11 != 7));    // $885C
    return 0;    // $8860
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8861
// (body @ $8866)

word sub_8861(void) {
    local11 = ((mem_7D3A * 25) + 0x73F4);    // $8870
    local10 = get_record_map_coord(local11, 0);    // $8877
    local9 = get_record_map_coord(local11, 1);    // $887E
    return vm_syscall(7, local10, local9, 1, 1, 7, 173);    // $888C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $888D
// (body @ $8892)

word sub_888D(void) {
    while (((unsigned)*(byte*)(fp - 1) <= (unsigned)3)) {    // $8939
        if (!((*(byte*)(fp - 1) == 3))) goto L_88DC;    // $889B
        *(byte*)&local11 = sub_834C();    // $88A1
        switch (sub_834C()) {    // $88A4
        case 1:
            return 0;    // $88BA
        case 0:
        case 255:
            sub_8208();    // $88BB
            sub_80C4();    // $88BE
            sub_9307();    // $88C1
            sub_BE03();    // $88C4
            return 1;    // $88C8
        case 4:
            sub_8029(19, 15, 2);    // $88CD
        default:
            sub_91D7();    // $88D1
            continue;    // $88D9
        }
L_88DC:
        if ((*(byte*)(fp - 1) == 1)) {    // $88E1
        if (sub_849D(mem_7D02)) goto L_88F2;    // $88EC
L_88F2:
        sub_8861();    // $88EF
        }
L_88FA:
        sub_8029(19, 15, 2);    // $88F6
        (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0x9D00))))();    // $8903
        read_button_p0(0x9D06);    // $8907
        if ((*(byte*)(fp - 1) == 2)) {    // $8910
        }
L_891E:
        sub_F412(2, 224, 0xABFD);    // $891A
        if (*(byte*)(fp - 1)) goto L_8935;    // $8921
        if (mem_7D02) goto L_8935;    // $8927
        sub_9368();    // $892A
        sub_9307();    // $892D
        sub_BE03();    // $8930
        return 1;    // $8934
L_8935:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8939
    }
    return ((unsigned)*(byte*)(fp - 1) <= (unsigned)3);    // $8944
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8945
// (body @ $894A)

word sub_8945(void) {
    local11 = vm_syscall(4, 2);    // $8950
    vm_syscall(3, 2, 233);    // $8956
    mem_7860 = 0;    // $895B
    mem_785E = 0;    // $895E
    sub_809C();    // $8961
    load_palette_set(0);    // $8965
    play_music_track(1);    // $896A
L_8973:
    set_sound_param_wrap(1);    // $896F
    if (!(sub_87B4())) goto L_89B5;    // $8976
    if (!(sub_888D())) goto L_8973;    // $897C
L_897F:
    maybe_reset_audio();    // $897F
    sub_8003();    // $8982
    read_button_p0(0x9D09);    // $8988
    vm_syscall(8, 2, 3, 28, 18, 0xB404, 0xB5FC, 245);    // $899C
    sub_8003();    // $89A0
    play_music_track(2);    // $89A4
    set_sound_param_wrap(1);    // $89A9
    return vm_syscall(3, 2, local11);    // $89B4
L_89B5:
    if (!(sub_9480())) goto L_8973;    // $89B8
    sub_F412(2, 224, 0xA56B);    // $89C2
    goto L_897F;    // $89C6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $89C9
// (body @ $89CE)

word sub_89C9(void) {
    vm_syscall(7, 7, 21, 23, 5, 0, 0);    // $89D7
    set_cursor_clamped(7, 22);    // $89DE
    return read_button_p0(0x9D34);    // $89E9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $89EA
// (body @ $89EF)

word sub_89EA(void) {
    sub_8003();    // $89EF
    read_button_p0(0x9D38);    // $89F5
    local10 = mem_7C8C;    // $89FC
    do {    // $89FD
        mem_7C8C = local10;    // $89FE
        local11 = prompt_number_input(1, 12);    // $8A07
    } while ((local11 == 1));    // $8A0C
    mem_7D4A = local11;    // $8A10
    return sub_93EA(mem_7D4A);    // $8A1B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8A1C
// (body @ $8A21)

word sub_8A1C(void) {
    sub_8003();    // $8A21
    read_button_p0(0x9D49);    // $8A27
    local10 = mem_7C8C;    // $8A2E
    do {    // $8A2F
        mem_7C8C = local10;    // $8A30
        local11 = prompt_number_input(1, 31);    // $8A3A
    } while ((local11 == 1));    // $8A3F
    mem_7D49 = local11;    // $8A43
    return sub_9409(mem_7D49);    // $8A4E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8A4F
// (body @ $8A54)

word sub_8A4F(void) {
    sub_8003();    // $8A54
    read_button_p0(0x9D58);    // $8A5A
    local10 = mem_7C8C;    // $8A61
    do {    // $8A62
        mem_7C8C = local10;    // $8A63
        local11 = prompt_number_input(1, 99);    // $8A6D
    } while ((local11 == 1));    // $8A72
    mem_7D4E = local11;    // $8A76
    return sub_9421(mem_7D4E);    // $8A81
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8A82
// (body @ $8A87)

word sub_8A82(void) {
    sub_8003();    // $8A87
    draw_fmt(0x9D62, mem_9D22, mem_9D24);    // $8A93
    set_cursor_clamped(3, 23);    // $8A9A
    local11 = menu_grid_select(0x9D6D, 2, 3, 22, 9, 0, 1, 0);    // $8AAD
    mem_7D50 = local11;    // $8AAF
    return sub_9439(mem_7D50);    // $8ABA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8ABB
// (body @ $8AC0)

word sub_8ABB(word arg1, word arg2) {
    set_cursor_clamped((((*(byte*)&arg1 << 1) << 1) + 19), 13);    // $8AC9
    read_button_p0(*(word*)(((*(byte*)&arg1 << 1) + 0x9D7A)));    // $8AD7
    set_text_color_clamp3(*(byte*)&arg2);    // $8ADF
    set_cursor_clamped((((*(byte*)&arg1 << 1) << 1) + 19), 14);    // $8AEC
    draw_fmt(0x9D8C, *(byte*)((*(byte*)&arg1 + 0x7D4B)));    // $8AFC
    return set_text_color_clamp3(0);    // $8B05
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8B06
// (body @ $8B0B)

word sub_8B06(word arg1, word arg2) {
    sub_8ABB(*(byte*)&arg2, 0);    // $8B10
    return sub_8ABB(*(byte*)&arg1, 3);    // $8B1D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8B1E
// (body @ $8B23)

word sub_8B1E(void) {
    return vm_syscall(7, 7, 26, 17, 1, 0, 0);    // $8B30
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8B31
// (body @ $8B36)

word sub_8B31(void) {
    mem_7D51 = sub_93A6(mem_7D4E, mem_7D50);    // $8B42
    local9 = 0;    // $8B46
    *(byte*)(fp - 1) = 50;    // $8B49
    goto L_8B81;    // $8B4D
L_8B50:
    *(byte*)((*(byte*)&local11 + 0x7D4B)) = *(byte*)((((mem_7D51 * 3) + *(byte*)&local11) + 0xBF7E));    // $8B68
    sub_8ABB(*(byte*)&local11, (*(byte*)&local11 ? 0 : 3));    // $8B79
L_8B81:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8B81
    if (((unsigned)*(byte*)&local11 < (unsigned)3)) goto L_8B50;    // $8B89
    sub_8003();    // $8B8C
    draw_fmt(0x9D90, 0x7D3B, 0x7D42);    // $8B98
    set_cursor_clamped(6, 25);    // $8B9F
L_8BAA:
    read_button_p0(0x9DB0);    // $8BA6
    *(byte*)(fp - 3) = read_button(0);    // $8BAF
    switch (*(byte*)(fp - 3)) {    // $8BB5
        case 1: goto L_8BD2;    // $8BB5
        case 2: goto L_8C39;    // $8BB5
        case 16: goto L_8C6C;    // $8BB5
        case 32: goto L_8CA2;    // $8BB5
        case 64: goto L_8CDD;    // $8BB5
        case 128: goto L_8CF6;    // $8BB5
        default: goto L_8BAA;    // $8BB5
    }    // $8BB5
L_8BD2:
    local8 = (*(byte*)((local9 + 0x7D4B)) + *(byte*)(fp - 1));    // $8BDE
    *(byte*)((local9 + 0x7D4B)) = ((local8 > 100) ? 100 : local8);    // $8BF2
L_8C01:
    *(byte*)(fp - 1) = ((local8 > 100) ? (local8 + -100) : 0);    // $8C01
L_8C04:
    sub_8ABB(local9, 3);    // $8C06
    set_cursor_clamped(13, 25);    // $8C0D
    draw_fmt(0x9DC5, *(byte*)(fp - 1));    // $8C18
    if (*(byte*)(fp - 1)) goto L_8BAA;    // $8C1F
    set_cursor_clamped(7, 26);    // $8C25
    if (!(prompt_msg_confirm())) goto L_8D0B;    // $8C2C
    sub_8ABB(local9, 0);    // $8C31
    return sub_8B1E();    // $8C38
L_8C39:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + (*(byte*)((local9 + 0x7D4B)) - *(byte*)((((mem_7D51 * 3) + local9) + 0xBF7E))));    // $8C53
    *(byte*)((local9 + 0x7D4B)) = *(byte*)((((mem_7D51 * 3) + local9) + 0xBF7E));    // $8C68
    goto L_8C04;    // $8C69
L_8C6C:
    *(byte*)&local11 = sub_BE48(*(byte*)((local9 + 0x7D4B)));    // $8C77
    if (!((*(byte*)&local11 != *(byte*)((local9 + 0x7D4B))))) goto L_8C04;    // $8C86
    if (!(((unsigned)*(byte*)(fp - 1) > (unsigned)0))) goto L_8C04;    // $8C8E
    *(byte*)((local9 + 0x7D4B)) = *(byte*)&local11;    // $8C9A
    goto L_8C01;    // $8C9F
L_8CA2:
    *(byte*)&local11 = sub_BE61(*(byte*)((local9 + 0x7D4B)), *(byte*)((((mem_7D51 * 3) + local9) + 0xBF7E)));    // $8CBA
    if (!((*(byte*)&local11 != *(byte*)((local9 + 0x7D4B))))) goto L_8C04;    // $8CC9
    *(byte*)((local9 + 0x7D4B)) = *(byte*)&local11;    // $8CD5
    goto L_8C01;    // $8CDA
L_8CDD:
    if (local9) goto L_8CEC;    // $8CDE
    local9 = 2;    // $8CE2
    phi_8ce5_0 = 2;    // $8CE4
    phi_8ce5_1 = 0;    // $8CE4
L_8CE5:
    sub_8B06(phi_8ce5_0, phi_8ce5_1);    // $8CE5
    goto L_8BAA;    // $8CE9
L_8CEC:
    local9 = (local9 - 1);    // $8CEE
    phi_push_8cf1 = (local9 + 1);    // $8CF0
L_8CF1:
    phi_8ce5_0 = local9;    // $8CF3
    phi_8ce5_1 = phi_push_8cf1;    // $8CF3
    goto L_8CE5;    // $8CF3
L_8CF6:
    if ((local9 != 2)) goto L_8D03;    // $8CF9
    local9 = 0;    // $8CFD
    phi_8ce5_0 = 0;    // $8D00
    phi_8ce5_1 = 2;    // $8D00
    goto L_8CE5;    // $8D00
L_8D03:
    local9 = (local9 + 1);    // $8D05
    phi_push_8cf1 = (local9 - 1);    // $8D08
    goto L_8CF1;    // $8D08
L_8D0B:
    goto L_8D42;    // $8D0C
L_8D0F:
    *(byte*)((*(byte*)&local11 + 0x7D4B)) = *(byte*)((((mem_7D51 * 3) + *(byte*)&local11) + 0xBF7E));    // $8D27
    sub_8ABB(*(byte*)&local11, ((*(byte*)&local11 == local9) ? 3 : 0));    // $8D3A
L_8D42:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8D42
    if (((unsigned)*(byte*)&local11 < (unsigned)3)) goto L_8D0F;    // $8D4A
    *(byte*)(fp - 1) = 50;    // $8D4F
    set_cursor_clamped(13, 25);    // $8D55
    draw_fmt(0x9DC9, *(byte*)(fp - 1));    // $8D60
    sub_8B1E();    // $8D64
    goto L_8BAA;    // $8D67
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8D6A
// (body @ $8D6F)

word sub_8D6A(void) {
    local11 = 0x73F4;    // $8D72
    local10 = 0;    // $8D74
    while (((unsigned)local10 < (unsigned)41)) {    // $8DA3
        if ((*(byte*)((local11 + 14)) == 255)) {    // $8D7F
        } else {
        }
L_8D98:
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $8D98
        local10 = (local10 + 1);    // $8D9B
        local11 = (local11 + 25);    // $8DA0
    }
    return ((unsigned)local10 < (unsigned)41);    // $8DAA
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8DAB
// (body @ $8DB0)

word sub_8DAB(void) {
    sub_89C9();    // $8DB0
    fade_out_palette(0, 16);    // $8DB6
    reset_turn_counters();    // $8DBA
    vram_buffer_alloc(0, 0, 32, 30);    // $8DC3
    set_screen_enable(0);    // $8DC8
    sub_80B3();    // $8DCC
    sub_8003();    // $8DCF
    read_button_p0(0x9DCD);    // $8DD5
    sub_8D6A();    // $8DD9
    local11 = sub_F412(2, 224, 0xB8A5, 0);    // $8DE8
    sub_F412(2, 224, 0xA48D);    // $8DF0
    mem_7D3A = (local11 - 1);    // $8DF6
    sub_8003();    // $8DF9
    fade_out_palette(0, 16);    // $8DFF
    set_screen_enable(1);    // $8E04
    vram_buffer_free(0, 0, 32, 30);    // $8E0E
    sub_89C9();    // $8E12
    fade_in_palette(0, 16);    // $8E18
    return sub_9458((mem_7D3A + 1));    // $8E25
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8E26
// (body @ $8E2B)

word sub_8E26(void) {
    mem_7D4F = ((mem_7D50 == 1) ? 0 : 6);    // $8E38
    mem_7D4F = (mem_7D4F + (((unsigned)mem_7D4B > (unsigned)mem_7D4C) ? 3 : 0));    // $8E51
    mem_7D4F = (mem_7D4F + ((unsigned)mem_7D51 >> 1));    // $8E5E
    mem_7D4F = (mem_7D4F + 217);    // $8E69
    sub_89C9();    // $8E6C
    return sub_8015(2, 21, mem_7D4F);    // $8E7A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8E7B
// (body @ $8E80)

word sub_8E7B(void) {
    sub_89EA();    // $8E80
    sub_8A1C();    // $8E83
    return sub_8A4F();    // $8E89
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8E8A
// (body @ $8E8F)

word sub_8E8A(void) {
    sub_8B31();    // $8E8F
    sub_8E26();    // $8E92
    return sub_9458((mem_7D3A + 1));    // $8E9E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8E9F
// (body @ $8EA4)

word sub_8E9F(void) {
L_8EA4:
    sub_89C9();    // $8EA4
    read_button_p0(0x9DE2);    // $8EAA
    if (!(!(prompt_confirm()))) return prompt_confirm();    // $8EB1
    sub_89C9();    // $8EB5
    local11 = menu_grid_select(0x9DF1, 5, 3, 8, 0, 2, 5, 1);    // $8EC6
    switch (local11) {    // $8EC8
        case 1: goto L_8ED9;    // $8EC8
        case 2: goto L_8EDF;    // $8EC8
        case 3: goto L_8EE2;    // $8EC8
        case 4: goto L_8EE5;    // $8EC8
        case 5: goto L_8EEB;    // $8EC8
        default: goto L_8EA4;    // $8EC8
    }    // $8EC8
L_8ED9:
    sub_9151();    // $8ED9
    goto L_8EA4;    // $8EDC
L_8EDF:
L_8EE2:
    sub_8E7B();    // $8EDF
L_8EE5:
    sub_8A82();    // $8EE2
    sub_8E8A();    // $8EE5
    goto L_8EA4;    // $8EE8
L_8EEB:
    sub_8DAB();    // $8EEB
    goto L_8EA4;    // $8EEE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8EF1
// (body @ $8EF6)

word sub_8EF1(void) {
    set_cursor_clamped(6, 5);    // $8EF8
    read_button_p0(0x9DFE);    // $8EFF
    read_button_p0(0x9E05);    // $8F06
    read_button_p0(0x9E16);    // $8F0D
    set_cursor_clamped(4, 8);    // $8F13
    read_button_p0(0x9E1A);    // $8F1A
    return read_button_p0(0x9E73);    // $8F25
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8F26
// (body @ $8F2B)

word sub_8F26(void) {
    sub_8003();    // $8F2B
    fade_out_palette(0, 16);    // $8F31
    set_screen_enable(1);    // $8F36
    sub_E1F2();    // $8F3A
    sub_8EF1();    // $8F3D
    sub_9458((mem_7D3A + 1));    // $8F45
    fade_in_palette(0, 16);    // $8F4C
    sub_9151();    // $8F50
    sub_8E7B();    // $8F53
    sub_8A82();    // $8F56
    sub_8B31();    // $8F59
    sub_8E26();    // $8F5C
    sub_8E9F();    // $8F5F
    fade_out_palette(0, 16);    // $8F65
    set_screen_enable(0);    // $8F6A
    sub_E1F2();    // $8F6E
    reset_turn_counters();    // $8F71
    sub_80B3();    // $8F74
    return fade_in_palette(0, 16);    // $8F7E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8F7F
// (body @ $8F84)

word sub_8F7F(void) {
    sub_F395(0x7D3B, 7, 0);    // $8F89
    sub_F395(0x7D42, 7, 0);    // $8F92
    sub_F395(0x7D60, 7, 0);    // $8F9B
    mem_7D00 = 0;    // $8FA0
    return vm_syscall(7, 14, 8, 14, 1, 0, 0);    // $8FAE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8FAF
// (body @ $8FB4)

word sub_8FAF(void) {
    local10 = (mem_7D00 ? 21 : 14);    // $8FC0
    local11 = 0;    // $8FC2
    *(byte*)(fp - 5) = 1;    // $8FC4
    while ((local11 < 6)) {    // $8FF8
        if (*(byte*)((local11 + 0x7D60))) goto L_8FD7;    // $8FD0
        *(byte*)(fp - 5) = 0;    // $8FD4
L_8FD7:
        vm_syscall(7, (local10 + local11), 8, 1, 1, (*(byte*)(fp - 5) ? *(byte*)((local11 + 0x7D60)) : 0), 0);    // $8FF1
        local11 = (local11 + 1);    // $8FF7
    }
    return (local11 < 6);    // $8FFE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $8FFF
// (body @ $9004)

word sub_8FFF(void) {
    sub_89C9();    // $9004
    sub_8F7F();    // $9007
    local11 = 0;    // $900B
L_900C:
    local10 = 0;    // $900D
L_900E:
    *(byte*)(fp - 13) = 0;    // $900F
    goto L_9120;    // $9012
L_9015:
    if (*(byte*)(fp - 13)) goto L_9047;    // $9018
    set_cursor_clamped(7, 22);    // $901E
    read_button_p0(0x9E86);    // $9025
    if (mem_7D00) goto L_9035;    // $902C
    phi_9038_0 = 0x9E8D;    // $9032
    goto L_9038;    // $9032
L_9035:
    phi_9038_0 = 0x9E93;    // $9035
L_9038:
    read_button_p0(phi_9038_0);    // $9038
    read_button_p0(0x9E9A);    // $903F
    *(byte*)(fp - 13) = 1;    // $9044
L_9047:
    sub_8FAF();    // $9047
    local9 = menu_grid_select(0x9EA1, 32, 7, 11, 2, 2, 4, 1);    // $9059
    if (!((menu_grid_select(0x9EA1, 32, 7, 11, 2, 2, 4, 1) == 1))) goto L_906A;    // $905D
    sub_8F7F();    // $9060
    local10 = 0;    // $9064
    local11 = 0;    // $9066
    goto L_900E;    // $9067
L_906A:
    if ((local9 != 32)) goto L_90C1;    // $906E
    if (local11) goto L_908F;    // $9072
    if (local10) goto L_908F;    // $9076
    sub_E140(0x7D3B, 0x9EA2);    // $907F
    sub_E140(0x7D42, 0x9EA6);    // $9089
    return 1;    // $908E
L_908F:
    if (local11) goto L_90B5;    // $9090
    sub_E140(0x7D3B, 0x7D60);    // $9099
    sub_F395(0x7D60, 7, 0);    // $90A2
    *(byte*)(fp - 13) = 0;    // $90A7
    mem_7D00 = 1;    // $90AB
    local11 = (local11 + 1);    // $90B0
    phi_val_911f = 0;    // $90B2
    goto L_911F;    // $90B2
L_90B5:
    sub_E140(0x7D42, 0x7D60);    // $90BB
    return 0;    // $90C0
L_90C1:
    local9 = (local9 - 1);    // $90C3
    local8 = *(byte*)((((unsigned)local9 >> 2) + 0x9E7A));    // $90CC
    local7 = *(byte*)(((local9 & 3) + 0x9E82));    // $90D5
    vm_syscall(24, local8, local7, 1, 1, (fp - 11), &local6, 255);    // $90E7
    if ((*(byte*)(fp - 11) == 226)) {    // $90F2
    local10 = (local10 ? (local10 - 1) : 0);    // $90FF
    *(byte*)((local10 + 0x7D60)) = 0;    // $9107
    } else {
    *(byte*)((local10 + 0x7D60)) = *(byte*)(fp - 11);    // $9114
    *(byte*)((local10 + 0x7D61)) = 0;    // $911C
    phi_val_911f = (local10 + 1);    // $911E
L_911F:
    local10 = phi_val_911f;    // $911F
    }
L_9120:
    if ((local10 < 6)) goto L_9015;    // $9123
    sub_8FAF();    // $9126
    sub_E140((local11 ? 0x7D42 : 0x7D3B), 0x7D60);    // $913A
    mem_7D60 = 0;    // $913F
    local11 = (local11 + 1);    // $9144
    mem_7D00 = 1;    // $9146
    if ((local11 < 2)) goto L_900C;    // $914C
    return 0;    // $9150
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9151
// (body @ $9156)

word sub_9151(void) {
    sub_F412(2, 224, 0xAB6F, 5, 9, 0);    // $9160
    sub_BE7D();    // $9164
    if (sub_8FFF()) goto L_917B;    // $916A
    sub_BEF3(0x7D3B);    // $9170
L_917B:
    sub_BEF3(0x7D42);    // $9177
    local11 = ((sub_E179(0x7D3B) + sub_E179(0x7D42)) + 1);    // $918D
    set_cursor_clamped(14, 8);    // $9190
    draw_fmt(0x9EAC, 0x7D3B);    // $919A
    draw_fmt(0x9EAF, 0x7D42);    // $91A4
    vm_syscall(7, (local11 + 14), 8, (13 - local11), 1, 0, 0);    // $91B4
    return sub_F412(2, 224, 0xABFD);    // $91C3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $91C4
// (body @ $91C9)

word sub_91C4(void) {
    sub_8003();    // $91C9
    read_button_p0(0x9EBF);    // $91CF
    return prompt_msg_confirm();    // $91D6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $91D7
// (body @ $91DC)

word sub_91D7(void) {
    set_cursor_clamped(20, 16);    // $91E0
    return draw_fmt(0x9ECB, mem_7844);    // $91EF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $91F0
// (body @ $91F5)

word sub_91F0(void) {
    local11 = 1;    // $91F6
    sub_8003();    // $91F7
    read_button_p0(0x9ED4);    // $91FD
    local10 = mem_7C8C;    // $9204
    do {    // $9205
        mem_7C8C = local10;    // $9206
        local11 = prompt_number_input(1, 3);    // $920F
    } while ((local11 == 1));    // $9214
    mem_7844 = local11;    // $9218
    return sub_91D7();    // $921E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $921F
// (body @ $9224)

word sub_921F(void) {
    set_cursor_clamped(20, 18);    // $9228
    return draw_fmt(0x9EE6, *(word*)(((((mem_7845 & 8) ? 0 : 1) << 1) + 0x9EB4)));    // $9247
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9248
// (body @ $924D)

word sub_9248(void) {
    sub_8003();    // $924D
    read_button_p0(0x9EF1);    // $9253
    if (prompt_confirm()) {    // $925A
    phi_val_926e = (mem_7845 | 8);    // $9263
    } else {
    phi_val_926e = (mem_7845 & 247);    // $926D
    }
L_926E:
    mem_7845 = phi_val_926e;    // $926E
    return sub_921F();    // $9274
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9275
// (body @ $927A)

word sub_9275(word arg1) {
    phi_val_92ce = (arg1 + 2);    // $927C
    goto L_92CE;    // $927C
L_927F:
    *(word*)((local11 + 8)) = (*(word*)((local11 + 8)) + 0x07D0);    // $9288
    *(word*)((local11 + 10)) = (*(word*)((local11 + 10)) + 200);    // $9292
    *(byte*)((local11 + 21)) = (wait_for_button_x6_d183(21) + 65);    // $929F
    *(byte*)((local11 + 20)) = (wait_for_button_x6_d183(21) + 65);    // $92AC
    *(byte*)((local11 + 22)) = (wait_for_button_x6_d183(21) + 65);    // $92B9
    phi_val_92c7 = (local11 + 2);    // $92BC
    goto L_92C7;    // $92BC
L_92BF:
    *(byte*)((local10 + 16)) = 80;    // $92C5
    phi_val_92c7 = local10;    // $92C6
L_92C7:
    local10 = *(word*)(phi_val_92c7);    // $92C8
    if (local10) goto L_92BF;    // $92CA
    phi_val_92ce = local11;    // $92CD
L_92CE:
    local11 = *(word*)(phi_val_92ce);    // $92CF
    if (local11) goto L_927F;    // $92D1
    return local11;    // $92D4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $92D5
// (body @ $92DA)

word sub_92D5(void) {
    *(byte*)(fp - 3) = 0;    // $92DB
    local11 = 0x73F4;    // $92E1
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $92FD
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) | 48);    // $92EE
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $92F3
        local11 = (local11 + 25);    // $92FA
    }
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)41);    // $9306
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9307
// (body @ $930C)

word sub_9307(void) {
    sub_92D5();    // $930C
    *(byte*)(fp - 3) = ((mem_7844 << 1) - 1);    // $9314
    local1 = ((mem_6005 * 9) + 0x9F01);    // $9320
    *(byte*)&local11 = 0;    // $9322
    while (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 3))) {    // $935B
        if ((*(byte*)(local1) == 255)) break;    // $932E
        *(word*)(fp - 27) = ((*(byte*)(local1) * 34) + 0x71D4);    // $933A
        if (*(word*)(*(word*)(fp - 27))) {    // $933F
        if (is_province_flag_set(*(word*)(fp - 27))) goto L_9358;    // $9348
        sub_9275(*(word*)(fp - 27));    // $934D
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $9355
        }
L_9358:
        local1 = (local1 + 1);    // $935A
    }
L_9367:
    return ((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 3));    // $9367
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9368
// (body @ $936D)

word sub_9368(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) {    // $9389
        *(byte*)((*(byte*)(fp - 1) + 0x77F7)) = 0;    // $937A
        *(byte*)((*(byte*)(fp - 1) + 0x7D04)) = 0;    // $9384
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9389
    }
    mem_7D02 = 0;    // $9395
    mem_7844 = 2;    // $9399
    mem_7845 = (mem_7845 | 8);    // $93A2
    return mem_7845;    // $93A5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $93A6
// (body @ $93AB)

word sub_93A6(word arg1, word arg2) {
    if (((unsigned)*(byte*)&arg1 <= (unsigned)20)) {    // $93B1
    if ((!((*(byte*)&arg2 != 1)))) return 0;    // $93B9
    return 1;    // $93BF
    }
L_93C0:
    if (((unsigned)*(byte*)&arg1 > (unsigned)20)) {    // $93C6
    if (((unsigned)*(byte*)&arg1 <= (unsigned)40)) {    // $93CF
    if ((!((*(byte*)&arg2 != 1)))) return 2;    // $93D7
    return 3;    // $93DD
    }
    }
L_93DE:
    if ((!((*(byte*)&arg2 != 1)))) return 4;    // $93E3
    return 5;    // $93E9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $93EA
// (body @ $93EF)

word sub_93EA(word arg1) {
    set_cursor_clamped(19, 10);    // $93F2
    return draw_fmt(0x9F80, *(word*)((((*(byte*)&arg1 - 1) << 1) + 0x9F38)));    // $9408
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9409
// (body @ $940E)

word sub_9409(word arg1) {
    set_cursor_clamped(23, 10);    // $9411
    return draw_fmt(0x9F84, *(byte*)&arg1);    // $9420
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9421
// (body @ $9426)

word sub_9421(word arg1) {
    set_cursor_clamped(19, 11);    // $9429
    return draw_fmt(0x9F88, *(byte*)&arg1);    // $9438
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9439
// (body @ $943E)

word sub_9439(word arg1) {
    set_cursor_clamped(16, 12);    // $9441
    return draw_fmt(0x9F8C, *(word*)((((*(byte*)&arg1 - 1) << 1) + 0x9D22)));    // $9457
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9458
// (body @ $945D)

word sub_9458(word arg1) {
    set_text_color_clamp3(0);    // $945E
    set_cursor_clamped(23, 16);    // $9466
    draw_fmt(0x9F8F, *(byte*)&arg1);    // $9471
    local11 = sub_E1E2((*(byte*)&arg1 - 1));    // $947E
    return sub_E1E2((*(byte*)&arg1 - 1));    // $947F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9480
// (body @ $9485)

word sub_9480(void) {
    local11 = sub_F412(2, 240, 0xAD03, 1, 1, 3, 0x8004, 0x6004, ((0x7858 - 0x6004) + 1));    // $94A2
    vm_syscall(3, 0, 0);    // $94A6
    local10 = sub_F412(2, 240, 0xAD03, 1, 1, 2, 0x8004, 0x6004, ((0x7DAC - 0x6004) + 1));    // $94C7
    vm_syscall(3, 0, 1);    // $94CB
    vm_syscall(7, 7, 25, 15, 1, 0, 0);    // $94D7
    set_cursor_clamped(7, 25);    // $94DE
    if ((!(local11) || !(local10))) {    // $94E7
    draw_fmt_mode1(0x9F96);    // $94ED
    return 0;    // $94F2
    }
L_94F3:
    if (((local11 == 1) || (local10 == 1))) {    // $94FC
    draw_fmt_mode1(0x9FAA);    // $9502
    return 0;    // $9507
    }
L_9508:
    draw_fmt_mode1(0x9FBE);    // $950B
    return 1;    // $9510
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9511
// (body @ $9516)

word sub_9511(void) {
    mem_6004 = 0;    // $9517
    return read_banked_data(2, 248, ((mem_6005 * 20) + 0xA004), 0x6006, 20);    // $9532
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9533
// (body @ $9538)

word sub_9533(void) {
    local11 = 0;    // $9539
    do {    // $953A
        *(byte*)((local11 + 0x601A)) = 0;    // $9541
        local11 = (local11 + 1);    // $9544
    } while (((unsigned)local11 < (unsigned)3));    // $9548
    mem_601D = 0;    // $954C
    mem_601E = 0;    // $9550
    mem_6020 = 0;    // $9554
    mem_6021 = 0;    // $9558
    return 0;    // $955B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $955C
// (body @ $9561)

word sub_955C(void) {
    return read_banked_data(2, 248, 0xA07C, 0x77F7, ((0x7858 - 0x77F7) + 1));    // $9578
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9579
// (body @ $957E)

word sub_9579(void) {
    *(byte*)(fp - 1) = 0;    // $957F
    local10 = 0x71D4;    // $9585
    goto L_961D;    // $9586
L_9589:
    *(word*)(local10) = 0;    // $958B
    *(word*)((local10 + 2)) = 0;    // $9590
    *(word*)((local10 + 4)) = 0;    // $9595
    *(byte*)((local10 + 6)) = 50;    // $959B
    *(byte*)((local10 + 7)) = 0;    // $95A0
    *(byte*)((local10 + 8)) = 255;    // $95A7
    read_banked_data(2, 248, (((mem_6005 << 4) + *(byte*)(fp - 1)) + 0xA0DE), (local10 + 9), 1);    // $95C0
    *(word*)((local10 + 10)) = 0;    // $95C8
    *(word*)((local10 + 12)) = 0;    // $95CD
    *(byte*)&local11 = 0;    // $95CF
    goto L_95E6;    // $95D2
L_95D5:
    *(byte*)(((*(byte*)&local11 + local10) + 14)) = 50;    // $95DE
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $95E3
L_95E6:
    if (((unsigned)*(byte*)&local11 < (unsigned)16)) goto L_95D5;    // $95EC
    *(byte*)((local10 + 30)) = 255;    // $95F6
    *(byte*)((local10 + 31)) = 255;    // $95FE
    *(byte*)((local10 + 32)) = 255;    // $9606
    *(byte*)((local10 + 33)) = 255;    // $960E
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9613
    local10 = (local10 + 34);    // $961A
L_961D:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)16)) goto L_9589;    // $9623
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)16);    // $9626
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $9627
// (body @ $962C)

word sub_9627(void) {
    sub_99EA();    // $962C
    read_banked_data(2, 251, (((mem_6005 << 1) << 1) + 0xA004), &local11, 2);    // $9642
    local10 = 0;    // $9647
    *(word*)(fp - 41) = 0x6031;    // $964B
    goto L_97CB;    // $964D
L_9650:
    read_banked_data(2, 249, ((local11 * 3) + 0xB4A4), (*(word*)(fp - 41) + 4), 3);    // $9661
    *(word*)((*(word*)(fp - 41) + 19)) = local11;    // $966B
    read_banked_data(2, 251, ((local11 * 22) + 0xA01C), (fp - 37), 22);    // $967F
    read_banked_data(2, 249, ((mem_6005 + (*(word*)(fp - 29) * 6)) + 0xA004), (fp - 15), 1);    // $969B
    local6 = *(word*)(((mem_6005 << 1) + (fp - 27)));    // $96AA
    *(byte*)&local5 = *(byte*)((mem_6005 + (fp - 35)));    // $96B5
    *(byte*)(fp - 13) = *(byte*)(((*(byte*)&local5 * 25) + 0x7402));    // $96C3
    local10 = ((unsigned)(local6 & 0x0200) >> 9);    // $96CD
    local9 = ((unsigned)(local6 & 0x0C00) >> 10);    // $96D5
    local8 = ((unsigned)(local6 & 0x3000) >> 12);    // $96DD
    local7 = ((unsigned)(local6 & 0xC000) >> 14);    // $96E5
    if (!((local9 & 1))) goto L_9731;    // $96E9
    if ((local8 != 1)) goto L_9723;    // $96EF
    *(word*)(((*(byte*)&local5 * 25) + 0x73F6)) = *(word*)(fp - 41);    // $96FF
    if ((local7 != 2)) goto L_9720;    // $9703
    *(word*)(((*(byte*)(fp - 13) * 34) + 0x71D4)) = *(word*)(fp - 41);    // $9713
L_9720:
    sub_9B11(*(byte*)(fp - 13), *(byte*)&local5);    // $971C
    goto L_9731;    // $9720
L_9723:
    *(word*)(((*(byte*)&local5 * 25) + 0x73FA)) = *(word*)(fp - 41);    // $9730
L_9731:
    if ((local7 != 1)) goto L_9745;    // $9734
    *(word*)(((*(byte*)(fp - 13) * 34) + 0x71D8)) = *(word*)(fp - 41);    // $9744
L_9745:
    if ((local8 == 2)) goto L_97A5;    // $9748
    *(byte*)((*(word*)(fp - 41) + 7)) = *(byte*)(fp - 13);    // $9752
    if ((local7 != 2)) goto L_976B;    // $9756
    *(word*)((*(word*)(fp - 41) + 12)) = 100;    // $975F
    *(word*)((*(word*)(fp - 41) + 14)) = 0x03E8;    // $9767
    goto L_979E;    // $9768
L_976B:
    if ((local8 != 1)) goto L_9783;    // $976E
    *(word*)((*(word*)(fp - 41) + 12)) = 50;    // $9777
    *(word*)((*(word*)(fp - 41) + 14)) = 0x01F4;    // $977F
    goto L_9790;    // $9780
L_9783:
    *(word*)((*(word*)(fp - 41) + 12)) = 10;    // $9788
    *(word*)((*(word*)(fp - 41) + 14)) = 100;    // $978F
L_9790:
    *(byte*)((*(word*)(fp - 41) + 8)) = *(byte*)(fp - 15);    // $9797
    *(byte*)((*(word*)(fp - 41) + 9)) = 1;    // $979D
L_979E:
    *(byte*)((*(word*)(fp - 41) + 16)) = 10;    // $97A4
L_97A5:
    if (!((local9 & 2))) goto L_97B2;    // $97A8
    *(word*)(*(word*)(fp - 41)) = 0;    // $97AE
    goto L_97B9;    // $97AF
L_97B2:
    *(word*)(*(word*)(fp - 41)) = (*(word*)(fp - 41) + 21);    // $97B8
L_97B9:
    if ((local10 == 1)) goto L_97C5;    // $97BC
    local11 = (local6 & 0x01FF);    // $97C4
L_97C5:
    *(word*)(fp - 41) = (*(word*)(fp - 41) + 21);    // $97C9
L_97CB:
    if (!(local10)) goto L_9650;    // $97CC
    mem_77F5 = *(word*)(fp - 41);    // $97D1
    read_banked_data(2, 251, (((mem_6005 << 1) << 1) + 0xA006), &local11, 2);    // $97E7
    read_banked_data(2, 251, ((local11 * 22) + 0xA01C), (fp - 37), 22);    // $97FE
    mem_7847 = *(byte*)(fp - 37);    // $9805
    mem_7848 = *(byte*)(fp - 36);    // $980B
    mem_7849 = *(byte*)((mem_6005 + (fp - 35)));    // $9818
    mem_784A = *(word*)(fp - 29);    // $981D
    mem_784C = *(word*)(((mem_6005 << 1) + (fp - 27)));    // $982B
    return *(word*)(((mem_6005 << 1) + (fp - 27)));    // $982E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank17.asm sub $982F
// (body @ $9834)

word sub_982F(void) {
    sub_9511();    // $9834
    sub_9533();    // $9837
    sub_955C();    // $983A
    sub_9579();    // $983D
    sub_9847();    // $9840
    return sub_9627();    // $9846
}
