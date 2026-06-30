// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A003
// $A003 roll_ruler_charisma_check
// (body @ $A008)

word roll_ruler_charisma_check(void) {
    local11 = get_entity_namefield_byte(active_lord, 2);    // $A010
    if (((unsigned)local11 < (unsigned)60)) {    // $A015
    local11 = (((unsigned)local11 / (unsigned)3) + 2);    // $A01C
    }
L_A01D:
    return (((unsigned)vm_rng_mod(100) < (unsigned)local11) ? 1 : 0);    // $A02F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A030
// $A030 ai_score_search_targets
// (body @ $A035)

word ai_score_search_targets(word arg1) {
    local9 = 0;    // $A036
    build_officer_skill_list(arg1);    // $A03F
    phi_val_a067 = 0x7BE1;    // $A046
    while (*(word*)(local11)) {    // $A067
        if (is_foreign_officer(local10)) {    // $A04E
        local9 = min16(0x01C2, max16(sub_BC22(local10), local9));    // $A064
        }
L_A065:
        phi_val_a067 = (local11 + 2);    // $A066
        local11 = phi_val_a067;    // $A067
        local10 = *(word*)(local11);    // $A06A
    }
    return local9;    // $A06F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A070
// $A070 check_foreign_neighbors
// (body @ $A075)

word check_foreign_neighbors(word arg1) {
    build_officer_skill_list(arg1);    // $A07D
    *(byte*)(fp - 5) = 0;    // $A082
    phi_val_a0c4 = 0x7BE1;    // $A088
    goto L_A0C4;    // $A088
L_A08B:
    if (!((get_province_owner(local10) ? 0 : 1))) goto L_A09F;    // $A098
    goto L_A0BA;    // $A09C
L_A09F:
    if (((get_province_owner(local10) == get_province_owner(active_record)) ? 1 : 0)) goto L_A0C2;    // $A0B6
L_A0BA:
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) | 2);    // $A0BF
L_A0C2:
    phi_val_a0c4 = (local11 + 2);    // $A0C3
L_A0C4:
    local11 = phi_val_a0c4;    // $A0C4
    local10 = *(word*)(local11);    // $A0C7
    if (*(word*)(local11)) goto L_A08B;    // $A0C8
    return *(byte*)(fp - 5);    // $A0CE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A0CF
// $A0CF ai_pick_defector
// (body @ $A0D4)

word ai_pick_defector(void) {
    local10 = *(word*)(get_province_owner(cmd_target));    // $A0DC
    phi_val_a15e = (cmd_target + 2);    // $A0E1
    while (local11) {    // $A15E
        if (is_list_head(local11)) goto L_A15D;    // $A0E9
        if ((get_entity_namefield_word(local11, 0) & get_entity_namefield_word(local10, 0))) goto L_A15D;    // $A0FB
        if ((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)((local11 + 8))) ? 1 : 0)) goto L_A15D;    // $A112
        if ((*(byte*)((local11 + 2)) & 2)) goto L_A15D;    // $A11A
        if (((unsigned)*(byte*)((local11 + 8)) < (unsigned)(officer_attr_diff(local11, local10) + 80))) goto L_A15B;    // $A132
        if ((*(word*)((cmd_target + 2)) == local11)) {    // $A13C
        if ((((unsigned)vm_rng_mod(100) < (unsigned)(100 - *(byte*)((local11 + 8)))) ? 1 : 0)) {    // $A158
L_A15B:
        return local11;    // $A15C
        }
        }
L_A15D:
        phi_val_a15e = local11;    // $A15D
        local11 = *(word*)(phi_val_a15e);    // $A15F
    }
    return 0;    // $A165
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A166
// $A166 ai_find_search_target
// (body @ $A16B)

word ai_find_search_target(void) {
    *(byte*)(fp - 3) = collect_provinces(0);    // $A177
    if (!(collect_provinces(0))) return 0;    // $A17A
    goto L_A1C5;    // $A180
L_A183:
    local9 = *(word*)(((vm_rng_mod(*(byte*)(fp - 3)) << 1) + 0x7BBF));    // $A191
    phi_val_a1b7 = (local9 + 2);    // $A194
    goto L_A1B7;    // $A194
L_A197:
    if (((*(byte*)((cmd_target + 15)) != 255) ? 1 : 0)) goto L_A1B4;    // $A1A8
    local11 = ai_pick_defector();    // $A1AE
    if (!(!(ai_pick_defector()))) return local11;    // $A1AF
    phi_val_a1b7 = cmd_target;    // $A1B4
L_A1B7:
    cmd_target = *(word*)(phi_val_a1b7);    // $A1B8
    if (cmd_target) goto L_A197;    // $A1BE
L_A1C5:
    *(byte*)&local10 = (*(byte*)&local10 + 1);    // $A1C5
    if (((unsigned)*(byte*)&local10 < (unsigned)difficulty)) goto L_A183;    // $A1D1
    return 0;    // $A1D5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A1D6
// $A1D6 ai_pick_attack_target
// (body @ $A1DB)

word ai_pick_attack_target(void) {
    local7 = 0;    // $A1DC
    local9 = 0;    // $A1DE
    build_officer_skill_list(active_record);    // $A1E9
    phi_val_a233 = 0x7BE1;    // $A1F0
    while (*(word*)(local11)) {    // $A233
        if (is_foreign_officer(local10)) {    // $A1F8
        if (is_province_bit_set(active_ruler, get_province_owner(local10))) goto L_A231;    // $A208
        local8 = sub_BC22(local10);    // $A210
        if (is_province_flag_set(get_province_owner(local10))) {    // $A21B
        local8 = scale_pct(local8, 150);    // $A226
        }
L_A227:
        if (((unsigned)local8 > (unsigned)local7)) {    // $A22A
        local7 = local8;    // $A22E
        local9 = local10;    // $A230
        }
        }
L_A231:
        phi_val_a233 = (local11 + 2);    // $A232
        local11 = phi_val_a233;    // $A233
        local10 = *(word*)(local11);    // $A236
    }
    if ((!(((unsigned)province_total_troops(active_record) <= (unsigned)local7)))) return 0;    // $A243
    return local9;    // $A249
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A24A
// $A24A ai_find_threat_province
// (body @ $A24F)

word ai_find_threat_province(word arg1) {
    build_officer_skill_list(arg1);    // $A257
    phi_val_a2d8 = 0x7BE1;    // $A25E
    while (*(word*)(local11)) {    // $A2D8
        if (!(is_foreign_officer(local10))) goto L_A2D6;    // $A266
        if (((get_province_owner(arg1) == get_province_owner(local10)) ? 1 : 0)) goto L_A2D6;    // $A27E
        local9 = get_province_owner(local10);    // $A286
        if (!(!(is_province_bit_set(active_ruler, local9)))) return local9;    // $A28F
        *(byte*)(fp - 7) = *(byte*)(((((unsigned)(active_ruler - 0x71D4) / (unsigned)34) + local9) + 14));    // $A2A2
        if ((((unsigned)(local9 - 0x71D4) / (unsigned)34) == *(byte*)((active_ruler + 9)))) {    // $A2B5
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) * 2);    // $A2BE
        }
L_A2C1:
        if ((!(((unsigned)*(byte*)(fp - 7) >= (unsigned)(90 - (difficulty * 10)))))) return local9;    // $A2D1
        phi_val_a2d8 = (local11 + 2);    // $A2D7
        local11 = phi_val_a2d8;    // $A2D8
        local10 = *(word*)(local11);    // $A2DB
    }
    return 0;    // $A2E0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A2E1
// $A2E1 ai_update_threat_flags
// (body @ $A2E6)

word ai_update_threat_flags(void) {
    local11 = (active_ruler + 14);    // $A2EA
    collect_provinces(0);    // $A2F3
    goto L_A383;    // $A2FA
L_A2FD:
    *(byte*)(fp - 3) = *(byte*)((((unsigned)(*(word*)(fp - 5) - 0x71D4) / (unsigned)34) + local11));    // $A309
    if (!(((unsigned)*(byte*)(fp - 3) > (unsigned)(90 - (difficulty * 5))))) goto L_A350;    // $A31C
    if (!((*(byte*)((active_ruler + 9)) == 255))) goto L_A350;    // $A328
    if (!(is_province_bit_set(active_ruler, *(word*)(fp - 5)))) goto L_A341;    // $A334
L_A341:
    break_alliance(active_ruler, *(word*)(fp - 5), 1);    // $A33D
    *(byte*)((active_ruler + 9)) = ((unsigned)(*(word*)(fp - 5) - 0x71D4) / (unsigned)34);    // $A34F
L_A350:
    if (!(((unsigned)*(byte*)(fp - 3) < (unsigned)(35 - (difficulty * 5))))) goto L_A380;    // $A360
    if (!((*(byte*)((active_ruler + 9)) == ((unsigned)(*(word*)(fp - 5) - 0x71D4) / (unsigned)34)))) goto L_A380;    // $A374
L_A380:
    clear_officer_liege_refs(active_ruler, *(word*)(fp - 5));    // $A37C
L_A383:
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 2);    // $A383
    *(word*)(fp - 5) = *(word*)(*(word*)(fp - 7));    // $A388
    if (*(word*)(*(word*)(fp - 7))) goto L_A2FD;    // $A38A
    return *(word*)(*(word*)(fp - 7));    // $A38D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A38E
// $A38E ai_try_extort
// (body @ $A393)

word ai_try_extort(void) {
    if (((unsigned)*(word*)((active_record + 8)) < (unsigned)0x07D0)) goto L_A3B3;    // $A39C
    if ((((unsigned)vm_rng_mod(100) < (unsigned)85) ? 1 : 0)) {    // $A3B0
L_A3B3:
    return 0;    // $A3B4
    }
L_A3B5:
    *(byte*)(fp - 5) = ((unsigned)(active_ruler - 0x71D4) / (unsigned)34);    // $A3BF
    collect_provinces(0);    // $A3CA
    phi_val_a40b = 0x7BBF;    // $A3D1
    while (*(word*)(local11)) {    // $A40B
        if (is_province_bit_set(local10, active_ruler)) {    // $A3DC
        if (pred_debt_self(local10)) {    // $A3E4
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)*(word*)((active_ruler + 12)))) goto L_A409;    // $A3F2
        if (((unsigned)*(byte*)(((*(byte*)(fp - 5) + local10) + 14)) > (unsigned)(vm_rng_mod(41) + 10))) break;    // $A406
        }
        }
L_A409:
        phi_val_a40b = (local11 + 2);    // $A40A
        local11 = phi_val_a40b;    // $A40B
        local10 = *(word*)(local11);    // $A40E
    }
L_A412:
    if (!(local10)) return 0;    // $A413
    cmd_type = 3;    // $A419
    develop_town_amt = min16(0x03E8, (vm_rng_mod((*(word*)((active_record + 8)) + -100)) + 100));    // $A432
    develop_flood_amt = 0;    // $A436
    cmd_result = 0;    // $A43A
    mark_acted(ai_officer);    // $A440
    cmd_officer = ai_officer;    // $A447
    cmd_target = *(word*)((local10 + 2));    // $A44D
    run_command_march();    // $A450
    if (!(!(is_province_independent()))) return 1;    // $A456
    return sub_9DA0();    // $A45E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A45F
// $A45F ai_set_strategy_target
// (body @ $A464)

word ai_set_strategy_target(void) {
    phi_ret_a489 = (*(byte*)((active_ruler + 8)) == 255);    // $A46D
    if (phi_ret_a489) {    // $A46D
    local11 = ai_pick_attack_target();    // $A473
    phi_ret_a489 = ai_pick_attack_target();    // $A474
    if (phi_ret_a489) {    // $A474
    *(byte*)((active_ruler + 8)) = ((unsigned)(get_province_owner(local11) - 0x71D4) / (unsigned)34);    // $A488
    phi_ret_a489 = ((unsigned)(get_province_owner(local11) - 0x71D4) / (unsigned)34);    // $A488
    }
    }
L_A489:
    return phi_ret_a489;    // $A489
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A48A
// $A48A ai_decide_develop
// (body @ $A48F)

word ai_decide_develop(void) {
    if ((((unsigned)vm_rng_mod(100) < (unsigned)75) ? 1 : 0)) goto L_A4D4;    // $A4A0
    if (!((!((check_foreign_neighbors(active_record) & 2)) || !(((unsigned)*(word*)((active_record + 8)) < (unsigned)0x07D0))))) goto L_A4D4;    // $A4B8
    if (((unsigned)*(word*)((active_record + 8)) < (unsigned)(list_count(*(word*)((active_record + 2))) * 200))) {    // $A4D1
L_A4D4:
    return 0;    // $A4D5
    }
L_A4D6:
    develop_town_amt = scale_pct(calc_town_dev_cap(cmd_target), (vm_rng_mod(20) + 20));    // $A4EB
    develop_flood_amt = ((unsigned)((vm_rng_mod(20) + 20) * calc_flood_dev_cap(cmd_target)) / (unsigned)100);    // $A503
    if (!(((unsigned)develop_town_amt < (unsigned)100))) goto L_A519;    // $A50C
    if ((!(((unsigned)develop_flood_amt >= (unsigned)10)))) return 0;    // $A514
    return 1;    // $A51A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A51B
// $A51B ai_choose_develop_target
// (body @ $A520)

word ai_choose_develop_target(void) {
    if ((*(byte*)((active_record + 18)) != 255)) {    // $A52A
    cmd_target = ((*(byte*)((active_record + 18)) * 25) + 0x73F4);    // $A53A
    if ((get_province_owner(cmd_target) ? 0 : 1)) goto L_A56B;    // $A54C
    if (((get_province_owner(active_record) == get_province_owner(cmd_target)) ? 1 : 0)) goto L_A577;    // $A568
L_A56B:
    *(byte*)((active_record + 18)) = 255;    // $A574
    return 0;    // $A576
L_A577:
    if ((!(((*(byte*)((cmd_target + 15)) == 255) ? 1 : 0)))) return 0;    // $A588
    return ai_decide_develop();    // $A590
    }
L_A591:
    phi_val_a644 = (active_ruler + 2);    // $A595
    while (cmd_target) {    // $A644
        if ((cmd_target != active_record)) {    // $A59F
        if (!(((*(byte*)((cmd_target + 15)) != 255) ? 1 : 0))) goto L_A5F2;    // $A5B3
        if ((*(byte*)((cmd_target + 17)) & 8)) {    // $A5BE
        develop_town_amt = 0;    // $A5C2
        develop_flood_amt = ((unsigned)*(word*)((active_record + 10)) / (unsigned)3);    // $A5CC
        if ((((unsigned)vm_rng_mod(100) < (unsigned)30) ? 1 : 0)) {    // $A5E0
        *(byte*)((cmd_target + 17)) = (*(byte*)((cmd_target + 17)) & 247);    // $A5EF
        }
L_A5F0:
        return 1;    // $A5F1
L_A5F2:
        if (((unsigned)*(word*)((cmd_target + 8)) < (unsigned)(list_count(*(word*)((cmd_target + 2))) * 150))) goto L_A61F;    // $A608
        if (((unsigned)((unsigned)*(word*)((cmd_target + 10)) >> 1) < (unsigned)province_total_troops(cmd_target))) {    // $A61C
L_A61F:
        if (check_foreign_neighbors(cmd_target)) goto L_A63D;    // $A626
        if ((((unsigned)vm_rng_mod(100) < (unsigned)85) ? 1 : 0)) goto L_A641;    // $A63A
L_A63D:
        return ai_decide_develop();    // $A640
        }
        }
        }
L_A641:
        phi_val_a644 = cmd_target;    // $A641
        cmd_target = *(word*)(phi_val_a644);    // $A645
    }
    return 0;    // $A64F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A650
// $A650 ai_try_develop
// (body @ $A655)

word ai_try_develop(void) {
    if (ai_choose_develop_target()) {    // $A658
    mark_acted(ai_officer);    // $A65E
    cmd_type = 12;    // $A663
    cmd_officer = ai_officer;    // $A669
    deduct_develop_spend(active_record);    // $A66F
    run_command_march();    // $A673
    if ((ai_cmd_result == 3)) {    // $A67B
    }
L_A685:
    apply_develop_gain(active_record);    // $A681
    if (!(!(is_province_independent()))) return 1;    // $A688
    return sub_9DA0();    // $A690
    }
L_A691:
    return 0;    // $A692
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A693
// $A693 ai_run_province_turn
// (body @ $A698)

word ai_run_province_turn(void) {
    if (ai_check_recall_target()) {    // $A6A3
    *(byte*)((active_record + 19)) = 255;    // $A6AF
    }
L_A6B0:
    local11 = ai_find_recall_target();    // $A6BB
    if (ai_find_recall_target()) {    // $A6BC
    *(byte*)((active_record + 19)) = ((unsigned)(local11 - 0x73F4) / (unsigned)25);    // $A6CD
    }
L_A6CE:
    if (ai_try_emergency_develop()) goto L_A6E8;    // $A6D9
    if (ai_try_develop()) goto L_A6E8;    // $A6DF
    if (ai_try_extort()) {    // $A6E5
L_A6E8:
    return 1;    // $A6E9
    }
L_A6EA:
    ai_set_strategy_target();    // $A6EA
    if (is_province_flag_set(active_ruler)) goto L_A71F;    // $A6F4
    if ((((unsigned)vm_rng_mod(100) < (unsigned)(difficulty * 25)) ? 1 : 0)) {    // $A70E
    }
L_A71F:
    choose_province_officer(active_record);    // $A71B
    return 0;    // $A720
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A721
// $A721 update_target_affinity
// (body @ $A726)

word update_target_affinity(void) {
    if (!(((unsigned)cmd_type >= (unsigned)7))) goto L_A744;    // $A72B
    if (!(((unsigned)cmd_type <= (unsigned)11))) goto L_A744;    // $A733
    if ((get_province_owner(cmd_target) == cmd_subtarget)) goto L_A75A;    // $A741
L_A744:
    if ((cmd_type == 1)) {    // $A749
    if ((get_province_owner(duel_champions) == cmd_subtarget)) {    // $A757
L_A75A:
    adjust_affinity(cmd_subtarget, active_ruler, 3);    // $A761
    if ((cmd_type == 8)) {    // $A76A
    *(byte*)((cmd_target_officer + 2)) = (*(byte*)((cmd_target_officer + 2)) | 32);    // $A777
    }
L_A778:
    return 1;    // $A779
    }
    }
L_A77A:
    return 0;    // $A77B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A77C
// $A77C roll_persuade_success
// (body @ $A781)

word roll_persuade_success(void) {
    if (mem_7D4E) {    // $A784
    *(byte*)(fp - 1) = get_entity_namefield_byte(*(word*)(cmd_subtarget), 0);    // $A791
    add_byte_capped((fp - 1), ((unsigned)get_entity_namefield_byte(*(word*)(cmd_subtarget), 1) / (unsigned)3), (100 - (difficulty * 3)));    // $A7B0
    } else {
    *(byte*)(fp - 1) = (((unsigned)get_entity_namefield_byte(*(word*)(cmd_subtarget), 1) >> 1) + 50);    // $A7C5
    }
L_A7E0:
    sub_byte_floored((fp - 1), ((unsigned)*(byte*)(((record_to_ruler_index(active_ruler) + cmd_subtarget) + 14)) >> 1));    // $A7DC
    return roll_percent(*(byte*)(fp - 1));    // $A7E8
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A7E9
// $A7E9 roll_recruit_success
// (body @ $A7EE)

word roll_recruit_success(void) {
    *(byte*)(fp - 1) = (get_entity_namefield_byte(*(word*)(cmd_subtarget), 1) + (mem_7D4E ? 120 : 80));    // $A808
    sub_byte_floored((fp - 1), (*(byte*)((cmd_subtarget + 6)) + *(byte*)(((record_to_ruler_index(active_ruler) + cmd_subtarget) + 14))));    // $A825
    return roll_percent(*(byte*)(fp - 1));    // $A831
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A832
// $A832 roll_officer_flee
// (body @ $A837)

word roll_officer_flee(void) {
    if (!(!((*(byte*)((cmd_officer + 3)) & 64)))) return 1;    // $A83F
    local11 = (cmd_officer + 4);    // $A848
    *(byte*)(fp - 3) = min16(((((unsigned)*(byte*)((local11 + 1)) >> 1) + ((unsigned)*(byte*)(local11) >> 2)) + 40), (100 - difficulty));    // $A865
    return roll_percent(*(byte*)(fp - 3));    // $A870
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A871
// $A871 notify_officer_lost
// (body @ $A876)

word notify_officer_lost(void) {
    if (*(word*)((active_record + 2))) goto L_A895;    // $A87B
    phi_a89b_0 = 0xA42C;    // $A892
    phi_a89b_1 = active_record;    // $A892
    clear_officer_record(active_record);    // $A888
    goto L_A89B;    // $A892
L_A895:
    phi_a89b_0 = 0xB758;    // $A898
    phi_a89b_1 = active_record;    // $A898
L_A89B:
    return call_in_bank(2, 224, phi_a89b_0, phi_a89b_1);    // $A8A3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A8A4
// $A8A4 remove_officer_executed
// (body @ $A8A9)

word remove_officer_executed(void) {
    if ((cmd_type == 5)) {    // $A8AE
    } else {
    }
L_A8BC:
    *(byte*)(fp - 1) = list_position_status(cmd_officer);    // $A8BC
    if ((*(word*)((active_ruler + 4)) == cmd_officer)) {    // $A8C8
    *(word*)((active_ruler + 4)) = 0;    // $A8D1
    }
L_A8D2:
    if ((cmd_type != 5)) {    // $A8D7
    }
L_A8EB:
    unlink_record(active_record, cmd_officer);    // $A8E7
    push_free_record(cmd_officer);    // $A8F5
    phi_ret_a904 = (*(byte*)(fp - 1) == 1);    // $A8FE
    if (phi_ret_a904) {    // $A8FE
    phi_ret_a904 = notify_officer_lost();    // $A901
    }
L_A904:
    return phi_ret_a904;    // $A904
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A905
// $A905 transfer_officer_to_target
// (body @ $A90A)

word transfer_officer_to_target(void) {
    if ((cmd_type == 5)) {    // $A90F
    *(byte*)(fp - 1) = 3;    // $A913
    } else {
    *(byte*)(fp - 1) = list_position_status(cmd_officer);    // $A920
    }
L_A934:
    unlink_record(active_record, cmd_officer);    // $A930
    assign_officer_to_province(cmd_officer, cmd_subtarget);    // $A941
    relink_officer(cmd_aux_ruler, cmd_officer);    // $A952
    phi_ret_a961 = (*(byte*)(fp - 1) == 1);    // $A95B
    if (phi_ret_a961) {    // $A95B
    phi_ret_a961 = notify_officer_lost();    // $A95E
    }
L_A961:
    return phi_ret_a961;    // $A961
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A962
// $A962 resolve_officer_capture
// (body @ $A967)

word resolve_officer_capture(void) {
    if (is_province_flag_set(cmd_subtarget)) {    // $A96E
    prompt_officer_action();    // $A978
    } else {
    if (is_list_head(cmd_officer)) goto L_A9AE;    // $A986
    if (!(((unsigned)officer_rank_value(cmd_officer) < (unsigned)(wait_for_button_x6_d183(15) + 35)))) goto L_A9B2;    // $A9A1
    if (!(((unsigned)*(word*)((cmd_officer + 12)) < (unsigned)10))) goto L_A9B2;    // $A9AB
L_A9AE:
    goto L_A9B3;    // $A9AF
L_A9B2:
    }
L_A9B3:
    *(byte*)(fp - 1) = 1;    // $A9B3
    if (is_list_head(cmd_officer)) {    // $A9BD
    if ((!((*(byte*)(fp - 1) != 1)))) return 0;    // $A9C5
    select_record(cmd_officer);    // $A9D4
    return 1;    // $A9D9
    }
L_A9DA:
    if ((*(byte*)(fp - 1) == 1)) {    // $A9DF
    transfer_officer_to_target();    // $A9E2
    return 0;    // $A9E6
    }
L_A9E7:
    remove_officer_executed();    // $A9E7
    return 1;    // $A9EB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $A9EC
// $A9EC resolve_persuade
// (body @ $A9F1)

word resolve_persuade(void) {
    if (!(mem_7D4E)) goto L_AA06;    // $A9F4
    if (update_target_affinity()) goto L_AA06;    // $A9FA
L_AA06:
    adjust_province_support(cmd_subtarget, -5);    // $AA02
    adjust_affinity(active_ruler, cmd_subtarget, (mem_7D4E ? 10 : 8));    // $AA18
    if (!(is_list_head(cmd_officer))) goto L_AA37;    // $AA23
    if (!(mem_7D4E)) goto L_AA37;    // $AA29
L_AA37:
    break_alliance(cmd_subtarget, active_ruler, 0);    // $AA33
    if (!(roll_officer_flee())) goto L_AA4E;    // $AA3A
    if (!(is_province_flag_set(cmd_subtarget))) goto L_AA4C;    // $AA44
L_AA4C:
    draw_command_msg(4);    // $AA48
    return 0;    // $AA4D
L_AA4E:
    if (is_province_flag_set(cmd_subtarget)) goto L_AA80;    // $AA55
    draw_banner2();    // $AA58
    draw_fmt_mode1_c69d(msg_has_been_caught_by, draw_entity_name(cmd_officer, 0));    // $AA67
    draw_fmt_mode1_c69d(0xBD35, draw_entity_name(*(word*)(cmd_subtarget), 0));    // $AA79
L_AA80:
    sfx_confirm();    // $AA7D
    *(byte*)(fp - 1) = is_list_head(cmd_officer);    // $AA87
    if (!(resolve_officer_capture())) goto L_AACC;    // $AA8D
    if (!(*(byte*)(fp - 1))) goto L_AAAF;    // $AA93
    adjust_affinity(active_ruler, cmd_subtarget, 100);    // $AA9E
    *(byte*)((active_ruler + 9)) = record_to_ruler_index(cmd_subtarget);    // $AAAE
L_AAAF:
    if (!(mem_7D4E)) goto L_AACA;    // $AAB2
L_AACA:
    adjust_province_support(cmd_subtarget, (*(byte*)(fp - 1) ? -25 : -5));    // $AAC6
    return 3;    // $AACB
L_AACC:
    return (is_list_head(cmd_officer) ? 1 : 2);    // $AADB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AADC
// $AADC apply_persuade_result
// (body @ $AAE1)

word apply_persuade_result(void) {
    cmd_result = (resolve_persuade() + 3);    // $AAE5
    if (!(((unsigned)cmd_result >= (unsigned)3))) goto L_AB15;    // $AAED
    if (mem_7D4E) goto L_AB15;    // $AAF3
    if (!((!(cmd_type) || ((cmd_type == 2) || (cmd_type == 3))))) goto L_AB15;    // $AB09
L_AB15:
    adjust_province_support(cmd_subtarget, -3);    // $AB11
    if (!(((unsigned)cmd_result >= (unsigned)5))) goto L_AB34;    // $AB1A
    switch (cmd_type) {    // $AB20
        case 3: goto L_AB2D;    // $AB20
        case 2: goto L_AB35;    // $AB20
        default: goto L_AB34;    // $AB20
    }    // $AB20
L_AB2D:
L_AB34:
    return apply_develop_gain(cmd_target);    // $AB34
L_AB35:
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 2);    // $AB3E
    goto L_AB34;    // $AB3F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AB42
// $AB42 apply_diplo_affinity
// (body @ $AB47)

word apply_diplo_affinity(void) {
    switch (cmd_type) {    // $AB4A
    case 5:
    case 2:
        phi_ab6b_0 = active_ruler;    // $AB68
        phi_ab6b_1 = cmd_subtarget;    // $AB68
        phi_ab6b_2 = 5;    // $AB68
L_AB6B:
        adjust_province_support(cmd_subtarget, -5);    // $AB60
    case 3:
    default:
        adjust_affinity(phi_ab6b_0, phi_ab6b_1, phi_ab6b_2);    // $AB6B
        cmd_result = 1;    // $AB70
        return 1;    // $AB73
    case 4:
L_AB75:
        phi_ab6b_0 = cmd_subtarget;    // $AB7B
        phi_ab6b_1 = active_ruler;    // $AB7B
        phi_ab6b_2 = 10;    // $AB7B
        goto L_AB6B;    // $AB7B
    case 6:
        goto L_AB75;    // $AB8A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AB8D
// $AB8D dispatch_diplo_action
// (body @ $AB92)

word dispatch_diplo_action(void) {
    switch (cmd_type) {    // $AB95
    case 0:
    default:
L_ABAD:
        declare_war();    // $ABAA
        cmd_result = 0;    // $ABAE
        return 0;    // $ABB1
    case 1:
        set_hostage_link();    // $ABB2
        goto L_ABAD;    // $ABB5
    case 2:
        form_bond();    // $ABB8
        goto L_ABAD;    // $ABBB
    case 3:
        apply_gift_affinity();    // $ABBE
        goto L_ABAD;    // $ABC1
    case 4:
        phi_abcd_0 = 0xB172;    // $ABC7
        goto L_ABCD;    // $ABC7
L_ABCA:
        phi_abcd_0 = 0xA1EF;    // $ABCA
L_ABCD:
        call_in_bank(2, 226, phi_abcd_0);    // $ABD1
        goto L_ABAD;    // $ABD5
    case 5:
        if (is_province_flag_set(cmd_subtarget)) goto L_ABCA;    // $ABDF
        phi_abcd_0 = 0xAC6C;    // $ABE5
        goto L_ABCD;    // $ABE5
    case 6:
        absorb_eliminated_officers();    // $ABE8
        goto L_ABAD;    // $ABEB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $ABEE
// $ABEE resolve_diplo_outcome
// (body @ $ABF3)

word resolve_diplo_outcome(void) {
    if (!(cmd_result)) return 1;    // $ABF6
    switch (cmd_type) {    // $ABFE
    case 6:
        if (mem_7D4E) {    // $AC16
        }
L_AC22:
        adjust_province_support(active_ruler, -3);    // $AC1E
        return 2;    // $AC23
    case 0:
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
        return (roll_persuade_success() ? 2 : 3);    // $AC2F
    default:
        return (roll_persuade_success() ? 2 : 3);    // $AC30
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AC31
// $AC31 apply_diplo_support
// (body @ $AC36)

word apply_diplo_support(void) {
    if (mem_7D4E) {    // $AC39
    }
L_AC45:
    adjust_province_support(active_ruler, -3);    // $AC41
    return adjust_affinity(cmd_subtarget, active_ruler, (mem_7D4E ? 10 : 5));    // $AC5B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AC5C
// $AC5C roll_capture_officer
// (body @ $AC61)

word roll_capture_officer(void) {
    phi_ret_ac91 = (cmd_type != 11);    // $AC66
    if (phi_ret_ac91) {    // $AC66
    phi_ret_ac91 = roll_percent(((100 - ((unsigned)(*(byte*)((cmd_officer + 4)) + *(byte*)((cmd_officer + 5))) / (unsigned)3)) + wait_for_button_x6_d183(20)));    // $AC8B
    if (phi_ret_ac91) {    // $AC8B
    phi_ret_ac91 = announce_officer_captured();    // $AC8E
    }
    }
L_AC91:
    return phi_ret_ac91;    // $AC91
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AC92
// $AC92 resolve_command_outcome
// (body @ $AC97)

word resolve_command_outcome(void) {
    *(byte*)(fp - 1) = 1;    // $AC98
    switch (cmd_type) {    // $AC9E
    case 12:
        if (is_province_flag_set(get_province_owner(cmd_target))) {    // $ACBD
        if (is_field16_bit2(active_record)) {    // $ACC7
        if (is_field16_bit2(cmd_target)) goto L_AD10;    // $ACD1
        draw_banner2();    // $ACD4
        draw_fmt(msg_master, draw_entity_name(active_lord, 0));    // $ACE3
        draw_fmt(msg_of_province_has_brought, draw_entity_name(cmd_officer, 0), (record_to_province_index(active_record) + 1));    // $ACFC
        draw_fmt(0xBD66, develop_town_amt, develop_flood_amt);    // $AD09
        }
        }
L_AD10:
        sfx_cancel();    // $AD0D
        apply_develop_gain(cmd_target);    // $AD13
        cmd_result = 0;    // $AD18
L_AD1B:
        return *(byte*)(fp - 1);    // $AD1E
    case 10:
        roll_capture_officer();    // $AD1F
        if (cmd_result) goto L_AD1B;    // $AD25
        adjust_affinity(cmd_subtarget, active_ruler, ((list_position_status(cmd_target_officer) == 1) ? 10 : 5));    // $AD40
        apply_recruit_result(cmd_target, cmd_target_officer, cmd_officer);    // $AD4D
        goto L_AD1B;    // $AD51
    case 7:
        roll_capture_officer();    // $AD54
        if (cmd_result) goto L_AD63;    // $AD5A
        apply_recruit_join();    // $AD5D
        goto L_AD1B;    // $AD60
L_AD63:
        apply_diplo_support();    // $AD63
        goto L_AD1B;    // $AD66
    case 8:
        if (cmd_result) goto L_AD7F;    // $AD6C
        roll_capture_officer();    // $AD6F
L_AD7B:
        *(byte*)((cmd_target_officer + 2)) = (*(byte*)((cmd_target_officer + 2)) | 4);    // $AD7B
        goto L_AD1B;    // $AD7C
L_AD7F:
        apply_diplo_support();    // $AD7F
        goto L_AD7B;    // $AD8A
    case 9:
        roll_capture_officer();    // $AD8D
        if (cmd_result) goto L_AD63;    // $AD93
        apply_defect_result();    // $AD96
        goto L_AD1B;    // $AD99
    case 11:
        if (cmd_result) goto L_ADA8;    // $AD9F
        apply_capture_loyalty();    // $ADA2
        goto L_AD1B;    // $ADA5
L_ADA8:
        apply_diplo_support();    // $ADA8
        if (!(is_province_flag_set(cmd_subtarget))) goto L_AD1B;    // $ADB2
        draw_banner2();    // $ADB5
        draw_fmt_mode1_c69d(msg_has_unwisely_brought_a_forged, draw_entity_name(active_lord, 0));    // $ADC4
        sfx_cancel();    // $ADC8
        goto L_AD1B;    // $ADCB
    default:
        *(byte*)(fp - 1) = 0;    // $ADCF
        goto L_AD1B;    // $ADD2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $ADD5
// $ADD5 cleanup_recruit_march
// (body @ $ADDA)

word cleanup_recruit_march(word arg1) {
    phi_ret_adfd = (cmd_type == 5);    // $ADDF
    if (phi_ret_adfd) {    // $ADDF
    phi_ret_adfd = ((unsigned)*(byte*)&arg1 >= (unsigned)5);    // $ADE7
    if (phi_ret_adfd) {    // $ADE7
    *(word*)((cmd_officer + 12)) = ((unsigned)*(word*)((cmd_officer + 12)) / (unsigned)100);    // $ADF4
    captured_commander = 0;    // $ADF6
    mem_7C00 = 0;    // $ADFA
    phi_ret_adfd = 0;    // $ADFA
    }
    }
L_ADFD:
    return phi_ret_adfd;    // $ADFD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $ADFE
// $ADFE run_command_resolution
// (body @ $AE03)

word run_command_resolution(void) {
    cmd_aux_ruler = cmd_target;    // $AE06
    cmd_subtarget = recruit_target_prov;    // $AE0C
    mem_7D4E = is_province_bit_set(active_ruler, cmd_subtarget);    // $AE19
    if (!(!(resolve_command_outcome()))) return resolve_command_outcome();    // $AE1F
    if (is_province_flag_set(cmd_subtarget)) {    // $AE2A
    *(byte*)(fp - 1) = run_diplomacy_command();    // $AE38
    } else {
    *(byte*)(fp - 1) = resolve_diplo_outcome();    // $AE41
    if (!(scan_records_for_flag())) goto L_AE55;    // $AE47
    }
L_AE55:
    run_diplomacy_command();    // $AE51
    (*(*(word*)((((*(byte*)(fp - 1) - 1) << 1) + 0xBDA4))))();    // $AE5F
    return cleanup_recruit_march(cmd_result);    // $AE68
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AE69
// $AE69 apply_search_result
// (body @ $AE6E)

word apply_search_result(void) {
    ai_cmd_result = (resolve_persuade() + 3);    // $AE72
    if (!(((unsigned)ai_cmd_result >= (unsigned)5))) goto L_AE98;    // $AE7A
    switch (cmd_type) {    // $AE80
        case 3: goto L_AE91;    // $AE80
        case 2: goto L_AE99;    // $AE80
        case 10: goto L_AEA6;    // $AE80
        default: goto L_AE98;    // $AE80
    }    // $AE80
L_AE91:
L_AE98:
    return apply_develop_gain(cmd_aux_ruler);    // $AE98
L_AE99:
    *(byte*)((active_ruler + 7)) = (*(byte*)((active_ruler + 7)) | 2);    // $AEA2
    goto L_AE98;    // $AEA3
L_AEA6:
    switch (reward_type) {    // $AEA9
        case 2: goto L_AE91;    // $AEA9
        case 1: goto L_AEB6;    // $AEA9
        default: goto L_AE98;    // $AEA9
    }    // $AEA9
L_AEB6:
    add_byte_capped((cmd_aux_ruler + 23), 1, 100);    // $AEBF
    goto L_AE98;    // $AEC3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AEC6
// $AEC6 dispatch_search_result
// (body @ $AECB)

word dispatch_search_result(word arg1) {
    switch (*(byte*)&arg1) {    // $AECE
    case 1:
        phi_val_aedc = 1;    // $AEDB
L_AEDC:
        ai_cmd_result = phi_val_aedc;    // $AEDC
L_AEDF:
        return cleanup_recruit_march(ai_cmd_result);    // $AEE7
    case 2:
        if (mem_7D4E) {    // $AEEB
        if (update_target_affinity()) goto L_AEFD;    // $AEF1
        }
L_AEFD:
        adjust_province_support(cmd_subtarget, -3);    // $AEF9
        adjust_affinity(active_ruler, cmd_subtarget, 5);    // $AF04
        phi_val_aedc = 2;    // $AF09
        goto L_AEDC;    // $AF09
    default:
        apply_search_result();    // $AF0C
        goto L_AEDF;    // $AF0F
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AF12
// $AF12 resolve_search
// (body @ $AF17)

word resolve_search(void) {
    if (is_province_flag_set(cmd_subtarget)) {    // $AF1E
    *(byte*)(fp - 1) = run_search_command();    // $AF2C
    } else {
    if (!(roll_recruit_success())) goto L_AF3E;    // $AF35
    goto L_AF59;    // $AF3B
L_AF3E:
    if (update_target_affinity()) goto L_AF4A;    // $AF41
    if (mem_7D4E) goto L_AF58;    // $AF47
L_AF4A:
    goto L_AF59;    // $AF55
L_AF58:
L_AF59:
    *(byte*)(fp - 1) = (roll_persuade_success() ? 2 : 1);    // $AF59
    if (!(scan_records_for_flag())) goto L_AF6D;    // $AF5F
    }
L_AF6D:
    run_search_command();    // $AF69
    if (!((*(byte*)(fp - 1) == 255))) goto L_AF88;    // $AF74
    phi_ret_af90 = mem_7D4E;    // $AF7A
    if (phi_ret_af90) {    // $AF7A
    phi_ret_af90 = adjust_province_support(cmd_subtarget, 3);    // $AF85
    goto L_AF90;    // $AF85
L_AF88:
    phi_ret_af90 = dispatch_search_result(*(byte*)(fp - 1));    // $AF8C
    }
L_AF90:
    return phi_ret_af90;    // $AF90
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $AF91
// $AF91 dispatch_market_result
// (body @ $AF96)

word dispatch_market_result(word arg1) {
    switch (*(byte*)&arg1) {    // $AF99
        case 1: goto L_AFA6;    // $AF99
        case 2: goto L_AFDA;    // $AF99
        default: goto L_AFF8;    // $AF99
    }    // $AF99
L_AFA6:
    apply_develop_gain(cmd_aux_ruler);    // $AFA9
    if (mem_7D4E) {    // $AFB0
    adjust_affinity(active_ruler, cmd_subtarget, 10);    // $AFBA
    adjust_province_support(cmd_subtarget, -3);    // $AFC3
    } else {
    }
L_AFD5:
    adjust_affinity(active_ruler, cmd_subtarget, 5);    // $AFD1
    phi_val_afd6 = 2;    // $AFD5
L_AFD6:
    ai_cmd_result = phi_val_afd6;    // $AFD6
    phi_ret_afd9 = phi_val_afd6;    // $AFD6
L_AFD9:
    return phi_ret_afd9;    // $AFD9
L_AFDA:
    if (mem_7D4E) {    // $AFDD
    }
L_AFE8:
    adjust_province_support(cmd_subtarget, 3);    // $AFE4
    adjust_affinity(active_ruler, cmd_subtarget, -3);    // $AFF0
    phi_val_afd6 = 0;    // $AFF5
    goto L_AFD6;    // $AFF5
L_AFF8:
    ai_cmd_result = (resolve_persuade() + 3);    // $AFFC
    phi_ret_afd9 = ((unsigned)ai_cmd_result >= (unsigned)5);    // $B004
    if (!(phi_ret_afd9)) goto L_AFD9;    // $B004
    phi_ret_afd9 = apply_develop_gain(cmd_aux_ruler);    // $B00E
    goto L_AFD9;    // $B00E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B011
// $B011 resolve_market
// (body @ $B016)

word resolve_market(void) {
    if (is_d8ba_zero(cmd_aux_ruler)) goto L_B02D;    // $B01D
    if (same_d8ba(cmd_aux_ruler, active_record)) {    // $B02A
L_B02D:
    if (is_field15_set(cmd_aux_ruler)) goto L_B03D;    // $B034
    phi_ret_b041 = roll_officer_flee();    // $B03A
    if (phi_ret_b041) goto L_B041;    // $B03A
L_B03D:
    ai_cmd_result = 2;    // $B03E
    phi_ret_b041 = 2;    // $B03E
L_B041:
    return phi_ret_b041;    // $B041
    }
L_B042:
    if (is_province_flag_set(cmd_subtarget)) {    // $B049
    *(byte*)(fp - 1) = run_market_command();    // $B057
    } else {
    if (!(roll_recruit_success())) goto L_B067;    // $B060
    goto L_B072;    // $B064
L_B067:
L_B072:
    *(byte*)(fp - 1) = (roll_persuade_success() ? 1 : 3);    // $B072
    if (!(scan_records_for_flag())) goto L_B086;    // $B078
    }
L_B086:
    run_market_command();    // $B082
    return dispatch_market_result(*(byte*)(fp - 1));    // $B08E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B08F
// $B08F calc_persuade_score
// (body @ $B094)

word calc_persuade_score(word arg1) {
    *(byte*)(fp - 1) = ((difficulty * 10) + (isqrt(develop_town_amt) + isqrt(((unsigned)develop_flood_amt / (unsigned)5))));    // $B0B0
    sub_byte_floored((fp - 1), ((unsigned)(*(byte*)((cmd_officer + 4)) + *(byte*)&arg1) >> 1));    // $B0C5
    return (*(byte*)(fp - 1) + wait_for_button_x6_d183(5));    // $B0D4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B0D5
// $B0D5 roll_target_response
// (body @ $B0DA)

word roll_target_response(word arg1) {
    if (((arg1 == cmd_target))) return roll_percent((50 - ((unsigned)*(byte*)((cmd_officer + 4)) >> 1)));    // $B0DF
    *(byte*)(fp - 1) = *(byte*)(((get_province_owner(arg1) + record_to_ruler_index(active_ruler)) + 14));    // $B105
    if (((cmd_type == 12))) return roll_percent(calc_persuade_score((105 - *(byte*)(fp - 1))));    // $B10D
    return roll_percent(((((min16(12, get_record_field248(arg1, 0)) * 3) + 30) - ((unsigned)((*(byte*)((cmd_officer + 4)) + 100) - *(byte*)(fp - 1)) / (unsigned)5)) + wait_for_button_x6_d183((difficulty * 3))));    // $B157
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B158
// $B158 roll_by_officer_field21
// (body @ $B15D)

word roll_by_officer_field21(word arg1) {
    return roll_percent(calc_persuade_score(*(byte*)((arg1 + 21))));    // $B16B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B16C
// $B16C eval_command_target
// (body @ $B171)

word eval_command_target(word arg1) {
    if (!(!((*(byte*)((cmd_officer + 3)) & 64)))) return 0;    // $B179
    if (is_field15_set(arg1)) {    // $B183
    if ((cmd_target == arg1)) {    // $B18B
    if (is_province_flag_set(active_ruler)) {    // $B195
    *(byte*)(fp - 1) = (80 - ((unsigned)*(byte*)((cmd_officer + 5)) >> 1));    // $B1A4
    sub_byte_floored((fp - 1), wait_for_button_x6_d183(10));    // $B1B1
    return roll_percent(*(byte*)(fp - 1));    // $B1BD
    }
    }
L_B1BE:
    return 0;    // $B1BF
    }
L_B1C0:
    if (is_d8ba_zero(arg1)) goto L_B1D3;    // $B1C5
    if (!(same_d8ba(arg1, active_record))) goto L_B1EB;    // $B1D0
L_B1D3:
    if ((cmd_type != 12)) goto L_B1E9;    // $B1D8
    if (((cmd_target != arg1))) return roll_by_officer_field21(arg1);    // $B1E0
    return 0;    // $B1EA
L_B1EB:
    if (!(same_d8ba(arg1, cmd_target))) goto L_B200;    // $B1F3
    if ((!(((unsigned)cmd_type > (unsigned)6)))) return 0;    // $B1FB
    if ((arg1 == cmd_target)) {    // $B205
    if (!((((unsigned)cmd_type >= (unsigned)7) || ((unsigned)cmd_type <= (unsigned)10)))) goto L_B229;    // $B215
    if ((list_count(*(word*)((cmd_target + 2))) == 1)) {    // $B224
    return 0;    // $B228
L_B229:
    return 0;    // $B22A
    }
    }
L_B22B:
    return roll_target_response(arg1);    // $B230
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B231
// $B231 run_command_march
// (body @ $B236)

word run_command_march(void) {
    if (((screen_mode & 15) == 1)) {    // $B23D
    reset_turn_counters();    // $B240
    }
L_B246:
    redraw_map_w1();    // $B243
    march_step_count = (((msg_speed << 1) << 1) + 2);    // $B24C
    portrait_drawn = 0;    // $B250
    recruit_target_prov = get_province_owner(cmd_target);    // $B25A
    ai_cmd_result = 0;    // $B25E
    call_in_bank(2, 240, 0xBCCE, (fp - 82), cmd_target);    // $B26F
    if ((cmd_type == 5)) {    // $B278
    mem_7C00 = *(word*)(fp - 80);    // $B27D
    }
L_B280:
    *(word*)(fp - 88) = (fp - 82);    // $B283
L_B285:
    *(word*)(fp - 88) = (*(word*)(fp - 88) + 2);    // $B288
    *(word*)(fp - 84) = *(word*)((*(word*)(fp - 88) + -2));    // $B28D
    *(word*)(fp - 86) = *(word*)(*(word*)(fp - 88));    // $B292
    march_sprite_mode = (((unsigned)ai_cmd_result >= (unsigned)1) ? 1 : 0);    // $B2A1
    animate_army_march(*(word*)(fp - 84), *(word*)(fp - 86));    // $B2A8
    if (!(eval_command_target(*(word*)(fp - 86)))) goto L_B2F8;    // $B2B2
    target_prov_idx = *(word*)(fp - 86);    // $B2B7
    cmd_aux_ruler = *(word*)(fp - 86);    // $B2BA
    mem_7D3C = get_province_owner(*(word*)(fp - 86));    // $B2C3
    cmd_subtarget = get_province_owner(*(word*)(fp - 86));    // $B2C6
    mem_7D4E = is_province_bit_set(active_ruler, cmd_subtarget);    // $B2D3
    if ((cmd_type == 12)) {    // $B2DB
    resolve_market();    // $B2DE
    } else {
    }
L_B2E7:
    resolve_search();    // $B2E4
    if ((!(((unsigned)ai_cmd_result < (unsigned)5)))) return ((unsigned)ai_cmd_result >= (unsigned)5);    // $B2EC
    if (((unsigned)ai_cmd_result >= (unsigned)2)) goto L_B301;    // $B2F5
L_B2F8:
    if (!((*(word*)(fp - 86) == cmd_target))) goto L_B285;    // $B2FE
L_B301:
    if (!(((unsigned)ai_cmd_result <= (unsigned)1))) goto L_B315;    // $B306
    run_command_resolution();    // $B309
    if ((!(((unsigned)cmd_result <= (unsigned)4)))) return ((unsigned)cmd_result > (unsigned)4);    // $B311
    if (((cmd_type == 5))) return (cmd_type == 5);    // $B31A
    *(word*)(fp - 88) = (*(word*)(fp - 88) + -2);    // $B322
    *(word*)(fp - 84) = *(word*)((*(word*)(fp - 88) + 2));    // $B326
    *(word*)(fp - 86) = *(word*)(*(word*)(fp - 88));    // $B32B
    march_sprite_mode = (((unsigned)ai_cmd_result >= (unsigned)1) ? 1 : 0);    // $B33A
    animate_army_march(*(word*)(fp - 84), *(word*)(fp - 86));    // $B341
    if (!((*(word*)(fp - 86) == active_record))) goto L_B31E;    // $B34B
    return (*(word*)(fp - 86) == active_record);    // $B34E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B34F
// $B34F draw_war_result
// (body @ $B354)

word draw_war_result(void) {
    return draw_diplo_result(cmd_result, cmd_target);    // $B35F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B360
// $B360 draw_attack_result
// (body @ $B365)

word draw_attack_result(void) {
    *(byte*)(fp - 1) = 1;    // $B366
    switch (ai_cmd_result) {    // $B36C
    case 0:
        *(byte*)(fp - 1) = 0;    // $B37A
L_B37D:
        return *(byte*)(fp - 1);    // $B380
    case 1:
        *(byte*)(fp - 1) = 0;    // $B382
    default:
        draw_diplo_result(ai_cmd_result, target_prov_idx);    // $B38C
        goto L_B37D;    // $B390
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B393
// $B393 announce_officer_captured
// (body @ $B398)

word announce_officer_captured(void) {
    phi_ret_b3d1 = is_province_flag_set(recruit_target_prov);    // $B39F
    if (phi_ret_b3d1) {    // $B39F
    draw_banner2();    // $B3A2
    draw_fmt(0xBDF0, draw_entity_name(cmd_target_officer, 0));    // $B3B1
    draw_fmt(*(word*)(((vm_rng_mod(2) << 1) + 0xBDAA)), draw_entity_name(active_lord, 0));    // $B3CA
    phi_ret_b3d1 = sfx_confirm();    // $B3CE
    }
L_B3D1:
    return phi_ret_b3d1;    // $B3D1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B3D2
// $B3D2 apply_capture_loyalty
// (body @ $B3D7)

word apply_capture_loyalty(void) {
    announce_officer_captured();    // $B3D7
    return sub_byte_floored((cmd_target_officer + 8), (wait_for_button_x6_d183(8) + 3));    // $B3EA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B3EB
// $B3EB apply_defect_result
// (body @ $B3F0)

word apply_defect_result(void) {
    sub_byte_floored((cmd_target_officer + 8), (wait_for_button_x6_d183(8) + 3));    // $B3FC
    *(byte*)((cmd_target_officer + 3)) = (*(byte*)((cmd_target_officer + 3)) & 15);    // $B409
    *(byte*)((cmd_target_officer + 3)) = (*(byte*)((cmd_target_officer + 3)) | 64);    // $B414
    return *(byte*)((cmd_target_officer + 3));    // $B415
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B416
// $B416 apply_recruit_join
// (body @ $B41B)

word apply_recruit_join(void) {
    sub_byte_floored((cmd_target_officer + 8), (wait_for_button_x6_d183(16) + 5));    // $B428
    *(byte*)((cmd_target_officer + 2)) = (*(byte*)((cmd_target_officer + 2)) | 8);    // $B435
    return *(byte*)((cmd_target_officer + 2));    // $B436
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B437
// $B437 absorb_eliminated_officers
// (body @ $B43C)

word absorb_eliminated_officers(void) {
    local11 = get_province_owner(cmd_target);    // $B443
    adjust_affinity(local11, diplo_target_ruler, 50);    // $B44A
    *(byte*)((local11 + 9)) = record_to_ruler_index(diplo_target_ruler);    // $B458
    phi_val_b467 = (local11 + 2);    // $B45B
    while (local10) {    // $B467
        *(byte*)((local10 + 19)) = 255;    // $B465
        phi_val_b467 = local10;    // $B466
        local10 = *(word*)(phi_val_b467);    // $B468
    }
    return local10;    // $B46D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B46E
// $B46E calc_market_yield
// (body @ $B473)

word calc_market_yield(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((active_record + 21)) < (unsigned)100)))) return 0;    // $B47C
    *(byte*)(fp - 1) = ((unsigned)(*(byte*)((*(word*)((active_record + 2)) + 6)) + *(byte*)((arg1 + 6))) >> 1);    // $B490
    return mul_div(*(byte*)(fp - 1), isqrt((arg2 * 100)), (isqrt(*(word*)((active_record + 12))) * (difficulty + 7)));    // $B4B7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B4B8
// $B4B8 pick_random_province_officer
// (body @ $B4BD)

word pick_random_province_officer(word arg1) {
    local11 = count_rice_officers(arg1);    // $B4C2
    local10 = wait_for_button_x6_d183(local11);    // $B4C8
    local9 = 0;    // $B4CA
    phi_val_b4d5 = (arg1 + 6);    // $B4CD
    while ((local9 != local10)) {    // $B4D5
        local9 = (local9 + 1);    // $B4D2
        phi_val_b4d5 = local8;    // $B4D4
        local8 = *(word*)(phi_val_b4d5);    // $B4D6
    }
    return local8;    // $B4DE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B4DF
// $B4DF calc_market_sell_amount
// (body @ $B4E4)

word calc_market_sell_amount(void) {
    local11 = province_total_troops(active_record);    // $B4EB
    if ((!((((unsigned)*(word*)((active_record + 12)) > (unsigned)0x01F4) || ((unsigned)*(word*)((active_record + 12)) <= (unsigned)local11))))) return 0;    // $B4FF
    local10 = min16((*(word*)((active_record + 12)) - 500), (((unsigned)(*(word*)((active_record + 12)) + local11) >> 1) - local11));    // $B51D
    local11 = (((unsigned)*(word*)((active_record + 10)) > (unsigned)0x0BB8) ? 0x0BB8 : *(word*)((active_record + 10)));    // $B535
    return min16(local10, min16(sum_troop_deficit(), min16(((unsigned)*(word*)((active_record + 8)) / (unsigned)10), local11)));    // $B552
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B553
// $B553 apply_conscription
// (body @ $B558)

word apply_conscription(word arg1) {
    *(byte*)(fp - 1) = 0;    // $B559
    *(byte*)&local11 = calc_conscript_amount(arg1);    // $B561
    phi_val_b592 = (active_record + 2);    // $B568
    while (arg1) {    // $B592
        *(byte*)(fp - 3) = *(byte*)((arg1 + 16));    // $B56F
        add_byte_capped((arg1 + 16), *(byte*)&local11, 100);    // $B57C
        if (((unsigned)*(byte*)((arg1 + 16)) > (unsigned)*(byte*)(fp - 3))) {    // $B58A
        *(byte*)(fp - 1) = 1;    // $B58E
        }
L_B591:
        phi_val_b592 = arg1;    // $B591
        arg1 = *(word*)(phi_val_b592);    // $B593
    }
    return *(byte*)(fp - 1);    // $B59B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B59C
// $B59C apply_market_sale
// (body @ $B5A1)

word apply_market_sale(word arg1) {
    *(byte*)((active_record + 21)) = mul_div(*(byte*)((active_record + 21)), (*(word*)((active_record + 12)) - arg1), *(word*)((active_record + 12)));    // $B5C0
    sub_byte_floored((active_record + 21), vm_rng_mod(((unsigned)arg1 / (unsigned)50)));    // $B5D1
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - (arg1 * 10));    // $B5E1
    *(word*)((active_record + 10)) = (*(word*)((active_record + 10)) - arg1);    // $B5EB
    *(word*)((active_record + 12)) = (*(word*)((active_record + 12)) - arg1);    // $B5F5
    return *(word*)((active_record + 12));    // $B5F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B5F7
// $B5F7 apply_battle_casualties_one
// (body @ $B5FC)

word apply_battle_casualties_one(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)&local11 = scale_pct((((unsigned)arg1->troops / (unsigned)100) + 1), (vm_rng_mod(31) + 85));    // $B611
    *(byte*)(fp - 1) = (((unsigned)mul_div(*(byte*)&local11, arg2, arg3) / (unsigned)(vm_rng_mod(3) + 3)) + *(byte*)&arg4);    // $B62D
    local10 = min16(((*(byte*)(fp - 1) * 100) + vm_rng_mod(100)), arg1->troops);    // $B648
    arg1->field_14 = (arg1->field_14 - scale_pct(local10, calc_loyalty_pct(arg1)));    // $B65B
    sub_word_floored((arg1 + 12), local10);    // $B660
    phi_ret_b671 = arg1->troops;    // $B667
    if (phi_ret_b671) goto L_B671;    // $B667
    *(byte*)((arg1 + 16)) = 100;    // $B670
    phi_ret_b671 = 100;    // $B670
L_B671:
    return phi_ret_b671;    // $B671
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B672
// $B672 apply_battle_casualties_all
// (body @ $B677)

word apply_battle_casualties_all(word arg1, word arg2) {
    local9 = (arg2 * arg2);    // $B67A
    local10 = (arg1 * arg1);    // $B67F
    local8 = ((arg1 * arg1) + (arg2 * arg2));    // $B682
    *(byte*)(fp - 9) = (((unsigned)arg2 / (unsigned)(arg1 * 3)) + 1);    // $B68B
    *(byte*)&local7 = (((unsigned)arg1 / (unsigned)(arg2 * 3)) + 1);    // $B696
    local6 = 0x7BF5;    // $B69C
    phi_val_b6ae = (local6 + 4);    // $B69F
    while (local11) {    // $B6AE
        apply_battle_casualties_one(local11, local9, local8, *(byte*)(fp - 9));    // $B6A9
        phi_val_b6ae = local11;    // $B6AD
        local11 = *(word*)(phi_val_b6ae);    // $B6AF
    }
    local6 = (local6 + 9);    // $B6B6
    phi_val_b6c8 = (local6 + 4);    // $B6B9
    while (local11) {    // $B6C8
        apply_battle_casualties_one(local11, local9, local8, *(byte*)(fp - 9));    // $B6C3
        phi_val_b6c8 = local11;    // $B6C7
        local11 = *(word*)(phi_val_b6c8);    // $B6C9
    }
    local6 = (local6 + 9);    // $B6D0
    phi_val_b6e2 = (local6 + 4);    // $B6D3
    while (local11) {    // $B6E2
        apply_battle_casualties_one(local11, local10, local8, *(byte*)&local7);    // $B6DD
        phi_val_b6e2 = local11;    // $B6E1
        local11 = *(word*)(phi_val_b6e2);    // $B6E3
    }
    local6 = (local6 + 9);    // $B6EA
    phi_val_b6fc = (local6 + 4);    // $B6ED
    while (local11) {    // $B6FC
        apply_battle_casualties_one(local11, local10, local8, *(byte*)&local7);    // $B6F7
        phi_val_b6fc = local11;    // $B6FB
        local11 = *(word*)(phi_val_b6fc);    // $B6FD
    }
    return local11;    // $B702
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B703
// $B703 setup_battle_troop_counts
// (body @ $B708)

word setup_battle_troop_counts(word arg1) {
    // ext_op ext_store_a_at_pop
    sum_side_troops((*(byte*)&arg1 << 1));    // $B714
    if (*(byte*)&arg1) goto L_B73F;    // $B71F
    // ext_op ext_swap_ab
    // ext_op ext_pop_to_a
    // ext_op ext_add32
    // ext_op ext_store_a_at_pop
L_B73F:
    // ext_op ext_pop_to_a
    // ext_op ext_mod32
    // ext_op ext_add32
    // ext_op ext_store_a_at_pop
    sum_list_troops(*(word*)((retreat_prov + 2)));    // $B72F
    // ext_op ext_store_a_indirect
    // ext_op ext_store_a_frame
    // ext_op ext_pop_to_a
    // ext_op ext_load_b_frame
    // ext_op ext_cmp_le32
    if ((((*(byte*)&arg1 << 1) << 1) + 0x7C1D)) {    // $B76C
    // ext_op ext_store_a_indirect
    // ext_op ext_store_a_at_pop
    }
L_B77E:
    // ext_op ext_pop_cmp
    // ext_op ext_load_b_frame
    // ext_op ext_store_a_indirect
    // ext_op ext_sub32
    // ext_op ext_store_a_at_b
    // ext_op ext_eq32
    return (((*(byte*)&arg1 << 1) << 1) + 0x7C1D);    // $B79C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B79D
// $B79D find_drafted_officer
// (body @ $B7A2)

word find_drafted_officer(void) {
    *(byte*)(fp - 3) = record_to_ruler_index(active_ruler);    // $B7A9
    phi_val_b7d2 = (cmd_target + 2);    // $B7B0
    while (local11) {    // $B7D2
        if (!((*(byte*)((local11 + 2)) & 2))) goto L_B7D1;    // $B7B8
        if (!((*(byte*)((local11 + 10)) == *(byte*)(fp - 3)))) goto L_B7D1;    // $B7C4
        if (!(*(byte*)((local11 + 2)) & 4)) return local11;    // $B7CC
        phi_val_b7d2 = local11;    // $B7D1
        local11 = *(word*)(phi_val_b7d2);    // $B7D3
    }
    return 0;    // $B7D9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B7DA
// $B7DA ai_return_drafted_officers
// (body @ $B7DF)

word ai_return_drafted_officers(void) {
    cmd_target = 0x73F4;    // $B7E2
    *(byte*)(fp - 1) = 0;    // $B7E6
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $B811
        if (is_field15_set(cmd_target)) goto L_B7FF;    // $B7F3
        cmd_target_officer = find_drafted_officer();    // $B7F9
        if (find_drafted_officer()) break;    // $B7FC
L_B7FF:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B803
        cmd_target = (cmd_target + 25);    // $B80C
    }
L_B81A:
    if (!(cmd_target_officer)) return 0;    // $B81D
    cmd_type = 8;    // $B823
    cmd_officer = ai_officer;    // $B829
    if ((*(byte*)((cmd_target_officer + 2)) & 2)) {    // $B833
    if (!((*(byte*)((cmd_target_officer + 10)) == record_to_ruler_index(active_ruler)))) goto L_B84C;    // $B845
    phi_val_b84d = 0;    // $B849
    } else {
    phi_val_b84d = 1;    // $B84C
    }
L_B84D:
    cmd_result = phi_val_b84d;    // $B84D
    run_command_march();    // $B850
    if (((unsigned)ai_cmd_result <= (unsigned)1)) {    // $B858
    if (cmd_result) {    // $B85E
    *(byte*)((cmd_target_officer + 2)) = (*(byte*)((cmd_target_officer + 2)) & 253);    // $B86C
    }
    }
L_B86D:
    if (!(!(is_province_independent()))) return 1;    // $B870
    return sub_9DA0();    // $B878
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B879
// $B879 ai_try_recruit_officer
// (body @ $B87E)

word ai_try_recruit_officer(void) {
    cmd_target_officer = ai_find_search_target();    // $B881
    if (ai_find_search_target()) goto L_B889;    // $B884
    return 0;    // $B888
L_B889:
    if (!(is_list_head(ai_officer))) goto L_B8A4;    // $B890
    if (!(roll_percent(*(byte*)((ai_officer + 5))))) goto L_B8A4;    // $B89D
    goto L_B8E3;    // $B8A1
L_B8A4:
    if (!(*(byte*)((active_record + 23)))) goto L_B8BE;    // $B8AA
    if (!(roll_percent(*(byte*)((cmd_target_officer + 5))))) goto L_B8BE;    // $B8B7
    goto L_B8E3;    // $B8BB
L_B8BE:
    if (!(((unsigned)*(word*)((active_record + 8)) > (unsigned)0x01F4))) goto L_B8E2;    // $B8C7
    if (!(roll_percent(10))) goto L_B8E2;    // $B8CF
    *(byte*)(fp - 3) = 2;    // $B8D3
    develop_town_amt = 100;    // $B8D8
    develop_flood_amt = 0;    // $B8DC
    goto L_B8E6;    // $B8DF
L_B8E2:
L_B8E3:
    *(byte*)(fp - 3) = 3;    // $B8E3
L_B8E6:
    *(byte*)&local10 = roll_percent(score_officer_loyalty(cmd_target_officer, ai_officer, *(byte*)(fp - 3)));    // $B8F9
    if (!(*(word*)((active_ruler + 4)))) goto L_B915;    // $B901
    if (*(byte*)&local10) goto L_B915;    // $B907
    if (!(roll_percent(80))) goto L_B915;    // $B910
    return 0;    // $B914
L_B915:
    mark_acted(ai_officer);    // $B918
    cmd_type = 10;    // $B91D
    cmd_officer = ai_officer;    // $B923
    reward_type = *(byte*)(fp - 3);    // $B929
    cmd_result = (*(byte*)&local10 ? 0 : 1);    // $B937
    local11 = get_officer_liege(cmd_target_officer);    // $B941
    run_command_march();    // $B942
    if ((ai_cmd_result == 3)) goto L_B9DC;    // $B94A
    if ((ai_cmd_result == 2)) goto L_B97C;    // $B952
    if ((reward_type != 1)) goto L_B969;    // $B95A
    *(byte*)((active_record + 23)) = (*(byte*)((active_record + 23)) - 1);    // $B965
    goto L_B97C;    // $B966
L_B969:
    if ((reward_type != 2)) goto L_B97C;    // $B96E
    *(word*)((active_record + 8)) = (*(word*)((active_record + 8)) - 100);    // $B97B
L_B97C:
    if (!(((unsigned)ai_cmd_result < (unsigned)2))) goto L_B9DC;    // $B981
    if (cmd_result) goto L_B9DC;    // $B987
    draw_banner2();    // $B98A
    draw_fmt(*(word*)((((is_province_flag_set(local11) ? 0 : 1) << 1) + 0xBDF5)), draw_entity_name(*(word*)(local11), 0));    // $B9AA
    read_button_p0(draw_entity_name(cmd_target_officer, 0));    // $B9B7
    draw_fmt(msg_has_joined, draw_entity_name(active_lord, 0));    // $B9C7
    if (!(is_province_flag_set(local11))) goto L_B9D9;    // $B9D0
    sfx_confirm();    // $B9D3
    goto L_B9DC;    // $B9D6
L_B9D9:
L_B9DC:
    sfx_cancel();    // $B9D9
    if (!(is_province_independent())) goto L_B9E4;    // $B9DF
    return 1;    // $B9E3
L_B9E4:
    return sub_9DA0();    // $B9E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $B9E8
// $B9E8 draw_recruit_result
// (body @ $B9ED)

word draw_recruit_result(void) {
    switch (ai_cmd_result) {    // $B9F0
        case 0: goto L_BA01;    // $B9F0
        case 2: goto L_BA12;    // $B9F0
        case 3: goto L_BAD9;    // $B9F0
        default: goto L_BAE0;    // $B9F0
    }    // $B9F0
L_BA01:
    strcpy(0x7D7A, 0xBE33);    // $BA07
    draw_ruler_portrait_once();    // $BA0B
    phi_ret_ba11 = sfx_cancel();    // $BA0E
L_BA11:
    return phi_ret_ba11;    // $BA11
L_BA12:
    strcpy(0x7D7A, 0xBE54);    // $BA18
    if (is_d8ba_zero(target_prov_idx)) {    // $BA23
    phi_bac9_0 = 0xBE83;    // $BA29
    } else {
    if (!(same_d8ba(active_record, target_prov_idx))) goto L_BABA;    // $BA36
    if ((target_prov_idx != cmd_target)) goto L_BAB4;    // $BA40
    add_word_capped(0x7C1B, develop_town_amt, 0x7530);    // $BA4C
    // ext_op clear_a_high16
    // ext_op umul32
    // ext_op ext_swap_ab
    // ext_op ext_pop_cmp2
    local1 = develop_flood_amt;    // $BA61
    // ext_op ext_add32
    // ext_op ext_pop_cmp_tail
    local1 = (develop_flood_amt + 12);    // $BA67
    // ext_op ext_pop_cmp2
    local1 = ((develop_flood_amt + 12) + 12);    // $BA6B
    // ext_op ext_cmp_le32
    if (!((((develop_flood_amt + 12) + 12) + 12))) goto L_BA82;    // $BA75
    // ext_op ext_pop_cmp_tail
    local1 = 0x002DC6C0;    // $BA80
L_BA82:
    local11 = work_record;    // $BA85
    work_record = cmd_target;    // $BA89
    call_in_bank(2, 240, 0xAE78, 1);    // $BA94
    work_record = local11;    // $BA99
    phi_bac9_0 = 0xBE94;    // $BAB1
    strcat(0x7D7A, draw_entity_name(*(word*)(conquest_target_prov), 0));    // $BAAA
    goto L_BAC9;    // $BAB1
L_BAB4:
    phi_bac9_0 = 0xBE9B;    // $BAB7
    goto L_BAC9;    // $BAB7
L_BABA:
    phi_bac9_0 = draw_entity_name(*(word*)(get_province_owner(target_prov_idx)), 0);    // $BAC8
    }
L_BAC9:
    strcat(0x7D7A, phi_bac9_0);    // $BACC
    draw_ruler_portrait_once();    // $BAD0
    phi_ret_ba11 = sfx_confirm();    // $BAD6
    goto L_BA11;    // $BAD6
L_BAD9:
L_BAE0:
    apply_develop_gain(active_record);    // $BADC
    phi_ret_ba11 = draw_attack_result();    // $BAE3
    goto L_BA11;    // $BAE3
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $BAE6
// $BAE6 prompt_develop_amounts
// (body @ $BAEB)

word prompt_develop_amounts(word arg1, word arg2) {
    develop_town_amt = 0;    // $BAEC
    develop_flood_amt = 0;    // $BAF0
    if (is_field15_set(arg1)) {    // $BAF8
    load_officer_to_workbuf(arg1);    // $BB03
    local11 = min16(*(word*)((active_record + 8)), ((0x7530 - arg1->gold) - battle_troop_counts));    // $BB1F
    // ext_op ext_pop_cmp2
    // ext_op sdiv32
    // ext_op ext_noop
    phi_val_bb53 = min16(*(word*)((active_record + 10)), ((0x7530 - arg1->rice) - (min16(*(word*)((active_record + 8)), ((0x7530 - arg1->gold) - battle_troop_counts)) + 12)));    // $BB45
    } else {
    local11 = calc_town_dev_cap(arg1);    // $BB4D
    phi_val_bb53 = calc_flood_dev_cap(arg1);    // $BB4F
    }
L_BB53:
    local10 = phi_val_bb53;    // $BB53
    draw_banner2();    // $BB54
    if (!(((unsigned)local11 > (unsigned)0))) goto L_BB74;    // $BB5A
    develop_town_amt = set_cursor_clamped_cbe0(msg_take_how_much_gold, 0, local11);    // $BB66
    if (((develop_town_amt == 1))) return 0;    // $BB6F
    draw_banner2();    // $BB74
    if (!(((unsigned)local10 > (unsigned)0))) goto L_BB94;    // $BB7A
    develop_flood_amt = set_cursor_clamped_cbe0(msg_take_how_much_rice, 0, local10);    // $BB86
    if (((develop_flood_amt == 1))) return 0;    // $BB8F
    return 1;    // $BB95
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank03.asm sub $BB96
// $BB96 setup_march_staging
// (body @ $BB9B)

word setup_march_staging(void) {
    coop_side = 1;    // $BB9C
    if (!(!(is_field15_set(work_record)))) return check_march_capacity();    // $BBA6
    mem_7D50 = 0;    // $BBB6
    memset(battle_side_records, 36, 0);    // $BBBF
    memset(battle_troop_counts, 71, 0);    // $BBC9
    return 5;    // $BBCE
}
