// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A003
// $A003 close_and_reenter
// (body @ $A008)

word close_and_reenter(void) {
    close_all_windows();    // $A008
    return enter_province_screen(active_record, 1);    // $A013
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A014
// $A014 all_officers_max_support
// (body @ $A019)

word all_officers_max_support(void) {
    phi_val_a02d = (active_record + 2);    // $A01D
    while (local11) {    // $A02D
        if ((!((*(byte*)((local11 + 16)) == 100)))) return 0;    // $A027
        phi_val_a02d = local11;    // $A02C
        local11 = *(word*)(phi_val_a02d);    // $A02E
    }
    return 1;    // $A034
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A035
// $A035 cmd_train_troops
// (body @ $A03A)

word cmd_train_troops(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A03F
    *(byte*)(fp - 5) = collect_officers(active_record, 1);    // $A052
    select_mode = 1;    // $A056
    local11 = officer_select_screen(0, *(byte*)(fp - 5), 7, 2, 0, *(byte*)(fp - 5), 255);    // $A073
    if (!(local11)) return local11;    // $A075
    if ((all_officers_max_support() || !(*(byte*)&local9))) {    // $A085
    phi_push_a08d = 1;    // $A089
    } else {
    phi_push_a08d = 0;    // $A08C
    }
L_A08D:
    if (!(attempt_persuade(phi_push_a08d, 9, 0, 1))) return attempt_persuade(phi_push_a08d, 9, 0, 1);    // $A092
    local10 = 0;    // $A097
    *(byte*)&local9 = 0;    // $A099
    while (((unsigned)local10 < (unsigned)*(byte*)(fp - 5))) {    // $A0C4
        if (select_flags[local10]) {    // $A0A5
        local8 = *(word*)(((local10 << 1) + 0x7A0F));    // $A0AF
        mark_acted(local8);    // $A0B1
        if (calc_conscript_amount(local8)) {    // $A0BA
        *(byte*)&local9 = 1;    // $A0BE
        }
        }
L_A0C1:
        local10 = (local10 + 1);    // $A0C3
    }
    local10 = 0;    // $A0CF
    *(byte*)&local9 = 0;    // $A0D1
    while (((unsigned)local10 < (unsigned)*(byte*)(fp - 5))) {    // $A0FE
        if (select_flags[local10]) {    // $A0DD
        local8 = *(word*)(((local10 << 1) + 0x7A0F));    // $A0E7
        if (apply_conscription(local8)) {    // $A0F4
        *(byte*)&local9 = 1;    // $A0F8
        }
        }
L_A0FB:
        local10 = (local10 + 1);    // $A0FD
    }
    draw_banner2();    // $A108
    if (*(byte*)&local9) {    // $A10E
    draw_fmt_mode1(msg_skill_has_improved);    // $A114
    phi_ret_a128 = sfx_cancel();    // $A11B
    } else {
    draw_fmt_mode1(msg_skill_did_not_improve);    // $A121
    phi_ret_a128 = sfx_confirm();    // $A125
    }
L_A128:
    return phi_ret_a128;    // $A128
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A129
// $A129 prompt_distribute_gold
// (body @ $A12E)

word prompt_distribute_gold(void) {
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A137
    if (input_amount) {    // $A13E
    set_cursor_clamped(3, 24);    // $A144
    }
L_A152:
    draw_fmt(msg_send_home_soldiers, input_amount);    // $A14E
    set_cursor_clamped(3, 25);    // $A155
    if (prompt_msg_confirm()) {    // $A15C
    add_word_capped((active_record + 12), input_amount, 0x7530);    // $A16A
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A177
    return 1;    // $A17C
    }
L_A17D:
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A186
    return 0;    // $A18B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A18C
// $A18C reward_officers_screen
// (body @ $A191)

word reward_officers_screen(void) {
    local4 = 0;    // $A192
    mem_7D04 = 0;    // $A194
    *(byte*)&local11 = collect_officers(active_record, 1);    // $A1A6
    *(byte*)(fp - 3) = (((unsigned)collect_officers(active_record, 1) > (unsigned)8) ? 0 : 1);    // $A1B3
    clear_selection_flags();    // $A1BD
    roster_scroll = 0;    // $A1C2
    begin_fullscreen();    // $A1CC
    draw_command_panel();    // $A1D7
    fade_in_palette(0, 16);    // $A1DE
    *(byte*)&local10 = draw_officer_roster_page(1, 4, 0);    // $A1F0
    *(byte*)(fp - 13) = cmd_conscript();    // $A1F6
    if (cmd_conscript()) goto L_A20A;    // $A1F9
L_A20A:
    draw_officer_roster_page(1, 4, 0);    // $A206
    vm_syscall(7, 3, 23, 26, 3, 0, 0);    // $A213
    *(byte*)(fp - 1) = 1;    // $A218
    local6 = 7;    // $A21C
    while (1) {    // $A21D
L_A21D:
        *(byte*)&local5 = 0;    // $A21E
        set_cursor_clamped(3, 23);    // $A224
        draw_fmt(msg_remaining_soldiers, input_amount);    // $A22E
        set_cursor_clamped(3, 25);    // $A235
        read_button_p0(0xB86E);    // $A23C
        local8 = (*(byte*)&local10 & 7);    // $A245
        local8 = (local8 ? local8 : 8);    // $A24F
        local7 = list_scroll_select(local8, &local6, 3, 7, 2);    // $A263
        switch (local7) {    // $A265
            case 65535: goto L_A276;    // $A265
            case 16384: goto L_A28B;    // $A265
            case 32768: goto L_A2B4;    // $A265
            default: goto L_A296;    // $A265
        }    // $A265
L_A276:
        if (!(prompt_distribute_gold())) continue;    // $A279
        end_fullscreen();    // $A283
        return *(byte*)(fp - 13);    // $A28A
L_A28B:
        local7 = (((unsigned)(local6 + -7) >> 1) + 1);    // $A291
        *(byte*)&local5 = 1;    // $A293
L_A296:
        *(byte*)(fp - 13) = 0;    // $A297
        local9 = ((*(byte*)(fp - 1) + local7) + -2);    // $A2A1
L_A2B4:
        switch (command_menu_nav(&local4)) {    // $A2C3
            case 2: goto L_A2D4;    // $A2C3
            case 1: goto L_A2E9;    // $A2C3
            case 0: goto L_A317;    // $A2C3
            default: goto L_A21D;    // $A2C3
        }    // $A2C3
L_A2D4:
        if (!(prompt_distribute_gold())) continue;    // $A2D7
        end_fullscreen();    // $A2E1
        return *(byte*)(fp - 13);    // $A2E8
L_A2E9:
        select_mode = 1;    // $A2EA
L_A300:
        draw_roster_count_header((local4 + 1), *(byte*)&local11, 1);    // $A2FC
        *(byte*)&local10 = draw_officer_roster_page(*(byte*)(fp - 1), 4, 0);    // $A311
        continue;    // $A314
L_A317:
        if (*(byte*)(fp - 3)) continue;    // $A31A
        if (*(word*)(((*(byte*)&local10 << 1) + 0x7A0F))) goto L_A32D;    // $A326
        goto L_A331;    // $A32A
L_A32D:
L_A331:
        *(byte*)(fp - 1) = (*(byte*)&local10 + 1);    // $A331
        goto L_A300;    // $A334
        adjust_officer_loyalty_ui(*(word*)(((local9 << 1) + 0x7A0F)), (((unsigned)input_amount >= (unsigned)100) ? (*(byte*)&local10 + 1) : input_amount), *(byte*)&local5);    // $A34A
        draw_officer_roster_row(local9, 4, 0);    // $A358
        vm_syscall(7, 3, 25, 26, 1, 0, 0);    // $A365
        continue;    // $A369
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A36C
// $A36C cmd_reward
// (body @ $A371)

word cmd_reward(void) {
    if (!(province_total_troops(active_record))) return province_total_troops(active_record);    // $A378
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A381
    officer_select_keep = 1;    // $A386
    select_mode = 1;    // $A38A
    local11 = select_one_officer(0, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 2);    // $A3AC
    if (local11) {    // $A3AE
    begin_screen_transition();    // $A3B1
    input_amount = 0;    // $A3B5
    officer_select_keep = 1;    // $A3B9
    if (reward_officers_screen()) goto L_A3C7;    // $A3BF
L_A3C7:
    mark_acted(local11);    // $A3C3
    begin_screen_transition();    // $A3C7
    } else {
    }
L_A3D8:
    end_fullscreen();    // $A3D4
    return enter_province_screen(active_record, 1);    // $A3E0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A3E1
// $A3E1 restore_officers_loyalty
// (body @ $A3E6)

word restore_officers_loyalty(void) {
    phi_val_a410 = (active_record + 2);    // $A3EA
    while (local11) {    // $A410
        *(byte*)((local11 + 16)) = weighted_avg(*(byte*)((local11 + 16)), *(word*)((local11 + 12)), 0, (100 - *(word*)((local11 + 12))));    // $A408
        *(word*)((local11 + 12)) = 100;    // $A40E
        phi_val_a410 = local11;    // $A40F
        local11 = *(word*)(phi_val_a410);    // $A411
    }
    return local11;    // $A416
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A417
// $A417 execute_sell
// (body @ $A41C)

word execute_sell(word arg1) {
    select_mode = 1;    // $A41D
    local10 = select_one_officer(0, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 3);    // $A43F
    if (!(local10)) return local10;    // $A441
    draw_banner2();    // $A445
    local11 = set_cursor_clamped_cbe0(msg_hire_how_many_100s_of, 1, arg1);    // $A451
    if (((local11 == 1))) return (local11 == 1);    // $A456
    mark_acted(local10);    // $A45B
    apply_market_sale(local11);    // $A467
    if ((list_count(*(word*)((active_record + 2))) == 1)) {    // $A477
    *(byte*)((local10 + 16)) = weighted_avg(*(byte*)((local10 + 16)), *(word*)((local10 + 12)), 0, local11);    // $A48D
    phi_ret_a4b0 = add_word_capped((local10 + 12), local11, 100);    // $A498
    } else {
    if (!(((unsigned)sum_troop_deficit() <= (unsigned)local11))) goto L_A4A9;    // $A4A0
    phi_ret_a4b0 = restore_officers_loyalty();    // $A4A6
    goto L_A4B0;    // $A4A6
L_A4A9:
    input_amount = local11;    // $A4AA
    phi_ret_a4b0 = reward_officers_screen();    // $A4AD
    }
L_A4B0:
    return phi_ret_a4b0;    // $A4B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A4B1
// $A4B1 cmd_market
// (body @ $A4B6)

word cmd_market(void) {
    if ((!(((unsigned)*(word*)((active_record + 8)) >= (unsigned)10)))) return draw_command_msg(2);    // $A4BD
    if ((!(((unsigned)*(word*)((active_record + 10)) >= (unsigned)1)))) return draw_command_msg(9);    // $A4CD
    local11 = calc_market_sell_amount();    // $A4E1
    if (!(calc_market_sell_amount())) return draw_command_msg(10);    // $A4E2
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A4F0
    execute_sell(local11);    // $A4F5
    redraw_flags = (redraw_flags | 15);    // $A4FF
    return enter_province_screen(active_record, 0);    // $A50A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A50B
// $A50B draw_march_group_panel
// (body @ $A510)

word draw_march_group_panel(void) {
    local10 = 0x7D52;    // $A513
    open_window(6, 6, 0);    // $A51E
    transfer_troops = 0;    // $A523
    *(byte*)(fp - 1) = 0;    // $A527
    *(byte*)&local11 = 0;    // $A52B
L_A52E:
    local9 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F));    // $A537
    if (*(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F))) goto L_A5D1;    // $A538
    *(word*)(local10) = 0;    // $A53D
    set_cursor_in_window(12, 0);    // $A540
    read_button_p0(msg_attack);    // $A547
    set_cursor_in_window(13, 1);    // $A54D
    draw_fmt(msg_prov, (record_to_province_index(work_record) + 1));    // $A55D
    set_cursor_in_window(12, 2);    // $A563
    read_button_p0(msg_ruler);    // $A56A
    set_cursor_in_window(13, 3);    // $A570
    draw_fmt(0xB8C3, draw_entity_name(*(word*)(get_province_owner(work_record)), 2));    // $A586
    set_cursor_in_window(13, 4);    // $A58C
    draw_fmt(0xB8C8, draw_entity_name(*(word*)(get_province_owner(work_record)), 3));    // $A5A2
    set_cursor_in_window(12, 5);    // $A5A8
    read_button_p0(msg_our);    // $A5AF
    set_cursor_in_window(12, 6);    // $A5B5
    read_button_p0(msg_soldiers);    // $A5BC
    set_cursor_in_window(13, 7);    // $A5C2
    return draw_fmt(0xB8DA, transfer_troops);    // $A5D0
L_A5D1:
    if (*(byte*)((*(byte*)(fp - 1) + 0x7926))) {    // $A5D9
    *(word*)(local10) = local9;    // $A5DE
    transfer_troops = (transfer_troops + *(word*)((local9 + 12)));    // $A5E7
    set_cursor_in_window(3, (*(byte*)&local11 << 1));    // $A5F0
    draw_fmt(0xB89B, draw_entity_name(local9, 2));    // $A5FE
    set_cursor_in_window(1, ((*(byte*)&local11 << 1) + 1));    // $A609
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A618
    draw_fmt(0xB8A0, *(byte*)&local11, draw_entity_name(local9, 3));    // $A61F
    local10 = (local10 + 2);    // $A625
    }
L_A626:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A62A
    goto L_A52E;    // $A62D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A630
// $A630 setup_troop_transfer
// (body @ $A635)

word setup_troop_transfer(word arg1) {
    officer_select_keep = 1;    // $A636
    select_mode = 1;    // $A63A
    transfer_officer_count = officer_select_screen(0, call_in_bank(2, 224, 0xBB75, active_record, 1), 0, 4, 255, *(byte*)&arg1, 255);    // $A665
    if (transfer_officer_count) goto L_A67B;    // $A66B
    begin_screen_transition();    // $A66E
    enter_province_screen(active_record, 1);    // $A675
    return 0;    // $A67A
L_A67B:
    end_fullscreen();    // $A682
    mem_7D6A = list_count(*(word*)((active_record + 2)));    // $A690
    draw_march_group_panel();    // $A693
    if ((mem_7D50 || (select_flags || (transfer_officer_count == 1)))) {    // $A6A7
    phi_val_a6db = 0;    // $A6AB
    } else {
    draw_banner2();    // $A6AE
    draw_fmt_mode1(msg_who_will_command);    // $A6B4
    local10 = menu_grid_select(0xB8F1, transfer_officer_count, 7, 8, 0, 2, transfer_officer_count, 1);    // $A6CC
    if ((local10 != 1)) goto L_A6D9;    // $A6D1
    close_and_reenter();    // $A6D4
    return 0;    // $A6D8
L_A6D9:
    phi_val_a6db = (local10 - 1);    // $A6DA
    }
L_A6DB:
    mem_7D68 = phi_val_a6db;    // $A6DB
    if (mem_7D50) goto L_A6F5;    // $A6E1
    set_cursor_in_window(1, (mem_7D68 << 1));    // $A6EA
L_A6F5:
    read_button_p0(0xB8F2);    // $A6F1
    draw_banner2();    // $A6F5
    draw_fmt_mode1(msg_bring_how_much_gold);    // $A6FB
    transfer_extra = set_cursor_clamped_cbe0(msg_gold, 0, *(word*)((active_record + 8)));    // $A70D
    if ((transfer_extra == 1)) {    // $A716
    close_and_reenter();    // $A719
    return 0;    // $A71D
    }
L_A71E:
    set_cursor_in_window(12, 8);    // $A720
    draw_fmt(0xB90E, transfer_extra);    // $A72A
    local11 = ((unsigned)((max16(((unsigned)(transfer_troops * 100) / (unsigned)30), 1) * 30) + 99) / (unsigned)100);    // $A745
    draw_banner2();    // $A746
    draw_fmt(msg_bring_how_much_rice_need, local11);    // $A74D
    transfer_gold = prompt_number_input(0, *(word*)((active_record + 10)));    // $A75C
    if ((transfer_gold == 1)) {    // $A765
    close_and_reenter();    // $A768
    return 0;    // $A76C
    }
L_A76D:
    set_cursor_in_window(12, 9);    // $A76F
    draw_fmt(0xB942, transfer_gold);    // $A779
    draw_banner2();    // $A77D
    draw_fmt_mode1((mem_7D50 ? 0xB948 : 0xB95D));    // $A790
    if (read_button_p0_cc69()) goto L_A79F;    // $A797
    close_and_reenter();    // $A79A
    return 0;    // $A79E
L_A79F:
    clear_stale_target();    // $A79F
    if (mem_7D50) goto L_A7E7;    // $A7A5
    if ((*(byte*)((active_ruler + 30)) != 255)) {    // $A7B2
    if ((*(byte*)((active_ruler + 31)) == record_to_province_index(work_record))) {    // $A7C5
    draw_banner2();    // $A7C8
    }
    }
L_A7E7:
    draw_fmt_mode1_c69d(msg_s_army_may_join_our, draw_entity_name(*(word*)(((*(byte*)((active_ruler + 30)) * 34) + 0x71D4)), 0));    // $A7E3
    close_all_windows();    // $A7E7
    execute_troop_move();    // $A7F1
    screen_mode = (screen_mode & 240);    // $A7FD
    return 1;    // $A801
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A802
// $A802 cmd_transport
// (body @ $A807)

word cmd_transport(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A80C
    *(byte*)&local8 = 0;    // $A811
    *(word*)(fp - 7) = 0x73F4;    // $A817
    local10 = 0;    // $A81A
    while (((unsigned)local10 < (unsigned)41)) {    // $A8BD
        work_record = *(word*)(fp - 7);    // $A820
        if (is_d8ba_zero(work_record)) goto L_A839;    // $A82A
        if (is_province_adjacent(active_record, local10)) goto L_A856;    // $A836
L_A839:
        *(byte*)((*(word*)(fp - 7) + 17)) = (*(byte*)((*(word*)(fp - 7) + 17)) & 191);    // $A844
        goto L_A8B1;    // $A845
L_A848:
        draw_banner2();    // $A848
        draw_fmt_mode1(msg_can_t_invade_w);    // $A84E
        return sfx_confirm();    // $A855
L_A856:
        if (!(same_d8ba(active_record, work_record))) goto L_A870;    // $A860
        if (is_field15_set(work_record)) goto L_A88C;    // $A86A
        goto L_A839;    // $A86D
L_A870:
        if (!(is_field15_set(work_record))) goto L_A88C;    // $A877
        if ((*(byte*)((work_record + 15)) != record_to_ruler_index(active_ruler))) goto L_A839;    // $A889
L_A88C:
        *(byte*)(fp - 5) = setup_march_staging();    // $A897
        if (!(((unsigned)*(byte*)(fp - 5) > (unsigned)0))) goto L_A839;    // $A89F
        *(byte*)((*(word*)(fp - 7) + 17)) = (*(byte*)((*(word*)(fp - 7) + 17)) | 64);    // $A8AC
        *(byte*)&local8 = 1;    // $A8AE
L_A8B1:
        local10 = (local10 + 1);    // $A8B3
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 25);    // $A8B9
    }
    if (!(*(byte*)&local8)) goto L_A848;    // $A8C7
    redraw_map_w1();    // $A8CA
    draw_banner2();    // $A8CD
    draw_fmt_mode1(msg_invade_where);    // $A8D3
    local11 = select_province_on_map(1);    // $A8E3
    if (((local11 == 1))) return enter_province_screen(active_record, 0);    // $A8E8
    draw_banner2();    // $A8F4
    work_record = province_index_to_ptr((local11 - 1));    // $A8FE
    *(byte*)(fp - 5) = setup_march_staging();    // $A90C
    reset_turn_counters();    // $A90F
    phi_ret_a94b = setup_troop_transfer(*(byte*)(fp - 5));    // $A91A
    if (phi_ret_a94b) {    // $A91A
    if (!(mem_7D50)) goto L_A942;    // $A920
    phi_ret_a94b = is_d8ba_zero(active_record);    // $A92A
    if (phi_ret_a94b) goto L_A94B;    // $A92A
    phi_ret_a94b = is_field16_bit7(active_record);    // $A934
    if (phi_ret_a94b) goto L_A94B;    // $A934
    phi_ret_a94b = enter_province_screen(active_record, 1);    // $A93F
    goto L_A94B;    // $A93F
L_A942:
    turn_phase_flags = (turn_phase_flags | 1);    // $A948
    phi_ret_a94b = turn_phase_flags;    // $A948
    }
L_A94B:
    return phi_ret_a94b;    // $A94B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A94C
// $A94C dispatch_command_b5
// (body @ $A951)

word dispatch_command_b5(void) {
    *(byte*)&local11 = ((unsigned)(cur_command & 240) >> 4);    // $A95A
    *(byte*)(fp - 1) = (cur_command & 15);    // $A962
    switch (*(byte*)&local11) {    // $A968
    case 1:
L_A97C:
    default:
        return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xB9A1))))();    // $A97F
    case 2:
        goto L_A97C;    // $A987
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A98A
// $A98A draw_officer_stat_card
// (body @ $A98F)

word draw_officer_stat_card(word arg1) {
    open_window(9, 7, 1);    // $A999
    draw_face_or_icon(10, 11, get_entity_namefield_word(arg1, 1));    // $A9AD
    draw_fmt(0xB9B6, draw_entity_name(arg1, 2));    // $A9BB
    set_cursor_in_window(1, 1);    // $A9C1
    draw_fmt(0xB9BB, draw_entity_name(arg1, 3));    // $A9CF
    set_cursor_in_window(5, 2);    // $A9D5
    draw_fmt_mode1_c69d(msg_r_intel_war_charm);    // $A9DC
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) {    // $AA02
        set_cursor_in_window(7, ((*(byte*)(fp - 1) << 1) + 4));    // $A9EB
        draw_fmt(0xB9D3, *(byte*)(((*(byte*)(fp - 1) + arg1) + 4)));    // $A9FA
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AA02
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)3);    // $AA0D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AA0E
// $AA0E execute_dismiss
// (body @ $AA13)

word execute_dismiss(word arg1) {
    officer_select_keep = 1;    // $AA14
    reset_turn_counters();    // $AA17
    select_mode = -128;    // $AA1C
    local11 = select_one_officer(5, call_in_bank(2, 224, 0xBB75, arg1, 5), 0, 0, 4);    // $AA3C
    if (!(toggle_fullscreen(local11))) goto L_AA46;    // $AA42
    return toggle_fullscreen(local11);    // $AA45
L_AA46:
    draw_banner2();    // $AA46
    draw_fmt_mode1_c69d(msg_dismiss, draw_entity_name(local11, 0));    // $AA53
    phi_ret_ab03 = read_button_p0_cc69();    // $AA5A
    if (!(phi_ret_ab03)) goto L_AB03;    // $AA5A
    if (!((*(word*)((active_ruler + 4)) == local11))) goto L_AA6E;    // $AA64
    *(word*)((active_ruler + 4)) = 0;    // $AA6D
L_AA6E:
    *(byte*)(fp - 3) = (list_position_status(local11) == 1);    // $AA75
    unlink_record(arg1, local11);    // $AA81
    draw_banner2();    // $AA85
    draw_fmt_mode1_c69d(msg_has_been_dismissed, draw_entity_name(local11, 0));    // $AA92
    sfx_confirm();    // $AA96
    add_word_capped((arg1 + 12), *(word*)((local11 + 12)), 0x7530);    // $AAA3
    dismiss_officer(*(word*)(((wait_for_button_x6_d183(call_in_bank(2, 224, 0xA909, arg1)) << 1) + 0x7BE1)), local11);    // $AAC7
    if (!(*(byte*)(fp - 3))) goto L_AAE5;    // $AACE
    if ((arg1->list_next == local11)) goto L_AAE5;    // $AAD6
L_AAE5:
    choose_province_officer(arg1);    // $AAE1
    phi_ret_ab03 = arg1->list_next;    // $AAE8
    if (phi_ret_ab03) goto L_AB03;    // $AAE8
    clear_officer_record(arg1);    // $AAF3
    phi_ret_ab03 = draw_province_owner_sprite(arg1);    // $AAFF
L_AB03:
    return phi_ret_ab03;    // $AB03
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AB04
// $AB04 cmd_clear_general
// (body @ $AB09)

word cmd_clear_general(void) {
    local11 = *(word*)((active_ruler + 4));    // $AB0E
    if (!(*(word*)((active_ruler + 4)))) return draw_command_msg(11);    // $AB0F
    draw_banner2();    // $AB18
    draw_fmt_mode1_c69d(msg_remove_from_advisor_position, draw_entity_name(local11, 0));    // $AB25
    phi_ret_ab4a = read_button_p0_cc69();    // $AB2C
    if (phi_ret_ab4a) {    // $AB2C
    *(word*)((active_ruler + 4)) = 0;    // $AB35
    draw_banner2();    // $AB36
    draw_fmt_mode1_c69d(msg_is_no_longer_an_advisor, draw_entity_name(local11, 0));    // $AB43
    phi_ret_ab4a = sfx_confirm();    // $AB47
    }
L_AB4A:
    return phi_ret_ab4a;    // $AB4A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AB4B
// $AB4B cmd_dismiss
// (body @ $AB50)

word cmd_dismiss(void) {
    local9 = 0x73F4;    // $AB53
    local10 = 0;    // $AB55
    while (((unsigned)local10 < (unsigned)41)) {    // $ABAA
        if (is_d8ba_zero(local9)) goto L_AB89;    // $AB5E
        if (!(same_d8ba(active_record, local9))) goto L_AB89;    // $AB69
        if (is_field15_set(local9)) goto L_AB89;    // $AB71
        if ((local9 == active_record)) {    // $AB79
        if (!((list_count(*(word*)((local9 + 2))) == 1))) goto L_AB96;    // $AB86
L_AB89:
        } else {
        }
L_AB9F:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $AB9F
        local10 = (local10 + 1);    // $ABA2
        local9 = (local9 + 25);    // $ABA7
    }
    redraw_map_w1();    // $ABB1
    draw_banner2();    // $ABB4
    draw_fmt_mode1(msg_which_province_s_general);    // $ABBA
    local11 = select_province_on_map(1);    // $ABCA
    if (((local11 == 1))) return (local11 == 1);    // $ABCF
    local9 = province_index_to_ptr((local11 - 1));    // $ABDA
    return execute_dismiss(local9);    // $ABE0
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $ABE1
// $ABE1 cmd_officer_menu
// (body @ $ABE6)

word cmd_officer_menu(void) {
    local11 = *(word*)((active_record + 2));    // $ABEB
    if (!(is_list_head(*(word*)((active_record + 2))))) return draw_command_msg(0);    // $ABF1
    draw_banner2();    // $ABFA
    draw_fmt_mode1(msg_dismiss_whom);    // $AC00
    set_cursor_clamped(8, 24);    // $AC07
    read_button_p0(msg_1_general_2_advisor);    // $AC0E
    local10 = menu_grid_select(0xBA77, 2, 7, 24, 11, 0, 1, 1);    // $AC21
    if (((local10 == 1))) return (local10 == 1);    // $AC26
    (*(*(word*)((((local10 - 1) << 1) + 0xBA50))))();    // $AC32
    redraw_flags = (redraw_flags | 15);    // $AC39
    return enter_province_screen(active_record, 1);    // $AC44
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AC45
// $AC45 execute_appoint_general
// (body @ $AC4A)

word execute_appoint_general(word arg1, word arg2) {
    officer_select_keep = 1;    // $AC4B
    reset_turn_counters();    // $AC4E
    select_mode = -128;    // $AC53
    local11 = select_one_officer((*(byte*)&arg2 ? 1 : 5), call_in_bank(2, 224, 0xBB75, arg1, 5), 0, 0, (*(byte*)&arg2 ? 6 : 5));    // $AC89
    begin_screen_transition();    // $AC8A
    enter_province_screen(active_record, 1);    // $AC91
    if (!(local11)) return local11;    // $AC96
    if ((*(byte*)&arg2 == 1)) {    // $AC9F
    if ((!(((unsigned)*(byte*)((local11 + 4)) >= (unsigned)80)))) return draw_command_msg(12);    // $ACA8
    if ((*(word*)((active_ruler + 4)) == local11)) {    // $ACB8
    draw_banner2();    // $ACBB
    read_button_p0(msg_that_general_is_already_an);    // $ACC1
    return sfx_cancel();    // $ACC8
    }
    }
L_ACC9:
    draw_banner2();    // $ACC9
    draw_fmt_mode1_c69d(msg_is_now, draw_entity_name(local11, 0), (*(byte*)&arg2 ? 0xBAB2 : 0xBAA9));    // $ACE6
    sfx_cancel();    // $ACEA
    if (*(byte*)&arg2) goto L_AD03;    // $ACF0
    phi_ret_ad0a = move_officer_to_front(arg1, local11);    // $AD00
    goto L_AD0A;    // $AD00
L_AD03:
    *(word*)((active_ruler + 4)) = local11;    // $AD09
    phi_ret_ad0a = local11;    // $AD09
L_AD0A:
    return phi_ret_ad0a;    // $AD0A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AD0B
// $AD0B cmd_appoint_general
// (body @ $AD10)

word cmd_appoint_general(void) {
    local11 = *(word*)((active_record + 2));    // $AD15
    if (is_list_head(*(word*)((active_record + 2)))) goto L_AD24;    // $AD1B
    return draw_command_msg(0);    // $AD23
L_AD24:
    if (*(word*)(active_record)) goto L_AD40;    // $AD28
    if (!((list_count(*(word*)((active_record + 2))) == 1))) goto L_AD40;    // $AD37
    return draw_command_msg(13);    // $AD3F
L_AD40:
    draw_banner2();    // $AD40
    draw_fmt_mode1(msg_appoint_which);    // $AD46
    set_cursor_clamped(8, 24);    // $AD4D
    read_button_p0(msg_1_governor_2_advisor);    // $AD54
    local9 = menu_grid_select(0xBADF, 2, 7, 24, 12, 0, 1, 1);    // $AD67
    if ((local9 != 1)) goto L_AD70;    // $AD6C
    return (local9 == 1);    // $AD6F
L_AD70:
    *(byte*)&local6 = 0;    // $AD71
    local7 = 0x73F4;    // $AD77
    local8 = 0;    // $AD79
    goto L_ADE5;    // $AD7A
L_AD7D:
    if (is_d8ba_zero(local7)) goto L_AD98;    // $AD82
    if (!(same_d8ba(local7, active_record))) goto L_AD98;    // $AD8D
    if (!(is_field15_set(local7))) goto L_ADA5;    // $AD95
L_AD98:
    goto L_ADDA;    // $ADA2
L_ADA5:
    *(byte*)(fp - 11) = list_count(*(word*)((local7 + 2)));    // $ADAD
    if ((local9 != 1)) goto L_ADC9;    // $ADB3
    if ((local7 == active_record)) goto L_AD98;    // $ADBB
L_ADBE:
    if (!((*(byte*)(fp - 11) == 1))) goto L_ADD1;    // $ADC3
    goto L_AD98;    // $ADC6
L_ADC9:
    if ((local7 == active_record)) goto L_ADBE;    // $ADCE
L_ADD1:
L_ADDA:
    *(byte*)((local7 + 17)) = (*(byte*)((local7 + 17)) | 64);    // $ADDA
    local8 = (local8 + 1);    // $ADDD
    local7 = (local7 + 25);    // $ADE2
L_ADE5:
    if (((unsigned)local8 < (unsigned)41)) goto L_AD7D;    // $ADE9
    redraw_map_w1();    // $ADEC
    draw_banner2();    // $ADEF
    if ((local9 != 2)) goto L_AE1D;    // $ADF5
    if (!(*(word*)((active_ruler + 4)))) goto L_AE16;    // $ADFD
    draw_fmt(msg_now_is_an_advisor, draw_entity_name(*(word*)((active_ruler + 4)), 0));    // $AE0F
    goto L_AE1D;    // $AE13
L_AE16:
L_AE1D:
    read_button_p0(msg_advisor_position_is_now_vacant);    // $AE19
    read_button_p0(0xBB19);    // $AE20
    local10 = select_province_on_map(1);    // $AE30
    if ((local10 != 1)) goto L_AE41;    // $AE35
    return enter_province_screen(active_record, 0);    // $AE40
L_AE41:
    local7 = province_index_to_ptr((local10 - 1));    // $AE48
    execute_appoint_general(local7, (local9 - 1));    // $AE4D
    *(byte*)&local6 = 1;    // $AE52
    return enter_province_screen(active_record, 1);    // $AE5D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AE5E
// $AE5E draw_recruit_outcome
// (body @ $AE63)

word draw_recruit_outcome(word arg1) {
    if (*(byte*)&arg1) {    // $AE66
    strcpy(0x7D7A, 0xBB34);    // $AE6F
    strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $AE7F
    strcat(0x7D7A, 0xBB3F);    // $AE89
    draw_ruler_portrait_once();    // $AE8D
    phi_ret_aec0 = sfx_cancel();    // $AE93
    } else {
    strcpy(0x7D7A, 0xBB5A);    // $AE9C
    strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $AEAC
    strcat(0x7D7A, 0xBB5C);    // $AEB6
    draw_ruler_portrait_once();    // $AEBA
    phi_ret_aec0 = sfx_confirm();    // $AEBD
    }
L_AEC0:
    return phi_ret_aec0;    // $AEC0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AEC1
// $AEC1 execute_search
// (body @ $AEC6)

word execute_search(void) {
    select_mode = 1;    // $AEC7
    cmd_officer = select_one_officer(3, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 7);    // $AEE9
    if (!(cmd_officer)) return cmd_officer;    // $AEEF
    *(byte*)(fp - 7) = roll_percent(score_market(active_record, cmd_officer));    // $AF02
    if (!(attempt_persuade(*(byte*)(fp - 7), 11, 1, 0))) return attempt_persuade(*(byte*)(fp - 7), 11, 1, 0);    // $AF10
    mark_acted(cmd_officer);    // $AF17
    portrait_drawn = 0;    // $AF1C
    if (*(byte*)(fp - 7)) {    // $AF22
    local11 = pick_random_province_officer(active_record, cmd_officer);    // $AF36
    local10 = *(word*)(local11);    // $AF39
    local9 = list_find(*(word*)((active_record + 6)), local11);    // $AF4C
    if (local9) goto L_AF59;    // $AF4E
    goto L_AF5A;    // $AF56
L_AF59:
L_AF5A:
    *(word*)(local9) = local10;    // $AF5B
    dismiss_officer(active_record, local11);    // $AF67
    draw_officer_stat_card(local11);    // $AF6C
    wait_blink(1);    // $AF71
    strcpy(0x7D7A, draw_entity_name(local11, 0));    // $AF7F
    strcat(0x7D7A, 0xBB76);    // $AF89
    draw_ruler_portrait_once();    // $AF8D
    sfx_cancel();    // $AF90
    wait_button_release_then_press();    // $AF93
    phi_ret_afac = close_all_windows();    // $AF99
    } else {
    strcpy(0x7D7A, 0xBB82);    // $AFA2
    draw_ruler_portrait_once();    // $AFA6
    phi_ret_afac = sfx_confirm();    // $AFA9
    }
L_AFAC:
    return phi_ret_afac;    // $AFAC
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AFAD
// $AFAD cmd_search
// (body @ $AFB2)

word cmd_search(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $AFB7
    execute_search();    // $AFBB
    redraw_flags = (redraw_flags | 15);    // $AFC4
    return enter_province_screen(active_record, 0);    // $AFCF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AFD0
// $AFD0 prompt_reward_type
// (body @ $AFD5)

word prompt_reward_type(void) {
L_AFD5:
    draw_banner2();    // $AFD5
    draw_fmt_mode1(msg_which_method);    // $AFDB
    read_button_p0(msg_1_special_3_gold_attention);    // $AFE2
    read_button_p0(msg_2_horse_4_letter);    // $AFE9
    local11 = menu_grid_select(0xBBE3, 4, 7, 24, 13, 2, 2, 1);    // $AFFC
    switch (local11) {    // $AFFE
        case 65535: goto L_B00F;    // $AFFE
        case 0: goto L_B044;    // $AFFE
        case 1: goto L_B013;    // $AFFE
        case 2: goto L_B03B;    // $AFFE
        case 3: goto L_B028;    // $AFFE
        default: goto L_B044;    // $AFFE
    }    // $AFFE
L_B00F:
    return 255;    // $B012
L_B013:
    if (pred_active_undammed(*(word*)((active_record + 2)))) goto L_B044;    // $B01D
    phi_b034_0 = 1;    // $B021
    goto L_B034;    // $B021
L_B024:
    phi_b034_0 = 14;    // $B025
    goto L_B034;    // $B025
L_B028:
    if (!(((unsigned)*(word*)((active_record + 8)) < (unsigned)100))) goto L_B044;    // $B030
    phi_b034_0 = 2;    // $B033
L_B034:
    draw_command_msg(phi_b034_0);    // $B034
    goto L_AFD5;    // $B038
L_B03B:
    if (!(*(byte*)((active_record + 23)))) goto L_B024;    // $B041
L_B044:
    return (local11 - 1);    // $B046
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B047
// $B047 run_reward_persuade
// (body @ $B04C)

word run_reward_persuade(word arg1) {
    *(byte*)&local11 = officer_select_keep;    // $B04F
    select_mode = -128;    // $B054
    cmd_target_officer = select_one_officer(0, call_in_bank(2, 224, 0xBB75, arg1, ((active_record == arg1) ? 2 : 5)), 0, 0, 8);    // $B081
    if (cmd_target_officer) goto L_B094;    // $B087
    phi_ret_b093 = *(byte*)&local11;    // $B08D
    if (!(phi_ret_b093)) goto L_B093;    // $B08D
    phi_ret_b093 = begin_screen_transition();    // $B090
L_B093:
    return phi_ret_b093;    // $B093
L_B094:
    if ((active_record != arg1)) goto L_B0BA;    // $B099
    if (!(*(byte*)&local11)) goto L_B0B0;    // $B09F
    begin_screen_transition();    // $B0A2
    enter_province_screen(active_record, 1);    // $B0A9
L_B0B0:
    draw_banner2();    // $B0AD
    draw_officer_stat_card(cmd_target_officer);    // $B0B3
    goto L_B0DF;    // $B0B7
L_B0BA:
    end_fullscreen();    // $B0C1
    draw_selection_cursors();    // $B0C5
L_B0DF:
    draw_face_or_icon(2, 21, get_entity_namefield_word(cmd_target_officer, 1));    // $B0DB
    vm_syscall(7, 7, 21, 25, 6, 0, 0);    // $B0E8
    local10 = cursor_x;    // $B0EF
    cursor_x = 7;    // $B0F1
    set_cursor_clamped(7, 21);    // $B0F7
    draw_fmt_mode1(0xBBE4);    // $B0FE
    draw_fmt_mode1(draw_entity_name(cmd_target_officer, 0));    // $B10B
    draw_fmt_mode1(0xBBE8);    // $B112
    cursor_x = local10;    // $B117
    if (prompt_msg_confirm()) goto L_B124;    // $B11D
    return close_all_windows();    // $B123
L_B124:
    close_all_windows();    // $B124
    reward_type = prompt_reward_type();    // $B12A
    if ((reward_type != 255)) goto L_B138;    // $B134
    return (reward_type == 255);    // $B137
L_B138:
    if (reward_type) goto L_B154;    // $B13B
    cmd_officer = *(word*)((active_record + 2));    // $B143
    if ((active_record == arg1)) goto L_B189;    // $B14B
    guarded_call_c958();    // $B14E
    goto L_B189;    // $B151
L_B154:
    if ((active_record == arg1)) goto L_B163;    // $B159
    officer_select_keep = 1;    // $B15D
L_B163:
    guarded_call_c958();    // $B160
    select_mode = 1;    // $B164
    cmd_officer = select_one_officer(3, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 9);    // $B186
L_B189:
    if (cmd_officer) goto L_B19B;    // $B18C
    phi_ret_b19a = (active_record != arg1);    // $B194
    if (!(phi_ret_b19a)) goto L_B19A;    // $B194
    phi_ret_b19a = begin_screen_transition();    // $B197
L_B19A:
    return phi_ret_b19a;    // $B19A
L_B19B:
    if (!(reward_type)) goto L_B1B4;    // $B19E
    if ((active_record == arg1)) goto L_B1B4;    // $B1A6
L_B1B4:
    end_fullscreen();    // $B1B0
    mark_acted(cmd_officer);    // $B1B7
    if ((active_record != arg1)) goto L_B1D4;    // $B1C0
    phi_push_b1e2 = score_reward_officer(cmd_target_officer, cmd_officer, reward_type);    // $B1D1
    goto L_B1E2;    // $B1D1
L_B1D4:
    phi_push_b1e2 = score_officer_loyalty(cmd_target_officer, cmd_officer, reward_type);    // $B1DE
L_B1E2:
    *(byte*)(fp - 1) = roll_percent(phi_push_b1e2);    // $B1E7
    if (attempt_persuade(*(byte*)(fp - 1), 13, 2, 0)) goto L_B1F9;    // $B1F5
    return attempt_persuade(*(byte*)(fp - 1), 13, 2, 0);    // $B1F8
L_B1F9:
    switch (reward_type) {    // $B1FC
        case 1: goto L_B209;    // $B1FC
        case 2: goto L_B219;    // $B1FC
        default: goto L_B22D;    // $B1FC
    }    // $B1FC
L_B209:
    *(byte*)((active_record + 23)) = (*(byte*)((active_record + 23)) - 1);    // $B211
    goto L_B22D;    // $B212
L_B215:
    phi_val_b244 = 0;    // $B216
    goto L_B244;    // $B216
L_B219:
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - 100);    // $B223
    develop_town_amt = 100;    // $B226
    develop_flood_amt = 0;    // $B22A
L_B22D:
    if ((arg1 == active_record)) goto L_B298;    // $B232
    cmd_type = 10;    // $B236
    cmd_target = arg1;    // $B23A
    if (*(byte*)(fp - 1)) goto L_B215;    // $B240
    phi_val_b244 = 1;    // $B243
L_B244:
    cmd_result = phi_val_b244;    // $B244
    run_command_march();    // $B24E
    if (!(((ai_cmd_result == 2) || (ai_cmd_result == 3)))) goto L_B27B;    // $B25F
    switch (reward_type) {    // $B265
        case 1: goto L_B272;    // $B265
        case 2: goto L_B28A;    // $B265
        default: goto L_B27B;    // $B265
    }    // $B265
L_B272:
    *(byte*)((active_record + 23)) = (*(byte*)((active_record + 23)) + 1);    // $B27A
L_B27B:
    if (!(draw_attack_result())) goto L_B2AD;    // $B286
    return draw_attack_result();    // $B289
L_B28A:
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + 100);    // $B294
    goto L_B27B;    // $B295
L_B298:
    if (!(*(byte*)(fp - 1))) goto L_B2A9;    // $B29B
L_B2A9:
    apply_recruit_result(arg1, cmd_target_officer, cmd_officer);    // $B2A5
    portrait_drawn = 0;    // $B2AA
L_B2AD:
    return draw_recruit_outcome(*(byte*)(fp - 1));    // $B2B5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B2B6
// $B2B6 cmd_reward_officer
// (body @ $B2BB)

word cmd_reward_officer(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $B2C0
    if (is_list_head(*(word*)((active_record + 2)))) {    // $B2CE
    local9 = 0x73F4;    // $B2D4
    local10 = 0;    // $B2D6
    while (((unsigned)local10 < (unsigned)41)) {    // $B31E
        if (is_d8ba_zero(local9)) goto L_B2FD;    // $B2DF
        if (is_field15_set(local9)) goto L_B2FD;    // $B2E7
        if ((local9 == active_record)) goto L_B30A;    // $B2EF
        if (!(same_d8ba(local9, active_record))) goto L_B30A;    // $B2FA
L_B2FD:
        goto L_B313;    // $B307
L_B30A:
L_B313:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $B313
        local10 = (local10 + 1);    // $B316
        local9 = (local9 + 25);    // $B31B
    }
    redraw_map_w1();    // $B325
    draw_banner2();    // $B328
    draw_fmt_mode1(msg_which_province_s_general_bbea);    // $B32E
    local11 = select_province_on_map(1);    // $B33E
    if (((local11 == 1))) return enter_province_screen(active_record, 0);    // $B343
    phi_val_b35c = province_index_to_ptr((local11 - 1));    // $B356
    } else {
    phi_val_b35c = active_record;    // $B359
    }
L_B35C:
    local9 = phi_val_b35c;    // $B35C
    if ((local9 != active_record)) goto L_B38C;    // $B362
    if (list_count(*(word*)((local9 + 4)))) goto L_B37E;    // $B36D
    draw_command_msg(15);    // $B371
    return enter_province_screen(active_record, 0);    // $B37D
L_B37E:
    if ((screen_mode & 15)) goto L_B3C2;    // $B383
    reset_turn_counters();    // $B386
    goto L_B3BE;    // $B389
L_B38C:
    if ((*(word*)((get_officer_liege(*(word*)((local9 + 2))) + 2)) == local9)) {    // $B398
    if ((list_count(*(word*)((local9 + 2))) == 1)) {    // $B3A5
    draw_command_msg(16);    // $B3AA
    return enter_province_screen(active_record, 1);    // $B3B6
    }
    }
L_B3B7:
    reset_turn_counters();    // $B3B7
    map_sel_cursor = local9;    // $B3BB
L_B3BE:
    officer_select_keep = 1;    // $B3BF
L_B3C2:
    run_reward_persuade(local9);    // $B3C3
    if ((active_record != local9)) {    // $B3CC
    }
L_B3D2:
    guarded_call_c958();    // $B3CF
    map_sel_cursor = 0;    // $B3D3
    if (!(!(is_province_independent()))) return redraw_map_w1();    // $B3D9
    redraw_flags = (redraw_flags | 15);    // $B3E6
    return enter_province_screen(active_record, 1);    // $B3F1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B3F2
// $B3F2 clear_field16_bit2
// (body @ $B3F7)

word clear_field16_bit2(word arg1) {
    if ((*(byte*)((arg1 + 16)) & 4)) {    // $B3FD
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $B40A
    return 1;    // $B40C
    }
L_B40D:
    return 0;    // $B40E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B40F
// $B40F select_retreat_province
// (body @ $B414)

word select_retreat_province(word arg1, word arg2, word arg3) {
    local11 = -1;    // $B416
    draw_banner2();    // $B417
    draw_fmt_mode1(msg_give_orders_to_invade);    // $B41D
    if (!(read_button_p0_cc69())) goto L_B4C2;    // $B424
    local9 = 0x73F4;    // $B42A
    local10 = 0;    // $B42C
    goto L_B46B;    // $B42D
L_B430:
    if (is_d8ba_zero(local9)) goto L_B456;    // $B435
    if (same_d8ba(arg1, local9)) goto L_B456;    // $B43E
    if (!(is_province_adjacent(arg1, local10))) goto L_B456;    // $B447
    goto L_B460;    // $B453
L_B456:
L_B460:
    *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $B460
    local10 = (local10 + 1);    // $B463
    local9 = (local9 + 25);    // $B468
L_B46B:
    if (((unsigned)local10 < (unsigned)41)) goto L_B430;    // $B46F
    local8 = mem_785B;    // $B475
    vram_buffer_alloc(arg2, arg3, 12, 9);    // $B47A
    local7 = mem_785B;    // $B481
    mem_785B = local8;    // $B483
    close_window();    // $B48D
    draw_banner2();    // $B491
    draw_fmt_mode1(msg_invade_where_bc1b);    // $B497
    local11 = select_province_on_map(1);    // $B4A7
    open_window(arg2, arg3, 4);    // $B4B2
    mem_785B = local7;    // $B4B7
L_B4C2:
    vram_buffer_free(arg2, arg3, 12, 9);    // $B4BE
    set_cursor_in_window(6, 6);    // $B4C4
    if ((local11 != 1)) goto L_B4DA;    // $B4CC
    read_button_p0(msg_none);    // $B4D2
    return 255;    // $B4D9
L_B4DA:
    draw_fmt(0xBC2E, local11);    // $B4DE
    return local11;    // $B4E3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B4E4
// $B4E4 select_rally_province
// (body @ $B4E9)

word select_rally_province(word arg1, word arg2, word arg3) {
    local11 = -1;    // $B4EB
    draw_banner2();    // $B4EC
    draw_fmt_mode1(msg_give_orders_to_send_goods);    // $B4F2
    if (!(read_button_p0_cc69())) goto L_B5A6;    // $B4F9
    local9 = 0x73F4;    // $B4FF
    local10 = 0;    // $B501
    goto L_B53D;    // $B502
L_B505:
    if ((local9 == arg1)) goto L_B528;    // $B508
    if (is_d8ba_zero(local9)) goto L_B528;    // $B510
    if (!(same_d8ba(arg1, local9))) goto L_B528;    // $B519
    goto L_B532;    // $B525
L_B528:
L_B532:
    *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $B532
    local10 = (local10 + 1);    // $B535
    local9 = (local9 + 25);    // $B53A
L_B53D:
    if (((unsigned)local10 < (unsigned)41)) goto L_B505;    // $B541
    local8 = mem_785B;    // $B547
    vram_buffer_alloc(*(byte*)&arg2, *(byte*)&arg3, 12, 9);    // $B552
    local7 = mem_785B;    // $B559
    mem_785B = local8;    // $B55B
    close_window();    // $B565
    draw_banner2();    // $B569
    draw_fmt_mode1(msg_send_where);    // $B56F
    local11 = select_province_on_map(1);    // $B57F
    open_window(*(byte*)&arg2, *(byte*)&arg3, 4);    // $B590
    mem_785B = local7;    // $B595
L_B5A6:
    vram_buffer_free(*(byte*)&arg2, *(byte*)&arg3, 12, 9);    // $B5A2
    if ((local11 != 1)) goto L_B5BE;    // $B5AA
    set_cursor_in_window(6, 5);    // $B5AF
    read_button_p0(msg_none_bc58);    // $B5B6
    return 255;    // $B5BD
L_B5BE:
    set_cursor_in_window(6, 5);    // $B5C0
    draw_fmt(0xBC5D, local11);    // $B5C8
    return local11;    // $B5CD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B5CE
// $B5CE set_officer_battle_orders
// (body @ $B5D3)

word set_officer_battle_orders(word arg1) {
    find_free_popup_pos((fp - 5), &local9);    // $B5E2
    open_window(*(byte*)(fp - 5), *(byte*)&local9, 4);    // $B5F6
    cursor_x = (*(byte*)(fp - 5) + 1);    // $B5FE
    draw_fmt(msg_prov_bca4, (record_to_province_index(arg1) + 1));    // $B60B
    local8 = arg1->list_next;    // $B612
    draw_icon_2x2((*(byte*)(fp - 5) + 1), (*(byte*)&local9 + 2), 5);    // $B625
    set_cursor_clamped((*(byte*)(fp - 5) + 3), (*(byte*)&local9 + 2));    // $B633
    draw_fmt(0xBCAE, draw_entity_name(local8, 2));    // $B641
    set_cursor_clamped((*(byte*)(fp - 5) + 3), (*(byte*)&local9 + 3));    // $B64F
    draw_fmt(0xBCB4, draw_entity_name(local8, 3));    // $B65D
    set_cursor_in_window(0, 5);    // $B663
    read_button_p0(msg_send);    // $B66A
    read_button_p0(msg_war);    // $B671
    do {    // $B675
        vm_syscall(7, (*(byte*)(fp - 5) + 1), (*(byte*)&local9 + 4), 10, 2, 0, 0);    // $B684
        vm_syscall(7, (*(byte*)(fp - 5) + 6), (*(byte*)&local9 + 6), 5, 2, 0, 0);    // $B697
        draw_banner2();    // $B69B
        draw_fmt_mode1(msg_choose_which_policy);    // $B6A1
        read_button_p0(msg_1_full_3_military_command);    // $B6A8
        read_button_p0(msg_2_internal_4_person_affairs);    // $B6AF
        local11 = menu_grid_select(0xBD38, 4, 7, 23, 12, 2, 2, 1);    // $B6C2
        if ((local11 == 1)) goto L_B747;    // $B6C7
        set_cursor_in_window(1, 3);    // $B6CC
        cursor_x = (*(byte*)(fp - 5) + 2);    // $B6D4
        read_button_p0(*(word*)((((local11 - 1) << 1) + 0xBC61)));    // $B6E0
        *(byte*)(fp - 3) = select_rally_province(arg1, *(byte*)(fp - 5), *(byte*)&local9);    // $B6F1
        *(byte*)&local10 = select_retreat_province(arg1, *(byte*)(fp - 5), *(byte*)&local9);    // $B701
        draw_banner2();    // $B704
        read_button_p0(0xBD39);    // $B70A
    } while (!(prompt_msg_confirm()));    // $B711
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 4);    // $B71C
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 252);    // $B727
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | (local11 - 1));    // $B732
    *(byte*)((arg1 + 18)) = (*(byte*)(fp - 3) - 1);    // $B73B
    *(byte*)((arg1 + 19)) = (*(byte*)&local10 - 1);    // $B744
    return 1;    // $B746
L_B747:
    return 0;    // $B748
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B749
// $B749 cmd_set_orders
// (body @ $B74E)

word cmd_set_orders(void) {
    local8 = *(word*)((active_record + 2));    // $B753
    if (!(is_list_head(*(word*)((active_record + 2))))) return draw_command_msg(0);    // $B759
    if (!(*(word*)(active_record))) return draw_command_msg(17);    // $B766
    draw_banner2();    // $B770
    draw_fmt_mode1(msg_select_which);    // $B776
    set_cursor_clamped(8, 24);    // $B77D
    read_button_p0(msg_1_delegate_2_cancel);    // $B784
    local10 = menu_grid_select(0xBD62, 2, 7, 24, 12, 0, 1, 1);    // $B797
    if (((local10 == 1))) return (local10 == 1);    // $B79C
    highlight_attack_targets(local10);    // $B7A8
    redraw_map_w1();    // $B7AC
    while ((local11 != 1)) {    // $B7ED
        local9 = province_index_to_ptr((local11 - 1));    // $B7B9
        map_sel_cursor = local9;    // $B7BB
        if ((*(*(word*)((((local10 - 1) << 1) + 0xBD3B))))(local9)) {    // $B7C9
        draw_banner2();    // $B7CC
        draw_fmt_mode1_c69d(msg_province_orders_executed, local11);    // $B7D3
        }
L_B7DA:
        sfx_cancel();    // $B7D7
        map_sel_cursor = 0;    // $B7DB
        highlight_attack_targets(local10);    // $B7E6
        close_all_windows();    // $B7EA
        draw_banner2();    // $B7ED
        draw_fmt_mode1(msg_send_orders_where);    // $B7F3
        local11 = select_province_on_map(1);    // $B803
    }
    return enter_province_screen(active_record, 0);    // $B813
}
