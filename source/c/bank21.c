// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A003
// $A003 execute_develop_command
// (body @ $A008)

word execute_develop_command(word arg1) {
    officer_select_keep = 1;    // $A009
    select_mode = 1;    // $A00D
    *(byte*)(fp - 1) = officer_select_screen(0, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 4, 255, list_count(*(word*)((active_record + 2))), 255);    // $A03F
    if (!(*(byte*)(fp - 1))) return begin_screen_transition();    // $A045
    end_fullscreen();    // $A053
    draw_selection_cursors();    // $A057
    draw_banner2();    // $A05A
    develop_town_amt = set_cursor_clamped_cbe0(msg_take_how_much_gold, 0, calc_town_dev_cap(arg1));    // $A06B
    if (((develop_town_amt == 1))) return guarded_call_c958();    // $A074
    local10 = calc_flood_dev_cap(arg1);    // $A080
    draw_banner2();    // $A081
    develop_flood_amt = set_cursor_clamped_cbe0(msg_take_how_much_rice, 0, local10);    // $A08D
    if (((develop_flood_amt == 1))) return guarded_call_c958();    // $A096
    draw_banner2();    // $A09D
    *(byte*)&local11 = list_count(*(word*)((active_record + 2)));    // $A0AE
    if (!((list_count(*(word*)((active_record + 2))) == *(byte*)(fp - 1)))) goto L_A0C7;    // $A0B3
    draw_fmt_mode1(msg_abandon_this_province);    // $A0B9
    if (!(read_button_p0_cc69())) return guarded_call_c958();    // $A0C0
    march_step_count = 48;    // $A0C9
    march_sprite_mode = 0;    // $A0CD
    animate_army_march(active_record, arg1);    // $A0D4
    guarded_call_c958();    // $A0D8
    apply_multiprov_recruit(arg1, *(byte*)&local11);    // $A0E7
    return begin_screen_transition();    // $A0EE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A0EF
// $A0EF cmd_develop
// (body @ $A0F4)

word cmd_develop(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A0F9
    local9 = 0x73F4;    // $A100
    local10 = 0;    // $A102
    while (((unsigned)local10 < (unsigned)41)) {    // $A14E
        if (is_province_adjacent(active_record, local10)) {    // $A10F
        if (is_field15_set(local9)) goto L_A139;    // $A117
        if (is_d8ba_zero(local9)) goto L_A12D;    // $A11F
        if (!(same_d8ba(active_record, local9))) goto L_A139;    // $A12A
L_A12D:
        } else {
        }
L_A143:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $A143
        local10 = (local10 + 1);    // $A146
        local9 = (local9 + 25);    // $A14B
    }
    redraw_map_w1();    // $A155
    draw_banner2();    // $A158
    draw_fmt_mode1(msg_move_where);    // $A15E
    local11 = select_province_on_map(1);    // $A16E
    if (((local11 == 1))) return enter_province_screen(active_record, 0);    // $A173
    reset_turn_counters();    // $A17F
    local11 = (local11 - 1);    // $A184
    local9 = province_index_to_ptr(local11);    // $A18B
    map_sel_cursor = local9;    // $A18D
    execute_develop_command(province_index_to_ptr(local11));    // $A197
    map_sel_cursor = 0;    // $A19C
    if (is_field16_bit7(active_record)) {    // $A1A6
    phi_ret_a1b7 = redraw_map_w1();    // $A1AC
    } else {
    phi_ret_a1b7 = enter_province_screen(active_record, 1);    // $A1B3
    }
L_A1B7:
    return phi_ret_a1b7;    // $A1B7
    }
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A1B8
// $A1B8 execute_develop_dispatch
// (body @ $A1BD)

word execute_develop_dispatch(word arg1, word arg2) {
    if (!(prompt_develop_amounts(arg1))) return 1;    // $A1C9
    if (!((((unsigned)develop_town_amt > (unsigned)0) || ((unsigned)develop_flood_amt > (unsigned)0)))) goto L_A224;    // $A1DB
    draw_banner2();    // $A1DE
    draw_fmt_mode1(msg_send_goods);    // $A1E4
    if (!(read_button_p0_cc69())) goto L_A224;    // $A1EB
    mark_acted(arg2);    // $A1EF
    cmd_type = 12;    // $A1F4
    cmd_officer = arg2;    // $A1F8
    cmd_target = arg1;    // $A1FC
    deduct_develop_spend(active_record);    // $A202
    run_command_march();    // $A20D
    draw_recruit_result();    // $A218
    if (!(!(is_province_independent()))) return 0;    // $A21F
    return 1;    // $A225
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A226
// $A226 cmd_dispatch_officer
// (body @ $A22B)

word cmd_dispatch_officer(void) {
    local9 = 0x73F4;    // $A22E
    local10 = 0;    // $A230
    while (((unsigned)local10 < (unsigned)41)) {    // $A270
        if (is_d8ba_zero(local9)) goto L_A24F;    // $A239
        if ((local9 == active_record)) goto L_A24F;    // $A241
        if (same_d8ba(local9, active_record)) goto L_A25C;    // $A24C
L_A24F:
        goto L_A265;    // $A259
L_A25C:
L_A265:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $A265
        local10 = (local10 + 1);    // $A268
        local9 = (local9 + 25);    // $A26D
    }
    redraw_map_w1();    // $A277
    draw_banner2();    // $A27A
    draw_fmt_mode1(msg_send_where);    // $A280
    local11 = select_province_on_map(1);    // $A290
    if (((local11 == 1))) return 1;    // $A295
    officer_select_keep = 1;    // $A29B
    reset_turn_counters();    // $A29E
    local9 = province_index_to_ptr((local11 - 1));    // $A2A8
    select_mode = 1;    // $A2AA
    local8 = select_one_officer(2, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 0);    // $A2CC
    if (!(!(toggle_fullscreen(local8)))) return 1;    // $A2D2
    map_sel_cursor = local9;    // $A2D8
    draw_selection_cursors();    // $A2DB
    *(byte*)(fp - 9) = execute_develop_dispatch(local9, local8);    // $A2E4
    guarded_call_c958();    // $A2E7
    map_sel_cursor = 0;    // $A2EB
    return *(byte*)(fp - 9);    // $A2F1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A2F2
// $A2F2 cmd_aid_province
// (body @ $A2F7)

word cmd_aid_province(void) {
    if (!((*(word*)((active_record + 8)) || *(word*)((active_record + 10))))) goto L_A310;    // $A304
    if (*(word*)(*(word*)((active_ruler + 2)))) goto L_A316;    // $A30D
L_A310:
    return draw_command_msg(8);    // $A315
L_A316:
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A31B
    *(byte*)(fp - 1) = cmd_dispatch_officer();    // $A322
    if (*(byte*)(fp - 1)) {    // $A328
    phi_ret_a339 = enter_province_screen(active_record, 1);    // $A333
    } else {
    phi_ret_a339 = redraw_map_w1();    // $A336
    }
L_A339:
    return phi_ret_a339;    // $A339
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A33A
// $A33A finish_command
// (body @ $A33F)

word finish_command(void) {
    if (!(!(is_province_independent()))) return is_province_independent();    // $A342
    redraw_flags = (redraw_flags | 15);    // $A34C
    return enter_province_screen(active_record, 1);    // $A357
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A358
// $A358 ai_calc_aid_amount
// (body @ $A35D)

word ai_calc_aid_amount(word arg1) {
    local9 = 0;    // $A35E
    build_officer_skill_list(arg1);    // $A367
    phi_val_a397 = 0x7BE1;    // $A36E
    while (*(word*)(local10)) {    // $A397
        if (is_d8ba_zero(local11)) goto L_A395;    // $A376
        if (same_d8ba(local11, active_record)) {    // $A381
        if (is_field15_set(local11)) goto L_A395;    // $A389
        local9 = (local9 + province_total_troops(local11));    // $A394
        }
L_A395:
        phi_val_a397 = (local10 + 2);    // $A396
        local10 = phi_val_a397;    // $A397
        local11 = *(word*)(local10);    // $A39A
    }
    return min16(((4 - difficulty) * 0x01F4), ((unsigned)local9 / (unsigned)6));    // $A3B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A3B3
// $A3B3 ai_score_audience
// (body @ $A3B8)

word ai_score_audience(word arg1) {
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
    if (check_all_one_ruler()) goto L_A3ED;    // $A3E8
    return 0;    // $A3EC
L_A3ED:
    local7 = arg1->list_next;    // $A3F0
    if (!(*(word*)(arg1->list_next))) goto L_A3F7;    // $A3F2
    return 0;    // $A3F6
L_A3F7:
    build_officer_skill_list(arg1->list_next);    // $A402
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
    if (!(((unsigned)province_total_troops(local7) > (unsigned)ai_calc_aid_amount(local7)))) goto L_A432;    // $A42D
    return 0;    // $A431
L_A432:
    return ((100 - get_entity_namefield_byte(local10, 2)) + ((unsigned)*(byte*)((active_ruler + 6)) / (unsigned)3));    // $A447
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A448
// $A448 select_envoy_officer
// (body @ $A44D)

word select_envoy_officer(void) {
    officer_select_keep = 1;    // $A44E
    select_mode = 1;    // $A452
    return select_one_officer(3, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 10);    // $A474
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A475
// $A475 execute_audience
// (body @ $A47A)

word execute_audience(word arg1) {
    cmd_officer = select_envoy_officer();    // $A47D
    begin_screen_transition();    // $A480
    if (!(cmd_officer)) return cmd_officer;    // $A486
    mark_acted(cmd_officer);    // $A48D
    *(byte*)(fp - 1) = roll_percent(ai_score_audience(arg1));    // $A49B
    redraw_map_w1();    // $A49E
    if (!(attempt_persuade(*(byte*)(fp - 1), 15, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 15, 2, 0);    // $A4AC
    *(word*)(fp - 3) = draw_entity_name(*(word*)(arg1), 0);    // $A4B8
    cmd_type = 4;    // $A4BB
    diplo_target_ruler = arg1;    // $A4BF
    cmd_target = arg1->list_next;    // $A4C5
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A4D3
    run_command_march();    // $A4DD
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A4EC
    switch (cmd_result) {    // $A4F3
    case 0:
        strcpy(0x7D7A, 0xA86E);    // $A506
        strcat(0x7D7A, *(word*)(fp - 3));    // $A50F
        strcat(0x7D7A, 0xA87B);    // $A519
        draw_ruler_portrait_once();    // $A51D
        phi_ret_a523 = sfx_cancel();    // $A520
L_A523:
        return phi_ret_a523;    // $A523
    case 1:
        strcpy(0x7D7A, 0xA890);    // $A52A
        strcat(0x7D7A, *(word*)(fp - 3));    // $A533
        strcat(0x7D7A, 0xA892);    // $A53D
        draw_ruler_portrait_once();    // $A541
        phi_ret_a523 = sfx_confirm();    // $A547
        goto L_A523;    // $A547
    default:
        phi_ret_a523 = draw_war_result();    // $A555
        goto L_A523;    // $A555
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A558
// $A558 cmd_audience
// (body @ $A55D)

word cmd_audience(void) {
    local11 = select_target_province(0, 3, 0);    // $A56B
    if (!(local11)) return enter_province_screen(active_record, 1);    // $A56D
    if (is_province_flag_set(local11)) {    // $A57E
    enter_province_screen(active_record, 1);    // $A585
    return draw_command_msg(18);    // $A58F
    }
L_A590:
    if (!(!(run_domestic_command(1)))) return run_domestic_command(1);    // $A595
    begin_screen_transition();    // $A599
    execute_audience(local11);    // $A59D
    return finish_command();    // $A5A4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A5A5
// $A5A5 dispatch_player_command
// (body @ $A5AA)

word dispatch_player_command(void) {
    *(byte*)&local11 = ((unsigned)(cur_command & 240) >> 4);    // $A5B3
    *(byte*)(fp - 1) = (cur_command & 15);    // $A5BB
    switch (*(byte*)&local11) {    // $A5C1
    case 5:
L_A5D5:
    default:
        return (*(mem_A8B5))();    // $A5D6
    case 7:
        goto L_A5D5;    // $A5E0
    case 9:
        return options_menu();    // $A5E6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A5E7
// $A5E7 opt_toggle_sound
// (body @ $A5EC)

word opt_toggle_sound(void) {
    draw_banner2();    // $A5EC
    draw_fmt_mode1(msg_save_game);    // $A5F2
    if (read_button_p0_cc69()) {    // $A5F9
    option_flags = (option_flags | 32);    // $A603
    call_in_bank(2, 240, 0xB17A);    // $A60D
    option_flags = (option_flags & 223);    // $A619
    }
L_A61C:
    return opt_quit_game();    // $A61F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A620
// $A620 opt_quit_game
// (body @ $A625)

word opt_quit_game(void) {
    draw_banner2();    // $A625
    draw_fmt_mode1(msg_quit_game);    // $A62B
    if (!(read_button_p0_cc69())) return 0;    // $A632
    close_all_windows();    // $A637
    reset_turn_counters();    // $A63A
    redraw_map_w1();    // $A63D
    adjacency_table[record_to_ruler_index(active_ruler)] = 0;    // $A64D
    if (scan_records_for_flag()) {    // $A651
    draw_banner2();    // $A654
    draw_fmt_mode1(0xA8EE);    // $A65A
    if (read_button_p0_cc69()) goto L_A6A1;    // $A661
    clear_render_state();    // $A664
    reset_turn_counters();    // $A667
    palette_copy_to_shadow(12, 4, 0xA8E0);    // $A66F
    vm_syscall(8, 11, 11, 10, 6, 0xBD04, 0xBD40, 243);    // $A681
    vm_syscall(8, 9, 19, 14, 1, 0xA8BA, 0xA8C8, 245);    // $A694
    maybe_reset_audio();    // $A698
L_A69E:
    prg_ram_write_protect();    // $A69B
    goto L_A69E;    // $A69E
    }
L_A6A1:
    draw_banner2();    // $A6A1
    draw_fmt_mode1_c69d(msg_from_now_on_the_computer, draw_entity_name(active_lord, 0));    // $A6B0
    set_field16_bit7(active_record);    // $A6B7
    return 1;    // $A6BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A6BD
// $A6BD opt_toggle_events
// (body @ $A6C2)

word opt_toggle_events(void) {
    draw_banner2();    // $A6C2
    draw_fmt_mode1(msg_hex_war);    // $A6C8
    set_cursor_clamped(8, 24);    // $A6CF
    read_button_p0(msg_1_on_2_off);    // $A6D6
    local11 = menu_grid_select(0xA93C, 2, 7, 24, 5, 0, 1, 1);    // $A6E9
    switch (local11) {    // $A6EB
    case 1:
        phi_val_a6fe = (option_flags | 8);    // $A6FD
L_A6FE:
        option_flags = phi_val_a6fe;    // $A6FE
    default:
        return 0;    // $A702
    case 2:
        *(word*)(fp - 7) = 0x73F4;    // $A706
        local10 = 0;    // $A709
        *(byte*)(fp - 5) = 1;    // $A70B
        while (((unsigned)local10 < (unsigned)41)) {    // $A735
            if (is_field15_set(*(word*)(fp - 7))) {    // $A717
            *(byte*)(fp - 5) = 0;    // $A71B
            draw_banner2();    // $A71E
            return draw_fmt_mode1(0xA93D);    // $A728
            }
L_A729:
            local10 = (local10 + 1);    // $A72B
            *(word*)(fp - 7) = (*(word*)(fp - 7) + 25);    // $A731
        }
        phi_val_a6fe = (option_flags & 247);    // $A744
        goto L_A6FE;    // $A744
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A747
// $A747 opt_set_speed
// (body @ $A74C)

word opt_set_speed(void) {
    draw_banner2();    // $A74C
    local11 = set_cursor_clamped_cbe0(msg_change_to_what, 1, 10);    // $A758
    if ((local11 != 1)) {    // $A75D
    msg_speed = local11;    // $A761
    }
L_A764:
    return 0;    // $A765
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A766
// $A766 draw_options_panel
// (body @ $A76B)

word draw_options_panel(void) {
    if (open_window_count) goto L_A790;    // $A76E
    open_window(10, 10, 4);    // $A77B
    cursor_x = 12;    // $A780
    set_cursor_clamped(12, 11);    // $A785
L_A790:
    read_button_p0(msg_now_1_wait_2_hex);    // $A78C
    set_cursor_clamped(19, 13);    // $A793
    draw_fmt(0xA9A1, msg_speed);    // $A79E
    set_cursor_clamped(18, 15);    // $A7A5
    return draw_fmt(0xA9A5, ((option_flags & 8) ? 0xA9A8 : 0xA9AC));    // $A7C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $A7C3
// $A7C3 options_menu
// (body @ $A7C8)

word options_menu(void) {
    do {    // $A7C8
        draw_options_panel();    // $A7C8
        draw_banner2();    // $A7CB
        draw_fmt_mode1(msg_select_which);    // $A7D1
        local11 = menu_grid_select(0xA9C3, 3, 11, 13, 0, 2, 3, 1);    // $A7E3
        if ((local11 == 1)) break;    // $A7E8
    } while (!((*(*(word*)((((local11 - 1) << 1) + 0xA9B0))))()));    // $A7F4
L_A7F7:
    return close_all_windows();    // $A7FA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AA83
// $AA83 ai_find_recall_target
// (body @ $AA88)

word ai_find_recall_target(void) {
    build_officer_skill_list(active_record);    // $AA92
    phi_val_aaf5 = 0x7BE1;    // $AA99
    while (*(word*)(local11)) {    // $AAF5
        if (!(((*(byte*)((local10 + 15)) != 255) ? 1 : 0))) goto L_AAF3;    // $AAAB
        if (!(((get_province_owner(local10) == get_province_owner(active_record)) ? 1 : 0))) goto L_AAD4;    // $AAC5
        if (!((*(byte*)((local10 + 16)) & 32))) goto L_AAF3;    // $AACF
        return local10;    // $AAD3
L_AAD4:
        if (!((*(byte*)((local10 + 15)) == ((unsigned)(active_ruler - 0x71D4) / (unsigned)34)))) goto L_AAF3;    // $AAE4
        if (!(!((*(byte*)((local10 + 16)) & 64)))) return local10;    // $AAEE
        phi_val_aaf5 = (local11 + 2);    // $AAF4
        local11 = phi_val_aaf5;    // $AAF5
        local10 = *(word*)(local11);    // $AAF8
    }
    return 0;    // $AAFD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AAFE
// $AAFE ai_try_emergency_develop
// (body @ $AB03)

word ai_try_emergency_develop(void) {
    if (!(is_officer_captive())) return 0;    // $AB06
    local11 = max16(province_total_troops(active_record), 200);    // $AB1A
    local10 = ((unsigned)*(word*)((active_record + 10)) / (unsigned)(((unsigned)((get_entity_namefield_byte(active_lord, 1) + 50) * 3) / (unsigned)110) + 2));    // $AB33
    if (((unsigned)local10 < (unsigned)local11)) {    // $AB37
    local9 = min16(min16((local11 - local10), (0x7530 - *(word*)((active_record + 10)))), scale_pct(scale_pct(*(word*)((active_record + 8)), 60), *(byte*)((active_record + 24))));    // $AB6C
    if (((unsigned)local9 > (unsigned)((unsigned)local11 / (unsigned)5))) {    // $AB74
    mark_acted(ai_officer);    // $AB7A
    apply_develop_town(local9);    // $AB7F
    return sub_9DA0();    // $AB86
    }
    }
L_AB87:
    return 0;    // $AB88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AB89
// $AB89 ai_check_recall_target
// (body @ $AB8E)

word ai_check_recall_target(void) {
    if (!((*(byte*)((active_record + 19)) != 255))) goto L_AC24;    // $AB98
    local11 = ((*(byte*)((active_record + 19)) * 25) + 0x73F4);    // $ABA8
    if (!(!((get_province_owner(local11) ? 0 : 1)))) return 1;    // $ABB6
    if (!(((get_province_owner(local11) == get_province_owner(active_record)) ? 1 : 0))) goto L_ABF3;    // $ABD2
    if (!((!(0) || !((*(byte*)((local11 + 16)) & 32))))) goto L_AC24;    // $ABEE
    return 1;    // $ABF2
L_ABF3:
    if (!(((*(byte*)((local11 + 15)) != 255) ? 1 : 0))) goto L_AC24;    // $AC02
    if ((!(((*(byte*)((local11 + 15)) == ((unsigned)(active_ruler - 0x71D4) / (unsigned)34)) || !((*(byte*)((local11 + 16)) & 64)))))) return 1;    // $AC1F
    return 0;    // $AC25
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank21.asm sub $AD83
// $AD83 ai_try_persuade_or_appoint
// (body @ $AD88)

word ai_try_persuade_or_appoint(word arg1, word arg2) {
    if (is_province_bit_set(arg1, active_ruler)) {    // $AD90
    *(byte*)((active_ruler + 8)) = 255;    // $AD9B
    return 0;    // $AD9D
    }
L_AD9E:
    if (!(pred_debt_self(arg1))) return 0;    // $ADA3
    *(byte*)(fp - 1) = *(byte*)(((record_to_ruler_index(active_ruler) + arg1) + 14));    // $ADB3
    if ((!((record_to_ruler_index(arg1) != *(byte*)((active_ruler + 9)))))) return 0;    // $ADC3
    if (!(*(byte*)&arg2)) goto L_AEB2;    // $ADCB
    if (!(((unsigned)*(byte*)(fp - 1) > (unsigned)70))) goto L_AEB2;    // $ADD4
    if (!((*(byte*)((active_ruler + 33)) == 255))) goto L_AEB2;    // $ADE1
    if ((*(byte*)((active_ruler + 7)) & 2)) goto L_AEB2;    // $ADEB
    cmd_type = 2;    // $ADEF
    phi_push_adfa = score_persuade(arg1, ai_officer);    // $ADF6
L_ADFA:
    if (!(((unsigned)vm_rng_mod(100) < (unsigned)phi_push_adfa))) goto L_AE70;    // $AE03
    phi_val_ae07 = 1;    // $AE06
L_AE07:
    if (phi_val_ae07) goto L_AEAE;    // $AE07
    phi_val_ae0b = 1;    // $AE0A
L_AE0B:
    cmd_result = phi_val_ae0b;    // $AE0B
    mark_acted(ai_officer);    // $AE11
    cmd_officer = ai_officer;    // $AE18
    cmd_target = arg1->list_next;    // $AE1E
    run_command_march();    // $AE28
    if ((cmd_type == 3)) {    // $AE31
    if ((ai_cmd_result == 2)) goto L_AE5C;    // $AE39
    if ((ai_cmd_result == 3)) goto L_AE5C;    // $AE41
    if (((unsigned)ai_cmd_result < (unsigned)2)) {    // $AE49
    if ((cmd_result == 1)) goto L_AE5C;    // $AE51
    if ((cmd_result == 3)) {    // $AE59
L_AE5C:
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + develop_town_amt);    // $AE67
    }
    }
    }
L_AE68:
    if (!(is_province_independent())) goto L_AECA;    // $AE6B
    return 1;    // $AE6F
L_AE70:
    phi_val_ae07 = 0;    // $AE71
    goto L_AE07;    // $AE71
L_AE74:
    if (!(((unsigned)*(word*)((active_record + 8)) > (unsigned)0x012C))) goto L_AEBB;    // $AE7D
    cmd_type = 3;    // $AE81
    develop_town_amt = min16(0x03E8, (vm_rng_mod((*(word*)((active_record + 8)) - 200)) + 100));    // $AE9B
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - develop_town_amt);    // $AEA9
    develop_flood_amt = 0;    // $AEAB
L_AEAE:
    phi_val_ae0b = 0;    // $AEAF
    goto L_AE0B;    // $AEAF
L_AEB2:
    if (((unsigned)*(byte*)(fp - 1) > (unsigned)60)) goto L_AE74;    // $AEB8
L_AEBB:
    cmd_type = 0;    // $AEBC
    phi_push_adfa = score_appoint(arg1, ai_officer);    // $AEC7
    goto L_ADFA;    // $AEC7
L_AECA:
    return sub_9DA0();    // $AECD
}
