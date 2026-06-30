// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8003
// $8003 world_turn_entry
// (body @ $8008)

word world_turn_entry(void) {
    local11 = vm_syscall(4, 2);    // $800E
    vm_syscall(3, 2, 238);    // $8014
    process_world_turn();    // $8018
    return vm_syscall(3, 2, local11);    // $8022
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8023
// $8023 find_officer_by_id
// (body @ $8028)

word find_officer_by_id(word arg1) {
    local11 = 0x6031;    // $802B
    *(byte*)(fp - 3) = 0;    // $802D
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)215)) {    // $805C
        if (!((*(word*)((local11 + 19)) != 1))) goto L_804E;    // $803A
        if ((!((get_entity_namefield_word(local11, 1) != *(byte*)&arg1)))) return local11;    // $8049
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8052
        local11 = (local11 + 21);    // $8059
    }
    return 0;    // $8067
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8068
// $8068 pick_free_officer
// (body @ $806D)

word pick_free_officer(word arg1) {
    *(byte*)&local11 = 0;    // $806E
    *(word*)(fp - 7) = 0;    // $8072
    goto L_80FB;    // $8075
L_8078:
    *(byte*)(fp - 5) = get_officer_skill_244(arg1, *(byte*)(fp - 1));    // $8088
    if (!((get_officer_skill_244(arg1, *(byte*)(fp - 1)) != 255))) goto L_80F7;    // $808F
    *(word*)(fp - 9) = ((*(byte*)(fp - 5) * 25) + 0x73F4);    // $809C
    if (!((get_province_owner(*(word*)(fp - 9)) ? 0 : 1))) goto L_80B4;    // $80AC
    goto L_80BC;    // $80B1
L_80B4:
L_80BC:
    *(byte*)(fp - 3) = *(byte*)((get_province_owner(*(word*)(fp - 9)) + 6));    // $80BC
    *(byte*)&local10 = ((((unsigned)*(byte*)((*(word*)(fp - 9) + 21)) >> 1) + *(byte*)(fp - 3)) + 1);    // $80D1
    if (!(((unsigned)((((unsigned)*(byte*)((*(word*)(fp - 9) + 21)) >> 1) + *(byte*)(fp - 3)) + 1) > (unsigned)*(byte*)&local11))) goto L_80F7;    // $80D6
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0))) goto L_80F7;    // $80EA
    *(byte*)&local11 = *(byte*)&local10;    // $80F0
    *(word*)(fp - 7) = *(word*)(fp - 9);    // $80F5
L_80F7:
L_80FB:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $80FB
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_8078;    // $8103
    return *(word*)(fp - 7);    // $8108
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8109
// $8109 relink_rice_record
// (body @ $810E)

word relink_rice_record(word arg1, word arg2) {
    local11 = *(word*)(arg2);    // $8110
    local10 = list_find(arg1->field_6, arg2);    // $8121
    if (local10) goto L_812C;    // $8123
    goto L_812D;    // $8129
L_812C:
L_812D:
    *(word*)(local10) = local11;    // $812E
    return local11;    // $812F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8130
// $8130 run_recruit_and_events
// (body @ $8135)

word run_recruit_and_events(void) {
    run_monthly_upkeep();    // $8135
    spawn_free_officer();    // $8138
    return run_annual_officer_processing();    // $813E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $813F
// $813F run_seasonal_event
// (body @ $8144)

word run_seasonal_event(word arg1) {
    switch (*(byte*)&arg1) {    // $8147
    case 0:
        run_gold_tax();    // $8156
        memset(0x783B, 9, 255);    // $8160
    default:
L_816F:
        memset(event_province, 9, 255);    // $816B
        if (((unsigned)*(byte*)&arg1 < (unsigned)2)) {    // $8174
        }
L_817F:
        roll_random_event(*(byte*)&arg1);    // $817B
        if ((*(byte*)&arg1 & 1)) goto L_818A;    // $8184
L_818A:
        run_revolt_event();    // $8187
        return run_officer_migration();    // $818D
    case 1:
        if ((mem_783B == 255)) goto L_819E;    // $8195
        event_flood();    // $8198
        goto L_816F;    // $819B
L_819E:
        if ((event_province == 255)) goto L_816F;    // $81A5
    case 3:
L_81A8:
        event_plague();    // $81A8
        goto L_816F;    // $81AB
    case 2:
        run_food_harvest();    // $81AE
        event_flood();    // $81B1
        goto L_81A8;    // $81B4
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $81B7
// $81B7 run_officer_aging
// (body @ $81BC)

word run_officer_aging(void) {
    run_defection_sweep();    // $81BC
    return sub_A118();    // $81C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $81C3
// $81C3 check_unification
// (body @ $81C8)

word check_unification(void) {
    local11 = 0x73F4;    // $81CB
    *(word*)(fp - 5) = get_province_owner(local11);    // $81D1
    *(byte*)(fp - 3) = 0;    // $81D4
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $8219
        if ((get_province_owner(local11) ? 0 : 1)) goto L_81FC;    // $81E7
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) {    // $81F9
L_81FC:
        return 0;    // $81FD
        }
L_81FE:
        if ((!((get_province_owner(local11) == *(word*)(fp - 5))))) return 0;    // $8206
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $820F
        local11 = (local11 + 25);    // $8216
    }
    return 1;    // $8223
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8224
// $8224 redraw_map_wrap
// (body @ $8229)

word redraw_map_wrap(void) {
    return redraw_strategic_map();    // $8234
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8235
// $8235 process_world_turn
// (body @ $823A)

word process_world_turn(void) {
    if (!(!((option_flags & 32)))) return (option_flags & 32);    // $8240
    if (check_unification()) {    // $8247
    maybe_reset_audio();    // $824A
    }
L_8250:
    os_enter_mode_242();    // $824D
    cur_month = (cur_month + 1);    // $8254
    if ((cur_month == 12)) {    // $8259
    cur_year = (cur_year + 1);    // $8260
    cur_month = 0;    // $8264
    }
L_8267:
    draw_date_header();    // $8267
    draw_season_banner(0);    // $8272
    if (cur_month) goto L_827F;    // $8279
L_827F:
    run_recruit_and_events();    // $827C
    if (((unsigned)cur_month % (unsigned)3)) goto L_8294;    // $8284
    run_seasonal_event(((unsigned)cur_month / (unsigned)3));    // $828D
L_8294:
    redraw_map_wrap();    // $8291
    run_officer_aging();    // $8294
    recompute_province_power();    // $8297
    if (!((option_flags & 64))) goto L_82BC;    // $82A0
    option_flags = (option_flags & 191);    // $82AB
    while (open_window_count) {    // $82BC
        close_window();    // $82B8
    }
    return open_window_count;    // $82C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $82C3
// $82C3 sort_province_officers
// (body @ $82C8)

word sort_province_officers(word arg1) {
    *(word*)(fp - 96) = (fp - 94);    // $82CB
    *(byte*)(fp - 3) = 0;    // $82CE
    phi_val_82e8 = (arg1 + 2);    // $82D3
    goto L_82E8;    // $82D3
L_82D6:
    *(word*)(fp - 96) = (*(word*)(fp - 96) + 2);    // $82D9
    *(word*)((*(word*)(fp - 96) + -2)) = local8;    // $82DF
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $82E4
    phi_val_82e8 = local8;    // $82E7
L_82E8:
    local8 = *(word*)(phi_val_82e8);    // $82E9
    if (local8) goto L_82D6;    // $82EB
    *(word*)(*(word*)(fp - 96)) = 0;    // $82F1
    if ((!(((unsigned)*(byte*)(fp - 3) >= (unsigned)2)))) return ((unsigned)*(byte*)(fp - 3) < (unsigned)2);    // $82F7
    *(word*)(fp - 96) = (fp - 94);    // $82FE
    if (((*(byte*)((*(word*)(fp - 94) + 15)) != 255) ? 1 : 0)) goto L_831F;    // $8310
    if (is_list_head(*(word*)((*(word*)(fp - 94) + 2)))) goto L_8320;    // $831C
L_831F:
    return is_list_head(*(word*)((*(word*)(fp - 94) + 2)));    // $831F
L_8320:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 1);    // $8324
    *(word*)(fp - 96) = (*(word*)(fp - 96) + 2);    // $832A
    if ((!(((unsigned)*(byte*)(fp - 3) >= (unsigned)2)))) return ((unsigned)*(byte*)(fp - 3) < (unsigned)2);    // $8331
    *(byte*)&local10 = (*(byte*)(fp - 3) - 1);    // $8339
    *(byte*)(fp - 5) = 0;    // $833D
    goto L_83E4;    // $8340
L_8343:
    if (*(word*)((*(word*)(*(word*)(fp - 96)) + 2))) {    // $8348
    officer_avg_attr(*(word*)((*(word*)(*(word*)(fp - 96)) + 2)));    // $8358
    } else {
    }
L_8360:
    *(byte*)(fp - 1) = 0;    // $8360
    *(word*)(fp - 98) = (*(word*)(fp - 96) + 2);    // $8366
    *(byte*)&local9 = (*(byte*)(fp - 5) + 1);    // $836C
    goto L_83C9;    // $836F
L_8372:
    local8 = *(word*)(*(word*)(fp - 98));    // $8375
    if (((*(byte*)((local8 + 15)) != 255) ? 1 : 0)) {    // $8385
    } else {
    }
L_839B:
    *(byte*)&local11 = officer_avg_attr(*(word*)((local8 + 2)));    // $839B
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) {    // $83A7
    *(word*)(*(word*)(fp - 98)) = *(word*)(*(word*)(fp - 96));    // $83AF
    *(word*)(*(word*)(fp - 96)) = local8;    // $83B3
    *(byte*)(fp - 1) = *(byte*)&local11;    // $83B7
    }
L_83BA:
    *(byte*)&local9 = (*(byte*)&local9 + 1);    // $83BE
    *(word*)(fp - 98) = (*(word*)(fp - 98) + 2);    // $83C5
L_83C9:
    if (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 3))) goto L_8372;    // $83D2
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $83D9
    *(word*)(fp - 96) = (*(word*)(fp - 96) + 2);    // $83E0
L_83E4:
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)*(byte*)&local10)) goto L_8343;    // $83ED
    return list_walk_bd3e((fp - 94));    // $83FF
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8400
// $8400 recompute_province_power
// (body @ $8405)

word recompute_province_power(void) {
    *(byte*)(fp - 1) = 0;    // $8406
    *(word*)(fp - 9) = 0x71D4;    // $840C
    *(word*)(fp - 5) = 0x7807;    // $8411
    goto L_8444;    // $8413
L_8416:
    if (*(word*)(*(word*)(fp - 9))) {    // $8419
    if (*(word*)((*(word*)(fp - 9) + 2))) {    // $8420
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $8426
    *(word*)((*(word*)(fp - 5) + -2)) = *(word*)(fp - 9);    // $842D
    }
    }
L_8434:
    sort_province_officers(*(word*)(fp - 9));    // $8430
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8438
    *(word*)(fp - 9) = (*(word*)(fp - 9) + 34);    // $8440
L_8444:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)16)) goto L_8416;    // $844A
    *(word*)(*(word*)(fp - 5)) = 0;    // $8450
    goto L_84A1;    // $8454
L_8457:
    *(word*)(fp - 3) = 0;    // $8458
    phi_val_848f = (*(word*)(fp - 9) + 2);    // $845D
    goto L_848F;    // $845D
L_8460:
    if (((*(byte*)((*(word*)(fp - 11) + 15)) != 255) ? 1 : 0)) goto L_848D;    // $8470
    *(word*)(fp - 3) = (*(word*)(fp - 3) + (province_total_troops(*(word*)(fp - 11)) + (list_count(*(word*)((*(word*)(fp - 11) + 2))) * 10)));    // $848B
L_848D:
    phi_val_848f = *(word*)(fp - 11);    // $848D
L_848F:
    *(word*)(fp - 11) = *(word*)(phi_val_848f);    // $8490
    if (*(word*)(fp - 11)) goto L_8460;    // $8494
    *(word*)((*(word*)(fp - 9) + 12)) = *(word*)(fp - 3);    // $849D
L_84A1:
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $84A1
    *(word*)(fp - 9) = *(word*)(*(word*)(fp - 5));    // $84A6
    if (*(word*)(*(word*)(fp - 5))) goto L_8457;    // $84A8
    goto L_84E4;    // $84AE
L_84B1:
    goto L_84D8;    // $84B3
L_84B6:
    if (((unsigned)*(word*)((*(word*)(*(word*)(fp - 5)) + 12)) > (unsigned)*(word*)((*(word*)(*(word*)(fp - 7)) + 12)))) {    // $84C3
    *(word*)(fp - 9) = *(word*)(*(word*)(fp - 5));    // $84C9
    *(word*)(*(word*)(fp - 5)) = *(word*)(*(word*)(fp - 7));    // $84D0
    *(word*)(*(word*)(fp - 7)) = *(word*)(fp - 9);    // $84D5
    }
L_84D6:
L_84D8:
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 2);    // $84D9
    if (*(word*)(*(word*)(fp - 7))) goto L_84B6;    // $84DE
L_84E4:
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $84E4
    if (*(word*)(*(word*)(fp - 5))) goto L_84B1;    // $84E9
    return *(word*)(*(word*)(fp - 5));    // $84EC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $84ED
// $84ED officer_departs
// (body @ $84F2)

word officer_departs(word arg1, word arg2) {
    unlink_record(arg1, arg2);    // $84FB
    local11 = get_officer_liege(arg2);    // $8504
    if (is_province_flag_set(get_officer_liege(arg2))) {    // $850A
    draw_window_msg_df12();    // $850D
    draw_fmt(msg_c1_master, draw_entity_name(*(word*)(local11), 0));    // $851C
    draw_fmt(msg_of_province_has_become_a, draw_entity_name(arg2, 0), (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $8534
    sfx_confirm();    // $8538
    }
L_8540:
    wait_for_button_x6(10);    // $853C
    return dismiss_officer(*(word*)(((vm_rng_mod(call_in_bank(2, 224, 0xA909, arg1)) << 1) + 0x7BE1)), arg2);    // $8564
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8565
// $8565 grow_population
// (body @ $856A)

word grow_population(word arg1) {
    *(byte*)((arg1 + 24)) = max16((vm_rng_mod(5) + 10), scale_pct(*(byte*)((arg1 + 24)), 80));    // $8585
    return *(byte*)((arg1 + 24));    // $8586
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8587
// $8587 find_replacement_officer
// (body @ $858C)

word find_replacement_officer(word arg1, word arg2) {
    build_officer_skill_list(arg1);    // $8594
    phi_val_85e6 = 0x7BE1;    // $859B
    while (*(word*)(local10)) {    // $85E6
        if ((get_province_owner(local11) ? 0 : 1)) goto L_85E4;    // $85AB
        if ((((unsigned)(get_province_owner(local11) - 0x71D4) / (unsigned)34) == *(byte*)((arg2 + 7)))) {    // $85C0
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_85E4;    // $85D2
        relink_officer(local11, arg2);    // $85DE
        return 1;    // $85E3
        }
L_85E4:
        phi_val_85e6 = (local10 + 2);    // $85E5
        local10 = phi_val_85e6;    // $85E6
        local11 = *(word*)(local10);    // $85E9
    }
    return 0;    // $85EE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $85EF
// $85EF calc_officer_affinity
// (body @ $85F4)

word calc_officer_affinity(word arg1, word arg2) {
    *(byte*)&local11 = get_entity_namefield_byte(arg2, 0);    // $85FA
    if ((*(byte*)((arg2 + 2)) & 2)) {    // $8602
    *(byte*)(fp - 1) = officer_attr_diff(*(word*)(arg1), arg2);    // $8614
    sub_byte_floored((fp - 1), (officer_attr_diff(*(word*)(((*(byte*)((arg2 + 10)) * 34) + 0x71D4)), arg2) + *(byte*)&local11));    // $863A
    } else {
    if (!((get_entity_namefield_word(*(word*)(get_officer_liege(arg2)), 0) & get_entity_namefield_word(arg2, 0)))) goto L_865D;    // $8656
    goto L_867D;    // $865A
L_865D:
L_867D:
    *(byte*)(fp - 1) = (100 - ((unsigned)(officer_attr_diff(arg2, *(word*)(get_officer_liege(arg2))) + *(byte*)&local11) >> 2));    // $867D
    }
L_8680:
    return *(byte*)(fp - 1);    // $8683
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8684
// $8684 process_officer_loyalty
// (body @ $8689)

word process_officer_loyalty(word arg1, word arg2) {
    local9 = arg2->list_next;    // $868C
    phi_val_86f3 = *(word*)(local9);    // $868F
    while (local11) {    // $86F3
        local10 = *(word*)(local11);    // $8694
        if ((((unsigned)vm_rng_mod(100) < (unsigned)calc_officer_affinity(arg1, local11)) ? 1 : 0)) goto L_86D5;    // $86AC
        unlink_record(arg2, local11);    // $86B8
        if (find_replacement_officer(arg2, local11)) goto L_86F2;    // $86C2
        dismiss_officer(arg2, local11);    // $86CE
        goto L_86F2;    // $86D2
L_86D5:
        assign_officer_to_province(local11, arg1);    // $86DE
L_86F2:
        add_byte_capped((local11 + 8), vm_rng_mod(20), 100);    // $86EE
        phi_val_86f3 = local10;    // $86F2
        local11 = phi_val_86f3;    // $86F3
    }
    return local11;    // $86F8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $86F9
// $86F9 init_ruler_relations
// (body @ $86FE)

word init_ruler_relations(word arg1, word arg2) {
    memset((arg1 + 14), 16, 50);    // $8705
    *(byte*)(fp - 3) = ((unsigned)(arg1 - 0x71D4) / (unsigned)34);    // $8711
    local9 = (~(1 << *(byte*)(fp - 3)));    // $871C
    local11 = 0x71D4;    // $8720
    *(byte*)&local10 = 0;    // $8722
    while (((unsigned)*(byte*)&local10 < (unsigned)16)) {    // $875E
        *(word*)((local11 + 10)) = (*(word*)((local11 + 10)) & local9);    // $872F
        if (*(word*)(local11)) {    // $8732
        if ((local11 != arg1)) {    // $8738
        *(byte*)(((*(byte*)(fp - 3) + local11) + 14)) = ((local11 == arg2) ? 100 : 50);    // $874F
        }
        }
L_8750:
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $8754
        local11 = (local11 + 34);    // $875B
    }
    return ((unsigned)*(byte*)&local10 < (unsigned)16);    // $8767
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8768
// $8768 init_province_owner
// (body @ $876D)

word init_province_owner(word arg1, word arg2) {
    *(byte*)((arg2 + 14)) = ((unsigned)(arg1 - 0x71D4) / (unsigned)34);    // $8778
    *(byte*)((arg2 + 18)) = 255;    // $8780
    *(byte*)((arg2 + 19)) = 255;    // $8788
    *(byte*)((arg2 + 16)) = (*(byte*)((arg2 + 16)) & 251);    // $8793
    return *(byte*)((arg2 + 16));    // $8794
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8795
// $8795 init_province_record
// (body @ $879A)

word init_province_record(word arg1, word arg2) {
    *(word*)(arg1) = arg2;    // $879C
    arg1->general = 0;    // $87A1
    *(byte*)((arg1 + 6)) = 50;    // $87A7
    *(byte*)((arg1 + 7)) = 0;    // $87AC
    *(byte*)((arg1 + 8)) = 255;    // $87B3
    *(byte*)((arg1 + 9)) = 255;    // $87BA
    arg1->rice = 0;    // $87BF
    *(byte*)((arg1 + 30)) = 255;    // $87C7
    *(byte*)((arg1 + 31)) = 255;    // $87CF
    *(byte*)((arg1 + 32)) = 255;    // $87D7
    *(byte*)((arg1 + 33)) = 255;    // $87DF
    return 255;    // $87E0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $87E1
// $87E1 find_free_ruler_slot
// (body @ $87E6)

word find_free_ruler_slot(void) {
    *(byte*)(fp - 3) = 0;    // $87E7
    local11 = 0x71D4;    // $87ED
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)16)) {    // $8806
        if (!(*(word*)(local11))) return local11;    // $87F3
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $87FC
        local11 = (local11 + 34);    // $8803
    }
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)16);    // $880F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8810
// $8810 officer_declares_independence
// (body @ $8815)

word officer_declares_independence(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 5) = ((*(byte*)((arg2 + 2)) & 8) ? 1 : 0);    // $8822
    local10 = get_province_owner(arg1);    // $882A
    local11 = find_free_ruler_slot();    // $882E
    unlink_officer_from_list(local10, arg1);    // $8838
    *(byte*)((arg2 + 7)) = ((unsigned)(local11 - 0x71D4) / (unsigned)34);    // $8847
    clear_officer_post(arg2);    // $8850
    *(word*)((local11 + 2)) = 0;    // $8858
    link_officer_into_province(local11, arg1);    // $8862
    init_province_record(local11, arg2);    // $8868
    init_province_owner(local11, arg1);    // $886E
    process_officer_loyalty(local11, arg1);    // $8874
    init_ruler_relations(local11, local10);    // $887A
    *(byte*)((((unsigned)(local11 - 0x71D4) / (unsigned)34) + 0x77F7)) = 0;    // $888C
    if (*(byte*)&arg3) goto L_88AF;    // $8890
    draw_map_popup(5);    // $889B
    wait_blink(1);    // $88A0
L_88AF:
    close_window();    // $88AB
    draw_province_owner_sprite(arg1);    // $88B7
    draw_window_msg_df12();    // $88BB
    if (*(byte*)(fp - 5)) {    // $88C1
    draw_fmt(msg_c1_someone_tricked_of, draw_entity_name(*(word*)(local11), 0));    // $88D0
    draw_fmt(0xA83D, (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $88E1
    draw_fmt(msg_against, draw_entity_name(*(word*)(local10), 0));    // $88F1
    } else {
    }
L_8912:
    draw_fmt(msg_c1_of_province_has_started, draw_entity_name(*(word*)(local11), 0), (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $890E
    wait_for_button_x6(25);    // $8914
    draw_window_msg_df12();    // $8918
    draw_fmt_mode1_c69d(msg_c1_has_overthrown_the_ruler, draw_entity_name(arg1->list_next, 0));    // $8928
    sfx_cancel();    // $892C
    return wait_for_button_x6(10);    // $8934
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8935
// $8935 run_defection_sweep
// (body @ $893A)

word run_defection_sweep(void) {
    *(byte*)&local9 = (60 - (difficulty * 10));    // $8944
    *(byte*)&local8 = 0;    // $8948
    local11 = 0x73F4;    // $894E
    *(byte*)(fp - 5) = 0;    // $8950
    goto L_8A66;    // $8953
L_8956:
    *(byte*)((local11 + 16)) = (*(byte*)((local11 + 16)) & 119);    // $895F
    *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 251);    // $896A
    if (!(get_province_owner(local11))) goto L_89AC;    // $8970
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)(((unsigned)*(byte*)((get_province_owner(local11) + 6)) >> 2) + *(byte*)&local9)) ? 1 : 0))) goto L_89A1;    // $8993
    goto L_89AB;    // $899E
L_89A1:
L_89AB:
    *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 253);    // $89AB
L_89AC:
    phi_val_89b8 = (local11 + 4);    // $89AE
    goto L_89B8;    // $89AE
L_89B1:
    sub_9DD6(local10, 0);    // $89B3
    phi_val_89b8 = local10;    // $89B7
L_89B8:
    local10 = *(word*)(phi_val_89b8);    // $89B9
    if (local10) goto L_89B1;    // $89BB
    if (((unsigned)active_officer_count >= (unsigned)16)) goto L_8A58;    // $89C4
    if ((get_province_owner(local11) ? 0 : 1)) goto L_8A58;    // $89D4
    if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_8A58;    // $89E6
    local10 = *(word*)((local11 + 2));    // $89EC
    if (is_list_head(local10)) goto L_8A58;    // $89F2
    if ((*(byte*)((local10 + 2)) & 2)) goto L_8A58;    // $89FA
    *(byte*)(fp - 7) = (((difficulty * 10) + get_entity_namefield_byte(local10, 2)) + 5);    // $8A0C
    sub_byte_floored((fp - 7), (*(byte*)((local10 + 8)) + get_entity_namefield_byte(local10, 0)));    // $8A20
    if ((*(byte*)((local10 + 2)) & 8)) goto L_8A43;    // $8A29
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)(fp - 7)) ? 1 : 0))) goto L_8A58;    // $8A40
L_8A43:
    officer_declares_independence(local11, local10, *(byte*)&local8);    // $8A49
    *(byte*)&local8 = 1;    // $8A4E
    active_officer_count = (active_officer_count + 1);    // $8A55
L_8A58:
    local11 = (local11 + 25);    // $8A5B
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $8A62
L_8A66:
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)41)) goto L_8956;    // $8A6C
    return ((unsigned)*(byte*)(fp - 5) < (unsigned)41);    // $8A6F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8A70
// $8A70 play_alert_sfx
// (body @ $8A75)

word play_alert_sfx(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $8A88
        play_sfx(7, 1);    // $8A7B
        wait_n_frames(10);    // $8A80
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8A88
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)6);    // $8A93
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8A94
// $8A94 redraw_province_owners
// (body @ $8A99)

word redraw_province_owners(void) {
    local10 = 0;    // $8A9A
    local11 = 0x73F4;    // $8A9E
    while (((unsigned)local10 < (unsigned)41)) {    // $8B1E
        local9 = get_record_map_coord(local11, 0);    // $8AA8
        local8 = get_record_map_coord(local11, 1);    // $8AAF
        *(byte*)(fp - 11) = *(byte*)((local11 + 14));    // $8AB3
        *(byte*)(fp - 9) = (*(byte*)((local11 + 14)) != 255);    // $8ABA
        *(byte*)&local7 = (*(byte*)((local11 + 17)) & 64);    // $8AC4
        if (!(*(byte*)&local7)) goto L_8AFA;    // $8ACA
        if (*(byte*)(fp - 9)) {    // $8AD0
        *(byte*)&local6 = (*(byte*)((*(byte*)(fp - 11) + 0x600A)) & 15);    // $8ADD
        } else {
        *(byte*)&local6 = 0;    // $8AF3
        goto L_8B00;    // $8AF7
L_8AFA:
        *(byte*)&local6 = 56;    // $8AFC
        }
L_8B00:
        *(byte*)(fp - 13) = 8;    // $8B00
        vm_syscall(7, local9, local8, 1, 1, *(byte*)&local6, *(byte*)(fp - 13));    // $8B10
        local10 = (local10 + 1);    // $8B16
        local11 = (local11 + 25);    // $8B1B
    }
    return ((unsigned)local10 < (unsigned)41);    // $8B25
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8B26
// $8B26 highlight_event_provinces
// (body @ $8B2B)

word highlight_event_provinces(word arg1) {
    play_alert_sfx();    // $8B2B
    while (open_window_count) {    // $8B3C
        close_window();    // $8B38
    }
    *(word*)(fp - 3) = 0x73F4;    // $8B45
    *(byte*)(fp - 1) = 0;    // $8B48
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $8B6A
        *(byte*)((*(word*)(fp - 3) + 17)) = (*(byte*)((*(word*)(fp - 3) + 17)) & 191);    // $8B59
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $8B5E
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8B66
    }
    switch (*(byte*)&arg1) {    // $8B76
    case 0:
        goto L_8BA4;    // $8B86
    case 1:
    default:
        return 0x7832;    // $8B8F
        while ((*(byte*)(*(word*)(fp - 5)) != 255)) {    // $8BA4
            *(byte*)(((*(byte*)(*(word*)(fp - 5)) * 25) + 0x7405)) = (*(byte*)(((*(byte*)(*(word*)(fp - 5)) * 25) + 0x7405)) | 64);    // $8BA0
            *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $8BA4
        }
        return redraw_province_owners();    // $8BB3
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8BB4
// $8BB4 boost_province_stats
// (body @ $8BB9)

word boost_province_stats(word arg1) {
    *(byte*)((arg1 + 21)) = scale_pct(*(byte*)((arg1 + 21)), (vm_rng_mod(21) + 10));    // $8BCE
    *(byte*)((arg1 + 20)) = scale_pct(*(byte*)((arg1 + 20)), (vm_rng_mod(21) + 50));    // $8BE5
    arg1->gold = scale_pct(arg1->gold, (vm_rng_mod(21) + 50));    // $8BFA
    arg1->rice = scale_pct(arg1->rice, (vm_rng_mod(21) + 50));    // $8C0F
    phi_val_8c38 = (arg1 + 2);    // $8C12
    while (local11) {    // $8C38
        *(word*)((local11 + 12)) = scale_pct(*(word*)((local11 + 12)), (vm_rng_mod(21) + 60));    // $8C29
        if (*(word*)((local11 + 12))) goto L_8C37;    // $8C2D
        *(byte*)((local11 + 16)) = 100;    // $8C36
L_8C37:
        phi_val_8c38 = local11;    // $8C37
        local11 = *(word*)(phi_val_8c38);    // $8C39
    }
    local10 = arg1->troops;    // $8C41
    arg1->troops = (scale_pct(arg1->troops, (vm_rng_mod(21) + 60)) + 1);    // $8C57
    add_word_capped((*(word*)(((vm_rng_mod(build_officer_skill_list(arg1)) << 1) + 0x7BE1)) + 12), (local10 - arg1->troops), 0x7530);    // $8C7C
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) | 48);    // $8C89
    return *(byte*)((arg1 + 17));    // $8C8A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8C8B
// $8C8B run_revolt_event
// (body @ $8C90)

word run_revolt_event(void) {
    memset(0x7D00, 41, 0);    // $8C96
    *(byte*)&local10 = ((difficulty * 5) + 45);    // $8CA1
    *(byte*)(fp - 5) = 0;    // $8CA5
    *(byte*)(fp - 3) = 0;    // $8CA9
    local11 = 0x73F4;    // $8CAF
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $8D27
        if ((get_province_owner(local11) ? 0 : 1)) goto L_8D19;    // $8CC0
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_8D19;    // $8CD2
        if ((*(byte*)((local11 + 17)) & 48)) goto L_8D19;    // $8CDC
        if (((unsigned)(((unsigned)(*(byte*)((get_province_owner(local11) + 6)) + *(byte*)((*(word*)((local11 + 2)) + 6))) / (unsigned)3) + vm_rng_mod(25)) < (unsigned)(*(byte*)&local10 - ((unsigned)*(byte*)((local11 + 21)) / (unsigned)3)))) {    // $8D08
        *(byte*)((*(byte*)(fp - 3) + 0x7D00)) = 1;    // $8D14
        *(byte*)(fp - 5) = 1;    // $8D16
        }
L_8D19:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8D1D
        local11 = (local11 + 25);    // $8D24
    }
    phi_ret_8db7 = *(byte*)(fp - 5);    // $8D33
    if (phi_ret_8db7) {    // $8D33
    draw_map_popup(4);    // $8D3E
    play_alert_sfx();    // $8D42
    while (open_window_count) {    // $8D53
        close_window();    // $8D4F
    }
    *(byte*)(fp - 3) = 0;    // $8D5A
    local11 = 0x73F4;    // $8D60
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $8D9C
        if ((*(byte*)((*(byte*)(fp - 3) + 0x7D00)) == 1)) {    // $8D6E
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) | 64);    // $8D7A
        boost_province_stats(local11);    // $8D7C
        } else {
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $8D8D
        }
L_8D8E:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8D92
        local11 = (local11 + 25);    // $8D99
    }
    redraw_province_owners();    // $8DA5
    draw_window_msg_df12();    // $8DA8
    draw_fmt_mode1(msg_c1the_people_are_rioting);    // $8DAE
    phi_ret_8db7 = wait_blink(3);    // $8DB3
L_8DB7:
    return phi_ret_8db7;    // $8DB7
        }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8DB8
// $8DB8 damage_province_troops
// (body @ $8DBD)

word damage_province_troops(word arg1, word arg2, word arg3) {
    if ((!(((*(byte*)((arg1 + 15)) == 255) ? 1 : 0)))) return ((*(byte*)((arg1 + 15)) != 255) ? 1 : 0);    // $8DCC
    phi_val_8e18 = (arg1 + 2);    // $8DD2
    while (local11) {    // $8E18
        *(word*)((local11 + 12)) = scale_pct(*(word*)((local11 + 12)), ((vm_rng_mod(6) + *(byte*)&arg3) + 70));    // $8DEE
        if (*(word*)((local11 + 12))) goto L_8DFC;    // $8DF2
        *(byte*)((local11 + 16)) = 100;    // $8DFB
L_8DFC:
        if (*(byte*)&arg2) {    // $8DFF
        *(byte*)((local11 + 3)) = (*(byte*)((local11 + 3)) & 15);    // $8E09
        *(byte*)((local11 + 3)) = (*(byte*)((local11 + 3)) | vm_rng_mod(4));    // $8E16
        }
L_8E17:
        phi_val_8e18 = local11;    // $8E17
        local11 = *(word*)(phi_val_8e18);    // $8E19
    }
    return local11;    // $8E1E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8E1F
// $8E1F apply_event_to_province
// (body @ $8E24)

word apply_event_to_province(word arg1, word arg2) {
    local11 = ((*(byte*)&arg2 * 25) + 0x73F4);    // $8E2E
    switch (*(byte*)&arg1) {    // $8E32
    case 0:
        *(byte*)((local11 + 21)) = scale_pct(*(byte*)((local11 + 21)), (vm_rng_mod(21) + 70));    // $8E57
        *(byte*)((local11 + 20)) = scale_pct(*(byte*)((local11 + 20)), (vm_rng_mod(21) + 50));    // $8E6E
        *(word*)((local11 + 10)) = ((vm_rng_mod(21) * ((unsigned)*(word*)((local11 + 10)) / (unsigned)100)) + ((unsigned)*(word*)((local11 + 10)) >> 1));    // $8E89
L_8E8A:
    default:
L_8E8F:
        return grow_population(local11);    // $8E8F
    case 1:
        *(byte*)((local11 + 21)) = scale_pct(*(byte*)((local11 + 21)), (vm_rng_mod(21) + 50));    // $8EA6
        *(word*)((local11 + 12)) = (scale_pct(*(word*)((local11 + 12)), (vm_rng_mod(16) + 75)) + 1);    // $8EBC
        damage_province_troops(local11, 1, 10);    // $8EC0
        goto L_8E8F;    // $8EC4
    case 2:
        damage_province_troops(local11, 0, ((unsigned)*(byte*)((local11 + 22)) >> 2));    // $8ED0
        *(word*)((local11 + 12)) = (scale_pct(*(word*)((local11 + 12)), ((vm_rng_mod(6) + ((unsigned)*(byte*)((local11 + 22)) / (unsigned)5)) + 75)) + 1);    // $8EF1
        *(byte*)((local11 + 21)) = scale_pct(*(byte*)((local11 + 21)), ((vm_rng_mod(8) + ((unsigned)*(byte*)((local11 + 22)) / (unsigned)3)) + 60));    // $8F10
        *(byte*)((local11 + 20)) = scale_pct(*(byte*)((local11 + 20)), ((vm_rng_mod(6) + ((unsigned)*(byte*)((local11 + 22)) >> 1)) + 45));    // $8F2F
        *(byte*)((local11 + 22)) = scale_pct(*(byte*)((local11 + 22)), (vm_rng_mod(16) + 75));    // $8F46
        goto L_8E8A;    // $8F47
    case 3:
        *(byte*)((local11 + 21)) = scale_pct(*(byte*)((local11 + 21)), (vm_rng_mod(10) + 90));    // $8F5F
        *(byte*)((local11 + 20)) = scale_pct(*(byte*)((local11 + 20)), ((vm_rng_mod(8) + ((unsigned)*(byte*)((local11 + 22)) / (unsigned)3)) + 60));    // $8F7E
        *(byte*)((local11 + 22)) = scale_pct(*(byte*)((local11 + 22)), (vm_rng_mod(21) + 60));    // $8F95
        goto L_8E8F;    // $8F96
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8F99
// $8F99 list_add_unique
// (body @ $8F9E)

word list_add_unique(word arg1, word arg2) {
    while ((*(byte*)(arg1) != 255)) {    // $8FB0
        if ((!((*(byte*)(arg1) != *(byte*)&arg2)))) return (*(byte*)(arg1) == *(byte*)&arg2);    // $8FA9
        arg1 = (arg1 + 1);    // $8FAF
    }
    *(byte*)(arg1) = *(byte*)&arg2;    // $8FBD
    return *(byte*)&arg2;    // $8FBE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $8FBF
// $8FBF collect_affected_provinces
// (body @ $8FC4)

word collect_affected_provinces(word arg1, word arg2) {
    *(word*)(fp - 3) = ((*(byte*)&arg1 * 25) + 0x73F4);    // $8FCE
    goto L_8FFD;    // $8FD1
L_8FD4:
    list_add_unique(arg2, ((unsigned)(*(word*)(((vm_rng_mod(build_officer_skill_list(*(word*)(fp - 3))) << 1) + 0x7BE1)) - 0x73F4) / (unsigned)25));    // $8FF5
L_8FFD:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8FFD
    if (!(*(byte*)(fp - 1))) goto L_901A;    // $9003
    if ((((unsigned)vm_rng_mod(100) < (unsigned)20) ? 1 : 0)) goto L_9022;    // $9017
L_901A:
    if (!(((unsigned)*(byte*)(fp - 1) >= (unsigned)2))) goto L_8FD4;    // $901F
L_9022:
    return ((unsigned)*(byte*)(fp - 1) >= (unsigned)2);    // $9022
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9023
// $9023 run_spreading_event
// (body @ $9028)

word run_spreading_event(word arg1, word arg2, word arg3) {
    if ((!((*(byte*)(arg2) != 255)))) return (*(byte*)(arg2) == 255);    // $902E
    memset((fp - 9), 9, 255);    // $903A
    while ((*(byte*)(*(word*)(fp - 11)) != 255)) {    // $9051
        collect_affected_provinces(*(byte*)(*(word*)(fp - 11)), (fp - 9));    // $904A
        *(word*)(fp - 11) = (*(word*)(fp - 11) + 1);    // $9051
    }
    draw_map_popup(((*(byte*)&arg1 == 1) ? 3 : 0));    // $9072
    while ((*(byte*)(*(word*)(fp - 11)) != 255)) {    // $908B
        apply_event_to_province(*(byte*)&arg1, *(byte*)(*(word*)(fp - 11)));    // $9084
        *(word*)(fp - 11) = (*(word*)(fp - 11) + 1);    // $908B
    }
    memcpy3((fp - 9), arg2, 9);    // $909D
    highlight_event_provinces(*(byte*)&arg1);    // $90A5
    draw_window_msg_df12();    // $90A9
    draw_fmt_mode1(arg3);    // $90AD
    return wait_blink(3);    // $90B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $90B7
// $90B7 event_plague
// (body @ $90BC)

word event_plague(void) {
    return run_spreading_event(1, event_province, 0xA8DD);    // $90C7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $90C8
// $90C8 event_flood
// (body @ $90CD)

word event_flood(void) {
    return run_spreading_event(0, 0x783B, 0xA8FA);    // $90D8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $90D9
// $90D9 event_quake
// (body @ $90DE)

word event_quake(void) {
    memset(0x7D00, 41, 0);    // $90E4
    *(byte*)(fp - 1) = (vm_rng_mod(10) + 1);    // $90EE
    while (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 1))) {    // $910C
        *(byte*)(fp - 3) = vm_rng_mod(41);    // $90FB
        *(byte*)((*(byte*)(fp - 3) + 0x7D00)) = 1;    // $9107
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $910C
    }
    draw_map_popup(1);    // $9123
    highlight_event_provinces(3);    // $9128
    *(word*)(fp - 5) = 0x73F4;    // $912F
    *(byte*)&local11 = 0;    // $9132
    while (((unsigned)*(byte*)&local11 < (unsigned)41)) {    // $9169
        if ((*(byte*)((*(byte*)&local11 + 0x7D00)) == 1)) {    // $9142
        *(byte*)((*(word*)(fp - 5) + 17)) = (*(byte*)((*(word*)(fp - 5) + 17)) | 64);    // $914F
        }
L_9159:
        apply_event_to_province(3, *(byte*)&local11);    // $9155
        *(word*)(fp - 5) = (*(word*)(fp - 5) + 25);    // $915D
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $9165
    }
    redraw_province_owners();    // $9172
    draw_window_msg_df12();    // $9175
    draw_fmt_mode1(msg_c1a_typhoon_has_caused_great);    // $917B
    return wait_blink(3);    // $9184
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9185
// $9185 event_famine
// (body @ $918A)

word event_famine(void) {
    memset(0x7D00, 41, 0);    // $9190
    *(byte*)(fp - 3) = (vm_rng_mod(10) + 1);    // $919A
    while (((unsigned)*(byte*)&local10 < (unsigned)*(byte*)(fp - 3))) {    // $91BD
        *(byte*)(fp - 5) = *(byte*)((vm_rng_mod(16) + 0xA94F));    // $91AC
        *(byte*)((*(byte*)(fp - 5) + 0x7D00)) = 1;    // $91B8
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $91BD
    }
    draw_map_popup(2);    // $91D4
    highlight_event_provinces(2);    // $91D9
    local11 = 0x73F4;    // $91E0
    *(byte*)&local10 = 0;    // $91E2
    while (((unsigned)*(byte*)&local10 < (unsigned)41)) {    // $9216
        if ((*(byte*)((*(byte*)&local10 + 0x7D00)) == 1)) {    // $91F2
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) | 64);    // $91FE
        }
L_9208:
        apply_event_to_province(2, *(byte*)&local10);    // $9204
        local11 = (local11 + 25);    // $920B
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $9212
    }
    redraw_province_owners();    // $921F
    draw_window_msg_df12();    // $9222
    read_button_p0(msg_c1_a_terrible_flood_has);    // $9228
    return wait_blink(3);    // $9231
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9232
// $9232 event_fire
// (body @ $9237)

word event_fire(void) {
    *(byte*)(fp - 1) = vm_rng_mod(41);    // $923D
    mem_783B = *(byte*)(fp - 1);    // $9243
    draw_map_popup(0);    // $924E
    highlight_event_provinces(0);    // $9253
    apply_event_to_province(0, *(byte*)(fp - 1));    // $925C
    draw_window_msg_df12();    // $9260
    draw_fmt(msg_c1_a_terrible_locust_plague, (*(byte*)(fp - 1) + 1));    // $926B
    return wait_blink(3);    // $9274
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9275
// $9275 event_locust
// (body @ $927A)

word event_locust(void) {
    *(byte*)(fp - 1) = 0;    // $927B
    *(byte*)&local11 = 0;    // $927E
    *(word*)(fp - 7) = 0x73F4;    // $9284
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $92B9
        if (((unsigned)*(word*)((*(word*)(fp - 7) + 12)) >= (unsigned)0x4E20)) {    // $9291
        *(byte*)((*(byte*)&local11 + (fp - 48))) = *(byte*)(fp - 1);    // $92A1
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $92A6
        }
L_92A9:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $92AD
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 25);    // $92B5
    }
    if (*(byte*)&local11) {    // $92C5
    } else {
    }
L_92E0:
    *(byte*)(fp - 3) = vm_rng_mod(41);    // $92E0
    event_province = *(byte*)(fp - 3);    // $92E6
    draw_map_popup(3);    // $92F1
    highlight_event_provinces(1);    // $92F6
    apply_event_to_province(1, *(byte*)(fp - 3));    // $92FF
    draw_window_msg_df12();    // $9303
    draw_fmt(msg_c1_epidemic_has_broken_out, (*(byte*)(fp - 3) + 1));    // $930E
    return wait_blink(3);    // $9317
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9318
// $9318 roll_random_event
// (body @ $931D)

word roll_random_event(word arg1) {
    phi_ret_938f = 0;    // $9335
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)((difficulty * 5) + 20)) ? 1 : phi_ret_938f))) goto L_938F;    // $9335
    *(byte*)(fp - 1) = vm_rng_mod(2);    // $933D
    if (!(*(byte*)&arg1)) goto L_9385;    // $9343
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)80) ? 1 : 0))) goto L_9363;    // $9357
    goto L_9382;    // $9360
L_9363:
    if ((mem_783B == 255)) goto L_9371;    // $936A
    goto L_9382;    // $936E
L_9371:
    if ((event_province == 255)) goto L_937F;    // $9378
    goto L_9382;    // $937C
L_937F:
L_9382:
    *(byte*)(fp - 1) = *(byte*)(fp - 1);    // $9382
L_9385:
    phi_ret_938f = (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xAA05))))();    // $938E
L_938F:
    return phi_ret_938f;    // $938F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9390
// $9390 run_officer_migration
// (body @ $9395)

word run_officer_migration(void) {
    *(byte*)(fp - 1) = 0;    // $9396
    *(word*)(fp - 3) = 0x73F4;    // $939C
    goto L_9439;    // $939E
L_93A1:
    phi_val_9421 = (*(word*)(fp - 3) + 4);    // $93A4
    goto L_9421;    // $93A4
L_93A7:
    if (pred_active_undammed(*(word*)(fp - 7))) {    // $93AD
    if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0)) goto L_941F;    // $93C1
    if (!((*(byte*)((*(word*)(fp - 7) + 2)) & 2))) goto L_93ED;    // $93CA
    if (*(byte*)((*(byte*)((*(word*)(fp - 7) + 10)) + 0x77F7))) goto L_941F;    // $93D6
    if ((((unsigned)vm_rng_mod(100) < (unsigned)70) ? 1 : 0)) goto L_941F;    // $93EA
L_93ED:
    *(word*)(fp - 5) = pick_free_officer(*(word*)(fp - 3));    // $93F3
    if (pick_free_officer(*(word*)(fp - 3))) {    // $93F5
    relink_town_record(*(word*)(fp - 3), *(word*)(fp - 7));    // $9403
    append_officer_to_pool(*(word*)(fp - 5), *(word*)(fp - 7));    // $9412
    *(byte*)((*(word*)(fp - 7) + 2)) = (*(byte*)((*(word*)(fp - 7) + 2)) | 1);    // $941E
    }
    }
L_941F:
    phi_val_9421 = *(word*)(fp - 7);    // $941F
L_9421:
    *(word*)(fp - 7) = *(word*)(phi_val_9421);    // $9422
    if (*(word*)(fp - 7)) goto L_93A7;    // $9426
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $942D
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $9435
L_9439:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) goto L_93A1;    // $943F
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $9442
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9443
// $9443 reduce_province_troops
// (body @ $9448)

word reduce_province_troops(word arg1, word arg2) {
    if (((unsigned)*(byte*)&arg2 > (unsigned)30)) {    // $944E
    *(byte*)&arg2 = 30;    // $9453
    }
L_9456:
    phi_val_9499 = (arg1 + 2);    // $9458
    while (local11) {    // $9499
        sub_byte_floored((local11 + 8), (*(byte*)&arg2 + vm_rng_mod(5)));    // $946A
        *(word*)((local11 + 12)) = scale_pct(*(word*)((local11 + 12)), ((100 - *(byte*)&arg2) - vm_rng_mod(5)));    // $948A
        if (*(word*)((local11 + 12))) goto L_9498;    // $948E
        *(byte*)((local11 + 16)) = 100;    // $9497
L_9498:
        phi_val_9499 = local11;    // $9498
        local11 = *(word*)(phi_val_9499);    // $949A
    }
    return local11;    // $949F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $94A0
// $94A0 calc_gold_income
// (body @ $94A5)

word calc_gold_income(word arg1) {
    local11 = mul_div(((((unsigned)*(byte*)((arg1 + 22)) >> 1) + *(byte*)((arg1 + 20))) + 15), ((min16(list_count(arg1->list_next), 20) * 5) + (isqrt(arg1->troops) / 2)), 10);    // $94D8
    return scale_pct(local11, ((*(byte*)((arg1 + 21)) + *(byte*)((arg1->list_next + 6))) + 5));    // $94EC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $94ED
// $94ED calc_food_income
// (body @ $94F2)

word calc_food_income(word arg1) {
    local10 = get_province_owner(arg1);    // $94F7
    local11 = mul_div((*(byte*)((arg1 + 20)) + 10), ((isqrt(arg1->troops) / 2) + 15), 10);    // $950F
    if (((unsigned)((unsigned)(local10 - 0x71D4) / (unsigned)34) <= (unsigned)2)) {    // $951A
    local11 = scale_pct(local11, 125);    // $9524
    }
L_9525:
    return mul_div(local11, ((((unsigned)*(byte*)((arg1 + 21)) >> 1) + ((unsigned)*(byte*)((local10 + 6)) >> 2)) + 10), 12);    // $953B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $953C
// $953C run_food_harvest
// (body @ $9541)

word run_food_harvest(void) {
    *(word*)(fp - 3) = 0x73F4;    // $9544
    *(byte*)(fp - 1) = 0;    // $9547
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $9611
        if ((get_province_owner(*(word*)(fp - 3)) ? 0 : 1)) goto L_9601;    // $955B
        if (((*(byte*)((*(word*)(fp - 3) + 15)) != 255) ? 1 : 0)) goto L_9601;    // $956E
        *(word*)(fp - 7) = calc_gold_income(*(word*)(fp - 3));    // $9577
        sub_byte_floored((*(word*)(fp - 3) + 21), vm_rng_mod(10));    // $9584
        *(word*)((*(word*)(fp - 3) + 10)) = (*(word*)((*(word*)(fp - 3) + 10)) + *(word*)(fp - 7));    // $9591
        *(word*)(fp - 5) = province_total_troops(*(word*)(fp - 3));    // $9598
        *(word*)(fp - 5) = (vm_rng_mod(*(word*)(fp - 5)) + ((unsigned)*(word*)(fp - 5) >> 1));    // $95A7
        *(word*)(fp - 9) = *(word*)(fp - 5);    // $95AB
        if (((unsigned)*(word*)((*(word*)(fp - 3) + 10)) < (unsigned)*(word*)(fp - 9))) {    // $95B4
        reduce_province_troops(*(word*)(fp - 3), ((unsigned)(*(word*)(fp - 9) - *(word*)((*(word*)(fp - 3) + 10))) / (unsigned)10));    // $95C5
        scale_pct(province_total_troops(*(word*)(fp - 3)), (vm_rng_mod(71) + 30));    // $95DD
        } else {
        *(word*)((*(word*)(fp - 3) + 10)) = (*(word*)((*(word*)(fp - 3) + 10)) - *(word*)(fp - 9));    // $95ED
        if (!(((unsigned)*(word*)((*(word*)(fp - 3) + 10)) > (unsigned)0x7530))) goto L_9601;    // $95F6
        }
L_9600:
        *(word*)((*(word*)(fp - 3) + 10)) = 0x7530;    // $9600
L_9601:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9605
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $960D
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $961A
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $961B
// $961B run_gold_tax
// (body @ $9620)

word run_gold_tax(void) {
    if (!(!((option_flags & 64)))) return (option_flags & 64);    // $9626
    *(word*)(fp - 3) = 0x73F4;    // $962D
    *(byte*)(fp - 1) = 0;    // $9630
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $96F2
        if ((get_province_owner(*(word*)(fp - 3)) ? 0 : 1)) goto L_96E2;    // $9644
        if (((*(byte*)((*(word*)(fp - 3) + 15)) != 255) ? 1 : 0)) goto L_96E2;    // $9657
        *(word*)(fp - 5) = (calc_food_income(*(word*)(fp - 3)) + vm_rng_mod(100));    // $9669
        sub_byte_floored((*(word*)(fp - 3) + 21), vm_rng_mod(10));    // $9676
        *(word*)((*(word*)(fp - 3) + 8)) = (*(word*)((*(word*)(fp - 3) + 8)) + *(word*)(fp - 5));    // $9683
        *(word*)(fp - 7) = province_total_troops(*(word*)(fp - 3));    // $968A
        *(word*)(fp - 7) = (vm_rng_mod(*(word*)(fp - 7)) + ((unsigned)*(word*)(fp - 7) >> 1));    // $9699
        if (((unsigned)*(word*)((*(word*)(fp - 3) + 8)) < (unsigned)*(word*)(fp - 7))) {    // $96A2
        reduce_province_troops(*(word*)(fp - 3), ((unsigned)(*(word*)(fp - 7) - *(word*)((*(word*)(fp - 3) + 8))) / (unsigned)20));    // $96B4
        vm_rng_mod(*(word*)(fp - 7));    // $96BE
        } else {
        *(word*)((*(word*)(fp - 3) + 8)) = (*(word*)((*(word*)(fp - 3) + 8)) - *(word*)(fp - 7));    // $96CE
        if (!(((unsigned)*(word*)((*(word*)(fp - 3) + 8)) > (unsigned)0x7530))) goto L_96E2;    // $96D7
        }
L_96E1:
        *(word*)((*(word*)(fp - 3) + 8)) = 0x7530;    // $96E1
L_96E2:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $96E6
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $96EE
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $96FB
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $96FC
// $96FC init_officer_record
// (body @ $9701)

word init_officer_record(word arg1, word arg2) {
    memset((fp - 21), 21, 0);    // $9708
    memset(&local5, 5, 255);    // $9714
    read_banked_data(2, 249, ((arg2 * 3) + 0xB4A4), (fp - 17), 3);    // $9729
    local11 = arg2;    // $972E
    return memcpy3((fp - 21), arg1, 21);    // $973A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $973B
// $973B run_monthly_upkeep
// (body @ $9740)

word run_monthly_upkeep(void) {
    if (!(!((option_flags & 64)))) return (option_flags & 64);    // $9746
    local10 = 0x73F4;    // $974D
    *(byte*)(fp - 1) = 0;    // $974F
    goto L_97CB;    // $9752
L_9755:
    *(byte*)&local11 = ((unsigned)(*(byte*)((local10 + 17)) & 48) >> 4);    // $975E
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) & 207);    // $976B
    sub_byte_floored(&local11, 1);    // $9771
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | ((*(byte*)&local11 << 4) & 48));    // $9785
    add_word_capped((local10 + 12), (((isqrt(*(word*)((local10 + 12))) * 3) + vm_rng_mod(20)) + 50), 0x7530);    // $97A2
    phi_val_97b7 = (local10 + 2);    // $97A8
    goto L_97B7;    // $97A8
L_97AB:
    add_byte_capped((local9 + 9), 1, 255);    // $97B2
    phi_val_97b7 = local9;    // $97B6
L_97B7:
    local9 = *(word*)(phi_val_97b7);    // $97B8
    if (local9) goto L_97AB;    // $97BA
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $97C1
    local10 = (local10 + 25);    // $97C8
L_97CB:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) goto L_9755;    // $97D1
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $97D4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $97D5
// $97D5 officer_dies
// (body @ $97DA)

word officer_dies(word arg1, word arg2) {
    local11 = get_officer_liege(arg2);    // $97DF
    if (is_province_flag_set(local11)) {    // $97E5
    draw_window_msg_df12();    // $97E8
    draw_fmt_mode1_c69d(0xAA0E, draw_entity_name(*(word*)(local11), 0), (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1), ((arg1->list_next == arg2) ? 0xAA2D : 0xAA36));    // $9813
    draw_fmt_mode1_c69d(msg_has_died_c0, draw_entity_name(arg2, 0));    // $9821
    draw_face_or_icon(2, 21, get_entity_namefield_word(arg2, 1));    // $9836
    sfx_confirm();    // $983A
    }
L_9842:
    wait_for_button_x6(10);    // $983E
    *(byte*)(fp - 3) = (list_position_status(arg2) == 1);    // $9849
    if ((*(word*)((local11 + 4)) == arg2)) {    // $9851
    *(word*)((local11 + 4)) = 0;    // $9858
    }
L_9859:
    unlink_record(arg1, arg2);    // $9862
    push_free_record(arg2);    // $986E
    phi_ret_98c9 = *(byte*)(fp - 3);    // $9875
    if (phi_ret_98c9) {    // $9875
    if (arg1->list_next) goto L_98BD;    // $987B
    clear_officer_record(arg1);    // $9886
    draw_province_owner_sprite(arg1);    // $9892
    phi_ret_98c9 = is_province_flag_set(local11);    // $989B
    if (phi_ret_98c9) {    // $989B
    draw_window_msg_df12();    // $989E
    draw_fmt_mode1_c69d(0xAA4E, (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1));    // $98AE
    sfx_confirm();    // $98B2
    phi_ret_98c9 = wait_for_button_x6(10);    // $98BA
    goto L_98C9;    // $98BA
L_98BD:
    phi_ret_98c9 = choose_province_officer(arg1);    // $98C5
    }
    }
L_98C9:
    return phi_ret_98c9;    // $98C9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $98CA
// $98CA announce_officer_event
// (body @ $98CF)

word announce_officer_event(word arg1) {
    if (is_list_head(arg1)) goto L_98E9;    // $98D4
    phi_ret_9934 = ((unsigned)officer_rank_value(arg1) >= (unsigned)90);    // $98E6
    if (phi_ret_9934) {    // $98E6
L_98E9:
    if (mem_7D29) goto L_98FF;    // $98EC
    mem_7D29 = 1;    // $98F0
L_98FF:
    draw_map_popup(6);    // $98FB
    draw_window_msg_df12();    // $98FF
    read_button_p0(msg_c1_a_star_has_fallen);    // $9905
    wait_for_button_x6(10);    // $990A
    draw_fmt(msg_bringing_an_evil_omen_to, draw_entity_name(arg1, 0));    // $9918
    draw_face_or_icon(2, 21, get_entity_namefield_word(arg1, 1));    // $992D
    phi_ret_9934 = play_alert_sfx();    // $9931
    }
L_9934:
    return phi_ret_9934;    // $9934
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9935
// $9935 check_officer_death
// (body @ $993A)

word check_officer_death(word arg1, word arg2) {
    *(byte*)(fp - 3) = ((cur_year - get_entity_namefield_b847(arg1, 1)) + 1);    // $9947
    if (((unsigned)*(byte*)(fp - 3) > (unsigned)65)) {    // $9950
    if ((((unsigned)vm_rng_mod(100) < (unsigned)((*(byte*)(fp - 3) + -65) << 1)) ? 1 : 0)) {    // $996A
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 16);    // $9975
    phi_ret_9981 = *(byte*)&arg2;    // $9979
    if (phi_ret_9981) {    // $9979
    phi_ret_9981 = announce_officer_event(arg1);    // $997D
    }
L_9981:
    return phi_ret_9981;    // $9981
    }
    }
L_9982:
    local11 = (get_entity_namefield_word(arg1, 1) - 1);    // $9989
    phi_ret_99c6 = ((unsigned)local11 < (unsigned)9);    // $998D
    if (phi_ret_99c6) {    // $998D
    phi_ret_99c6 = ((unsigned)*(word*)(((local11 << 1) + 0xAAB6)) <= (unsigned)cur_year);    // $999B
    if (phi_ret_99c6) {    // $999B
    phi_ret_99c6 = 0;    // $99AF
    if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : phi_ret_99c6)) {    // $99AF
    if (*(byte*)&arg2) {    // $99B5
    }
L_99BD:
    announce_officer_event(arg1);    // $99B9
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 16);    // $99C5
    phi_ret_99c6 = *(byte*)((arg1 + 2));    // $99C5
    }
    }
    }
L_99C6:
    return phi_ret_99c6;    // $99C6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $99C7
// $99C7 has_province_heir
// (body @ $99CC)

word has_province_heir(word arg1) {
    *(word*)(fp - 5) = get_officer_liege(arg1);    // $99D1
    *(byte*)(fp - 1) = 0;    // $99D4
    *(word*)(fp - 3) = 0x73F4;    // $99DA
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $9A42
        if (!(((*(byte*)((*(word*)(fp - 3) + 15)) != 255) ? 1 : 0))) goto L_9A32;    // $99EF
        if (!((get_province_owner(*(word*)(fp - 3)) != *(word*)(fp - 5)))) goto L_9A32;    // $99FB
        if (!((*(byte*)((*(word*)(fp - 3) + 15)) != ((unsigned)(*(word*)(fp - 5) - 0x71D4) / (unsigned)34)))) goto L_9A32;    // $9A0E
        load_officer_to_workbuf(*(word*)(fp - 3));    // $9A1A
        if ((!(((mem_7BFE != *(word*)(fp - 5)) || (mem_7C10 == *(word*)(fp - 5)))))) return 1;    // $9A2D
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9A36
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $9A3E
    }
    return 0;    // $9A4C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9A4D
// $9A4D process_officer_annual
// (body @ $9A52)

word process_officer_annual(word arg1, word arg2) {
    if ((*(byte*)((arg2 + 2)) & 16)) {    // $9A58
    if (is_list_head(arg2)) {    // $9A60
    if (!(!(has_province_heir(arg2)))) return 0;    // $9A68
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 239);    // $9A76
    select_record(arg2);    // $9A7F
    return 1;    // $9A84
    }
L_9A85:
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 239);    // $9A8E
    officer_dies(arg1, arg2);    // $9A91
    return 0;    // $9A96
    }
L_9A97:
    check_officer_death(arg2, 1);    // $9A99
    return 0;    // $9A9E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9A9F
// $9A9F sweep_free_officers
// (body @ $9AA4)

word sweep_free_officers(void) {
    *(word*)(fp - 3) = 0x73F4;    // $9AA7
    *(byte*)(fp - 1) = 0;    // $9AAA
    goto L_9B43;    // $9AAD
L_9AB0:
    goto L_9AEE;    // $9AB4
L_9AB7:
    *(word*)(fp - 7) = *(word*)(*(word*)(fp - 5));    // $9ABA
    if ((*(byte*)((*(word*)(fp - 5) + 2)) & 16)) {    // $9AC3
    relink_town_record(*(word*)(fp - 3), *(word*)(fp - 5));    // $9AD1
    push_free_record(*(word*)(fp - 5));    // $9ADE
    } else {
    }
L_9AEC:
    check_officer_death(*(word*)(fp - 5), 0);    // $9AE8
L_9AEE:
    *(word*)(fp - 5) = *(word*)(fp - 7);    // $9AEE
    if (*(word*)(fp - 5)) goto L_9AB7;    // $9AF2
    goto L_9B2C;    // $9AF9
L_9AFC:
    *(word*)(fp - 7) = *(word*)(*(word*)(fp - 5));    // $9AFF
    if ((*(byte*)((*(word*)(fp - 5) + 2)) & 16)) {    // $9B08
    relink_rice_record(*(word*)(fp - 3), *(word*)(fp - 5));    // $9B0F
    push_free_record(*(word*)(fp - 5));    // $9B1C
    } else {
    }
L_9B2A:
    check_officer_death(*(word*)(fp - 5), 0);    // $9B26
L_9B2C:
    *(word*)(fp - 5) = *(word*)(fp - 7);    // $9B2C
    if (*(word*)(fp - 5)) goto L_9AFC;    // $9B30
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9B37
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $9B3F
L_9B43:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) goto L_9AB0;    // $9B49
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $9B4C
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9B4D
// $9B4D process_ruler_officers
// (body @ $9B52)

word process_ruler_officers(word arg1) {
    phi_val_9b90 = arg1->list_next;    // $9B55
    goto L_9B90;    // $9B55
L_9B58:
    local10 = *(word*)(local11);    // $9B5A
    if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_9B8F;    // $9B6A
    phi_val_9b7e = *(word*)(*(word*)((local11 + 2)));    // $9B71
    goto L_9B7E;    // $9B71
L_9B74:
    local8 = *(word*)(local9);    // $9B76
    process_officer_annual(local11, local9);    // $9B79
    phi_val_9b7e = local8;    // $9B7D
L_9B7E:
    local9 = phi_val_9b7e;    // $9B7E
    if (local9) goto L_9B74;    // $9B80
    if (process_officer_annual(local11, *(word*)((local11 + 2)))) goto L_9B95;    // $9B8C
L_9B8F:
    phi_val_9b90 = local10;    // $9B8F
L_9B90:
    local11 = phi_val_9b90;    // $9B90
    if (local11) goto L_9B58;    // $9B92
L_9B95:
    return local11;    // $9B95
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9B96
// $9B96 run_annual_officer_processing
// (body @ $9B9B)

word run_annual_officer_processing(void) {
    mem_7D29 = 0;    // $9B9C
    local11 = 0x71D4;    // $9BA2
    *(byte*)(fp - 3) = 0;    // $9BA4
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)16)) {    // $9BC2
        if (*(word*)(local11)) {    // $9BAC
        }
L_9BB4:
        process_ruler_officers(local11);    // $9BB0
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $9BB8
        local11 = (local11 + 34);    // $9BBF
    }
    sweep_free_officers();    // $9BCB
    if (mem_7D29) {    // $9BD1
    while (open_window_count) {    // $9BE2
        close_window();    // $9BDE
    }
    }
L_9BE8:
    return open_window_count;    // $9BE8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9BE9
// $9BE9 relink_to_rice_list
// (body @ $9BEE)

word relink_to_rice_list(word arg1, word arg2) {
    local11 = arg1->field_6;    // $9BF1
    if (arg1->field_6) goto L_9BFB;    // $9BF2
    goto L_9C09;    // $9BF8
L_9BFB:
    local10 = list_tail(local11);    // $9C07
L_9C09:
    *(word*)(local10) = arg2;    // $9C0A
    *(word*)(arg2) = 0;    // $9C0D
    return 0;    // $9C0E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9C0F
// $9C0F find_officer_province
// (body @ $9C14)

word find_officer_province(word arg1) {
    *(byte*)(fp - 1) = 0;    // $9C15
    *(word*)(fp - 3) = 0x73F4;    // $9C1B
    goto L_9C7E;    // $9C1D
L_9C20:
    phi_val_9c32 = (*(word*)(fp - 3) + 2);    // $9C23
    goto L_9C32;    // $9C23
L_9C26:
    if ((!((*(word*)(fp - 5) != arg1)))) return *(word*)(fp - 3);    // $9C2A
    phi_val_9c32 = *(word*)(fp - 5);    // $9C30
L_9C32:
    *(word*)(fp - 5) = *(word*)(phi_val_9c32);    // $9C33
    if (*(word*)(fp - 5)) goto L_9C26;    // $9C37
    phi_val_9c4c = (*(word*)(fp - 3) + 4);    // $9C3D
    goto L_9C4C;    // $9C3D
L_9C40:
    if ((!((*(word*)(fp - 5) != arg1)))) return *(word*)(fp - 3);    // $9C44
    phi_val_9c4c = *(word*)(fp - 5);    // $9C4A
L_9C4C:
    *(word*)(fp - 5) = *(word*)(phi_val_9c4c);    // $9C4D
    if (*(word*)(fp - 5)) goto L_9C40;    // $9C51
    phi_val_9c66 = (*(word*)(fp - 3) + 6);    // $9C57
    goto L_9C66;    // $9C57
L_9C5A:
    if ((!((*(word*)(fp - 5) != arg1)))) return *(word*)(fp - 3);    // $9C5E
    phi_val_9c66 = *(word*)(fp - 5);    // $9C64
L_9C66:
    *(word*)(fp - 5) = *(word*)(phi_val_9c66);    // $9C67
    if (*(word*)(fp - 5)) goto L_9C5A;    // $9C6B
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9C72
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $9C7A
L_9C7E:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) goto L_9C20;    // $9C84
    return 0;    // $9C88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9C89
// $9C89 process_officer_appearance
// (body @ $9C8E)

word process_officer_appearance(word arg1) {
    local11 = mem_7848;    // $9C91
    if ((mem_7848 != 255)) {    // $9C96
    local10 = find_officer_by_id(local11);    // $9C9E
    if (local10) {    // $9CA0
    local9 = find_officer_province(local10);    // $9CA8
    if (!(local9)) goto L_9CBF;    // $9CAA
    if (((*(byte*)((local9 + 15)) != 255) ? 1 : 0)) {    // $9CBC
L_9CBF:
    if (((unsigned)mem_7847 < (unsigned)(cur_year + -3))) {    // $9CCA
    mem_7848 = 255;    // $9CD0
    }
L_9CD3:
    return 0;    // $9CD4
    }
L_9CD5:
    init_officer_record(arg1, mem_784A);    // $9CD9
    *(byte*)((arg1 + 16)) = 100;    // $9CE3
    if ((list_position_status(local10) == 4)) {    // $9CEB
    relink_to_rice_list(local9, arg1);    // $9CF0
    *(byte*)((arg1 + 7)) = 255;    // $9CFA
    } else {
    relink_officer(local9, arg1);    // $9D07
    *(byte*)((arg1 + 7)) = *(byte*)((local10 + 7));    // $9D11
    *(byte*)((arg1 + 9)) = 1;    // $9D16
    *(byte*)((arg1 + 8)) = (vm_rng_mod(6) + 95);    // $9D21
    local8 = get_officer_liege(local10);    // $9D27
    if (!(is_province_flag_set(get_officer_liege(local10)))) goto L_9D78;    // $9D2D
    draw_window_msg_df12();    // $9D30
    draw_fmt_mode1_c69d(msg_c1master, draw_entity_name(*(word*)(local8), 0));    // $9D3F
    draw_fmt(msg_has_joined_your_followers_in, draw_entity_name(arg1, 0), (((unsigned)(local9 - 0x73F4) / (unsigned)25) + 1));    // $9D57
    draw_face_or_icon(2, 21, get_entity_namefield_word(arg1, 1));    // $9D6C
    sfx_cancel();    // $9D70
    }
L_9D78:
    wait_for_button_x6(10);    // $9D74
    return 1;    // $9D79
L_9D7A:
    init_officer_record(arg1, mem_784A);    // $9D7E
    local9 = ((mem_7849 * 25) + 0x73F4);    // $9D8C
    relink_to_rice_list(local9, arg1);    // $9D8F
    return 1;    // $9D94
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank13.asm sub $9D95
// $9D95 spawn_free_officer
// (body @ $9D9A)

word spawn_free_officer(void) {
    if ((mem_784C != 1)) goto L_9DB0;    // $9DA0
    return (mem_784C == 1);    // $9DA3
L_9DA4:
    phi_ret_9dd5 = (mem_784C == 1);    // $9DAA
    if (phi_ret_9dd5) goto L_9DD5;    // $9DAA
L_9DB0:
    sub_A6CA();    // $9DAD
    phi_ret_9dd5 = free_officer_pool;    // $9DB3
    if (!(phi_ret_9dd5)) goto L_9DD5;    // $9DB3
    phi_ret_9dd5 = ((unsigned)mem_7847 > (unsigned)cur_year);    // $9DBD
    if (phi_ret_9dd5) goto L_9DD5;    // $9DBD
    local11 = free_officer_pool;    // $9DC3
    free_officer_pool = *(word*)(local11);    // $9DC6
    if (process_officer_appearance(local11)) goto L_9DA4;    // $9DCE
    free_officer_pool = local11;    // $9DD2
    phi_ret_9dd5 = local11;    // $9DD2
L_9DD5:
    return phi_ret_9dd5;    // $9DD5
}
