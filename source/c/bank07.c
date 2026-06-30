// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A003
// $A003 mark_selected_acted
// (body @ $A008)

word mark_selected_acted(word arg1) {
    phi_val_a024 = 0;    // $A009
    while (((unsigned)local11 < (unsigned)*(byte*)&arg1)) {    // $A024
        if (select_flags[local11]) {    // $A012
        local10 = *(word*)(((local11 << 1) + 0x7A0F));    // $A01C
        }
L_A022:
        mark_acted(local10);    // $A01E
        phi_val_a024 = (local11 + 1);    // $A023
        local11 = phi_val_a024;    // $A024
    }
    return ((unsigned)local11 < (unsigned)*(byte*)&arg1);    // $A02F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A030
// $A030 draw_value_cancel
// (body @ $A035)

word draw_value_cancel(word arg1) {
    draw_fmt_mode1_c69d(msg_is_now, arg1);    // $A039
    return sfx_cancel();    // $A040
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A041
// $A041 draw_success_msg
// (body @ $A046)

word draw_success_msg(void) {
    draw_fmt_mode1(msg_our_efforts_failed);    // $A049
    return sfx_confirm();    // $A050
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A051
// $A051 execute_improve_support
// (body @ $A056)

word execute_improve_support(void) {
    *(byte*)&local5 = collect_officers(active_record, 1);    // $A065
    select_mode = 1;    // $A069
    local9 = officer_select_screen(0, *(byte*)&local5, 4, 1, 0, *(byte*)&local5, 255);    // $A086
    if (!(local9)) return local9;    // $A088
    local11 = min16((local9 * 100), *(word*)((active_record + 8)));    // $A09B
    draw_banner2();    // $A09C
    local10 = set_cursor_clamped_cbe0(mem_B8BE, 1, local11);    // $A0A8
    if (((local10 == 1))) return (local10 == 1);    // $A0AD
    *(byte*)(fp - 15) = *(byte*)((active_record + 20));    // $A0B7
    local11 = local10;    // $A0BB
    local7 = local10;    // $A0BC
    local10 = ((unsigned)local10 / (unsigned)local9);    // $A0C1
    phi_val_a108 = 0;    // $A0C3
    while (((unsigned)local8 < (unsigned)*(byte*)&local5)) {    // $A108
        if (select_flags[local8]) {    // $A0CC
        *(word*)(fp - 13) = *(word*)(((local8 << 1) + 0x7A0F));    // $A0D6
        local10 = (((unsigned)local11 < (unsigned)(local10 << 1)) ? local11 : local10);    // $A0E6
        *(byte*)(fp - 11) = calc_support_amount(*(word*)(fp - 13), local10);    // $A0EE
        local11 = (local11 - local10);    // $A0F5
        }
L_A106:
        add_byte_capped((active_record + 20), *(byte*)(fp - 11), 100);    // $A102
        phi_val_a108 = (local8 + 1);    // $A107
        local8 = phi_val_a108;    // $A108
    }
    if (attempt_persuade((((unsigned)*(byte*)((active_record + 20)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 31, 3, 1)) goto L_A13E;    // $A130
    *(byte*)((active_record + 20)) = *(byte*)(fp - 15);    // $A13C
    return *(byte*)(fp - 15);    // $A13D
L_A13E:
    mark_selected_acted(*(byte*)&local5);    // $A142
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - local7);    // $A14F
    draw_banner2();    // $A150
    if (((unsigned)*(byte*)((active_record + 20)) > (unsigned)*(byte*)(fp - 15))) {    // $A15F
    draw_fmt_mode1(msg_the_value_of_land_is);    // $A165
    draw_value_cancel(*(byte*)((active_record + 20)));    // $A170
    } else {
    }
L_A17A:
    draw_success_msg();    // $A177
    redraw_flags = (redraw_flags | 15);    // $A180
    return redraw_flags;    // $A183
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A184
// $A184 cmd_improve_support
// (body @ $A189)

word cmd_improve_support(void) {
    if (!(*(word*)((active_record + 8)))) return draw_command_msg(24);    // $A18E
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A19D
    execute_improve_support();    // $A1A1
    return enter_province_screen(active_record, 0);    // $A1AC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A1AD
// $A1AD execute_flood_control
// (body @ $A1B2)

word execute_flood_control(void) {
    *(byte*)&local5 = collect_officers(active_record, 1);    // $A1C1
    select_mode = 1;    // $A1C5
    local9 = officer_select_screen(0, *(byte*)&local5, 5, 1, 0, *(byte*)&local5, 255);    // $A1E2
    if (!(local9)) return local9;    // $A1E4
    local11 = min16((local9 * 100), *(word*)((active_record + 8)));    // $A1F7
    draw_banner2();    // $A1F8
    local10 = set_cursor_clamped_cbe0(mem_B8BE, 1, local11);    // $A204
    if (((local10 == 1))) return (local10 == 1);    // $A209
    *(byte*)(fp - 15) = *(byte*)((active_record + 22));    // $A213
    local11 = local10;    // $A217
    local7 = local10;    // $A218
    local10 = ((unsigned)local10 / (unsigned)local9);    // $A21D
    phi_val_a264 = 0;    // $A21F
    while (((unsigned)local8 < (unsigned)*(byte*)&local5)) {    // $A264
        if (select_flags[local8]) {    // $A228
        *(word*)(fp - 13) = *(word*)(((local8 << 1) + 0x7A0F));    // $A232
        local10 = (((unsigned)local11 < (unsigned)(local10 << 1)) ? local11 : local10);    // $A242
        *(byte*)(fp - 11) = calc_flood_amount(*(word*)(fp - 13), local10);    // $A24A
        local11 = (local11 - local10);    // $A251
        }
L_A262:
        add_byte_capped((active_record + 22), *(byte*)(fp - 11), 100);    // $A25E
        phi_val_a264 = (local8 + 1);    // $A263
        local8 = phi_val_a264;    // $A264
    }
    if (attempt_persuade((((unsigned)*(byte*)((active_record + 22)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 33, 4, 1)) goto L_A29A;    // $A28C
    *(byte*)((active_record + 22)) = *(byte*)(fp - 15);    // $A298
    return *(byte*)(fp - 15);    // $A299
L_A29A:
    mark_selected_acted(*(byte*)&local5);    // $A29E
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - local7);    // $A2AB
    draw_banner2();    // $A2AC
    if (((unsigned)*(byte*)((active_record + 22)) > (unsigned)*(byte*)(fp - 15))) {    // $A2BB
    draw_fmt_mode1(msg_flood_control);    // $A2C1
    draw_value_cancel(*(byte*)((active_record + 22)));    // $A2CC
    } else {
    }
L_A2D6:
    draw_success_msg();    // $A2D3
    redraw_flags = (redraw_flags | 15);    // $A2DC
    return redraw_flags;    // $A2DF
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A2E0
// $A2E0 cmd_flood_control
// (body @ $A2E5)

word cmd_flood_control(void) {
    if (!(*(word*)((active_record + 8)))) return draw_command_msg(24);    // $A2EA
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A2F9
    execute_flood_control();    // $A2FD
    return enter_province_screen(active_record, 0);    // $A308
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A309
// $A309 officer_train_weapons
// (body @ $A30E)

word officer_train_weapons(word arg1) {
    select_mode = -128;    // $A310
    *(word*)(fp - 3) = select_one_officer(1, *(byte*)&arg1, 0, 0, 22);    // $A327
    phi_ret_a38a = *(word*)(fp - 3);    // $A32B
    if (phi_ret_a38a) {    // $A32B
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((*(word*)((active_ruler + 4)) + 4)) > (unsigned)(*(byte*)((*(word*)(fp - 3) + 4)) + 1));    // $A33D
    if (!(attempt_persuade((*(byte*)(fp - 1) ? 0 : 1), 35, 5, 0))) return attempt_persuade((*(byte*)(fp - 1) ? 0 : 1), 35, 5, 0);    // $A354
    mark_acted(*(word*)((active_record + 2)));    // $A35E
    draw_banner2();    // $A362
    if (*(byte*)(fp - 1)) {    // $A368
    *(byte*)((*(word*)(fp - 3) + 4)) = (*(byte*)((*(word*)(fp - 3) + 4)) + 1);    // $A371
    draw_fmt_mode1_c69d(msg_s_intellect_has_risen, draw_entity_name(*(word*)(fp - 3), 0));    // $A37D
    phi_ret_a38a = sfx_cancel();    // $A384
    } else {
    phi_ret_a38a = draw_success_msg();    // $A387
    }
L_A38A:
    return phi_ret_a38a;    // $A38A
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A38B
// $A38B apply_train_result
// (body @ $A390)

word apply_train_result(word arg1, word arg2) {
    draw_banner2();    // $A390
    add_byte_capped((arg1 + 8), *(byte*)&arg2, 100);    // $A39C
    if (((unsigned)*(byte*)&arg2 > (unsigned)0)) {    // $A3A5
    draw_fmt_mode1_c69d(msg_s_loyalty, draw_entity_name(arg1, 0));    // $A3B2
    draw_value_cancel(*(byte*)((arg1 + 8)));    // $A3BA
    } else {
    draw_fmt_mode1_c69d(msg_s_loyalty_did_not_change, draw_entity_name(arg1, 0));    // $A3CB
    }
L_A3D2:
    sfx_confirm();    // $A3CF
    redraw_flags = (redraw_flags | 15);    // $A3D8
    return redraw_flags;    // $A3DB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A3DC
// $A3DC officer_train_skill_free
// (body @ $A3E1)

word officer_train_skill_free(word arg1) {
    select_mode = -128;    // $A3E3
    local11 = select_one_officer(5, *(byte*)&arg1, 0, 0, 23);    // $A3FA
    phi_ret_a43e = local11;    // $A3FC
    if (phi_ret_a43e) {    // $A3FC
    *(byte*)(fp - 3) = calc_develop_effect(local11, 0);    // $A405
    if ((attempt_persuade((((unsigned)*(byte*)(fp - 3) <= (unsigned)0) ? 0 : 1), 37, 6, 1))) return attempt_persuade((((unsigned)*(byte*)(fp - 3) > (unsigned)0) ? 0 : 1), 37, 6, 1);    // $A41E
    mark_acted(*(word*)((active_record + 2)));    // $A428
    *(byte*)((active_record + 23)) = (*(byte*)((active_record + 23)) - 1);    // $A434
    phi_ret_a43e = apply_train_result(local11, *(byte*)(fp - 3));    // $A43A
    }
L_A43E:
    return phi_ret_a43e;    // $A43E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A43F
// $A43F officer_train_skill_paid
// (body @ $A444)

word officer_train_skill_paid(word arg1) {
    select_mode = -128;    // $A446
    local10 = select_one_officer(5, *(byte*)&arg1, 0, 0, 24);    // $A45D
    phi_ret_a4c2 = local10;    // $A45F
    if (phi_ret_a4c2) {    // $A45F
    draw_banner2();    // $A462
    local11 = set_cursor_clamped_cbe0(msg_give_how_much_gold, 1, min16(100, *(word*)((active_record + 8))));    // $A47A
    phi_ret_a4c2 = (local11 != 1);    // $A47F
    if (phi_ret_a4c2) {    // $A47F
    *(byte*)(fp - 5) = calc_develop_effect(local10, local11);    // $A488
    if ((attempt_persuade((((unsigned)*(byte*)(fp - 5) <= (unsigned)0) ? 0 : 1), 37, 7, 1))) return attempt_persuade((((unsigned)*(byte*)(fp - 5) > (unsigned)0) ? 0 : 1), 37, 7, 1);    // $A4A1
    mark_acted(*(word*)((active_record + 2)));    // $A4AB
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - local11);    // $A4B8
    phi_ret_a4c2 = apply_train_result(local10, *(byte*)(fp - 5));    // $A4BE
    }
    }
L_A4C2:
    return phi_ret_a4c2;    // $A4C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A4C3
// $A4C3 prompt_train_type
// (body @ $A4C8)

word prompt_train_type(void) {
L_A4C8:
    draw_banner2();    // $A4C8
    local11 = menu_grid_select(msg_1_gold_3_writings_2, 3, 7, 22, 8, 1, 2, 1);    // $A4DA
    switch (local11) {    // $A4DC
        case 65535: goto L_A4ED;    // $A4DC
        case 0: goto L_A52B;    // $A4DC
        case 1: goto L_A4F1;    // $A4DC
        case 2: goto L_A522;    // $A4DC
        case 3: goto L_A501;    // $A4DC
        default: goto L_A52B;    // $A4DC
    }    // $A4DC
L_A4ED:
    return 255;    // $A4F0
L_A4F1:
    if (*(word*)((active_record + 8))) goto L_A52B;    // $A4F6
    phi_a51b_0 = 2;    // $A4FA
    goto L_A51B;    // $A4FA
L_A4FD:
    phi_a51b_0 = 14;    // $A4FE
    goto L_A51B;    // $A4FE
L_A501:
    if (!(*(word*)((active_ruler + 4)))) goto L_A519;    // $A506
    if (list_contains(*(word*)((active_ruler + 4)), active_record)) goto L_A52B;    // $A516
L_A519:
    phi_a51b_0 = 25;    // $A519
L_A51B:
    draw_command_msg(phi_a51b_0);    // $A51B
    goto L_A4C8;    // $A51F
L_A522:
    if (!(*(byte*)((active_record + 23)))) goto L_A4FD;    // $A528
L_A52B:
    return local11;    // $A52C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A52D
// $A52D cmd_train_martial
// (body @ $A532)

word cmd_train_martial(void) {
    if (!(pred_active_undammed(*(word*)((active_record + 2))))) return draw_command_msg(1);    // $A53C
    *(byte*)(fp - 3) = collect_officers(active_record, 5);    // $A554
    if (!(collect_officers(active_record, 5))) return draw_command_msg(22);    // $A557
    switch (prompt_train_type()) {    // $A564
    case 1:
    case 255:
    default:
L_A581:
        officer_train_skill_paid(*(byte*)(fp - 3));    // $A57D
        return enter_province_screen(active_record, 0);    // $A589
    case 2:
        officer_train_skill_free(*(byte*)(fp - 3));    // $A58E
        goto L_A581;    // $A592
    case 3:
        officer_train_weapons(*(byte*)(fp - 3));    // $A599
        goto L_A581;    // $A59D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A5A0
// $A5A0 execute_commerce
// (body @ $A5A5)

word execute_commerce(void) {
    if (!(*(word*)((active_record + 10)))) return draw_command_msg(26);    // $A5AA
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A5B9
    *(byte*)&local5 = collect_officers(active_record, 1);    // $A5CC
    select_mode = 1;    // $A5D0
    local8 = officer_select_screen(0, *(byte*)&local5, 6, 3, 0, *(byte*)&local5, 255);    // $A5ED
    if (!(local8)) return local8;    // $A5EF
    local10 = min16((local8 * 100), *(word*)((active_record + 10)));    // $A602
    draw_banner2();    // $A603
    local9 = set_cursor_clamped_cbe0(msg_give_how_much_rice, 1, local10);    // $A60F
    if (((local9 == 1))) return (local9 == 1);    // $A614
    *(byte*)(fp - 15) = *(byte*)((active_record + 21));    // $A61E
    local10 = local9;    // $A622
    local6 = local9;    // $A623
    local9 = ((unsigned)local9 / (unsigned)local8);    // $A628
    phi_val_a674 = 0;    // $A62A
    while (((unsigned)local7 < (unsigned)*(byte*)&local5)) {    // $A674
        if (select_flags[local7]) {    // $A633
        local11 = *(word*)(((local7 << 1) + 0x7A0F));    // $A63D
        local9 = (((unsigned)local10 < (unsigned)(local9 << 1)) ? local10 : local9);    // $A64C
        *(byte*)(fp - 13) = calc_market_yield(local11, local9);    // $A65A
        local10 = (local10 - local9);    // $A661
        }
L_A672:
        add_byte_capped((active_record + 21), *(byte*)(fp - 13), 100);    // $A66E
        phi_val_a674 = (local7 + 1);    // $A673
        local7 = phi_val_a674;    // $A674
    }
    if (attempt_persuade((((unsigned)*(byte*)((active_record + 21)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 39, 8, 1)) goto L_A6AA;    // $A69C
    *(byte*)((active_record + 21)) = *(byte*)(fp - 15);    // $A6A8
    return *(byte*)(fp - 15);    // $A6A9
L_A6AA:
    mark_selected_acted(*(byte*)&local5);    // $A6AE
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) - local6);    // $A6BB
    draw_banner2();    // $A6BC
    if (((unsigned)*(byte*)((active_record + 21)) > (unsigned)*(byte*)(fp - 15))) {    // $A6CB
    draw_fmt_mode1(msg_people_s_loyalty);    // $A6D1
    draw_value_cancel(*(byte*)((active_record + 21)));    // $A6DC
    } else {
    draw_fmt_mode1(msg_people_s_loyalty_did_not);    // $A6E6
    }
L_A6ED:
    sfx_confirm();    // $A6EA
    redraw_flags = (redraw_flags | 15);    // $A6F3
    return enter_province_screen(active_record, 0);    // $A6FE
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A6FF
// $A6FF execute_build_levee
// (body @ $A704)

word execute_build_levee(void) {
    draw_banner2();    // $A704
    draw_fmt_mode1(msg_impose_special_tax);    // $A70A
    phi_ret_a7e2 = read_button_p0_cc69();    // $A711
    if (phi_ret_a7e2) {    // $A711
    mark_acted(*(word*)((active_record + 2)));    // $A71A
    *(byte*)(fp - 1) = ((*(byte*)((active_ruler + 6)) + *(byte*)((active_record + 21))) + max16(((unsigned)isqrt(*(word*)((active_record + 12))) / (unsigned)10), 7));    // $A741
    *(word*)(fp - 3) = mul_div((vm_rng_mod(0x0385) + 100), *(byte*)(fp - 1), 200);    // $A759
    add_word_capped((active_record + 8), *(word*)(fp - 3), 0x7530);    // $A765
    *(word*)(fp - 5) = mul_div((vm_rng_mod(0x01C3) + 50), *(byte*)(fp - 1), 200);    // $A77E
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) + *(word*)(fp - 5));    // $A78A
    if (((unsigned)*(word*)((active_record + 10)) > (unsigned)0x7530)) {    // $A794
    *(word*)((active_record + 10)) = 0x7530;    // $A79F
    }
L_A7A0:
    sub_byte_floored((active_record + 21), 10);    // $A7A7
    sub_byte_floored((active_ruler + 6), 5);    // $A7B1
    draw_banner2();    // $A7B5
    draw_fmt_mode1_c69d(msg_we_collected_gold_and_rice, *(word*)(fp - 3), *(word*)(fp - 5));    // $A7BF
    sfx_cancel();    // $A7C3
    *(byte*)((active_record + 17)) = (*(byte*)((active_record + 17)) | 4);    // $A7D0
    redraw_flags = (redraw_flags | 15);    // $A7D7
    phi_ret_a7e2 = enter_province_screen(active_record, 0);    // $A7DE
    }
L_A7E2:
    return phi_ret_a7e2;    // $A7E2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A7E3
// $A7E3 cmd_build_levee
// (body @ $A7E8)

word cmd_build_levee(void) {
    if ((!((((unsigned)cur_month / (unsigned)3) != 2)))) return draw_command_msg(27);    // $A7EF
    if (!(!((*(byte*)((active_record + 17)) & 4)))) return draw_command_msg(28);    // $A801
    if (!(pred_active_undammed(*(word*)((active_record + 2))))) return draw_command_msg(1);    // $A815
    return execute_build_levee();    // $A821
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A822
// $A822 cmd_gift_gold_to_officer
// (body @ $A827)

word cmd_gift_gold_to_officer(word arg1) {
    if (((arg1->field_14 == 0x2710))) return draw_command_msg(29);    // $A82E
    if (!(*(word*)((active_record + 8)))) return draw_command_msg(2);    // $A83D
    draw_banner2();    // $A846
    local11 = set_cursor_clamped_cbe0(msg_buy_how_many_100s_of, 1, min16(*(word*)((active_record + 8)), (100 - ((unsigned)arg1->field_14 / (unsigned)100))));    // $A868
    if (((local11 == 1))) return (local11 == 1);    // $A86D
    mark_acted(arg1);    // $A872
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - local11);    // $A87F
    add_word_capped((arg1 + 14), (local11 * 100), 0x2710);    // $A88B
    draw_banner2();    // $A88F
    draw_fmt_mode1_c69d(msg_s_weapons_now_and_arms, draw_entity_name(arg1, 0), ((unsigned)arg1->field_14 / (unsigned)100), calc_loyalty_pct_div(arg1));    // $A8A9
    sfx_cancel();    // $A8AD
    redraw_flags = (redraw_flags | 15);    // $A8B6
    return redraw_flags;    // $A8B9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A8BA
// $A8BA cmd_buy_soldier_capacity
// (body @ $A8BF)

word cmd_buy_soldier_capacity(word arg1) {
    *(byte*)(fp - 1) = min16((100 - *(byte*)((active_record + 23))), ((unsigned)*(word*)((active_record + 8)) / (unsigned)100));    // $A8D8
    if (!(*(byte*)(fp - 1))) return draw_command_msg(30);    // $A8DE
    draw_banner2();    // $A8E8
    *(word*)(fp - 3) = set_cursor_clamped_cbe0(msg_buy_how_many_horses, 1, *(byte*)(fp - 1));    // $A8F7
    phi_ret_a93f = (*(word*)(fp - 3) != 1);    // $A8FE
    if (phi_ret_a93f) {    // $A8FE
    mark_acted(arg1);    // $A902
    *(byte*)((active_record + 23)) = (*(byte*)((active_record + 23)) + *(word*)(fp - 3));    // $A912
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - (*(word*)(fp - 3) * 100));    // $A921
    draw_banner2();    // $A922
    draw_fmt_mode1_c69d(msg_your_horses_now_number, *(byte*)((active_record + 23)));    // $A92F
    sfx_cancel();    // $A933
    redraw_flags = (redraw_flags | 15);    // $A93C
    phi_ret_a93f = redraw_flags;    // $A93C
    }
L_A93F:
    return phi_ret_a93f;    // $A93F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A940
// $A940 draw_gold_food_result
// (body @ $A945)

word draw_gold_food_result(void) {
    draw_banner2();    // $A945
    draw_fmt_mode1_c69d(msg_gold_now_rice_now, *(word*)((active_record + 8)), *(word*)((active_record + 10)));    // $A957
    sfx_cancel();    // $A95B
    redraw_flags = (redraw_flags | 15);    // $A964
    return redraw_flags;    // $A967
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A968
// $A968 cmd_buy_food
// (body @ $A96D)

word cmd_buy_food(word arg1) {
    *(word*)(fp - 3) = scale_pct(*(word*)((active_record + 8)), *(byte*)((active_record + 24)));    // $A97E
    *(word*)(fp - 7) = (0x7530 - *(word*)((active_record + 10)));    // $A98B
    if (((unsigned)*(word*)(fp - 3) > (unsigned)*(word*)(fp - 7))) {    // $A992
    *(word*)(fp - 3) = *(word*)(fp - 7);    // $A997
    }
L_A999:
    if (!(*(word*)(fp - 3))) return draw_command_msg(31);    // $A99B
    draw_banner2();    // $A9A5
    draw_fmt_mode1(msg_buy_how_much_rice);    // $A9AB
    *(word*)(fp - 5) = prompt_number_input(1, *(word*)(fp - 3));    // $A9B6
    if ((!((*(word*)(fp - 5) != 1)))) return (*(word*)(fp - 5) == 1);    // $A9BD
    mark_acted(arg1);    // $A9C2
    apply_develop_town(*(word*)(fp - 5));    // $A9C8
    return draw_gold_food_result();    // $A9CF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A9D0
// $A9D0 cmd_sell_food
// (body @ $A9D5)

word cmd_sell_food(word arg1) {
    local11 = scale_pct((0x7530 - *(word*)((active_record + 8))), *(byte*)((active_record + 24)));    // $A9EC
    if (((unsigned)local11 > (unsigned)*(word*)((active_record + 10)))) {    // $A9F6
    local11 = *(word*)((active_record + 10));    // $A9FE
    }
L_A9FF:
    if (!(local11)) return draw_command_msg(32);    // $AA00
    draw_banner2();    // $AA0A
    draw_fmt_mode1(msg_sell_how_much_rice);    // $AA10
    local10 = prompt_number_input(1, local11);    // $AA1A
    if (((local10 == 1))) return (local10 == 1);    // $AA1F
    mark_acted(arg1);    // $AA24
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + mul_div(local10, 100, *(byte*)((active_record + 24))));    // $AA3F
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) - local10);    // $AA49
    return draw_gold_food_result();    // $AA4D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AA4E
// $AA4E draw_officer_detail
// (body @ $AA53)

word draw_officer_detail(word arg1, word arg2) {
    call_in_bank(2, 240, 0xAF60);    // $AA5A
    local10 = get_province_owner(arg1);    // $AA63
    *(byte*)(fp - 5) = list_position_status(arg2);    // $AA69
    draw_face_or_icon(3, 13, get_entity_namefield_word(arg2, 1));    // $AA7C
    if ((*(byte*)(fp - 5) != 3)) {    // $AA85
    }
L_AA9E:
    draw_icon_2x2(8, 12, *(byte*)((*(byte*)(fp - 5) + 0xBACB)));    // $AA9A
    set_cursor_clamped(11, 12);    // $AAA0
    draw_fmt(0xBAFF, *(word*)(((*(byte*)(fp - 5) << 1) + 0xBAD0)));    // $AAB1
    set_cursor_clamped(11, 13);    // $AAB7
    draw_fmt(0xBB02, draw_entity_name(arg2, 0));    // $AAC5
    set_cursor_clamped(8, 14);    // $AACB
    read_button_p0(0xBB05);    // $AAD2
    switch (*(byte*)(fp - 5)) {    // $AAD9
    case 0:
        read_button_p0(msg_marriage);    // $AAE9
        set_cursor_clamped(10, 15);    // $AAEF
        if ((*(byte*)((local10 + 33)) == 255)) {    // $AAFB
        phi_push_ab16 = 0xBB14;    // $AB01
        } else {
        phi_push_ab16 = draw_entity_name(*(word*)(((*(byte*)((local10 + 33)) * 34) + 0x71D4)), 0);    // $AB12
        }
L_AB16:
        phi_ab21_0 = 0xBB19;    // $AB1E
L_AB21:
        draw_fmt(0xBB11, phi_push_ab16);    // $AB1A
L_AB25:
        read_button_p0(phi_ab21_0);    // $AB21
        read_button_p0(0xBB43);    // $AB28
        set_cursor_clamped(9, 16);    // $AB2F
        draw_fmt(msg_lylty_arms_skill_soldr, calc_loyalty_pct_div(arg2), *(byte*)((arg2 + 16)), arg2->troops);    // $AB45
        set_cursor_clamped(15, 16);    // $AB4C
        if (!((!(*(byte*)(fp - 5)) || (*(byte*)(fp - 5) == 4)))) goto L_ABA8;    // $AB5B
        read_button_p0(0xBB6C);    // $AB61
        goto L_ABB3;    // $AB65
    case 4:
        phi_ab21_0 = 0xBB28;    // $AB72
        read_button_p0(msg_free_general);    // $AB6B
        goto L_AB21;    // $AB72
    default:
        local11 = *(word*)(local10);    // $AB77
        draw_fmt(0xBB2A, draw_entity_name(local11, 0));    // $AB82
        set_cursor_clamped(9, 15);    // $AB88
        read_button_p0(msg_follower);    // $AB8F
        set_cursor_clamped(19, 15);    // $AB96
        draw_fmt(msg_serv, *(byte*)((arg2 + 9)));    // $ABA1
        goto L_AB25;    // $ABA5
    }
L_ABA8:
L_ABB3:
    draw_fmt(0xBB70, *(byte*)((arg2 + 8)));    // $ABAF
    read_button_p0(0xBB74);    // $ABB6
    set_cursor_clamped(19, 16);    // $ABBE
    draw_fmt(msg_intel_war_charm_age, *(byte*)((arg2 + 4)), *(byte*)((arg2 + 5)), *(byte*)((arg2 + 6)), ((cur_year - get_entity_namefield_b847(arg2, 1)) + 1));    // $ABDF
    return read_button_p0(0xBBA0);    // $ABEA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $ABEB
// $ABEB cmd_view_officer
// (body @ $ABF0)

word cmd_view_officer(word arg1) {
    *(byte*)(fp - 1) = collect_officers(arg1, 3);    // $ABFD
    if (!(*(byte*)(fp - 1))) return *(byte*)(fp - 1);    // $AC03
L_AC10:
    vram_buffer_alloc(2, 11, 28, 10);    // $AC0C
    officer_select_keep = 1;    // $AC11
    select_mode = 0;    // $AC15
    *(word*)(fp - 3) = select_one_officer(0, *(byte*)(fp - 1), 0, 0, 31);    // $AC2C
    fade_out_palette(0, 16);    // $AC31
    clear_render_state();    // $AC35
    set_screen_enable(0);    // $AC39
    vram_buffer_free(0, 0, 32, 30);    // $AC43
    if (*(word*)(fp - 3)) goto L_AC5D;    // $AC49
    vram_buffer_free(2, 11, 28, 10);    // $AC51
    return fade_in_palette(0, 16);    // $AC5C
L_AC5D:
    redraw_flags = 255;    // $AC60
    draw_officer_detail(arg1, *(word*)(fp - 3));    // $AC66
    draw_banner2();    // $AC6A
    fade_in_palette(0, 16);    // $AC70
    wait_button_release_then_press();    // $AC74
    goto L_AC10;    // $AC77
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AC7A
// $AC7A draw_list_columns
// (body @ $AC7F)

word draw_list_columns(word arg1) {
    begin_fullscreen();    // $AC86
    *(byte*)&local11 = ((unsigned)*(byte*)&arg1 >> 1);    // $AC8F
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)(6 - *(byte*)&local11))) {    // $ACCB
        cursor_x = *(byte*)((((*(byte*)&local11 * 6) + *(byte*)(fp - 1)) + 0xBBC8));    // $ACA6
        set_cursor_clamped(cursor_x, 3);    // $ACAD
        read_button_p0(*(word*)((((*(byte*)&arg1 * 12) + (*(byte*)(fp - 1) << 1)) + 0xBBA4)));    // $ACC3
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $ACCB
    }
    cursor_x = 2;    // $ACDF
    return 2;    // $ACE2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $ACE3
// $ACE3 wait_list_input
// (body @ $ACE8)

word wait_list_input(void) {
    set_cursor_clamped(5, 26);    // $ACEB
    read_button_p0(msg_b_end_other_more);    // $ACF2
    do {    // $ACF6
        local11 = read_button(0);    // $ACFB
    } while (!(read_button(0)));    // $ACFC
    return local11;    // $AD00
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AD01
// $AD01 list_ruler_provinces
// (body @ $AD06)

word list_ruler_provinces(void) {
    local10 = *(word*)((active_ruler + 2));    // $AD0B
    if (!(*(word*)((active_ruler + 2)))) return *(word*)((active_ruler + 2));    // $AD0C
    draw_list_columns(2);    // $AD11
    fade_in_palette(0, 16);    // $AD18
    *(byte*)(fp - 5) = 0;    // $AD1D
    *(byte*)(fp - 1) = 0;    // $AD21
L_AD24:
    *(byte*)&local11 = ((((unsigned)*(byte*)(fp - 1) % (unsigned)7) * 3) + 6);    // $AD2C
    vm_syscall(7, 2, *(byte*)&local11, 28, 2, 0, 0);    // $AD3A
    set_cursor_clamped(3, *(byte*)&local11);    // $AD43
    draw_fmt_mode1_c69d(0xBC4F, (record_to_province_index(local10) + 1), ((*(byte*)((local10 + 16)) & 4) ? 42 : 32));    // $AD62
    set_cursor_clamped(6, *(byte*)&local11);    // $AD6B
    if (is_field15_set(local10)) {    // $AD74
    read_button_p0(msg_now_in);    // $AD7A
    set_cursor_clamped(7, (*(byte*)&local11 + 1));    // $AD84
    read_button_p0(msg_battle);    // $AD8B
    } else {
    draw_fmt(0xBC63, draw_entity_name(*(word*)((local10 + 2)), 2));    // $AD9F
    set_cursor_clamped(7, (*(byte*)&local11 + 1));    // $ADA9
    draw_fmt(0xBC68, draw_entity_name(*(word*)((local10 + 2)), 3));    // $ADBA
    set_cursor_clamped(15, *(byte*)&local11);    // $ADC3
    draw_fmt(0xBC6D, *(word*)((local10 + 8)), *(byte*)((local10 + 21)));    // $ADD3
    set_cursor_clamped(15, (*(byte*)&local11 + 1));    // $ADDD
    }
L_ADFB:
    draw_fmt(0xBC7B, *(word*)((local10 + 10)), province_total_troops(local10), list_count(*(word*)((local10 + 2))));    // $ADF7
    local10 = *(word*)(local10);    // $ADFD
    if (local10) goto L_AE2B;    // $ADFE
    *(byte*)(fp - 5) = 1;    // $AE02
    if (!(((unsigned)24 > (unsigned)*(byte*)&local11))) goto L_AE37;    // $AE0D
    vm_syscall(7, 2, (*(byte*)&local11 + 3), 28, (24 - *(byte*)&local11), 0, 0);    // $AE24
    goto L_AE37;    // $AE28
L_AE2B:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AE2F
    if (((unsigned)*(byte*)(fp - 1) % (unsigned)7)) goto L_AD24;    // $AE34
L_AE37:
    *(word*)(fp - 7) = wait_list_input();    // $AE3A
    if (*(byte*)(fp - 5)) goto L_AE49;    // $AE3F
    if (!((*(word*)(fp - 7) == 2))) goto L_AD24;    // $AE46
L_AE49:
    return end_fullscreen();    // $AE54
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AE55
// $AE55 list_province_officers
// (body @ $AE5A)

word list_province_officers(word arg1, word arg2) {
    *(byte*)&local11 = collect_officers(arg1, 3);    // $AE67
    if (!(collect_officers(arg1, 3))) return collect_officers(arg1, 3);    // $AE6A
    draw_list_columns(*(byte*)&arg2);    // $AE72
    fade_in_palette(0, 16);    // $AE79
    local5 = get_province_owner(arg1);    // $AE82
    local7 = (local5 ? *(word*)(local5) : 0);    // $AE8D
    local6 = 0x7A0F;    // $AE91
    local8 = *(word*)(local6);    // $AE94
    *(byte*)(fp - 15) = 0;    // $AE96
    *(byte*)(fp - 1) = 0;    // $AE9A
L_AE9D:
    *(byte*)(fp - 3) = ((((unsigned)*(byte*)(fp - 1) % (unsigned)10) << 1) + 5);    // $AEA4
    *(byte*)&local10 = list_position_status(local8);    // $AEAC
    if ((*(byte*)&local10 != 3)) {    // $AEB4
    draw_icon_2x2(3, *(byte*)(fp - 3), *(byte*)((*(byte*)&local10 + 0xBACB)));    // $AECC
    } else {
    }
L_AEE1:
    vm_syscall(7, 3, *(byte*)(fp - 3), 2, 2, 0, 0);    // $AEDD
    set_text_color_clamp3((is_field3_lonib_zero(local8) ? 0 : 1));    // $AEEF
    set_cursor_clamped(7, *(byte*)(fp - 3));    // $AEF8
    draw_fmt(0xBC87, draw_entity_name(local8, 2));    // $AF06
    set_cursor_clamped(8, (*(byte*)(fp - 3) + 1));    // $AF10
    draw_fmt(0xBC8C, draw_entity_name(local8, 3));    // $AF1E
    set_text_color_clamp3(0);    // $AF23
    set_cursor_clamped(15, *(byte*)(fp - 3));    // $AF2C
    if ((local8 == local7)) goto L_AF40;    // $AF33
    if ((list_position_status(local8) == 4)) {    // $AF3D
L_AF40:
    draw_fmt_mode1(0xBC91);    // $AF43
    } else {
    }
L_AF60:
    draw_fmt_mode1_c69d(0xBC95, *(byte*)((*(byte*)&arg2 ? (local8 + 9) : (local8 + 8))));    // $AF5C
    if (*(byte*)&arg2) goto L_AF78;    // $AF63
    phi_af8a_0 = 0xBC99;    // $AF75
    phi_af8a_1 = *(byte*)((local8 + 4));    // $AF75
    phi_af8a_2 = *(byte*)((local8 + 5));    // $AF75
    phi_af8a_3 = *(byte*)((local8 + 6));    // $AF75
    goto L_AF8A;    // $AF75
L_AF78:
    phi_af8a_0 = 0xBCA6;    // $AF87
    phi_af8a_1 = *(byte*)((local8 + 16));    // $AF87
    phi_af8a_2 = calc_loyalty_pct_div(local8);    // $AF87
    phi_af8a_3 = *(word*)((local8 + 12));    // $AF87
L_AF8A:
    draw_fmt_mode1_c69d(phi_af8a_0, phi_af8a_1, phi_af8a_2, phi_af8a_3);    // $AF8A
    local6 = (local6 + 2);    // $AF90
    local8 = *(word*)(local6);    // $AF92
    if (*(word*)(local6)) goto L_AFC0;    // $AF93
    *(byte*)(fp - 15) = 1;    // $AF97
    if (!(((unsigned)23 > (unsigned)*(byte*)(fp - 3)))) goto L_AFCC;    // $AFA2
    vm_syscall(7, 3, (*(byte*)(fp - 3) + 2), 28, (23 - *(byte*)(fp - 3)), 0, 0);    // $AFB9
    goto L_AFCC;    // $AFBD
L_AFC0:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AFC4
    if (((unsigned)*(byte*)(fp - 1) % (unsigned)10)) goto L_AE9D;    // $AFC9
L_AFCC:
    local9 = wait_list_input();    // $AFCF
    if (*(byte*)(fp - 15)) goto L_AFDC;    // $AFD3
    if ((local9 != 2)) goto L_AE9D;    // $AFD9
L_AFDC:
    return end_fullscreen();    // $AFE7
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AFE8
// $AFE8 officer_in_province
// (body @ $AFED)

word officer_in_province(word arg1, word arg2) {
    phi_val_affd = (arg2->list_next + 2);    // $AFF1
    while (local11) {    // $AFFD
        if (((arg1 == local11))) return 1;    // $AFF7
        phi_val_affd = local11;    // $AFFC
        local11 = *(word*)(phi_val_affd);    // $AFFE
    }
    phi_val_b011 = (arg2 + 4);    // $B005
    while (local11) {    // $B011
        if (((arg1 == local11))) return 1;    // $B00B
        phi_val_b011 = local11;    // $B010
        local11 = *(word*)(phi_val_b011);    // $B012
    }
    return local11;    // $B017
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B018
// $B018 draw_province_info_panel
// (body @ $B01D)

word draw_province_info_panel(word arg1) {
    local10 = 0x7BF5;    // $B020
    local9 = 0x7C19;    // $B024
    call_in_bank(2, 240, 0xB1F5);    // $B02C
    set_cursor_clamped(2, 9);    // $B032
    draw_fmt(msg_r_5s_zhou, draw_record_icon(arg1, 0), (record_to_province_index(arg1) + 1));    // $B047
    draw_face_or_icon(9, 5, get_entity_namefield_word(*(word*)((local10 + 4)), 1));    // $B05E
    set_cursor_clamped(14, 5);    // $B064
    draw_fmt(msg_ruler);    // $B06B
    set_cursor_clamped(15, 6);    // $B071
    local11 = *(word*)(get_province_owner(arg1));    // $B07C
    draw_fmt(0xBCCA, draw_entity_name(*(word*)(get_province_owner(arg1)), 2));    // $B086
    set_cursor_clamped(15, 7);    // $B08C
    local11 = *(word*)(get_province_owner(arg1));    // $B097
    draw_fmt(0xBCCF, draw_entity_name(*(word*)(get_province_owner(arg1)), 3));    // $B0A1
    set_cursor_clamped(14, 8);    // $B0A7
    draw_fmt(msg_governor);    // $B0AE
    set_cursor_clamped(15, 9);    // $B0B4
    local11 = *(word*)(get_province_owner(arg1));    // $B0BF
    draw_fmt(0xBCDD, draw_entity_name(*(word*)(get_province_owner(arg1)), 2));    // $B0C9
    set_cursor_clamped(15, 10);    // $B0CF
    local11 = *(word*)(get_province_owner(arg1));    // $B0DA
    draw_fmt(0xBCE2, draw_entity_name(*(word*)(get_province_owner(arg1)), 3));    // $B0E4
    local11 = *(word*)((get_province_owner(arg1) + 4));    // $B0EF
    phi_ret_b134 = *(word*)((get_province_owner(arg1) + 4));    // $B0F0
    if (phi_ret_b134) {    // $B0F0
    phi_ret_b134 = officer_in_province(local11, local10);    // $B0F9
    if (phi_ret_b134) {    // $B0F9
    set_cursor_clamped(22, 5);    // $B0FF
    draw_fmt(msg_advisor);    // $B106
    set_cursor_clamped(23, 6);    // $B10D
    draw_fmt(0xBCEF, draw_entity_name(local11, 2));    // $B11B
    set_cursor_clamped(23, 7);    // $B122
    phi_ret_b134 = draw_fmt(0xBCF4, draw_entity_name(local11, 3));    // $B130
    }
    }
L_B134:
    return phi_ret_b134;    // $B134
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B135
// $B135 show_province_info
// (body @ $B13A)

word show_province_info(word arg1) {
    load_officer_to_workbuf(arg1);    // $B142
    clear_render_state();    // $B146
    draw_province_info_panel(arg1);    // $B14A
    return call_in_bank(2, 240, 0xAFE2);    // $B159
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B15A
// $B15A select_inspect_officer
// (body @ $B15F)

word select_inspect_officer(void) {
    if (!(!(run_domestic_command(0)))) return 0;    // $B164
    reset_turn_counters();    // $B169
    officer_select_keep = 1;    // $B16D
    select_mode = 1;    // $B171
    local11 = select_one_officer(0, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 32);    // $B194
    begin_screen_transition();    // $B195
    clear_render_state();    // $B198
    if (!(local11)) return 0;    // $B19C
    mark_acted(local11);    // $B1A2
    return 1;    // $B1A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B1A8
// $B1A8 draw_info_box
// (body @ $B1AD)

word draw_info_box(word arg1, word arg2, word arg3) {
    if (*(byte*)&arg1) {    // $B1B0
    phi_ret_b1da = draw_confirm_box(*(byte*)&arg3);    // $B1BB
    } else {
    phi_ret_b1da = draw_labeled_box(((*(byte*)&arg2 * 7) + 2), 3, (*(byte*)&arg2 + 7), *(byte*)&arg3);    // $B1D6
    }
L_B1DA:
    return phi_ret_b1da;    // $B1DA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B1DB
// $B1DB browse_provinces_loop
// (body @ $B1E0)

word browse_provinces_loop(void) {
L_B1E0:
    local10 = 0x73F4;    // $B1E3
    local8 = 0;    // $B1E5
    goto L_B1FD;    // $B1E6
L_B1E9:
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 64);    // $B1F2
    local8 = (local8 + 1);    // $B1F5
    local10 = (local10 + 25);    // $B1FA
L_B1FD:
    if (((unsigned)local8 < (unsigned)41)) goto L_B1E9;    // $B201
    redraw_map_w1();    // $B204
    draw_banner2();    // $B207
    draw_fmt_mode1(msg_which_province);    // $B20D
    local11 = select_province_on_map(1);    // $B21D
    if (((local11 == 1))) return (local11 == 1);    // $B222
    local11 = (local11 - 1);    // $B228
    local10 = province_index_to_ptr(local11);    // $B22E
    if (*(byte*)((local11 + 0x7D05))) goto L_B24C;    // $B235
    if (!(select_inspect_officer(local10))) return select_inspect_officer(local10);    // $B23D
    *(byte*)((local11 + 0x7D05)) = 1;    // $B248
    goto L_B253;    // $B249
L_B24C:
L_B253:
    fade_out_palette(0, 16);    // $B24F
    reset_turn_counters();    // $B253
    *(byte*)(fp - 5) = is_field15_set(local10);    // $B25B
    if (is_field15_set(local10)) {    // $B25E
    show_province_info(local10);    // $B262
    } else {
    screen_mode = 241;    // $B26C
    clear_render_state();    // $B26F
    call_in_bank(2, 240, 0xB23B);    // $B279
    enter_province_screen(local10, 1);    // $B27F
    if (is_d8ba_zero(local10)) goto L_B2DF;    // $B288
    if (!(is_province_flag_set(get_province_owner(local10)))) goto L_B2DF;    // $B295
    if (!(same_d8ba(active_record, local10))) goto L_B2DF;    // $B2A0
    if (!(is_field16_bit2(local10))) goto L_B2DF;    // $B2A8
    set_cursor_clamped(2, 7);    // $B2AD
    draw_fmt(0xBD5E, *(word*)((((*(byte*)((local10 + 16)) & 3) << 1) + 0xBCF9)));    // $B2C1
    set_cursor_clamped(2, 8);    // $B2C7
    }
L_B2DF:
    draw_fmt(0xBD66, *(word*)((((*(byte*)((local10 + 16)) & 3) << 1) + 0xBD01)));    // $B2DB
    draw_info_box(1, 255, 1);    // $B2E4
    local8 = 0;    // $B2E9
L_B2EA:
    draw_info_box(0, local8, 1);    // $B2ED
    local8 = (local8 + 1);    // $B2F3
    if (((unsigned)local8 < (unsigned)4)) goto L_B2EA;    // $B2F7
    fade_in_palette(0, 16);    // $B2FD
    if (!(*(byte*)(fp - 5))) goto L_B318;    // $B304
    draw_banner2();    // $B307
    draw_fmt_mode1(msg_view_another_province);    // $B30D
    if (read_button_p0_cc69()) goto L_B1E0;    // $B314
    return read_button_p0_cc69();    // $B317
L_B318:
    draw_banner2();    // $B318
    *(byte*)&local7 = 0;    // $B31C
    *(byte*)(fp - 9) = 0;    // $B31F
L_B323:
    *(byte*)&local9 = 1;    // $B323
L_B326:
    if (!(*(byte*)&local9)) goto L_B1E0;    // $B329
    draw_info_box(*(byte*)(fp - 9), *(byte*)&local7, 0);    // $B335
    set_cursor_clamped(7, 21);    // $B33C
L_B347:
    draw_fmt_mode1(msg_view_what);    // $B343
    local8 = read_button(0);    // $B34C
    if (!(read_button(0))) goto L_B347;    // $B34D
L_B350:
    if (read_button(0)) goto L_B350;    // $B355
    draw_info_box(*(byte*)(fp - 9), *(byte*)&local7, 1);    // $B361
    switch (local8) {    // $B366
        case 1: goto L_B383;    // $B366
        case 2: goto L_B3BA;    // $B366
        case 16: goto L_B3D9;    // $B366
        case 32: goto L_B3E0;    // $B366
        case 64: goto L_B3E4;    // $B366
        case 128: goto L_B3FF;    // $B366
        default: goto L_B326;    // $B366
    }    // $B366
L_B383:
    if (!(!(*(byte*)(fp - 9)))) return *(byte*)(fp - 9);    // $B386
    switch (*(byte*)&local7) {    // $B38D
        case 1: goto L_B39E;    // $B38D
        case 2: goto L_B3A9;    // $B38D
        case 3: goto L_B3B2;    // $B38D
        default: goto L_B3B6;    // $B38D
    }    // $B38D
L_B39E:
    reset_turn_counters();    // $B39E
    cmd_view_officer(local10);    // $B3A2
    goto L_B326;    // $B3A6
L_B3A9:
L_B3AA:
    list_province_officers(local10, 0);    // $B3AB
    goto L_B326;    // $B3AF
L_B3B2:
    goto L_B3AA;    // $B3B3
L_B3B6:
    goto L_B323;    // $B3B7
L_B3BA:
    screen_mode = 241;    // $B3BD
    redraw_flags = 0;    // $B3C1
    redraw_map_w1();    // $B3C4
    draw_banner2();    // $B3C7
    blink_wait_selection();    // $B3CA
    enter_province_screen(local10, 0);    // $B3CF
    reset_turn_counters();    // $B3D3
    goto L_B326;    // $B3D6
L_B3D9:
L_B3DA:
    *(byte*)(fp - 9) = 0;    // $B3DA
    goto L_B326;    // $B3DD
L_B3E0:
    goto L_B3DA;    // $B3E1
L_B3E4:
    if (*(byte*)&local7) {    // $B3E7
    } else {
    goto L_B3F9;    // $B3F2
L_B3F5:
    }
L_B3F9:
    *(byte*)&local7 = (*(byte*)&local7 + 1);    // $B3F9
    goto L_B326;    // $B3FC
L_B3FF:
    if (((unsigned)*(byte*)&local7 < (unsigned)3)) goto L_B3F5;    // $B404
    goto L_B3F9;    // $B408
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B40B
// $B40B dispatch_info_command
// (body @ $B410)

word dispatch_info_command(word arg1) {
    switch (*(byte*)&arg1) {    // $B413
    case 0:
        browse_provinces_loop();    // $B424
        reset_turn_counters();    // $B427
        return enter_province_screen(active_record, 1);    // $B432
    case 1:
        return cmd_view_officer(active_record);    // $B43A
    case 2:
        return list_province_officers(active_record, 0);    // $B443
    case 3:
        return list_province_officers(active_record, 1);    // $B44C
    case 4:
    default:
        return list_ruler_provinces();    // $B450
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B451
// $B451 dispatch_command_b7
// (body @ $B456)

word dispatch_command_b7(void) {
    *(byte*)&local11 = ((unsigned)(cur_command & 240) >> 4);    // $B45F
    *(byte*)(fp - 1) = (cur_command & 15);    // $B467
    switch (*(byte*)&local11) {    // $B46D
    case 2:
        return cmd_train_martial();    // $B489
    case 0:
        local10 = 0;    // $B48B
        do {    // $B48C
            *(byte*)((local10 + 0x7D05)) = (same_d8ba(active_record, province_index_to_ptr(local10)) ? 1 : 0);    // $B4A7
            local10 = (local10 + 1);    // $B4AA
        } while (((unsigned)local10 < (unsigned)41));    // $B4AF
        return dispatch_info_command(*(byte*)(fp - 1));    // $B4BA
    case 4:
        return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBD90))))();    // $B4C5
    case 3:
        if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $B4CB
        if (!(is_officer_captive())) return draw_command_msg(33);    // $B4D2
        select_mode = 1;    // $B4DD
        local9 = select_one_officer(((*(byte*)(fp - 1) == 3) ? 6 : 0), call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 26);    // $B50D
        if (local9) {    // $B50F
        }
L_B51E:
        (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBD98))))(local9);    // $B51C
        return enter_province_screen(active_record, 0);    // $B526
    case 14:
        return ai_run_subject_province();    // $B52A
    default:
        return ai_run_subject_province();    // $B52B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B52C
// $B52C confirm_surrender_offer
// (body @ $B531)

word confirm_surrender_offer(void) {
    local11 = get_province_owner(work_record);    // $B538
    if (is_province_flag_set(local11)) {    // $B53E
    if (is_field16_bit2(work_record)) goto L_B5FD;    // $B548
    draw_banner2();    // $B54B
    draw_fmt_mode1_c69d(msg_master, draw_entity_name(*(word*)(local11), 0));    // $B55A
    draw_fmt_mode1_c69d(msg_s_army, draw_entity_name(active_lord, 0));    // $B56A
    draw_fmt_mode1_c69d(0xBDB7, (((unsigned)(work_record - 0x73F4) / (unsigned)25) + 1));    // $B57D
    wait_n_frames(90);    // $B583
    draw_banner2();    // $B587
    set_cursor_clamped(7, 22);    // $B58D
    draw_fmt(msg_we_estimate_that_s_army, draw_entity_name(active_lord, 0));    // $B59D
    draw_fmt(msg_has_brought_generals, transfer_officer_count);    // $B5A8
    draw_fmt(msg_soldiers_and_rice, transfer_troops, transfer_gold);    // $B5B5
    find_free_popup_pos((fp - 5), &local9);    // $B5C8
    open_window(*(byte*)(fp - 5), *(byte*)&local9, 4);    // $B5DC
    set_cursor_in_window(0, 0);    // $B5E2
    read_button_p0(msg_request_reinforce_ments);    // $B5E9
    if (read_button_p0_cc69()) {    // $B5F0
    close_all_windows();    // $B5F3
    return 1;    // $B5F7
    }
L_B5F8:
L_B5FB:
    close_all_windows();    // $B5F8
    return 0;    // $B5FC
    }
L_B5FD:
    local10 = province_total_troops(work_record);    // $B604
    if (!(((unsigned)((unsigned)transfer_troops / (unsigned)5) > (unsigned)((unsigned)local10 >> 2)))) goto L_B5FB;    // $B610
    if (!(((unsigned)local10 < (unsigned)((unsigned)*(word*)((work_record + 10)) >> 1)))) goto L_B5FB;    // $B61E
    return 1;    // $B622
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B623
// $B623 ai_offer_officer_to_lord
// (body @ $B628)

word ai_offer_officer_to_lord(word arg1, word arg2) {
    collect_provinces(0);    // $B630
    phi_val_b6ed = 0x7BBF;    // $B637
    while (*(word*)(local11)) {    // $B6ED
        if (is_province_bit_set(active_ruler, local10)) {    // $B642
        if ((local10 == arg1)) goto L_B6EB;    // $B648
        if (pred_debt_self(local10)) {    // $B650
        if (build_target_province_list(local10, (is_province_flag_set(local10) ? 0 : 1))) {    // $B666
        draw_banner2();    // $B669
        if (is_province_flag_set(local10)) goto L_B6A2;    // $B671
        draw_fmt(0xBE3B, draw_entity_name(active_lord, 0));    // $B680
        draw_fmt(msg_has_sent, draw_entity_name(arg2, 0));    // $B68E
L_B6A2:
        draw_fmt(msg_to_for_reinforcements_w, draw_entity_name(*(word*)(local10), 0));    // $B69E
        cmd_type = 5;    // $B6A3
        cmd_officer = arg2;    // $B6A7
        cmd_target = *(word*)((local10 + 2));    // $B6AD
        cmd_result = (roll_percent(score_develop_arms(local10, arg2)) ? 0 : 1);    // $B6C3
        unlink_record(active_record, arg2);    // $B6D1
        arg2->troops = (arg2->troops * 100);    // $B6DD
        *(word*)(arg2) = 0;    // $B6E0
        captured_commander = arg2;    // $B6E2
        mem_7C2B = 2;    // $B6E6
        return 1;    // $B6EA
        }
        }
        }
L_B6EB:
        phi_val_b6ed = (local11 + 2);    // $B6EC
        local11 = phi_val_b6ed;    // $B6ED
        local10 = *(word*)(local11);    // $B6F0
    }
    return 0;    // $B6F5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B6F6
// $B6F6 ai_choose_transport_officer
// (body @ $B6FB)

word ai_choose_transport_officer(void) {
    local11 = conquest_target_prov;    // $B6FE
    if (is_province_flag_set(active_ruler)) goto L_B70E;    // $B706
L_B70E:
    select_command_officer(3);    // $B70A
    local8 = 0x2711;    // $B711
    local9 = 0;    // $B713
    phi_val_b733 = *(word*)((active_record + 2));    // $B719
    while (local10) {    // $B733
        if (is_field3_lonib_zero(local10)) {    // $B721
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)local8)) {    // $B729
        local9 = local10;    // $B72D
        local8 = *(word*)((local10 + 12));    // $B731
        }
        }
L_B732:
        phi_val_b733 = local10;    // $B732
        local10 = *(word*)(phi_val_b733);    // $B734
    }
    if (local9) goto L_B74A;    // $B73A
    if (ai_recruit_flag) goto L_B748;    // $B740
L_B748:
    draw_command_msg(7);    // $B744
    return 0;    // $B749
L_B74A:
    if (!(ai_recruit_flag)) return cmd_transport(local11);    // $B74D
    return ai_offer_officer_to_lord(local11, local9);    // $B763
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B764
// $B764 ai_execute_strategy_target
// (body @ $B769)

word ai_execute_strategy_target(void) {
    local11 = ((*(byte*)((active_ruler + 30)) * 34) + 0x71D4);    // $B776
    *(byte*)((active_ruler + 30)) = 255;    // $B780
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 247);    // $B78C
    if (is_province_flag_set(local11)) {    // $B792
    draw_banner2();    // $B795
    draw_fmt_mode1_c69d(msg_master_be68, draw_entity_name(*(word*)(local11), 0));    // $B7A4
    draw_fmt_mode1_c69d(msg_our_ally, draw_entity_name(active_lord, 0));    // $B7B4
    }
L_B7C8:
    draw_fmt_mode1_c69d(msg_has_attacked_province_w, (record_to_province_index(work_record) + 1));    // $B7C4
    *(byte*)(fp - 3) = 0;    // $B7C9
    if (build_target_province_list(local11, 0)) goto L_B7E5;    // $B7D2
    if (is_province_flag_set(local11)) {    // $B7DA
    draw_command_msg(5);    // $B7DE
    goto L_B813;    // $B7E2
L_B7E5:
    if (!(is_province_flag_set(local11))) goto L_B804;    // $B7EA
    draw_banner2();    // $B7ED
    draw_fmt_mode1(msg_send_troops_as_promised);    // $B7F3
    if (read_button_p0_cc69()) {    // $B7FA
    phi_b808_0 = 0xADBC;    // $B801
    phi_b808_1 = local11;    // $B801
    goto L_B808;    // $B801
L_B804:
    phi_b808_0 = 0xACEE;    // $B805
    phi_b808_1 = local11;    // $B805
L_B808:
    *(byte*)(fp - 3) = call_in_bank(2, 226, phi_b808_0, phi_b808_1);    // $B810
    }
    }
L_B813:
    if (*(byte*)(fp - 3)) goto L_B829;    // $B816
    adjust_province_support(local11, -5);    // $B81C
L_B829:
    adjust_affinity(active_ruler, local11, 5);    // $B825
    return *(byte*)(fp - 3);    // $B82C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B82D
// $B82D ai_run_governor_turn
// (body @ $B832)

word ai_run_governor_turn(void) {
    local10 = get_province_owner(work_record);    // $B839
    local11 = active_ruler;    // $B83D
    local9 = active_record;    // $B841
    local8 = active_lord;    // $B845
    active_ruler = local10;    // $B847
    active_lord = *(word*)(local10);    // $B84C
    active_record = work_record;    // $B852
    if (ai_choose_transport_officer()) {    // $B858
    }
L_B866:
    run_command_march();    // $B862
    active_ruler = local11;    // $B867
    active_lord = local8;    // $B86B
    active_record = local9;    // $B86F
    return local9;    // $B872
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B873
// $B873 ai_run_subject_province
// (body @ $B878)

word ai_run_subject_province(void) {
    if (!((*(byte*)((active_ruler + 30)) != 255))) goto L_B89B;    // $B882
    if (!((*(byte*)((active_ruler + 31)) == record_to_province_index(work_record)))) goto L_B89B;    // $B895
L_B89B:
    ai_execute_strategy_target();    // $B898
    sel_cursor = work_record;    // $B89E
    if (!(confirm_surrender_offer())) goto L_B8AA;    // $B8A4
L_B8AA:
    ai_run_governor_turn();    // $B8A7
    sel_cursor = 0;    // $B8AB
    *(word*)((work_record + 8)) = 0;    // $B8B4
    *(word*)((work_record + 10)) = 0;    // $B8BB
    return 0;    // $B8BC
}
