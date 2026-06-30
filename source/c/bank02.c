// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A003
// $A003 draw_result_war
// (body @ $A008)

word draw_result_war(void) {
    read_button_p0(draw_entity_name(*(word*)(conquest_target_prov), 1));    // $A013
    return read_button_p0(msg_s_army_has_invaded_send);    // $A01E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A01F
// $A01F draw_result_msg1
// (body @ $A024)

word draw_result_msg1(void) {
    return read_button_p0(msg_switch_sides_when_we_invade);    // $A02B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A02C
// $A02C draw_result_msg2
// (body @ $A031)

word draw_result_msg2(void) {
    return read_button_p0(msg_a_great_hero_like_you);    // $A038
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A039
// $A039 draw_result_diplo
// (body @ $A03E)

word draw_result_diplo(void) {
    read_button_p0(draw_entity_name(*(word*)(diplo_target_ruler), 1));    // $A049
    return read_button_p0(msg_may_attack_strike_first);    // $A054
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A055
// $A055 draw_result_msg3
// (body @ $A05A)

word draw_result_msg3(void) {
    return read_button_p0(msg_as_agreed_you_ll_switch);    // $A061
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A062
// $A062 draw_result_msg4
// (body @ $A067)

word draw_result_msg4(void) {
    return read_button_p0(msg_surrender_now_or_bear_the);    // $A06E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A06F
// $A06F draw_result_troops
// (body @ $A074)

word draw_result_troops(void) {
    read_button_p0(msg_please_accept_our_gift_of);    // $A077
    return draw_fmt(msg_gold, develop_town_amt);    // $A085
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A086
// $A086 draw_result_msg5
// (body @ $A08B)

word draw_result_msg5(void) {
    return read_button_p0(msg_please_accept_our_princess_in);    // $A092
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A093
// $A093 draw_result_skill
// (body @ $A098)

word draw_result_skill(void) {
    read_button_p0(msg_let_s_launch_a_joint);    // $A09B
    return draw_fmt(0xBCDE, (record_to_province_index(duel_champions) + 1));    // $A0AF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0B0
// $A0B0 draw_result_msg6
// (body @ $A0B5)

word draw_result_msg6(void) {
    return read_button_p0(msg_let_s_ally_and_enjoy);    // $A0BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0BD
// $A0BD draw_banked_result_msg
// (body @ $A0C2)

word draw_banked_result_msg(void) {
    read_banked_data(2, 245, ((reward_type << 1) + 0xAC26), (fp - 52), 2);    // $A0D4
    read_banked_data(2, 245, *(word*)(fp - 52), (fp - 50), 50);    // $A0E4
    return read_button_p0((fp - 50));    // $A0F0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A0F1
// $A0F1 draw_random_flavor_msg
// (body @ $A0F6)

word draw_random_flavor_msg(void) {
    switch (vm_rng_mod(3)) {    // $A0FB
    case 0:
        phi_ret_a10b = draw_result_msg2();    // $A108
L_A10B:
        return phi_ret_a10b;    // $A10B
    case 1:
        phi_ret_a10b = draw_result_msg3();    // $A10F
        goto L_A10B;    // $A10F
    default:
        phi_ret_a10b = draw_result_msg1();    // $A115
        goto L_A10B;    // $A115
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A118
// $A118 draw_command_result_popup
// (body @ $A11D)

word draw_command_result_popup(void) {
    find_free_popup_pos((fp - 3), &local10);    // $A12C
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A140
    local11 = ((((unsigned)cmd_type >= (unsigned)7) && ((unsigned)cmd_type <= (unsigned)11)) ? cmd_target_officer : *(word*)(recruit_target_prov));    // $A15E
    set_cursor_in_window(0, 0);    // $A161
    draw_fmt(0xBD34, draw_entity_name(local11, 2));    // $A16F
    draw_fmt(0xBD38, draw_entity_name(local11, 3));    // $A17D
    cursor_x = (*(byte*)(fp - 3) + 1);    // $A185
    cursor_x_max = (*(byte*)(fp - 3) + 11);    // $A18C
    (*(*(word*)(((cmd_type << 1) + result_msg_handlers))))();    // $A198
    cursor_x = 2;    // $A19A
    cursor_x_max = 29;    // $A19F
    return 29;    // $A1A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A1A3
// $A1A3 highlight_recruit_targets
// (body @ $A1A8)

word highlight_recruit_targets(void) {
    local11 = 0x73F4;    // $A1AB
    local10 = 0;    // $A1AD
    while (((unsigned)local10 < (unsigned)41)) {    // $A1E7
        if ((get_province_owner(local11) == recruit_target_prov)) {    // $A1BA
        if (!(is_valid_recruit_province(local11, 0))) goto L_A1D2;    // $A1C3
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
// $A1EF cmd_incite_revolt
// (body @ $A1F4)

word cmd_incite_revolt(void) {
    map_sel_cursor = *(word*)((recruit_target_prov + 2));    // $A1F9
    *(byte*)(fp - 5) = 0;    // $A1FD
L_A203:
    highlight_recruit_targets();    // $A200
    draw_banner2();    // $A203
    draw_fmt_mode1(msg_send_reinforcements_from_where);    // $A209
    local11 = select_province_on_map(1);    // $A219
    if ((local11 != 1)) goto L_A253;    // $A21E
    draw_banner2();    // $A221
    draw_fmt_mode1(msg_cancel);    // $A227
    if (!(read_button_p0_cc69())) goto L_A203;    // $A22E
L_A231:
    if (*(byte*)(fp - 5)) goto L_A24B;    // $A234
    adjust_province_support(recruit_target_prov, -5);    // $A23C
L_A24B:
    adjust_affinity(active_ruler, recruit_target_prov, 5);    // $A247
    map_sel_cursor = 0;    // $A24C
    return 255;    // $A252
L_A253:
    local10 = province_index_to_ptr((local11 - 1));    // $A25A
    if (!(select_and_confirm_officers(local10, 0))) goto L_A203;    // $A261
    *(byte*)(fp - 5) = 1;    // $A265
    goto L_A231;    // $A268
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A26B
// $A26B prompt_officer_action
// (body @ $A270)

word prompt_officer_action(void) {
    draw_banner2();    // $A270
    draw_fmt_mode1_c69d(msg_was_captured, draw_entity_name(cmd_officer, 0));    // $A27F
    sfx_cancel();    // $A283
    find_free_popup_pos((fp - 3), &local10);    // $A295
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A2A9
    read_button_p0(msg_choose_which);    // $A2B0
    draw_fmt(0xBD83, (is_list_head(cmd_officer) ? 0xBD8A : 0xBD92));    // $A2CB
    read_button_p0(msg_2_behead);    // $A2D2
    local11 = menu_grid_select(0xBDA6, 2, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 2, 2, 0);    // $A2EC
    close_all_windows();    // $A2ED
    return local11;    // $A2F1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A2F2
// $A2F2 prompt_3option_action
// (body @ $A2F7)

word prompt_3option_action(void) {
    find_free_popup_pos((fp - 3), &local10);    // $A306
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A31A
    read_button_p0(msg_choose_which_1_accept_2);    // $A321
    local11 = menu_grid_select(0xBDDB, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 1, 3, 0);    // $A33B
    if ((cmd_type == 2)) {    // $A341
    if ((local11 == 1)) {    // $A347
    draw_face_or_icon(2, 21, (record_to_ruler_index(active_ruler) + 201));    // $A35F
    play_music_track(19);    // $A365
    set_sound_param_wrap(0);    // $A36A
    wait_n_frames(180);    // $A371
    do {    // $A375
        if (!(audio_is_playing_wrap())) break;    // $A378
    } while (!(read_button(0)));    // $A380
L_A383:
    play_record_theme(active_record);    // $A386
    }
    }
L_A38F:
    set_sound_param_wrap(1);    // $A38B
    return local11;    // $A390
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A391
// $A391 run_diplomacy_command
// (body @ $A396)

word run_diplomacy_command(void) {
    *(byte*)(fp - 3) = mem_7862;    // $A399
    if ((cmd_type != 5)) {    // $A3A1
    play_music_track(18);    // $A3A6
    }
L_A3AF:
    set_sound_param_wrap(1);    // $A3AB
    find_free_popup_pos(&local10, (fp - 5));    // $A3BE
    draw_map_popup(8);    // $A3CA
    draw_banner2();    // $A3CE
    draw_fmt(msg_master, draw_entity_name(*(word*)(recruit_target_prov), 0));    // $A3DF
    if (is_list_head(cmd_officer)) goto L_A403;    // $A3EA
L_A403:
    draw_fmt(msg_s_follower, draw_entity_name(*(word*)(get_officer_liege(cmd_officer)), 0));    // $A3FF
    draw_fmt(msg_has_brought_a_secret_letter, draw_entity_name(cmd_officer, 0));    // $A40F
    if (scan_records_for_flag()) {    // $A416
    draw_command_result_popup();    // $A419
    wait_blink(1);    // $A41D
    play_music_track(*(byte*)(fp - 3));    // $A425
    set_sound_param_wrap(1);    // $A42A
    close_all_windows();    // $A42E
    return 1;    // $A432
    }
L_A433:
    wait_blink(2);    // $A434
    do {    // $A438
    } while (read_button(0));    // $A43D
    close_window();    // $A447
    map_sel_cursor = cmd_target;    // $A44E
    draw_selection_cursors();    // $A451
    draw_command_result_popup();    // $A454
    if ((cmd_type != 6)) goto L_A4C1;    // $A45C
    find_free_popup_pos(&local10, (fp - 5));    // $A46E
    open_window(*(byte*)&local10, *(byte*)(fp - 5), 4);    // $A482
    set_cursor_in_window(3, 0);    // $A488
    draw_fmt_mode1(msg_push);    // $A48F
    set_cursor_in_window(2, 2);    // $A495
    draw_fmt_mode1(msg_button);    // $A49C
    wait_button_release_then_press();    // $A4A0
    if (cmd_result) goto L_A4AD;    // $A4A6
    phi_val_a4c4 = 1;    // $A4AA
    goto L_A4C4;    // $A4AA
L_A4AD:
    local11 = 2;    // $A4AE
    if (mem_7D4E) {    // $A4B2
    adjust_province_support(active_ruler, -3);    // $A4BA
    goto L_A4C5;    // $A4BE
L_A4C1:
    phi_val_a4c4 = prompt_3option_action();    // $A4C1
L_A4C4:
    local11 = phi_val_a4c4;    // $A4C4
    }
L_A4C5:
    guarded_call_c958();    // $A4C5
    map_sel_cursor = 0;    // $A4C9
    if ((cmd_type != 5)) {    // $A4D1
    play_music_track(*(byte*)(fp - 3));    // $A4D8
    }
L_A4E1:
    set_sound_param_wrap(1);    // $A4DD
    close_all_windows();    // $A4E1
    return local11;    // $A4E5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A4E6
// $A4E6 run_search_command
// (body @ $A4EB)

word run_search_command(void) {
    draw_map_popup(9);    // $A4F3
    draw_banner2();    // $A4F7
    draw_fmt(msg_master_be23, draw_entity_name(*(word*)(cmd_subtarget), 0));    // $A508
    if (is_list_head(cmd_officer)) goto L_A526;    // $A513
L_A526:
    draw_fmt(msg_s_follower_be30, draw_entity_name(active_lord, 0));    // $A522
    draw_fmt(msg_was_caught_carrying_a_secret, draw_entity_name(cmd_officer, 0));    // $A532
    if (scan_records_for_flag()) {    // $A539
    draw_command_result_popup();    // $A53C
    wait_blink(1);    // $A540
    close_all_windows();    // $A544
    return 1;    // $A548
    }
L_A549:
    find_free_popup_pos((fp - 3), &local10);    // $A558
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A56C
    read_button_p0(msg_read);    // $A573
    set_cursor_in_window(0, 1);    // $A579
    read_button_p0(msg_letter);    // $A580
    set_cursor_in_window(1, 5);    // $A586
    if (prompt_confirm()) goto L_A59B;    // $A58D
    ai_cmd_result = 0;    // $A591
    close_all_windows();    // $A594
    return 255;    // $A59A
L_A59B:
    close_all_windows();    // $A59B
    draw_command_result_popup();    // $A59E
    find_free_popup_pos((fp - 3), &local10);    // $A5B0
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A5C4
    read_button_p0(msg_which_1_ignore_2_seize);    // $A5CB
    local11 = menu_grid_select(0xBEA8, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 2), 0, 2, 3, 0);    // $A5E5
    close_all_windows();    // $A5E6
    return local11;    // $A5EA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A5EB
// $A5EB run_market_command
// (body @ $A5F0)

word run_market_command(void) {
    draw_map_popup(10);    // $A5F8
    draw_banner2();    // $A5FC
    draw_fmt(msg_master_we_ve_caught, draw_entity_name(*(word*)(cmd_subtarget), 0));    // $A60D
    if (is_list_head(cmd_officer)) goto L_A62B;    // $A618
L_A62B:
    draw_fmt(msg_s_follower_bec3, draw_entity_name(active_lord, 0));    // $A627
    draw_fmt(msg_transporting_gold_and_rice, draw_entity_name(cmd_officer, 0), develop_town_amt, develop_flood_amt);    // $A63D
    if (scan_records_for_flag()) {    // $A644
    wait_blink(1);    // $A648
    close_all_windows();    // $A64C
    return 1;    // $A650
    }
L_A651:
    find_free_popup_pos((fp - 3), &local10);    // $A660
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $A674
    read_button_p0(msg_choose_which_1_seize_2);    // $A67B
    local11 = menu_grid_select(0xBF2A, 3, (*(byte*)(fp - 3) + 1), (*(byte*)&local10 + 4), 0, 1, 3, 0);    // $A695
    close_all_windows();    // $A696
    return local11;    // $A69A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A69B
// $A69B launch_attack
// (body @ $A6A0)

word launch_attack(word arg1, word arg2) {
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - transfer_extra);    // $A6AB
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) - transfer_gold);    // $A6B7
    // ext_op clear_a_high16
    // ext_op umul32
    // ext_op ext_store_a_at_pop
    if (!(mem_7D50)) goto L_A729;    // $A6CC
    *(word*)((((coop_side * 12) + (*(byte*)&arg1 << 1)) + 0x7C2D)) = active_record;    // $A6E3
    add_word_capped(((coop_side << 1) + 0x7C19), transfer_extra, 0x7530);    // $A6F3
    local11 = (((coop_side << 1) << 1) + 0x7C1D);    // $A700
    // ext_op ext_pop_cmp
    // ext_op ext_load_b_frame
    // ext_op ext_store_a_indirect
    // ext_op ext_add32
    // ext_op ext_store_a_at_b
    // ext_op ext_store_a_indirect
    // ext_op ext_cmp_le32
    phi_ret_a77e = local11;    // $A71A
    if (phi_ret_a77e) {    // $A71A
    // ext_op ext_store_a_at_b
    phi_ret_a77e = 0x002DC6C0;    // $A726
    goto L_A77E;    // $A726
L_A729:
    conquest_target_prov = active_ruler;    // $A72C
    conquest_attacker_prov = active_record;    // $A732
    mem_7C1B = transfer_extra;    // $A738
    // ext_op ext_pop_to_a
    // ext_op ext_pop_cmp_tail
    local1 = transfer_extra;    // $A741
    battle_side_records = get_province_owner(work_record);    // $A74A
    retreat_prov = work_record;    // $A750
    battle_troop_counts = *(word*)((work_record + 8));    // $A758
    // ext_op clear_a_high16
    // ext_op umul32
    // ext_op ext_pop_cmp_tail
    hazard_param_a = wait_for_button_x6_d183(4);    // $A773
    hazard_param_b = wait_for_button_x6_d183(7);    // $A77B
    phi_ret_a77e = wait_for_button_x6_d183(7);    // $A77B
    }
L_A77E:
    return phi_ret_a77e;    // $A77E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A77F
// $A77F pull_march_officers
// (body @ $A784)

word pull_march_officers(word arg1) {
    local11 = *(word*)(((mem_7D68 << 1) + 0x7D52));    // $A78D
    unlink_record(active_record, local11);    // $A799
    if (!(mem_7D50)) goto L_A7E6;    // $A7A0
    local10 = (((coop_side * 12) + (*(byte*)&arg1 << 1)) + 0x7C45);    // $A7B3
    if (*(word*)(local10)) goto L_A7BF;    // $A7B6
L_A7BA:
    *(word*)(local10) = local11;    // $A7BB
    goto L_A7EA;    // $A7BC
L_A7BF:
    local9 = list_tail(*(word*)(local10));    // $A7CD
    if (is_list_head(local11)) {    // $A7D3
    *(word*)(local11) = *(word*)(local10);    // $A7D9
    *(word*)(local10) = local11;    // $A7DC
    local11 = local9;    // $A7DE
    } else {
    goto L_A7BA;    // $A7E3
L_A7E6:
    ai_path_cursor = local11;    // $A7E7
    }
L_A7EA:
    local10 = 0x7D52;    // $A7ED
    *(byte*)(fp - 7) = 0;    // $A7EF
    while (*(word*)(local10)) {    // $A830
        *(word*)((local9 + 12)) = (*(word*)((local9 + 12)) * 100);    // $A7FD
        mark_acted(local9);    // $A7FF
        if ((*(byte*)(fp - 7) != mem_7D68)) {    // $A80C
        unlink_record(active_record, local9);    // $A81A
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
// $A83A find_officer_skill_slot
// (body @ $A83F)

word find_officer_skill_slot(void) {
    *(byte*)(fp - 3) = record_to_province_index(active_record);    // $A846
    local11 = 0;    // $A84A
    do {    // $A84B
        if ((!((get_officer_skill_244(work_record, local11) != *(byte*)(fp - 3))))) return local11;    // $A861
        local11 = (local11 + 1);    // $A868
    } while (((unsigned)local11 < (unsigned)6));    // $A86C
    return ((unsigned)local11 < (unsigned)6);    // $A86F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A870
// $A870 update_diplomacy_on_attack
// (body @ $A875)

word update_diplomacy_on_attack(word arg1) {
    *(byte*)(fp - 1) = are_officers_bonded(arg1, active_ruler);    // $A87D
    *(word*)(fp - 3) = (*(byte*)(fp - 1) ? 15 : 5);    // $A88B
    *(word*)(fp - 5) = (*(byte*)(fp - 1) ? -10 : 0);    // $A899
    if (*(byte*)(fp - 1)) {    // $A89E
    if ((*(byte*)((arg1 + 33)) == record_to_ruler_index(active_ruler))) {    // $A8AF
    *(byte*)((arg1 + 33)) = 255;    // $A8B9
    *(byte*)((arg1 + 7)) = (*(byte*)((arg1 + 7)) | 2);    // $A8C1
    }
L_A8C2:
    if ((*(byte*)((active_ruler + 33)) == record_to_ruler_index(arg1))) {    // $A8D0
    *(byte*)((active_ruler + 33)) = 255;    // $A8DC
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 2);    // $A8E6
    }
    }
L_A8E7:
    if (is_province_bit_set(arg1, active_ruler)) {    // $A8EF
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 5);    // $A8F7
    *(word*)(fp - 5) = (*(word*)(fp - 5) - 5);    // $A8FE
    }
L_A909:
    break_alliance(arg1, active_ruler, 0);    // $A905
    adjust_province_support(active_ruler, *(word*)(fp - 5));    // $A90E
    return adjust_affinity(arg1, active_ruler, *(word*)(fp - 3));    // $A91C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A91D
// $A91D is_province_unconquerable
// (body @ $A922)

word is_province_unconquerable(word arg1) {
    return (!(is_province_flag_set(get_province_owner(arg1))) || is_field16_bit2(arg1));    // $A93C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $A93D
// $A93D execute_troop_move
// (body @ $A942)

word execute_troop_move(void) {
    *(byte*)(fp - 5) = ((*(word*)((active_record + 2)) == march_group) ? 1 : 0);    // $A953
    *(byte*)&local10 = is_province_unconquerable(active_record);    // $A95D
    *(byte*)(fp - 1) = find_officer_skill_slot();    // $A963
    pull_march_officers(*(byte*)(fp - 1));    // $A96A
    if (((screen_mode & 15) == 1)) {    // $A975
    reset_turn_counters();    // $A978
    }
L_A97E:
    redraw_map_w1();    // $A97B
    march_step_count = 48;    // $A980
    march_sprite_mode = 0;    // $A984
    wait_blink(1);    // $A988
    close_all_windows();    // $A98C
    animate_army_march(active_record, work_record);    // $A995
    if ((transfer_officer_count == mem_7D6A)) {    // $A9A2
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 16);    // $A9AF
    clear_officer_record(active_record);    // $A9BA
    }
L_A9CC:
    draw_province_owner_sprite(active_record);    // $A9C8
    if (*(byte*)(fp - 5)) {    // $A9CF
    if (((unsigned)list_count(*(word*)((active_record + 2))) > (unsigned)1)) {    // $A9DE
    }
L_A9EF:
    choose_province_officer(active_record);    // $A9EB
    set_field16_bit7(active_record);    // $A9F2
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 16);    // $AA00
    }
L_AA01:
    launch_attack(*(byte*)(fp - 1));    // $AA05
    *(word*)(fp - 3) = get_province_owner(work_record);    // $AA10
    if (mem_7D50) {    // $AA15
    if (*(byte*)&local10) goto L_AA2B;    // $AA1B
    *(byte*)((((coop_side << 1) * 9) + 0x7BFD)) = 0;    // $AA2A
L_AA2B:
    call_in_bank(2, 240, 0xAE78, 1);    // $AA33
    } else {
    update_diplomacy_on_attack(*(word*)(fp - 3));    // $AA3C
    mem_7C0F = *(byte*)&local10;    // $AA43
    *(byte*)((work_record + 15)) = record_to_ruler_index(active_ruler);    // $AA52
    *(word*)(fp - 7) = active_record;    // $AA56
    active_record = work_record;    // $AA5B
    select_command_officer(4);    // $AA5F
    active_record = *(word*)(fp - 7);    // $AA65
    ai_recruit_flag = is_province_unconquerable(work_record);    // $AA6F
    }
L_AA72:
    close_all_windows();    // $AA72
    return 0;    // $AA76
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AA77
// $AA77 count_grid_units
// (body @ $AA7C)

word count_grid_units(void) {
    local11 = 0;    // $AA7D
    local10 = 0;    // $AA7F
L_AA80:
    if (*(word*)((((coop_side * 12) + (local10 << 1)) + 0x7C2D))) {    // $AA8F
    local9 = *(word*)((((coop_side * 12) + (local10 << 1)) + 0x7C45));    // $AAA1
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
// $AABB check_march_capacity
// (body @ $AAC0)

word check_march_capacity(void) {
    mem_7D50 = 1;    // $AAC1
    call_in_bank(2, 240, 0xAE78, 0);    // $AACC
    if (same_d8ba(work_record, active_record)) {    // $AADA
    coop_side = 0;    // $AADE
    local10 = 0x7BF5;    // $AAE4
    } else {
    local10 = 0x7C07;    // $AAEC
    }
L_AAEE:
    *(byte*)&local11 = 5;    // $AAEE
    *(byte*)(fp - 1) = list_count(*(word*)((local10 + 4)));    // $AAF9
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + count_grid_units());    // $AB04
    if ((!(((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)))) return 0;    // $AB10
    return min16(5, (*(byte*)&local11 - *(byte*)(fp - 1)));    // $AB24
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AB25
// $AB25 update_diplomacy_on_recruit
// (body @ $AB2A)

word update_diplomacy_on_recruit(word arg1) {
    local11 = get_province_owner(work_record);    // $AB31
    *(byte*)(fp - 3) = are_officers_bonded(arg1, local11);    // $AB38
    *(word*)(fp - 5) = (*(byte*)(fp - 3) ? 15 : 5);    // $AB46
    *(word*)(fp - 7) = (*(byte*)(fp - 3) ? -10 : 0);    // $AB54
    if (*(byte*)(fp - 3)) {    // $AB59
    if ((*(byte*)((arg1 + 33)) == record_to_ruler_index(local11))) {    // $AB68
    *(byte*)((arg1 + 33)) = 255;    // $AB72
    *(byte*)((arg1 + 7)) = (*(byte*)((arg1 + 7)) | 2);    // $AB7A
    }
L_AB7B:
    if ((*(byte*)((local11 + 33)) == record_to_ruler_index(arg1))) {    // $AB87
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
    break_alliance(arg1, local11, 0);    // $ABB4
    adjust_province_support(arg1, *(word*)(fp - 7));    // $ABBB
    return adjust_affinity(local11, arg1, *(word*)(fp - 5));    // $ABC7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $ABC8
// $ABC8 gather_draft_officers
// (body @ $ABCD)

word gather_draft_officers(word arg1, word arg2) {
    local9 = min16(0x01F4, min16(((unsigned)province_total_troops(arg1) >> 1), transfer_troops));    // $ABE4
    clear_selection_flags();    // $ABEC
    *(byte*)(fp - 1) = collect_officers(arg1, 9);    // $ABFD
    *(byte*)&local11 = 0;    // $AC01
    local10 = 0;    // $AC05
    phi_val_ac45 = 0;    // $AC07
    goto L_AC45;    // $AC07
L_AC0A:
    local7 = *(word*)(((local8 << 1) + 0x7A0F));    // $AC11
    if (((unsigned)*(word*)((*(word*)(((local8 << 1) + 0x7A0F)) + 12)) < (unsigned)30)) goto L_AC43;    // $AC17
    if (is_field3_lonib_zero(local7)) {    // $AC1F
    select_flags[local8] = 1;    // $AC29
    mark_acted(local7);    // $AC2B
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
    redistrib_total = local10;    // $AC65
    }
L_AC68:
    return *(byte*)&local11;    // $AC6B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AC6C
// $AC6C cmd_recruit_officers
// (body @ $AC71)

word cmd_recruit_officers(void) {
    phi_val_acd1 = 0x7BE1;    // $AC74
    while (*(word*)(local10)) {    // $ACD1
        *(byte*)(fp - 5) = gather_draft_officers(local11, 4);    // $AC7D
        if (gather_draft_officers(local11, 4)) {    // $AC80
        if (is_province_flag_set(active_ruler)) goto L_ACBF;    // $AC8A
        if (is_province_flag_set(recruit_target_prov)) goto L_ACBF;    // $AC94
        draw_banner2();    // $AC97
        draw_fmt_mode1_c69d(msg_has_sent, draw_entity_name(*(word*)(recruit_target_prov), 0));    // $ACA8
L_ACBF:
        draw_fmt_mode1_c69d(msg_soldiers_w, draw_entity_name(active_lord, 0), redistrib_total);    // $ACBB
        redistrib_total = 0;    // $ACC0
        stage_march_group(local11, 0, *(byte*)(fp - 5));    // $ACC9
        return 1;    // $ACCE
        }
L_ACCF:
        phi_val_acd1 = (local10 + 2);    // $ACD0
        local10 = phi_val_acd1;    // $ACD1
        local11 = *(word*)(local10);    // $ACD4
    }
    adjust_province_support(recruit_target_prov, -5);    // $ACDD
    adjust_affinity(active_ruler, recruit_target_prov, 5);    // $ACE8
    return 0;    // $ACED
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $ACEE
// $ACEE cmd_persuade_officer
// (body @ $ACF3)

word cmd_persuade_officer(word arg1) {
    if (!(roll_percent((((unsigned)get_entity_namefield_byte(*(word*)(arg1), 1) >> 1) + 50)))) return 0;    // $AD04
    phi_val_ad69 = 0x7BE1;    // $AD0C
    while (*(word*)(local10)) {    // $AD69
        *(byte*)(fp - 5) = gather_draft_officers(local11, 5);    // $AD15
        if (gather_draft_officers(local11, 5)) {    // $AD18
        if (is_province_flag_set(active_ruler)) goto L_AD56;    // $AD22
        if (is_province_flag_set(arg1)) goto L_AD56;    // $AD2A
        draw_banner2();    // $AD2D
        draw_fmt_mode1(draw_entity_name(*(word*)(arg1), 0));    // $AD39
L_AD56:
        draw_fmt_mode1_c69d(msg_and_have_attacked_province_w, draw_entity_name(active_lord, 0), (record_to_province_index(work_record) + 1));    // $AD52
        stage_march_group(local11, 1, *(byte*)(fp - 5));    // $AD5C
        update_diplomacy_on_recruit(arg1);    // $AD61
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
// $AD72 highlight_recruit_targets2
// (body @ $AD77)

word highlight_recruit_targets2(word arg1) {
    local10 = 0x73F4;    // $AD7A
    local11 = 0;    // $AD7C
    while (((unsigned)local11 < (unsigned)41)) {    // $ADB4
        if ((get_province_owner(local10) == arg1)) {    // $AD87
        if (!(is_valid_recruit_province(local10, 0))) goto L_AD9F;    // $AD90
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
// $ADBC cmd_recruit_from_province
// (body @ $ADC1)

word cmd_recruit_from_province(word arg1) {
    map_sel_cursor = arg1->list_next;    // $ADC4
    highlight_recruit_targets2(arg1);    // $ADC8
    draw_banner2();    // $ADCC
    draw_fmt_mode1(msg_launch_joint_attack_from_where);    // $ADD2
    do {    // $ADD6
        local11 = select_province_on_map(1);    // $ADE2
        if ((local11 == 1)) {    // $ADE7
        map_sel_cursor = 0;    // $ADEB
        return 0;    // $ADEF
        }
L_ADF0:
        local10 = province_index_to_ptr((local11 - 1));    // $ADF7
    } while (!(select_and_confirm_officers(local10, 1)));    // $ADFE
    update_diplomacy_on_recruit(arg1);    // $AE02
    map_sel_cursor = 0;    // $AE07
    return 1;    // $AE0B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AE0C
// $AE0C cmd_transport
// (body @ $AE11)

word cmd_transport(word arg1) {
L_AE14:
    reset_turn_counters();    // $AE11
    local11 = select_target_province(6, 1, 0);    // $AE1B
    if (local11) goto L_AE32;    // $AE1D
    draw_banner2();    // $AE20
    draw_fmt_mode1(msg_struggle_through_by_ourselves);    // $AE26
    if (!(read_button_p0_cc69())) goto L_AE14;    // $AE2D
    return 0;    // $AE31
L_AE32:
    if ((local11 == arg1)) goto L_AE14;    // $AE35
    if (build_target_province_list(local11, 0)) goto L_AE49;    // $AE3E
    draw_command_msg(6);    // $AE42
    goto L_AE14;    // $AE46
L_AE49:
    select_mode = -128;    // $AE4B
    cmd_officer = select_one_officer(3, call_in_bank(2, 224, 0xBB75, work_record, 9), 2, 0, 27);    // $AE6E
    if (!(cmd_officer)) goto L_AE14;    // $AE74
    cmd_type = 5;    // $AE78
    cmd_target = *(word*)((local11 + 2));    // $AE7E
    cmd_result = (roll_percent(score_develop_arms(local11, cmd_officer)) ? 0 : 1);    // $AE96
    unlink_record(active_record, cmd_officer);    // $AEA6
    *(word*)((cmd_officer + 12)) = (*(word*)((cmd_officer + 12)) * 100);    // $AEB4
    *(word*)(cmd_officer) = 0;    // $AEB9
    captured_commander = cmd_officer;    // $AEBD
    mem_7C2B = 2;    // $AEC1
    return 1;    // $AEC5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $AEC6
// $AEC6 redistribute_loyalty
// (body @ $AECB)

word redistribute_loyalty(word arg1, word arg2) {
    local10 = arg2->troops;    // $AECE
    arg2->troops = 0;    // $AED3
    *(byte*)((arg2 + 16)) = 100;    // $AEDA
    phi_val_af03 = (arg1 + 2);    // $AEDD
    goto L_AF03;    // $AEDD
L_AEE0:
    if ((arg2 != local11)) {    // $AEE3
    local9 = min16((100 - arg2->troops), local10);    // $AEF4
    arg2->troops = (arg2->troops + local9);    // $AEFC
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
// $AF0E maybe_defect_officer
// (body @ $AF13)

word maybe_defect_officer(void) {
    if ((!(((unsigned)list_count(*(word*)((active_record + 2))) >= (unsigned)6)))) return ((unsigned)list_count(*(word*)((active_record + 2))) < (unsigned)6);    // $AF1F
    phi_val_af63 = *(word*)((active_record + 2));    // $AF28
    while (local10) {    // $AF63
        if ((*(byte*)((local10 + 8)) == 100)) {    // $AF31
        if (((unsigned)officer_rank_value(local10) < (unsigned)80)) {    // $AF43
        if (pred_active_undammed(local10)) {    // $AF4B
        if (!((get_entity_namefield_word(local10, 0) & get_entity_namefield_word(active_lord, 0)))) break;    // $AF5F
        }
        }
        }
L_AF62:
        phi_val_af63 = local10;    // $AF62
        local10 = *(word*)(phi_val_af63);    // $AF64
    }
L_AF69:
    if (!(local10)) return local10;    // $AF6A
    *(byte*)&local11 = record_to_ruler_index(active_ruler);    // $AF75
    *(byte*)(fp - 1) = 0;    // $AF79
    phi_val_af9f = (cmd_target + 2);    // $AF80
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
    if ((!(((unsigned)*(byte*)(fp - 1) <= (unsigned)((unsigned)list_count(*(word*)((cmd_target + 2))) >> 2))))) return ((unsigned)*(byte*)(fp - 1) > (unsigned)((unsigned)list_count(*(word*)((cmd_target + 2))) >> 2));    // $AFB7
    unlink_record(active_record, local10);    // $AFC6
    *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) & 247);    // $AFD3
    *(byte*)((local10 + 3)) = (*(byte*)((local10 + 3)) & 15);    // $AFDB
    if ((*(word*)((active_ruler + 4)) == local10)) {    // $AFE3
    *(word*)((active_ruler + 4)) = 0;    // $AFEC
    }
L_AFED:
    if ((*(byte*)((local10 + 2)) & 2)) {    // $AFF2
    phi_ret_b03b = dismiss_officer(cmd_target, local10);    // $B004
    } else {
    redistribute_loyalty(active_record, local10);    // $B00B
    *(byte*)((local10 + 10)) = *(byte*)((local10 + 7));    // $B015
    *(byte*)((local10 + 11)) = *(byte*)((local10 + 9));    // $B01C
    *(byte*)((local10 + 7)) = 255;    // $B023
    append_officer_to_pool(cmd_target, local10);    // $B02F
    *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) | 2);    // $B03A
    phi_ret_b03b = *(byte*)((local10 + 2));    // $B03A
    }
L_B03B:
    return phi_ret_b03b;    // $B03B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B03C
// $B03C process_defections
// (body @ $B041)

word process_defections(void) {
    *(byte*)(fp - 5) = get_lord_lead(active_ruler);    // $B048
    *(byte*)(fp - 9) = 0;    // $B04C
    phi_val_b0bc = (active_ruler + 2);    // $B053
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
    redistribute_loyalty(local8, local11);    // $B08B
    if ((*(byte*)((local11 + 2)) & 2)) {    // $B094
    unlink_record(local8, local11);    // $B0A0
    dismiss_officer(local8, local11);    // $B0AD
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
    sub_byte_floored(&local9, ((unsigned)(get_lord_lead(get_officer_liege(local11)) + *(byte*)((local11 + 4))) >> 1));    // $B0E9
    goto L_B07B;    // $B0F9
L_B0FC:
    if (!((*(byte*)((local11 + 3)) & 240))) goto L_B0B5;    // $B103
    goto L_B07B;    // $B10B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B10E
// $B10E pick_best_governor
// (body @ $B113)

word pick_best_governor(void) {
    local10 = 0;    // $B114
    *(byte*)&local8 = 0;    // $B116
    phi_val_b155 = active_record;    // $B11C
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
    *(word*)((active_ruler + 4)) = local10;    // $B164
    phi_ret_b165 = local10;    // $B164
    }
L_B165:
    return phi_ret_b165;    // $B165
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B166
// $B166 update_province_governance
// (body @ $B16B)

word update_province_governance(void) {
    pick_best_governor();    // $B16B
    return process_defections();    // $B171
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B172
// $B172 install_new_lord
// (body @ $B177)

word install_new_lord(void) {
    *(byte*)(fp - 7) = record_to_ruler_index(active_ruler);    // $B17E
    local10 = *(word*)((diplo_target_ruler + 2));    // $B186
    unlink_officer_from_list(diplo_target_ruler, local10);    // $B192
    *(byte*)((local10 + 14)) = *(byte*)(fp - 7);    // $B19C
    *(byte*)((local10 + 18)) = 255;    // $B1A4
    *(byte*)((local10 + 19)) = 255;    // $B1AC
    *(byte*)((local10 + 16)) = (*(byte*)((local10 + 16)) & 251);    // $B1B7
    phi_val_b201 = (local10 + 2);    // $B1BA
    while (local11) {    // $B201
        clear_officer_post(local11);    // $B1C5
        *(byte*)((local11 + 7)) = *(byte*)(fp - 7);    // $B1CF
        *(byte*)((local11 + 9)) = 1;    // $B1D4
        *(byte*)((local11 + 8)) = ((100 - ((unsigned)isqrt((officer_attr_diff(local11, active_lord) * 90)) >> 1)) - wait_for_button_x6_d183(20));    // $B1FF
        phi_val_b201 = local11;    // $B200
        local11 = *(word*)(phi_val_b201);    // $B202
    }
    link_officer_into_province(active_ruler, local10);    // $B212
    draw_province_owner_sprite(local10);    // $B21E
    *(word*)(diplo_target_ruler) = 0;    // $B226
    adjacency_table[record_to_ruler_index(diplo_target_ruler)] = 0;    // $B234
    active_officer_count = (active_officer_count - 1);    // $B239
    return active_officer_count;    // $B23C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B23D
// $B23D draw_officer_roster_page
// (body @ $B242)

word draw_officer_roster_page(word arg1, word arg2) {
    *(byte*)&local11 = record_to_ruler_index(active_ruler);    // $B249
    *(byte*)(fp - 1) = 0;    // $B24D
    local6 = 0x7BBF;    // $B253
    goto L_B344;    // $B254
L_B257:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg2)) goto L_B337;    // $B260
    local7 = *(word*)(local6);    // $B265
    *(byte*)&local10 = (*(byte*)((((unsigned)(local7 - 0x71D4) / (unsigned)34) + 0x600A)) & 15);    // $B275
    local9 = (((*(byte*)(fp - 1) & 1) * 14) + 2);    // $B280
    local8 = ((((unsigned)(*(byte*)(fp - 1) & 3) >> 1) << 1) + 23);    // $B28B
    call_in_bank(2, 240, 0xB2FE, local9, local8, *(byte*)&local10);    // $B299
    if (pred_debt_self(local7)) goto L_B2A9;    // $B2A2
    goto L_B2CE;    // $B2A6
L_B2A9:
    if (!(*(byte*)&arg1)) goto L_B2BE;    // $B2AC
    if (!(are_officers_bonded(active_ruler, local7))) goto L_B2CD;    // $B2B7
    goto L_B2CE;    // $B2BB
L_B2BE:
    if (is_province_bit_set(active_ruler, local7)) {    // $B2C6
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
// $B35C select_target_province
// (body @ $B361)

word select_target_province(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = multiselect_provinces(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, 1);    // $B372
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
// $B39F draw_roster_header
// (body @ $B3A4)

word draw_roster_header(word arg1, word arg2, word arg3) {
    vm_syscall(7, 2, 21, 28, 6, 0, 0);    // $B3AD
    set_cursor_clamped(2, 22);    // $B3B4
    call_in_bank(2, 240, 0xB1E1, *(byte*)&arg2);    // $B3C3
    return draw_officer_roster_page(*(byte*)&arg1, *(byte*)&arg3);    // $B3D3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B3D4
// $B3D4 highlight_valid_targets
// (body @ $B3D9)

word highlight_valid_targets(word arg1, word arg2, word arg3) {
    local10 = record_to_ruler_index(active_ruler);    // $B3E0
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
        if (!(is_province_bit_set(active_ruler, local8))) goto L_B436;    // $B42C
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
// $B475 multiselect_provinces
// (body @ $B47A)

word multiselect_provinces(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = collect_provinces(0);    // $B486
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg4)) {    // $B492
    draw_command_msg(((*(byte*)&arg4 == 1) ? 3 : 21));    // $B4A4
    return 0;    // $B4A9
    }
L_B4AA:
    clear_selection_flags();    // $B4B1
    highlight_valid_targets(*(byte*)&arg4, *(byte*)&arg2, -1);    // $B4BF
    redraw_map_w1();    // $B4C3
    *(word*)(fp - 9) = 0;    // $B4C7
    draw_roster_header(*(byte*)&arg3, *(byte*)&arg1, 0);    // $B4D2
    *(word*)(fp - 7) = 0;    // $B4D7
L_B4D9:
    *(word*)(fp - 5) = select_province_on_map(1);    // $B4E5
    if (!((*(word*)(fp - 5) == 1))) goto L_B57A;    // $B4EC
L_B4EF:
    if (read_button(0)) goto L_B4EF;    // $B4F4
    *(byte*)&local6 = 1;    // $B4F8
L_B4FB:
    set_cursor_clamped(7, 21);    // $B4FE
L_B509:
    read_button_p0(msg_a_select_b_cancel);    // $B505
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
        draw_roster_header(*(byte*)&arg3, *(byte*)&arg1, *(word*)(fp - 9));    // $B55F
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
    highlight_valid_targets(*(byte*)&arg4, *(byte*)&arg2, *(word*)(fp - 3));    // $B5CB
    goto L_B4D9;    // $B5CF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B5D2
// $B5D2 apply_multiprov_recruit
// (body @ $B5D7)

word apply_multiprov_recruit(word arg1, word arg2) {
    *(byte*)(fp - 3) = is_d8ba_zero(arg1);    // $B5DC
    phi_val_b617 = 0;    // $B5E0
    while (((unsigned)local11 < (unsigned)*(byte*)&arg2)) {    // $B617
        if (select_flags[local11]) {    // $B5E9
        local9 = *(word*)(((local11 << 1) + 0x7A0F));    // $B5F3
        unlink_record(active_record, local9);    // $B5FF
        relink_officer(arg1, local9);    // $B60C
        }
L_B615:
        mark_acted(local9);    // $B611
        phi_val_b617 = (local11 + 1);    // $B616
        local11 = phi_val_b617;    // $B617
    }
    deduct_develop_spend(active_record);    // $B625
    apply_develop_gain(arg1);    // $B62A
    if (*(word*)((active_record + 2))) goto L_B652;    // $B633
    clear_officer_record(active_record);    // $B640
L_B652:
    draw_province_owner_sprite(active_record);    // $B64E
    *(byte*)&local10 = select_flags;    // $B655
    local8 = officer_work_list;    // $B65B
    if (*(byte*)(fp - 3)) {    // $B65F
    set_field16_bit7(arg1);    // $B663
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) | 48);    // $B670
    draw_province_owner_sprite(arg1);    // $B679
    if (is_field16_bit2(active_record)) {    // $B684
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 4);    // $B68F
    }
L_B690:
    if ((cur_command == 112)) {    // $B696
    officer_select_keep = 1;    // $B69A
    }
L_B69D:
    choose_province_officer(arg1);    // $B6A5
    if ((cur_command == 112)) {    // $B6AF
    officer_select_keep = 0;    // $B6B3
    }
    }
L_B6B6:
    phi_ret_b709 = *(byte*)&local10;    // $B6B9
    if (phi_ret_b709) {    // $B6B9
    if ((cur_command == 112)) {    // $B6C2
    officer_select_keep = 1;    // $B6C6
    }
L_B6C9:
    choose_province_officer(active_record);    // $B6D3
    if ((cur_command == 112)) {    // $B6DD
    officer_select_keep = 0;    // $B6E1
    }
L_B6E4:
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 16);    // $B6EE
    if (list_position_status(local8)) goto L_B702;    // $B6F4
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $B701
L_B702:
    phi_ret_b709 = set_field16_bit7(active_record);    // $B705
    }
L_B709:
    return phi_ret_b709;    // $B709
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B70A
// $B70A stage_march_group
// (body @ $B70F)

word stage_march_group(word arg1, word arg2, word arg3) {
    local8 = get_province_owner(arg1);    // $B714
    local7 = (((*(byte*)&arg2 << 1) * 9) + 0x7BFE);    // $B71F
    *(word*)((local7 + 2)) = arg1;    // $B724
    *(word*)(local7) = local8;    // $B727
    adjust_province_support(local8, *(byte*)&arg3);    // $B72D
    *(byte*)&local11 = 0;    // $B732
    while (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)&arg3)) {    // $B790
        if (*(byte*)((*(byte*)(fp - 1) + 0x7926))) {    // $B740
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F));    // $B74C
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $B751
        mark_acted(local10);    // $B755
        *(word*)((local10 + 12)) = (*(word*)((local10 + 12)) * 100);    // $B761
        unlink_record(arg1, local10);    // $B76B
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
    local10 = cmd_officer;    // $B7AB
    adjust_affinity(conquest_target_prov, local8, 5);    // $B7B1
    goto L_B7BC;    // $B7B5
L_B7B8:
    local10 = active_lord;    // $B7BB
L_B7BC:
    adjust_affinity(*(word*)((local7 + -9)), local8, -10);    // $B7C4
    if (!(is_province_flag_set(local8))) goto L_B7DB;    // $B7D0
    if (is_field16_bit2(arg1)) {    // $B7D8
L_B7DB:
    } else {
    }
L_B7E0:
    *(byte*)((local7 + 8)) = 0;    // $B7E0
    *(byte*)((*(byte*)&arg2 + 0x7C2B)) = (6 - ((unsigned)(*(byte*)((local10 + 6)) + *(byte*)((active_ruler + 6))) / (unsigned)50));    // $B7FB
    return (6 - ((unsigned)(*(byte*)((local10 + 6)) + *(byte*)((active_ruler + 6))) / (unsigned)50));    // $B7FC
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B7FD
// $B7FD select_and_confirm_officers
// (body @ $B802)

word select_and_confirm_officers(word arg1, word arg2) {
    *(byte*)(fp - 1) = collect_officers(arg1, 9);    // $B80F
    select_mode = -128;    // $B814
    *(byte*)&local11 = officer_select_screen(0, *(byte*)(fp - 1), (*(byte*)&arg2 + 1), 4, 255, *(byte*)((*(byte*)&arg2 + 0xBFD2)), 255);    // $B83C
    if (((unsigned)*(byte*)&local11 > (unsigned)0)) {    // $B844
    draw_banner2();    // $B847
    set_cursor_clamped(8, 22);    // $B84D
    if (prompt_msg_confirm()) {    // $B854
    stage_march_group(arg1, *(byte*)&arg2, *(byte*)&local11);    // $B860
    return 1;    // $B865
    }
    }
L_B866:
    return 0;    // $B867
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B868
// $B868 adjust_officer_loyalty_ui
// (body @ $B86D)

word adjust_officer_loyalty_ui(word arg1, word arg2, word arg3) {
    if (!((*(byte*)&arg3 == 1))) goto L_B8E8;    // $B872
    local10 = (arg1->troops + arg2);    // $B87A
    local11 = (((unsigned)local10 > (unsigned)100) ? 100 : local10);    // $B888
L_B889:
    if (!(((unsigned)local11 < (unsigned)arg1->troops))) goto L_B90D;    // $B890
    *(byte*)(fp - 5) = (arg1->troops - local11);    // $B898
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op ext_load_b_frame
    // ext_op ext_add32
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op ext_load_b_frame
    // ext_op umul32
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op ext_load_b_frame
    // ext_op umul32
    // ext_op ext_load_b_frame
    // ext_op ext_add32
    // ext_op ext_load_b_frame
    // ext_op ext_mod32
    // ext_op ext_noop
    mem_7D04 = *(byte*)((arg1 + 16));    // $B8DA
    phi_val_b939 = (input_amount + *(byte*)(fp - 5));    // $B8E5
    goto L_B939;    // $B8E5
L_B8E8:
    set_cursor_clamped(3, 25);    // $B8EB
    local11 = set_cursor_clamped_cbe0(msg_how_many, 0, min16(100, (arg1->troops + arg2)));    // $B904
    if ((local11 != 1)) goto L_B889;    // $B909
    return (local11 == 1);    // $B90C
L_B90D:
    *(byte*)(fp - 5) = (local11 - arg1->troops);    // $B914
    *(byte*)((arg1 + 16)) = weighted_avg(*(byte*)((arg1 + 16)), arg1->troops, mem_7D04, *(byte*)(fp - 5));    // $B930
    phi_val_b939 = (input_amount - *(byte*)(fp - 5));    // $B938
L_B939:
    input_amount = phi_val_b939;    // $B939
    if (local11) goto L_B947;    // $B93D
    *(byte*)((arg1 + 16)) = 100;    // $B946
L_B947:
    arg1->troops = local11;    // $B94B
    return local11;    // $B94C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B94D
// $B94D calc_loyalty_gain
// (body @ $B952)

word calc_loyalty_gain(word arg1, word arg2) {
    if (arg1) goto L_B95D;    // $B953
    if (!(arg2)) return 50;    // $B957
    return min16(max16(mul_div(arg1, 100, (arg1 + arg2)), 1), 99);    // $B975
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B976
// $B976 calc_province_military_power
// (body @ $B97B)

word calc_province_military_power(word arg1) {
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
// $B9C6 sum_list_troops
// (body @ $B9CB)

word sum_list_troops(word arg1) {
    // ext_op ext_store_a_at_pop
    while (arg1) {    // $B9EC
        // ext_op clear_a_high16
        // ext_op ext_swap_ab
        // ext_op ext_pop_to_a
        // ext_op ext_add32
        // ext_op ext_store_a_at_pop
        arg1 = *(word*)(arg1);    // $B9EB
    }
    // ext_op ext_pop_to_a
    return arg1;    // $B9F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $B9F5
// $B9F5 sum_side_troops
// (body @ $B9FA)

word sum_side_troops(word arg1) {
    // ext_op ext_store_a_at_pop
    sum_list_troops(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)));    // $BA05
    // ext_op ext_swap_ab
    // ext_op ext_pop_to_a
    // ext_op ext_add32
    // ext_op ext_store_a_at_pop
    // ext_op ext_pop_to_a
    return sum_list_troops(*(word*)((((*(byte*)&arg1 + 1) * 9) + 0x7BF9)));    // $BA2D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA2E
// $BA2E sum_province_troops
// (body @ $BA33)

word sum_province_troops(word arg1) {
    return sum_list_troops(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)));    // $BA42
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA43
// $BA43 sum_both_sides_troops
// (body @ $BA48)

word sum_both_sides_troops(word arg1) {
    // ext_op ext_store_a_frame
    sum_side_troops(*(byte*)&arg1);    // $BA4C
    // ext_op sdiv32
    // ext_op ext_load_b_frame
    // ext_op ext_add32
    return sum_side_troops(*(byte*)&arg1);    // $BA66
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BA67
// $BA67 animate_march_arrival
// (body @ $BA6C)

word animate_march_arrival(word arg1, word arg2) {
    palette_copy_to_shadow(16, 4, 0xBFDD);    // $BA72
    vm_syscall(14);    // $BA77
    set_march_sound(1);    // $BA7C
    local11 = 0;    // $BA81
    do {    // $BA82
        local10 = ((local11 << 1) << 1);    // $BA85
        vm_syscall(9, 60, (arg1 + -4), (arg2 + -8), 0, (local10 + 132));    // $BA97
        vm_syscall(9, 61, (arg1 + 4), (arg2 + -8), 0, (local10 + 133));    // $BAAB
        vm_syscall(9, 62, (arg1 + -4), arg2, 0, (local10 + 134));    // $BABD
        vm_syscall(9, 63, (arg1 + 4), arg2, 0, (local10 + 135));    // $BACE
        play_sfx(6, 1);    // $BAD4
        wait_for_button_x6((msg_speed << 1));    // $BADD
        local11 = (local11 + 1);    // $BAE3
    } while (((unsigned)local11 < (unsigned)3));    // $BAE7
    hide_sprites(60, 4);    // $BAED
    set_march_sound(0);    // $BAF2
    palette_copy_to_shadow(16, 4, 0xBFE1);    // $BAFC
    return vm_syscall(14);    // $BB05
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank02.asm sub $BB06
// $BB06 highlight_attack_targets
// (body @ $BB0B)

word highlight_attack_targets(word arg1) {
    local11 = 0x73F4;    // $BB0E
    local10 = 0;    // $BB10
    while (((unsigned)local10 < (unsigned)41)) {    // $BB4C
        if (is_d8ba_zero(local11)) goto L_BB37;    // $BB19
        if ((local11 == active_record)) goto L_BB37;    // $BB21
        if (!(same_d8ba(local11, active_record))) goto L_BB37;    // $BB2C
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
