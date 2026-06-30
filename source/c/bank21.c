// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A003
// (body @ $A008)

word sub_A003(word arg1) {
    mem_7C88 = 1;    // $A009
    mem_7916 = 1;    // $A00D
    *(byte*)(fp - 1) = officer_select_screen(0, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 4, 255, sub_D92F(*(word*)((mem_782F + 2))), 255);    // $A03F
    if (!(*(byte*)(fp - 1))) return sub_9724();    // $A045
    end_fullscreen();    // $A053
    draw_selection_cursors();    // $A057
    sub_96E5();    // $A05A
    mem_7D44 = set_cursor_clamped_cbe0(0xA7FC, 0, sub_95D1(arg1));    // $A06B
    if (((mem_7D44 == 1))) return guarded_call_c958();    // $A074
    local10 = sub_95EB(arg1);    // $A080
    sub_96E5();    // $A081
    mem_7D46 = set_cursor_clamped_cbe0(0xA811, 0, local10);    // $A08D
    if (((mem_7D46 == 1))) return guarded_call_c958();    // $A096
    sub_96E5();    // $A09D
    *(byte*)&local11 = sub_D92F(*(word*)((mem_782F + 2)));    // $A0AE
    if (!((sub_D92F(*(word*)((mem_782F + 2))) == *(byte*)(fp - 1)))) goto L_A0C7;    // $A0B3
    draw_fmt_mode1(0xA826);    // $A0B9
    if (!(read_button_p0_cc69())) return guarded_call_c958();    // $A0C0
    mem_7BEF = 48;    // $A0C9
    mem_7BF1 = 0;    // $A0CD
    sub_9C8B(mem_782F, arg1);    // $A0D4
    guarded_call_c958();    // $A0D8
    call_in_bank(2, 226, 0xB5D2, arg1, *(byte*)&local11);    // $A0E7
    return sub_9724();    // $A0EE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A0EF
// (body @ $A0F4)

word sub_A0EF(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A0F9
    local9 = 0x73F4;    // $A100
    local10 = 0;    // $A102
    while (((unsigned)local10 < (unsigned)41)) {    // $A14E
        if (sub_8E6E(mem_782F, local10)) {    // $A10F
        if (is_field15_set(local9)) goto L_A139;    // $A117
        if (is_d8ba_zero(local9)) goto L_A12D;    // $A11F
        if (!(same_d8ba(mem_782F, local9))) goto L_A139;    // $A12A
L_A12D:
        } else {
        }
L_A143:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $A143
        local10 = (local10 + 1);    // $A146
        local9 = (local9 + 25);    // $A14B
    }
    sub_9779();    // $A155
    sub_96E5();    // $A158
    draw_fmt_mode1(0xA83D);    // $A15E
    local11 = select_province_on_map(1);    // $A16E
    if (((local11 == 1))) return sub_8C60(mem_782F, 0);    // $A173
    reset_turn_counters();    // $A17F
    local11 = (local11 - 1);    // $A184
    local9 = sub_E1E2(local11);    // $A18B
    mem_7860 = local9;    // $A18D
    sub_A003(sub_E1E2(local11));    // $A197
    mem_7860 = 0;    // $A19C
    if (is_field16_bit7(mem_782F)) {    // $A1A6
    phi_ret_a1b7 = sub_9779();    // $A1AC
    } else {
    phi_ret_a1b7 = sub_8C60(mem_782F, 1);    // $A1B3
    }
L_A1B7:
    return phi_ret_a1b7;    // $A1B7
    }
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A1B8
// (body @ $A1BD)

word sub_A1B8(word arg1, word arg2) {
    if (!(call_in_bank(2, 227, 0xBAE6, arg1))) return 1;    // $A1C9
    if (!((((unsigned)mem_7D44 > (unsigned)0) || ((unsigned)mem_7D46 > (unsigned)0)))) goto L_A224;    // $A1DB
    sub_96E5();    // $A1DE
    draw_fmt_mode1(0xA849);    // $A1E4
    if (!(read_button_p0_cc69())) goto L_A224;    // $A1EB
    sub_8CE8(arg2);    // $A1EF
    mem_7D30 = 12;    // $A1F4
    mem_7D38 = arg2;    // $A1F8
    mem_7D34 = arg1;    // $A1FC
    sub_9605(mem_782F);    // $A202
    call_in_bank(2, 227, 0xB231);    // $A20D
    call_in_bank(2, 227, 0xB9E8);    // $A218
    if (!(!(sub_8F17()))) return 0;    // $A21F
    return 1;    // $A225
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A226
// (body @ $A22B)

word sub_A226(void) {
    local9 = 0x73F4;    // $A22E
    local10 = 0;    // $A230
    while (((unsigned)local10 < (unsigned)41)) {    // $A270
        if (is_d8ba_zero(local9)) goto L_A24F;    // $A239
        if ((local9 == mem_782F)) goto L_A24F;    // $A241
        if (same_d8ba(local9, mem_782F)) goto L_A25C;    // $A24C
L_A24F:
        goto L_A265;    // $A259
L_A25C:
L_A265:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $A265
        local10 = (local10 + 1);    // $A268
        local9 = (local9 + 25);    // $A26D
    }
    sub_9779();    // $A277
    sub_96E5();    // $A27A
    draw_fmt_mode1(0xA854);    // $A280
    local11 = select_province_on_map(1);    // $A290
    if (((local11 == 1))) return 1;    // $A295
    mem_7C88 = 1;    // $A29B
    reset_turn_counters();    // $A29E
    local9 = sub_E1E2((local11 - 1));    // $A2A8
    mem_7916 = 1;    // $A2AA
    local8 = select_one_officer(2, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 0, 0);    // $A2CC
    if (!(!(sub_973C(local8)))) return 1;    // $A2D2
    mem_7860 = local9;    // $A2D8
    draw_selection_cursors();    // $A2DB
    *(byte*)(fp - 9) = sub_A1B8(local9, local8);    // $A2E4
    guarded_call_c958();    // $A2E7
    mem_7860 = 0;    // $A2EB
    return *(byte*)(fp - 9);    // $A2F1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A2F2
// (body @ $A2F7)

word sub_A2F2(void) {
    if (!((*(word*)((mem_782F + 8)) || *(word*)((mem_782F + 10))))) goto L_A310;    // $A304
    if (*(word*)(*(word*)((mem_782A + 2)))) goto L_A316;    // $A30D
L_A310:
    return sub_899F(8);    // $A315
L_A316:
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A31B
    *(byte*)(fp - 1) = sub_A226();    // $A322
    if (*(byte*)(fp - 1)) {    // $A328
    phi_ret_a339 = sub_8C60(mem_782F, 1);    // $A333
    } else {
    phi_ret_a339 = sub_9779();    // $A336
    }
L_A339:
    return phi_ret_a339;    // $A339
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A33A
// (body @ $A33F)

word sub_A33A(void) {
    if (!(!(sub_8F17()))) return sub_8F17();    // $A342
    mem_7C82 = (mem_7C82 | 15);    // $A34C
    return sub_8C60(mem_782F, 1);    // $A357
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A358
// (body @ $A35D)

word sub_A358(word arg1) {
    local9 = 0;    // $A35E
    build_officer_skill_list(arg1);    // $A367
    phi_val_a397 = 0x7BE1;    // $A36E
    while (*(word*)(local10)) {    // $A397
        if (is_d8ba_zero(local11)) goto L_A395;    // $A376
        if (same_d8ba(local11, mem_782F)) {    // $A381
        if (is_field15_set(local11)) goto L_A395;    // $A389
        local9 = (local9 + sub_D8F0(local11));    // $A394
        }
L_A395:
        phi_val_a397 = (local10 + 2);    // $A396
        local10 = phi_val_a397;    // $A397
        local11 = *(word*)(local10);    // $A39A
    }
    return sub_F34C(((4 - mem_7844) * 0x01F4), ((unsigned)local9 / (unsigned)6));    // $A3B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A3B3
// (body @ $A3B8)

word sub_A3B3(word arg1) {
    local10 = *(word*)(arg1);    // $A3BA
    local9 = get_entity_namefield_word(local10, 1);    // $A3C1
    goto L_A3DA;    // $A3C3
L_A3C6:
    if (!((*(word*)(((*(byte*)(fp - 1) << 1) + 0xA860)) == local9))) goto L_A3D6;    // $A3D1
    return 0;    // $A3D5
L_A3D6:
L_A3DA:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A3DA
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)7)) goto L_A3C6;    // $A3E2
    if (sub_8F88()) goto L_A3ED;    // $A3E8
    return 0;    // $A3EC
L_A3ED:
    local7 = arg1->debt;    // $A3F0
    if (!(*(word*)(arg1->debt))) goto L_A3F7;    // $A3F2
    return 0;    // $A3F6
L_A3F7:
    build_officer_skill_list(arg1->debt);    // $A402
    phi_val_a41a = 0x7BE1;    // $A409
    goto L_A41A;    // $A409
L_A40C:
    if (!(is_d8ba_zero(*(word*)(local8)))) goto L_A418;    // $A413
    return 0;    // $A417
L_A418:
    phi_val_a41a = (local8 + 2);    // $A419
L_A41A:
    local8 = phi_val_a41a;    // $A41A
    if (*(word*)(local8)) goto L_A40C;    // $A41D
    if (!(((unsigned)sub_D8F0(local7) > (unsigned)sub_A358(local7)))) goto L_A432;    // $A42D
    return 0;    // $A431
L_A432:
    return ((100 - get_entity_namefield_byte(local10, 2)) + ((unsigned)*(byte*)((mem_782A + 6)) / (unsigned)3));    // $A447
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A448
// (body @ $A44D)

word sub_A448(void) {
    mem_7C88 = 1;    // $A44E
    mem_7916 = 1;    // $A452
    return select_one_officer(3, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 0, 10);    // $A474
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A475
// (body @ $A47A)

word sub_A475(word arg1) {
    mem_7D38 = sub_A448();    // $A47D
    sub_9724();    // $A480
    if (!(mem_7D38)) return mem_7D38;    // $A486
    sub_8CE8(mem_7D38);    // $A48D
    *(byte*)(fp - 1) = roll_percent(sub_A3B3(arg1));    // $A49B
    sub_9779();    // $A49E
    if (!(sub_8CF6(*(byte*)(fp - 1), 15, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 15, 2, 0);    // $A4AC
    *(word*)(fp - 3) = draw_entity_name(*(word*)(arg1), 0);    // $A4B8
    mem_7D30 = 4;    // $A4BB
    mem_7D40 = arg1;    // $A4BF
    mem_7D34 = arg1->debt;    // $A4C5
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A4D3
    call_in_bank(2, 227, 0xB231);    // $A4DD
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A4EC
    switch (mem_7D32) {    // $A4F3
    case 0:
        sub_E140(0x7D7A, 0xA86E);    // $A506
        sub_E157(0x7D7A, *(word*)(fp - 3));    // $A50F
        sub_E157(0x7D7A, 0xA87B);    // $A519
        sub_8A58();    // $A51D
        phi_ret_a523 = sfx_cancel();    // $A520
L_A523:
        return phi_ret_a523;    // $A523
    case 1:
        sub_E140(0x7D7A, 0xA890);    // $A52A
        sub_E157(0x7D7A, *(word*)(fp - 3));    // $A533
        sub_E157(0x7D7A, 0xA892);    // $A53D
        sub_8A58();    // $A541
        phi_ret_a523 = sfx_confirm();    // $A547
        goto L_A523;    // $A547
    default:
        phi_ret_a523 = call_in_bank(2, 227, 0xB34F);    // $A555
        goto L_A523;    // $A555
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A558
// (body @ $A55D)

word sub_A558(void) {
    local11 = call_in_bank(2, 226, 0xB35C, 0, 3, 0);    // $A56B
    if (!(local11)) return sub_8C60(mem_782F, 1);    // $A56D
    if (is_province_flag_set(local11)) {    // $A57E
    sub_8C60(mem_782F, 1);    // $A585
    return sub_899F(18);    // $A58F
    }
L_A590:
    if (!(!(sub_9757(1)))) return sub_9757(1);    // $A595
    sub_9724();    // $A599
    sub_A475(local11);    // $A59D
    return sub_A33A();    // $A5A4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A5A5
// (body @ $A5AA)

word sub_A5A5(void) {
    *(byte*)&local11 = ((unsigned)(mem_782E & 240) >> 4);    // $A5B3
    *(byte*)(fp - 1) = (mem_782E & 15);    // $A5BB
    switch (*(byte*)&local11) {    // $A5C1
    case 5:
L_A5D5:
    default:
        return (*(mem_A8B5))();    // $A5D6
    case 7:
        goto L_A5D5;    // $A5E0
    case 9:
        return sub_A7C3();    // $A5E6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A5E7
// (body @ $A5EC)

word sub_A5E7(void) {
    sub_96E5();    // $A5EC
    draw_fmt_mode1(0xA8D6);    // $A5F2
    if (read_button_p0_cc69()) {    // $A5F9
    mem_7845 = (mem_7845 | 32);    // $A603
    call_in_bank(2, 240, 0xB17A);    // $A60D
    mem_7845 = (mem_7845 & 223);    // $A619
    }
L_A61C:
    return sub_A620();    // $A61F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A620
// (body @ $A625)

word sub_A620(void) {
    sub_96E5();    // $A625
    draw_fmt_mode1(0xA8E4);    // $A62B
    if (!(read_button_p0_cc69())) return 0;    // $A632
    sub_97A3();    // $A637
    reset_turn_counters();    // $A63A
    sub_9779();    // $A63D
    *(byte*)((sub_E1C6(mem_782A) + 0x77F7)) = 0;    // $A64D
    if (scan_records_for_flag()) {    // $A651
    sub_96E5();    // $A654
    draw_fmt_mode1(0xA8EE);    // $A65A
    if (read_button_p0_cc69()) goto L_A6A1;    // $A661
    sub_E1F2();    // $A664
    reset_turn_counters();    // $A667
    sub_D681(12, 4, 0xA8E0);    // $A66F
    vm_syscall(8, 11, 11, 10, 6, 0xBD04, 0xBD40, 243);    // $A681
    vm_syscall(8, 9, 19, 14, 1, 0xA8BA, 0xA8C8, 245);    // $A694
    maybe_reset_audio();    // $A698
L_A69E:
    sub_D63C();    // $A69B
    goto L_A69E;    // $A69E
    }
L_A6A1:
    sub_96E5();    // $A6A1
    draw_fmt_mode1_c69d(0xA900, draw_entity_name(mem_782C, 0));    // $A6B0
    sub_8DE3(mem_782F);    // $A6B7
    return 1;    // $A6BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A6BD
// (body @ $A6C2)

word sub_A6BD(void) {
    sub_96E5();    // $A6C2
    draw_fmt_mode1(0xA929);    // $A6C8
    set_cursor_clamped(8, 24);    // $A6CF
    read_button_p0(0xA931);    // $A6D6
    local11 = menu_grid_select(0xA93C, 2, 7, 24, 5, 0, 1, 1);    // $A6E9
    switch (local11) {    // $A6EB
    case 1:
        phi_val_a6fe = (mem_7845 | 8);    // $A6FD
L_A6FE:
        mem_7845 = phi_val_a6fe;    // $A6FE
    default:
        return 0;    // $A702
    case 2:
        *(word*)(fp - 7) = 0x73F4;    // $A706
        local10 = 0;    // $A709
        *(byte*)(fp - 5) = 1;    // $A70B
        while (((unsigned)local10 < (unsigned)41)) {    // $A735
            if (is_field15_set(*(word*)(fp - 7))) {    // $A717
            *(byte*)(fp - 5) = 0;    // $A71B
            sub_96E5();    // $A71E
            return draw_fmt_mode1(0xA93D);    // $A728
            }
L_A729:
            local10 = (local10 + 1);    // $A72B
            *(word*)(fp - 7) = (*(word*)(fp - 7) + 25);    // $A731
        }
        phi_val_a6fe = (mem_7845 & 247);    // $A744
        goto L_A6FE;    // $A744
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A747
// (body @ $A74C)

word sub_A747(void) {
    sub_96E5();    // $A74C
    local11 = set_cursor_clamped_cbe0(0xA973, 1, 10);    // $A758
    if ((local11 != 1)) {    // $A75D
    mem_7846 = local11;    // $A761
    }
L_A764:
    return 0;    // $A765
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A766
// (body @ $A76B)

word sub_A766(void) {
    if (mem_7920) goto L_A790;    // $A76E
    open_window(10, 10, 4);    // $A77B
    mem_7C90 = 12;    // $A780
    set_cursor_clamped(12, 11);    // $A785
L_A790:
    read_button_p0(0xA984);    // $A78C
    set_cursor_clamped(19, 13);    // $A793
    draw_fmt(0xA9A1, mem_7846);    // $A79E
    set_cursor_clamped(18, 15);    // $A7A5
    return draw_fmt(0xA9A5, ((mem_7845 & 8) ? 0xA9A8 : 0xA9AC));    // $A7C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A7C3
// (body @ $A7C8)

word sub_A7C3(void) {
    do {    // $A7C8
        sub_A766();    // $A7C8
        sub_96E5();    // $A7CB
        draw_fmt_mode1(0xA9B6);    // $A7D1
        local11 = menu_grid_select(0xA9C3, 3, 11, 13, 0, 2, 3, 1);    // $A7E3
        if ((local11 == 1)) break;    // $A7E8
    } while (!((*(*(word*)((((local11 - 1) << 1) + 0xA9B0))))()));    // $A7F4
L_A7F7:
    return sub_97A3();    // $A7FA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AA83
// (body @ $AA88)

word sub_AA83(void) {
    build_officer_skill_list(mem_782F);    // $AA92
    phi_val_aaf5 = 0x7BE1;    // $AA99
    while (*(word*)(local11)) {    // $AAF5
        if (!(((*(byte*)((local10 + 15)) != 255) ? 1 : 0))) goto L_AAF3;    // $AAAB
        if (!(((sub_D8BA(local10) == sub_D8BA(mem_782F)) ? 1 : 0))) goto L_AAD4;    // $AAC5
        if (!((*(byte*)((local10 + 16)) & 32))) goto L_AAF3;    // $AACF
        return local10;    // $AAD3
L_AAD4:
        if (!((*(byte*)((local10 + 15)) == ((unsigned)(mem_782A - 0x71D4) / (unsigned)34)))) goto L_AAF3;    // $AAE4
        if (!(!((*(byte*)((local10 + 16)) & 64)))) return local10;    // $AAEE
        phi_val_aaf5 = (local11 + 2);    // $AAF4
        local11 = phi_val_aaf5;    // $AAF5
        local10 = *(word*)(local11);    // $AAF8
    }
    return 0;    // $AAFD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AAFE
// (body @ $AB03)

word sub_AAFE(void) {
    if (!(sub_8F01())) return 0;    // $AB06
    local11 = sub_F36C(sub_D8F0(mem_782F), 200);    // $AB1A
    local10 = ((unsigned)*(word*)((mem_782F + 10)) / (unsigned)(((unsigned)((get_entity_namefield_byte(mem_782C, 1) + 50) * 3) / (unsigned)110) + 2));    // $AB33
    if (((unsigned)local10 < (unsigned)local11)) {    // $AB37
    local9 = sub_F34C(sub_F34C((local11 - local10), (0x7530 - *(word*)((mem_782F + 10)))), sub_D7A8(sub_D7A8(*(word*)((mem_782F + 8)), 60), *(byte*)((mem_782F + 24))));    // $AB6C
    if (((unsigned)local9 > (unsigned)((unsigned)local11 / (unsigned)5))) {    // $AB74
    sub_8CE8(mem_7D72);    // $AB7A
    sub_8FC9(local9);    // $AB7F
    return sub_9DA0();    // $AB86
    }
    }
L_AB87:
    return 0;    // $AB88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AB89
// (body @ $AB8E)

word sub_AB89(void) {
    if (!((*(byte*)((mem_782F + 19)) != 255))) goto L_AC24;    // $AB98
    local11 = ((*(byte*)((mem_782F + 19)) * 25) + 0x73F4);    // $ABA8
    if (!(!((sub_D8BA(local11) ? 0 : 1)))) return 1;    // $ABB6
    if (!(((sub_D8BA(local11) == sub_D8BA(mem_782F)) ? 1 : 0))) goto L_ABF3;    // $ABD2
    if (!((!(0) || !((*(byte*)((local11 + 16)) & 32))))) goto L_AC24;    // $ABEE
    return 1;    // $ABF2
L_ABF3:
    if (!(((*(byte*)((local11 + 15)) != 255) ? 1 : 0))) goto L_AC24;    // $AC02
    if ((!(((*(byte*)((local11 + 15)) == ((unsigned)(mem_782A - 0x71D4) / (unsigned)34)) || !((*(byte*)((local11 + 16)) & 64)))))) return 1;    // $AC1F
    return 0;    // $AC25
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AD83
// (body @ $AD88)

word sub_AD83(word arg1, word arg2) {
    if (is_province_bit_set(arg1, mem_782A)) {    // $AD90
    *(byte*)((mem_782A + 8)) = 255;    // $AD9B
    return 0;    // $AD9D
    }
L_AD9E:
    if (!(pred_debt_self(arg1))) return 0;    // $ADA3
    *(byte*)(fp - 1) = *(byte*)(((sub_E1C6(mem_782A) + arg1) + 14));    // $ADB3
    if ((!((sub_E1C6(arg1) != *(byte*)((mem_782A + 9)))))) return 0;    // $ADC3
    if (!(*(byte*)&arg2)) goto L_AEB2;    // $ADCB
    if (!(((unsigned)*(byte*)(fp - 1) > (unsigned)70))) goto L_AEB2;    // $ADD4
    if (!((*(byte*)((mem_782A + 33)) == 255))) goto L_AEB2;    // $ADE1
    if ((*(byte*)((mem_782A + 7)) & 2)) goto L_AEB2;    // $ADEB
    mem_7D30 = 2;    // $ADEF
    phi_push_adfa = sub_85A1(arg1, mem_7D72);    // $ADF6
L_ADFA:
    if (!(((unsigned)sub_D7C5(100) < (unsigned)phi_push_adfa))) goto L_AE70;    // $AE03
    phi_val_ae07 = 1;    // $AE06
L_AE07:
    if (phi_val_ae07) goto L_AEAE;    // $AE07
    phi_val_ae0b = 1;    // $AE0A
L_AE0B:
    mem_7D32 = phi_val_ae0b;    // $AE0B
    sub_8CE8(mem_7D72);    // $AE11
    mem_7D38 = mem_7D72;    // $AE18
    mem_7D34 = arg1->debt;    // $AE1E
    call_in_bank(2, 227, 0xB231);    // $AE28
    if ((mem_7D30 == 3)) {    // $AE31
    if ((mem_7D31 == 2)) goto L_AE5C;    // $AE39
    if ((mem_7D31 == 3)) goto L_AE5C;    // $AE41
    if (((unsigned)mem_7D31 < (unsigned)2)) {    // $AE49
    if ((mem_7D32 == 1)) goto L_AE5C;    // $AE51
    if ((mem_7D32 == 3)) {    // $AE59
L_AE5C:
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + mem_7D44);    // $AE67
    }
    }
    }
L_AE68:
    if (!(sub_8F17())) goto L_AECA;    // $AE6B
    return 1;    // $AE6F
L_AE70:
    phi_val_ae07 = 0;    // $AE71
    goto L_AE07;    // $AE71
L_AE74:
    if (!(((unsigned)*(word*)((mem_782F + 8)) > (unsigned)0x012C))) goto L_AEBB;    // $AE7D
    mem_7D30 = 3;    // $AE81
    mem_7D44 = sub_F34C(0x03E8, (sub_D7C5((*(word*)((mem_782F + 8)) - 200)) + 100));    // $AE9B
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - mem_7D44);    // $AEA9
    mem_7D46 = 0;    // $AEAB
L_AEAE:
    phi_val_ae0b = 0;    // $AEAF
    goto L_AE0B;    // $AEAF
L_AEB2:
    if (((unsigned)*(byte*)(fp - 1) > (unsigned)60)) goto L_AE74;    // $AEB8
L_AEBB:
    mem_7D30 = 0;    // $AEBC
    phi_push_adfa = sub_8693(arg1, mem_7D72);    // $AEC7
    goto L_ADFA;    // $AEC7
L_AECA:
    return sub_9DA0();    // $AECD
}
