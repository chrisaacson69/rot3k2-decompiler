// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A003
// $A003 finish_diplomacy_command
// (body @ $A008)

word finish_diplomacy_command(void) {
    if (!(!(is_province_independent()))) return is_province_independent();    // $A00B
    redraw_flags = (redraw_flags | 15);    // $A015
    return enter_province_screen(active_record, 1);    // $A020
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A021
// $A021 select_envoy_b6
// (body @ $A026)

word select_envoy_b6(void) {
    officer_select_keep = 1;    // $A027
    select_mode = 1;    // $A02B
    return select_one_officer(3, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 10);    // $A04D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A04E
// $A04E cmd_break_alliance
// (body @ $A053)

word cmd_break_alliance(void) {
    local11 = select_target_province(1, 1, 0);    // $A061
    if (local11) {    // $A063
    draw_banner2();    // $A066
    draw_fmt_mode1_c69d(msg_your_alliance_with_has_been, draw_entity_name(*(word*)(local11), 0));    // $A075
    sfx_cancel();    // $A079
    }
L_A085:
    break_alliance(active_ruler, local11, 1);    // $A081
    return enter_province_screen(active_record, 1);    // $A08D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A08E
// $A08E execute_gift
// (body @ $A093)

word execute_gift(word arg1) {
    cmd_officer = select_envoy_b6();    // $A096
    begin_screen_transition();    // $A099
    if (!(cmd_officer)) return cmd_officer;    // $A09F
    redraw_map_w1();    // $A0A3
    draw_selection_cursors();    // $A0A6
    draw_banner2();    // $A0A9
    local11 = set_cursor_clamped_cbe0(msg_offer_how_much_gold, 100, min16(*(word*)((active_record + 8)), 0x03E8));    // $A0C3
    guarded_call_c958();    // $A0C4
    if (((local11 == 1))) return (local11 == 1);    // $A0CB
    mark_acted(cmd_officer);    // $A0D2
    cmd_type = 3;    // $A0D7
    cmd_target = arg1->list_next;    // $A0DD
    develop_town_amt = local11;    // $A0E1
    develop_flood_amt = 0;    // $A0E5
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - local11);    // $A0F1
    cmd_result = 0;    // $A0F3
    run_command_march();    // $A0FD
    if (((ai_cmd_result == 2) || (ai_cmd_result == 3))) {    // $A10E
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + local11);    // $A11A
    }
L_A11B:
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A126
    switch (cmd_result) {    // $A12D
    case 0:
        strcpy(0x7D7A, 0xB959);    // $A144
        strcat(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A154
        strcat(0x7D7A, 0xB973);    // $A15E
        draw_ruler_portrait_once();    // $A162
        phi_ret_a168 = sfx_cancel();    // $A165
L_A168:
        return phi_ret_a168;    // $A168
    case 1:
        strcpy(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A175
        strcat(0x7D7A, 0xB980);    // $A17F
        draw_ruler_portrait_once();    // $A183
        sfx_confirm();    // $A186
        *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + local11);    // $A192
        phi_ret_a168 = *(word*)((active_record + 8));    // $A193
        goto L_A168;    // $A193
    case 3:
        *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) + local11);    // $A19F
    default:
        phi_ret_a168 = draw_war_result();    // $A1AB
        goto L_A168;    // $A1AB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A1AE
// $A1AE cmd_gift
// (body @ $A1B3)

word cmd_gift(void) {
    local11 = select_target_province(2, 3, 0);    // $A1C1
    if (!(local11)) return enter_province_screen(active_record, 1);    // $A1C3
    if (((unsigned)*(word*)((active_record + 8)) < (unsigned)100)) {    // $A1D7
    enter_province_screen(active_record, 1);    // $A1DE
    return draw_command_msg(2);    // $A1E7
    }
L_A1E8:
    if (!(!(run_domestic_command(1)))) return run_domestic_command(1);    // $A1ED
    begin_screen_transition();    // $A1F1
    execute_gift(local11);    // $A1F5
    return finish_diplomacy_command();    // $A1FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A1FD
// $A1FD execute_threaten
// (body @ $A202)

word execute_threaten(word arg1) {
    cmd_officer = select_envoy_b6();    // $A205
    begin_screen_transition();    // $A208
    if (!(cmd_officer)) return cmd_officer;    // $A20E
    mark_acted(cmd_officer);    // $A215
    *(byte*)(fp - 1) = roll_percent(score_persuade(arg1, cmd_officer));    // $A226
    redraw_map_w1();    // $A229
    if (!(attempt_persuade(*(byte*)(fp - 1), 17, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 17, 2, 0);    // $A238
    cmd_type = 2;    // $A23D
    cmd_target = arg1->list_next;    // $A243
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A251
    run_command_march();    // $A25B
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A26A
    switch (cmd_result) {    // $A271
    case 0:
        strcpy(0x7D7A, 0xB996);    // $A284
        draw_ruler_portrait_once();    // $A288
        phi_ret_a28e = sfx_cancel();    // $A28B
L_A28E:
        return phi_ret_a28e;    // $A28E
    case 1:
        strcpy(0x7D7A, 0xB9C2);    // $A295
        strcat(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A2A5
        strcat(0x7D7A, 0xB9D5);    // $A2AF
        draw_ruler_portrait_once();    // $A2B3
        phi_ret_a28e = sfx_confirm();    // $A2B9
        goto L_A28E;    // $A2B9
    default:
        phi_ret_a28e = draw_war_result();    // $A2C7
        goto L_A28E;    // $A2C7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A2CA
// $A2CA cmd_threaten
// (body @ $A2CF)

word cmd_threaten(void) {
    local11 = select_target_province(3, 3, 1);    // $A2DD
    if (!(local11)) return enter_province_screen(active_record, 1);    // $A2DF
    if ((*(byte*)((active_ruler + 7)) & 2)) {    // $A2F2
    enter_province_screen(active_record, 1);    // $A2F9
    return draw_command_msg(19);    // $A303
    }
L_A304:
    if ((*(byte*)((active_ruler + 33)) != 255)) {    // $A30E
    enter_province_screen(active_record, 1);    // $A315
    return draw_command_msg(20);    // $A31F
    }
L_A320:
    if (!(!(run_domestic_command(1)))) return run_domestic_command(1);    // $A325
    begin_screen_transition();    // $A329
    execute_threaten(local11);    // $A32D
    return finish_diplomacy_command();    // $A334
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A335
// $A335 execute_propose_alliance
// (body @ $A33A)

word execute_propose_alliance(word arg1) {
    cmd_officer = select_envoy_b6();    // $A33D
    begin_screen_transition();    // $A340
    if (!(cmd_officer)) return cmd_officer;    // $A346
    mark_acted(cmd_officer);    // $A34D
    *(byte*)(fp - 1) = roll_percent(score_develop_politics(arg1, cmd_officer));    // $A35E
    redraw_map_w1();    // $A361
    if (!(attempt_persuade(*(byte*)(fp - 1), 19, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 19, 2, 0);    // $A370
    cmd_type = 1;    // $A375
    cmd_target = arg1->list_next;    // $A37B
    duel_champions = work_record;    // $A381
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A38F
    run_command_march();    // $A399
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A3A8
    switch (cmd_result) {    // $A3AF
    case 0:
        strcpy(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A3C8
        strcat(0x7D7A, 0xB9E5);    // $A3D2
        draw_ruler_portrait_once();    // $A3D6
        phi_ret_a3dc = sfx_cancel();    // $A3D9
L_A3DC:
        return phi_ret_a3dc;    // $A3DC
    case 1:
        strcpy(0x7D7A, 0xBA05);    // $A3E3
        strcat(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A3F3
        strcat(0x7D7A, 0xBA17);    // $A3FD
        draw_ruler_portrait_once();    // $A401
        phi_ret_a3dc = sfx_confirm();    // $A407
        goto L_A3DC;    // $A407
    default:
        phi_ret_a3dc = draw_war_result();    // $A415
        goto L_A3DC;    // $A415
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A418
// $A418 officers_share_skill_province
// (body @ $A41D)

word officers_share_skill_province(word arg1) {
    if (!(is_field15_set(arg1))) goto L_A427;    // $A422
    return 0;    // $A426
L_A427:
    *(byte*)&local9 = 0;    // $A428
    *(byte*)(fp - 5) = 0;    // $A42B
    goto L_A482;    // $A42F
L_A432:
    *(byte*)&local11 = get_officer_skill_244(work_record, *(byte*)(fp - 1));    // $A444
    if (!((get_officer_skill_244(work_record, *(byte*)(fp - 1)) != 255))) goto L_A47E;    // $A44B
    local10 = province_index_to_ptr(*(byte*)&local11);    // $A456
    if (is_d8ba_zero(local10)) goto L_A47E;    // $A45C
    if (!(same_d8ba(active_record, local10))) goto L_A471;    // $A467
    *(byte*)(fp - 5) = 1;    // $A46B
    goto L_A47E;    // $A46E
L_A471:
    if (!(same_d8ba(arg1, local10))) goto L_A47E;    // $A477
    *(byte*)&local9 = 1;    // $A47B
L_A47E:
L_A482:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A482
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_A432;    // $A48A
    if (!((!(*(byte*)(fp - 5)) || !(*(byte*)&local9)))) goto L_A49D;    // $A496
    phi_ret_a49e = 0;    // $A49A
    goto L_A49E;    // $A49A
L_A49D:
    phi_ret_a49e = 1;    // $A49D
L_A49E:
    return phi_ret_a49e;    // $A49E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A49F
// $A49F highlight_alliance_targets
// (body @ $A4A4)

word highlight_alliance_targets(word arg1) {
    work_record = 0x73F4;    // $A4A7
    local10 = 0;    // $A4AB
    while (((unsigned)local10 < (unsigned)41)) {    // $A512
        if (is_d8ba_zero(work_record)) goto L_A4E9;    // $A4B6
        if (same_d8ba(work_record, arg1->list_next)) goto L_A4E9;    // $A4C4
        if (is_field15_set(work_record)) goto L_A4E9;    // $A4CE
        if (same_d8ba(work_record, active_record)) goto L_A4E9;    // $A4DB
        if (officers_share_skill_province(arg1->list_next)) goto L_A4F8;    // $A4E6
L_A4E9:
        goto L_A503;    // $A4F5
L_A4F8:
L_A503:
        *(byte*)((work_record + 17)) = (*(byte*)((work_record + 17)) | 64);    // $A503
        local10 = (local10 + 1);    // $A506
        work_record = (work_record + 25);    // $A50D
    }
    native_vm_callback_bc2d();    // $A520
    draw_banner2();    // $A524
    draw_fmt_mode1(msg_invade_which_province);    // $A52A
    local11 = select_province_on_map(1);    // $A53A
    if (((local11 == 1))) return 0;    // $A53F
    local11 = (local11 - 1);    // $A546
    work_record = province_index_to_ptr(local11);    // $A54C
    return 1;    // $A550
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A551
// $A551 cmd_propose_alliance
// (body @ $A556)

word cmd_propose_alliance(void) {
    clear_stale_target();    // $A556
    if ((*(byte*)((active_ruler + 30)) != 255)) {    // $A563
    draw_banner2();    // $A566
    draw_fmt(msg_we_ve_already_promised_to, (*(byte*)((active_ruler + 31)) + 1), draw_entity_name(*(word*)(((*(byte*)((active_ruler + 30)) * 34) + 0x71D4)), 0));    // $A589
    if (!(read_button_p0_cc69())) return read_button_p0_cc69();    // $A590
    *(byte*)((active_ruler + 30)) = 255;    // $A59D
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 247);    // $A5A9
    }
L_A5AA:
    *(word*)(fp - 3) = select_target_province(4, 1, 0);    // $A5B8
    if (!(!(run_domestic_command(1)))) return run_domestic_command(1);    // $A5BF
    if (!(*(word*)(fp - 3))) goto L_A5D1;    // $A5C5
    if (highlight_alliance_targets(*(word*)(fp - 3))) goto L_A5DA;    // $A5CE
L_A5D1:
    return enter_province_screen(active_record, 1);    // $A5D9
L_A5DA:
    begin_screen_transition();    // $A5DA
    execute_propose_alliance(*(word*)(fp - 3));    // $A5DF
    return finish_diplomacy_command();    // $A5E6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A5E7
// $A5E7 execute_request_support
// (body @ $A5EC)

word execute_request_support(word arg1) {
    cmd_officer = select_envoy_b6();    // $A5EF
    begin_screen_transition();    // $A5F2
    if (!(cmd_officer)) return cmd_officer;    // $A5F8
    mark_acted(cmd_officer);    // $A5FF
    *(byte*)(fp - 1) = roll_percent(score_appoint(arg1, cmd_officer));    // $A610
    redraw_map_w1();    // $A613
    if (!(attempt_persuade(*(byte*)(fp - 1), 21, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 21, 2, 0);    // $A622
    cmd_type = 0;    // $A627
    cmd_target = arg1->list_next;    // $A62D
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A63B
    run_command_march();    // $A645
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A654
    switch (cmd_result) {    // $A65B
    case 0:
        strcpy(0x7D7A, 0xBA98);    // $A66E
        draw_ruler_portrait_once();    // $A672
        phi_ret_a678 = sfx_cancel();    // $A675
L_A678:
        return phi_ret_a678;    // $A678
    case 1:
        strcpy(0x7D7A, 0xBABE);    // $A67F
        strcat(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A68F
        strcat(0x7D7A, 0xBAD0);    // $A699
        draw_ruler_portrait_once();    // $A69D
        phi_ret_a678 = sfx_confirm();    // $A6A3
        goto L_A678;    // $A6A3
    default:
        phi_ret_a678 = draw_war_result();    // $A6B1
        goto L_A678;    // $A6B1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A6B4
// $A6B4 cmd_request_support
// (body @ $A6B9)

word cmd_request_support(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A6BE
    local11 = select_target_province(5, 2, 0);    // $A6D0
    if (!(local11)) return enter_province_screen(active_record, 1);    // $A6D2
    begin_screen_transition();    // $A6DE
    execute_request_support(local11);    // $A6E2
    return finish_diplomacy_command();    // $A6E9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A6EA
// $A6EA dispatch_command_b6
// (body @ $A6EF)

word dispatch_command_b6(void) {
    *(byte*)&local11 = ((unsigned)(cur_command & 240) >> 4);    // $A6F8
    *(byte*)(fp - 1) = (cur_command & 15);    // $A700
    switch (*(byte*)&local11) {    // $A706
    case 5:
        *(byte*)(fp - 3) = 0;    // $A718
        if (!((*(byte*)(fp - 1) != 3))) goto L_A75F;    // $A720
        if (is_list_head(*(word*)((active_record + 2)))) goto L_A75F;    // $A72D
        return draw_command_msg(0);    // $A735
    case 6:
        *(byte*)(fp - 3) = 1;    // $A737
        if (is_list_head(*(word*)((active_record + 2)))) goto L_A75F;    // $A744
        return draw_command_msg(0);    // $A74C
    case 8:
        return run_advisor_audience();    // $A750
    default:
        phi_ret_a75e = ((*(byte*)&local11 & 12) == 12);    // $A758
        if (phi_ret_a75e) {    // $A758
        phi_ret_a75e = draw_province_detail();    // $A75B
        }
L_A75E:
        return phi_ret_a75e;    // $A75E
L_A75F:
        return (*(*(word*)((((*(byte*)(fp - 3) * 10) + (*(byte*)(fp - 1) << 1)) + 0xBAE9))))();    // $A771
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A772
// $A772 select_target_officer
// (body @ $A777)

word select_target_officer(word arg1) {
    officer_select_keep = 1;    // $A778
    select_mode = 1;    // $A77C
    return select_one_officer(*(byte*)&arg1, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 0, 11);    // $A7A1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A7A2
// $A7A2 highlight_foreign_pick
// (body @ $A7A7)

word highlight_foreign_pick(word arg1) {
    local9 = 0x73F4;    // $A7AA
    local10 = 0;    // $A7AC
    while (((unsigned)local10 < (unsigned)41)) {    // $A7E1
        if (is_foreign_officer(local9)) {    // $A7B5
        if (is_d8ba_zero(local9)) goto L_A7CC;    // $A7BD
        } else {
        }
L_A7D6:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $A7D6
        local10 = (local10 + 1);    // $A7D9
        local9 = (local9 + 25);    // $A7DE
    }
    redraw_map_w1();    // $A7E8
    draw_banner2();    // $A7EB
    draw_fmt_mode1(arg1);    // $A7EF
    local11 = select_province_on_map(1);    // $A7FF
    if (((local11 == 1))) return 0;    // $A804
    cmd_target = province_index_to_ptr((local11 - 1));    // $A810
    return 1;    // $A814
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A815
// $A815 execute_incite_attack
// (body @ $A81A)

word execute_incite_attack(void) {
    *(byte*)(fp - 1) = roll_percent(score_attack(get_province_owner(cmd_target), cmd_target_officer, cmd_officer));    // $A831
    mark_acted(cmd_officer);    // $A837
    if (!(attempt_persuade(*(byte*)(fp - 1), 23, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 23, 2, 0);    // $A847
    cmd_type = 11;    // $A84C
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A85A
    run_command_march();    // $A864
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A873
    switch (cmd_result) {    // $A87A
    case 0:
        strcpy(0x7D7A, 0xBB32);    // $A88D
        strcat(0x7D7A, draw_entity_name(*(word*)(get_officer_liege(cmd_target_officer)), 0));    // $A8A3
        strcat(0x7D7A, 0xBB3C);    // $A8AD
        strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $A8BD
        draw_ruler_portrait_once();    // $A8C1
        phi_ret_a8c7 = sfx_cancel();    // $A8C4
L_A8C7:
        return phi_ret_a8c7;    // $A8C7
    case 1:
        strcpy(0x7D7A, 0xBB54);    // $A8CE
        draw_ruler_portrait_once();    // $A8D2
        phi_ret_a8c7 = sfx_confirm();    // $A8D8
        goto L_A8C7;    // $A8D8
    default:
        phi_ret_a8c7 = draw_war_result();    // $A8E6
        goto L_A8C7;    // $A8E6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A8E9
// $A8E9 setup_incite_attack
// (body @ $A8EE)

word setup_incite_attack(void) {
    *(byte*)(fp - 1) = collect_officers(cmd_target, 5);    // $A8FD
    if (collect_officers(cmd_target, 5)) goto L_A90B;    // $A900
    draw_command_msg(23);    // $A905
    return 0;    // $A90A
L_A90B:
    reset_turn_counters();    // $A90B
    officer_select_keep = 1;    // $A90F
    select_mode = -128;    // $A914
    cmd_target_officer = select_one_officer(0, *(byte*)(fp - 1), 0, 0, 12);    // $A92A
    begin_screen_transition();    // $A92D
    if (cmd_target_officer) {    // $A933
    cmd_officer = select_target_officer(1);    // $A93B
    begin_screen_transition();    // $A93E
    if (cmd_officer) {    // $A944
    redraw_map_w1();    // $A947
    }
    }
L_A94D:
    execute_incite_attack();    // $A94A
    return 1;    // $A94E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A94F
// $A94F cmd_incite_attack
// (body @ $A954)

word cmd_incite_attack(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $A959
    if (!(highlight_foreign_pick(mem_BB16))) return enter_province_screen(active_record, 1);    // $A964
    setup_incite_attack();    // $A970
    return finish_diplomacy_command();    // $A976
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A977
// $A977 execute_lure_officer
// (body @ $A97C)

word execute_lure_officer(void) {
    *(byte*)(fp - 1) = roll_percent(score_recruit(get_province_owner(cmd_target), cmd_target_officer, cmd_officer));    // $A993
    mark_acted(cmd_officer);    // $A999
    if (!(attempt_persuade(*(byte*)(fp - 1), 25, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 25, 2, 0);    // $A9A9
    cmd_type = 9;    // $A9AE
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $A9BC
    run_command_march();    // $A9C6
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $A9D5
    switch (cmd_result) {    // $A9DC
    case 0:
        strcpy(0x7D7A, 0xBB7B);    // $A9EF
        strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $A9FF
        strcat(0x7D7A, 0xBB86);    // $AA09
        draw_ruler_portrait_once();    // $AA0D
        return sfx_cancel();    // $AA13
    case 1:
        strcpy(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $AA20
        strcat(0x7D7A, 0xBB9F);    // $AA2A
        draw_ruler_portrait_once();    // $AA2E
        return sfx_confirm();    // $AA34
    default:
        return draw_war_result();    // $AA40
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AA41
// $AA41 setup_lure_officer
// (body @ $AA46)

word setup_lure_officer(void) {
    *(byte*)(fp - 1) = collect_officers(cmd_target, 5);    // $AA55
    if (collect_officers(cmd_target, 5)) goto L_AA63;    // $AA58
    draw_command_msg(23);    // $AA5D
    return 0;    // $AA62
L_AA63:
    reset_turn_counters();    // $AA63
    officer_select_keep = 1;    // $AA67
    select_mode = -128;    // $AA6C
    cmd_target_officer = select_one_officer(0, *(byte*)(fp - 1), 0, 0, 14);    // $AA82
    begin_screen_transition();    // $AA85
    if (cmd_target_officer) {    // $AA8B
    cmd_officer = select_target_officer(3);    // $AA93
    begin_screen_transition();    // $AA96
    if (cmd_officer) {    // $AA9C
    redraw_map_w1();    // $AA9F
    }
    }
L_AAA5:
    execute_lure_officer();    // $AAA2
    return 1;    // $AAA6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AAA7
// $AAA7 cmd_lure_officer
// (body @ $AAAC)

word cmd_lure_officer(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $AAB1
    if (!(highlight_foreign_pick(mem_BB16))) return enter_province_screen(active_record, 1);    // $AABC
    setup_lure_officer();    // $AAC8
    return finish_diplomacy_command();    // $AACE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AACF
// $AACF execute_spy
// (body @ $AAD4)

word execute_spy(void) {
    *(byte*)(fp - 1) = roll_percent(score_search(get_province_owner(cmd_target), cmd_target_officer, cmd_officer));    // $AAEB
    mark_acted(cmd_officer);    // $AAF1
    if (!(attempt_persuade(*(byte*)(fp - 1), 27, 2, 0))) return attempt_persuade(*(byte*)(fp - 1), 27, 2, 0);    // $AB01
    cmd_type = 7;    // $AB06
    cmd_result = (*(byte*)(fp - 1) ? 0 : 1);    // $AB14
    run_command_march();    // $AB1E
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $AB2D
    switch (cmd_result) {    // $AB34
    case 0:
        strcpy(0x7D7A, 0xBBC1);    // $AB47
        strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $AB57
        strcat(0x7D7A, 0xBBCC);    // $AB61
        draw_ruler_portrait_once();    // $AB65
        return sfx_cancel();    // $AB6B
    case 1:
        strcpy(0x7D7A, 0xBBE1);    // $AB72
        strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $AB82
        strcat(0x7D7A, 0xBBEB);    // $AB8C
        draw_ruler_portrait_once();    // $AB90
        return sfx_confirm();    // $AB96
    default:
        return draw_war_result();    // $ABA2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ABA3
// $ABA3 cmd_spy
// (body @ $ABA8)

word cmd_spy(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $ABAD
    local9 = 0x73F4;    // $ABB4
    local10 = 0;    // $ABB6
    while (((unsigned)local10 < (unsigned)41)) {    // $ABF6
        if (!(is_foreign_officer(local9))) goto L_ABD5;    // $ABBF
        if (is_list_head(*(word*)((local9 + 2)))) goto L_ABD5;    // $ABCA
        if (is_d8ba_zero(local9)) {    // $ABD2
L_ABD5:
        } else {
        }
L_ABEB:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $ABEB
        local10 = (local10 + 1);    // $ABEE
        local9 = (local9 + 25);    // $ABF3
    }
    redraw_map_w1();    // $ABFD
    draw_banner2();    // $AC00
L_AC0A:
    draw_fmt_mode1(msg_approach_which_province_s_governor);    // $AC06
    local11 = select_province_on_map(1);    // $AC16
    if (((local11 == 1))) return enter_province_screen(active_record, 0);    // $AC1B
    cmd_target = province_index_to_ptr((local11 - 1));    // $AC2E
    cmd_target_officer = *(word*)((cmd_target + 2));    // $AC36
    find_free_popup_pos((fp - 7), &local8);    // $AC48
    open_window(*(byte*)(fp - 7), *(byte*)&local8, 4);    // $AC5C
    draw_face_or_icon((*(byte*)(fp - 7) + 3), (*(byte*)&local8 + 2), get_entity_namefield_word(cmd_target_officer, 1));    // $AC7A
    find_free_popup_pos((fp - 7), &local8);    // $AC8D
    open_window(*(byte*)(fp - 7), *(byte*)&local8, 4);    // $ACA1
    draw_fmt(msg_ok, draw_entity_name(cmd_target_officer, 1));    // $ACB1
    if (!(read_button_p0_cc69())) goto L_ACDB;    // $ACB8
    close_all_windows();    // $ACBB
    reset_turn_counters();    // $ACBE
    cmd_officer = select_target_officer(3);    // $ACC6
    if (cmd_officer) goto L_ACE1;    // $ACCC
    begin_screen_transition();    // $ACCF
    return enter_province_screen(active_record, 1);    // $ACDA
L_ACDB:
    close_all_windows();    // $ACDB
    goto L_AC0A;    // $ACDE
L_ACE1:
    end_fullscreen();    // $ACE8
    execute_spy();    // $ACEC
    return finish_diplomacy_command();    // $ACF2
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ACF3
// $ACF3 draw_alliance_result
// (body @ $ACF8)

word draw_alliance_result(word arg1, word arg2) {
    switch (cmd_result) {    // $ACFB
    case 0:
        strcpy(0x7D7A, (*(byte*)&arg2 ? 0xBC27 : 0xBC53));    // $AD1B
        draw_ruler_portrait_once();    // $AD1F
        phi_ret_ad25 = sfx_cancel();    // $AD22
L_AD25:
        return phi_ret_ad25;    // $AD25
    case 1:
        strcpy(0x7D7A, (*(byte*)&arg2 ? 0xBC79 : 0xBCA6));    // $AD39
        draw_ruler_portrait_once();    // $AD3D
        phi_ret_ad25 = sfx_confirm();    // $AD43
        goto L_AD25;    // $AD43
    default:
        phi_ret_ad25 = draw_war_result();    // $AD51
        goto L_AD25;    // $AD51
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AD54
// $AD54 draw_alliance_result2
// (body @ $AD59)

word draw_alliance_result2(word arg1) {
    switch (cmd_result) {    // $AD5C
    case 0:
        strcpy(0x7D7A, 0xBCD5);    // $AD6F
        strcat(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $AD7F
        strcat(0x7D7A, 0xBCDF);    // $AD89
        draw_ruler_portrait_once();    // $AD8D
        sfx_cancel();    // $AD90
        return 1;    // $AD94
    case 1:
        strcpy(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $ADA1
        strcat(0x7D7A, 0xBCF7);    // $ADAB
        draw_ruler_portrait_once();    // $ADAF
        sfx_confirm();    // $ADB2
        return 0;    // $ADB6
    default:
        draw_war_result();    // $ADBE
        return 0;    // $ADC3
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ADC4
// $ADC4 select_alliance_officer
// (body @ $ADC9)

word select_alliance_officer(word arg1) {
    mem_7923 = *(word*)(arg1);    // $ADCB
    select_mode = 1;    // $ADCF
    return select_one_officer(1, call_in_bank(2, 224, 0xBB75, active_record, 1), 3, 3, 255);    // $ADF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ADF4
// $ADF4 execute_marriage_alliance
// (body @ $ADF9)

word execute_marriage_alliance(word arg1, word arg2) {
    officer_select_keep = 1;    // $ADFA
    local11 = select_alliance_officer(arg1);    // $AE02
    begin_screen_transition();    // $AE03
    if (!(local11)) return local11;    // $AE07
    mark_acted(local11);    // $AE0C
    officer_select_keep = 1;    // $AE11
    local10 = select_alliance_officer(arg2);    // $AE19
    begin_screen_transition();    // $AE1A
    if (local10) goto L_AE2C;    // $AE1E
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) & 254);    // $AE2A
    return *(byte*)((local11 + 2));    // $AE2B
L_AE2C:
    redraw_map_w1();    // $AE2C
    mark_acted(local10);    // $AE30
    *(byte*)(fp - 5) = roll_percent(score_diplomacy(arg1, local11));    // $AE3F
    *(byte*)&local9 = roll_percent(score_diplomacy(arg2, local10));    // $AE4D
    if ((!(*(byte*)(fp - 5)) || !(*(byte*)&local9))) {    // $AE5D
    phi_push_ae65 = 0;    // $AE61
    } else {
    phi_push_ae65 = 1;    // $AE64
    }
L_AE65:
    if (!(attempt_persuade(phi_push_ae65, 29, 2, 0))) return attempt_persuade(phi_push_ae65, 29, 2, 0);    // $AE6A
    cmd_type = 6;    // $AE6F
    cmd_result = (*(byte*)(fp - 5) ? 0 : 1);    // $AE7D
    cmd_officer = local11;    // $AE81
    cmd_target = arg1->list_next;    // $AE87
    diplo_target_ruler = arg2;    // $AE8B
    run_command_march();    // $AE95
    if (draw_attack_result()) {    // $AEA4
    } else {
    }
L_AEB0:
    *(byte*)(fp - 5) = draw_alliance_result2(arg1);    // $AEB0
    if (!(!(is_alliance_pending()))) return is_alliance_pending();    // $AEB6
    cmd_result = (*(byte*)&local9 ? 0 : 1);    // $AEC5
    cmd_officer = local10;    // $AEC9
    cmd_target = arg2->list_next;    // $AECF
    diplo_target_ruler = arg1;    // $AED3
    run_command_march();    // $AEDD
    phi_ret_aef8 = draw_attack_result();    // $AEEC
    if (phi_ret_aef8) goto L_AEF8;    // $AEEC
    phi_ret_aef8 = draw_alliance_result(arg2, *(byte*)(fp - 5));    // $AEF4
L_AEF8:
    return phi_ret_aef8;    // $AEF8
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AEF9
// $AEF9 cmd_marriage
// (body @ $AEFE)

word cmd_marriage(void) {
    if ((!(((unsigned)count_ruler_provinces() >= (unsigned)2)))) return draw_command_msg(1);    // $AF03
    if (!(multiselect_provinces(7, 0, 1, 2))) return enter_province_screen(active_record, 1);    // $AF1B
    *(byte*)&local11 = 0;    // $AF28
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)16)) {    // $AF5F
        if (!(*(byte*)((*(byte*)(fp - 1) + 0x7926)))) goto L_AF5B;    // $AF37
        if (*(byte*)&local11) {    // $AF3D
        local9 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7BBF));    // $AF49
        } else {
        *(byte*)&local11 = 1;    // $AF4E
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7BBF));    // $AF5A
L_AF5B:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AF5F
    }
        }
L_AF6B:
    begin_screen_transition();    // $AF6B
    execute_marriage_alliance(local10, local9);    // $AF70
    return finish_diplomacy_command();    // $AF77
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AF78
// $AF78 collect_captive_officers
// (body @ $AF7D)

word collect_captive_officers(word arg1) {
    *(byte*)&local8 = record_to_ruler_index(active_ruler);    // $AF84
    collect_officers(cmd_target, (*(byte*)&arg1 ? 2 : 5));    // $AF9D
    *(byte*)(fp - 7) = 0;    // $AFA2
    local11 = 0x7A0F;    // $AFA8
    local10 = 0x7A0F;    // $AFA9
    while (*(word*)(local11)) {    // $AFDB
        if ((!((*(byte*)&arg1 == 1)) || (*(byte*)((local9 + 2)) & 2))) {    // $AFBA
        if ((*(byte*)((local9 + 10)) == *(byte*)&local8)) {    // $AFC6
        local10 = (local10 + 2);    // $AFCB
        *(word*)((local10 + -2)) = local9;    // $AFD0
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $AFD5
        }
        }
L_AFD8:
        local11 = (local11 + 2);    // $AFDA
        local9 = *(word*)(local11);    // $AFDD
    }
    *(word*)(((*(byte*)(fp - 7) << 1) + 0x7A0F)) = 0;    // $AFEB
    return *(byte*)(fp - 7);    // $AFEF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AFF0
// $AFF0 execute_release_captive
// (body @ $AFF5)

word execute_release_captive(void) {
    reset_turn_counters();    // $AFF5
    *(byte*)(fp - 3) = collect_captive_officers(1);    // $AFFD
    officer_select_keep = 1;    // $B001
    select_mode = -128;    // $B006
    local11 = select_one_officer(0, *(byte*)(fp - 3), 0, 0, 15);    // $B01C
    begin_screen_transition();    // $B01D
    enter_province_screen(active_record, 1);    // $B024
    if (local11) {    // $B029
    mark_acted(local11);    // $B02D
    *(byte*)((local11 + 7)) = *(byte*)((local11 + 10));    // $B037
    *(byte*)((local11 + 9)) = *(byte*)((local11 + 11));    // $B03E
    clear_officer_post(local11);    // $B047
    relink_town_record(cmd_target, local11);    // $B056
    relink_officer(active_record, local11);    // $B065
    *(byte*)((local11 + 8)) = 100;    // $B06E
    draw_banner2();    // $B06F
    draw_fmt_mode1_c69d(msg_we_called_back, draw_entity_name(local11, 0));    // $B07C
    }
L_B083:
    sfx_confirm();    // $B080
    return 1;    // $B084
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B085
// $B085 cmd_release_captive
// (body @ $B08A)

word cmd_release_captive(void) {
    cmd_target = 0x73F4;    // $B08D
    local10 = 0;    // $B091
    while (((unsigned)local10 < (unsigned)41)) {    // $B0C6
        if (collect_captive_officers(1)) goto L_B0AC;    // $B09A
        goto L_B0B7;    // $B0A9
L_B0AC:
L_B0B7:
        *(byte*)((cmd_target + 17)) = (*(byte*)((cmd_target + 17)) | 64);    // $B0B7
        local10 = (local10 + 1);    // $B0BA
        cmd_target = (cmd_target + 25);    // $B0C1
    }
    redraw_map_w1();    // $B0CD
    draw_banner2();    // $B0D0
    draw_fmt_mode1(mem_BAFE);    // $B0D6
    local11 = select_province_on_map(1);    // $B0E6
    if (((local11 == 1))) return (local11 == 1);    // $B0EB
    cmd_target = province_index_to_ptr((local11 - 1));    // $B0F6
    return execute_release_captive();    // $B0FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B0FD
// $B0FD execute_return_officer
// (body @ $B102)

word execute_return_officer(void) {
    mark_acted(cmd_officer);    // $B105
    cmd_type = 8;    // $B10A
    cmd_result = !(((*(byte*)((cmd_target_officer + 2)) & 2) && (*(byte*)((cmd_target_officer + 10)) == record_to_ruler_index(active_ruler))));    // $B12E
    run_command_march();    // $B138
    if (!(!(draw_attack_result()))) return draw_attack_result();    // $B147
    switch (cmd_result) {    // $B14E
    case 0:
        strcpy(0x7D7A, 0xBD2D);    // $B161
        draw_ruler_portrait_once();    // $B165
        phi_ret_b16b = sfx_cancel();    // $B168
L_B16B:
        return phi_ret_b16b;    // $B16B
    case 1:
        strcpy(0x7D7A, 0xBD56);    // $B172
        strcat(0x7D7A, draw_entity_name(cmd_target_officer, 0));    // $B182
        strcat(0x7D7A, 0xBD67);    // $B18C
        draw_ruler_portrait_once();    // $B190
        sfx_confirm();    // $B193
        *(byte*)((cmd_target_officer + 2)) = (*(byte*)((cmd_target_officer + 2)) & 253);    // $B1A1
        phi_ret_b16b = *(byte*)((cmd_target_officer + 2));    // $B1A2
        goto L_B16B;    // $B1A2
    default:
        phi_ret_b16b = draw_war_result();    // $B1B0
        goto L_B16B;    // $B1B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B1B3
// $B1B3 setup_return_officer
// (body @ $B1B8)

word setup_return_officer(word arg1) {
    reset_turn_counters();    // $B1B8
    officer_select_keep = 1;    // $B1BC
    select_mode = -128;    // $B1C1
    cmd_target_officer = select_one_officer(0, *(byte*)&arg1, 0, 0, 16);    // $B1D8
    begin_screen_transition();    // $B1DB
    if (!(cmd_target_officer)) return cmd_target_officer;    // $B1E1
    cmd_officer = select_target_officer(0);    // $B1EA
    begin_screen_transition();    // $B1ED
    if (!(cmd_officer)) return cmd_officer;    // $B1F3
    redraw_map_w1();    // $B1F7
    return execute_return_officer();    // $B1FD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B1FE
// $B1FE cmd_return_officer
// (body @ $B203)

word cmd_return_officer(void) {
    if (!(!(run_domestic_command(0)))) return run_domestic_command(0);    // $B208
    cmd_target = 0x73F4;    // $B20F
    local10 = 0;    // $B213
    while (((unsigned)local10 < (unsigned)41)) {    // $B252
        if (!(is_foreign_officer(cmd_target))) goto L_B229;    // $B21E
        if (collect_captive_officers(0)) goto L_B238;    // $B226
L_B229:
        goto L_B243;    // $B235
L_B238:
L_B243:
        *(byte*)((cmd_target + 17)) = (*(byte*)((cmd_target + 17)) | 64);    // $B243
        local10 = (local10 + 1);    // $B246
        cmd_target = (cmd_target + 25);    // $B24D
    }
    redraw_map_w1();    // $B259
    draw_banner2();    // $B25C
    draw_fmt_mode1(mem_BAFE);    // $B262
    local11 = select_province_on_map(1);    // $B272
    if (((local11 == 1))) return (local11 == 1);    // $B277
    cmd_target = province_index_to_ptr((local11 - 1));    // $B282
    *(byte*)(fp - 5) = collect_captive_officers(0);    // $B28A
    return setup_return_officer(*(byte*)(fp - 5));    // $B295
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B296
// $B296 collect_loyal_officers
// (body @ $B29B)

word collect_loyal_officers(void) {
    collect_officers(active_record, 5);    // $B2A6
    *(byte*)(fp - 5) = 0;    // $B2AB
    local11 = 0x7A0F;    // $B2B1
    local10 = 0x7A0F;    // $B2B2
    while (*(word*)(local11)) {    // $B2D3
        if ((*(byte*)((*(word*)(local11) + 8)) == 100)) {    // $B2BD
        local10 = (local10 + 2);    // $B2C2
        *(word*)((local10 + -2)) = *(word*)(local11);    // $B2C8
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $B2CD
        }
L_B2D0:
        local11 = (local11 + 2);    // $B2D2
    }
    *(word*)(local10) = 0;    // $B2DA
    return *(byte*)(fp - 5);    // $B2DE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B2DF
// $B2DF execute_send_defector
// (body @ $B2E4)

word execute_send_defector(void) {
    if (!(count_ruler_provinces())) goto L_B2F3;    // $B2E7
    *(byte*)(fp - 3) = collect_loyal_officers();    // $B2ED
    if (collect_loyal_officers()) goto L_B2FA;    // $B2F0
L_B2F3:
    draw_command_msg(1);    // $B2F4
    return 0;    // $B2F9
L_B2FA:
    reset_turn_counters();    // $B2FA
    officer_select_keep = 1;    // $B2FE
    select_mode = -128;    // $B303
    local11 = select_one_officer(4, *(byte*)(fp - 3), 3, 0, 17);    // $B31A
    if (!(!(toggle_fullscreen(local11)))) return 1;    // $B320
    draw_banner2();    // $B325
    draw_fmt_mode1(msg_hide_this_general);    // $B32B
    if (!(read_button_p0_cc69())) return 1;    // $B332
    unlink_record(active_record, local11);    // $B342
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) & 247);    // $B34F
    *(byte*)((local11 + 3)) = (*(byte*)((local11 + 3)) & 15);    // $B357
    if ((*(word*)((active_ruler + 4)) == local11)) {    // $B35F
    *(word*)((active_ruler + 4)) = 0;    // $B368
    }
L_B369:
    draw_banner2();    // $B369
    if ((*(byte*)((local11 + 2)) & 2)) {    // $B371
    draw_fmt(msg_deserted_and_fled, draw_entity_name(local11, 0));    // $B37E
    sfx_confirm();    // $B382
    read_button_p0(msg_must_have_been_a_hidden);    // $B388
    sfx_confirm();    // $B38C
    dismiss_officer(cmd_target, local11);    // $B39A
    } else {
    *(byte*)((local11 + 10)) = *(byte*)((local11 + 7));    // $B3A7
    *(byte*)((local11 + 11)) = *(byte*)((local11 + 9));    // $B3AE
    append_officer_to_pool(cmd_target, local11);    // $B3BA
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) | 2);    // $B3C5
    draw_fmt_mode1(msg_well_hidden);    // $B3C9
    }
L_B3D0:
    sfx_cancel();    // $B3CD
    return 1;    // $B3D1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B3D2
// $B3D2 cmd_send_defector
// (body @ $B3D7)

word cmd_send_defector(void) {
    phi_ret_b3e4 = highlight_foreign_pick(0xBDD6);    // $B3DE
    if (phi_ret_b3e4) {    // $B3DE
    phi_ret_b3e4 = execute_send_defector();    // $B3E1
    }
L_B3E4:
    return phi_ret_b3e4;    // $B3E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B3E5
// $B3E5 cmd_captive_menu
// (body @ $B3EA)

word cmd_captive_menu(void) {
    draw_banner2();    // $B3EA
    draw_fmt_mode1(msg_select_which);    // $B3F0
    set_cursor_clamped(8, 24);    // $B3F7
    read_button_p0(msg_1_hide_3_withdraw_2);    // $B3FE
    local11 = menu_grid_select(0xBE13, 3, 7, 24, 8, 1, 2, 1);    // $B411
    if ((local11 != 1)) {    // $B416
    }
L_B422:
    (*(*(word*)((((local11 - 1) << 1) + 0xBDE2))))();    // $B421
    return finish_diplomacy_command();    // $B425
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B426
// $B426 draw_officer_number
// (body @ $B42B)

word draw_officer_number(word arg1) {
    *(word*)(fp - 5) = (fp - 3);    // $B42E
    if (((unsigned)*(byte*)&arg1 > (unsigned)9)) {    // $B435
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $B43B
    *(byte*)((*(word*)(fp - 5) - 1)) = (((unsigned)*(byte*)&arg1 / (unsigned)10) + 48);    // $B446
    }
L_B447:
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $B44A
    *(byte*)((*(word*)(fp - 5) - 1)) = (((unsigned)*(byte*)&arg1 % (unsigned)10) + 48);    // $B455
    *(byte*)(*(word*)(fp - 5)) = 0;    // $B459
    return strcat(0x7D7A, (fp - 3));    // $B465
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B466
// $B466 ai_pick_lure_officer
// (body @ $B46B)

word ai_pick_lure_officer(word arg1) {
    local11 = province_total_troops(active_record);    // $B472
    *(byte*)(arg1) = 0;    // $B475
    phi_val_b4d2 = 0x7BE1;    // $B479
    while (*(word*)(local9)) {    // $B4D2
        if (!(is_foreign_officer(local8))) goto L_B4D0;    // $B481
        local10 = ((unsigned)province_total_troops(local8) >> 1);    // $B48B
        if (((unsigned)local10 > (unsigned)*(word*)((local8 + 10)))) {    // $B494
        } else {
        if (!(((unsigned)local10 > (unsigned)local11))) goto L_B4A5;    // $B49E
        goto L_B4C6;    // $B4A2
L_B4A5:
        if (!(((unsigned)local10 < (unsigned)((unsigned)local11 / (unsigned)6)))) goto L_B4B3;    // $B4AC
        goto L_B4C6;    // $B4B0
L_B4B3:
        }
L_B4C6:
        *(byte*)(arg1) = (((unsigned)list_count(*(word*)((local8 + 2))) >= (unsigned)20) ? 3 : 4);    // $B4C6
        if ((!((*(byte*)(arg1) == 4)))) return local8;    // $B4CB
        phi_val_b4d2 = (local9 + 2);    // $B4D1
        local9 = phi_val_b4d2;    // $B4D2
        local8 = *(word*)(local9);    // $B4D5
    }
    return 0;    // $B4DA
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B4DB
// $B4DB build_random_rumor
// (body @ $B4E0)

word build_random_rumor(void) {
L_B4E0:
    local11 = vm_rng_mod(16);    // $B4F1
    if (!((vm_rng_mod(16) != ((unsigned)(active_ruler - 0x71D4) / (unsigned)34)))) goto L_B4E0;    // $B4F4
    local10 = ((local11 * 34) + 0x71D4);    // $B4FF
    if (*(word*)(local10)) goto L_B50A;    // $B502
    return 0;    // $B506
    goto L_B4E0;    // $B507
L_B50A:
    if (*(word*)((local10 + 4))) goto L_B530;    // $B50D
    strcat(0x7D7A, 0xBE14);    // $B516
    phi_b55e_0 = 0xBE16;    // $B52D
    strcat(0x7D7A, draw_entity_name(*(word*)(local10), 0));    // $B526
    goto L_B55E;    // $B52D
L_B530:
    strcat(0x7D7A, draw_entity_name(*(word*)((local10 + 4)), 0));    // $B53D
    strcat(0x7D7A, 0xBE42);    // $B547
    phi_b55e_0 = 0xBE59;    // $B55B
L_B55E:
    strcat(0x7D7A, draw_entity_name(*(word*)(local10), 0));    // $B557
    strcat(0x7D7A, phi_b55e_0);    // $B561
    return 1;    // $B566
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B567
// $B567 draw_random_flavor
// (body @ $B56C)

word draw_random_flavor(void) {
    draw_banked_msg_string((wait_for_button_x6_d183(14) + 12));    // $B573
    return 1;    // $B578
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B579
// $B579 collect_advisor_candidates
// (body @ $B57E)

word collect_advisor_candidates(void) {
    *(byte*)(fp - 1) = 0;    // $B57F
    *(word*)(fp - 5) = 0x7A0F;    // $B585
    phi_val_b5d4 = (active_ruler + 2);    // $B58B
    goto L_B5D4;    // $B58B
L_B58E:
    if (is_field15_set(*(word*)(fp - 3))) goto L_B5D2;    // $B594
    phi_val_b5ca = (*(word*)(fp - 3) + 2);    // $B59A
    goto L_B5CA;    // $B59A
L_B59D:
    if (is_list_head(*(word*)(fp - 7))) goto L_B5C8;    // $B5A3
    if (call_in_bank(2, 240, 0xB1C4, *(word*)(fp - 7))) {    // $B5B3
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $B5B9
    *(word*)((*(word*)(fp - 5) + -2)) = *(word*)(fp - 7);    // $B5C0
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B5C5
    }
L_B5C8:
    phi_val_b5ca = *(word*)(fp - 7);    // $B5C8
L_B5CA:
    *(word*)(fp - 7) = *(word*)(phi_val_b5ca);    // $B5CB
    if (*(word*)(fp - 7)) goto L_B59D;    // $B5CF
L_B5D2:
    phi_val_b5d4 = *(word*)(fp - 3);    // $B5D2
L_B5D4:
    *(word*)(fp - 3) = *(word*)(phi_val_b5d4);    // $B5D5
    if (*(word*)(fp - 3)) goto L_B58E;    // $B5D9
    return *(byte*)(fp - 1);    // $B5DF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B5E0
// $B5E0 draw_advisor_rumor
// (body @ $B5E5)

word draw_advisor_rumor(void) {
    if (!(!((*(byte*)((*(word*)((active_ruler + 4)) + 2)) & 2)))) return 0;    // $B5EE
    *(byte*)(fp - 1) = collect_advisor_candidates();    // $B5F6
    if (collect_advisor_candidates()) {    // $B5F9
    strcat(0x7D7A, 0xBE6D);    // $B602
    strcat(0x7D7A, draw_entity_name(*(word*)(((vm_rng_mod(*(byte*)(fp - 1)) << 1) + 0x7A0F)), 0));    // $B61E
    draw_banked_msg_string((vm_rng_mod(1) + 10));    // $B629
    return 1;    // $B62E
    }
L_B62F:
    return 0;    // $B630
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B631
// $B631 draw_recruit_suggestion
// (body @ $B636)

word draw_recruit_suggestion(void) {
    build_officer_skill_list(active_record);    // $B640
    local10 = ai_pick_lure_officer(&local11);    // $B64C
    if (ai_pick_lure_officer(&local11)) {    // $B64D
    *(byte*)(fp - 1) = (((*(byte*)&local11 << 1) + wait_for_button_x6_d183(2)) + 2);    // $B65D
    if ((*(byte*)(fp - 1) == 8)) {    // $B665
    }
L_B672:
    strcat(0x7D7A, 0xBE6F);    // $B66E
    if (((*(byte*)(fp - 1) == 2) || (*(byte*)(fp - 1) == 7))) {    // $B67F
    }
L_B68C:
    strcat(0x7D7A, 0xBE90);    // $B688
    if ((*(byte*)(fp - 1) != 6)) {    // $B691
    strcat(0x7D7A, 0xBE92);    // $B69A
    }
L_B6A9:
    draw_officer_number((record_to_province_index(local10) + 1));    // $B6A5
    draw_banked_msg_string(*(byte*)(fp - 1));    // $B6AD
    if ((*(byte*)(fp - 1) == 6)) {    // $B6B6
    strcat(0x7D7A, 0xBE9C);    // $B6BF
    }
L_B6CE:
    draw_officer_number((record_to_province_index(local10) + 1));    // $B6CA
    return 1;    // $B6CF
    }
L_B6D0:
    return 0;    // $B6D1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B6D2
// $B6D2 draw_treasury_warning
// (body @ $B6D7)

word draw_treasury_warning(void) {
    if (*(word*)((active_record + 6))) {    // $B6DC
    draw_banked_msg_string(0);    // $B6E0
    return 1;    // $B6E5
    }
L_B6E6:
    return 0;    // $B6E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B6E8
// $B6E8 draw_governor_report
// (body @ $B6ED)

word draw_governor_report(void) {
    phi_val_b727 = 0x7807;    // $B6F0
    while (*(word*)(local11)) {    // $B727
        if (*(word*)(*(word*)(local11))) {    // $B6F6
        if ((*(byte*)((*(word*)(local11) + 9)) == ((unsigned)(active_ruler - 0x71D4) / (unsigned)34))) {    // $B70A
        strcat(0x7D7A, draw_entity_name(*(word*)(*(word*)(local11)), 0));    // $B71A
        draw_banked_msg_string(1);    // $B71F
        return 1;    // $B724
        }
        }
L_B725:
        phi_val_b727 = (local11 + 2);    // $B726
        local11 = phi_val_b727;    // $B727
    }
    return 0;    // $B72E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B72F
// $B72F draw_random_advisor_topic
// (body @ $B734)

word draw_random_advisor_topic(void) {
    *(byte*)(fp - 1) = wait_for_button_x6_d183(6);    // $B739
    if (!(!((*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBEA6))))()))) return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBEA6))))();    // $B746
    strcpy(0x7D7A, 0xBEB2);    // $B750
    return draw_random_flavor();    // $B757
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B758
// $B758 run_advisor_audience
// (body @ $B75D)

word run_advisor_audience(void) {
    local11 = *(word*)((active_ruler + 4));    // $B762
    *(byte*)(fp - 3) = (101 - *(byte*)((local11 + 4)));    // $B76B
    phi_ret_b7c0 = (*(byte*)((active_ruler + 7)) & 32);    // $B776
    if (phi_ret_b7c0) goto L_B7C0;    // $B776
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 32);    // $B783
    if ((!(((unsigned)wait_for_button_x6_d183(30) >= (unsigned)*(byte*)(fp - 3))))) return ((unsigned)wait_for_button_x6_d183(30) < (unsigned)*(byte*)(fp - 3));    // $B790
    draw_banner2();    // $B794
    draw_fmt_mode1(msg_summon_your_advisor);    // $B79A
    if (!(read_button_p0_cc69())) return read_button_p0_cc69();    // $B7A1
    strcpy(0x7D7A, 0xBEC8);    // $B7AB
    draw_random_advisor_topic();    // $B7AF
    draw_portrait_msg(get_entity_namefield_word(local11, 1));    // $B7B9
    phi_ret_b7c0 = wait_button_release_then_press();    // $B7BD
L_B7C0:
    return phi_ret_b7c0;    // $B7C0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B7C1
// $B7C1 draw_status_gauges
// (body @ $B7C6)

word draw_status_gauges(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $B7DC
        draw_gauge_segment((*(byte*)(fp - 1) + war_gauge_level));    // $B7D4
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B7DC
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $B7E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B7E8
// $B7E8 draw_stat_icon_row
// (body @ $B7ED)

word draw_stat_icon_row(word arg1) {
    if (((unsigned)*(byte*)&arg1 > (unsigned)3)) {    // $B7F2
    } else {
    }
L_B825:
    return vm_syscall(8, *(byte*)(((*(byte*)&arg1 << 1) + 0xBEC9)), *(byte*)(((*(byte*)&arg1 << 1) + 0xBECA)), 4, 2, ((*(byte*)&arg1 << 3) + 0xB936), ((*(byte*)&arg1 << 3) + 0xB956), 245);    // $B83E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B83F
// $B83F draw_province_detail
// (body @ $B844)

word draw_province_detail(void) {
    local11 = (((cur_command & 63) * 25) + 0x73F4);    // $B851
    if ((redraw_flags & 240)) {    // $B859
    }
L_B85F:
    draw_status_gauges();    // $B85C
    if ((redraw_flags & 15)) {    // $B864
    *(word*)(fp - 28) = *(word*)((local11 + 12));    // $B86A
    *(word*)(fp - 26) = *(word*)((local11 + 8));    // $B86F
    local0 = province_total_troops(local11);    // $B876
    local1 = *(word*)((local11 + 10));    // $B87A
    local2 = *(byte*)((local11 + 21));    // $B87F
    local3 = *(byte*)((local11 + 20));    // $B884
    local4 = *(byte*)((local11 + 22));    // $B889
    if (is_d8ba_zero(local11)) goto L_B89C;    // $B88F
    phi_val_b89d = *(byte*)((get_province_owner(local11) + 6));    // $B899
    goto L_B89D;    // $B899
L_B89C:
    phi_val_b89d = 0;    // $B89C
L_B89D:
    local5 = phi_val_b89d;    // $B89D
    local6 = list_count(*(word*)((local11 + 2)));    // $B8A6
    local7 = list_count(*(word*)((local11 + 4)));    // $B8AF
    local8 = *(byte*)((local11 + 23));    // $B8B4
    local9 = *(byte*)((local11 + 24));    // $B8B9
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)12)) {    // $B90C
        *(byte*)&local10 = (((unsigned)*(byte*)(fp - 3) > (unsigned)3) ? 3 : 5);    // $B8CB
        draw_stat_icon_row(*(byte*)(fp - 3));    // $B8D2
        set_cursor_clamped((*(byte*)(((*(byte*)(fp - 3) << 1) + 0xBEC9)) + *(byte*)&local10), *(byte*)(((*(byte*)(fp - 3) << 1) + 0xBECA)));    // $B8F0
        draw_framed_number(*(byte*)&local10, *(word*)(((*(byte*)(fp - 3) << 1) + (fp - 28))));    // $B904
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B90C
    }
    }
L_B917:
    redraw_flags = 0;    // $B918
    return 0;    // $B91B
}
