// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A003
// $A003 draw_unit_move_points
// (body @ $A008)

word draw_unit_move_points(word arg1) {
    set_cursor_in_window(0, 4);    // $A00A
    read_button_p0(msg_mobility);    // $A011
    set_cursor_in_window(0, 5);    // $A017
    return draw_fmt(0xBCE6, *(byte*)((arg1 + 17)));    // $A027
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A028
// $A028 battle_action_prompt
// (body @ $A02D)

word battle_action_prompt(word arg1, word arg2, word arg3, word arg4) {
    call_in_bank(2, 238, 0xB014, 0);    // $A035
    if (*(byte*)&arg3) {    // $A03C
    call_in_bank(2, 244, 0xA5AA);    // $A046
    set_cursor_in_window(0, 1);    // $A04C
    }
L_A05E:
    read_button_p0(*(word*)(((*(byte*)&arg1 << 1) + 0xBCE9)));    // $A05A
    if (*(byte*)&arg4) {    // $A061
    }
L_A06B:
    draw_unit_move_points(battle_active_unit);    // $A067
    if (*(byte*)&arg2) {    // $A06E
    }
L_A071:
    return (call_in_bank(2, 244, 0xA2BB) + 1);    // $A07D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A07E
// $A07E should_counterattack
// (body @ $A083)

word should_counterattack(word arg1, word arg2, word arg3) {
    if ((!((((unsigned)*(byte*)((battle_active_unit + 4)) >= (unsigned)*(byte*)((arg1 + 4))) || (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)) == 6))))) return 0;    // $A0A3
    return (((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0);    // $A0B9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A0BA
// $A0BA do_charge_move
// (body @ $A0BF)

word do_charge_move(word arg1) {
    *(byte*)(fp - 3) = battle_cursor_col;    // $A0C2
    *(byte*)&local10 = battle_cursor_row;    // $A0C8
    sub_95FF((fp - 3), &local10, (*(byte*)&arg1 - 1));    // $A0D8
    local11 = sub_9857(*(byte*)(fp - 3), *(byte*)&local10);    // $A0F0
    if (should_counterattack(sub_9857(*(byte*)(fp - 3), *(byte*)&local10), *(byte*)(fp - 3), *(byte*)&local10)) {    // $A0F6
    call_in_bank(2, 238, 0xAED5, *(byte*)(fp - 3), *(byte*)&local10);    // $A108
    move_unit_grid_flags(*(byte*)(fp - 3), *(byte*)&local10, battle_cursor_col, battle_cursor_row);    // $A11C
    *(byte*)((local11 + 18)) = ((battle_cursor_col << 4) | battle_cursor_row);    // $A12F
    if (!((*(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4)) & 32))) goto L_A151;    // $A143
    if (unit_take_casualty(local11, 1)) {    // $A14C
    return 1;    // $A150
L_A151:
    }
L_A15D:
    call_in_bank(2, 238, 0xADB2, local11);    // $A159
    attack_adjacent_enemy(call_in_bank(2, 238, 0xB382, *(byte*)(fp - 3), *(byte*)&local10, battle_cursor_col, battle_cursor_row), battle_cursor_col, battle_cursor_row, battle_active_unit);    // $A184
    return 1;    // $A189
    }
L_A18A:
    return 0;    // $A18B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A18C
// $A18C spend_move_cost
// (body @ $A191)

word spend_move_cost(word arg1) {
    if ((!(((unsigned)*(byte*)((*(byte*)&arg1 + 0xBD0B)) <= (unsigned)*(byte*)((battle_active_unit + 17)))))) return 1;    // $A1A2
    *(byte*)((battle_active_unit + 17)) = (*(byte*)((battle_active_unit + 17)) - *(byte*)((*(byte*)&arg1 + 0xBD0B)));    // $A1B9
    return 0;    // $A1BB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A1BC
// $A1BC validate_move_dir
// (body @ $A1C1)

word validate_move_dir(word arg1) {
    *(byte*)(fp - 1) = battle_cursor_col;    // $A1C4
    *(byte*)&local11 = battle_cursor_row;    // $A1CA
    if (sub_95FF((fp - 1), &local11, (*(byte*)&arg1 - 1))) {    // $A1DE
    if (((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7D58)) == 3) || ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 15) || (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32)))) {    // $A21E
    if (!(!(is_valid_move_cell(battle_cursor_col, battle_cursor_row, *(byte*)(fp - 1), *(byte*)&local11)))) return 0;    // $A235
    show_battle_number(0xBD12);    // $A23D
    return 1;    // $A242
    }
L_A243:
    if (spend_move_cost(*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7D58)))) {    // $A258
    show_battle_number(0xBD23);    // $A25E
    return 1;    // $A263
    }
L_A264:
    return 0;    // $A265
    }
L_A266:
    return 1;    // $A267
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A268
// $A268 player_move_loop
// (body @ $A26D)

word player_move_loop(word arg1) {
    *(word*)(fp - 7) = battle_active_unit;    // $A270
    mem_7F35 = -1;    // $A274
    *(byte*)(fp - 5) = 1;    // $A278
    *(byte*)&local10 = 0;    // $A27C
L_A27F:
    if (((unsigned)*(byte*)((*(word*)(fp - 7) + 17)) <= (unsigned)1)) return ((unsigned)*(byte*)((*(word*)(fp - 7) + 17)) > (unsigned)1);    // $A286
    *(byte*)(fp - 1) = battle_action_prompt(1, 1, *(byte*)(fp - 5), 1);    // $A295
    *(byte*)(fp - 5) = 0;    // $A299
    if ((!((*(byte*)(fp - 1) != 49)))) return (*(byte*)(fp - 1) == 49);    // $A2A2
    if (validate_move_dir(*(byte*)(fp - 1))) goto L_A27F;    // $A2AE
    *(byte*)&local11 = battle_cursor_col;    // $A2B4
    *(byte*)(fp - 3) = battle_cursor_row;    // $A2BA
    sub_95FF(&local11, (fp - 3), (*(byte*)(fp - 1) - 1));    // $A2CA
    mem_7D1D = 1;    // $A2CF
    if (!(!(is_valid_move_cell(battle_cursor_col, battle_cursor_row, *(byte*)&local11, *(byte*)(fp - 3))))) return resolve_melee_attack(battle_cursor_col, battle_cursor_row, *(byte*)&local11, *(byte*)(fp - 3));    // $A2E6
    call_in_bank(2, 238, 0xAED5, battle_cursor_col, battle_cursor_row);    // $A30D
    move_unit_grid_flags(battle_cursor_col, battle_cursor_row, *(byte*)&local11, *(byte*)(fp - 3));    // $A321
    *(byte*)((*(word*)(fp - 7) + 18)) = ((*(byte*)&local11 << 4) | *(byte*)(fp - 3));    // $A335
    if (*(byte*)&arg1) {    // $A339
    *(byte*)&local10 = do_charge_move(*(byte*)&arg1);    // $A344
    if (*(byte*)&local10) goto L_A351;    // $A34A
    *(byte*)&arg1 = 0;    // $A34E
    }
L_A351:
    sub_95FF(battle_cursor_col, battle_cursor_row, (*(byte*)(fp - 1) - 1));    // $A35C
    if (((unsigned)*(byte*)((*(word*)(fp - 7) + 17)) > (unsigned)1)) {    // $A367
    if (sub_97CA(*(byte*)&local11, *(byte*)(fp - 3), 0)) goto L_A38E;    // $A377
    if (*(byte*)&local10) goto L_A38E;    // $A37D
    pan_and_recenter();    // $A387
    }
L_A38E:
    draw_unit_move_points();    // $A38B
    call_in_bank(2, 238, 0xADB2, *(word*)(fp - 7));    // $A397
    if (sub_97CA(battle_cursor_col, battle_cursor_row, 0)) goto L_A3B1;    // $A3A8
    if (!(*(byte*)&local10)) goto L_A27F;    // $A3AE
L_A3B1:
    return attack_adjacent_enemy((*(byte*)(fp - 1) - 1), battle_cursor_col, battle_cursor_row, *(word*)(fp - 7));    // $A3C4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A3C5
// $A3C5 cmd_move
// (body @ $A3CA)

word cmd_move(void) {
    *(byte*)(fp - 3) = 0;    // $A3CB
    call_in_bank(2, 244, 0xA5AA);    // $A3D5
    set_cursor_in_window(1, 1);    // $A3DB
    read_button_p0(msg_1_normal_2_move_enemy);    // $A3E2
    set_cursor_in_window(2, 6);    // $A3E8
L_A3F3:
    read_button_p0(msg_choose_which);    // $A3EF
    local11 = menu_grid_select_in_window(0xBD5F, 2, 0, 1, 0, 2, 2, 1);    // $A401
    switch (local11) {    // $A403
        case 65535: goto L_A414;    // $A403
        case 2: goto L_A415;    // $A403
        case 1: goto L_A467;    // $A403
        default: goto L_A3F3;    // $A403
    }    // $A403
L_A414:
    return local11;    // $A414
L_A415:
    if (sub_97CA(battle_cursor_col, battle_cursor_row, 0)) goto L_A432;    // $A422
    show_battle_number(0xBD60);    // $A428
    return wait_blink(1);    // $A431
L_A432:
    *(byte*)&local10 = 1;    // $A433
    do {    // $A436
        *(byte*)(fp - 3) = battle_action_prompt(0, 0, *(byte*)&local10, 0);    // $A441
        *(byte*)&local10 = 0;    // $A445
        if ((!((*(byte*)(fp - 3) != 49)))) return (*(byte*)(fp - 3) == 49);    // $A44E
    } while (!(sub_9682((*(byte*)(fp - 3) - 1), battle_cursor_col, battle_cursor_row, 0)));    // $A464
L_A467:
    return player_move_loop(*(byte*)(fp - 3));    // $A46F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A470
// $A470 compute_move_range
// (body @ $A475)

word compute_move_range(void) {
    *(byte*)&local11 = 0;    // $A476
    local9 = 0x7DF4;    // $A47C
    goto L_A51D;    // $A47E
L_A481:
    *(byte*)(fp - 3) = 0;    // $A482
    goto L_A511;    // $A485
L_A488:
    switch ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 15)) {    // $A49A
    case 1:
L_A4B2:
        *(byte*)(fp - 1) = 1;    // $A4B2
        if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 32)) {    // $A4C8
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) | 8);    // $A4D1
        }
L_A4D4:
        if (!((*(byte*)&local11 & 1))) goto L_A4FA;    // $A4D9
        local9 = (local9 + 1);    // $A4E1
        goto L_A500;    // $A4E7
    case 2:
        goto L_A4B2;    // $A4EB
    case 4:
        goto L_A4B2;    // $A4EF
    case 8:
        goto L_A4B2;    // $A4F3
    case 3:
    case 5:
    case 6:
    case 7:
    default:
        goto L_A4B2;    // $A4F7
    }
L_A4FA:
L_A500:
    *(byte*)(local9) = (*(byte*)(fp - 1) << 4);    // $A500
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $A505
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A50D
L_A511:
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)13)) goto L_A488;    // $A516
L_A51D:
    *(byte*)&local10 = (*(byte*)&local10 + 1);    // $A51D
    if (((unsigned)*(byte*)&local10 < (unsigned)12)) goto L_A481;    // $A525
    return ((unsigned)*(byte*)&local10 < (unsigned)12);    // $A528
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A529
// $A529 load_battle_state
// (body @ $A52E)

word load_battle_state(void) {
    compute_move_range();    // $A52E
    *(byte*)(fp - 1) = vm_syscall(4, 1);    // $A537
    vm_syscall(3, 1, 0);    // $A53D
    *(word*)(fp - 3) = ((((unsigned)(work_record - 0x73F4) / (unsigned)25) * 185) + 0x8004);    // $A553
    memcpy3(battle_side_records, *(word*)(fp - 3), 36);    // $A55C
    memcpy3(battle_troop_counts, (*(word*)(fp - 3) + 36), 71);    // $A56A
    memcpy3(battle_grid_flags, (*(word*)(fp - 3) + 107), 78);    // $A578
    return vm_syscall(3, 1, *(byte*)(fp - 1));    // $A586
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A587
// $A587 draw_battle_intro
// (body @ $A58C)

word draw_battle_intro(void) {
    clear_render_state();    // $A58C
    load_palette_set(0);    // $A590
    call_in_bank(2, 238, deploy_units, 0);    // $A59C
    set_cursor_clamped(9, 14);    // $A5A2
    return draw_fmt_mode1_c69d(msg_r_to_be_continued_next);    // $A5AD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A5AE
// $A5AE calc_battle_stat_a5ae
// (body @ $A5B3)

word calc_battle_stat_a5ae(word arg1) {
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA31A, *(byte*)&arg1, 0);    // $A5BF
    // ext_op ext_store_a_indirect
    // ext_op ext_store_a_at_pop
    // ext_op ext_pop_to_a
    // ext_op sdiv32
    // ext_op ext_noop
    // ext_op clear_a_high16
    // ext_op ext_store_a_at_pop
    // ext_op ext_pop_to_a
    // ext_op ext_pop_to_b
    // ext_op sdiv32
    // ext_op ext_add32
    return max16((((((unsigned)*(byte*)&arg1 >> 1) << 1) << 1) + 0x7C1D), 1);    // $A604
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A605
// $A605 setup_battle_sides
// (body @ $A60A)

word setup_battle_sides(void) {
    *(byte*)(fp - 1) = 0;    // $A60B
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) {    // $A6DF
        // ext_op sdiv32
        // ext_op ext_noop
        *(word*)(fp - 5) = call_in_bank(2, 244, 0xA867, *(word*)(((*(byte*)(fp - 1) * 9) + 0x7BF9)), 0);    // $A633
        // ext_op sdiv32
        // ext_op ext_noop
        *(word*)(fp - 7) = call_in_bank(2, 244, 0xA31A, *(byte*)&local11, 0);    // $A64F
        *(byte*)(fp - 3) = (*(byte*)(fp - 1) ? 64 : 32);    // $A65E
        if (((unsigned)*(word*)(fp - 5) < (unsigned)max16(150, ((unsigned)(*(word*)(fp - 7) * 3) >> 1)))) {    // $A674
        } else {
        }
L_A694:
        *(byte*)((work_record + 16)) = (*(byte*)((work_record + 16)) & (~*(byte*)(fp - 3)));    // $A694
        if (*(byte*)(fp - 1)) goto L_A6D0;    // $A698
        // ext_op ext_store_a_at_pop
        // ext_op ext_pop_to_a
        // ext_op ext_cmp_lt32
        if (calc_battle_stat_a5ae(*(byte*)(fp - 1))) {    // $A6B3
        } else {
        }
L_A6CF:
        *(byte*)((work_record + 17)) = (*(byte*)((work_record + 17)) & 247);    // $A6CF
L_A6D0:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 2);    // $A6D6
        *(byte*)&local11 = (*(byte*)&local11 - 2);    // $A6DF
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)3);    // $A6EA
        }
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A6EB
// $A6EB init_battle
// (body @ $A6F0)

word init_battle(void) {
    battle_outcome = 255;    // $A6F3
    draw_battle_intro();    // $A6F6
    setup_battle_sides();    // $A6F9
    mem_7C2B = 1;    // $A6FD
    mem_7C2C = 1;    // $A701
    return load_battle_state();    // $A707
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A708
// $A708 battle_menu_thunk
// (body @ $A70D)

word battle_menu_thunk(void) {
    return battle_command_menu();    // $A710
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A711
// $A711 battle_phase_dispatch
// (body @ $A716)

word battle_phase_dispatch(void) {
    return (*(*(word*)(((battle_phase << 1) + battle_phase_handlers))))();    // $A720
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A721
// $A721 draw_battle_cmd_window
// (body @ $A726)

word draw_battle_cmd_window(void) {
    call_in_bank(2, 244, 0xBE95, 17, 3, 13, 25);    // $A733
    local11 = mem_785B;    // $A73A
    local10 = (mem_785B + 325);    // $A741
    vm_syscall(3, 0, 3);    // $A745
    read_banked_data(2, 250, 0xB742, local11, 130);    // $A754
    read_banked_data(2, 250, 0xB74F, (local11 + 130), 65);    // $A766
    read_banked_data(2, 250, 0xB74F, (local11 + 195), 130);    // $A779
    memset(local10, 0x0145, 44);    // $A783
    vm_syscall(8, 17, 3, 13, 25, local11, local10, 235);    // $A793
    return vm_syscall(3, 0, 1);    // $A79E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A79F
// $A79F draw_officer_prompt
// (body @ $A7A4)

word draw_officer_prompt(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $A7AB
    return draw_fmt(msg_position_where, draw_entity_name(arg1, 1));    // $A7BD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A7BE
// $A7BE link_unit_to_battle
// (body @ $A7C3)

word link_unit_to_battle(word arg1, word arg2) {
    local11 = list_tail(arg1);    // $A7CF
    if (is_list_head(arg2)) {    // $A7D5
    *(word*)(arg2) = arg1;    // $A7DA
    mem_7BF9 = arg2;    // $A7DC
    phi_ret_a7e8 = arg2;    // $A7DF
    } else {
    *(word*)(local11) = arg2;    // $A7E4
    *(word*)(arg2) = 0;    // $A7E7
    phi_ret_a7e8 = 0;    // $A7E7
    }
L_A7E8:
    return phi_ret_a7e8;    // $A7E8
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A7E9
// $A7E9 get_field3_hinib
// (body @ $A7EE)

word get_field3_hinib(word arg1) {
    return (*(byte*)((arg1 + 3)) & 240);    // $A7F5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A7F6
// $A7F6 draw_selected_officers
// (body @ $A7FB)

word draw_selected_officers(void) {
    local10 = 0x7A0F;    // $A7FE
    *(byte*)(fp - 1) = 0;    // $A800
    *(byte*)&local11 = 0;    // $A804
    while (*(word*)(local10)) {    // $A856
        if (*(byte*)((*(byte*)(fp - 1) + 0x7926))) {    // $A812
        set_cursor_xy_signed(((((unsigned)*(byte*)&local11 / (unsigned)6) * 13) + 54), ((((unsigned)*(byte*)&local11 % (unsigned)6) << 4) + 24));    // $A829
        draw_fmt(0xBDB7, draw_entity_name(*(word*)(local10), 1), *(word*)((*(word*)(local10) + 12)));    // $A83E
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A846
        }
L_A849:
        local10 = (local10 + 2);    // $A84B
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A852
    }
    return *(word*)(local10);    // $A85B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A85C
// $A85C build_deploy_list
// (body @ $A861)

word build_deploy_list(word arg1) {
    *(byte*)(fp - 1) = 0;    // $A862
    while (arg1) {    // $A885
        if (is_list_head(arg1)) goto L_A882;    // $A86D
        *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F)) = arg1;    // $A87A
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A87F
L_A882:
        arg1 = *(word*)(arg1);    // $A884
    }
    return *(byte*)(fp - 1);    // $A88C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A88D
// $A88D recruit_attempt_result
// (body @ $A892)

word recruit_attempt_result(word arg1, word arg2) {
    if (is_captive_of(arg1, battle_active_unit)) goto L_A8AC;    // $A8A1
    if (get_field3_hinib(arg1)) {    // $A8A9
L_A8AC:
    return 0;    // $A8AD
    }
L_A8AE:
    if ((!(((unsigned)vm_rng_mod(arg2) <= (unsigned)calc_recruit_score(arg1))))) return 1;    // $A8C3
    return 2;    // $A8C9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A8CA
// $A8CA draw_prompt_a8ca
// (body @ $A8CF)

word draw_prompt_a8ca(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $A8D6
    set_cursor_in_window(0, 0);    // $A8DC
    phi_ret_a8ed = *(byte*)&arg1;    // $A8E3
    if (phi_ret_a8ed) goto L_A8ED;    // $A8E3
    phi_ret_a8ed = read_button_p0(msg_a_secret_pact_existed_so);    // $A8E9
L_A8ED:
    return phi_ret_a8ed;    // $A8ED
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A8EE
// $A8EE is_recruitable
// (body @ $A8F3)

word is_recruitable(word arg1) {
    if (!(!(is_list_head(arg1)))) return 0;    // $A8F8
    if (!((*(byte*)((arg1 + 7)) != *(byte*)((battle_active_unit + 7))))) goto L_A933;    // $A908
    if ((!(((*(byte*)((arg1 + 7)) != ((unsigned)(battle_side_records - 0x71D4) / (unsigned)34)) || (*(byte*)((arg1 + 7)) == ((unsigned)(conquest_target_prov - 0x71D4) / (unsigned)34)))))) return 1;    // $A92E
    return 0;    // $A934
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A935
// $A935 draw_officer_select_page
// (body @ $A93A)

word draw_officer_select_page(word arg1) {
    vm_syscall(7, 18, 4, 11, 23, 0, 0);    // $A943
    *(byte*)&local11 = 0;    // $A948
    *(byte*)(fp - 1) = 0;    // $A94C
    local10 = *(word*)(((arg1 << 1) + 0x7A0F));    // $A956
    goto L_A9A0;    // $A957
L_A95A:
    set_cursor_clamped(20, ((*(byte*)(fp - 1) << 1) + 6));    // $A962
    draw_fmt(0xBDE3, draw_entity_name(local10, 2));    // $A970
    set_cursor_clamped(21, ((*(byte*)(fp - 1) << 1) + 7));    // $A97C
    draw_fmt(0xBDE8, draw_entity_name(local10, 3));    // $A98A
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A992
    local10 = *(word*)(local10);    // $A997
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A99C
L_A9A0:
    if (!(local10)) goto L_A9AC;    // $A9A1
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)10)) goto L_A95A;    // $A9A9
L_A9AC:
    return *(byte*)&local11;    // $A9AF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $A9B0
// $A9B0 select_officer_menu
// (body @ $A9B5)

word select_officer_menu(word arg1) {
    *(byte*)&local11 = 0;    // $A9B6
L_A9B9:
    *(byte*)(fp - 1) = draw_officer_select_page(*(byte*)&local11);    // $A9C1
    set_cursor_clamped(18, 25);    // $A9C8
    read_button_p0(msg_select_whom);    // $A9CF
    *(byte*)(fp - 3) = menu_grid_select(0xBDF9, *(byte*)(fp - 1), 18, 6, 0, 2, *(byte*)(fp - 1), 1);    // $A9E8
    if (!((menu_grid_select(0xBDF9, *(byte*)(fp - 1), 18, 6, 0, 2, *(byte*)(fp - 1), 1) == 1))) goto L_AA6D;    // $A9EE
    if ((!(((unsigned)*(byte*)&arg1 > (unsigned)10)))) return 0;    // $A9F6
    vm_syscall(7, 18, 25, 11, 2, 0, 0);    // $AA04
    set_cursor_clamped(20, 24);    // $AA0C
    read_button_p0(msg_next);    // $AA13
    set_cursor_clamped(20, 25);    // $AA1B
    read_button_p0(0xBDFF);    // $AA22
    *(byte*)&local10 = menu_grid_select(0xBE08, 2, 19, 25, 0, 1, 2, 0);    // $AA36
    if (!((*(byte*)&local10 == 1))) goto L_AA6B;    // $AA3E
    if (((unsigned)(*(byte*)&local11 + 10) < (unsigned)*(byte*)&arg1)) {    // $AA4B
    } else {
    }
L_AA58:
    *(byte*)&local11 = 0;    // $AA58
    vm_syscall(7, 18, 25, 11, 2, 0, 0);    // $AA64
    goto L_A9B9;    // $AA68
L_AA6B:
    return 0;    // $AA6C
L_AA6D:
    return *(word*)(((((*(byte*)&local11 + *(byte*)(fp - 3)) - 1) << 1) + 0x7A0F));    // $AA7D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AA7E
// $AA7E do_recruit_officer
// (body @ $AA83)

word do_recruit_officer(word arg1, word arg2) {
    *(byte*)&local4 = 1;    // $AA84
    *(byte*)(fp - 9) = build_deploy_list(arg1);    // $AA8C
    *(byte*)&local7 = (((unsigned)*(byte*)(fp - 9) > (unsigned)18) ? 0 : 1);    // $AA9D
    *(byte*)(fp - 13) = ((unsigned)*(byte*)(fp - 9) / (unsigned)18);    // $AAA6
    if (*(byte*)(fp - 9)) goto L_AAB7;    // $AAAC
    return show_battle_number(0xBE09);    // $AAB6
L_AAB7:
    *(byte*)(fp - 11) = ((*(byte*)&arg2 & 1) ? 0 : 1);    // $AAC4
    *(byte*)&local6 = 0;    // $AAC8
L_AACB:
    close_window();    // $AAD2
    call_in_bank(2, 238, 0xB014, 0);    // $AADE
    draw_battle_cmd_window();    // $AAE2
    local11 = select_officer_menu(*(byte*)(fp - 9));    // $AAED
    call_in_bank(2, 244, 0xBEE8, 17, 3, 13, 25);    // $AAFB
    call_in_bank(2, 238, 0xB014, 1);    // $AB07
    if (local11) goto L_AB10;    // $AB0C
    return local11;    // $AB0F
L_AB10:
    if (is_recruitable(local11)) goto L_AB1F;    // $AB15
    *(byte*)&local4 = 0;    // $AB19
    goto L_AACB;    // $AB1C
L_AB1F:
    local8 = min16(*(word*)(((*(byte*)(fp - 11) << 1) + 0x7C19)), 99);    // $AB2F
    call_in_bank(2, 244, 0xA5AA);    // $AB37
    local9 = set_cursor_clamped_cbe0(msg_offer_how_much_gold, 0, local8);    // $AB44
    if ((local9 == 1)) goto L_AACB;    // $AB49
    read_button_p0(0xBE31);    // $AB4F
    if (!(call_in_bank(2, 238, 0xB02C))) goto L_AACB;    // $AB5E
    mem_7D1D = 1;    // $AB62
    *(word*)(((*(byte*)(fp - 11) << 1) + 0x7C19)) = (*(word*)(((*(byte*)(fp - 11) << 1) + 0x7C19)) - local9);    // $AB72
    *(byte*)&local5 = recruit_attempt_result(local11, local9);    // $AB79
    if (!(((unsigned)recruit_attempt_result(local11, local9) < (unsigned)2))) goto L_ABC0;    // $AB7E
    draw_prompt_a8ca(*(byte*)&local5);    // $AB85
    unit_defect(local11);    // $AB8A
    if (!(is_captive_of(local11, battle_active_unit))) goto L_ABA5;    // $AB9D
    goto L_ABAD;    // $ABA2
L_ABA5:
L_ABAD:
    *(byte*)(fp - 15) = (vm_rng_mod(20) + 80);    // $ABAD
    return set_unit_target_province(local11, *(byte*)((battle_active_unit + 7)), *(byte*)(fp - 15));    // $ABBF
L_ABC0:
    call_in_bank(2, 244, 0xA5AA);    // $ABC7
    read_button_p0(msg_failure);    // $ABCE
    read_button_p0(draw_entity_name(local11, 1));    // $ABD9
    read_button_p0(msg_remains_loyal);    // $ABE0
    return wait_blink(1);    // $ABE9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $ABEA
// $ABEA cmd_recruit
// (body @ $ABEF)

word cmd_recruit(void) {
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, battle_active_unit);    // $ABFD
    if (!(call_in_bank(2, 238, 0xAD12, battle_active_unit))) return show_battle_number(0xBE4C);    // $AC0E
    *(word*)(fp - 3) = ((*(byte*)(fp - 1) & 1) ? ai_path_cursor : mem_7BF9);    // $AC2A
    return do_recruit_officer(*(word*)(fp - 3), *(byte*)(fp - 1));    // $AC36
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AC37
// $AC37 list_has_deployed
// (body @ $AC3C)

word list_has_deployed(word arg1) {
    phi_val_ac54 = (arg1 + 2);    // $AC3E
    while (local11) {    // $AC54
        if (!(!(((*(byte*)((local11 + 3)) & 15) ? 0 : 1)))) return 1;    // $AC4E
        phi_val_ac54 = local11;    // $AC53
        local11 = *(word*)(phi_val_ac54);    // $AC55
    }
    return 0;    // $AC5B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AC5C
// $AC5C draw_battle_officer_row
// (body @ $AC61)

word draw_battle_officer_row(word arg1, word arg2) {
    local11 = *(word*)(((*(byte*)&arg1 << 1) + 0x7A0F));    // $AC6A
    *(byte*)&local10 = 18;    // $AC6D
    *(byte*)(fp - 5) = (((*(byte*)&arg1 & 7) << 1) + 6);    // $AC77
    set_cursor_clamped(*(byte*)&local10, *(byte*)(fp - 5));    // $AC82
    read_button_p0(0xBE5A);    // $AC89
    if (((*(byte*)((local11 + 3)) & 15) ? 0 : 1)) goto L_ACA4;    // $AC9A
L_ACA4:
    read_button_p0(0xBE5E);    // $ACA0
    draw_fmt(0xBE62, draw_entity_name(local11, 2));    // $ACAE
    set_cursor_clamped((*(byte*)&local10 + 1), (*(byte*)(fp - 5) + 1));    // $ACBC
    draw_fmt(0xBE67, draw_entity_name(local11, 3));    // $ACCA
    set_cursor_col_clamped(26);    // $ACD0
    draw_fmt(0xBE6C, ((unsigned)*(word*)((local11 + 12)) / (unsigned)100));    // $ACDE
    if (!(*(byte*)&arg2)) goto L_AD13;    // $ACE5
    set_cursor_clamped(*(byte*)&local10, (*(byte*)(fp - 5) + 1));    // $ACF1
    set_text_color_clamp3(4);    // $ACF6
L_AD13:
    read_button_p0((*(byte*)((*(byte*)&arg1 + 0x7926)) ? 0xBE73 : 0xBE75));    // $AD0F
    return read_button_p0(0xBE77);    // $AD1A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AD1B
// $AD1B draw_battle_officer_page
// (body @ $AD20)

word draw_battle_officer_page(word arg1, word arg2) {
    set_cursor_clamped(18, 4);    // $AD23
    read_button_p0(msg_name_soldr);    // $AD2A
    *(byte*)(fp - 1) = (*(byte*)&arg1 - 1);    // $AD32
    do {    // $AD35
        draw_battle_officer_row(*(byte*)(fp - 1), *(byte*)&arg2);    // $AD3D
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AD45
        if (!(*(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F)))) break;    // $AD51
    } while ((*(byte*)(fp - 1) & 7));    // $AD59
L_AD5C:
    return *(byte*)(fp - 1);    // $AD5F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AD60
// $AD60 select_deploy_officers
// (body @ $AD65)

word select_deploy_officers(word arg1, word arg2, word arg3) {
    call_in_bank(2, 238, 0xB014, 0);    // $AD6D
    draw_battle_cmd_window();    // $AD71
    *(byte*)&local10 = (((unsigned)*(byte*)&arg1 > (unsigned)8) ? 0 : 1);    // $AD81
    memset(select_flags, 233, 0);    // $AD8B
    *(word*)(fp - 13) = 6;    // $AD90
    *(byte*)&local9 = 0;    // $AD93
    *(byte*)(fp - 5) = draw_battle_officer_page(1, 1);    // $AD9C
    *(byte*)(fp - 3) = 1;    // $ADA0
L_ADA3:
    vm_syscall(7, 19, 23, 10, 2, 0, 0);    // $ADAC
    set_cursor_clamped(19, 23);    // $ADB4
    read_button_p0(0xBE87);    // $ADBB
    read_button_p0(arg3);    // $ADC0
    if ((*(byte*)(fp - 5) & 7)) goto L_ADD0;    // $ADC9
    goto L_ADD5;    // $ADCD
L_ADD0:
L_ADD5:
    *(byte*)(fp - 7) = (*(byte*)(fp - 5) & 7);    // $ADD5
    *(word*)(fp - 9) = list_scroll_select(*(byte*)(fp - 7), (fp - 13), 17, 6, 2);    // $ADEF
    switch (*(word*)(fp - 9)) {    // $ADF3
        case 65535: goto L_ADFC;    // $ADF3
        default: goto L_AEDC;    // $ADF3
    }    // $ADF3
L_ADFC:
    if (!((*(byte*)&local10 == 1))) goto L_AE08;    // $AE01
    goto L_AE73;    // $AE05
L_AE08:
    vm_syscall(7, 19, 23, 10, 2, 0, 0);    // $AE11
    set_cursor_clamped(19, 24);    // $AE19
    if (!(((unsigned)*(byte*)(fp - 5) <= (unsigned)8))) goto L_AE43;    // $AE22
    *(word*)(fp - 11) = (menu_grid_select(msg_next_end, 2, 18, 24, 6, 0, 1, 1) + 1);    // $AE36
    if (!((*(word*)(fp - 11) == 2))) goto L_AE75;    // $AE3C
    goto L_AE73;    // $AE40
L_AE43:
    if (!((*(byte*)(fp - 5) == *(byte*)&arg1))) goto L_AE63;    // $AE4C
    goto L_AE73;    // $AE60
L_AE63:
L_AE73:
    *(word*)(fp - 11) = menu_grid_select(msg_nxt_lst_ed, 3, 18, 24, 4, 0, 1, 1);    // $AE73
L_AE75:
    switch (*(word*)(fp - 11)) {    // $AE77
        case 1: goto L_AE88;    // $AE77
        case 2: goto L_AEAB;    // $AE77
        case 3: goto L_AEC7;    // $AE77
        default: goto L_ADA3;    // $AE77
    }    // $AE77
L_AE88:
L_AE8C:
    *(byte*)(fp - 3) = (*(byte*)(fp - 5) + 1);    // $AE8C
    vm_syscall(7, 18, 6, 11, 16, 0, 0);    // $AE98
    *(byte*)(fp - 5) = draw_battle_officer_page(*(byte*)(fp - 3), 1);    // $AEA5
    goto L_ADA3;    // $AEA8
L_AEAB:
    if ((*(byte*)(fp - 5) & 7)) goto L_AEB7;    // $AEB0
    phi_push_aebc = 8;    // $AEB4
    goto L_AEBC;    // $AEB4
L_AEB7:
    phi_push_aebc = (*(byte*)(fp - 5) & 7);    // $AEBB
L_AEBC:
    goto L_AE8C;    // $AEC4
L_AEC7:
    call_in_bank(2, 244, 0xBEE8, 17, 3, 13, 25);    // $AED4
    return *(byte*)&local9;    // $AEDB
L_AEDC:
    *(word*)(fp - 9) = (*(word*)(fp - 9) - 1);    // $AEDF
    local11 = *(word*)(((((*(byte*)(fp - 3) + *(word*)(fp - 9)) - 1) << 1) + 0x7A0F));    // $AEEE
    if (!(((*(byte*)((local11 + 3)) & 15) ? 0 : 1))) goto L_ADA3;    // $AEFC
    if (!(*(byte*)(((*(byte*)(fp - 3) + *(word*)(fp - 9)) + 0x7925)))) goto L_AF23;    // $AF0A
    *(byte*)&local9 = (*(byte*)&local9 - 1);    // $AF11
    goto L_AF42;    // $AF20
L_AF23:
    if ((*(byte*)&local9 == *(byte*)&arg2)) goto L_ADA3;    // $AF2C
    *(byte*)&local9 = (*(byte*)&local9 + 1);    // $AF33
L_AF42:
    *(byte*)(((*(byte*)(fp - 3) + *(word*)(fp - 9)) + 0x7925)) = 1;    // $AF42
    draw_battle_officer_row(((*(byte*)(fp - 3) + *(word*)(fp - 9)) - 1), 1);    // $AF4C
    goto L_ADA3;    // $AF50
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AF53
// $AF53 set_deploy_cursor
// (body @ $AF58)

word set_deploy_cursor(word arg1) {
    if (*(byte*)&arg1) goto L_AF64;    // $AF5B
    phi_val_af67 = ai_move_col;    // $AF61
    goto L_AF67;    // $AF61
L_AF64:
    phi_val_af67 = deploy_cursor;    // $AF64
L_AF67:
    battle_cursor_col = phi_val_af67;    // $AF67
    if (*(byte*)&arg1) goto L_AF76;    // $AF6D
    phi_val_af79 = ai_move_row;    // $AF73
    goto L_AF79;    // $AF73
L_AF76:
    phi_val_af79 = deploy_state;    // $AF76
L_AF79:
    battle_cursor_row = phi_val_af79;    // $AF79
    return phi_val_af79;    // $AF7C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $AF7D
// $AF7D deploy_units
// (body @ $AF82)

word deploy_units(void) {
    *(byte*)(fp - 11) = 0;    // $AF83
    local9 = 0x7BF5;    // $AF89
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA7F5, *(word*)((local9 + 4)), 0);    // $AF9A
    phi_ret_b0e4 = ((unsigned)*(byte*)(fp - 1) < (unsigned)10);    // $AFA2
    if (phi_ret_b0e4) {    // $AFA2
    phi_ret_b0e4 = list_has_undeployed(*(word*)((local9 + 2)));    // $AFAD
    if (phi_ret_b0e4) {    // $AFAD
    *(byte*)&local11 = (10 - *(byte*)(fp - 1));    // $AFB7
    do {    // $AFBA
        *(byte*)&local10 = select_deploy_officers(collect_officers(*(word*)((local9 + 2)), 1), *(byte*)&local11, 0xBEAA);    // $AFD6
        if (!(*(byte*)&local10)) return *(byte*)&local10;    // $AFDC
        call_in_bank(2, 244, 0xA5AA);    // $AFE7
    } while (!(call_in_bank(2, 238, 0xB02C)));    // $AFF6
    call_in_bank(2, 244, 0xBE5D, *(word*)((local9 + 2)), 0);    // $B005
    set_deploy_cursor(0);    // $B00A
    local8 = 0x7A0F;    // $B011
    *(byte*)&local10 = 0;    // $B013
    *(byte*)(fp - 3) = 0;    // $B017
    while (*(word*)(local8)) {    // $B0C5
        if (*(byte*)((*(byte*)&local10 + 0x7926))) {    // $B025
        draw_officer_prompt(*(word*)(local8));    // $B02B
        if (!(player_move_unit_input(*(word*)(local8), *(word*)((local9 + 2))))) continue;    // $B041
        if (*(word*)(battle_active_unit)) goto L_B05A;    // $B048
        if (is_list_head(*(word*)(local8))) goto L_B05A;    // $B052
        menu_state = *(word*)(local8);    // $B057
L_B05A:
        relink_unit_list(*(word*)((local9 + 2)), *(word*)(local8));    // $B068
        link_unit_to_battle(*(word*)((local9 + 4)), *(word*)(local8));    // $B073
        set_cell_flag(battle_cursor_col, battle_cursor_row, 0);    // $B080
        call_in_bank(2, 238, 0xADB2, *(word*)(local8));    // $B08E
        *(byte*)((*(word*)(local8) + 2)) = (*(byte*)((*(word*)(local8) + 2)) | 1);    // $B09A
        if (is_list_head(*(word*)(local8))) {    // $B0A2
        }
L_B0B4:
        call_in_bank(2, 238, 0xADB2, *(word*)(*(word*)(local8)));    // $B0B0
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B0B8
        }
L_B0BB:
        local8 = (local8 + 2);    // $B0BD
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $B0C2
    }
    close_window();    // $B0D1
    phi_ret_b0e4 = call_in_bank(2, 244, 0xBDF5, *(word*)((local9 + 2)));    // $B0E0
    }
    }
L_B0E4:
    return phi_ret_b0e4;    // $B0E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B0E5
// $B0E5 battle_command_menu
// (body @ $B0EA)

word battle_command_menu(void) {
    call_in_bank(2, 244, 0xA5AA);    // $B0F1
    set_cursor_in_window(1, 0);    // $B0F7
L_B102:
    read_button_p0(msg_1_re_inforce_2_switch);    // $B0FE
    local11 = menu_grid_select_in_window(0xBEEA, 2, 0, 0, 0, 2, 2, 1);    // $B110
    switch (local11) {    // $B112
        case 65535: goto L_B123;    // $B112
        case 1: goto L_B124;    // $B112
        case 2: goto L_B146;    // $B112
        default: goto L_B102;    // $B112
    }    // $B112
L_B123:
    return local11;    // $B123
L_B124:
    phi_ret_b145 = (call_in_bank(2, 244, 0xA82B, battle_active_unit) == 1);    // $B134
    if (phi_ret_b145) {    // $B134
    close_window();    // $B13E
    phi_ret_b145 = deploy_units();    // $B142
    }
L_B145:
    return phi_ret_b145;    // $B145
L_B146:
    phi_ret_b145 = cmd_recruit();    // $B149
    goto L_B145;    // $B149
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B14C
// $B14C battle_stub_b14c
// (body @ $B151)

word battle_stub_b14c(void) {
    return ?;    // $B151
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B152
// $B152 place_unit_on_grid
// (body @ $B157)

word place_unit_on_grid(word arg1, word arg2, word arg3, word arg4) {
    if (!(*(byte*)&arg4)) goto L_B244;    // $B15A
    if ((*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 15)) goto L_B1A9;    // $B16F
    if ((*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 32)) goto L_B1A9;    // $B185
    set_cell_flag(ai_move_col, ai_move_row, *(byte*)&arg1);    // $B194
    *(byte*)((arg2 + 18)) = ((ai_move_col << 4) | ai_move_row);    // $B1A7
    return ((ai_move_col << 4) | ai_move_row);    // $B1A8
L_B1A9:
    while (((unsigned)*(byte*)&local11 < (unsigned)6)) {    // $B239
        *(byte*)(fp - 1) = vm_rng_mod(6);    // $B1B2
        *(byte*)(fp - 5) = ai_move_col;    // $B1B8
        *(byte*)&local9 = ai_move_row;    // $B1BE
        if (sub_95FF((fp - 5), &local9, *(byte*)(fp - 1))) {    // $B1D1
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 15)) goto L_B235;    // $B1E6
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58)) == 3)) goto L_B235;    // $B1FB
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 32)) goto L_B235;    // $B211
        set_cell_flag(*(byte*)(fp - 5), *(byte*)&local9, *(byte*)&arg1);    // $B220
        *(byte*)((arg2 + 18)) = ((*(byte*)(fp - 5) << 4) | *(byte*)&local9);    // $B233
        return ((*(byte*)(fp - 5) << 4) | *(byte*)&local9);    // $B234
        }
L_B235:
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $B239
    }
    do {    // $B244
        *(byte*)(fp - 1) = vm_rng_mod(*(byte*)&arg3);    // $B24C
    } while (!((*(byte*)((*(byte*)(fp - 1) + 0x7D42)) != 255)));    // $B25B
    set_cell_flag(((unsigned)*(byte*)((*(byte*)(fp - 1) + 0x7D42)) >> 4), (*(byte*)((*(byte*)(fp - 1) + 0x7D42)) & 15), *(byte*)&arg1);    // $B278
    *(byte*)((arg2 + 18)) = *(byte*)((*(byte*)(fp - 1) + 0x7D42));    // $B288
    phi_ret_b2a7 = 0;    // $B29A
    if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : phi_ret_b2a7)) {    // $B29A
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 128);    // $B2A6
    phi_ret_b2a7 = *(byte*)((arg2 + 2));    // $B2A6
    }
L_B2A7:
    return phi_ret_b2a7;    // $B2A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B2AC
// $B2AC place_and_mark_unit
// (body @ $B2B1)

word place_and_mark_unit(word arg1, word arg2, word arg3) {
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 127);    // $B2B9
    place_unit_on_grid(*(byte*)&arg1, arg2, *(byte*)&arg3, 0);    // $B2C4
    call_in_bank(2, 238, 0xADB2, arg2);    // $B2D0
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $B2DB
    return *(byte*)((arg2 + 2));    // $B2DC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B2DD
// $B2DD place_units_loop
// (body @ $B2E2)

word place_units_loop(word arg1, word arg2, word arg3) {
    melee_target_col = deploy_cursor;    // $B2E5
    melee_target_row = deploy_state;    // $B2EB
    call_in_bank(2, 243, 0xABC3, ai_move_col, ai_move_row, 0);    // $B2FE
    while (arg2) {    // $B32E
        *(byte*)((arg2 + 18)) = 255;    // $B30C
        *(byte*)((arg2 + 17)) = 0;    // $B312
        *(byte*)&local10 = sub_98EB(arg3);    // $B318
        if (!(sub_98EB(arg3))) break;    // $B31B
        place_and_mark_unit(*(byte*)&arg1, arg2, *(byte*)&local10);    // $B327
        arg2 = *(word*)(arg2);    // $B32D
    }
L_B332:
    return arg2;    // $B332
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B333
// $B333 draw_deploy_msg
// (body @ $B338)

word draw_deploy_msg(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $B33F
    draw_fmt(0xBEEC, draw_entity_name(arg1, 1));    // $B34D
    return read_button_p0(msg_position_where_bef1);    // $B358
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B359
// $B359 find_province_home_cell
// (body @ $B35E)

word find_province_home_cell(word arg1) {
    *(byte*)(fp - 3) = (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1);    // $B367
    goto L_B3AB;    // $B36B
L_B36E:
    goto L_B39C;    // $B36F
L_B372:
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7E90)) == *(byte*)(fp - 3))) {    // $B388
    battle_cursor_col = *(byte*)(fp - 1);    // $B38E
    battle_cursor_row = *(byte*)&local11;    // $B394
    return *(byte*)&local11;    // $B397
    }
L_B398:
L_B39C:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B39C
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)13)) goto L_B372;    // $B3A4
L_B3AB:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $B3AB
    if (((unsigned)*(byte*)&local11 < (unsigned)12)) goto L_B36E;    // $B3B3
    return ((unsigned)*(byte*)&local11 < (unsigned)12);    // $B3B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B3B7
// $B3B7 deploy_unit_group
// (body @ $B3BC)

word deploy_unit_group(word arg1, word arg2, word arg3, word arg4) {
    find_province_home_cell(arg4);    // $B3BD
    local11 = arg1;    // $B3C2
    if (*(byte*)&arg3) {    // $B3C6
    }
L_B3CE:
    draw_deploy_msg(local11);    // $B3CA
    *(byte*)&local10 = 0;    // $B3CF
    while (local11) {    // $B44E
        *(byte*)((local11 + 17)) = 0;    // $B3DA
        *(byte*)((local11 + 18)) = 255;    // $B3E2
        if ((!((*(byte*)&local10 != *(byte*)&arg3)))) return (*(byte*)&local10 == *(byte*)&arg3);    // $B3EC
        if (!(player_move_unit_input(local11, arg4))) continue;    // $B3FD
        close_window();    // $B407
        set_cell_flag(battle_cursor_col, battle_cursor_row, *(byte*)&arg2);    // $B417
        call_in_bank(2, 238, 0xADB2, local11);    // $B423
        *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) | 1);    // $B42E
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $B433
        local11 = *(word*)(local11);    // $B438
        if (!(local11)) continue;    // $B43A
        if (!((*(byte*)&local10 != *(byte*)&arg3))) continue;    // $B446
        draw_deploy_msg(local11);    // $B44A
    }
    return local11;    // $B452
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B453
// $B453 deploy_or_place_unit
// (body @ $B458)

word deploy_or_place_unit(word arg1, word arg2, word arg3, word arg4, word arg5) {
    if ((*(byte*)&arg2 & 1)) goto L_B4AA;    // $B45D
    if (is_unit_active(arg1)) {    // $B465
    if (*(byte*)(((*(byte*)&arg2 * 9) + 0x7BFD))) goto L_B4AA;    // $B472
    if ((arg1 == captured_commander)) goto L_B4AA;    // $B47A
    call_in_bank(2, 244, 0xBE5D, arg4, *(byte*)&arg5);    // $B489
    deploy_unit_group(arg1, *(byte*)&arg2, *(byte*)&arg3, arg4);    // $B497
    phi_ret_b4b4 = call_in_bank(2, 244, 0xBDF5, arg4);    // $B4A7
    } else {
    phi_ret_b4b4 = place_units_loop(*(byte*)&arg2, arg1, arg4);    // $B4B0
    }
L_B4B4:
    return phi_ret_b4b4;    // $B4B4
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B4B5
// $B4B5 relink_deployed_unit
// (body @ $B4BA)

word relink_deployed_unit(word arg1, word arg2, word arg3) {
    if ((!((!(arg2) || (*(byte*)((arg2 + 18)) != 255))))) return (*(byte*)((arg2 + 18)) == 255);    // $B4C6
    if (arg1->general) goto L_B4DD;    // $B4CD
    arg1->general = arg2;    // $B4D4
    local10 = *(word*)(arg2);    // $B4D7
    goto L_B4F1;    // $B4DA
L_B4DD:
    if (is_list_head(arg2)) {    // $B4E2
    local10 = *(word*)(arg2);    // $B4E7
    *(word*)(arg2) = arg1->general;    // $B4EC
L_B4F1:
    arg1->general = arg2;    // $B4F1
    arg2 = local10;    // $B4FE
    *(word*)(((((unsigned)*(byte*)&arg3 >> 1) << 1) + 0x7C27)) = local10;    // $B4FF
    }
L_B500:
    local11 = list_tail(arg1->general);    // $B50F
    while (arg2) {    // $B539
        if ((!((*(byte*)((arg2 + 18)) != 255)))) return (*(byte*)((arg2 + 18)) == 255);    // $B51B
        local10 = *(word*)(arg2);    // $B521
        *(word*)(((((unsigned)*(byte*)&arg3 >> 1) << 1) + 0x7C27)) = local10;    // $B52E
        *(word*)(local11) = arg2;    // $B531
        *(word*)(arg2) = 0;    // $B534
        local11 = arg2;    // $B536
        arg2 = local10;    // $B538
    }
    return arg2;    // $B53D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B53E
// $B53E relink_cell_unit
// (body @ $B543)

word relink_cell_unit(word arg1, word arg2, word arg3, word arg4) {
    if ((!((*(byte*)((arg2 + 18)) != 255)))) return (*(byte*)((arg2 + 18)) == 255);    // $B54B
    if (arg1->general) goto L_B562;    // $B552
    arg1->general = arg2;    // $B559
    local10 = *(word*)(arg2);    // $B55C
    goto L_B576;    // $B55F
L_B562:
    if (is_list_head(arg2)) {    // $B567
    local10 = *(word*)(arg2);    // $B56C
    *(word*)(arg2) = arg1->general;    // $B571
L_B576:
    arg1->general = arg2;    // $B576
    arg2 = local10;    // $B58B
    *(word*)((((((unsigned)*(byte*)&arg3 >> 1) * 12) + (*(byte*)&arg4 << 1)) + 0x7C45)) = local10;    // $B58C
    }
L_B58D:
    local11 = list_tail(arg1->general);    // $B59C
    while (arg2) {    // $B5CE
        if ((!((*(byte*)((arg2 + 18)) != 255)))) return (*(byte*)((arg2 + 18)) == 255);    // $B5A8
        local10 = *(word*)(arg2);    // $B5AE
        *(word*)((((((unsigned)*(byte*)&arg3 >> 1) * 12) + (*(byte*)&arg4 << 1)) + 0x7C45)) = local10;    // $B5C3
        *(word*)(local11) = arg2;    // $B5C6
        *(word*)(arg2) = 0;    // $B5C9
        local11 = arg2;    // $B5CB
        arg2 = local10;    // $B5CD
    }
    phi_ret_b5fd = *(word*)((((((unsigned)*(byte*)&arg3 >> 1) * 12) + (*(byte*)&arg4 << 1)) + 0x7C45));    // $B5E5
    if (phi_ret_b5fd) goto L_B5FD;    // $B5E5
    *(word*)((((((unsigned)*(byte*)&arg3 >> 1) * 12) + (*(byte*)&arg4 << 1)) + 0x7C2D)) = 0;    // $B5FC
    phi_ret_b5fd = 0;    // $B5FC
L_B5FD:
    return phi_ret_b5fd;    // $B5FD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B5FE
// $B5FE close_battle_subwindow
// (body @ $B603)

word close_battle_subwindow(void) {
    return call_in_bank(2, 244, 0xA3D7);    // $B60E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B60F
// $B60F deploy_side_units
// (body @ $B614)

word deploy_side_units(word arg1) {
    *(byte*)&local6 = 0;    // $B615
    local10 = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $B621
    *(word*)(fp - 11) = 0x7C19;    // $B625
    call_in_bank(2, 240, 0xB32A);    // $B62E
    *(byte*)&local9 = 0;    // $B633
    *(byte*)(fp - 7) = 0;    // $B637
    while (((unsigned)*(byte*)&local9 < (unsigned)6)) {    // $B71A
        *(word*)(fp - 9) = *(word*)(((((((unsigned)*(byte*)&arg1 >> 1) * 12) + (*(byte*)((*(byte*)&local9 + 0x78FF)) << 1)) + *(word*)(fp - 11)) + 20));    // $B656
        if (*(word*)(fp - 9)) {    // $B65A
        if (*(byte*)(fp - 7)) goto L_B692;    // $B660
        if ((ai_battle_target == 1)) {    // $B668
        call_in_bank(2, 244, 0xA5AA);    // $B672
        read_button_p0(msg_reinforce_ments_have_arrived_w);    // $B679
        close_battle_subwindow();    // $B67D
        close_window();    // $B687
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $B68F
        }
L_B692:
        local11 = *(word*)(((((((unsigned)*(byte*)&arg1 >> 1) * 12) + (*(byte*)((*(byte*)&local9 + 0x78FF)) << 1)) + *(word*)(fp - 11)) + 44));    // $B6AB
        *(byte*)(fp - 5) = sub_98EB(*(word*)(fp - 9));    // $B6B2
        deploy_or_place_unit(local11, *(byte*)&arg1, *(byte*)(fp - 5), *(word*)(fp - 9), (*(byte*)&arg1 ? 1 : 0));    // $B6CC
        relink_cell_unit(local10, local11, *(byte*)&arg1, *(byte*)((*(byte*)&local9 + 0x78FF)));    // $B6DF
        if (is_list_head(local11)) {    // $B6E8
        if ((*(byte*)((local11 + 18)) != 255)) {    // $B6F3
        close_window();    // $B6FD
        }
        }
L_B70F:
        call_in_bank(2, 238, 0xADB2, *(word*)(local11));    // $B70B
        *(byte*)&local6 = 1;    // $B710
        }
L_B713:
        *(byte*)&local9 = (*(byte*)&local9 + 1);    // $B717
    }
    return *(byte*)&local6;    // $B725
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B726
// $B726 deploy_reinforcement
// (body @ $B72B)

word deploy_reinforcement(word arg1, word arg2, word arg3) {
    local11 = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $B734
    *(byte*)(fp - 9) = sub_98EB(*(word*)((local11 + 2)));    // $B73D
    local8 = captured_commander;    // $B743
    if (((unsigned)ai_battle_target >= (unsigned)*(byte*)&arg2)) {    // $B74D
    if ((*(byte*)&arg1 == 1)) {    // $B755
    if (local8) {    // $B759
    if (*(byte*)(fp - 9)) {    // $B75F
    call_in_bank(2, 244, 0xA5AA);    // $B769
    if (arg3) goto L_B785;    // $B76E
    phi_b796_0 = 0xBF25;    // $B782
    draw_fmt(0xBF21, draw_entity_name(local8, 1));    // $B77B
    goto L_B796;    // $B782
L_B785:
    phi_b796_0 = 0xBF4A;    // $B793
L_B796:
    draw_fmt(0xBF46, draw_entity_name(local8, 1));    // $B78F
    read_button_p0(phi_b796_0);    // $B796
    close_battle_subwindow();    // $B79A
    close_window();    // $B7A4
    deploy_or_place_unit(local8, 0, *(byte*)(fp - 9), *(word*)((local11 + 2)), 0);    // $B7B3
    local10 = list_tail(mem_7BF9);    // $B7C5
    *(word*)(local10) = local8;    // $B7C8
    *(word*)(local8) = 0;    // $B7CB
    captured_commander = 0;    // $B7CD
    }
    }
    }
L_B7D0:
    if ((*(byte*)&arg1 == 3)) {    // $B7D5
    if (*(byte*)(fp - 9)) {    // $B7DB
    call_in_bank(2, 244, 0xA5AA);    // $B7E5
    draw_fmt(0xBF6F, draw_entity_name(*(word*)(*(word*)(local11)), 1));    // $B7F6
    read_button_p0(msg_army_has_arrived_w);    // $B7FD
    close_battle_subwindow();    // $B801
    }
    }
L_B80F:
    close_window();    // $B80B
    deploy_or_place_unit(arg3, *(byte*)&arg1, *(byte*)(fp - 9), *(word*)((local11 + 2)), 1);    // $B81D
    relink_deployed_unit(local11, arg3, *(byte*)&arg1);    // $B827
    return 1;    // $B82C
    }
L_B82D:
    return 0;    // $B82E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B82F
// $B82F run_deployment
// (body @ $B834)

word run_deployment(void) {
    *(byte*)(fp - 3) = 0;    // $B835
    *(word*)(fp - 7) = 0x7C19;    // $B83B
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $B888
        *(word*)(fp - 5) = call_in_bank(2, 238, 0xB97A, *(byte*)(fp - 1));    // $B850
        if (*(word*)(fp - 5)) goto L_B867;    // $B854
        if ((*(byte*)(fp - 1) != 1)) goto L_B884;    // $B85C
        if (!(*(word*)((*(word*)(fp - 7) + 68)))) goto L_B884;    // $B864
L_B867:
        switch (*(byte*)(fp - 1)) {    // $B86A
            case 0: goto L_B879;    // $B86A
            case 1: goto L_B894;    // $B86A
            case 2: goto L_B879;    // $B86A
            case 3: goto L_B894;    // $B86A
            default: goto L_B884;    // $B86A
        }    // $B86A
L_B879:
L_B881:
        *(byte*)(fp - 3) = deploy_side_units(*(byte*)(fp - 1));    // $B881
L_B884:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B888
        return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $B893
L_B894:
        *(byte*)&local11 = *(byte*)(((((unsigned)*(byte*)(fp - 1) >> 1) + *(word*)(fp - 7)) + 18));    // $B89F
        deploy_reinforcement(*(byte*)(fp - 1), *(byte*)&local11, *(word*)(fp - 5));    // $B8AC
        goto L_B881;    // $B8B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B8B3
// $B8B3 spend_battle_gold
// (body @ $B8B8)

word spend_battle_gold(word arg1) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((battle_active_unit + 18)) >> 4);    // $B8C0
    *(byte*)&local11 = (*(byte*)((battle_active_unit + 18)) & 15);    // $B8CB
    *(byte*)(fp - 3) = ((*(byte*)&arg1 & 3) ? 0 : 1);    // $B8DB
    if (!(!(is_valid_move_cell(*(byte*)(fp - 1), *(byte*)&local11, battle_cursor_col, battle_cursor_row)))) return 0;    // $B8F2
    if (sub_9A1E(*(byte*)(fp - 1), *(byte*)&local11, battle_cursor_col, battle_cursor_row)) goto L_B933;    // $B90B
    if (((unsigned)*(word*)(((*(byte*)(fp - 3) << 1) + 0x7C19)) < (unsigned)10)) {    // $B919
    show_battle_number(0xBF88);    // $B91F
    return 0;    // $B924
    }
L_B925:
    *(word*)(((*(byte*)(fp - 3) << 1) + 0x7C19)) = (*(word*)(((*(byte*)(fp - 3) << 1) + 0x7C19)) - 10);    // $B932
L_B933:
    return 1;    // $B934
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $B935
// $B935 draw_unit_detail
// (body @ $B93A)

word draw_unit_detail(word arg1) {
    call_in_bank(2, 238, 0xAC03);    // $B941
    *(byte*)(fp - 3) = (*(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7D58)) == 1);    // $B957
    if ((*(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7D58)) == 1)) {    // $B95A
    mem_7F60 = 1;    // $B95E
    call_in_bank(2, 238, 0xADB2, arg1);    // $B969
    mem_7F60 = 0;    // $B96E
    }
L_B971:
    *(byte*)(fp - 1) = *(byte*)((arg1 + 16));    // $B975
    *(byte*)&local11 = calc_loyalty_pct(arg1);    // $B97D
    set_cursor_in_window(0, 0);    // $B982
    if (is_list_head(arg1)) {    // $B98B
    read_button_p0(msg_ruler);    // $B991
    } else {
    *(word*)(fp - 5) = (*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + 1);    // $B9A3
    *(word*)(fp - 7) = (*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + 1);    // $B9B0
    draw_icon_2x2(*(word*)(fp - 5), *(word*)(fp - 7), 3);    // $B9BE
    set_cursor_in_window(2, 0);    // $B9C4
    draw_fmt(0xBF9F, draw_entity_name(*(word*)(get_officer_liege(arg1)), 2));    // $B9D8
    set_cursor_in_window(2, 1);    // $B9DE
    }
L_B9F6:
    draw_fmt(0xBFA2, draw_entity_name(*(word*)(get_officer_liege(arg1)), 3));    // $B9F2
    set_cursor_in_window(0, 2);    // $B9F8
    read_button_p0(draw_entity_name(arg1, 2));    // $BA03
    set_cursor_in_window(0, 3);    // $BA09
    read_button_p0(draw_entity_name(arg1, 3));    // $BA14
    set_cursor_in_window(8, 4);    // $BA1A
    if (is_list_head(arg1)) {    // $BA23
    read_button_p0(0xBFA5);    // $BA29
    } else {
    }
L_BA3B:
    draw_fmt(0xBFAA, *(byte*)((arg1 + 8)));    // $BA37
    set_cursor_in_window(8, 5);    // $BA3D
    draw_fmt(0xBFAF, *(byte*)(fp - 1));    // $BA48
    set_cursor_in_window(8, 6);    // $BA4E
    draw_fmt(0xBFB3, *(byte*)&local11);    // $BA59
    set_cursor_in_window(8, 7);    // $BA5F
    draw_fmt(0xBFB7, *(byte*)((arg1 + 4)));    // $BA6A
    set_cursor_in_window(8, 8);    // $BA70
    draw_fmt(0xBFBB, *(byte*)((arg1 + 5)));    // $BA7B
    wait_button_release_then_press();    // $BA7F
    if (*(byte*)(fp - 3)) {    // $BA85
    }
L_BA9B:
    call_in_bank(2, 238, 0xAED5, battle_cursor_col, battle_cursor_row);    // $BA97
    return close_window();    // $BAA6
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $BAA7
// $BAA7 draw_prompt_baa7
// (body @ $BAAC)

word draw_prompt_baa7(void) {
    call_in_bank(2, 244, 0xA5AA);    // $BAB3
    return read_button_p0(msg_view_whom_a_view_b);    // $BABE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $BABF
// $BABF battle_inspect_loop
// (body @ $BAC4)

word battle_inspect_loop(void) {
L_BAC5:
    *(byte*)&local11 = 0;    // $BAC5
L_BACB:
    draw_prompt_baa7();    // $BAC8
    *(word*)(fp - 5) = call_in_bank(2, 244, 0xBD03);    // $BAD6
    call_in_bank(2, 238, 0xB014, 1);    // $BAE0
    if (*(word*)(fp - 5)) goto L_BAED;    // $BAE6
    *(byte*)(fp - 3) = 0;    // $BAEA
L_BAED:
    switch (*(byte*)(fp - 3)) {    // $BAF0
    case 0:
        return *(byte*)(fp - 3);    // $BAF9
    default:
        if (!(spend_battle_gold(call_in_bank(2, 244, 0xA82B, battle_active_unit), *(word*)(fp - 5)))) goto L_BACB;    // $BB0F
        draw_unit_detail(*(word*)(fp - 5));    // $BB14
        goto L_BAC5;    // $BB19
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $BB1C
// $BB1C ai_deploy_units
// (body @ $BB21)

word ai_deploy_units(void) {
    *(byte*)&local9 = 1;    // $BB22
    *(word*)(fp - 5) = 0x7BF5;    // $BB28
    phi_val_bc01 = (*(word*)((*(word*)(fp - 5) + 2)) + 2);    // $BB2F
    while (*(word*)(fp - 3)) {    // $BC01
        if (!(is_list_head(*(word*)(fp - 3)))) goto L_BB46;    // $BB38
        if (((unsigned)*(word*)((*(word*)(fp - 3) + 12)) < (unsigned)0x07D0)) goto L_BBFF;    // $BB43
L_BB46:
        *(byte*)(fp - 1) = sub_98EB(*(word*)((*(word*)(fp - 5) + 2)));    // $BB4F
        if (!(((*(byte*)((*(word*)(fp - 3) + 3)) & 15) ? 0 : 1))) goto L_BBF9;    // $BB60
        if (!(*(byte*)(fp - 1))) goto L_BBF9;    // $BB66
        if (*(byte*)&local9) {    // $BB6C
        *(byte*)&local9 = 0;    // $BB70
        mem_7F61 = 1;    // $BB74
        }
L_BB84:
        call_in_bank(2, 238, 0xB229, 7, 1);    // $BB80
        if (*(word*)(battle_active_unit)) goto L_BB99;    // $BB88
        if (is_list_head(*(word*)(fp - 3))) goto L_BB99;    // $BB91
        menu_state = *(word*)(fp - 3);    // $BB96
L_BB99:
        relink_unit_list(*(word*)((*(word*)(fp - 5) + 2)), *(word*)(fp - 3));    // $BBA7
        select_mode = -128;    // $BBAD
        link_unit_to_battle(*(word*)((*(word*)(fp - 5) + 4)), *(word*)(fp - 3));    // $BBB7
        *(byte*)((*(word*)(fp - 3) + 2)) = (*(byte*)((*(word*)(fp - 3) + 2)) & 127);    // $BBC4
        place_unit_on_grid(0, *(word*)(fp - 3), *(byte*)(fp - 1), 1);    // $BBCD
        call_in_bank(2, 238, 0xADB2, *(word*)(fp - 3));    // $BBDA
        if (is_list_head(*(word*)(fp - 3))) {    // $BBE4
        call_in_bank(2, 238, 0xADB2, *(word*)(*(word*)(fp - 3)));    // $BBF2
        goto L_BC09;    // $BBF6
L_BBF9:
        if (!(*(byte*)(fp - 1))) break;    // $BBFC
L_BBFF:
        phi_val_bc01 = *(word*)(fp - 3);    // $BBFF
        *(word*)(fp - 3) = *(word*)(phi_val_bc01);    // $BC02
    }
        }
L_BC09:
    return *(word*)(fp - 3);    // $BC09
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank10.asm sub $BC0A
// $BC0A apply_recruit_cost
// (body @ $BC0F)

word apply_recruit_cost(void) {
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, battle_active_unit);    // $BC1D
    *(word*)(fp - 7) = *(word*)(((((*(byte*)(fp - 1) & 1) ? 0 : 1) << 1) + 0x7C19));    // $BC33
    if (is_captive_of(battle_target_unit, battle_active_unit)) goto L_BC53;    // $BC46
    if (!(get_field3_hinib(battle_target_unit))) goto L_BC57;    // $BC50
L_BC53:
    goto L_BC6A;    // $BC54
L_BC57:
    if (!(((unsigned)*(word*)(fp - 7) > (unsigned)99))) goto L_BC64;    // $BC5C
    goto L_BC6A;    // $BC61
L_BC64:
L_BC6A:
    *(word*)(fp - 5) = vm_rng_mod(*(word*)(fp - 7));    // $BC6A
    *(byte*)&local11 = recruit_attempt_result(battle_target_unit, *(word*)(fp - 5));    // $BC75
    if (!(((unsigned)recruit_attempt_result(battle_target_unit, *(word*)(fp - 5)) < (unsigned)2))) goto L_BCC1;    // $BC7A
    draw_prompt_a8ca(*(byte*)&local11);    // $BC81
    unit_defect(battle_target_unit);    // $BC88
    if (!(is_captive_of(battle_target_unit, battle_active_unit))) goto L_BCA5;    // $BC9D
    goto L_BCAD;    // $BCA2
L_BCA5:
L_BCAD:
    *(byte*)(fp - 3) = (vm_rng_mod(20) + 80);    // $BCAD
L_BCC1:
    set_unit_target_province(battle_target_unit, *(byte*)((battle_active_unit + 7)), *(byte*)(fp - 3));    // $BCBD
    *(word*)(((((*(byte*)(fp - 1) & 1) ? 0 : 1) << 1) + 0x7C19)) = (*(word*)(((((*(byte*)(fp - 1) & 1) ? 0 : 1) << 1) + 0x7C19)) - *(word*)(fp - 5));    // $BCD9
    return *(word*)(((((*(byte*)(fp - 1) & 1) ? 0 : 1) << 1) + 0x7C19));    // $BCDA
}
