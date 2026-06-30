// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A003
// (body @ $A008)

word sub_A003(void) {
    read_button_p0(draw_entity_name(*(word*)(mem_7C07), 1));    // $A013
    return read_button_p0(0xBB80);    // $A01E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A01F
// (body @ $A024)

word sub_A01F(void) {
    return read_button_p0(0xBB9F);    // $A02B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A02C
// (body @ $A031)

word sub_A02C(void) {
    return read_button_p0(0xBBD0);    // $A038
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A039
// (body @ $A03E)

word sub_A039(void) {
    read_button_p0(draw_entity_name(*(word*)(mem_7D40), 1));    // $A049
    return read_button_p0(0xBBFE);    // $A054
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A055
// (body @ $A05A)

word sub_A055(void) {
    return read_button_p0(0xBC18);    // $A061
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A062
// (body @ $A067)

word sub_A062(void) {
    return read_button_p0(0xBC46);    // $A06E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A06F
// (body @ $A074)

word sub_A06F(void) {
    read_button_p0(0xBC74);    // $A077
    return draw_fmt(0xBC8F, mem_7D44);    // $A085
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A086
// (body @ $A08B)

word sub_A086(void) {
    return read_button_p0(0xBC97);    // $A092
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A093
// (body @ $A098)

word sub_A093(void) {
    read_button_p0(0xBCBE);    // $A09B
    return draw_fmt(0xBCDE, (sub_E1D4(mem_7D3E) + 1));    // $A0AF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0B0
// (body @ $A0B5)

word sub_A0B0(void) {
    return read_button_p0(0xBCEA);    // $A0BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0BD
// (body @ $A0C2)

word sub_A0BD(void) {
    read_banked_data(2, 245, ((mem_7D48 << 1) + 0xAC26), (fp - 52), 2);    // $A0D4
    read_banked_data(2, 245, *(word*)(fp - 52), (fp - 50), 50);    // $A0E4
    return read_button_p0((fp - 50));    // $A0F0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0F1
// (body @ $A0F6)

word sub_A0F1(void) {
    switch (sub_D7C5(3)) {    // $A0FB
    case 0:
        phi_ret_a10b = sub_A02C();    // $A108
L_A10B:
        return phi_ret_a10b;    // $A10B
    case 1:
        phi_ret_a10b = sub_A055();    // $A10F
        goto L_A10B;    // $A10F
    default:
        phi_ret_a10b = sub_A01F();    // $A115
        goto L_A10B;    // $A115
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A118
// (body @ $A11D)

word sub_A118(void) {
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A12C
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A140
    local11 = ((((unsigned)mem_7D30 >= (unsigned)7) && ((unsigned)mem_7D30 <= (unsigned)11)) ? mem_7D42 : *(word*)(mem_7D36));    // $A15E
    set_cursor_in_window(0, 0);    // $A161
    draw_fmt(0xBD34, draw_entity_name(local11, 2));    // $A16F
    draw_fmt(0xBD38, draw_entity_name(local11, 3));    // $A17D
    mem_7C90 = (*(byte*)(fp - 3) + 1);    // $A185
    mem_7C92 = (*(byte*)(fp - 3) + 11);    // $A18C
    (*(*(word*)(((mem_7D30 << 1) + 0xBD1C))))();    // $A198
    mem_7C90 = 2;    // $A19A
    mem_7C92 = 29;    // $A19F
    return 29;    // $A1A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A1A3
// (body @ $A1A8)

word sub_A1A3(void) {
    local11 = 0x73F4;    // $A1AB
    local10 = 0;    // $A1AD
    while (((unsigned)local10 < (unsigned)41)) {    // $A1E7
        if ((sub_D8BA(local11) == mem_7D36)) {    // $A1BA
        if (!(sub_963F(local11, 0))) goto L_A1D2;    // $A1C3
        } else {
        }
L_A1DC:
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $A1DC
        local10 = (local10 + 1);    // $A1DF
        local11 = (local11 + 25);    // $A1E4
    }
    return ((unsigned)local10 < (unsigned)41);    // $A1EE
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A1EF
// (body @ $A1F4)

word sub_A1EF(void) {
    mem_7860 = *(word*)((mem_7D36 + 2));    // $A1F9
    *(byte*)(fp - 5) = 0;    // $A1FD
L_A203:
    sub_A1A3();    // $A200
    sub_96E5();    // $A203
    draw_fmt_mode1(0xBD3D);    // $A209
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $A219
    if ((local11 != 1)) goto L_A253;    // $A21E
    sub_96E5();    // $A221
    draw_fmt_mode1(0xBD5D);    // $A227
    if (!(read_button_p0_cc69())) goto L_A203;    // $A22E
L_A231:
    if (*(byte*)(fp - 5)) goto L_A24B;    // $A234
    sub_83C3(mem_7D36, -5);    // $A23C
L_A24B:
    sub_83D1(mem_782A, mem_7D36, 5);    // $A247
    mem_7860 = 0;    // $A24C
    return 255;    // $A252
L_A253:
    local10 = sub_E1E2((local11 - 1));    // $A25A
    if (!(sub_B7FD(local10, 0))) goto L_A203;    // $A261
    *(byte*)(fp - 5) = 1;    // $A265
    goto L_A231;    // $A268
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A26B
// (body @ $A270)

word sub_A26B(void) {
    sub_96E5();    // $A270
    draw_fmt_mode1_c69d(0xBD64, draw_entity_name(mem_7D38, 0));    // $A27F
    sfx_cancel();    // $A283
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A295
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A2A9
    read_button_p0(0xBD74);    // $A2B0
    draw_fmt(0xBD83, (is_list_head(mem_7D38) ? 0xBD8A : 0xBD92));    // $A2CB
    read_button_p0(0xBD9A);    // $A2D2
    local11 = menu_grid_select(0xBDA6, 2, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 2, 2, 0);    // $A2EC
    sub_97A3();    // $A2ED
    return local11;    // $A2F1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A2F2
// (body @ $A2F7)

word sub_A2F2(void) {
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A306
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A31A
    read_button_p0(0xBDA7);    // $A321
    local11 = menu_grid_select(0xBDDB, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 1, 3, 0);    // $A33B
    if ((mem_7D30 == 2)) {    // $A341
    if ((local11 == 1)) {    // $A347
    sub_F412(2, 224, 0xA24E, 2, 21, (sub_E1C6(mem_782A) + 201));    // $A35F
    play_music_track(19);    // $A365
    set_sound_param_wrap(0);    // $A36A
    wait_n_frames(180);    // $A371
    do {    // $A375
        if (!(audio_is_playing_wrap())) break;    // $A378
    } while (!(read_button(0)));    // $A380
L_A383:
    play_record_theme(mem_782F);    // $A386
    }
    }
L_A38F:
    set_sound_param_wrap(1);    // $A38B
    return local11;    // $A390
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A391
// (body @ $A396)

word sub_A391(void) {
    *(byte*)(fp - 3) = mem_7862;    // $A399
    if ((mem_7D30 != 5)) {    // $A3A1
    play_music_track(18);    // $A3A6
    }
L_A3AF:
    set_sound_param_wrap(1);    // $A3AB
    sub_F412(2, 224, 0xB9BA, &local10, (fp - 5));    // $A3BE
    sub_F412(2, 224, 0xBA3C, 8);    // $A3CA
    sub_96E5();    // $A3CE
    draw_fmt(0xBDDC, draw_entity_name(*(word*)(mem_7D36), 0));    // $A3DF
    if (is_list_head(mem_7D38)) goto L_A403;    // $A3EA
L_A403:
    draw_fmt(0xBDE9, draw_entity_name(*(word*)(sub_D8A3(mem_7D38)), 0));    // $A3FF
    draw_fmt(0xBDF8, draw_entity_name(mem_7D38, 0));    // $A40F
    if (scan_records_for_flag()) {    // $A416
    sub_A118();    // $A419
    wait_blink(1);    // $A41D
    play_music_track(*(byte*)(fp - 3));    // $A425
    set_sound_param_wrap(1);    // $A42A
    sub_97A3();    // $A42E
    return 1;    // $A432
    }
L_A433:
    wait_blink(2);    // $A434
    do {    // $A438
    } while (read_button(0));    // $A43D
    sub_F412(2, 224, 0xABFD);    // $A447
    mem_7860 = mem_7D34;    // $A44E
    draw_selection_cursors();    // $A451
    sub_A118();    // $A454
    if ((mem_7D30 != 6)) goto L_A4C1;    // $A45C
    sub_F412(2, 224, 0xB9BA, &local10, (fp - 5));    // $A46E
    sub_F412(2, 224, 0xAB6F, *(byte*)&local10, *(byte*)(fp - 5), 4);    // $A482
    set_cursor_in_window(3, 0);    // $A488
    draw_fmt_mode1(0xBE17);    // $A48F
    set_cursor_in_window(2, 2);    // $A495
    draw_fmt_mode1(0xBE1C);    // $A49C
    wait_button_release_then_press();    // $A4A0
    if (mem_7D32) goto L_A4AD;    // $A4A6
    phi_val_a4c4 = 1;    // $A4AA
    goto L_A4C4;    // $A4AA
L_A4AD:
    local11 = 2;    // $A4AE
    if (mem_7D4E) {    // $A4B2
    sub_83C3(mem_782A, -3);    // $A4BA
    goto L_A4C5;    // $A4BE
L_A4C1:
    phi_val_a4c4 = sub_A2F2();    // $A4C1
L_A4C4:
    local11 = phi_val_a4c4;    // $A4C4
    }
L_A4C5:
    guarded_call_c958();    // $A4C5
    mem_7860 = 0;    // $A4C9
    if ((mem_7D30 != 5)) {    // $A4D1
    play_music_track(*(byte*)(fp - 3));    // $A4D8
    }
L_A4E1:
    set_sound_param_wrap(1);    // $A4DD
    sub_97A3();    // $A4E1
    return local11;    // $A4E5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A4E6
// (body @ $A4EB)

word sub_A4E6(void) {
    sub_F412(2, 224, 0xBA3C, 9);    // $A4F3
    sub_96E5();    // $A4F7
    draw_fmt(0xBE23, draw_entity_name(*(word*)(mem_7D4C), 0));    // $A508
    if (is_list_head(mem_7D38)) goto L_A526;    // $A513
L_A526:
    draw_fmt(0xBE30, draw_entity_name(mem_782C, 0));    // $A522
    draw_fmt(0xBE3F, draw_entity_name(mem_7D38, 0));    // $A532
    if (scan_records_for_flag()) {    // $A539
    sub_A118();    // $A53C
    wait_blink(1);    // $A540
    sub_97A3();    // $A544
    return 1;    // $A548
    }
L_A549:
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A558
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A56C
    read_button_p0(0xBE66);    // $A573
    set_cursor_in_window(0, 1);    // $A579
    read_button_p0(0xBE6B);    // $A580
    set_cursor_in_window(1, 5);    // $A586
    if (prompt_confirm()) goto L_A59B;    // $A58D
    mem_7D31 = 0;    // $A591
    sub_97A3();    // $A594
    return 255;    // $A59A
L_A59B:
    sub_97A3();    // $A59B
    sub_A118();    // $A59E
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A5B0
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A5C4
    read_button_p0(0xBE72);    // $A5CB
    local11 = menu_grid_select(0xBEA8, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 2), 0, 2, 3, 0);    // $A5E5
    sub_97A3();    // $A5E6
    return local11;    // $A5EA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A5EB
// (body @ $A5F0)

word sub_A5EB(void) {
    sub_F412(2, 224, 0xBA3C, 10);    // $A5F8
    sub_96E5();    // $A5FC
    draw_fmt(0xBEAA, draw_entity_name(*(word*)(mem_7D4C), 0));    // $A60D
    if (is_list_head(mem_7D38)) goto L_A62B;    // $A618
L_A62B:
    draw_fmt(0xBEC3, draw_entity_name(mem_782C, 0));    // $A627
    draw_fmt(0xBED2, draw_entity_name(mem_7D38, 0), mem_7D44, mem_7D46);    // $A63D
    if (scan_records_for_flag()) {    // $A644
    wait_blink(1);    // $A648
    sub_97A3();    // $A64C
    return 1;    // $A650
    }
L_A651:
    sub_F412(2, 224, 0xB9BA, (fp - 3), &local10);    // $A660
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 3), *(byte*)&local10, 4);    // $A674
    read_button_p0(0xBEF6);    // $A67B
    local11 = menu_grid_select(0xBF2A, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 1, 3, 0);    // $A695
    sub_97A3();    // $A696
    return local11;    // $A69A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A69B
// (body @ $A6A0)

word sub_A69B(word arg1, word arg2) {
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - mem_7D6E);    // $A6AB
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) - mem_7D70);    // $A6B7
    // ext_op ext_op_F4EF
    // ext_op ext_op_F2C1
    // ext_op ext_op_F569
    // TODO: trigger_syscall_EB_FE
    // TODO: op_FF
    if (!(mem_7D50)) goto L_A729;    // $A6CC
    *(word*)((((mem_7D51 * 12) + (*(byte*)&arg1 << 1)) + 0x7C2D)) = mem_782F;    // $A6E3
    sub_D7F8(((mem_7D51 << 1) + 0x7C19), mem_7D6E, 0x7530);    // $A6F3
    local11 = (((mem_7D51 << 1) << 1) + 0x7C1D);    // $A700
    // ext_op ext_op_F577
    // TODO: trigger_syscall_EB_FE
    // TODO: op_FF
    // ext_op ext_op_F5AC
    // ext_op ext_op_F5C2
    // ext_op ext_op_F37F
    // ext_op ext_op_F531
    // ext_op ext_op_F5C2
    // ext_op ext_op_F47E
    phi_ret_a77e = local11;    // $A71A
    if (phi_ret_a77e) {    // $A71A
    // ext_op ext_op_F531
    phi_ret_a77e = 0x002DC6C0;    // $A726
    goto L_A77E;    // $A726
L_A729:
    mem_7C07 = mem_782A;    // $A72C
    mem_7C09 = mem_782F;    // $A732
    mem_7C1B = mem_7D6E;    // $A738
    // ext_op ext_op_F54D
    // TODO: trigger_syscall_EB_FE
    // TODO: op_FF
    // ext_op ext_op_F586
    local1 = mem_7D6E;    // $A741
    mem_7BF5 = sub_D8BA(mem_7BF2);    // $A74A
    mem_7BF7 = mem_7BF2;    // $A750
    mem_7C19 = *(word*)((mem_7BF2 + 8));    // $A758
    // ext_op ext_op_F4EF
    // ext_op ext_op_F2C1
    // ext_op ext_op_F586
    mem_7C25 = wait_for_button_x6_d183(4);    // $A773
    mem_7C26 = wait_for_button_x6_d183(7);    // $A77B
    phi_ret_a77e = wait_for_button_x6_d183(7);    // $A77B
    }
L_A77E:
    return phi_ret_a77e;    // $A77E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A77F
// (body @ $A784)

word sub_A77F(word arg1) {
    local11 = *(word*)(((mem_7D68 << 1) + 0x7D52));    // $A78D
    sub_F412(2, 224, 0xAAC1, mem_782F, local11);    // $A799
    if (!(mem_7D50)) goto L_A7E6;    // $A7A0
    local10 = (((mem_7D51 * 12) + (*(byte*)&arg1 << 1)) + 0x7C45);    // $A7B3
    if (*(word*)(local10)) goto L_A7BF;    // $A7B6
L_A7BA:
    *(word*)(local10) = local11;    // $A7BB
    goto L_A7EA;    // $A7BC
L_A7BF:
    local9 = sub_F412(2, 224, 0xBA89, *(word*)(local10));    // $A7CD
    if (is_list_head(local11)) {    // $A7D3
    *(word*)(local11) = *(word*)(local10);    // $A7D9
    *(word*)(local10) = local11;    // $A7DC
    local11 = local9;    // $A7DE
    } else {
    goto L_A7BA;    // $A7E3
L_A7E6:
    mem_7C0B = local11;    // $A7E7
    }
L_A7EA:
    local10 = 0x7D52;    // $A7ED
    *(byte*)(fp - 7) = 0;    // $A7EF
    while (*(word*)(local10)) {    // $A830
        *(word*)((local9 + 12)) = (*(word*)((local9 + 12)) * 100);    // $A7FD
        sub_8CE8(local9);    // $A7FF
        if ((*(byte*)(fp - 7) != mem_7D68)) {    // $A80C
        sub_F412(2, 224, 0xAAC1, mem_782F, local9);    // $A81A
        *(word*)(local11) = local9;    // $A820
        local11 = local9;    // $A822
        }
L_A823:
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $A827
        local10 = (local10 + 2);    // $A82D
        local9 = *(word*)(local10);    // $A832
    }
    *(word*)(local11) = 0;    // $A838
    return 0;    // $A839
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A83A
// (body @ $A83F)

word sub_A83A(void) {
    *(byte*)(fp - 3) = sub_E1D4(mem_782F);    // $A846
    local11 = 0;    // $A84A
    do {    // $A84B
        if ((!((sub_F412(2, 224, 0xA8CD, mem_7BF2, local11) != *(byte*)(fp - 3))))) return local11;    // $A861
        local11 = (local11 + 1);    // $A868
    } while (((unsigned)local11 < (unsigned)6));    // $A86C
    return ((unsigned)local11 < (unsigned)6);    // $A86F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A870
// (body @ $A875)

word sub_A870(word arg1) {
    *(byte*)(fp - 1) = sub_8E2A(arg1, mem_782A);    // $A87D
    *(word*)(fp - 3) = (*(byte*)(fp - 1) ? 15 : 5);    // $A88B
    *(word*)(fp - 5) = (*(byte*)(fp - 1) ? -10 : 0);    // $A899
    if (*(byte*)(fp - 1)) {    // $A89E
    if ((*(byte*)((arg1 + 33)) == sub_E1C6(mem_782A))) {    // $A8AF
    *(byte*)((arg1 + 33)) = 255;    // $A8B9
    *(byte*)((arg1 + 7)) = (*(byte*)((arg1 + 7)) | 2);    // $A8C1
    }
L_A8C2:
    if ((*(byte*)((mem_782A + 33)) == sub_E1C6(arg1))) {    // $A8D0
    *(byte*)((mem_782A + 33)) = 255;    // $A8DC
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) | 2);    // $A8E6
    }
    }
L_A8E7:
    if (is_province_bit_set(arg1, mem_782A)) {    // $A8EF
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 5);    // $A8F7
    *(word*)(fp - 5) = (*(word*)(fp - 5) - 5);    // $A8FE
    }
L_A909:
    sub_90D3(arg1, mem_782A, 0);    // $A905
    sub_83C3(mem_782A, *(word*)(fp - 5));    // $A90E
    return sub_83D1(arg1, mem_782A, *(word*)(fp - 3));    // $A91C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A91D
// (body @ $A922)

word sub_A91D(word arg1) {
    return (!(is_province_flag_set(sub_D8BA(arg1))) || is_field16_bit2(arg1));    // $A93C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A93D
// (body @ $A942)

word sub_A93D(void) {
    *(byte*)(fp - 5) = ((*(word*)((mem_782F + 2)) == mem_7D52) ? 1 : 0);    // $A953
    *(byte*)&local10 = sub_A91D(mem_782F);    // $A95D
    *(byte*)(fp - 1) = sub_A83A();    // $A963
    sub_A77F(*(byte*)(fp - 1));    // $A96A
    if (((mem_7C81 & 15) == 1)) {    // $A975
    reset_turn_counters();    // $A978
    }
L_A97E:
    sub_9779();    // $A97B
    mem_7BEF = 48;    // $A980
    mem_7BF1 = 0;    // $A984
    wait_blink(1);    // $A988
    sub_97A3();    // $A98C
    sub_9C8B(mem_782F, mem_7BF2);    // $A995
    if ((mem_7D69 == mem_7D6A)) {    // $A9A2
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) | 16);    // $A9AF
    sub_F412(2, 224, 0xA99D, mem_782F);    // $A9BA
    }
L_A9CC:
    sub_F412(2, 224, 0xA42C, mem_782F);    // $A9C8
    if (*(byte*)(fp - 5)) {    // $A9CF
    if (((unsigned)sub_D92F(*(word*)((mem_782F + 2))) > (unsigned)1)) {    // $A9DE
    }
L_A9EF:
    sub_F412(2, 224, 0xB758, mem_782F);    // $A9EB
    sub_8DE3(mem_782F);    // $A9F2
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) | 16);    // $AA00
    }
L_AA01:
    sub_A69B(*(byte*)(fp - 1));    // $AA05
    *(word*)(fp - 3) = sub_D8BA(mem_7BF2);    // $AA10
    if (mem_7D50) {    // $AA15
    if (*(byte*)&local10) goto L_AA2B;    // $AA1B
    *(byte*)((((mem_7D51 << 1) * 9) + 0x7BFD)) = 0;    // $AA2A
L_AA2B:
    sub_F412(2, 240, 0xAE78, 1);    // $AA33
    } else {
    sub_A870(*(word*)(fp - 3));    // $AA3C
    mem_7C0F = *(byte*)&local10;    // $AA43
    *(byte*)((mem_7BF2 + 15)) = sub_E1C6(mem_782A);    // $AA52
    *(word*)(fp - 7) = mem_782F;    // $AA56
    mem_782F = mem_7BF2;    // $AA5B
    sub_8DF4(4);    // $AA5F
    mem_782F = *(word*)(fp - 7);    // $AA65
    mem_7BFD = sub_A91D(mem_7BF2);    // $AA6F
    }
L_AA72:
    sub_97A3();    // $AA72
    return 0;    // $AA76
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AA77
// (body @ $AA7C)

word sub_AA77(void) {
    local11 = 0;    // $AA7D
    local10 = 0;    // $AA7F
L_AA80:
    if (*(word*)((((mem_7D51 * 12) + (local10 << 1)) + 0x7C2D))) {    // $AA8F
    local9 = *(word*)((((mem_7D51 * 12) + (local10 << 1)) + 0x7C45));    // $AAA1
    goto L_AAAC;    // $AAA2
L_AAA5:
    local9 = *(word*)(local9);    // $AAA7
    local11 = (local11 + 1);    // $AAAA
L_AAAC:
    if (local9) goto L_AAA5;    // $AAAD
    }
L_AAB0:
    local10 = (local10 + 1);    // $AAB2
    if (((unsigned)local10 < (unsigned)6)) goto L_AA80;    // $AAB6
    return local11;    // $AABA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AABB
// (body @ $AAC0)

word sub_AABB(void) {
    mem_7D50 = 1;    // $AAC1
    sub_F412(2, 240, 0xAE78, 0);    // $AACC
    if (same_d8ba(mem_7BF2, mem_782F)) {    // $AADA
    mem_7D51 = 0;    // $AADE
    local10 = 0x7BF5;    // $AAE4
    } else {
    local10 = 0x7C07;    // $AAEC
    }
L_AAEE:
    *(byte*)&local11 = 5;    // $AAEE
    *(byte*)(fp - 1) = sub_D92F(*(word*)((local10 + 4)));    // $AAF9
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + sub_AA77());    // $AB04
    if ((!(((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)))) return 0;    // $AB10
    return sub_F34C(5, (*(byte*)&local11 - *(byte*)(fp - 1)));    // $AB24
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AB25
// (body @ $AB2A)

word sub_AB25(word arg1) {
    local11 = sub_D8BA(mem_7BF2);    // $AB31
    *(byte*)(fp - 3) = sub_8E2A(arg1, local11);    // $AB38
    *(word*)(fp - 5) = (*(byte*)(fp - 3) ? 15 : 5);    // $AB46
    *(word*)(fp - 7) = (*(byte*)(fp - 3) ? -10 : 0);    // $AB54
    if (*(byte*)(fp - 3)) {    // $AB59
    if ((*(byte*)((arg1 + 33)) == sub_E1C6(local11))) {    // $AB68
    *(byte*)((arg1 + 33)) = 255;    // $AB72
    *(byte*)((arg1 + 7)) = (*(byte*)((arg1 + 7)) | 2);    // $AB7A
    }
L_AB7B:
    if ((*(byte*)((local11 + 33)) == sub_E1C6(arg1))) {    // $AB87
    *(byte*)((local11 + 33)) = 255;    // $AB91
    *(byte*)((local11 + 7)) = (*(byte*)((local11 + 7)) | 2);    // $AB99
    }
    }
L_AB9A:
    if (is_province_bit_set(arg1, local11)) {    // $ABA0
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 5);    // $ABA8
    *(word*)(fp - 7) = (*(word*)(fp - 7) - 5);    // $ABAF
    }
L_ABB8:
    sub_90D3(arg1, local11, 0);    // $ABB4
    sub_83C3(arg1, *(word*)(fp - 7));    // $ABBB
    return sub_83D1(local11, arg1, *(word*)(fp - 5));    // $ABC7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $ABC8
// (body @ $ABCD)

word sub_ABC8(word arg1, word arg2) {
    local9 = sub_F34C(0x01F4, sub_F34C(((unsigned)sub_D8F0(arg1) >> 1), mem_7D6C));    // $ABE4
    sub_F412(2, 224, 0xAECC);    // $ABEC
    *(byte*)(fp - 1) = sub_F412(2, 224, 0xBB75, arg1, 9);    // $ABFD
    *(byte*)&local11 = 0;    // $AC01
    local10 = 0;    // $AC05
    phi_val_ac45 = 0;    // $AC07
    goto L_AC45;    // $AC07
L_AC0A:
    local7 = *(word*)(((local8 << 1) + 0x7A0F));    // $AC11
    if (((unsigned)*(word*)((*(word*)(((local8 << 1) + 0x7A0F)) + 12)) < (unsigned)30)) goto L_AC43;    // $AC17
    if (is_field3_lonib_zero(local7)) {    // $AC1F
    *(byte*)((local8 + 0x7926)) = 1;    // $AC29
    sub_8CE8(local7);    // $AC2B
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $AC33
    local10 = (local10 + *(word*)((local7 + 12)));    // $AC3C
    }
L_AC3D:
    if (((unsigned)local10 > (unsigned)local9)) goto L_AC5C;    // $AC40
L_AC43:
    phi_val_ac45 = (local8 + 1);    // $AC44
L_AC45:
    local8 = phi_val_ac45;    // $AC45
    if (!(((unsigned)local8 < (unsigned)*(byte*)(fp - 1)))) goto L_AC5C;    // $AC4D
    if (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)&arg2)) goto L_AC0A;    // $AC59
L_AC5C:
    if (((unsigned)*(byte*)&local11 > (unsigned)0)) {    // $AC61
    mem_7D76 = local10;    // $AC65
    }
L_AC68:
    return *(byte*)&local11;    // $AC6B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AC6C
// (body @ $AC71)

word sub_AC6C(void) {
    phi_val_acd1 = 0x7BE1;    // $AC74
    while (*(word*)(local10)) {    // $ACD1
        *(byte*)(fp - 5) = sub_ABC8(local11, 4);    // $AC7D
        if (sub_ABC8(local11, 4)) {    // $AC80
        if (is_province_flag_set(mem_782A)) goto L_ACBF;    // $AC8A
        if (is_province_flag_set(mem_7D36)) goto L_ACBF;    // $AC94
        sub_96E5();    // $AC97
        draw_fmt_mode1_c69d(0xBF2C, draw_entity_name(*(word*)(mem_7D36), 0));    // $ACA8
L_ACBF:
        draw_fmt_mode1_c69d(0xBF39, draw_entity_name(mem_782C, 0), mem_7D76);    // $ACBB
        mem_7D76 = 0;    // $ACC0
        sub_B70A(local11, 0, *(byte*)(fp - 5));    // $ACC9
        return 1;    // $ACCE
        }
L_ACCF:
        phi_val_acd1 = (local10 + 2);    // $ACD0
        local10 = phi_val_acd1;    // $ACD1
        local11 = *(word*)(local10);    // $ACD4
    }
    sub_83C3(mem_7D36, -5);    // $ACDD
    sub_83D1(mem_782A, mem_7D36, 5);    // $ACE8
    return 0;    // $ACED
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $ACEE
// (body @ $ACF3)

word sub_ACEE(word arg1) {
    if (!(roll_percent((((unsigned)get_entity_namefield_byte(*(word*)(arg1), 1) >> 1) + 50)))) return 0;    // $AD04
    phi_val_ad69 = 0x7BE1;    // $AD0C
    while (*(word*)(local10)) {    // $AD69
        *(byte*)(fp - 5) = sub_ABC8(local11, 5);    // $AD15
        if (sub_ABC8(local11, 5)) {    // $AD18
        if (is_province_flag_set(mem_782A)) goto L_AD56;    // $AD22
        if (is_province_flag_set(arg1)) goto L_AD56;    // $AD2A
        sub_96E5();    // $AD2D
        draw_fmt_mode1(draw_entity_name(*(word*)(arg1), 0));    // $AD39
L_AD56:
        draw_fmt_mode1_c69d(0xBF4A, draw_entity_name(mem_782C, 0), (sub_E1D4(mem_7BF2) + 1));    // $AD52
        sub_B70A(local11, 1, *(byte*)(fp - 5));    // $AD5C
        sub_AB25(arg1);    // $AD61
        return 1;    // $AD66
        }
L_AD67:
        phi_val_ad69 = (local10 + 2);    // $AD68
        local10 = phi_val_ad69;    // $AD69
        local11 = *(word*)(local10);    // $AD6C
    }
    return 0;    // $AD71
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AD72
// (body @ $AD77)

word sub_AD72(word arg1) {
    local10 = 0x73F4;    // $AD7A
    local11 = 0;    // $AD7C
    while (((unsigned)local11 < (unsigned)41)) {    // $ADB4
        if ((sub_D8BA(local10) == arg1)) {    // $AD87
        if (!(sub_963F(local10, 0))) goto L_AD9F;    // $AD90
        } else {
        }
L_ADA9:
        *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) & 191);    // $ADA9
        local11 = (local11 + 1);    // $ADAC
        local10 = (local10 + 25);    // $ADB1
    }
    return ((unsigned)local11 < (unsigned)41);    // $ADBB
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $ADBC
// (body @ $ADC1)

word sub_ADBC(word arg1) {
    mem_7860 = arg1->debt;    // $ADC4
    sub_AD72(arg1);    // $ADC8
    sub_96E5();    // $ADCC
    draw_fmt_mode1(0xBF6F);    // $ADD2
    do {    // $ADD6
        local11 = sub_F412(2, 224, 0xB8A5, 1);    // $ADE2
        if ((local11 == 1)) {    // $ADE7
        mem_7860 = 0;    // $ADEB
        return 0;    // $ADEF
        }
L_ADF0:
        local10 = sub_E1E2((local11 - 1));    // $ADF7
    } while (!(sub_B7FD(local10, 1)));    // $ADFE
    sub_AB25(arg1);    // $AE02
    mem_7860 = 0;    // $AE07
    return 1;    // $AE0B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AE0C
// (body @ $AE11)

word sub_AE0C(word arg1) {
L_AE14:
    reset_turn_counters();    // $AE11
    local11 = sub_B35C(6, 1, 0);    // $AE1B
    if (local11) goto L_AE32;    // $AE1D
    sub_96E5();    // $AE20
    draw_fmt_mode1(0xBF8F);    // $AE26
    if (!(read_button_p0_cc69())) goto L_AE14;    // $AE2D
    return 0;    // $AE31
L_AE32:
    if ((local11 == arg1)) goto L_AE14;    // $AE35
    if (sub_96A1(local11, 0)) goto L_AE49;    // $AE3E
    sub_899F(6);    // $AE42
    goto L_AE14;    // $AE46
L_AE49:
    mem_7916 = -128;    // $AE4B
    mem_7D38 = sub_F412(2, 224, 0xB356, 3, sub_F412(2, 224, 0xBB75, mem_7BF2, 9), 2, 0, 27);    // $AE6E
    if (!(mem_7D38)) goto L_AE14;    // $AE74
    mem_7D30 = 5;    // $AE78
    mem_7D34 = *(word*)((local11 + 2));    // $AE7E
    mem_7D32 = (roll_percent(sub_8671(local11, mem_7D38)) ? 0 : 1);    // $AE96
    sub_F412(2, 224, 0xAAC1, mem_782F, mem_7D38);    // $AEA6
    *(word*)((mem_7D38 + 12)) = (*(word*)((mem_7D38 + 12)) * 100);    // $AEB4
    *(word*)(mem_7D38) = 0;    // $AEB9
    mem_7C5D = mem_7D38;    // $AEBD
    mem_7C2B = 2;    // $AEC1
    return 1;    // $AEC5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AEC6
// (body @ $AECB)

word sub_AEC6(word arg1, word arg2) {
    local10 = arg2->loyalty;    // $AECE
    arg2->loyalty = 0;    // $AED3
    *(byte*)((arg2 + 16)) = 100;    // $AEDA
    phi_val_af03 = (arg1 + 2);    // $AEDD
    goto L_AF03;    // $AEDD
L_AEE0:
    if ((arg2 != local11)) {    // $AEE3
    local9 = sub_F34C((100 - arg2->loyalty), local10);    // $AEF4
    arg2->loyalty = (arg2->loyalty + local9);    // $AEFC
    local10 = (local10 - local9);    // $AF01
    }
L_AF02:
    phi_val_af03 = local11;    // $AF02
L_AF03:
    local11 = *(word*)(phi_val_af03);    // $AF04
    if (!(local11)) goto L_AF0D;    // $AF06
    if (local10) goto L_AEE0;    // $AF0A
L_AF0D:
    return local10;    // $AF0D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AF0E
// (body @ $AF13)

word sub_AF0E(void) {
    if ((!(((unsigned)sub_D92F(*(word*)((mem_782F + 2))) >= (unsigned)6)))) return ((unsigned)sub_D92F(*(word*)((mem_782F + 2))) < (unsigned)6);    // $AF1F
    phi_val_af63 = *(word*)((mem_782F + 2));    // $AF28
    while (local10) {    // $AF63
        if ((*(byte*)((local10 + 8)) == 100)) {    // $AF31
        if (((unsigned)sub_F412(2, 224, 0xB67B, local10) < (unsigned)80)) {    // $AF43
        if (pred_active_undammed(local10)) {    // $AF4B
        if (!((get_entity_namefield_word(local10, 0) & get_entity_namefield_word(mem_782C, 0)))) break;    // $AF5F
        }
        }
        }
L_AF62:
        phi_val_af63 = local10;    // $AF62
        local10 = *(word*)(phi_val_af63);    // $AF64
    }
L_AF69:
    if (!(local10)) return local10;    // $AF6A
    *(byte*)&local11 = sub_E1C6(mem_782A);    // $AF75
    *(byte*)(fp - 1) = 0;    // $AF79
    phi_val_af9f = (mem_7D34 + 2);    // $AF80
    while (local9) {    // $AF9F
        if ((*(byte*)((local9 + 2)) & 2)) {    // $AF88
        if ((*(byte*)((local9 + 10)) == *(byte*)&local11)) {    // $AF94
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AF9B
        }
        }
L_AF9E:
        phi_val_af9f = local9;    // $AF9E
        local9 = *(word*)(phi_val_af9f);    // $AFA0
    }
    if ((!(((unsigned)*(byte*)(fp - 1) <= (unsigned)((unsigned)sub_D92F(*(word*)((mem_7D34 + 2))) >> 2))))) return ((unsigned)*(byte*)(fp - 1) > (unsigned)((unsigned)sub_D92F(*(word*)((mem_7D34 + 2))) >> 2));    // $AFB7
    sub_F412(2, 224, 0xAAC1, mem_782F, local10);    // $AFC6
    *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) & 247);    // $AFD3
    *(byte*)((local10 + 3)) = (*(byte*)((local10 + 3)) & 15);    // $AFDB
    if ((*(word*)((mem_782A + 4)) == local10)) {    // $AFE3
    *(word*)((mem_782A + 4)) = 0;    // $AFEC
    }
L_AFED:
    if ((*(byte*)((local10 + 2)) & 2)) {    // $AFF2
    phi_ret_b03b = sub_F412(2, 224, 0xA784, mem_7D34, local10);    // $B004
    } else {
    sub_AEC6(mem_782F, local10);    // $B00B
    *(byte*)((local10 + 10)) = *(byte*)((local10 + 7));    // $B015
    *(byte*)((local10 + 11)) = *(byte*)((local10 + 9));    // $B01C
    *(byte*)((local10 + 7)) = 255;    // $B023
    sub_F412(2, 224, 0xAA01, mem_7D34, local10);    // $B02F
    *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) | 2);    // $B03A
    phi_ret_b03b = *(byte*)((local10 + 2));    // $B03A
    }
L_B03B:
    return phi_ret_b03b;    // $B03B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B03C
// (body @ $B041)

word sub_B03C(void) {
    *(byte*)(fp - 5) = sub_8416(mem_782A);    // $B048
    *(byte*)(fp - 9) = 0;    // $B04C
    phi_val_b0bc = (mem_782A + 2);    // $B053
    goto L_B0BC;    // $B053
L_B056:
    if (is_field15_set(local8)) goto L_B0BB;    // $B05B
    phi_val_b0b6 = *(word*)(*(word*)((local8 + 2)));    // $B062
    goto L_B0B6;    // $B062
L_B065:
    local10 = *(word*)(local11);    // $B067
    if (!((*(byte*)((local11 + 2)) & 2))) goto L_B0FC;    // $B06D
    if (!((*(byte*)((local11 + 2)) & 32))) goto L_B0CC;    // $B076
L_B07B:
    *(byte*)&local9 = 100;    // $B07B
    if (roll_percent(*(byte*)&local9)) {    // $B086
    sub_AEC6(local8, local11);    // $B08B
    if ((*(byte*)((local11 + 2)) & 2)) {    // $B094
    sub_F412(2, 224, 0xAAC1, local8, local11);    // $B0A0
    sub_F412(2, 224, 0xA784, local8, local11);    // $B0AD
    *(byte*)(fp - 9) = 1;    // $B0B2
    }
    }
L_B0B5:
    phi_val_b0b6 = local10;    // $B0B5
L_B0B6:
    local11 = phi_val_b0b6;    // $B0B6
    if (local11) goto L_B065;    // $B0B8
L_B0BB:
    phi_val_b0bc = local8;    // $B0BB
L_B0BC:
    local8 = *(word*)(phi_val_b0bc);    // $B0BD
    if (local8) goto L_B056;    // $B0BF
    phi_ret_b0cb = *(byte*)(fp - 9);    // $B0C5
    if (phi_ret_b0cb) {    // $B0C5
    phi_ret_b0cb = sub_9E14();    // $B0C8
    }
L_B0CB:
    return phi_ret_b0cb;    // $B0CB
L_B0CC:
    *(byte*)&local9 = *(byte*)(fp - 5);    // $B0CF
    sub_D83B(&local9, ((unsigned)(sub_8416(sub_D8A3(local11)) + *(byte*)((local11 + 4))) >> 1));    // $B0E9
    goto L_B07B;    // $B0F9
L_B0FC:
    if (!((*(byte*)((local11 + 3)) & 240))) goto L_B0B5;    // $B103
    goto L_B07B;    // $B10B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B10E
// (body @ $B113)

word sub_B10E(void) {
    local10 = 0;    // $B114
    *(byte*)&local8 = 0;    // $B116
    phi_val_b155 = mem_782F;    // $B11C
    goto L_B155;    // $B11C
L_B11F:
    phi_val_b14d = (local9 + 2);    // $B121
    goto L_B14D;    // $B121
L_B124:
    if (is_list_head(local11)) goto L_B14C;    // $B129
    *(byte*)(fp - 7) = *(byte*)((local11 + 4));    // $B12F
    if (((unsigned)*(byte*)((local11 + 4)) >= (unsigned)80)) {    // $B135
    if (((unsigned)*(byte*)(fp - 7) > (unsigned)*(byte*)&local8)) {    // $B141
    *(byte*)&local8 = *(byte*)(fp - 7);    // $B147
    local10 = local11;    // $B14B
    }
    }
L_B14C:
    phi_val_b14d = local11;    // $B14C
L_B14D:
    local11 = *(word*)(phi_val_b14d);    // $B14E
    if (local11) goto L_B124;    // $B150
    phi_val_b155 = *(word*)(local9);    // $B154
L_B155:
    local9 = phi_val_b155;    // $B155
    if (local9) goto L_B11F;    // $B157
    phi_ret_b165 = local10;    // $B15B
    if (phi_ret_b165) {    // $B15B
    *(word*)((mem_782A + 4)) = local10;    // $B164
    phi_ret_b165 = local10;    // $B164
    }
L_B165:
    return phi_ret_b165;    // $B165
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B166
// (body @ $B16B)

word sub_B166(void) {
    sub_B10E();    // $B16B
    return sub_B03C();    // $B171
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B172
// (body @ $B177)

word sub_B172(void) {
    *(byte*)(fp - 7) = sub_E1C6(mem_782A);    // $B17E
    local10 = *(word*)((mem_7D40 + 2));    // $B186
    sub_F412(2, 224, 0xA9CE, mem_7D40, local10);    // $B192
    *(byte*)((local10 + 14)) = *(byte*)(fp - 7);    // $B19C
    *(byte*)((local10 + 18)) = 255;    // $B1A4
    *(byte*)((local10 + 19)) = 255;    // $B1AC
    *(byte*)((local10 + 16)) = (*(byte*)((local10 + 16)) & 251);    // $B1B7
    phi_val_b201 = (local10 + 2);    // $B1BA
    while (local11) {    // $B201
        sub_F412(2, 224, 0xA6E2, local11);    // $B1C5
        *(byte*)((local11 + 7)) = *(byte*)(fp - 7);    // $B1CF
        *(byte*)((local11 + 9)) = 1;    // $B1D4
        *(byte*)((local11 + 8)) = ((100 - ((unsigned)sub_D5D1((sub_F412(2, 224, 0xB998, local11, mem_782C) * 90)) >> 1)) - wait_for_button_x6_d183(20));    // $B1FF
        phi_val_b201 = local11;    // $B200
        local11 = *(word*)(phi_val_b201);    // $B202
    }
    sub_F412(2, 224, 0xA95B, mem_782A, local10);    // $B212
    sub_F412(2, 224, 0xA42C, local10);    // $B21E
    *(word*)(mem_7D40) = 0;    // $B226
    *(byte*)((sub_E1C6(mem_7D40) + 0x77F7)) = 0;    // $B234
    mem_6009 = (mem_6009 - 1);    // $B239
    return mem_6009;    // $B23C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B23D
// (body @ $B242)

word sub_B23D(word arg1, word arg2) {
    *(byte*)&local11 = sub_E1C6(mem_782A);    // $B249
    *(byte*)(fp - 1) = 0;    // $B24D
    local6 = 0x7BBF;    // $B253
    goto L_B344;    // $B254
L_B257:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg2)) goto L_B337;    // $B260
    local7 = *(word*)(local6);    // $B265
    *(byte*)&local10 = (*(byte*)((((unsigned)(local7 - 0x71D4) / (unsigned)34) + 0x600A)) & 15);    // $B275
    local9 = (((*(byte*)(fp - 1) & 1) * 14) + 2);    // $B280
    local8 = ((((unsigned)(*(byte*)(fp - 1) & 3) >> 1) << 1) + 23);    // $B28B
    sub_F412(2, 240, 0xB2FE, local9, local8, *(byte*)&local10);    // $B299
    if (pred_debt_self(local7)) goto L_B2A9;    // $B2A2
    goto L_B2CE;    // $B2A6
L_B2A9:
    if (!(*(byte*)&arg1)) goto L_B2BE;    // $B2AC
    if (!(sub_8E2A(mem_782A, local7))) goto L_B2CD;    // $B2B7
    goto L_B2CE;    // $B2BB
L_B2BE:
    if (is_province_bit_set(mem_782A, local7)) {    // $B2C6
    } else {
    }
L_B2CE:
    *(byte*)(fp - 3) = 0;    // $B2CE
    set_text_color_clamp3(*(byte*)(fp - 3));    // $B2D5
    set_cursor_clamped((local9 + 2), local8);    // $B2DD
    draw_fmt(0xBFAE, draw_entity_name(*(word*)(local7), 2));    // $B2ED
    set_cursor_clamped((local9 + 2), (local8 + 1));    // $B2F7
    draw_fmt(0xBFB3, draw_entity_name(*(word*)(local7), 3));    // $B307
    set_cursor_clamped((local9 + 10), local8);    // $B30F
    draw_fmt(0xBFB8, *(byte*)(((*(byte*)&local11 + local7) + 14)));    // $B31E
    set_cursor_clamped((local9 + 10), (local8 + 1));    // $B328
L_B337:
    draw_fmt(0xBFBC, *(byte*)((local7 + 6)));    // $B333
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B33B
    local6 = (local6 + 2);    // $B341
L_B344:
    if (!(*(word*)(local6))) goto L_B356;    // $B346
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)(*(byte*)&arg2 + 4))) goto L_B257;    // $B353
L_B356:
    return set_text_color_clamp3(0);    // $B35B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B35C
// (body @ $B361)

word sub_B35C(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = sub_B475(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, 1);    // $B372
    if (*(byte*)(fp - 1)) {    // $B378
    *(word*)(fp - 3) = 0;    // $B37C
    do {    // $B37E
        if (!(!(*(byte*)((*(word*)(fp - 3) + 0x7926))))) return *(word*)(((*(word*)(fp - 3) << 1) + 0x7BBF));    // $B385
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $B394
    } while (((unsigned)*(word*)(fp - 3) < (unsigned)16));    // $B39B
    }
L_B39E:
    return ((unsigned)*(word*)(fp - 3) < (unsigned)16);    // $B39E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B39F
// (body @ $B3A4)

word sub_B39F(word arg1, word arg2, word arg3) {
    vm_syscall(7, 2, 21, 28, 6, 0, 0);    // $B3AD
    set_cursor_clamped(2, 22);    // $B3B4
    sub_F412(2, 240, 0xB1E1, *(byte*)&arg2);    // $B3C3
    return sub_B23D(*(byte*)&arg1, *(byte*)&arg3);    // $B3D3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B3D4
// (body @ $B3D9)

word sub_B3D4(word arg1, word arg2, word arg3) {
    local10 = sub_E1C6(mem_782A);    // $B3E0
    local9 = 0x73F4;    // $B3E4
    local11 = 0;    // $B3E6
    while (((unsigned)local11 < (unsigned)41)) {    // $B46D
        if ((*(byte*)((local9 + 14)) == 255)) goto L_B3FC;    // $B3F1
        if ((*(byte*)((local9 + 14)) == local10)) {    // $B3F9
L_B3FC:
        } else {
        local8 = ((*(byte*)((local9 + 14)) * 34) + 0x71D4);    // $B413
        if (!(pred_debt_self(local8))) goto L_B3FC;    // $B419
        if (!((*(byte*)&arg1 == 1))) goto L_B446;    // $B421
        if (!(is_province_bit_set(mem_782A, local8))) goto L_B436;    // $B42C
        goto L_B43A;    // $B433
L_B436:
L_B43A:
        goto L_B456;    // $B443
L_B446:
        if ((arg3 == 1)) goto L_B459;    // $B44A
L_B456:
        dsel_b456 = (*(byte*)&arg2 & 2);    // $B456
        if ((dsel_b456 ? 0 : (*(word*)(((arg3 << 1) + 0x7BBF)) == local8))) goto L_B3FC;    // $B456
L_B459:
        }
L_B462:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $B462
        local11 = (local11 + 1);    // $B465
        local9 = (local9 + 25);    // $B46A
    }
    return ((unsigned)local11 < (unsigned)41);    // $B474
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B475
// (body @ $B47A)

word sub_B475(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = sub_F412(2, 224, 0xBAF6, 0);    // $B486
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg4)) {    // $B492
    sub_899F(((*(byte*)&arg4 == 1) ? 3 : 21));    // $B4A4
    return 0;    // $B4A9
    }
L_B4AA:
    sub_F412(2, 224, 0xAECC);    // $B4B1
    sub_B3D4(*(byte*)&arg4, *(byte*)&arg2, -1);    // $B4BF
    sub_9779();    // $B4C3
    *(word*)(fp - 9) = 0;    // $B4C7
    sub_B39F(*(byte*)&arg3, *(byte*)&arg1, 0);    // $B4D2
    *(word*)(fp - 7) = 0;    // $B4D7
L_B4D9:
    *(word*)(fp - 5) = sub_F412(2, 224, 0xB8A5, 1);    // $B4E5
    if (!((*(word*)(fp - 5) == 1))) goto L_B57A;    // $B4EC
L_B4EF:
    if (read_button(0)) goto L_B4EF;    // $B4F4
    *(byte*)&local6 = 1;    // $B4F8
L_B4FB:
    set_cursor_clamped(7, 21);    // $B4FE
L_B509:
    read_button_p0(0xBFC0);    // $B505
    *(word*)(fp - 3) = read_button(0);    // $B50E
    if (!(read_button(0))) goto L_B509;    // $B510
    switch (*(word*)(fp - 3)) {    // $B515
    case 1:
        *(byte*)&local6 = 0;    // $B52B
    default:
L_B53B:
        vm_syscall(7, 7, 21, 23, 1, 0, 0);    // $B537
        if (*(byte*)&local6) goto L_B4FB;    // $B53E
        goto L_B4D9;    // $B541
    case 2:
        return 0;    // $B545
    case 16:
        if (!(((unsigned)*(word*)(fp - 9) > (unsigned)3))) goto L_B53B;    // $B54A
L_B552:
        *(word*)(fp - 9) = (*(word*)(fp - 9) - 4);    // $B552
        sub_B39F(*(byte*)&arg3, *(byte*)&arg1, *(word*)(fp - 9));    // $B55F
        goto L_B53B;    // $B563
    case 32:
        if (!(((unsigned)(*(word*)(fp - 9) + 4) < (unsigned)*(byte*)(fp - 1)))) goto L_B53B;    // $B56F
        goto L_B552;    // $B577
    }
L_B57A:
    *(word*)(fp - 5) = (*(word*)(fp - 5) - 1);    // $B57D
    local5 = ((*(word*)(fp - 5) * 25) + 0x73F4);    // $B586
    local4 = ((*(byte*)((local5 + 14)) * 34) + 0x71D4);    // $B591
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 1);    // $B595
L_B598:
    *(word*)(fp - 3) = 0;    // $B598
    local3 = *(word*)(((0 << 1) + 0x7BBF));    // $B5A0
    if ((local3 != local4)) goto L_B5BB;    // $B5A4
    *(byte*)((*(word*)(fp - 3) + 0x7926)) = 1;    // $B5AF
    if (!((*(byte*)&arg4 == *(word*)(fp - 7)))) goto L_B5C1;    // $B5B6
    return 1;    // $B5BA
L_B5BB:
    goto L_B598;    // $B5BE
L_B5C1:
    sub_B3D4(*(byte*)&arg4, *(byte*)&arg2, *(word*)(fp - 3));    // $B5CB
    goto L_B4D9;    // $B5CF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B5D2
// (body @ $B5D7)

word sub_B5D2(word arg1, word arg2) {
    *(byte*)(fp - 3) = is_d8ba_zero(arg1);    // $B5DC
    phi_val_b617 = 0;    // $B5E0
    while (((unsigned)local11 < (unsigned)*(byte*)&arg2)) {    // $B617
        if (*(byte*)((local11 + 0x7926))) {    // $B5E9
        local9 = *(word*)(((local11 << 1) + 0x7A0F));    // $B5F3
        sub_F412(2, 224, 0xAAC1, mem_782F, local9);    // $B5FF
        sub_F412(2, 224, 0xAA33, arg1, local9);    // $B60C
        }
L_B615:
        sub_8CE8(local9);    // $B611
        phi_val_b617 = (local11 + 1);    // $B616
        local11 = phi_val_b617;    // $B617
    }
    sub_9605(mem_782F);    // $B625
    sub_961F(arg1);    // $B62A
    if (*(word*)((mem_782F + 2))) goto L_B652;    // $B633
    sub_F412(2, 224, 0xA99D, mem_782F);    // $B640
L_B652:
    sub_F412(2, 224, 0xA42C, mem_782F);    // $B64E
    *(byte*)&local10 = mem_7926;    // $B655
    local8 = mem_7A0F;    // $B65B
    if (*(byte*)(fp - 3)) {    // $B65F
    sub_8DE3(arg1);    // $B663
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) | 48);    // $B670
    sub_F412(2, 224, 0xA42C, arg1);    // $B679
    if (is_field16_bit2(mem_782F)) {    // $B684
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 4);    // $B68F
    }
L_B690:
    if ((mem_782E == 112)) {    // $B696
    mem_7C88 = 1;    // $B69A
    }
L_B69D:
    sub_F412(2, 224, 0xB758, arg1);    // $B6A5
    if ((mem_782E == 112)) {    // $B6AF
    mem_7C88 = 0;    // $B6B3
    }
    }
L_B6B6:
    phi_ret_b709 = *(byte*)&local10;    // $B6B9
    if (phi_ret_b709) {    // $B6B9
    if ((mem_782E == 112)) {    // $B6C2
    mem_7C88 = 1;    // $B6C6
    }
L_B6C9:
    sub_F412(2, 224, 0xB758, mem_782F);    // $B6D3
    if ((mem_782E == 112)) {    // $B6DD
    mem_7C88 = 0;    // $B6E1
    }
L_B6E4:
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) | 16);    // $B6EE
    if (list_position_status(local8)) goto L_B702;    // $B6F4
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $B701
L_B702:
    phi_ret_b709 = sub_8DE3(mem_782F);    // $B705
    }
L_B709:
    return phi_ret_b709;    // $B709
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B70A
// (body @ $B70F)

word sub_B70A(word arg1, word arg2, word arg3) {
    local8 = sub_D8BA(arg1);    // $B714
    local7 = (((*(byte*)&arg2 << 1) * 9) + 0x7BFE);    // $B71F
    *(word*)((local7 + 2)) = arg1;    // $B724
    *(word*)(local7) = local8;    // $B727
    sub_83C3(local8, *(byte*)&arg3);    // $B72D
    *(byte*)&local11 = 0;    // $B732
    while (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)&arg3)) {    // $B790
        if (*(byte*)((*(byte*)(fp - 1) + 0x7926))) {    // $B740
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F));    // $B74C
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $B751
        sub_8CE8(local10);    // $B755
        *(word*)((local10 + 12)) = (*(word*)((local10 + 12)) * 100);    // $B761
        sub_F412(2, 224, 0xAAC1, arg1, local10);    // $B76B
        if (*(word*)(((*(byte*)&arg2 << 1) + 0x7C27))) goto L_B787;    // $B778
        goto L_B788;    // $B784
L_B787:
L_B788:
        *(word*)(local9) = local10;    // $B789
        local9 = local10;    // $B78B
        }
L_B78C:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B790
    }
    *(word*)(local10) = 0;    // $B7A1
    if (*(byte*)&arg2) goto L_B7B8;    // $B7A5
    local10 = mem_7D38;    // $B7AB
    sub_83D1(mem_7C07, local8, 5);    // $B7B1
    goto L_B7BC;    // $B7B5
L_B7B8:
    local10 = mem_782C;    // $B7BB
L_B7BC:
    sub_83D1(*(word*)((local7 + -9)), local8, -10);    // $B7C4
    if (!(is_province_flag_set(local8))) goto L_B7DB;    // $B7D0
    if (is_field16_bit2(arg1)) {    // $B7D8
L_B7DB:
    } else {
    }
L_B7E0:
    *(byte*)((local7 + 8)) = 0;    // $B7E0
    *(byte*)((*(byte*)&arg2 + 0x7C2B)) = (6 - ((unsigned)(*(byte*)((local10 + 6)) + *(byte*)((mem_782A + 6))) / (unsigned)50));    // $B7FB
    return (6 - ((unsigned)(*(byte*)((local10 + 6)) + *(byte*)((mem_782A + 6))) / (unsigned)50));    // $B7FC
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B7FD
// (body @ $B802)

word sub_B7FD(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_F412(2, 224, 0xBB75, arg1, 9);    // $B80F
    mem_7916 = -128;    // $B814
    *(byte*)&local11 = sub_F412(2, 224, 0xB3B0, 0, *(byte*)(fp - 1), (*(byte*)&arg2 + 1), 4, 255, *(byte*)((*(byte*)&arg2 + 0xBFD2)), 255);    // $B83C
    if (((unsigned)*(byte*)&local11 > (unsigned)0)) {    // $B844
    sub_96E5();    // $B847
    set_cursor_clamped(8, 22);    // $B84D
    if (prompt_msg_confirm()) {    // $B854
    sub_B70A(arg1, *(byte*)&arg2, *(byte*)&local11);    // $B860
    return 1;    // $B865
    }
    }
L_B866:
    return 0;    // $B867
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B868
// (body @ $B86D)

word sub_B868(word arg1, word arg2, word arg3) {
    if (!((*(byte*)&arg3 == 1))) goto L_B8E8;    // $B872
    local10 = (arg1->loyalty + arg2);    // $B87A
    local11 = (((unsigned)local10 > (unsigned)100) ? 100 : local10);    // $B888
L_B889:
    if (!(((unsigned)local11 < (unsigned)arg1->loyalty))) goto L_B90D;    // $B890
    *(byte*)(fp - 5) = (arg1->loyalty - local11);    // $B898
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
    mem_7D04 = *(byte*)((arg1 + 16));    // $B8DA
    phi_val_b939 = (mem_7D02 + *(byte*)(fp - 5));    // $B8E5
    goto L_B939;    // $B8E5
L_B8E8:
    set_cursor_clamped(3, 25);    // $B8EB
    local11 = set_cursor_clamped_cbe0(0xBFD4, 0, sub_F34C(100, (arg1->loyalty + arg2)));    // $B904
    if ((local11 != 1)) goto L_B889;    // $B909
    return (local11 == 1);    // $B90C
L_B90D:
    *(byte*)(fp - 5) = (local11 - arg1->loyalty);    // $B914
    *(byte*)((arg1 + 16)) = sub_E20E(*(byte*)((arg1 + 16)), arg1->loyalty, mem_7D04, *(byte*)(fp - 5));    // $B930
    phi_val_b939 = (mem_7D02 - *(byte*)(fp - 5));    // $B938
L_B939:
    mem_7D02 = phi_val_b939;    // $B939
    if (local11) goto L_B947;    // $B93D
    *(byte*)((arg1 + 16)) = 100;    // $B946
L_B947:
    arg1->loyalty = local11;    // $B94B
    return local11;    // $B94C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B94D
// (body @ $B952)

word sub_B94D(word arg1, word arg2) {
    if (arg1) goto L_B95D;    // $B953
    if (!(arg2)) return 50;    // $B957
    return sub_F34C(sub_F36C(sub_D763(arg1, 100, (arg1 + arg2)), 1), 99);    // $B975
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B976
// (body @ $B97B)

word sub_B976(word arg1) {
    local11 = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $B984
    local9 = *(word*)((local11 + 4));    // $B988
    local10 = 0;    // $B98A
    while (local9) {    // $B9C0
        local10 = (local10 + ((unsigned)((((((unsigned)calc_loyalty_pct(local9) >> 2) + ((unsigned)*(byte*)((local9 + 16)) / (unsigned)3)) + ((unsigned)*(byte*)((local9 + 4)) >> 1)) + *(byte*)((local9 + 5))) * (((unsigned)*(word*)((local9 + 12)) / (unsigned)100) + 1)) / (unsigned)50));    // $B9BC
        local9 = *(word*)(local9);    // $B9BF
    }
    return local10;    // $B9C5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B9C6
// (body @ $B9CB)

word sub_B9C6(word arg1) {
    // ext_op ext_op_F569
    // TODO: UNK
    // TODO: op_FF
    while (arg1) {    // $B9EC
        // ext_op ext_op_F4EF
        // ext_op ext_op_F53F
        // ext_op ext_op_F54D
        // TODO: UNK
        // TODO: op_FF
        // ext_op ext_op_F37F
        // ext_op ext_op_F569
        // TODO: UNK
        // TODO: op_FF
        arg1 = *(word*)(arg1);    // $B9EB
    }
    // ext_op ext_op_F54D
    // TODO: UNK
    // TODO: op_FF
    return arg1;    // $B9F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B9F5
// (body @ $B9FA)

word sub_B9F5(word arg1) {
    // ext_op ext_op_F569
    // TODO: UNK
    // TODO: op_FF
    sub_B9C6(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)));    // $BA05
    // ext_op ext_op_F53F
    // ext_op ext_op_F54D
    // TODO: UNK
    // TODO: op_FF
    // ext_op ext_op_F37F
    // ext_op ext_op_F569
    // TODO: UNK
    // TODO: op_FF
    // ext_op ext_op_F54D
    // TODO: UNK
    // TODO: op_FF
    return sub_B9C6(*(word*)((((*(byte*)&arg1 + 1) * 9) + 0x7BF9)));    // $BA2D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA2E
// (body @ $BA33)

word sub_BA2E(word arg1) {
    return sub_B9C6(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)));    // $BA42
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA43
// (body @ $BA48)

word sub_BA43(word arg1) {
    // ext_op ext_op_F5A3
    sub_B9F5(*(byte*)&arg1);    // $BA4C
    // ext_op ext_op_F2F0
    // ext_op ext_op_F5AC
    // ext_op ext_op_F37F
    return sub_B9F5(*(byte*)&arg1);    // $BA66
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA67
// (body @ $BA6C)

word sub_BA67(word arg1, word arg2) {
    sub_D681(16, 4, 0xBFDD);    // $BA72
    vm_syscall(14);    // $BA77
    sub_9C70(1);    // $BA7C
    local11 = 0;    // $BA81
    do {    // $BA82
        local10 = ((local11 << 1) << 1);    // $BA85
        vm_syscall(9, 60, (arg1 + -4), (arg2 + -8), 0, (local10 + 132));    // $BA97
        vm_syscall(9, 61, (arg1 + 4), (arg2 + -8), 0, (local10 + 133));    // $BAAB
        vm_syscall(9, 62, (arg1 + -4), arg2, 0, (local10 + 134));    // $BABD
        vm_syscall(9, 63, (arg1 + 4), arg2, 0, (local10 + 135));    // $BACE
        play_sfx(6, 1);    // $BAD4
        wait_for_button_x6((mem_7846 << 1));    // $BADD
        local11 = (local11 + 1);    // $BAE3
    } while (((unsigned)local11 < (unsigned)3));    // $BAE7
    sub_D646(60, 4);    // $BAED
    sub_9C70(0);    // $BAF2
    sub_D681(16, 4, 0xBFE1);    // $BAFC
    return vm_syscall(14);    // $BB05
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BB06
// (body @ $BB0B)

word sub_BB06(word arg1) {
    local11 = 0x73F4;    // $BB0E
    local10 = 0;    // $BB10
    while (((unsigned)local10 < (unsigned)41)) {    // $BB4C
        if (is_d8ba_zero(local11)) goto L_BB37;    // $BB19
        if ((local11 == mem_782F)) goto L_BB37;    // $BB21
        if (!(same_d8ba(local11, mem_782F))) goto L_BB37;    // $BB2C
        if (is_field15_set(local11)) {    // $BB34
L_BB37:
L_BB41:
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $BB41
        local10 = (local10 + 1);    // $BB44
        local11 = (local11 + 25);    // $BB49
        return ((unsigned)local10 < (unsigned)41);    // $BB53
        }
L_BB54:
        if ((arg1 != 1)) goto L_BB6E;    // $BB57
        if (is_field16_bit2(local11)) goto L_BB6E;    // $BB5F
L_BB62:
        goto L_BB41;    // $BB6B
L_BB6E:
        if ((arg1 != 2)) goto L_BB37;    // $BB71
        if (!(is_field16_bit2(local11))) goto L_BB37;    // $BB79
        goto L_BB62;    // $BB7C
    }
}
