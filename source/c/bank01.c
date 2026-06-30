// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8003
// $8003 dispatch_command
// (body @ $8008)

word dispatch_command(void) {
    *(byte*)(fp - 1) = ((unsigned)(cur_command & 240) >> 4);    // $8011
    *(byte*)&local11 = (cur_command & 15);    // $8019
    if ((*(byte*)(fp - 1) == 2)) {    // $8021
    if (!((*(byte*)&local11 == 5))) goto L_8032;    // $8029
    phi_8051_0 = 231;    // $802F
    } else {
    if (!((*(byte*)(fp - 1) == 5))) goto L_8048;    // $8037
    if (!((*(byte*)&local11 == 5))) goto L_8048;    // $803F
    phi_8051_0 = 245;    // $8045
    goto L_8051;    // $8045
L_8048:
    phi_8051_0 = *(byte*)((*(byte*)(fp - 1) + 0x9E4E));    // $8050
    }
L_8051:
    return vm_syscall(2, 2, phi_8051_0);    // $8057
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8058
// $8058 run_player_province_turn
// (body @ $805D)

word run_player_province_turn(void) {
    play_record_theme(active_record);    // $8060
    redraw_flags = 255;    // $8067
    enter_province_screen(active_record, 1);    // $806E
    cur_command = 255;    // $8075
    goto L_8152;    // $8078
L_807B:
    local11 = *(word*)((active_ruler + 4));    // $8080
    if (*(word*)((active_ruler + 4))) goto L_808A;    // $8081
    draw_small_window();    // $8084
    goto L_80A4;    // $8087
L_808A:
    if (list_contains(local11, active_record)) {    // $8092
    cur_command = 128;    // $8098
    dispatch_command();    // $809B
    cur_command = 255;    // $80A1
    }
L_80A4:
    draw_banner2();    // $80A4
    draw_fmt_mode1_c69d(msg_master_your_orders_for_province, draw_entity_name(active_lord, 0), (((unsigned)(active_record - 0x73F4) / (unsigned)25) + 1));    // $80BF
    strategic_command_menu();    // $80C3
    switch (cur_command) {    // $80C9
    case 255:
        if (!(call_in_bank(2, 240, 0xAE65))) goto L_8104;    // $80DD
        draw_banner2();    // $80E0
        set_field16_bit7(active_record);    // $80E6
        goto L_8104;    // $80EA
L_80ED:
        phi_val_8129 = 1;    // $80EE
        goto L_8129;    // $80EE
    default:
        dispatch_command();    // $80F1
        if ((cur_command == 144)) {    // $80FB
        cur_command = 255;    // $8101
        }
    }
L_8104:
    if (!((turn_phase_flags & 1))) goto L_8152;    // $8109
    play_current_record_theme();    // $810C
    invoke_end_turn();    // $810F
    reset_turn_counters();    // $8112
    close_all_windows();    // $8115
    os_enter_mode_232();    // $8118
    if ((*(byte*)((active_record + 16)) & 128)) goto L_80ED;    // $8125
    phi_val_8129 = 0;    // $8128
L_8129:
    if (phi_val_8129) goto L_813A;    // $8129
    redraw_flags = 255;    // $812F
L_813A:
    enter_province_screen(active_record, 1);    // $8136
    sel_cursor = active_record;    // $813D
    turn_phase_flags = (turn_phase_flags & 254);    // $8148
L_8152:
    play_record_theme(active_record);    // $814E
    if (((*(byte*)((active_record + 16)) & 128) ? 1 : 0)) goto L_818D;    // $8164
    if ((get_province_owner(active_record) ? 0 : 1)) goto L_818D;    // $8176
    if (is_alliance_pending()) goto L_818D;    // $817C
    if ((get_province_owner(active_record) == active_ruler)) goto L_807B;    // $818A
L_818D:
    cur_command = 255;    // $8190
    return 255;    // $8193
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8194
// $8194 run_turn_loop
// (body @ $8199)

word run_turn_loop(void) {
    local11 = 0x7807;    // $819C
    if ((option_flags & 32)) {    // $81A3
    local11 = (local11 + (mem_7829 << 1));    // $81AD
    option_flags = (option_flags & 223);    // $81B6
    } else {
    mem_7829 = 0;    // $81BD
    goto L_8283;    // $81C0
L_81C3:
    if (!(*(word*)(active_ruler))) goto L_8276;    // $81C7
    if (!(is_alliance_pending())) goto L_81DC;    // $81CD
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 254);    // $81DB
L_81DC:
    draw_season_banner(4);    // $81E4
    draw_fmt_mode1_c69d(msg_no_17s_now_plotting_strategy, (mem_7829 + 1), draw_entity_name(*(word*)(active_ruler), 0));    // $81FB
    if (!(is_province_flag_set(active_ruler))) goto L_820C;    // $8206
L_820C:
    reset_turn_counters();    // $8209
    phi_val_8254 = (active_ruler + 2);    // $8210
    goto L_8254;    // $8210
L_8213:
    if ((get_province_owner(active_record) != active_ruler)) goto L_825E;    // $821E
    active_lord = *(word*)(active_ruler);    // $8225
    if (((*(byte*)((active_record + 16)) & 128) ? 1 : 0)) goto L_8251;    // $823A
    if (!(((*(byte*)((active_record + 15)) != 255) ? 1 : 0))) goto L_828C;    // $824E
L_8251:
    phi_val_8254 = active_record;    // $8251
L_8254:
    active_record = *(word*)(phi_val_8254);    // $8255
    if (active_record) goto L_8213;    // $825B
L_825E:
    if (!(is_province_flag_set(active_ruler))) goto L_8276;    // $8265
    if (!((screen_mode & 15))) goto L_8273;    // $826D
L_8273:
    reset_turn_counters();    // $8270
L_8276:
    redraw_map_w1();    // $8273
    local11 = (local11 + 2);    // $8278
    mem_7829 = (mem_7829 + 1);    // $827F
    }
L_8283:
    active_ruler = *(word*)(local11);    // $8285
    if (*(word*)(local11)) goto L_81C3;    // $8288
    return *(word*)(local11);    // $828B
L_828C:
    sel_cursor = active_record;    // $828F
    if (is_province_flag_set(active_ruler)) {    // $8299
    if (((*(byte*)((active_record + 16)) & 4) ? 1 : 0)) goto L_82B5;    // $82AC
    run_player_province_turn();    // $82AF
    } else {
    *(byte*)&local9 = 0;    // $82B6
    if ((screen_mode & 15)) goto L_830B;    // $82BE
    local8 = get_record_map_coord(active_record, 0);    // $82C9
    local7 = get_record_map_coord(active_record, 1);    // $82D2
    vm_syscall(24, (local8 - 1), local7, 1, 1, 0, (fp - 5), 255);    // $82E3
    *(byte*)&local10 = (*(byte*)(fp - 5) ^ 192);    // $82EE
    vm_syscall(8, (local8 - 1), local7, 1, 1, 0, &local10, 255);    // $8300
    *(byte*)&local9 = 1;    // $8305
    goto L_8316;    // $8308
L_830B:
L_8316:
    call_in_bank(2, 240, 0xAF3A);    // $8312
    *(byte*)(fp - 3) = cur_command;    // $8319
    cur_command = 240;    // $831F
    vm_syscall(2, 2, 228);    // $8327
    cur_command = *(byte*)(fp - 3);    // $832E
    if ((screen_mode & 15)) goto L_8352;    // $8336
    if (!(*(byte*)&local9)) goto L_8352;    // $833C
    }
L_8352:
    vm_syscall(8, (local8 - 1), local7, 1, 1, 0, (fp - 5), 255);    // $834E
    sel_cursor = 0;    // $8353
    if (!(is_alliance_pending())) goto L_836B;    // $8359
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 254);    // $8367
    goto L_825E;    // $8368
L_836B:
    if ((get_province_owner(active_record) ? 0 : 1)) goto L_8388;    // $837A
    if (!((*(byte*)((active_ruler + 7)) & 16))) goto L_8251;    // $8385
L_8388:
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 239);    // $8393
    goto L_820C;    // $8394
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8397
// $8397 run_strategic_turn
// (body @ $839C)

word run_strategic_turn(void) {
    draw_date_header();    // $839C
    return run_turn_loop();    // $83A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83A3
// $83A3 adjust_stat
// (body @ $83A8)

word adjust_stat(word arg1, word arg2) {
    if ((arg2 < 0)) {    // $83AB
    phi_ret_83c2 = sub_byte_floored(arg1, (-arg2));    // $83B6
    } else {
    phi_ret_83c2 = add_byte_capped(arg1, arg2, 100);    // $83BE
    }
L_83C2:
    return phi_ret_83c2;    // $83C2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83C3
// $83C3 adjust_province_support
// (body @ $83C8)

word adjust_province_support(word arg1, word arg2) {
    return adjust_stat((arg1 + 6), arg2);    // $83D0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83D1
// $83D1 adjust_affinity
// (body @ $83D6)

word adjust_affinity(word arg1, word arg2, word arg3) {
    return adjust_stat(((((unsigned)(arg2 - 0x71D4) / (unsigned)34) + arg1) + 14), arg3);    // $83E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $83E8
// $83E8 count_ruler_provinces
// (body @ $83ED)

word count_ruler_provinces(void) {
    *(byte*)(fp - 1) = 0;    // $83EE
    phi_val_840a = (active_record + 2);    // $83F5
    while (*(word*)(fp - 3)) {    // $840A
        if (pred_active_undammed(*(word*)(fp - 3))) {    // $83FE
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8405
        }
L_8408:
        phi_val_840a = *(word*)(fp - 3);    // $8408
        *(word*)(fp - 3) = *(word*)(phi_val_840a);    // $840B
    }
    return *(byte*)(fp - 1);    // $8415
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8416
// $8416 get_lord_lead
// (body @ $841B)

word get_lord_lead(word arg1) {
    if (!(arg1->general)) return scale_pct(*(byte*)((*(word*)(arg1) + 4)), 80);    // $841E
    return *(byte*)((arg1->general + 4));    // $8432
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8433
// $8433 score_attack
// (body @ $8438)

word score_attack(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)((((unsigned)*(byte*)((active_ruler + 6)) >> 1) + ((unsigned)*(byte*)((arg3 + 4)) >> 1)) + get_lord_lead(active_ruler)) >> 1) + vm_rng_mod(20));    // $845C
    sub_byte_floored((fp - 1), (((unsigned)(((((unsigned)*(byte*)((arg1 + 6)) >> 1) + ((unsigned)*(byte*)((arg2 + 8)) >> 1)) + ((unsigned)*(byte*)((cmd_target_officer + 4)) >> 1)) + get_lord_lead(arg1)) / (unsigned)3) + (difficulty * 3)));    // $848D
    return *(byte*)(fp - 1);    // $8494
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8495
// $8495 officer_diff
// (body @ $849A)

word officer_diff(word arg1, word arg2) {
    return officer_attr_diff(arg1, arg2);    // $84A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $84A8
// $84A8 score_recruit
// (body @ $84AD)

word score_recruit(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)((((officer_diff(arg2, *(word*)(get_officer_liege(arg2))) << 1) + *(byte*)((active_ruler + 6))) + *(byte*)((arg3 + 6))) + get_lord_lead(active_ruler)) >> 2) + vm_rng_mod(20));    // $84DD
    sub_byte_floored((fp - 1), (((unsigned)((((unsigned)get_entity_namefield_byte(arg2, 0) >> 1) + *(byte*)((arg2 + 8))) + *(byte*)((arg1 + 6))) / (unsigned)3) + (difficulty * 3)));    // $8503
    return *(byte*)(fp - 1);    // $850A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $850B
// $850B score_search
// (body @ $8510)

word score_search(word arg1, word arg2, word arg3) {
    if ((((unsigned)active_officer_count >= (unsigned)16) || (*(byte*)((arg2 + 2)) & 2))) {    // $851E
    *(byte*)(fp - 1) = 0;    // $8522
    } else {
    *(byte*)(fp - 1) = ((((unsigned)*(byte*)((arg3 + 6)) / (unsigned)5) + get_entity_namefield_byte(arg2, 2)) + 100);    // $8538
    }
L_8558:
    sub_byte_floored((fp - 1), (((difficulty * 5) + *(byte*)((arg2 + 8))) + get_entity_namefield_byte(arg2, 0)));    // $8554
    return *(byte*)(fp - 1);    // $855B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $855C
// $855C score_diplomacy
// (body @ $8561)

word score_diplomacy(word arg1, word arg2) {
    *(byte*)(fp - 1) = (((((unsigned)(*(byte*)((active_ruler + 6)) + *(byte*)((arg2 + 4))) >> 1) + get_lord_lead(active_ruler)) + vm_rng_mod(30)) + 25);    // $8583
    sub_byte_floored((fp - 1), ((get_lord_lead(arg1) << 1) + (difficulty * 3)));    // $8599
    return *(byte*)(fp - 1);    // $85A0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $85A1
// $85A1 score_persuade
// (body @ $85A6)

word score_persuade(word arg1, word arg2) {
    *(byte*)(fp - 1) = ((((unsigned)(*(byte*)((active_ruler + 6)) + *(byte*)((active_lord + 6))) >> 1) + (50 - ((unsigned)officer_diff(active_lord, *(word*)(arg1)) >> 1))) + ((unsigned)*(byte*)((arg2 + 6)) / (unsigned)3));    // $85D1
    sub_byte_floored((fp - 1), ((difficulty * 5) + *(byte*)(((((unsigned)(active_ruler - 0x71D4) / (unsigned)34) + arg1) + 14))));    // $85EF
    return *(byte*)(fp - 1);    // $85F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $85F7
// $85F7 score_develop
// (body @ $85FC)

word score_develop(word arg1, word arg2, word arg3, word arg4) {
    if (!(build_target_province_list(arg1, 1))) return 0;    // $8602
    *(byte*)(fp - 1) = (((unsigned)((((*(byte*)(((((unsigned)(arg4 - 0x71D4) / (unsigned)34) + arg1) + 14)) << 1) + *(byte*)((active_ruler + 6))) + *(byte*)((arg2 + 6))) + get_entity_namefield_byte(*(word*)(arg1), *(byte*)&arg3)) / (unsigned)3) + ((4 - difficulty) * 3));    // $863E
    sub_byte_floored((fp - 1), *(byte*)(((((unsigned)(active_ruler - 0x71D4) / (unsigned)34) + arg1) + 14)));    // $8654
    return *(byte*)(fp - 1);    // $865B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $865C
// $865C score_develop_politics
// (body @ $8661)

word score_develop_politics(word arg1, word arg2) {
    return score_develop(arg1, arg2, 2, get_province_owner(work_record));    // $8670
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8671
// $8671 score_develop_arms
// (body @ $8676)

word score_develop_arms(word arg1, word arg2) {
    if ((arg1 == mem_7C10)) {    // $867B
    } else {
    }
L_868C:
    *(byte*)(fp - 1) = score_develop(arg1, arg2, 1, conquest_target_prov);    // $868C
    return *(byte*)(fp - 1);    // $8692
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8693
// $8693 score_appoint
// (body @ $8698)

word score_appoint(word arg1, word arg2) {
    *(byte*)&local11 = ((unsigned)(active_ruler - 0x71D4) / (unsigned)34);    // $86A2
    *(byte*)(fp - 1) = ((unsigned)(*(byte*)((active_ruler + 6)) + *(byte*)((arg2 + 6))) >> 1);    // $86B2
    sub_byte_floored((fp - 1), (((unsigned)*(byte*)(((*(byte*)&local11 + arg1) + 14)) / (unsigned)3) + (difficulty * 5)));    // $86CB
    if ((*(byte*)((arg1 + 8)) == *(byte*)&local11)) {    // $86D8
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) * 2);    // $86E1
    }
L_86E4:
    if ((*(byte*)((arg1 + 9)) == *(byte*)&local11)) {    // $86ED
    *(byte*)(fp - 1) = ((unsigned)*(byte*)(fp - 1) / (unsigned)3);    // $86F6
    }
L_86F9:
    return *(byte*)(fp - 1);    // $86FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $86FD
// $86FD count_rice_officers
// (body @ $8702)

word count_rice_officers(word arg1) {
    local11 = arg1->field_6;    // $8705
    *(byte*)(fp - 3) = 0;    // $8707
    while (local11) {    // $8718
        local11 = *(word*)(local11);    // $870F
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8714
    }
    return *(byte*)(fp - 3);    // $871F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8720
// $8720 score_market
// (body @ $8725)

word score_market(word arg1, word arg2) {
    *(byte*)(fp - 1) = (((unsigned)*(byte*)((arg2 + 4)) / (unsigned)3) + ((unsigned)*(byte*)((arg2 + 6)) >> 1));    // $8732
    sub_byte_floored((fp - 1), vm_rng_mod(20));    // $8740
    if (arg1->field_6) goto L_874E;    // $8747
    phi_ret_8751 = 0;    // $874B
    goto L_8751;    // $874B
L_874E:
    phi_ret_8751 = *(byte*)(fp - 1);    // $874E
L_8751:
    return phi_ret_8751;    // $8751
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8752
// $8752 calc_develop_amount
// (body @ $8757)

word calc_develop_amount(word arg1, word arg2, word arg3, word arg4) {
    local11 = (arg1 + 4);    // $8759
    switch (*(byte*)&arg3) {    // $875D
    case 0:
L_8774:
        phi_val_8776 = (*(byte*)(local11) + *(byte*)((local11 + 2)));    // $8775
L_8776:
        local10 = phi_val_8776;    // $8776
        return mul_div(*(byte*)&arg4, (*(byte*)((active_ruler + 6)) + local10), ((difficulty + 3) * 50));    // $878F
    case 1:
L_8799:
        phi_val_8776 = ((*(byte*)((local11 + 1)) * 3) - *(byte*)((local11 + 2)));    // $879B
        goto L_8776;    // $879B
    case 2:
        goto L_8799;    // $87B7
    default:
        goto L_8774;    // $87C4
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $87C7
// $87C7 score_officer_loyalty
// (body @ $87CC)

word score_officer_loyalty(word arg1, word arg2, word arg3) {
    if (!((*(byte*)((arg1 + 2)) & 2))) goto L_87F0;    // $87D1
    goto L_883D;    // $87ED
L_87F0:
    if (!(((get_entity_namefield_word(*(word*)(get_officer_liege(arg1)), 0) & get_entity_namefield_word(arg1, 0)) || (*(byte*)((arg1 + 8)) == 100)))) goto L_8815;    // $880E
    goto L_8828;    // $8812
L_8815:
L_8828:
    *(byte*)(fp - 1) = calc_develop_amount(arg1, arg2, *(byte*)&arg3, (100 - *(byte*)((arg1 + 8))));    // $8828
    if (!(is_list_head(arg2))) goto L_8840;    // $8830
L_883D:
    dsel_883d = (*(byte*)((arg1 + 10)) == ((unsigned)(active_ruler - 0x71D4) / (unsigned)34));    // $883D
    *(byte*)(fp - 1) = (dsel_883d ? 100 : scale_pct(*(byte*)(fp - 1), 110));    // $883D
L_8840:
    return *(byte*)(fp - 1);    // $8843
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8844
// $8844 score_reward_officer
// (body @ $8849)

word score_reward_officer(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = calc_develop_amount(arg1, arg2, *(byte*)&arg3, ((120 - ((unsigned)officer_diff(arg1, active_lord) >> 1)) - vm_rng_mod(10)));    // $886B
    if ((*(byte*)((arg1 + 2)) & 2)) {    // $8873
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) * 2);    // $887C
    }
L_887F:
    return *(byte*)(fp - 1);    // $8882
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8883
// $8883 draw_march_sprite
// (body @ $8888)

word draw_march_sprite(word arg1, word arg2, word arg3, word arg4) {
    mem_7D2F = (mem_7D2F + 1);    // $888C
    *(byte*)&local11 = ((((unsigned)((unsigned)mem_7D2F >> 3) % (unsigned)3) << 1) << 1);    // $8898
    *(byte*)(fp - 1) = (march_sprite_mode | (*(byte*)&arg3 ? 64 : 0));    // $88AD
    if (*(byte*)&arg4) {    // $88B3
    phi_push_88cd = (*(byte*)&local11 + (*(byte*)&arg3 ? 108 : 107));    // $88C9
    } else {
    phi_push_88cd = 0;    // $88CC
    }
L_88CD:
    vm_syscall(9, 60, (arg1 + -4), (*(byte*)&arg4 ? (arg2 + -8) : 248), *(byte*)(fp - 1), phi_push_88cd);    // $88E9
    if (*(byte*)&arg4) {    // $88F0
    phi_push_890a = (*(byte*)&local11 + (*(byte*)&arg3 ? 107 : 108));    // $8906
    } else {
    phi_push_890a = 0;    // $8909
    }
L_890A:
    vm_syscall(9, 61, (arg1 + 4), (*(byte*)&arg4 ? (arg2 + -8) : 248), *(byte*)(fp - 1), phi_push_890a);    // $8925
    if (*(byte*)&arg4) {    // $892C
    phi_push_8946 = (*(byte*)&local11 + (*(byte*)&arg3 ? 110 : 109));    // $8942
    } else {
    phi_push_8946 = 0;    // $8945
    }
L_8946:
    vm_syscall(9, 62, (arg1 + -4), (*(byte*)&arg4 ? arg2 : 248), *(byte*)(fp - 1), phi_push_8946);    // $8960
    if (*(byte*)&arg4) {    // $8967
    phi_push_8981 = (*(byte*)&local11 + (*(byte*)&arg3 ? 109 : 110));    // $897D
    } else {
    phi_push_8981 = 0;    // $8980
    }
L_8981:
    return vm_syscall(9, 63, (arg1 + 4), (*(byte*)&arg4 ? arg2 : 248), *(byte*)(fp - 1), phi_push_8981);    // $899E
    }
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $899F
// $899F draw_command_msg
// (body @ $89A4)

word draw_command_msg(word arg1) {
    draw_banner2();    // $89A4
    set_text_color_clamp3(1);    // $89A8
    if (((unsigned)arg1 > (unsigned)30)) {    // $89B0
    draw_fmt_mode1(*(word*)((((arg1 + -31) << 1) + 0xDE5F)));    // $89BD
    } else {
    *(byte*)(fp - 1) = vm_syscall(4, 2);    // $89CA
    vm_syscall(3, 2, 250);    // $89D2
    draw_fmt_mode1(*(word*)(((arg1 << 1) + 0xB33A)));    // $89DE
    }
L_89EC:
    vm_syscall(3, 2, *(byte*)(fp - 1));    // $89E8
    return sfx_confirm();    // $89EF
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $89F0
// $89F0 draw_msg_banner
// (body @ $89F5)

word draw_msg_banner(void) {
    draw_season_banner(3);    // $89FD
    return read_button_p0(0x7D7A);    // $8A08
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A09
// $8A09 draw_portrait_msg
// (body @ $8A0E)

word draw_portrait_msg(word arg1) {
    draw_face_or_icon(2, 21, arg1);    // $8A19
    return draw_msg_banner();    // $8A20
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A21
// $8A21 draw_banked_msg_string
// (body @ $8A26)

word draw_banked_msg_string(word arg1) {
    read_banked_data(2, 245, ((*(byte*)&arg1 << 1) + 0xAF04), (fp - 92), 2);    // $8A38
    read_banked_data(2, 245, *(word*)(fp - 92), (fp - 90), 85);    // $8A48
    return strcat(0x7D7A, (fp - 90));    // $8A57
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A58
// $8A58 draw_ruler_portrait_once
// (body @ $8A5D)

word draw_ruler_portrait_once(void) {
    if (portrait_drawn) goto L_8A7E;    // $8A60
    draw_face_or_icon(2, 21, get_entity_namefield_word(cmd_officer, 1));    // $8A76
    portrait_drawn = 1;    // $8A7B
L_8A7E:
    return draw_msg_banner();    // $8A81
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8A82
// $8A82 draw_diplo_result
// (body @ $8A87)

word draw_diplo_result(word arg1, word arg2) {
    strcpy(0x7D7A, 0x9EA6);    // $8A8D
    strcat(0x7D7A, draw_entity_name(*(word*)(get_province_owner(arg2)), 0));    // $8AA1
    switch ((*(byte*)&arg1 - 1)) {    // $8AA9
    case 0:
    case 1:
    case 2:
        phi_8ac3_0 = *(word*)((((*(byte*)&arg1 - 1) << 1) + 0xDEA0));    // $8AC2
L_8AC3:
        strcat(0x7D7A, phi_8ac3_0);    // $8AC6
        draw_ruler_portrait_once();    // $8ACA
        return sfx_confirm();    // $8AD0
    case 3:
        phi_8ac3_0 = mem_DEA4;    // $8AD4
        goto L_8AC3;    // $8AD4
    default:
        return sfx_confirm();    // $8AD7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8AD8
// $8AD8 invoke_command_on_province
// (body @ $8ADD)

word invoke_command_on_province(word arg1) {
    *(byte*)(fp - 1) = cur_command;    // $8AE0
    cur_command = 192;    // $8AE6
    cur_command = (cur_command | ((unsigned)(arg1 - 0x73F4) / (unsigned)25));    // $8AF7
    vm_syscall(2, 2, 230);    // $8AFF
    cur_command = *(byte*)(fp - 1);    // $8B06
    return *(byte*)(fp - 1);    // $8B09
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8B0A
// $8B0A draw_province_panel
// (body @ $8B0F)

word draw_province_panel(word arg1) {
    call_in_bank(2, 240, 0xB1F5);    // $8B16
    set_cursor_clamped(2, 9);    // $8B1C
    draw_fmt(msg_r_5s_zhou, draw_record_icon(arg1, 0), (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $8B34
    if ((get_province_owner(arg1) ? 0 : 1)) {    // $8B45
    vm_syscall(7, 9, 5, 22, 6, 0, 0);    // $8B50
    set_cursor_clamped(14, 6);    // $8B56
    read_button_p0(msg_open);    // $8B5D
    set_cursor_clamped(14, 7);    // $8B63
    read_button_p0(msg_territory);    // $8B6A
    } else {
    draw_face_or_icon(9, 5, get_entity_namefield_word(arg1->list_next, 1));    // $8B84
    set_cursor_clamped(14, 5);    // $8B8A
    draw_fmt(msg_ruler);    // $8B91
    set_cursor_clamped(15, 6);    // $8B97
    local11 = *(word*)(get_province_owner(arg1));    // $8BA2
    draw_fmt(0x9ECE, draw_entity_name(*(word*)(get_province_owner(arg1)), 2));    // $8BAC
    set_cursor_clamped(15, 7);    // $8BB2
    local11 = *(word*)(get_province_owner(arg1));    // $8BBD
    draw_fmt(0x9ED3, draw_entity_name(*(word*)(get_province_owner(arg1)), 3));    // $8BC7
    set_cursor_clamped(14, 8);    // $8BCD
    draw_fmt(msg_governor);    // $8BD4
    set_cursor_clamped(15, 9);    // $8BDA
    local11 = arg1->list_next;    // $8BE2
    draw_fmt(0x9EE1, draw_entity_name(arg1->list_next, 2));    // $8BEC
    set_cursor_clamped(15, 10);    // $8BF2
    local11 = arg1->list_next;    // $8BFA
    draw_fmt(0x9EE6, draw_entity_name(arg1->list_next, 3));    // $8C04
    local11 = *(word*)((get_province_owner(arg1) + 4));    // $8C0F
    if (!(*(word*)((get_province_owner(arg1) + 4)))) goto L_8C57;    // $8C10
    if (!(list_contains(local11, arg1))) goto L_8C57;    // $8C19
    set_cursor_clamped(22, 5);    // $8C1F
    draw_fmt(msg_advisor);    // $8C26
    set_cursor_clamped(23, 6);    // $8C2D
    draw_fmt(0x9EF3, draw_entity_name(local11, 2));    // $8C3B
    set_cursor_clamped(23, 7);    // $8C42
    draw_fmt(0x9EF8, draw_entity_name(local11, 3));    // $8C50
    goto L_8C5A;    // $8C54
L_8C57:
    }
L_8C5A:
    draw_small_window();    // $8C57
    return draw_confirm_box(1);    // $8C5F
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8C60
// $8C60 enter_province_screen
// (body @ $8C65)

word enter_province_screen(word arg1, word arg2) {
    close_all_windows();    // $8C65
    read_button_p0(0x9EFD);    // $8C6B
    *(byte*)(fp - 1) = (screen_mode & 15);    // $8C74
    *(byte*)&local11 = ((unsigned)(screen_mode & 240) >> 4);    // $8C80
    if ((*(byte*)(fp - 1) != 1)) {    // $8C88
    fade_out_palette(0, 16);    // $8C8E
    }
L_8C95:
    clear_render_state();    // $8C92
    if (*(byte*)&local11) goto L_8CA8;    // $8C98
    vram_buffer_free(2, 3, 28, 24);    // $8CA1
    goto L_8CBB;    // $8CA5
L_8CA8:
    if ((*(byte*)(fp - 1) != 1)) {    // $8CAD
    }
L_8CBB:
    call_in_bank(2, 240, 0xB23B);    // $8CB7
    if (*(byte*)&arg2) {    // $8CBE
    }
L_8CC6:
    draw_province_panel(arg1);    // $8CC2
    invoke_command_on_province(arg1);    // $8CC7
    if ((*(byte*)(fp - 1) != 1)) {    // $8CD0
    }
L_8CDA:
    fade_in_palette(0, 16);    // $8CD6
    screen_mode = 241;    // $8CDD
    return read_button_p0(0x9F04);    // $8CE7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8CE8
// $8CE8 mark_acted
// (body @ $8CED)

word mark_acted(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 1);    // $8CF4
    return *(byte*)((arg1 + 2));    // $8CF5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8CF6
// $8CF6 attempt_persuade
// (body @ $8CFB)

word attempt_persuade(word arg1, word arg2, word arg3, word arg4) {
    local11 = *(word*)((get_province_owner(active_record) + 4));    // $8D04
    if (!(local11)) goto L_8D14;    // $8D06
    if (list_contains(local11, active_record)) goto L_8D16;    // $8D11
L_8D14:
    return 1;    // $8D15
L_8D16:
    if ((((unsigned)vm_rng_mod(100) < (unsigned)((100 - *(byte*)((local11 + 4))) << 1)) ? 1 : 0)) {    // $8D30
    if (!(*(byte*)&arg4)) goto L_8D4D;    // $8D36
    if ((((unsigned)vm_rng_mod(100) < (unsigned)30) ? 1 : 0)) {    // $8D4A
L_8D4D:
    *(byte*)&arg1 = (*(byte*)&arg1 ? 0 : 1);    // $8D58
    }
    }
L_8D5B:
    *(byte*)(fp - 3) = vm_syscall(4, 2);    // $8D61
    vm_syscall(3, 2, 249);    // $8D69
    strcpy(0x7D7A, *(word*)(((((*(byte*)&arg1 ? 1 : 0) + arg2) << 1) + 0xB8C4)));    // $8D84
    draw_portrait_msg(get_entity_namefield_word(local11, 1));    // $8D8F
    wait_blink(1);    // $8D94
    open_window(10, 8, 4);    // $8DA2
    set_cursor_in_window(0, 0);    // $8DA8
    read_button_p0(0x9F0C);    // $8DAF
    draw_fmt_mode1(*(word*)(((arg3 << 1) + 0xB8C4)));    // $8DBB
    vm_syscall(3, 2, *(byte*)(fp - 3));    // $8DC5
    set_cursor_in_window(0, 6);    // $8DCB
    *(byte*)&local10 = prompt_confirm();    // $8DD2
    close_all_windows();    // $8DD5
    read_button_p0(0x9F13);    // $8DDB
    return *(byte*)&local10;    // $8DE2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8DE3
// $8DE3 set_field16_bit7
// (body @ $8DE8)

word set_field16_bit7(word arg1) {
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 128);    // $8DF2
    return *(byte*)((arg1 + 16));    // $8DF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8DF4
// $8DF4 select_command_officer
// (body @ $8DF9)

word select_command_officer(word arg1) {
    *(byte*)(fp - 1) = collect_officers(active_record, 1);    // $8E08
    if ((!(((unsigned)collect_officers(active_record, 1) > (unsigned)2)))) return ((unsigned)collect_officers(active_record, 1) <= (unsigned)2);    // $8E0D
    select_mode = 1;    // $8E12
    return draw_roster_count_header(*(byte*)&arg1, *(byte*)(fp - 1), 1);    // $8E29
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E2A
// $8E2A are_officers_bonded
// (body @ $8E2F)

word are_officers_bonded(word arg1, word arg2) {
    return ((*(byte*)((arg1 + 33)) == ((unsigned)(arg2 - 0x71D4) / (unsigned)34)) || (*(byte*)((arg2 + 33)) == ((unsigned)(arg1 - 0x71D4) / (unsigned)34)));    // $8E58
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E59
// $8E59 is_alliance_pending
// (body @ $8E5E)

word is_alliance_pending(void) {
    return ((*(byte*)((active_ruler + 7)) & 1) ? 1 : 0);    // $8E6D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8E6E
// $8E6E is_province_adjacent
// (body @ $8E73)

word is_province_adjacent(word arg1, word arg2) {
    read_banked_data(2, 244, ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) * 6) + 0xA004), &local9, 6);    // $8E8B
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)6)) {    // $8EAD
        if ((!(((*(byte*)&arg2 + 1) != *(byte*)((*(byte*)(fp - 7) + &local9)))))) return 1;    // $8EA4
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $8EAD
    }
    return 0;    // $8EB9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8EBA
// $8EBA is_foreign_officer
// (body @ $8EBF)

word is_foreign_officer(word arg1) {
    if ((get_province_owner(arg1) ? 0 : 1)) goto L_8EFB;    // $8ECC
    if (((get_province_owner(arg1) == get_province_owner(active_record)) ? 1 : 0)) goto L_8EFB;    // $8EE6
    if (((*(byte*)((arg1 + 15)) != 255) ? 1 : 0)) {    // $8EF8
L_8EFB:
    phi_ret_8f00 = 0;    // $8EFC
    } else {
    phi_ret_8f00 = 1;    // $8EFF
    }
L_8F00:
    return phi_ret_8f00;    // $8F00
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F01
// $8F01 is_officer_captive
// (body @ $8F06)

word is_officer_captive(void) {
    return ((*(byte*)((active_record + 17)) & 3) ? 1 : 0);    // $8F16
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F17
// $8F17 is_province_independent
// (body @ $8F1C)

word is_province_independent(void) {
    if (is_alliance_pending()) goto L_8F34;    // $8F1F
    if ((get_province_owner(active_record) ? 0 : 1)) {    // $8F31
L_8F34:
    phi_ret_8f39 = 1;    // $8F35
    } else {
    phi_ret_8f39 = 0;    // $8F38
    }
L_8F39:
    return phi_ret_8f39;    // $8F39
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F3A
// $8F3A clear_stale_target
// (body @ $8F3F)

word clear_stale_target(void) {
    phi_ret_8f87 = (*(byte*)((active_ruler + 30)) != 255);    // $8F49
    if (phi_ret_8f87) {    // $8F49
    phi_ret_8f87 = (((unsigned)(get_province_owner(((*(byte*)((active_ruler + 31)) * 25) + 0x73F4)) - 0x71D4) / (unsigned)34) != *(byte*)((active_ruler + 32)));    // $8F6E
    if (phi_ret_8f87) {    // $8F6E
    *(byte*)((active_ruler + 30)) = 255;    // $8F7A
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 247);    // $8F86
    phi_ret_8f87 = *(byte*)((active_ruler + 7));    // $8F86
    }
    }
L_8F87:
    return phi_ret_8f87;    // $8F87
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8F88
// $8F88 check_all_one_ruler
// (body @ $8F8D)

word check_all_one_ruler(void) {
    *(byte*)(fp - 1) = 0;    // $8F8E
    *(word*)(fp - 3) = 0x73F4;    // $8F94
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $8FBE
        if ((!(((*(byte*)((*(word*)(fp - 3) + 15)) == 255) ? 1 : 0)))) return 0;    // $8FA9
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8FB2
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $8FBA
    }
    return 1;    // $8FC8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $8FC9
// $8FC9 apply_develop_town
// (body @ $8FCE)

word apply_develop_town(word arg1) {
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op clear_a_high16
    // ext_op umul32
    // ext_op ext_load_b_frame
    // ext_op ext_add32
    // ext_op ext_store_a_at_pop
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op ext_pop_to_a
    // ext_op ext_load_b_frame
    // ext_op sdiv32
    // ext_op ext_noop
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - *(byte*)((active_record + 24)));    // $9009
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) + arg1);    // $9013
    return *(word*)((active_record + 10));    // $9014
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9015
// $9015 calc_develop_effect
// (body @ $901A)

word calc_develop_effect(word arg1, word arg2) {
    if ((!((*(byte*)((arg1 + 8)) != 100)))) return 0;    // $9020
    if (arg2) goto L_902C;    // $9026
    arg2 = 100;    // $902B
L_902C:
    return (((unsigned)(*(byte*)((*(word*)((active_record + 2)) + 6)) * arg2) / (unsigned)0x0190) + vm_rng_mod(2));    // $9041
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9042
// $9042 calc_action_amount
// (body @ $9047)

word calc_action_amount(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (((unsigned)*(byte*)((arg1 + 6)) >> 1) + *(byte*)((arg1 + 4)));    // $9052
    arg2 = scale_pct(arg2, (100 - ((unsigned)*(byte*)&arg3 >> 1)));    // $9065
    *(byte*)(fp - 1) = isqrt(((unsigned)isqrt((*(byte*)(fp - 1) * arg2)) / (unsigned)((unsigned)(difficulty + 1) >> 1)));    // $907E
    sub_byte_floored((fp - 1), difficulty);    // $9089
    return *(byte*)(fp - 1);    // $9090
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9091
// $9091 calc_flood_amount
// (body @ $9096)

word calc_flood_amount(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((active_record + 22)) < (unsigned)100)))) return 0;    // $909F
    return calc_action_amount(arg1, arg2, *(byte*)((active_record + 22)));    // $90B1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $90B2
// $90B2 calc_support_amount
// (body @ $90B7)

word calc_support_amount(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((active_record + 20)) < (unsigned)100)))) return 0;    // $90C0
    return calc_action_amount(arg1, arg2, *(byte*)((active_record + 20)));    // $90D2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $90D3
// $90D3 break_alliance
// (body @ $90D8)

word break_alliance(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = ((unsigned)(arg2 - 0x71D4) / (unsigned)34);    // $90E0
    *(byte*)&local11 = ((unsigned)(arg1 - 0x71D4) / (unsigned)34);    // $90EB
    arg2->rice = (arg2->rice & (~(1 << *(byte*)&local11)));    // $90FD
    arg1->rice = (arg1->rice & (~(1 << *(byte*)(fp - 1))));    // $910D
    if ((*(byte*)((arg2 + 30)) == *(byte*)&local11)) {    // $9118
    *(byte*)((arg2 + 30)) = 255;    // $9122
    }
L_9123:
    if ((*(byte*)((arg1 + 30)) == *(byte*)(fp - 1))) {    // $912D
    *(byte*)((arg1 + 30)) = 255;    // $9137
    }
L_9138:
    adjust_affinity(arg2, arg1, 20);    // $913C
    adjust_affinity(arg1, arg2, 20);    // $9144
    phi_ret_917c = *(byte*)&arg3;    // $914B
    if (phi_ret_917c) {    // $914B
    phi_ret_917c = is_province_flag_set(arg2);    // $9153
    if (phi_ret_917c) {    // $9153
    draw_banner2();    // $9156
    draw_fmt_mode1_c69d(msg_master, draw_entity_name(*(word*)(arg2), 0));    // $9165
    draw_fmt_mode1_c69d(msg_has_broken_your_alliance, draw_entity_name(*(word*)(arg1), 0));    // $9175
    phi_ret_917c = sfx_confirm();    // $9179
    }
    }
L_917C:
    return phi_ret_917c;    // $917C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $917D
// $917D calc_persuade_delta
// (body @ $9182)

word calc_persuade_delta(word arg1, word arg2) {
    return mul_div(arg1, (*(byte*)((arg2 + 6)) + 50), 0x2710);    // $9190
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9191
// $9191 apply_gift_affinity
// (body @ $9196)

word apply_gift_affinity(void) {
    add_word_capped((*(word*)((cmd_subtarget + 2)) + 8), develop_town_amt, 0x7530);    // $91A3
    *(byte*)(fp - 1) = (calc_persuade_delta(develop_town_amt, cmd_officer) + vm_rng_mod(3));    // $91B9
    adjust_affinity(active_ruler, cmd_subtarget, (-*(byte*)(fp - 1)));    // $91C7
    return adjust_affinity(cmd_subtarget, active_ruler, (-*(byte*)(fp - 1)));    // $91DA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $91DB
// $91DB clear_officer_liege_refs
// (body @ $91E0)

word clear_officer_liege_refs(word arg1, word arg2) {
    *(byte*)((arg1 + 9)) = 255;    // $91E6
    phi_val_9215 = (arg1 + 2);    // $91E9
    while (local11) {    // $9215
        if ((*(byte*)((local11 + 19)) != 255)) {    // $91F4
        if ((get_province_owner(((*(byte*)((local11 + 19)) * 25) + 0x73F4)) == arg2)) {    // $9209
        *(byte*)((local11 + 19)) = 255;    // $9213
        }
        }
L_9214:
        phi_val_9215 = local11;    // $9214
        local11 = *(word*)(phi_val_9215);    // $9216
    }
    return local11;    // $921B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $921C
// $921C form_bond
// (body @ $9221)

word form_bond(void) {
    *(byte*)(fp - 1) = ((unsigned)(active_ruler - 0x71D4) / (unsigned)34);    // $922B
    *(byte*)&local11 = ((unsigned)(cmd_subtarget - 0x71D4) / (unsigned)34);    // $9238
    *(byte*)((active_ruler + 33)) = *(byte*)&local11;    // $9244
    local10 = ((*(byte*)&local11 + active_ruler) + 14);    // $924D
    *(byte*)(local10) = scale_pct(*(byte*)(local10), 10);    // $9257
    local10 = ((*(byte*)(fp - 1) + cmd_subtarget) + 14);    // $9260
    *(byte*)(local10) = scale_pct(*(byte*)(local10), 10);    // $926A
    clear_officer_liege_refs(active_ruler, cmd_subtarget);    // $9271
    return clear_officer_liege_refs(cmd_subtarget, active_ruler);    // $927F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9280
// $9280 set_hostage_link
// (body @ $9285)

word set_hostage_link(void) {
    *(byte*)((active_ruler + 30)) = ((unsigned)(cmd_subtarget - 0x71D4) / (unsigned)34);    // $9295
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) & 247);    // $92A1
    *(byte*)((active_ruler + 31)) = ((unsigned)(duel_champions - 0x73F4) / (unsigned)25);    // $92B2
    *(byte*)((active_ruler + 32)) = ((unsigned)(get_province_owner(duel_champions) - 0x71D4) / (unsigned)34);    // $92C7
    return ((unsigned)(get_province_owner(duel_champions) - 0x71D4) / (unsigned)34);    // $92C8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $92C9
// $92C9 declare_war
// (body @ $92CE)

word declare_war(void) {
    *(word*)((active_ruler + 10)) = (*(word*)((active_ruler + 10)) | (1 << ((unsigned)(cmd_subtarget - 0x71D4) / (unsigned)34)));    // $92E5
    *(word*)((cmd_subtarget + 10)) = (*(word*)((cmd_subtarget + 10)) | (1 << ((unsigned)(active_ruler - 0x71D4) / (unsigned)34)));    // $92FD
    adjust_affinity(active_ruler, cmd_subtarget, -20);    // $9306
    adjust_affinity(cmd_subtarget, active_ruler, -20);    // $9312
    clear_officer_liege_refs(active_ruler, cmd_subtarget);    // $931C
    return clear_officer_liege_refs(cmd_subtarget, active_ruler);    // $932A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $932B
// $932B relocate_officer_same_ruler
// (body @ $9330)

word relocate_officer_same_ruler(word arg1, word arg2) {
    build_officer_skill_list(arg1);    // $9338
    phi_val_939a = 0x7BE1;    // $933F
    while (*(word*)(local10)) {    // $939A
        if ((get_province_owner(local11) ? 0 : 1)) goto L_9398;    // $934F
        if (((get_province_owner(arg1) == get_province_owner(local11)) ? 1 : 0)) {    // $9367
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_9398;    // $9379
        unlink_record(arg1, arg2);    // $9385
        relink_officer(local11, arg2);    // $9392
        return 1;    // $9397
        }
L_9398:
        phi_val_939a = (local10 + 2);    // $9399
        local10 = phi_val_939a;    // $939A
        local11 = *(word*)(local10);    // $939D
    }
    return 0;    // $93A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $93A3
// $93A3 apply_recruit_result
// (body @ $93A8)

word apply_recruit_result(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 7) = list_position_status(arg2);    // $93AD
    if ((*(byte*)(fp - 7) == 4)) {    // $93B5
    relink_town_record(active_record, arg2);    // $93C3
    *(byte*)((arg2 + 7)) = *(byte*)((arg3 + 7));    // $93CD
    *(byte*)((arg2 + 8)) = 40;    // $93D3
    apply_loyalty_drop(arg2, get_officer_liege(arg3));    // $93E2
    if (!((*(byte*)((arg2 + 2)) & 2))) goto L_9487;    // $93EB
    local9 = ((*(byte*)((arg2 + 10)) * 34) + 0x71D4);    // $93F8
    if ((local9 != active_ruler)) goto L_9416;    // $93FE
    *(byte*)((arg2 + 8)) = 100;    // $9406
    clear_officer_post(arg2);    // $940F
    goto L_9487;    // $9413
L_9416:
    if ((get_entity_namefield_word(arg2, 0) & get_entity_namefield_word(active_lord, 0))) goto L_9461;    // $9427
    if (!(((unsigned)officer_diff(active_lord, arg2) < (unsigned)officer_diff(*(word*)(local9), arg2)))) goto L_946E;    // $943D
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)(33 - ((unsigned)get_entity_namefield_byte(arg2, 0) / (unsigned)3))) ? 1 : 0))) goto L_946E;    // $945E
L_9461:
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 253);    // $946A
    goto L_9487;    // $946B
L_946E:
L_9487:
    add_byte_capped((arg2 + 8), vm_rng_mod(20), (95 - vm_rng_mod(10)));    // $9483
    *(byte*)((arg2 + 9)) = 1;    // $948B
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $9493
    phi_ret_958a = relink_officer(active_record, arg2);    // $94A3
    } else {
    if (!((*(byte*)(fp - 7) == 1))) goto L_9528;    // $94AB
    phi_val_94ff = *(word*)(arg2);    // $94B0
    while (local11) {    // $94FF
        local10 = *(word*)(local11);    // $94B5
        if ((((unsigned)vm_rng_mod(100) < (unsigned)score_officer_loyalty(local11, arg3, 3)) ? 1 : 0)) goto L_94EF;    // $94CE
        if (relocate_officer_same_ruler(arg1, local11)) goto L_94FE;    // $94D7
        phi_94f6_0 = 0xA784;    // $94EC
        phi_94f6_1 = arg1;    // $94EC
        phi_94f6_2 = local11;    // $94EC
        unlink_record(arg1, local11);    // $94E3
        goto L_94F6;    // $94EC
L_94EF:
        phi_94f6_0 = 0xA7F5;    // $94F3
        phi_94f6_1 = local11;    // $94F3
        phi_94f6_2 = active_ruler;    // $94F3
L_94F6:
L_94FE:
        call_in_bank(2, 224, phi_94f6_0, phi_94f6_1, phi_94f6_2);    // $94FA
        phi_val_94ff = local10;    // $94FE
        local11 = phi_val_94ff;    // $94FF
    }
    unlink_officer_from_list(get_province_owner(arg1), arg1);    // $9512
    link_officer_into_province(active_ruler, arg1);    // $9521
    goto L_954C;    // $9525
L_9528:
    unlink_record(arg1, arg2);    // $9531
    relink_officer(active_record, arg2);    // $9540
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $954B
L_954C:
    assign_officer_to_province(arg2, active_ruler);    // $9557
    phi_ret_958a = (*(byte*)(fp - 7) == 1);    // $9560
    if (!(phi_ret_958a)) goto L_958A;    // $9560
    draw_province_owner_sprite(arg1);    // $956B
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $9579
    *(byte*)((arg1 + 18)) = 255;    // $9581
    *(byte*)((arg1 + 19)) = 255;    // $9589
    phi_ret_958a = 255;    // $9589
    }
L_958A:
    return phi_ret_958a;    // $958A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $958B
// $958B sum_troop_deficit
// (body @ $9590)

word sum_troop_deficit(void) {
    local11 = 0;    // $9591
    phi_val_95af = (active_record + 2);    // $9596
    while (local10) {    // $95AF
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)100)) {    // $959F
        local11 = (local11 + (100 - *(word*)((local10 + 12))));    // $95AD
        }
L_95AE:
        phi_val_95af = local10;    // $95AE
        local10 = *(word*)(phi_val_95af);    // $95B0
    }
    return local11;    // $95B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95B7
// $95B7 calc_conscript_amount
// (body @ $95BC)

word calc_conscript_amount(word arg1) {
    return ((unsigned)(*(byte*)((arg1 + 5)) << 1) / (unsigned)isqrt((province_total_troops(active_record) + 1)));    // $95D0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95D1
// $95D1 calc_town_dev_cap
// (body @ $95D6)

word calc_town_dev_cap(word arg1) {
    return min16(*(word*)((active_record + 8)), (0x7530 - arg1->gold));    // $95EA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $95EB
// $95EB calc_flood_dev_cap
// (body @ $95F0)

word calc_flood_dev_cap(word arg1) {
    return min16(*(word*)((active_record + 10)), (0x7530 - arg1->rice));    // $9604
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9605
// $9605 deduct_develop_spend
// (body @ $960A)

word deduct_develop_spend(word arg1) {
    arg1->gold = (arg1->gold - develop_town_amt);    // $9613
    arg1->rice = (arg1->rice - develop_flood_amt);    // $961D
    return arg1->rice;    // $961E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $961F
// $961F apply_develop_gain
// (body @ $9624)

word apply_develop_gain(word arg1) {
    add_word_capped((arg1 + 8), develop_town_amt, 0x7530);    // $962D
    return add_word_capped((arg1 + 10), develop_flood_amt, 0x7530);    // $963E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $963F
// $963F is_valid_recruit_province
// (body @ $9644)

word is_valid_recruit_province(word arg1, word arg2) {
    local11 = get_province_owner(arg1);    // $9649
    if (((*(byte*)((arg1 + 15)) != 255) ? 1 : 0)) goto L_966F;    // $9659
    if (is_province_adjacent(work_record, ((unsigned)(arg1 - 0x73F4) / (unsigned)25))) goto L_9671;    // $966C
L_966F:
    return 0;    // $9670
L_9671:
    phi_val_9699 = arg1->list_next;    // $9674
    while (local10) {    // $9699
        if (!(*(byte*)&arg2)) goto L_9686;    // $967A
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)30)) goto L_9698;    // $9683
L_9686:
        if (!(!(((*(byte*)((local10 + 3)) & 15) ? 0 : 1)))) return 1;    // $9693
        phi_val_9699 = local10;    // $9698
        local10 = *(word*)(phi_val_9699);    // $969A
    }
    return 0;    // $96A0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96A1
// $96A1 build_target_province_list
// (body @ $96A6)

word build_target_province_list(word arg1, word arg2) {
    *(word*)(fp - 5) = 0x7BE1;    // $96A9
    *(byte*)(fp - 1) = 0;    // $96AC
    phi_val_96d5 = (arg1 + 2);    // $96B1
    while (*(word*)(fp - 3)) {    // $96D5
        if (is_valid_recruit_province(*(word*)(fp - 3), *(byte*)&arg2)) {    // $96BE
        *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $96C4
        *(word*)((*(word*)(fp - 5) + -2)) = *(word*)(fp - 3);    // $96CB
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $96D0
        }
L_96D3:
        phi_val_96d5 = *(word*)(fp - 3);    // $96D3
        *(word*)(fp - 3) = *(word*)(phi_val_96d5);    // $96D6
    }
    *(word*)(*(word*)(fp - 5)) = 0;    // $96E0
    return *(byte*)(fp - 1);    // $96E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96E5
// $96E5 draw_banner2
// (body @ $96EA)

word draw_banner2(void) {
    return draw_season_banner(2);    // $96F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $96F7
// $96F7 blink_wait_selection
// (body @ $96FC)

word blink_wait_selection(void) {
    draw_selection_cursors();    // $96FC
    while (!(wait_frames_or_input(30))) {    // $9705
        blink_selection_cursors();    // $9702
    }
    return guarded_call_c958();    // $9711
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9712
// $9712 draw_small_window
// (body @ $9717)

word draw_small_window(void) {
    return vm_syscall(7, 22, 5, 8, 3, 0, 0);    // $9723
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9724
// $9724 begin_screen_transition
// (body @ $9729)

word begin_screen_transition(void) {
    reset_turn_counters();    // $9729
    fade_out_palette(0, 16);    // $972F
    clear_render_state();    // $9733
    return set_screen_enable(0);    // $973B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $973C
// $973C toggle_fullscreen
// (body @ $9741)

word toggle_fullscreen(word arg1) {
    if (arg1) goto L_974A;    // $9742
    begin_screen_transition();    // $9745
    return 1;    // $9749
L_974A:
    end_fullscreen();    // $9751
    return 0;    // $9756
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9757
// $9757 run_domestic_command
// (body @ $975C)

word run_domestic_command(word arg1) {
    if (count_ruler_provinces()) goto L_9777;    // $975F
    if (*(byte*)&arg1) {    // $9765
    }
L_9770:
    enter_province_screen(active_record, 1);    // $976C
    draw_command_msg(1);    // $9771
    return 1;    // $9776
L_9777:
    return 0;    // $9778
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9779
// $9779 redraw_map_w1
// (body @ $977E)

word redraw_map_w1(void) {
    return redraw_strategic_map();    // $9789
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $978A
// $978A draw_confirm_box
// (body @ $978F)

word draw_confirm_box(word arg1) {
    return draw_labeled_box(23, 9, 6, *(byte*)&arg1);    // $97A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $97A3
// $97A3 close_all_windows
// (body @ $97A8)

word close_all_windows(void) {
    while (open_window_count) {    // $97B6
        close_window();    // $97B2
    }
    return open_window_count;    // $97BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $97BD
// $97BD cmd_conscript
// (body @ $97C2)

word cmd_conscript(void) {
    set_cursor_clamped(3, 24);    // $97C5
    read_button_p0(msg_reduce_soldiers_to_0);    // $97CC
    set_cursor_clamped(3, 25);    // $97D3
    if (!(prompt_confirm())) return 1;    // $97DA
    phi_val_983e = (active_record + 2);    // $97E3
    while (local11) {    // $983E
        local10 = *(word*)((local11 + 12));    // $97E9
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
        mem_7D04 = *(byte*)((local11 + 16));    // $9825
        input_amount = (input_amount + local10);    // $982E
        *(byte*)((local11 + 16)) = 100;    // $9837
        *(word*)((local11 + 12)) = 0;    // $983C
        phi_val_983e = local11;    // $983D
        local11 = *(word*)(phi_val_983e);    // $983F
    }
    return 0;    // $9845
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9846
// $9846 draw_gauge_segment
// (body @ $984B)

word draw_gauge_segment(word arg1) {
    phi_ret_9882 = ((unsigned)war_gauge_level <= (unsigned)*(byte*)&arg1);    // $9854
    if (phi_ret_9882) {    // $9854
    *(byte*)(fp - 1) = (((*(byte*)&arg1 - war_gauge_level) * 7) + 2);    // $9863
    phi_ret_9882 = vm_syscall(8, *(byte*)(fp - 1), 3, 7, 2, ((*(byte*)&arg1 * 14) + gauge_tile_data), 0xB864, 245);    // $987E
    }
L_9882:
    return phi_ret_9882;    // $9882
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9883
// $9883 update_gauge
// (body @ $9888)

word update_gauge(word arg1, word arg2) {
    if ((*(byte*)&arg1 == *(byte*)&arg2)) {    // $9891
    phi_push_98bd = *(byte*)&arg1;    // $9897
    } else {
    vm_syscall(8, ((*(byte*)&arg1 * 7) + 2), 3, 7, 2, 0, 0xB872, 245);    // $98AC
    phi_ret_98c8 = (*(byte*)&arg2 != 255);    // $98B7
    if (!(phi_ret_98c8)) goto L_98C8;    // $98B7
    phi_push_98bd = *(byte*)&arg2;    // $98BA
    }
L_98BD:
    phi_ret_98c8 = draw_gauge_segment((war_gauge_level + phi_push_98bd));    // $98C4
L_98C8:
    return phi_ret_98c8;    // $98C8
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $98C9
// $98C9 subcommand_menu
// (body @ $98CE)

word subcommand_menu(word arg1) {
    *(byte*)(fp - 7) = (war_gauge_level + *(byte*)&arg1);    // $98D7
    local10 = *(byte*)((*(byte*)(fp - 7) + 0x9F57));    // $98E2
    local9 = *(byte*)((*(byte*)(fp - 7) + 0x9F5F));    // $98EB
    *(word*)(fp - 9) = (((*(byte*)&arg1 == 3) ? 0 : 2) + (*(byte*)&arg1 * 7));    // $9901
    vram_buffer_alloc(*(word*)(fp - 9), 5, 9, local10);    // $9908
    phi_val_9943 = 1;    // $990D
    while (((unsigned)local11 <= (unsigned)local10)) {    // $9943
        vm_syscall(8, *(word*)(fp - 9), 5, 9, local11, (*(word*)(((*(byte*)(fp - 7) << 1) + 0x9F67)) + ((local10 - local11) * 9)), (*(word*)(((*(byte*)(fp - 7) << 1) + 0x9F77)) + ((local10 - local11) * 9)), 250);    // $993D
        phi_val_9943 = (local11 + 1);    // $9942
        local11 = phi_val_9943;    // $9943
    }
    do {    // $994A
    } while (read_button(0));    // $994F
    *(word*)(fp - 11) = menu_grid_select(0x9F87, *(byte*)((*(byte*)(fp - 7) + 0x9F57)), *(word*)(fp - 9), 5, 0, 2, local9, 1);    // $9969
    vram_buffer_free(*(word*)(fp - 9), 5, 9, local10);    // $9970
    if ((!((*(word*)(fp - 11) != 1)))) return 0;    // $9979
    cur_command = ((*(byte*)(fp - 7) << 4) | (*(word*)(fp - 11) - 1));    // $9989
    return 1;    // $998D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $998E
// $998E strategic_command_menu
// (body @ $9993)

word strategic_command_menu(void) {
    read_banked_data(2, 245, 0xB864, (fp - 36), 14);    // $999F
    cur_command = 255;    // $99A6
    local8 = active_record;    // $99AC
    menu_state = (menu_state & 3);    // $99B2
    *(byte*)(fp - 1) = 255;    // $99B8
    *(byte*)&local11 = 0;    // $99BC
L_99BF:
    if (!(*(byte*)&local11)) goto L_99CD;    // $99C2
    draw_confirm_box(0);    // $99C6
    goto L_9A1E;    // $99CA
L_99CD:
    if (!((menu_state != *(byte*)(fp - 1)))) goto L_99EB;    // $99D6
    update_gauge(menu_state, *(byte*)(fp - 1));    // $99E1
    *(byte*)(fp - 1) = menu_state;    // $99E8
L_99EB:
    vm_syscall(7, 1, 3, 1, 1, (war_gauge_level ? 226 : 0), 0);    // $99FF
L_9A1E:
    vm_syscall(7, 30, 3, 1, 1, ((war_gauge_level == 4) ? 0 : 225), 0);    // $9A1A
    local10 = read_button(0);    // $9A23
    if (!(read_button(0))) goto L_9A1E;    // $9A24
    switch (local10) {    // $9A28
        case 1: goto L_9A4D;    // $9A28
        case 2: goto L_9A77;    // $9A28
        case 4: goto L_9A89;    // $9A28
        case 6: goto L_9A89;    // $9A28
        case 16: goto L_9AAA;    // $9A28
        case 32: goto L_9AC2;    // $9A28
        case 64: goto L_9AD8;    // $9A28
        case 128: goto L_9B8B;    // $9A28
        default: goto L_99BF;    // $9A28
    }    // $9A28
L_9A4D:
    if (!(*(byte*)&local11)) goto L_9A5F;    // $9A50
    draw_confirm_box(1);    // $9A54
    cur_command = 255;    // $9A5B
    return 255;    // $9A5E
L_9A5F:
    if (!(subcommand_menu(menu_state))) goto L_99BF;    // $9A67
    return update_gauge(menu_state, *(byte*)(fp - 1));    // $9A76
L_9A77:
    redraw_map_w1();    // $9A77
    draw_banner2();    // $9A7A
    blink_wait_selection();    // $9A7D
    enter_province_screen(local8, 0);    // $9A82
    goto L_99BF;    // $9A86
L_9A89:
    if (!(*(byte*)&local11)) goto L_9A97;    // $9A8C
    draw_confirm_box(1);    // $9A90
    goto L_9AA3;    // $9A94
L_9A97:
L_9AA3:
    update_gauge(menu_state, *(byte*)(fp - 1));    // $9A9F
    cur_command = 144;    // $9AA6
    return 144;    // $9AA9
L_9AAA:
    if (!(*(byte*)&local11)) goto L_99BF;    // $9AAD
    draw_confirm_box(1);    // $9AB1
L_9AB6:
    *(byte*)&local11 = 0;    // $9AB6
L_9AB9:
    *(byte*)(fp - 1) = 255;    // $9ABC
    goto L_99BF;    // $9ABF
L_9AC2:
    if (*(byte*)&local11) goto L_99BF;    // $9AC5
    update_gauge(menu_state, *(byte*)(fp - 1));    // $9AD0
    goto L_9AB6;    // $9AD5
L_9AD8:
    if (*(byte*)&local11) goto L_99BF;    // $9ADB
    if (menu_state) goto L_9B7C;    // $9AE1
    if (!(war_gauge_level)) goto L_99BF;    // $9AE7
    update_gauge(menu_state, *(byte*)(fp - 1));    // $9AF2
    war_gauge_level = (war_gauge_level - 1);    // $9AFA
    read_banked_data(2, 245, ((war_gauge_level * 14) + gauge_tile_data), &local1, 14);    // $9B10
    local9 = 7;    // $9B15
L_9B16:
    *(byte*)(fp - 38) = *(byte*)((local9 + (fp - 23)));    // $9B1E
    *(byte*)(fp - 37) = *(byte*)((local9 + &local4));    // $9B29
    *(byte*)(fp - 40) = *(byte*)((local9 + (fp - 37)));    // $9B34
    *(byte*)(fp - 39) = *(byte*)((local9 + (fp - 30)));    // $9B3F
    vram_buffer_alloc(2, 3, 27, 2);    // $9B47
    vram_buffer_free(3, 3, 27, 2);    // $9B50
    vm_syscall(8, 2, 3, 1, 2, (fp - 38), (fp - 40), 255);    // $9B64
    local9 = (local9 - 1);    // $9B6A
    if ((local9 > 0)) goto L_9B16;    // $9B6E
    phi_push_9b74 = war_gauge_level;    // $9B71
L_9B74:
    draw_gauge_segment(phi_push_9b74);    // $9B75
    goto L_9AB9;    // $9B79
L_9B7C:
    phi_val_9b80 = (menu_state - 1);    // $9B7F
L_9B80:
    menu_state = phi_val_9b80;    // $9B80
    wait_n_frames(10);    // $9B84
    goto L_99BF;    // $9B88
L_9B8B:
    if (*(byte*)&local11) goto L_99BF;    // $9B8E
    if ((menu_state != 3)) goto L_9C31;    // $9B96
    if (!(((unsigned)war_gauge_level < (unsigned)4))) goto L_99BF;    // $9B9E
    update_gauge(menu_state, *(byte*)(fp - 1));    // $9BA9
    war_gauge_level = (war_gauge_level + 1);    // $9BB1
    read_banked_data(2, 245, (((war_gauge_level + 3) * 14) + gauge_tile_data), &local1, 14);    // $9BC8
    local9 = 0;    // $9BCD
L_9BCE:
    *(byte*)(fp - 38) = *(byte*)((local9 + &local1));    // $9BD6
    *(byte*)(fp - 37) = *(byte*)((local9 + (fp - 15)));    // $9BE1
    *(byte*)(fp - 40) = *(byte*)((local9 + (fp - 36)));    // $9BEC
    *(byte*)(fp - 39) = *(byte*)((local9 + (fp - 29)));    // $9BF7
    vram_buffer_alloc(3, 3, 27, 2);    // $9BFF
    vram_buffer_free(2, 3, 27, 2);    // $9C08
    vm_syscall(8, 29, 3, 1, 2, (fp - 38), (fp - 40), 255);    // $9C1D
    local9 = (local9 + 1);    // $9C23
    if ((local9 < 7)) goto L_9BCE;    // $9C27
    phi_push_9b74 = (war_gauge_level + 3);    // $9C2E
    goto L_9B74;    // $9C2E
L_9C31:
    phi_val_9b80 = (menu_state + 1);    // $9C35
    goto L_9B80;    // $9C35
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C38
// $9C38 invoke_end_turn
// (body @ $9C3D)

word invoke_end_turn(void) {
    *(byte*)(fp - 1) = cur_command;    // $9C40
    cur_command = 224;    // $9C46
    vm_syscall(2, 2, 231);    // $9C4E
    cur_command = *(byte*)(fp - 1);    // $9C55
    return *(byte*)(fp - 1);    // $9C58
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C59
// $9C59 lerp_march_pos
// (body @ $9C5E)

word lerp_march_pos(word arg1, word arg2, word arg3) {
    return (((((arg2 - arg1) << 3) * arg3) / march_step_count) + (arg1 << 3));    // $9C6F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C70
// $9C70 set_march_sound
// (body @ $9C75)

word set_march_sound(word arg1) {
    return vm_syscall(5, (*(byte*)&arg1 ? 0x9F88 : 0x9F90));    // $9C8A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank01.asm sub $9C8B
// $9C8B animate_army_march
// (body @ $9C90)

word animate_army_march(word arg1, word arg2) {
    if (((screen_mode & 15) == 1)) {    // $9C97
    reset_turn_counters();    // $9C9A
    }
L_9CA0:
    redraw_map_w1();    // $9C9D
    set_march_sound(1);    // $9CA1
    palette_copy_to_shadow(16, 16, 0x9F98);    // $9CAC
    vm_syscall(14);    // $9CB1
    *(byte*)(fp - 7) = (((unsigned)get_record_map_coord(arg1, 0) > (unsigned)get_record_map_coord(arg2, 0)) ? 0 : 1);    // $9CCC
    phi_val_9d08 = 0;    // $9CD0
    while ((local11 < march_step_count)) {    // $9D08
        local10 = lerp_march_pos(get_record_map_coord(arg1, 0), get_record_map_coord(arg2, 0), local11);    // $9CE6
        local9 = lerp_march_pos(get_record_map_coord(arg1, 1), get_record_map_coord(arg2, 1), local11);    // $9CFA
        draw_march_sprite(local10, local9, *(byte*)(fp - 7), 1);    // $9D02
        phi_val_9d08 = (local11 + 1);    // $9D07
        local11 = phi_val_9d08;    // $9D08
    }
    draw_march_sprite(local10, local9, *(byte*)(fp - 7), 0);    // $9D18
    palette_copy_to_shadow(16, 16, 0x9FA8);    // $9D23
    vm_syscall(14);    // $9D28
    return set_march_sound(0);    // $9D31
}
