// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C003
// $C003 draw_prompt_and_wait_button
// (body @ $C008)

word draw_prompt_and_wait_button(void) {
    set_cursor_clamped(10, 10);    // $C00A
    read_button_p0(0xDDBE);    // $C011
    return wait_button_release_then_press();    // $C018
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C019
// $C019 get_entity_namefield_byte
// (body @ $C01E)

word get_entity_namefield_byte(word arg1, word arg2) {
    *(word*)(fp - 3) = arg1->field_19;    // $C022
    if ((*(word*)(fp - 3) == 1)) {    // $C029
    }
L_C02F:
    draw_prompt_and_wait_button();    // $C02C
    if ((*(word*)(fp - 3) == 2)) {    // $C034
    *(byte*)(fp - 1) = *(byte*)((arg2 + 0x601A));    // $C03D
    } else {
    }
L_C05B:
    read_banked_data(2, 249, (((*(word*)(fp - 3) * 9) + arg2) + 0xA844), (fp - 1), 1);    // $C057
    return *(byte*)(fp - 1);    // $C05E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C05F
// $C05F get_entity_namefield_word
// (body @ $C064)

word get_entity_namefield_word(word arg1, word arg2) {
    local10 = arg1->field_19;    // $C068
    if ((local10 == 1)) {    // $C06D
    }
L_C073:
    draw_prompt_and_wait_button();    // $C070
    switch (arg2) {    // $C074
    case 0:
        if ((local10 != 2)) goto L_C08E;    // $C085
        phi_val_c08b = mem_601E;    // $C088
L_C08B:
        local11 = phi_val_c08b;    // $C08B
    default:
L_C08C:
        return local11;    // $C08D
L_C08E:
L_C099:
        read_banked_data(2, 249, ((local10 * 9) + 0xA848), &local11, 2);    // $C09F
        goto L_C08C;    // $C0A3
    case 1:
        if ((local10 != 2)) goto L_C0B3;    // $C0AA
        phi_val_c08b = mem_6021;    // $C0B0
        goto L_C08B;    // $C0B0
L_C0B3:
        goto L_C099;    // $C0BE
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C0C1
// $C0C1 get_entity_namefield_b847
// (body @ $C0C6)

word get_entity_namefield_b847(word arg1, word arg2) {
    *(word*)(fp - 3) = arg1->field_19;    // $C0CA
    if ((*(word*)(fp - 3) == 1)) {    // $C0D1
    }
L_C0D7:
    draw_prompt_and_wait_button();    // $C0D4
    switch (arg2) {    // $C0D8
    case 0:
        if (!((*(word*)(fp - 3) == 2))) goto L_C0F7;    // $C0EA
L_C0F0:
        *(byte*)(fp - 1) = mem_601D;    // $C0F0
    default:
L_C0F3:
        return *(byte*)(fp - 1);    // $C0F6
L_C0F7:
L_C103:
        read_banked_data(2, 249, ((*(word*)(fp - 3) * 9) + 0xA847), (fp - 1), 1);    // $C109
        goto L_C0F3;    // $C10D
    case 1:
        if (!((*(word*)(fp - 3) == 2))) goto L_C11E;    // $C115
        goto L_C0F0;    // $C11B
L_C11E:
        goto L_C103;    // $C12A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C12D
// $C12D draw_entity_name
// (body @ $C132)

word draw_entity_name(word arg1, word arg2) {
    local11 = arg1->field_19;    // $C136
    if ((local11 == 1)) {    // $C13B
    }
L_C141:
    draw_prompt_and_wait_button();    // $C13E
    *(byte*)&local10 = ((local11 == 2) ? 0 : 1);    // $C14D
    *(byte*)(fp - 3) = vm_syscall(4, 2);    // $C156
    vm_syscall(3, 2, 250);    // $C15E
    switch (arg2) {    // $C163
    case 0:
        if (*(byte*)&local10) goto L_C185;    // $C175
        strcpy(0x7905, 0x6023);    // $C17E
        goto L_C196;    // $C182
L_C185:
L_C196:
        phi_c199_0 = 0xDDCA;    // $C196
L_C199:
        memcpy3(*(word*)((((local11 << 1) << 1) + 0xA004)), 0x7905, 8);    // $C192
        strcat(0x7905, phi_c199_0);    // $C19C
    default:
L_C1BC:
        strcat(0x7905, (*(byte*)&local10 ? *(word*)((((local11 << 1) << 1) + 0xA006)) : 0x602A));    // $C1B8
        vm_syscall(3, 2, *(byte*)(fp - 3));    // $C1C2
        return 0x7905;    // $C1C9
    case 1:
        if (*(byte*)&local10) goto L_C1DD;    // $C1CD
        strcpy(0x7905, 0x6023);    // $C1D6
        goto L_C1EE;    // $C1DA
L_C1DD:
L_C1EE:
        phi_c199_0 = 0xDDCC;    // $C1F1
        memcpy3(*(word*)((((local11 << 1) << 1) + 0xA004)), 0x7905, 8);    // $C1EA
        goto L_C199;    // $C1F1
    case 2:
        if (*(byte*)&local10) goto L_C207;    // $C1F7
        phi_c1fd_0 = 0x6023;    // $C1FA
L_C1FD:
        strcpy(0x7905, phi_c1fd_0);    // $C200
        goto L_C1BC;    // $C204
L_C207:
L_C211:
        memcpy3(*(word*)((((local11 << 1) << 1) + 0xA004)), 0x7905, 8);    // $C214
        goto L_C1BC;    // $C218
    case 3:
        if (*(byte*)&local10) goto L_C227;    // $C21E
        phi_c1fd_0 = 0x602A;    // $C224
        goto L_C1FD;    // $C224
L_C227:
        goto L_C211;    // $C231
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C234
// $C234 get_record_map_coord
// (body @ $C239)

word get_record_map_coord(word arg1, word arg2) {
    local10 = ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) << 3) + 0xB944);    // $C247
    switch (arg2) {    // $C249
    case 0:
        phi_push_c25d = (local10 + 1);    // $C25C
L_C25D:
    default:
        read_banked_data(2, 248, phi_push_c25d, &local11, 2);    // $C262
        return local11;    // $C267
    case 1:
        phi_push_c25d = (local10 + 3);    // $C26F
        goto L_C25D;    // $C26F
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C272
// $C272 get_record_field248
// (body @ $C277)

word get_record_field248(word arg1, word arg2) {
    *(word*)(fp - 3) = ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) << 3) + 0xB944);    // $C285
    switch (arg2) {    // $C288
    case 0:
        phi_c29e_0 = *(word*)(fp - 3);    // $C29C
        phi_c29e_1 = (fp - 1);    // $C29C
        phi_c29e_2 = 1;    // $C29C
L_C29E:
    default:
        read_banked_data(2, 248, phi_c29e_0, phi_c29e_1, phi_c29e_2);    // $C2A2
        return *(byte*)(fp - 1);    // $C2A9
    case 1:
        phi_push_c2b2 = (*(word*)(fp - 3) + 5);    // $C2B1
L_C2B2:
        phi_c29e_0 = phi_push_c2b2;    // $C2B3
        phi_c29e_1 = (fp - 1);    // $C2B3
        phi_c29e_2 = 1;    // $C2B3
        goto L_C29E;    // $C2B3
    case 2:
        phi_push_c2b2 = (*(word*)(fp - 3) + 6);    // $C2BE
        goto L_C2B2;    // $C2BE
    case 3:
        phi_push_c2b2 = (*(word*)(fp - 3) + 7);    // $C2C9
        goto L_C2B2;    // $C2C9
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C2CC
// $C2CC draw_record_icon
// (body @ $C2D1)

word draw_record_icon(word arg1, word arg2) {
    local11 = ((get_record_field248(arg1, 3) * 6) + 0xBAE2);    // $C2DD
    *(byte*)(fp - 3) = vm_syscall(4, 2);    // $C2E4
    vm_syscall(3, 2, 248);    // $C2EC
    switch (arg2) {    // $C2F1
    case 0:
    default:
    }
    memcpy3(local11, 0x7905, 6);    // $C2FF
    vm_syscall(3, 2, *(byte*)(fp - 3));    // $C309
    return 0x7905;    // $C310
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C311
// $C311 list_position_status
// (body @ $C316)

word list_position_status(word arg1) {
    if (!(!(is_list_head(arg1)))) return 0;    // $C31B
    local11 = get_officer_liege(arg1);    // $C325
    if (!(get_officer_liege(arg1))) return 4;    // $C326
    phi_val_c33b = (local11 + 2);    // $C32D
    while (local10) {    // $C33B
        if ((!((*(word*)((local10 + 2)) != arg1)))) return 1;    // $C335
        phi_val_c33b = local10;    // $C33A
        local10 = *(word*)(phi_val_c33b);    // $C33C
    }
    if ((!((*(word*)((local11 + 4)) != arg1)))) return 2;    // $C346
    return 3;    // $C34C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C34D
// $C34D calc_loyalty_pct
// (body @ $C352)

word calc_loyalty_pct(word arg1) {
    if (!(arg1->troops)) return 100;    // $C355
    return min16(mul_div(arg1->field_14, 100, arg1->troops), 100);    // $C370
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C371
// $C371 calc_loyalty_pct_div
// (body @ $C376)

word calc_loyalty_pct_div(word arg1) {
    if (!(arg1->troops)) return 100;    // $C379
    return min16(((unsigned)arg1->field_14 / (unsigned)arg1->troops), 100);    // $C38F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C390
// $C390 clamp_cursor
// (body @ $C395)

word clamp_cursor(void) {
    if ((mem_7C8C < 0)) {    // $C39A
    } else {
    }
L_C3B2:
    mem_7C8C = ((mem_7C8C > 31) ? 31 : mem_7C8C);    // $C3B2
    if ((mem_7C8E < 0)) {    // $C3BA
    } else {
    }
L_C3D2:
    mem_7C8E = ((mem_7C8E > 29) ? 29 : mem_7C8E);    // $C3D2
    return mem_7C8E;    // $C3D5
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C3D6
// $C3D6 set_cursor_xy_signed
// (body @ $C3DB)

word set_cursor_xy_signed(word arg1, word arg2) {
    if ((arg1 >= 0)) {    // $C3DE
    mem_7C8C = arg1;    // $C3E2
    }
L_C3E5:
    if ((arg2 >= 0)) {    // $C3E8
    mem_7C8E = arg2;    // $C3EC
    }
L_C3EF:
    return clamp_cursor();    // $C3F2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C3F3
// $C3F3 set_cursor_col_clamped
// (body @ $C3F8)

word set_cursor_col_clamped(word arg1) {
    mem_7C8C = arg1;    // $C3F9
    return clamp_cursor();    // $C3FF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C400
// $C400 set_cursor_col_clamped_c400
// (body @ $C405)

word set_cursor_col_clamped_c400(word arg1) {
    mem_7C8E = arg1;    // $C406
    return clamp_cursor();    // $C40C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C40D
// $C40D set_text_color_clamp3
// (body @ $C412)

word set_text_color_clamp3(word arg1) {
    phi_ret_c41c = ((unsigned)arg1 <= (unsigned)3);    // $C415
    if (phi_ret_c41c) {    // $C415
    mem_7C94 = arg1;    // $C419
    phi_ret_c41c = arg1;    // $C419
    }
L_C41C:
    return phi_ret_c41c;    // $C41C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C41D
// $C41D set_cursor_clamped
// (body @ $C422)

word set_cursor_clamped(word arg1, word arg2) {
    return set_cursor_xy_signed(arg1, arg2);    // $C428
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C429
// $C429 set_cursor_clamped_c429
// (body @ $C42E)

word set_cursor_clamped_c429(word arg1) {
    return set_cursor_col_clamped(arg1);    // $C433
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C434
// $C434 set_cursor_clamped_c434
// (body @ $C439)

word set_cursor_clamped_c434(word arg1) {
    return set_cursor_col_clamped_c400(arg1);    // $C43E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C43F
// $C43F set_cursor_clamped_c43f
// (body @ $C444)

word set_cursor_clamped_c43f(word arg1) {
    return set_text_color_clamp3(arg1);    // $C449
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C44A
// $C44A read_button_p0
// (body @ $C44F)

word read_button_p0(word arg1) {
    return native_prologue_trap_d963(arg1, 0);    // $C455
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C456
// $C456 draw_fmt_mode1
// (body @ $C45B)

word draw_fmt_mode1(word arg1) {
    return native_prologue_trap_d963(arg1, 1);    // $C461
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C462
// $C462 parse_uint_at_ptr
// (body @ $C467)

word parse_uint_at_ptr(word arg1) {
    local11 = 0;    // $C468
    while (((unsigned)(*(byte*)(*(word*)(arg1)) + -48) < (unsigned)10)) {    // $C477
        local11 = ((local11 * 10) + local10);    // $C471
        *(word*)(arg1) = (*(word*)(arg1) + 1);    // $C476
        local10 = (*(byte*)(*(word*)(arg1)) + -48);    // $C47C
    }
    return local11;    // $C483
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C484
// $C484 itoa_recursive
// (body @ $C489)

word itoa_recursive(word arg1, word arg2) {
    // ext_op ext_pop_to_a
    // ext_op ext_cmp_lt32
    if (local0) {    // $C495
    *(word*)(arg1) = (*(word*)(arg1) + 1);    // $C49C
    // ext_op ext_pop_to_a
    // ext_op ext_add32
    // ext_op ext_noop
    *(byte*)((*(word*)(arg1) - 1)) = local0;    // $C4AD
    return 1;    // $C4AF
    }
L_C4B0:
    // ext_op ext_pop_to_a
    // ext_op sdiv32
    // ext_op ext_store_a_frame
    *(byte*)(fp - 1) = itoa_recursive(arg1, /*stack underflow*/ regA, /*stack underflow*/ regA);    // $C4C3
    // ext_op ext_pop_to_a
    // ext_op ext_abs_b_to_a
    // ext_op ext_store_a_frame
    itoa_recursive(arg1, /*stack underflow*/ regA, /*stack underflow*/ regA);    // $C4D5
    return (*(byte*)(fp - 1) + 1);    // $C4DD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C4DE
// $C4DE format_string
// (body @ $C4E3)

word format_string(word arg1, word arg2, word arg3) {
    *(word*)(fp - 26) = (fp - 176);    // $C4E6
    *(word*)(fp - 3) = arg1;    // $C4E9
    goto L_C4F9;    // $C4EB
L_C4EE:
    *(word*)(fp - 26) = (*(word*)(fp - 26) + 1);    // $C4F1
    *(byte*)((*(word*)(fp - 26) - 1)) = *(byte*)(fp - 1);    // $C4F8
L_C4F9:
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C4FC
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C500
    if (!(*(byte*)((*(word*)(fp - 3) - 1)))) goto L_C67E;    // $C503
    if (!((*(byte*)(fp - 1) == 37))) goto L_C4EE;    // $C50C
    *(word*)(fp - 15) = (fp - 13);    // $C512
    local1 = 6;    // $C515
    *(byte*)&local3 = 0;    // $C517
    *(byte*)&local4 = 0;    // $C51A
    *(byte*)(fp - 17) = 0;    // $C51D
    *(byte*)(fp - 1) = *(byte*)(*(word*)(fp - 3));    // $C523
    if ((*(byte*)(fp - 1) == 45)) {    // $C52C
    *(byte*)&local3 = 1;    // $C530
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C536
    *(byte*)(fp - 1) = *(byte*)(*(word*)(fp - 3));    // $C539
    }
L_C53C:
    if ((*(byte*)(fp - 1) >= 48)) {    // $C542
    if (!((*(byte*)(fp - 1) <= 57))) goto L_C559;    // $C54B
    phi_val_c55a = parse_uint_at_ptr((fp - 3));    // $C556
    } else {
    phi_val_c55a = 0;    // $C559
    }
L_C55A:
    local2 = phi_val_c55a;    // $C55A
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C55E
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C562
    if ((*(byte*)((*(word*)(fp - 3) - 1)) == 46)) {    // $C568
    local1 = parse_uint_at_ptr((fp - 3));    // $C573
    *(byte*)&local4 = 1;    // $C575
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C57B
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C57F
    }
L_C582:
    if ((to_upper(*(byte*)(fp - 1)) == 76)) {    // $C58D
    *(byte*)(fp - 17) = 1;    // $C591
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C597
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C59B
    }
L_C59E:
    switch (to_upper(*(byte*)(fp - 1))) {    // $C5A6
        case 0: goto L_C67D;    // $C5A6
        case 67: goto L_C5FD;    // $C5A6
        case 68: goto L_C5BF;    // $C5A6
        case 83: goto L_C5E8;    // $C5A6
        case 85: goto L_C5BF;    // $C5A6
        default: goto L_C4EE;    // $C5A6
    }    // $C5A6
L_C5BF:
    if (*(byte*)(fp - 17)) {    // $C5C2
    arg2 = (arg2 + 2);    // $C5C7
    // ext_op ext_store_a_indirect
L_C5CC:
    // ext_op ext_store_a_frame
    local2 = (local2 - itoa_recursive((fp - 15), /*stack underflow*/ regA, /*stack underflow*/ regA));    // $C5D9
    } else {
    arg2 = (arg2 + 2);    // $C5DF
    // ext_op clear_a_high16
    goto L_C5CC;    // $C5E5
L_C5E8:
    arg2 = (arg2 + 2);    // $C5EA
    *(word*)(fp - 15) = *(word*)((arg2 + -2));    // $C5EE
    local2 = (local2 - strlen(*(word*)(fp - 15)));    // $C5F9
    goto L_C61B;    // $C5FA
L_C5FD:
    local2 = (local2 - 1);    // $C5FF
    *(word*)(fp - 15) = (*(word*)(fp - 15) + 1);    // $C603
    arg2 = (arg2 + 2);    // $C609
    *(byte*)((*(word*)(fp - 15) - 1)) = *(word*)((arg2 + -2));    // $C60D
    }
L_C60E:
    *(byte*)(*(word*)(fp - 15)) = 0;    // $C611
    *(word*)(fp - 15) = (fp - 13);    // $C615
    *(byte*)&local4 = 0;    // $C618
L_C61B:
    local0 = local2;    // $C61C
L_C61D:
    local2 = (local2 - 1);    // $C61F
    if (!(((local2 + 1) > 0))) goto L_C639;    // $C623
    if (*(byte*)&local3) goto L_C639;    // $C629
    *(word*)(fp - 26) = (*(word*)(fp - 26) + 1);    // $C62F
    *(byte*)((*(word*)(fp - 26) - 1)) = 32;    // $C635
    goto L_C61D;    // $C636
L_C639:
    if (!(*(byte*)(*(word*)(fp - 15)))) goto L_C661;    // $C63C
    if ((!(*(byte*)&local4) || (local1 > 0))) {    // $C648
    *(word*)(fp - 26) = (*(word*)(fp - 26) + 1);    // $C64E
    *(byte*)((*(word*)(fp - 26) - 1)) = *(byte*)(*(word*)(fp - 15));    // $C655
    local1 = (local1 - 1);    // $C658
    }
L_C659:
    *(word*)(fp - 15) = (*(word*)(fp - 15) + 1);    // $C65C
    goto L_C639;    // $C65E
L_C661:
    local0 = (local0 - 1);    // $C663
    if (!(((local0 + 1) > 0))) goto L_C4F9;    // $C667
    if (!(*(byte*)&local3)) goto L_C4F9;    // $C66D
    *(word*)(fp - 26) = (*(word*)(fp - 26) + 1);    // $C673
    *(byte*)((*(word*)(fp - 26) - 1)) = 32;    // $C679
    goto L_C661;    // $C67A
L_C67D:
    return 32;    // $C67D
L_C67E:
    *(byte*)(*(word*)(fp - 26)) = 0;    // $C681
    return native_prologue_trap_d963((fp - 176), arg3);    // $C68B
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C68C
// $C68C draw_fmt
// (body @ $C691)

word draw_fmt(word arg1, word arg2) {
    local11 = &arg2;    // $C694
    return format_string(arg1, local11, 0);    // $C69C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C69D
// $C69D draw_fmt_mode1_c69d
// (body @ $C6A2)

word draw_fmt_mode1_c69d(word arg1, word arg2) {
    local11 = &arg2;    // $C6A5
    return format_string(arg1, local11, 1);    // $C6AD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C6AE
// $C6AE itoa_append
// (body @ $C6B3)

word itoa_append(word arg1, word arg2) {
    if (((unsigned)arg2 < (unsigned)10)) {    // $C6B6
    *(word*)(arg1) = (*(word*)(arg1) + 1);    // $C6BD
    *(byte*)((*(word*)(arg1) - 1)) = arg2;    // $C6C1
    return 1;    // $C6C3
    }
L_C6C4:
    *(byte*)(fp - 1) = itoa_append(arg1, ((unsigned)arg2 / (unsigned)10));    // $C6CD
    itoa_append(arg1, ((unsigned)arg2 % (unsigned)10));    // $C6D5
    return (*(byte*)(fp - 1) + 1);    // $C6DD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C6DE
// $C6DE draw_framed_number
// (body @ $C6E3)

word draw_framed_number(word arg1, word arg2) {
    local2 = (fp - 32);    // $C6E6
    local1 = (fp - 42);    // $C6EA
    *(word*)(fp - 44) = (fp - 62);    // $C6EE
    *(word*)(fp - 46) = (fp - 57);    // $C6F3
    local6 = &local7;    // $C6F8
    *(byte*)(fp - 51) = itoa_append(&local6, arg2);    // $C702
    *(byte*)(fp - 52) = (*(byte*)&arg1 - itoa_append(&local6, arg2));    // $C70B
    while (((unsigned)(*(byte*)(fp - 52) + 1) > (unsigned)0)) {    // $C741
        local2 = (local2 + 1);    // $C713
        *(byte*)((local2 - 1)) = 104;    // $C718
        local1 = (local1 + 1);    // $C71B
        *(byte*)((local1 - 1)) = 104;    // $C720
        *(word*)(fp - 44) = (*(word*)(fp - 44) + 1);    // $C724
        *(byte*)((*(word*)(fp - 44) - 1)) = ((mem_7C94 << 6) | 44);    // $C730
        *(word*)(fp - 46) = (*(word*)(fp - 46) + 1);    // $C734
        *(byte*)((*(word*)(fp - 46) - 1)) = ((mem_7C94 << 6) | 44);    // $C740
        *(byte*)(fp - 52) = (*(byte*)(fp - 52) - 1);    // $C745
    }
    local6 = &local7;    // $C751
    *(byte*)&local5 = ((mem_7C94 << 6) | 44);    // $C75A
    while ((*(byte*)(fp - 51) + 1)) {    // $C78F
        local2 = (local2 + 1);    // $C762
        *(byte*)((local2 - 1)) = ((*(byte*)(local6) << 1) + 84);    // $C76A
        local1 = (local1 + 1);    // $C76D
        *(byte*)((local1 - 1)) = ((*(byte*)(local6) << 1) + 85);    // $C775
        *(word*)(fp - 44) = (*(word*)(fp - 44) + 1);    // $C779
        *(byte*)((*(word*)(fp - 44) - 1)) = *(byte*)&local5;    // $C780
        *(word*)(fp - 46) = (*(word*)(fp - 46) + 1);    // $C784
        *(byte*)((*(word*)(fp - 46) - 1)) = *(byte*)&local5;    // $C78B
        local6 = (local6 + 1);    // $C78E
        *(byte*)(fp - 51) = (*(byte*)(fp - 51) - 1);    // $C793
    }
    local4 = (*(byte*)&arg1 + (fp - 32));    // $C7A3
    local3 = (fp - 42);    // $C7A7
    *(word*)(fp - 48) = (*(byte*)&arg1 + (fp - 62));    // $C7B1
    *(word*)(fp - 50) = (fp - 57);    // $C7B6
    while (((unsigned)*(byte*)(fp - 13) < (unsigned)*(byte*)&arg1)) {    // $C7DA
        local4 = (local4 + 1);    // $C7BE
        local3 = (local3 + 1);    // $C7C3
        *(byte*)((local4 - 1)) = *(byte*)((local3 - 1));    // $C7C6
        *(word*)(fp - 48) = (*(word*)(fp - 48) + 1);    // $C7CA
        *(word*)(fp - 50) = (*(word*)(fp - 50) + 1);    // $C7D1
        *(byte*)((*(word*)(fp - 48) - 1)) = *(byte*)((*(word*)(fp - 50) - 1));    // $C7D5
        *(byte*)(fp - 13) = (*(byte*)(fp - 13) + 1);    // $C7DA
    }
    return vm_syscall(8, mem_7C8C, mem_7C8E, *(byte*)&arg1, 2, (fp - 32), (fp - 62), 255);    // $C804
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C805
// $C805 wait_button_release_then_press
// (body @ $C80A)

word wait_button_release_then_press(void) {
L_C80A:
    if (vm_syscall(15, 0)) goto L_C80A;    // $C810
    if (vm_syscall(15, 1)) goto L_C80A;    // $C819
    do {    // $C81C
        if (vm_syscall(15, 0)) break;    // $C822
    } while (!(vm_syscall(15, 1)));    // $C82B
L_C82E:
    return vm_syscall(15, 1);    // $C82E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C82F
// $C82F read_button
// (body @ $C834)

word read_button(word arg1) {
    if (!(!(arg1))) return vm_syscall(15, ((arg1 - 1) % 2));    // $C835
    local11 = vm_syscall(15, 0);    // $C849
    if (local11) {    // $C84B
    phi_ret_c858 = local11;    // $C84F
    } else {
    phi_ret_c858 = vm_syscall(15, 1);    // $C854
    }
L_C858:
    return phi_ret_c858;    // $C858
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C859
// $C859 wait_n_frames
// (body @ $C85E)

word wait_n_frames(word arg1) {
    while ((arg1 + 1)) {    // $C866
        vm_syscall(14);    // $C862
        arg1 = (arg1 - 1);    // $C868
    }
    return (arg1 + 1);    // $C86D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C86E
// $C86E draw_text_cursor
// (body @ $C873)

word draw_text_cursor(word arg1) {
    if (mem_7C8A) goto L_C881;    // $C876
    goto L_C889;    // $C87E
L_C881:
L_C889:
    return vm_syscall(9, 0, (mem_7C8C << 3), (arg1 + -4), 1, 224);    // $C895
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C896
// $C896 guarded_call_c958
// (body @ $C89B)

word guarded_call_c958(void) {
    phi_ret_c8b2 = (mem_7C89 != 255);    // $C8A2
    if (phi_ret_c8b2) {    // $C8A2
    mem_7C89 = 1;    // $C8A6
    blink_selection_cursors();    // $C8A9
    mem_7C89 = 255;    // $C8AF
    phi_ret_c8b2 = 255;    // $C8AF
    }
L_C8B2:
    return phi_ret_c8b2;    // $C8B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C8B3
// $C8B3 draw_selection_cursors
// (body @ $C8B8)

word draw_selection_cursors(void) {
    if (mem_785E) {    // $C8BB
    local11 = get_record_map_coord(mem_785E, 0);    // $C8C6
    local10 = get_record_map_coord(mem_785E, 1);    // $C8CF
    vm_syscall(24, local11, local10, 1, 1, 0x7C83, 0x7C84, 255);    // $C8DF
    mem_7C89 = 1;    // $C8E4
    }
L_C8E7:
    phi_ret_c916 = mem_7860;    // $C8EA
    if (phi_ret_c916) {    // $C8EA
    local11 = get_record_map_coord(mem_7860, 0);    // $C8F5
    local10 = get_record_map_coord(mem_7860, 1);    // $C8FE
    vm_syscall(24, local11, local10, 1, 1, 0x7C85, 0x7C86, 255);    // $C90E
    mem_7C89 = 1;    // $C913
    phi_ret_c916 = 1;    // $C913
    }
L_C916:
    return phi_ret_c916;    // $C916
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C917
// $C917 draw_record_cursor_sprite
// (body @ $C91C)

word draw_record_cursor_sprite(word arg1, word arg2) {
    phi_ret_c957 = arg1;    // $C91D
    if (phi_ret_c957) {    // $C91D
    local11 = get_record_map_coord(arg1, 0);    // $C926
    local10 = get_record_map_coord(arg1, 1);    // $C92D
    if (mem_7C89) {    // $C931
    } else {
    }
L_C94E:
    phi_ret_c957 = vm_syscall(7, local11, local10, 1, 1, 56, 8);    // $C953
L_C957:
    return phi_ret_c957;    // $C957
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C958
// $C958 blink_selection_cursors
// (body @ $C95D)

word blink_selection_cursors(void) {
    phi_ret_c980 = (mem_7C89 != 255);    // $C964
    if (phi_ret_c980) {    // $C964
    draw_record_cursor_sprite(mem_785E, 0);    // $C96B
    draw_record_cursor_sprite(mem_7860, 1);    // $C973
    mem_7C89 = (mem_7C89 ^ 1);    // $C97D
    phi_ret_c980 = mem_7C89;    // $C97D
    }
L_C980:
    return phi_ret_c980;    // $C980
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C981
// $C981 wait_frames_or_input
// (body @ $C986)

word wait_frames_or_input(word arg1) {
    while (((unsigned)arg1 > (unsigned)0)) {    // $C99C
        local11 = read_button(0);    // $C98E
        if (!(!(read_button(0)))) return local11;    // $C98F
        vm_syscall(14);    // $C995
        arg1 = (arg1 - 1);    // $C99B
    }
    return 0;    // $C9A3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C9A4
// $C9A4 blink_wait_input
// (body @ $C9A9)

word blink_wait_input(void) {
    do {    // $C9A9
        blink_selection_cursors();    // $C9A9
        draw_text_cursor(((mem_7C8E << 3) - 1));    // $C9B3
        local11 = wait_frames_or_input(20);    // $C9BD
        draw_text_cursor(248);    // $C9C1
        if (local11) break;    // $C9C6
        local11 = wait_frames_or_input(20);    // $C9CF
    } while (!(wait_frames_or_input(20)));    // $C9D0
L_C9D3:
    return local11;    // $C9D4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $C9D8
// $C9D8 prompt_number_input
// (body @ $C9DD)

word prompt_number_input(word arg1, word arg2) {
    draw_fmt(0xDDCE, arg1, arg2);    // $C9E2
    local10 = arg2;    // $C9E7
    phi_val_c9ee = 1;    // $C9E9
    goto L_C9EE;    // $C9E9
L_C9EC:
    phi_val_c9ee = (local9 + 1);    // $C9ED
L_C9EE:
    local9 = phi_val_c9ee;    // $C9EE
    local10 = (local10 / 10);    // $C9F3
    if (local10) goto L_C9EC;    // $C9F4
    local10 = 0;    // $C9F8
    local4 = arg2;    // $C9FA
    goto L_CA17;    // $C9FB
L_C9FE:
    *(byte*)(((local9 - local10) + (fp - 29))) = ((local4 % 10) + 48);    // $CA0D
    local4 = (local4 / 10);    // $CA12
    local10 = (local10 + 1);    // $CA15
L_CA17:
    if ((local10 < local9)) goto L_C9FE;    // $CA1A
    local10 = 0;    // $CA1E
L_CA1F:
    *(byte*)((local10 + &local1)) = 48;    // $CA29
    local10 = (local10 + 1);    // $CA2C
    if ((local10 < 6)) goto L_CA1F;    // $CA30
    *(byte*)((local9 + &local1)) = 0;    // $CA3C
    local8 = (mem_7C8C << 3);    // $CA42
    local7 = ((mem_7C8E << 3) - 1);    // $CA49
    *(word*)(fp - 36) = 0;    // $CA4B
    *(word*)(fp - 34) = 0;    // $CA4D
    local5 = 0;    // $CA4F
    local11 = 0;    // $CA50
    *(word*)(fp - 32) = 0;    // $CA51
    local6 = 0;    // $CA53
    *(word*)(fp - 30) = mem_7C8C;    // $CA57
L_CA59:
    *(byte*)(fp - 37) = 1;    // $CA5A
    goto L_CBC4;    // $CA5D
L_CA60:
    blink_selection_cursors();    // $CA60
    mem_7C8C = *(word*)(fp - 30);    // $CA65
    read_button_p0(&local1);    // $CA6C
    vm_syscall(9, 0, ((local6 << 3) + local8), (local7 + 8), 1, 227);    // $CA7F
    wait_n_frames(3);    // $CA84
    if ((*(word*)(fp - 34) == 1)) {    // $CA8C
    if (*(word*)(fp - 36)) goto L_CAAF;    // $CA91
    local10 = 10;    // $CA95
L_CA96:
    if ((read_button(0) != *(word*)(fp - 32))) goto L_CAAF;    // $CA9E
    vm_syscall(14);    // $CAA2
    local10 = (local10 - 1);    // $CAA8
    if ((local10 > 0)) goto L_CA96;    // $CAAC
    }
L_CAAF:
    if ((*(word*)(fp - 34) == 1)) {    // $CAB3
    *(word*)(fp - 36) = 1;    // $CAB7
    }
L_CAB9:
    *(word*)(fp - 32) = read_button(0);    // $CABE
    switch (read_button(0)) {    // $CAC0
        case 1: goto L_CADD;    // $CAC0
        case 2: goto L_CB1F;    // $CAC0
        case 16: goto L_CB27;    // $CAC0
        case 32: goto L_CB51;    // $CAC0
        case 64: goto L_CB77;    // $CAC0
        case 128: goto L_CBB1;    // $CAC0
        default: goto L_CBBF;    // $CAC0
    }    // $CAC0
L_CADD:
    local11 = atoi(&local1);    // $CAE5
    local5 = 1;    // $CAE7
    if (!((((unsigned)local11 > (unsigned)arg2) || ((unsigned)local11 < (unsigned)arg1)))) goto L_CBC4;    // $CAF1
    local5 = 0;    // $CAF5
    local11 = 0;    // $CAF6
    local10 = 0;    // $CAF8
L_CAF9:
    *(byte*)((local10 + &local1)) = 48;    // $CB03
    local10 = (local10 + 1);    // $CB06
    if ((local10 < 6)) goto L_CAF9;    // $CB0A
    *(byte*)((local9 + &local1)) = 0;    // $CB16
    wait_n_frames(10);    // $CB18
    goto L_CBC4;    // $CB1C
L_CB1F:
    local5 = 1;    // $CB20
    local11 = -1;    // $CB23
    goto L_CA59;    // $CB24
L_CB27:
    *(byte*)((local6 + &local1)) = (*(byte*)((local6 + &local1)) + 1);    // $CB31
    if ((*(byte*)((local6 + &local1)) > 57)) {    // $CB3D
L_CB4A:
    *(byte*)((local6 + &local1)) = 48;    // $CB4A
    }
L_CB4B:
    *(word*)(fp - 34) = 1;    // $CB4C
    goto L_CA59;    // $CB4E
L_CB51:
    *(byte*)((local6 + &local1)) = (*(byte*)((local6 + &local1)) - 1);    // $CB5B
    if (!((*(byte*)((local6 + &local1)) < 48))) goto L_CB4B;    // $CB67
    goto L_CB4A;    // $CB74
L_CB77:
    if ((local6 > 0)) {    // $CB7A
    phi_val_cb7f = (local6 - 1);    // $CB7E
L_CB7F:
    local6 = phi_val_cb7f;    // $CB7F
    } else {
    if (!(*(byte*)(fp - 37))) goto L_CB99;    // $CB86
    memcpy3((fp - 28), &local1, local9);    // $CB92
    goto L_CBA4;    // $CB96
L_CB99:
L_CBA4:
    memset(&local1, local9, 48);    // $CBA0
    *(byte*)(fp - 37) = (*(byte*)(fp - 37) ^ 1);    // $CBAA
    }
L_CBAD:
    goto L_CBC2;    // $CBAE
L_CBB1:
    if (!((local6 < (local9 - 1)))) goto L_CBAD;    // $CBB7
    phi_val_cb7f = (local6 + 1);    // $CBBC
    goto L_CB7F;    // $CBBC
L_CBBF:
    *(word*)(fp - 36) = 0;    // $CBC0
L_CBC2:
    *(word*)(fp - 34) = 0;    // $CBC2
L_CBC4:
    if (!(local5)) goto L_CA60;    // $CBC5
L_CBC8:
    if (read_button(0)) goto L_CBC8;    // $CBCD
    vm_syscall(9, 0, 248, 248, 0, 0);    // $CBDA
    return local11;    // $CBDF
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CBE0
// $CBE0 set_cursor_clamped_cbe0
// (body @ $CBE5)

word set_cursor_clamped_cbe0(word arg1, word arg2, word arg3) {
    read_button_p0(arg1);    // $CBE6
    return prompt_number_input(arg2, arg3);    // $CBF0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CBF1
// $CBF1 prompt_confirm_updown
// (body @ $CBF6)

word prompt_confirm_updown(word arg1) {
    if (*(byte*)&arg1) goto L_CC03;    // $CBF9
    mem_7C8E = (mem_7C8E + 1);    // $CC00
L_CC03:
    read_button_p0(0xDDD7);    // $CC06
    do {    // $CC0A
    } while (read_button(0));    // $CC0F
    while (1) {    // $CC12
L_CC12:
        switch (blink_wait_input()) {    // $CC15
            case 64: goto L_CC22;    // $CC15
            case 128: goto L_CC40;    // $CC15
            default: goto L_CC12;    // $CC15
        }    // $CC15
    }
L_CC22:
    read_button_p0(0xDDDE);    // $CC25
    do {    // $CC29
    } while (read_button(0));    // $CC2E
    if (*(byte*)&arg1) goto L_CC3E;    // $CC34
    mem_7C8E = (mem_7C8E - 1);    // $CC3B
L_CC3E:
    return 1;    // $CC3F
L_CC40:
    read_button_p0(0xDDE0);    // $CC43
    do {    // $CC47
    } while (read_button(0));    // $CC4C
    if (*(byte*)&arg1) goto L_CC5C;    // $CC52
    mem_7C8E = (mem_7C8E - 1);    // $CC59
L_CC5C:
    return 0;    // $CC5D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CC5E
// $CC5E prompt_confirm
// (body @ $CC63)

word prompt_confirm(void) {
    return prompt_confirm_updown(1);    // $CC68
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CC69
// $CC69 read_button_p0_cc69
// (body @ $CC6E)

word read_button_p0_cc69(void) {
    return prompt_confirm_updown(0);    // $CC73
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CC74
// $CC74 prompt_msg_confirm
// (body @ $CC79)

word prompt_msg_confirm(void) {
    read_button_p0(0xDDE2);    // $CC7C
    return prompt_confirm();    // $CC83
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CC84
// $CC84 atoi
// (body @ $CC89)

word atoi(word arg1) {
    local11 = arg1;    // $CC8A
    local9 = 1;    // $CC8C
    goto L_CC93;    // $CC8D
L_CC90:
    local11 = (local11 + 1);    // $CC92
L_CC93:
    if ((*(byte*)(local11) == 32)) goto L_CC90;    // $CC98
    if ((*(byte*)(local11) == 9)) goto L_CC90;    // $CC9F
    switch (*(byte*)(local11)) {    // $CCA4
    case 45:
        local9 = -1;    // $CCB3
    case 43:
        local11 = (local11 + 1);    // $CCB6
    default:
    }
    phi_val_ccb8 = 0;    // $CCB7
L_CCB8:
    local10 = phi_val_ccb8;    // $CCB8
    if (!((48 <= *(byte*)(local11)))) goto L_CCD7;    // $CCC0
    if (!((*(byte*)(local11) <= 57))) goto L_CCD7;    // $CCC8
    if ((local10 >= 0x0CCC)) {    // $CCD0
    local10 = 0x7FF8;    // $CCD6
L_CCD7:
    return (local10 * local9);    // $CCDA
    }
L_CCDB:
    local11 = (local11 + 1);    // $CCE1
    phi_val_ccb8 = ((*(byte*)((local11 - 1)) + (local10 * 10)) + -48);    // $CCE8
    goto L_CCB8;    // $CCE8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CCEB
// $CCEB wait_button_change_or_timeout
// (body @ $CCF0)

word wait_button_change_or_timeout(word arg1, word arg2) {
L_CCF0:
    arg2 = (arg2 - 1);    // $CCF2
    phi_ret_cd06 = (arg2 + 1);    // $CCF4
    if (!(phi_ret_cd06)) goto L_CD06;    // $CCF4
    if ((read_button(0) != arg1)) {    // $CCFE
    phi_ret_cd06 = wait_n_frames(12);    // $CD02
L_CD06:
    return phi_ret_cd06;    // $CD06
    }
L_CD07:
    vm_syscall(14);    // $CD08
    goto L_CCF0;    // $CD0C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CD0F
// $CD0F menu_grid_select
// (body @ $CD14)

word menu_grid_select(word arg1, word arg2, word arg3, word arg4, word arg5, word arg6, word arg7, word arg8) {
    local3 = 6;    // $CD15
    local11 = arg3;    // $CD17
    local10 = arg4;    // $CD19
    local9 = 1;    // $CD1B
    local4 = 0;    // $CD1D
    local7 = 0;    // $CD1E
    local6 = ((unsigned)arg2 / (unsigned)arg7);    // $CD23
    local5 = ((unsigned)arg2 % (unsigned)arg7);    // $CD28
L_CD2E:
    read_button_p0(arg1);    // $CD2A
    if (local4) goto L_CD39;    // $CD2F
    local3 = (local3 - 1);    // $CD34
    if ((local3 + 1)) goto L_CD3E;    // $CD36
L_CD39:
    blink_selection_cursors();    // $CD39
    local3 = 6;    // $CD3D
L_CD3E:
    vm_syscall(9, 0, (local11 << 3), (((local10 << 3) - 1) - (mem_7C8A ? 4 : 0)), 1, 225);    // $CD5B
    if (arg5) {    // $CD61
    phi_push_cd6a = arg5;    // $CD66
    } else {
    phi_push_cd6a = 1;    // $CD69
    }
L_CD6A:
    if (arg6) {    // $CD76
    phi_push_cd7f = arg6;    // $CD7B
    } else {
    phi_push_cd7f = 1;    // $CD7E
    }
L_CD7F:
    local2 = (((unsigned)(local10 - arg4) / (unsigned)phi_push_cd7f) + 1);    // $CD86
    local8 = ((((unsigned)(local10 - arg4) / (unsigned)phi_push_cd7f) + 1) + (((unsigned)(local11 - arg3) / (unsigned)phi_push_cd6a) * arg7));    // $CD89
    if (local4) {    // $CD8B
    }
L_CD94:
    wait_button_change_or_timeout(local7, 6);    // $CD90
    local7 = local4;    // $CD95
    local4 = read_button(0);    // $CD9B
    switch (read_button(0)) {    // $CD9C
        case 1: goto L_CDB9;    // $CD9C
        case 2: goto L_CDD6;    // $CD9C
        case 16: goto L_CDF9;    // $CD9C
        case 32: goto L_CE2B;    // $CD9C
        case 64: goto L_CE36;    // $CD9C
        case 128: goto L_CE77;    // $CD9C
        default: goto L_CD2E;    // $CD9C
    }    // $CD9C
L_CDB9:
    vm_syscall(9, 0, 0, 248, 1, 225);    // $CDC3
    blink_selection_cursors(1);    // $CDC8
    do {    // $CDCC
    } while (read_button(0));    // $CDD1
    return local8;    // $CDD5
L_CDD6:
    if (!(arg8)) goto L_CD2E;    // $CDD8
    vm_syscall(9, 0, 0, 248, 1, 225);    // $CDE5
    blink_selection_cursors(1);    // $CDEA
    do {    // $CDEE
    } while (read_button(0));    // $CDF3
    return -1;    // $CDF8
L_CDF9:
    if (!(((unsigned)local10 > (unsigned)arg4))) goto L_CE08;    // $CDFC
    phi_val_ce04 = (local10 - arg6);    // $CE03
L_CE04:
    local10 = phi_val_ce04;    // $CE04
    goto L_CD2E;    // $CE05
L_CE08:
    if (((unsigned)local9 <= (unsigned)local6)) {    // $CE0B
    } else {
    }
L_CE14:
    goto L_CE27;    // $CE19
L_CE1C:
    if (!(((unsigned)(local8 + 1) <= (unsigned)arg2))) goto L_CE32;    // $CE20
L_CE27:
    phi_val_ce04 = (local10 + arg6);    // $CE28
    goto L_CE04;    // $CE28
L_CE2B:
    if (((unsigned)local2 < (unsigned)arg7)) goto L_CE1C;    // $CE2F
L_CE32:
    phi_val_ce04 = arg4;    // $CE33
    goto L_CE04;    // $CE33
L_CE36:
    if (!(((unsigned)local9 > (unsigned)1))) goto L_CE48;    // $CE39
    local9 = (local9 - 1);    // $CE3E
    phi_val_ce44 = (local11 - arg5);    // $CE43
L_CE44:
    local11 = phi_val_ce44;    // $CE44
    goto L_CD2E;    // $CE45
L_CE48:
    if ((!(local5) || ((unsigned)local2 > (unsigned)local5))) {    // $CE4F
    phi_val_ce58 = local6;    // $CE53
    } else {
    phi_val_ce58 = (local6 + 1);    // $CE57
    }
L_CE58:
    local9 = phi_val_ce58;    // $CE58
    goto L_CE73;    // $CE5F
L_CE62:
    if (!(((unsigned)local2 <= (unsigned)local5))) goto L_CE83;    // $CE65
    if (!(local5)) goto L_CE83;    // $CE69
L_CE6C:
    local9 = (local9 + 1);    // $CE6E
L_CE73:
    phi_val_ce44 = (local11 + arg5);    // $CE74
    goto L_CE44;    // $CE74
L_CE77:
    if (((unsigned)local9 < (unsigned)local6)) goto L_CE6C;    // $CE7A
    if ((local9 == local6)) goto L_CE62;    // $CE80
L_CE83:
    local11 = arg3;    // $CE84
    local9 = 1;    // $CE86
    goto L_CD2E;    // $CE87
    }
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CE8A
// $CE8A vram_buffer_alloc
// (body @ $CE8F)

word vram_buffer_alloc(word arg1, word arg2, word arg3, word arg4) {
    local11 = mem_785B;    // $CE92
    if (!(((arg3 * arg4) != 0x03C0))) goto L_CED6;    // $CE9A
    *(byte*)(fp - 3) = ((unsigned)(((arg3 * arg4) << 1) + local11) >= (unsigned)0x8000);    // $CEA7
    if (((unsigned)(((arg3 * arg4) << 1) + local11) >= (unsigned)0x8000)) goto L_CF0D;    // $CEAA
    vm_syscall(3, 0, 3);    // $CEB0
    vm_syscall(24, arg1, arg2, arg3, arg4, local11, ((arg3 * arg4) + local11), 255);    // $CEC4
    vm_syscall(3, 0, 1);    // $CECB
    goto L_CF05;    // $CED3
L_CED6:
    *(byte*)(fp - 3) = ((unsigned)((arg3 * arg4) + local11) >= (unsigned)0x8000);    // $CEDF
    if (((unsigned)((arg3 * arg4) + local11) >= (unsigned)0x8000)) goto L_CF0D;    // $CEE2
    vm_syscall(3, 0, 3);    // $CEE8
    vm_syscall(24, arg1, arg2, arg3, arg4, 0, local11, 255);    // $CEF7
    vm_syscall(3, 0, 1);    // $CEFE
L_CF05:
    mem_785B = (mem_785B + (arg3 * arg4));    // $CF0A
L_CF0D:
    if (*(byte*)(fp - 3)) {    // $CF10
    vm_syscall(6, 0, 0, 0);    // $CF17
    set_cursor_clamped(10, 10);    // $CF1D
L_CF28:
    read_button_p0(0xDDE6);    // $CF24
    goto L_CF28;    // $CF28
    }
L_CF2B:
    return read_button_p0(0xDDE6);    // $CF2B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CF2C
// $CF2C vram_buffer_free
// (body @ $CF31)

word vram_buffer_free(word arg1, word arg2, word arg3, word arg4) {
    local11 = mem_785B;    // $CF34
    if (((arg3 * arg4) != 0x03C0)) {    // $CF3C
    mem_785B = (mem_785B - ((arg3 * arg4) << 1));    // $CF48
    vm_syscall(3, 0, 3);    // $CF4E
    } else {
    mem_785B = (mem_785B - (arg3 * arg4));    // $CF71
    vm_syscall(3, 0, 3);    // $CF77
    }
L_CF87:
    vm_syscall(8, arg1, arg2, arg3, arg4, 0, (local11 - (arg3 * arg4)), 255);    // $CF8C
    return vm_syscall(3, 0, 1);    // $CF97
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CF98
// $CF98 set_screen_enable
// (body @ $CF9D)

word set_screen_enable(word arg1) {
    vm_syscall(14);    // $CF9E
    return vm_syscall(1, *(byte*)&arg1, 1);    // $CFAC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CFAD
// $CFAD redraw_full_screen
// (body @ $CFB2)

word redraw_full_screen(word arg1) {
    vram_buffer_alloc(0, 0, 32, 30);    // $CFB8
    load_attr_buffer();    // $CFBC
    palette_fill_black(0, 32);    // $CFC2
    set_screen_enable(1);    // $CFC7
    clear_render_state();    // $CFCB
    if (arg1) {    // $CFCF
    phi_ret_cfe2 = palette_copy_to_shadow(0, 32, arg1);    // $CFDA
    } else {
    phi_ret_cfe2 = load_palette_set(0);    // $CFDE
    }
L_CFE2:
    return phi_ret_cfe2;    // $CFE2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $CFE3
// $CFE3 clear_screen_and_wait
// (body @ $CFE8)

word clear_screen_and_wait(void) {
    palette_fill_black(0, 32);    // $CFEB
    vram_buffer_free(0, 0, 32, 30);    // $CFF5
    set_screen_enable(0);    // $CFFA
    return read_button_p0_d033();    // $D001
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D002
// $D002 load_attr_buffer
// (body @ $D007)

word load_attr_buffer(void) {
    local11 = 176;    // $D00A
    *(byte*)(fp - 3) = 0;    // $D00C
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)32)) {    // $D029
        *(byte*)((*(byte*)(fp - 3) + 0x7C61)) = *(byte*)(local11);    // $D01C
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $D021
        local11 = (local11 + 1);    // $D027
    }
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)32);    // $D032
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D033
// $D033 read_button_p0_d033
// (body @ $D038)

word read_button_p0_d033(void) {
    return palette_copy_to_shadow(0, 32, 0x7C61);    // $D042
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D043
// $D043 fade_in_palette
// (body @ $D048)

word fade_in_palette(word arg1, word arg2) {
    if (!(!(mem_7C87))) return mem_7C87;    // $D04B
    goto L_D09D;    // $D050
L_D053:
    phi_val_d092 = (arg1 + arg2);    // $D056
    goto L_D092;    // $D056
L_D059:
    *(byte*)&local10 = ((*(byte*)(fp - 3) << 4) + (boot_mode[local11] & 15));    // $D069
    if (((unsigned)*(byte*)&local10 > (unsigned)boot_mode[local11])) {    // $D078
    *(byte*)&local10 = boot_mode[local11];    // $D081
    }
L_D084:
    vm_syscall(10, (local11 - 1), *(byte*)&local10);    // $D08C
    phi_val_d092 = (local11 - 1);    // $D091
L_D092:
    local11 = phi_val_d092;    // $D092
    if (((unsigned)local11 > (unsigned)arg1)) goto L_D059;    // $D096
L_D09D:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $D09D
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)4)) goto L_D053;    // $D0A5
    mem_7C87 = 1;    // $D0A9
    return 1;    // $D0AC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D0AD
// $D0AD fade_out_palette
// (body @ $D0B2)

word fade_out_palette(word arg1, word arg2) {
    if (!(mem_7C87)) return mem_7C87;    // $D0B5
    load_attr_buffer();    // $D0B9
    goto L_D10B;    // $D0BD
L_D0C0:
    phi_val_d100 = (arg1 + arg2);    // $D0C3
    goto L_D100;    // $D0C3
L_D0C6:
    *(byte*)&local10 = (((*(byte*)(fp - 3) - 1) << 4) + (boot_mode[local11] & 15));    // $D0D7
    if (((unsigned)*(byte*)&local10 > (unsigned)boot_mode[local11])) {    // $D0E6
    *(byte*)&local10 = boot_mode[local11];    // $D0EF
    }
L_D0F2:
    vm_syscall(10, (local11 - 1), *(byte*)&local10);    // $D0FA
    phi_val_d100 = (local11 - 1);    // $D0FF
L_D100:
    local11 = phi_val_d100;    // $D100
    if (((unsigned)local11 > (unsigned)arg1)) goto L_D0C6;    // $D104
L_D10B:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 1);    // $D10B
    if (((unsigned)*(byte*)(fp - 3) > (unsigned)0)) goto L_D0C0;    // $D113
    palette_fill_black(arg1, arg2);    // $D118
    vm_syscall(14);    // $D11D
    mem_7C87 = 0;    // $D122
    return 0;    // $D125
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D126
// $D126 wait_for_button
// (body @ $D12B)

word wait_for_button(word arg1) {
    while ((arg1 + 1)) {    // $D13B
        if (read_button(0)) break;    // $D133
        vm_syscall(14);    // $D137
        arg1 = (arg1 - 1);    // $D13D
    }
L_D142:
    return (arg1 + 1);    // $D142
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D143
// $D143 wait_for_button_x6
// (body @ $D148)

word wait_for_button_x6(word arg1) {
    return wait_for_button((*(byte*)&arg1 * 6));    // $D152
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D153
// $D153 wait_blink
// (body @ $D158)

word wait_blink(word arg1) {
    return wait_for_button_x6((((*(byte*)&arg1 * msg_speed) << 1) << 1));    // $D168
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D169
// $D169 roll_percent
// (body @ $D16E)

word roll_percent(word arg1) {
    return (((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)&arg1) ? 1 : 0);    // $D182
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D183
// $D183 wait_for_button_x6_d183
// (body @ $D188)

word wait_for_button_x6_d183(word arg1) {
    return vm_rng_mod(*(byte*)&arg1);    // $D190
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D191
// $D191 sfx_confirm
// (body @ $D196)

word sfx_confirm(void) {
    play_sfx(2, 1);    // $D198
    return wait_blink(1);    // $D1A1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D1A2
// $D1A2 sfx_cancel
// (body @ $D1A7)

word sfx_cancel(void) {
    play_sfx(1, 1);    // $D1A9
    return wait_blink(1);    // $D1B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D1B3
// $D1B3 play_record_theme
// (body @ $D1B8)

word play_record_theme(word arg1) {
    *(byte*)&local11 = get_record_field248(arg1, 3);    // $D1BE
    read_banked_data(2, 248, (*(byte*)&local11 + 0xBAD4), (fp - 1), 1);    // $D1D2
    play_music_track(*(byte*)(fp - 1));    // $D1DA
    return set_sound_param_wrap(1);    // $D1E3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D1E4
// $D1E4 play_current_record_theme
// (body @ $D1E9)

word play_current_record_theme(void) {
    *(byte*)&local11 = get_record_field248(work_record, 3);    // $D1F1
    read_banked_data(2, 248, (*(byte*)&local11 + 0xBAD4), (fp - 1), 1);    // $D205
    play_music_track((*(byte*)(fp - 1) + 5));    // $D20E
    return set_sound_param_wrap(1);    // $D217
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D218
// $D218 load_palette_set
// (body @ $D21D)

word load_palette_set(word arg1) {
    *(byte*)(fp - 1) = vm_syscall(4, 2);    // $D223
    vm_syscall(3, 2, 249);    // $D22B
    palette_copy_to_shadow(0, 32, ((*(byte*)&arg1 << 5) + 0xBE5A));    // $D23C
    vm_syscall(3, 2, *(byte*)(fp - 1));    // $D246
    mem_7C87 = 1;    // $D24B
    return 1;    // $D24E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D24F
// $D24F draw_banked_message
// (body @ $D254)

word draw_banked_message(word arg1) {
    read_banked_data(2, 250, ((*(byte*)&arg1 << 1) + 0xB1C8), (fp - 28), 2);    // $D266
    read_banked_data(2, 250, *(word*)(fp - 28), (fp - 26), 26);    // $D276
    return read_button_p0((fp - 26));    // $D282
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D283
// $D283 play_sfx
// (body @ $D288)

word play_sfx(word arg1, word arg2) {
    if (!(option_flags & 2)) return wait_n_frames(5);    // $D28D
    arg2 = (arg2 - 1);    // $D298
    if (!((arg2 + 1))) goto L_D2AA;    // $D29A
    vm_syscall(30, (arg1 + 19));    // $D2A3
    goto L_D296;    // $D2A7
L_D2AA:
    return vm_syscall(30, (arg1 + 19));    // $D2AA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D2AB
// $D2AB play_music_track
// (body @ $D2B0)

word play_music_track(word arg1) {
    if ((!(((unsigned)*(byte*)&arg1 < (unsigned)20)))) return ((unsigned)*(byte*)&arg1 >= (unsigned)20);    // $D2B6
    phi_ret_d2f3 = (option_flags & 2);    // $D2BF
    if (phi_ret_d2f3) {    // $D2BF
    if ((*(byte*)&arg1 != mem_7862)) goto L_D2D4;    // $D2CB
    phi_ret_d2f3 = audio_is_playing_wrap();    // $D2D1
    if (phi_ret_d2f3) goto L_D2F3;    // $D2D1
L_D2D4:
    maybe_reset_audio();    // $D2D4
    if ((mem_7862 != *(byte*)&arg1)) {    // $D2E0
    mem_7862 = *(byte*)&arg1;    // $D2E6
    }
L_D2E9:
    phi_ret_d2f3 = vm_syscall(26, *(byte*)&arg1);    // $D2EF
    }
L_D2F3:
    return phi_ret_d2f3;    // $D2F3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D2F4
// $D2F4 set_sound_param_wrap
// (body @ $D2F9)

word set_sound_param_wrap(word arg1) {
    phi_ret_d30b = (option_flags & 2);    // $D2FE
    if (phi_ret_d30b) {    // $D2FE
    phi_ret_d30b = vm_syscall(27, *(byte*)&arg1);    // $D307
    }
L_D30B:
    return phi_ret_d30b;    // $D30B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D30C
// $D30C maybe_reset_audio
// (body @ $D311)

word maybe_reset_audio(void) {
    phi_ret_d324 = (option_flags & 2);    // $D316
    if (phi_ret_d324) {    // $D316
    vm_syscall(28);    // $D31B
    phi_ret_d324 = vm_syscall(14);    // $D320
    }
L_D324:
    return phi_ret_d324;    // $D324
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D325
// $D325 audio_is_playing_wrap
// (body @ $D32A)

word audio_is_playing_wrap(void) {
    if (!(!((option_flags & 2)))) return vm_syscall(29);    // $D32F
    return 0;    // $D33A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D33B
// $D33B reset_turn_counters
// (body @ $D340)

word reset_turn_counters(void) {
    redraw_flags = 255;    // $D343
    screen_mode = 255;    // $D346
    mem_785B = 0x785A;    // $D34C
    return 0x785A;    // $D34F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D350
// $D350 draw_window_msg_df12
// (body @ $D355)

word draw_window_msg_df12(void) {
    vm_syscall(7, 2, 21, 30, 6, 0, 0);    // $D35E
    set_cursor_clamped(7, 21);    // $D365
    return read_button_p0(0xDF12);    // $D370
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D371
// $D371 draw_date_header
// (body @ $D376)

word draw_date_header(void) {
    set_cursor_clamped(2, 3);    // $D378
    draw_fmt(0xDF80, cur_year);    // $D382
    set_cursor_clamped(2, 4);    // $D388
    draw_fmt(0xDF88, *(word*)(((((unsigned)cur_month / (unsigned)3) << 1) + 0xDF1C)));    // $D39B
    set_cursor_clamped(2, 5);    // $D3A1
    return draw_fmt(0xDF93, *(word*)(((cur_month << 1) + 0xDF24)));    // $D3B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D3B7
// $D3B7 noop_c5be
// (body @ $D3BC)

word noop_c5be(void) {
    return ?;    // $D3BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D3BD
// $D3BD noop_c5be_d3bd
// (body @ $D3C2)

word noop_c5be_d3bd(void) {
    return ?;    // $D3C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D3C3
// $D3C3 noop_c5be_d3c3
// (body @ $D3C8)

word noop_c5be_d3c3(void) {
    return ?;    // $D3C8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D3C9
// $D3C9 set_cursor_in_window
// (body @ $D3CE)

word set_cursor_in_window(word arg1, word arg2) {
    return set_cursor_clamped(((*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + arg1) + 1), ((*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + arg2) + 1));    // $D3EE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D3EF
// $D3EF set_cursor_col_in_window
// (body @ $D3F4)

word set_cursor_col_in_window(word arg1) {
    return set_cursor_col_clamped(((*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + arg1) + 1));    // $D406
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D407
// $D407 set_cursor_row_in_window
// (body @ $D40C)

word set_cursor_row_in_window(word arg1) {
    return set_cursor_col_clamped_c400(((*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + arg1) + 1));    // $D41E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D41F
// $D41F menu_grid_select_in_window
// (body @ $D424)

word menu_grid_select_in_window(word arg1, word arg2, word arg3, word arg4, word arg5, word arg6, word arg7, word arg8) {
    arg3 = (arg3 + (*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + 1));    // $D432
    arg4 = (arg4 + (*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + 1));    // $D441
    return menu_grid_select(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);    // $D452
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D453
// $D453 scan_records_for_flag
// (body @ $D458)

word scan_records_for_flag(void) {
    local11 = 0x71D4;    // $D45B
    *(byte*)(fp - 3) = 0;    // $D45D
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)16)) {    // $D480
        if (!(*(word*)(local11))) goto L_D472;    // $D465
        if (!(!(is_province_flag_set(local11)))) return 0;    // $D46D
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $D476
        local11 = (local11 + 34);    // $D47D
    }
    return 1;    // $D48A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D48B
// $D48B pred_active_undammed
// (body @ $D490)

word pred_active_undammed(word arg1) {
    return (!(is_field2_bit0(arg1)) && is_field3_lonib_zero(arg1));    // $D4A5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D4A6
// $D4A6 is_field3_lonib_zero
// (body @ $D4AB)

word is_field3_lonib_zero(word arg1) {
    return ((*(byte*)((arg1 + 3)) & 15) ? 0 : 1);    // $D4B8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D4B9
// $D4B9 is_field15_set
// (body @ $D4BE)

word is_field15_set(word arg1) {
    return ((*(byte*)((arg1 + 15)) != 255) ? 1 : 0);    // $D4CD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D4CE
// $D4CE is_field16_bit2
// (body @ $D4D3)

word is_field16_bit2(word arg1) {
    return ((*(byte*)((arg1 + 16)) & 4) ? 1 : 0);    // $D4E1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D4E2
// $D4E2 is_province_flag_set
// (body @ $D4E7)

word is_province_flag_set(word arg1) {
    return (((unsigned)*(byte*)((record_to_ruler_index(arg1) + 0x77F7)) > (unsigned)0) ? 1 : 0);    // $D4FB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D4FC
// $D4FC pred_debt_self
// (body @ $D501)

word pred_debt_self(word arg1) {
    local11 = arg1->list_next;    // $D504
    if (!(local11)) return 0;    // $D506
    if ((*(word*)((local11 + 2)) == *(word*)(arg1))) {    // $D513
    if (is_field15_set(local11)) goto L_D522;    // $D51B
    phi_ret_d523 = 1;    // $D51F
    } else {
    phi_ret_d523 = 0;    // $D522
    }
L_D523:
    return phi_ret_d523;    // $D523
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D524
// $D524 is_province_bit_set
// (body @ $D529)

word is_province_bit_set(word arg1, word arg2) {
    return (((1 << record_to_ruler_index(arg2)) & arg1->rice) ? 1 : 0);    // $D540
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D541
// $D541 is_field2_bit0
// (body @ $D546)

word is_field2_bit0(word arg1) {
    return ((*(byte*)((arg1 + 2)) & 1) ? 1 : 0);    // $D553
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D554
// $D554 is_field16_bit7
// (body @ $D559)

word is_field16_bit7(word arg1) {
    return ((*(byte*)((arg1 + 16)) & 128) ? 1 : 0);    // $D569
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D56A
// $D56A list_contains
// (body @ $D56F)

word list_contains(word arg1, word arg2) {
    phi_val_d57d = (arg2 + 2);    // $D571
    while (local11) {    // $D57D
        if (((local11 == arg1))) return 1;    // $D577
        phi_val_d57d = local11;    // $D57C
        local11 = *(word*)(phi_val_d57d);    // $D57E
    }
    return 0;    // $D584
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D585
// $D585 same_d8ba
// (body @ $D58A)

word same_d8ba(word arg1, word arg2) {
    return ((get_province_owner(arg1) == get_province_owner(arg2)) ? 1 : 0);    // $D59F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D5A0
// $D5A0 is_d8ba_zero
// (body @ $D5A5)

word is_d8ba_zero(word arg1) {
    return (get_province_owner(arg1) ? 0 : 1);    // $D5B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank30.asm sub $D5B3
// $D5B3 is_list_head
// (body @ $D5B8)

word is_list_head(word arg1) {
    local11 = get_officer_liege(arg1);    // $D5BD
    if (!(!(local11))) return ((*(word*)(local11) == arg1) ? 1 : 0);    // $D5BF
    return 0;    // $D5D0
}
