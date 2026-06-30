// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8003
// $8003 battle_dispatch_cmd
// (body @ $8008)

word battle_dispatch_cmd(word arg1, word arg2) {
    battle_phase = *(byte*)&arg2;    // $800B
    return vm_syscall(2, 2, *(byte*)&arg1);    // $8018
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8019
// $8019 cell_blocks_unit
// (body @ $801E)

word cell_blocks_unit(word arg1, word arg2, word arg3) {
    return ((*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7E90)) != (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1)) || (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 47));    // $8058
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8059
// $8059 set_cell_flag
// (body @ $805E)

word set_cell_flag(word arg1, word arg2, word arg3) {
    if (((*(byte*)&arg3 & 1) == 1)) {    // $8065
    if (!((*(byte*)&arg3 == 1))) goto L_807E;    // $806D
    if (!(((mem_7F5E & 1) == 1))) goto L_808A;    // $8077
    goto L_808D;    // $807B
L_807E:
    if (((unsigned)mem_7F5E > (unsigned)1)) {    // $8083
    } else {
    }
L_808D:
    *(byte*)&arg3 = *(byte*)&arg3;    // $808D
L_8090:
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) | (1 << *(byte*)&arg3));    // $80AB
    return *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4));    // $80AC
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $80AD
// $80AD register_unit_attack
// (body @ $80B2)

word register_unit_attack(word arg1) {
    if (((unsigned)*(byte*)((battle_active_unit + 17)) < (unsigned)6)) {    // $80BA
    *(byte*)((battle_active_unit + 17)) = (*(byte*)((battle_active_unit + 17)) + 1);    // $80C7
    }
L_80C8:
    if (*(byte*)&arg1) {    // $80CB
    open_window((*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + 3), (*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + 5), 2);    // $80EE
    draw_fmt(msg_mobili_ty_now, *(byte*)((battle_active_unit + 17)));    // $80FC
    wait_blink(1);    // $8101
    close_window();    // $810C
    }
L_811B:
    close_window();    // $8117
    mem_7D1D = 1;    // $811C
    return 1;    // $811F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8120
// $8120 unit_command_menu
// (body @ $8125)

word unit_command_menu(word arg1) {
    while (arg1) {    // $81EF
        battle_active_unit = arg1;    // $8129
        menu_state = *(word*)(arg1);    // $812E
        sub_99AF(arg1);    // $8132
        battle_cursor_col = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $813C
        battle_cursor_row = (*(byte*)((arg1 + 18)) & 15);    // $8145
        call_in_bank(2, 238, 0xAC49);    // $814F
        call_in_bank(2, 238, 0xAC89, arg1);    // $815B
        call_in_bank(2, 238, 0xB014, 1);    // $8167
        local11 = menu_grid_select_in_window(0x9A95, 6, 0, 0, 0, 1, 6, 1);    // $8179
        switch (local11) {    // $817B
            case 65535: goto L_8192;    // $817B
            case 0: goto L_81EF;    // $817B
            case 1: goto L_81A9;    // $817B
            case 2: goto L_81A9;    // $817B
            case 3: goto L_81A9;    // $817B
            case 4: goto L_81A9;    // $817B
            case 5: goto L_81A9;    // $817B
            case 6: goto L_819B;    // $817B
            default: goto L_81EF;    // $817B
        }    // $817B
L_8192:
        phi_81ea_0 = 238;    // $8198
        phi_81ea_1 = 0xB0AB;    // $8198
        goto L_81EA;    // $8198
L_819B:
        register_unit_attack(1);    // $819C
        arg1 = menu_state;    // $81A3
        goto L_81C0;    // $81A4
L_81A7:
        return 1;    // $81A8
L_81A9:
        local11 = (local11 - 1);    // $81AB
L_81C0:
        battle_dispatch_cmd(*(byte*)(((local11 << 1) + 0x9A89)), *(byte*)(((local11 << 1) + 0x9A8A)));    // $81BC
        call_in_bank(2, 238, 0xB014, 0);    // $81C8
        if (!(mem_7D1D)) goto L_81E0;    // $81CF
        if (post_command_check()) goto L_81A7;    // $81D5
        arg1 = menu_state;    // $81DB
        mem_7D1D = 0;    // $81DD
L_81E0:
        if (arg1) continue;    // $81E1
        phi_81ea_0 = 224;    // $81E7
        phi_81ea_1 = 0xABFD;    // $81E7
L_81EA:
        call_in_bank(2, phi_81ea_0, phi_81ea_1);    // $81EB
    }
    return 0;    // $81F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $81F5
// $81F5 is_field16_bit4
// (body @ $81FA)

word is_field16_bit4(word arg1) {
    return (*(byte*)((arg1 + 16)) & 16);    // $8201
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8202
// $8202 run_battle_ai_units
// (body @ $8207)

word run_battle_ai_units(void) {
    local11 = 0x7BF5;    // $820A
    goto L_8294;    // $820B
L_820E:
    call_in_bank(2, 238, 0xBA88);    // $8215
    *(byte*)(fp - 5) = 0;    // $821A
    local10 = local11;    // $821E
    goto L_826C;    // $821F
L_8222:
    if (!(is_unit_town_active(local10))) goto L_823E;    // $8227
    if (*(byte*)((local10 + 8))) goto L_823E;    // $822D
    if (!(unit_command_menu(*(word*)((local10 + 4))))) goto L_825F;    // $8238
    goto L_8274;    // $823B
L_823E:
    mem_7F33 = *(byte*)(fp - 5);    // $8241
    vm_syscall(2, 2, 233);    // $8249
    call_in_bank(2, 238, 0xB014, 0);    // $8255
    if (mem_7F34) goto L_8274;    // $825C
L_825F:
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $8263
    local10 = (local10 + 9);    // $8269
L_826C:
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)4)) goto L_8222;    // $8271
L_8274:
    if ((mem_7D0B == 255)) {    // $827B
    }
L_8281:
    run_battle_daily_events();    // $827E
    if (((mem_7D0B != 255))) return 0;    // $8288
    ai_battle_target = (ai_battle_target + 1);    // $8291
L_8294:
    if (((unsigned)ai_battle_target < (unsigned)31)) goto L_820E;    // $829A
    return 1;    // $829E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $829F
// $829F run_battle_side_turn
// (body @ $82A4)

word run_battle_side_turn(void) {
    read_button_p0(0x9A9E);    // $82A7
    vm_syscall(5, 0x9A96);    // $82AF
    call_in_bank(2, 238, 0xBB0F);    // $82BA
    mem_7D08 = 255;    // $82C1
    battle_dispatch_cmd(236, 0);    // $82C8
    if (is_field16_bit4(work_record)) goto L_82DE;    // $82D3
L_82DE:
    battle_dispatch_cmd(235, 3);    // $82DA
    if ((mem_7D0B == 255)) {    // $82E5
    if (!(run_battle_ai_units())) goto L_82F5;    // $82EB
    phi_82f9_0 = 234;    // $82F2
    phi_82f9_1 = 2;    // $82F2
    } else {
    phi_82f9_0 = 235;    // $82F6
    phi_82f9_1 = 2;    // $82F6
    }
L_82F9:
    battle_dispatch_cmd(phi_82f9_0, phi_82f9_1);    // $82F9
    call_in_bank(2, 238, 0xB8E8);    // $8304
    return close_window();    // $8313
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8314
// $8314 unit_take_casualty
// (body @ $8319)

word unit_take_casualty(word arg1, word arg2) {
    if (((unsigned)arg1->troops < (unsigned)100)) {    // $831F
    if (mem_7F63) {    // $8325
    mem_7F62 = 1;    // $8329
    mem_7F63 = 0;    // $832D
    }
L_8330:
    unit_flee_battle(arg1);    // $8331
    return 1;    // $8336
    }
L_8337:
    *(byte*)(fp - 1) = (*(byte*)&arg2 ? 5 : 30);    // $8343
    *(word*)(fp - 3) = vm_rng_mod(scale_pct(arg1->troops, *(byte*)(fp - 1)));    // $8357
    reduce_unit_troops(arg1, scale_pct(*(word*)(fp - 3), calc_loyalty_pct(arg1)));    // $8367
    arg1->troops = (arg1->troops - *(word*)(fp - 3));    // $8373
    call_in_bank(2, 238, 0xADB2, arg1);    // $837C
    return 0;    // $8381
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8382
// $8382 resolve_melee_attack
// (body @ $8387)

word resolve_melee_attack(word arg1, word arg2, word arg3, word arg4) {
    close_window();    // $838E
    animate_attack_focus(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg4);    // $83A2
    local11 = sub_9857(*(byte*)&arg1, *(byte*)&arg2);    // $83B2
    local10 = sub_9857(*(byte*)&arg3, *(byte*)&arg4);    // $83BF
    if (is_unit_active(local10)) {    // $83C5
    if (is_unit_active(local11)) goto L_83D6;    // $83CD
    phi_val_83d7 = difficulty;    // $83D3
    } else {
    phi_val_83d7 = 1;    // $83D6
    }
L_83D7:
    local5 = phi_val_83d7;    // $83D7
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 127);    // $83ED
    *(byte*)(fp - 15) = *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7D58));    // $83FE
    local9 = unit_combat_rating(local11);    // $8406
    local8 = unit_combat_rating(local10);    // $840C
    if (((unsigned)*(byte*)((local11 + 4)) > (unsigned)89)) {    // $8413
    phi_val_8429 = 0;    // $8417
    } else {
    phi_val_8429 = ((-calc_melee_damage(local9, local8, *(byte*)(fp - 15), local5, local10)) * 3);    // $8428
    }
L_8429:
    local7 = phi_val_8429;    // $8429
    local6 = scale_pct(min16(*(word*)((local11 + 12)), local7), calc_loyalty_pct(local11));    // $843E
    reduce_unit_troops(local11, local6);    // $8441
    if (((unsigned)*(word*)((local11 + 12)) < (unsigned)local7)) {    // $844A
    battle_action_type = 1;    // $844E
    eliminate_unit(local11, local10, 1, 0);    // $8455
    announce_unit_result(local11, local10, 0);    // $845C
    return 1;    // $8461
    }
L_8462:
    *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) - local7);    // $8469
    call_in_bank(2, 238, 0xADB2, local11);    // $8472
    return 0;    // $8477
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8478
// $8478 attack_adjacent_enemy
// (body @ $847D)

word attack_adjacent_enemy(word arg1, word arg2, word arg3, word arg4) {
    while (((unsigned)*(byte*)(fp - 5) < (unsigned)3)) {    // $84F8
        *(byte*)&local9 = *(byte*)((((*(byte*)&arg1 * 3) + *(byte*)(fp - 5)) + 0x9AA2));    // $8491
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $8497
        *(byte*)&local10 = *(byte*)&arg3;    // $849D
        if (sub_95FF((fp - 3), &local10, *(byte*)&local9)) {    // $84B0
        if (is_valid_move_cell(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 3), *(byte*)&local10)) {    // $84C7
        local11 = sub_9857(*(byte*)(fp - 3), *(byte*)&local10);    // $84D6
        if ((local11 != arg4)) {    // $84DA
        if (resolve_melee_attack(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 3), *(byte*)&local10)) break;    // $84F1
        }
        }
        }
L_84F4:
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $84F8
    }
L_8503:
    return ((unsigned)*(byte*)(fp - 5) < (unsigned)3);    // $8503
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8504
// $8504 post_command_check
// (body @ $8509)

word post_command_check(void) {
    if ((mem_7D0B != 255)) goto L_852E;    // $8510
    check_unit_auto_retreat(battle_active_unit);    // $8516
    if (!(call_in_bank(2, 238, 0xB5F5))) goto L_852E;    // $8525
L_852E:
    set_battle_result(1, 3);    // $852A
    return (mem_7D0B != 255);    // $8535
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8536
// $8536 spread_fire
// (body @ $853B)

word spread_fire(word arg1, word arg2, word arg3) {
    phi_val_8606 = (((*(byte*)&arg3 << 1) << 1) + 0x9AB4);    // $8544
    while (*(byte*)(local11)) {    // $8606
        *(byte*)(fp - 5) = *(byte*)&arg1;    // $854A
        *(byte*)&local9 = *(byte*)&arg2;    // $8550
        if (sub_95FF((fp - 5), &local9, (*(byte*)(local11) - 1))) {    // $8563
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 32)) goto L_8604;    // $8579
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58)) == 6)) goto L_8604;    // $858E
        *(byte*)(fp - 3) = *(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58));    // $85A1
        *(byte*)&local10 = terrain_attack_base(*(byte*)(fp - 3));    // $85AC
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 15)) {    // $85C1
        *(byte*)&local10 = calc_attack_strength(*(byte*)&local10, *(byte*)(fp - 5), *(byte*)&local9);    // $85D4
        }
L_85D7:
        if ((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)&local10) ? 1 : 0)) {    // $85EB
        *(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) | 64);    // $8603
        }
        }
L_8604:
        phi_val_8606 = (local11 + 1);    // $8605
        local11 = phi_val_8606;    // $8606
    }
    return *(byte*)(local11);    // $860C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $860D
// $860D process_fire_phase
// (body @ $8612)

word process_fire_phase(void) {
    goto L_86CC;    // $8613
L_8616:
    goto L_86BD;    // $8617
L_861A:
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32)) {    // $862D
    call_in_bank(2, 238, 0xB60D, *(byte*)(fp - 1), *(byte*)&local11);    // $863F
    } else {
    if (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 64))) goto L_86B9;    // $8659
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) | 32);    // $8671
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 191);    // $8688
    call_in_bank(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $8698
    local10 = sub_9857(*(byte*)(fp - 1), *(byte*)&local11);    // $86A8
    if (!(local10)) goto L_86B9;    // $86AA
    }
L_86B9:
    call_in_bank(2, 238, 0xADB2, local10);    // $86B5
L_86BD:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $86BD
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)13)) goto L_861A;    // $86C5
L_86CC:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $86CC
    if (((unsigned)*(byte*)&local11 < (unsigned)12)) goto L_8616;    // $86D4
    return ((unsigned)*(byte*)&local11 < (unsigned)12);    // $86D7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $86D8
// $86D8 process_battle_hazards
// (body @ $86DD)

word process_battle_hazards(void) {
    if ((hazard_param_a == 3)) {    // $86E2
    phi_ret_8760 = call_in_bank(2, 238, 0xB65B);    // $86F0
    } else {
    goto L_8752;    // $86F4
L_86F7:
    goto L_8743;    // $86F8
L_86FB:
    if (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32))) goto L_873F;    // $870E
    if ((hazard_param_b != 6)) goto L_872F;    // $8716
    call_in_bank(2, 238, 0xB60D, *(byte*)(fp - 1), *(byte*)&local11);    // $8728
    goto L_873F;    // $872C
L_872F:
L_873F:
    spread_fire(*(byte*)(fp - 1), *(byte*)&local11, hazard_param_b);    // $873B
L_8743:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8743
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)13)) goto L_86FB;    // $874B
L_8752:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8752
    if (((unsigned)*(byte*)&local11 < (unsigned)12)) goto L_86F7;    // $875A
    phi_ret_8760 = process_fire_phase();    // $875D
    }
L_8760:
    return phi_ret_8760;    // $8760
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8761
// $8761 unit_flee_battle
// (body @ $8766)

word unit_flee_battle(word arg1) {
    mem_7F62 = 1;    // $8767
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, arg1);    // $8776
    *(word*)(fp - 3) = *(word*)(((((*(byte*)(fp - 1) & 3) ? 2 : 0) * 9) + 0x7BF9));    // $878D
    *(word*)(fp - 5) = arg1->field_19;    // $8793
    eliminate_unit(arg1, *(word*)(fp - 3), 1, 1);    // $879A
    arg1->field_19 = *(word*)(fp - 5);    // $87A4
    mem_7C98 = *(word*)(fp - 5);    // $87A7
    call_in_bank(2, 244, 0xA5AA);    // $87B1
    draw_fmt(0x9ACC, draw_entity_name(arg1, 1));    // $87BF
    read_button_p0(msg_burned_to_death);    // $87C6
    battle_wait_blink();    // $87CA
    arg1->field_19 = -1;    // $87D3
    return close_window();    // $87DF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $87E0
// $87E0 check_unit_auto_retreat
// (body @ $87E5)

word check_unit_auto_retreat(word arg1) {
    if (!(arg1)) return arg1;    // $87E6
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $87F0
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $87F9
    phi_ret_882c = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32);    // $880F
    if (phi_ret_882c) {    // $880F
    if ((arg1 == ai_path_cursor)) {    // $8817
    }
L_8826:
    call_in_bank(2, 238, 0xB6F4, 1);    // $8822
    phi_ret_882c = unit_take_casualty(arg1, 0);    // $8828
    }
L_882C:
    return phi_ret_882c;    // $882C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $882D
// $882D scan_side_for_desertion
// (body @ $8832)

word scan_side_for_desertion(word arg1) {
    local11 = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $883B
    if (!((((*(byte*)&arg1 & 1) == 1) || !(*(word*)((local11 + 4)))))) goto L_884D;    // $8849
    return *(word*)((local11 + 4));    // $884C
L_884D:
    phi_val_88b9 = *(word*)(*(word*)((local11 + 4)));    // $8851
    goto L_88B9;    // $8851
L_8854:
    local9 = *(word*)(local10);    // $8856
    if ((*(byte*)((local10 + 2)) & 4)) goto L_88B8;    // $885C
    if ((*(byte*)((local10 + 3)) & 240)) goto L_88B8;    // $8866
    if (((unsigned)*(byte*)((local10 + 8)) > (unsigned)49)) goto L_88B8;    // $886F
    if (!(call_in_bank(2, 238, 0xB957, local10))) goto L_88B8;    // $887E
    call_in_bank(2, 244, 0xA5AA);    // $8888
    unit_defect(local10);    // $888D
L_88B8:
    set_unit_target_province(local10, ((unsigned)(*(word*)((((*(byte*)&arg1 ? 0 : 2) * 9) + 0x7BF5)) - 0x71D4) / (unsigned)34), (vm_rng_mod(10) + 90));    // $88B4
    phi_val_88b9 = local9;    // $88B8
L_88B9:
    local10 = phi_val_88b9;    // $88B9
    if (local10) goto L_8854;    // $88BB
    return local10;    // $88BE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $88BF
// $88BF run_battle_daily_events
// (body @ $88C4)

word run_battle_daily_events(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $894B
        scan_side_for_desertion(*(byte*)(fp - 1));    // $88CC
        *(byte*)&local11 = ((*(byte*)(fp - 1) == 1) ? 1 : 32);    // $88DE
        if (((*(byte*)(fp - 1) & 1) == 1)) {    // $88E8
        if ((mem_7C5F & *(byte*)&local11)) goto L_8947;    // $88F4
        if (*(word*)(((*(byte*)(fp - 1) * 9) + 0x7BF9))) {    // $8901
        if (is_unit_active(*(word*)(((*(byte*)(fp - 1) * 9) + 0x7BF9)))) goto L_8947;    // $8913
        if ((((unsigned)vm_rng_mod(100) < (unsigned)30) ? 1 : 0)) {    // $8927
        if (call_in_bank(2, 238, 0xB2BB, *(byte*)(fp - 1))) {    // $8939
        mem_7C5F = (mem_7C5F | *(byte*)&local11);    // $8944
        }
        }
        }
        }
L_8947:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $894B
    }
    call_in_bank(2, 238, 0xB847);    // $895D
    if ((((unsigned)vm_rng_mod(100) < (unsigned)40) ? 1 : 0)) {    // $8972
    }
L_8980:
    call_in_bank(2, 238, 0xB573);    // $897C
    process_battle_hazards();    // $8980
    return call_in_bank(2, 238, 0xB774);    // $898E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $898F
// $898F can_units_cooperate
// (body @ $8994)

word can_units_cooperate(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $8999
    *(byte*)&local11 = sub_996C(arg2);    // $89A1
    if ((!((!((*(byte*)(fp - 1) & 1)) || ((*(byte*)&local11 & 1) != 1))))) return 0;    // $89B3
    *(byte*)(fp - 3) = ((*(byte*)(fp - 1) == 1) ? 2 : 8);    // $89C5
    if (!(!((mem_7C5F & *(byte*)(fp - 3))))) return 0;    // $89D1
    return 1;    // $89D7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $89D8
// $89D8 merge_defeated_side
// (body @ $89DD)

word merge_defeated_side(word arg1, word arg2, word arg3) {
    phi_ret_8abd = *(byte*)&arg3;    // $89E0
    if (phi_ret_8abd) {    // $89E0
    close_window();    // $89EA
    *(byte*)(fp - 1) = ((*(byte*)&arg1 == 1) ? 8 : 2);    // $89FB
    phi_val_8a5b = ((*(byte*)&arg1 * 9) + 0x7BF9);    // $8A07
    while (*(word*)(fp - 5)) {    // $8A5B
        *(byte*)&local11 = ((unsigned)*(byte*)((*(word*)(fp - 5) + 18)) >> 4);    // $8A11
        *(byte*)(fp - 3) = (*(byte*)((*(word*)(fp - 5) + 18)) & 15);    // $8A1B
        *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 240);    // $8A34
        *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) | *(byte*)(fp - 1));    // $8A4B
        call_in_bank(2, 238, 0xADB2, *(word*)(fp - 5));    // $8A55
        phi_val_8a5b = *(word*)(fp - 5);    // $8A59
        *(word*)(fp - 5) = *(word*)(phi_val_8a5b);    // $8A5C
    }
    call_in_bank(2, 244, 0xA5AA);    // $8A6A
    *(word*)(fp - 7) = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF5));    // $8A79
    draw_fmt(0x9AE0, draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF5))), 1));    // $8A85
    read_button_p0(msg_army_has_betrayed);    // $8A8C
    *(word*)(fp - 9) = *(word*)(((*(byte*)&arg2 * 9) + 0x7BF5));    // $8A9B
    draw_fmt(msg_s_army, draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg2 * 9) + 0x7BF5))), 1));    // $8AA7
    battle_wait_blink();    // $8AAB
    phi_ret_8abd = call_in_bank(2, 238, 0xB43F, *(word*)(fp - 7), *(word*)(fp - 9));    // $8AB9
    }
L_8ABD:
    return phi_ret_8abd;    // $8ABD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8ABE
// $8ABE battle_wait_blink
// (body @ $8AC3)

word battle_wait_blink(void) {
    return wait_blink(1);    // $8AC8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8AC9
// $8AC9 draw_unit_cursor
// (body @ $8ACE)

word draw_unit_cursor(void) {
    *(byte*)&local11 = battle_cursor_col;    // $8AD1
    *(byte*)(fp - 3) = battle_cursor_row;    // $8AD7
    call_in_bank(2, 238, 0xAEBC, &local11, (fp - 3));    // $8AE9
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $8B43
        *(byte*)&local10 = (*(byte*)&local11 << 3);    // $8AF6
        *(byte*)(fp - 5) = ((*(byte*)(fp - 3) << 3) + -5);    // $8B00
        vm_syscall(9, (*(byte*)(fp - 1) + 32), *(byte*)&local10, *(byte*)(fp - 5), 0, 224);    // $8B16
        if ((*(byte*)(fp - 1) & 1)) {    // $8B1F
        } else {
        }
L_8B2D:
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8B2D
        if ((*(byte*)(fp - 1) == 1)) {    // $8B35
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8B3C
        }
L_8B3F:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8B43
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $8B4E
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8B4F
// $8B4F play_attack_anim
// (body @ $8B54)

word play_attack_anim(void) {
    draw_unit_cursor();    // $8B54
    vm_syscall(14);    // $8B58
    local11 = 0;    // $8B5D
    do {    // $8B5E
        play_sfx(3, 1);    // $8B60
        hide_sprites(32, 4);    // $8B67
        local11 = (local11 + 1);    // $8B6D
    } while ((local11 < 5));    // $8B71
    return (local11 < 5);    // $8B74
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8B75
// $8B75 animate_attack_focus
// (body @ $8B7A)

word animate_attack_focus(word arg1, word arg2, word arg3, word arg4) {
    call_in_bank(2, 238, 0xB014, 0);    // $8B82
    goto L_8BCA;    // $8B87
L_8B8A:
    *(byte*)(fp - 3) = 1;    // $8B8B
    goto L_8BBB;    // $8B8F
L_8B92:
    if (*(byte*)(fp - 3)) {    // $8B95
    battle_cursor_col = *(byte*)&arg1;    // $8B9B
    phi_val_8bad = *(byte*)&arg2;    // $8BA1
    } else {
    battle_cursor_col = *(byte*)&arg3;    // $8BA7
    phi_val_8bad = *(byte*)&arg4;    // $8BAA
    }
L_8BAD:
    battle_cursor_row = phi_val_8bad;    // $8BAD
    play_attack_anim();    // $8BB0
    *(byte*)(fp - 3) = 0;    // $8BB4
L_8BBB:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8BBB
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_8B92;    // $8BC3
L_8BCA:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8BCA
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_8B8A;    // $8BD2
    battle_cursor_col = *(byte*)&arg1;    // $8BD8
    battle_cursor_row = *(byte*)&arg2;    // $8BDE
    return *(byte*)&arg2;    // $8BE1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8BE2
// $8BE2 set_battle_result
// (body @ $8BE7)

word set_battle_result(word arg1, word arg2) {
    mem_7D0B = *(byte*)&arg1;    // $8BEA
    battle_outcome = *(byte*)&arg2;    // $8BF0
    return *(byte*)&arg2;    // $8BF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8BF4
// $8BF4 remove_unit_from_battle
// (body @ $8BF9)

word remove_unit_from_battle(word arg1, word arg2) {
    local9 = ((sub_996C(arg1) * 9) + 0x7BF5);    // $8C04
    local11 = *(word*)(arg1);    // $8C07
    local10 = list_find(*(word*)((local9 + 4)), arg1);    // $8C18
    if ((arg1 != battle_active_unit)) goto L_8C25;    // $8C1E
    battle_active_unit = 0;    // $8C22
L_8C25:
    if ((arg1 != menu_state)) goto L_8C31;    // $8C2A
    menu_state = local11;    // $8C2E
L_8C31:
    if (local11) goto L_8C75;    // $8C32
    if (local10) goto L_8C71;    // $8C36
    *(word*)((local9 + 4)) = 0;    // $8C3D
    if (!((*(byte*)&arg2 == 1))) goto L_8C56;    // $8C43
    if ((mem_7D0B != 255)) goto L_8C56;    // $8C4D
L_8C56:
    set_battle_result(1, 2);    // $8C52
    phi_ret_8cb7 = (*(byte*)&arg2 == 4);    // $8C5B
    if (!(phi_ret_8cb7)) goto L_8CB7;    // $8C5B
    phi_ret_8cb7 = (mem_7D0B == 255);    // $8C65
    if (!(phi_ret_8cb7)) goto L_8CB7;    // $8C65
    phi_ret_8cb7 = set_battle_result(0, 6);    // $8C6E
    goto L_8CB7;    // $8C6E
L_8C71:
    goto L_8CB5;    // $8C72
L_8C75:
    if (local10) goto L_8CB1;    // $8C76
    *(word*)((local9 + 4)) = local11;    // $8C7D
    if (!((*(byte*)&arg2 == 1))) goto L_8C96;    // $8C83
    if ((mem_7D0B != 255)) goto L_8C96;    // $8C8D
L_8C96:
    set_battle_result(1, 1);    // $8C92
    if (!((*(byte*)&arg2 == 4))) goto L_8CB4;    // $8C9B
    if ((mem_7D0B != 255)) goto L_8CB4;    // $8CA5
    set_battle_result(0, 5);    // $8CAA
    goto L_8CB4;    // $8CAE
L_8CB1:
    *(word*)(local10) = local11;    // $8CB3
L_8CB4:
L_8CB5:
    *(word*)(arg1) = 0;    // $8CB6
    phi_ret_8cb7 = 0;    // $8CB6
L_8CB7:
    return phi_ret_8cb7;    // $8CB7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8CB8
// $8CB8 eliminate_unit
// (body @ $8CBD)

word eliminate_unit(word arg1, word arg2, word arg3, word arg4) {
    if (*(byte*)&arg3) {    // $8CC0
    *(byte*)((arg1 + 16)) = 100;    // $8CC9
    arg1->troops = 0;    // $8CCE
    arg1->field_14 = 0;    // $8CD3
    }
L_8CD4:
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, arg1);    // $8CE0
    *(byte*)&local11 = sub_996C(arg2);    // $8CE8
    remove_unit_from_battle(arg1, *(byte*)(fp - 1));    // $8CF0
    if (!(*(byte*)&arg4)) goto L_8D10;    // $8CF7
    if (is_list_head(arg1)) {    // $8CFF
    *(byte*)((get_officer_liege(arg1) + 7)) = (*(byte*)((get_officer_liege(arg1) + 7)) | 128);    // $8D0F
L_8D10:
    call_in_bank(2, 238, 0xB4A5, arg1, *(byte*)&local11);    // $8D1C
    return call_in_bank(2, 238, 0xB54A, arg1);    // $8D2C
    }
L_8D2D:
    if ((*(word*)((get_officer_liege(arg1) + 4)) == arg1)) {    // $8D36
    *(word*)((get_officer_liege(arg1) + 4)) = 0;    // $8D41
    }
L_8D42:
    push_free_record(arg1);    // $8D4A
    return call_in_bank(2, 238, 0xB54A, arg1);    // $8D5A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8D5B
// $8D5B announce_unit_result
// (body @ $8D60)

word announce_unit_result(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (is_unit_active(arg2) ? 0 : 1);    // $8D6D
    return call_in_bank(2, 238, 0xBB4D, arg1, *(byte*)(fp - 1), *(byte*)&arg3);    // $8D84
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8D85
// $8D85 set_unit_target_province
// (body @ $8D8A)

word set_unit_target_province(word arg1, word arg2, word arg3) {
    *(byte*)((arg1 + 7)) = *(byte*)&arg2;    // $8D90
    *(byte*)((arg1 + 9)) = 1;    // $8D95
    *(byte*)((arg1 + 8)) = *(byte*)&arg3;    // $8D9C
    return clear_officer_post(arg1);    // $8DA9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8DAA
// $8DAA append_unit_to_pool
// (body @ $8DAF)

word append_unit_to_pool(word arg1, word arg2) {
    local11 = ((*(byte*)&arg2 & 3) ? 0x7C07 : 0x7BF5);    // $8DC0
    local10 = list_tail(*(word*)((local11 + 4)));    // $8DD0
    *(word*)(local10) = arg1;    // $8DD3
    *(word*)(arg1) = 0;    // $8DD6
    *(byte*)((arg1 + 7)) = ((unsigned)(*(word*)(local11) - 0x71D4) / (unsigned)34);    // $8DE3
    return ((unsigned)(*(word*)(local11) - 0x71D4) / (unsigned)34);    // $8DE4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8DE5
// $8DE5 unit_defect
// (body @ $8DEA)

word unit_defect(word arg1) {
    if ((*(word*)((get_officer_liege(arg1) + 4)) == arg1)) {    // $8DF3
    *(word*)((get_officer_liege(arg1) + 4)) = 0;    // $8DFE
    }
L_8DFF:
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $8E05
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $8E0E
    *(byte*)(fp - 3) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 15);    // $8E23
    remove_unit_from_battle(arg1, *(byte*)(fp - 3));    // $8E2B
    append_unit_to_pool(arg1, *(byte*)(fp - 3));    // $8E34
    *(byte*)(fp - 3) = ((*(byte*)(fp - 3) & 3) ? 4 : 1);    // $8E45
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 240);    // $8E5E
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) | *(byte*)(fp - 3));    // $8E75
    set_cursor_in_window(0, 3);    // $8E78
    draw_fmt(0x9B04, draw_entity_name(arg1, 1));    // $8E86
    read_button_p0(msg_switched_sides_w);    // $8E8D
    close_window();    // $8E98
    call_in_bank(2, 238, 0xADB2, arg1);    // $8EA4
    return battle_wait_blink();    // $8EAB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8EAC
// $8EAC build_retreat_targets
// (body @ $8EB1)

word build_retreat_targets(word arg1) {
    *(word*)(fp - 7) = 0x7BE1;    // $8EB4
    call_in_bank(2, 240, 0xB32A);    // $8EBD
    *(byte*)(fp - 1) = 0;    // $8EC2
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) {    // $8F31
        *(byte*)&local11 = get_officer_skill_244(work_record, *(byte*)((*(byte*)(fp - 3) + 0x78FF)));    // $8EE0
        if ((get_officer_skill_244(work_record, *(byte*)((*(byte*)(fp - 3) + 0x78FF))) != 255)) {    // $8EE7
        *(word*)(fp - 5) = ((*(byte*)&local11 * 25) + 0x73F4);    // $8EF4
        if ((get_province_owner(*(word*)(fp - 5)) ? 0 : 1)) goto L_8F1B;    // $8F04
        if ((get_officer_liege(arg1) == get_officer_liege(*(word*)((*(word*)(fp - 5) + 2))))) {    // $8F18
L_8F1B:
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 2);    // $8F1E
        *(word*)((*(word*)(fp - 7) + -2)) = *(word*)(fp - 5);    // $8F25
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8F2A
        }
        }
L_8F2D:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8F31
    }
    *(word*)(*(word*)(fp - 7)) = 0;    // $8F3F
    mem_7F5F = *(byte*)(fp - 1);    // $8F43
    return (*(byte*)(fp - 1) == 0);    // $8F4B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8F4C
// $8F4C show_battle_number
// (body @ $8F51)

word show_battle_number(word arg1) {
    open_window((*(byte*)((((open_window_count - 1) << 1) + 0x791A)) + 3), (*(byte*)((((open_window_count - 1) << 1) + 0x791B)) + 5), 2);    // $8F71
    draw_fmt(0x9B19, arg1);    // $8F79
    return close_window();    // $8F88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8F89
// $8F89 list_has_undeployed
// (body @ $8F8E)

word list_has_undeployed(word arg1) {
    phi_val_8fa6 = (arg1 + 2);    // $8F90
    while (local11) {    // $8FA6
        if (!(!(((*(byte*)((local11 + 3)) & 15) ? 0 : 1)))) return 1;    // $8FA0
        phi_val_8fa6 = local11;    // $8FA5
        local11 = *(word*)(phi_val_8fa6);    // $8FA7
    }
    return 0;    // $8FAD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8FAE
// $8FAE count_attackable_adjacent
// (body @ $8FB3)

word count_attackable_adjacent(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)&local11 = 0;    // $8FB4
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $9011
        *(byte*)(fp - 3) = *(byte*)&arg3;    // $8FBE
        *(byte*)&local10 = *(byte*)&arg4;    // $8FC4
        if (sub_95FF((fp - 3), &local10, *(byte*)(fp - 1))) {    // $8FD7
        if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 15)) {    // $8FEC
        if (sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 3), *(byte*)&local10)) goto L_900D;    // $9003
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $900A
        }
        }
L_900D:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9011
    }
    return *(byte*)&local11;    // $901F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9020
// $9020 reduce_unit_troops
// (body @ $9025)

word reduce_unit_troops(word arg1, word arg2) {
    arg1->field_14 = (arg1->field_14 - min16(arg1->field_14, arg2));    // $9035
    return arg1->field_14;    // $9036
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9037
// $9037 apply_morale_troop_loss
// (body @ $903C)

word apply_morale_troop_loss(word arg1, word arg2) {
    local11 = scale_pct(arg1->troops, arg2);    // $9045
    return reduce_unit_troops(arg1, scale_pct(min16(local11, arg1->troops), calc_loyalty_pct(arg1)));    // $9060
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9061
// $9061 battle_helper_9061
// (body @ $9066)

word battle_helper_9061(void) {
    return ?;    // $9066
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9067
// $9067 terrain_attack_base
// (body @ $906C)

word terrain_attack_base(word arg1) {
    if ((*(byte*)&arg1 == 4)) {    // $907A
    } else {
    }
L_9086:
    *(byte*)(fp - 1) = (vm_rng_mod(10) + *(byte*)((*(byte*)&arg1 + 0x9B1E)));    // $9088
    return *(byte*)(fp - 1);    // $908E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $908F
// $908F calc_attack_strength
// (body @ $9094)

word calc_attack_strength(word arg1, word arg2, word arg3) {
    local10 = sub_9857(*(byte*)&arg2, *(byte*)&arg3);    // $90A0
    if (!(!((!(local10) || !(battle_active_unit))))) return terrain_attack_base(*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)));    // $90A8
    *(byte*)&local9 = *(byte*)((battle_active_unit + 4));    // $90C6
    *(byte*)(fp - 5) = *(byte*)((local10 + 4));    // $90CC
    if (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 5))) {    // $90D8
    } else {
    }
L_90E8:
    *(byte*)(fp - 7) = (*(byte*)&local9 - *(byte*)(fp - 5));    // $90E8
    local11 = (((unsigned)((101 - *(byte*)(fp - 5)) * *(byte*)&arg1) / (unsigned)100) + ((unsigned)vm_rng_mod(*(byte*)(fp - 7)) >> 1));    // $9109
    if (*(byte*)&arg1) goto L_9116;    // $910D
    phi_ret_911d = *(byte*)&arg1;    // $9113
    goto L_911D;    // $9113
L_9116:
    phi_ret_911d = min16(local11, 100);    // $9119
L_911D:
    return phi_ret_911d;    // $911D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $911E
// $911E unit_combat_rating
// (body @ $9123)

word unit_combat_rating(word arg1) {
    local11 = 0;    // $9124
    if (arg1) {    // $9126
    local10 = *(byte*)((arg1 + 16));    // $912D
    local9 = calc_loyalty_pct(arg1);    // $9133
    local8 = *(byte*)((arg1 + 5));    // $9137
    if ((get_entity_namefield_word(arg1, 1) == 163)) {    // $9142
    local8 = (local8 + 20);    // $914A
    }
L_914B:
    local11 = (((local8 * 3) + local10) + local9);    // $9152
    }
L_9153:
    return local11;    // $9154
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9155
// $9155 calc_melee_damage
// (body @ $915A)

word calc_melee_damage(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local10 = *(word*)((arg5 + 12));    // $915E
    if (battle_target_unit) {    // $9162
    *(byte*)(fp - 5) = *(byte*)((battle_target_unit + 18));    // $916B
    if ((arg5 == battle_target_unit)) {    // $9174
    if ((*(byte*)(((((*(byte*)(fp - 5) & 15) * 13) + ((unsigned)*(byte*)(fp - 5) >> 4)) + 0x7D58)) == 6)) {    // $918D
    *(byte*)&arg3 = 7;    // $9191
    }
    }
    }
L_9194:
    local11 = (((((arg1 - arg2) - min16(local10, vm_rng_mod(0x012C))) * 10) / *(word*)(((*(byte*)&arg3 << 1) + 0x9B25))) / arg4);    // $91B7
    if ((local11 >= 0)) {    // $91BB
    phi_ret_91ca = (-(vm_rng_mod(30) + 1));    // $91C6
    } else {
    phi_ret_91ca = local11;    // $91C9
    }
L_91CA:
    return phi_ret_91ca;    // $91CA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $91CB
// $91CB move_unit_grid_flags
// (body @ $91D0)

word move_unit_grid_flags(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 240);    // $91E6
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) | (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 15));    // $920D
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 32);    // $9223
    return *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4));    // $9224
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9225
// $9225 is_unit_active
// (body @ $922A)

word is_unit_active(word arg1) {
    return (arg1 && is_province_flag_set(get_officer_liege(arg1)));    // $9240
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9241
// $9241 is_unit_town_active
// (body @ $9246)

word is_unit_town_active(word arg1) {
    return is_unit_active(arg1->general);    // $924E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $924F
// $924F is_valid_move_cell
// (body @ $9254)

word is_valid_move_cell(word arg1, word arg2, word arg3, word arg4) {
    return ((*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7D58)) == 1) && ((*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 15) && !(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg4))));    // $929A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $929B
// $929B can_attack
// (body @ $92A0)

word can_attack(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $92A5
    *(byte*)&local11 = sub_996C(arg2);    // $92AD
    if ((!((*(byte*)(fp - 1) != *(byte*)&local11)))) return 0;    // $92B9
    if (((*(byte*)(fp - 1) & 1) == 1)) {    // $92C5
    if (((*(byte*)&local11 & 1) == 1)) {    // $92CF
    if (mem_7F5E) {    // $92D5
    if ((mem_7F5E == 3)) goto L_92E4;    // $92DD
    phi_ret_92e5 = 0;    // $92E1
    } else {
    phi_ret_92e5 = 1;    // $92E4
    }
L_92E5:
    return phi_ret_92e5;    // $92E5
L_92E6:
    if ((*(byte*)(fp - 1) & 1)) goto L_92F9;    // $92EB
    if (!(!(are_units_allied(arg1, arg2)))) return 0;    // $92F4
    return 1;    // $92FA
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $92FB
// $92FB are_units_allied
// (body @ $9300)

word are_units_allied(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $9305
    *(byte*)&local11 = sub_996C(arg2);    // $930D
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)3)) {    // $9333
        if ((!((*(byte*)((((*(byte*)(fp - 1) * 3) + *(byte*)(fp - 3)) + 0x7D1E)) != *(byte*)&local11)))) return 1;    // $932A
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $9333
    }
    return 0;    // $933F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9340
// $9340 move_unit_to_cell
// (body @ $9345)

word move_unit_to_cell(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $934B
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $9354
    *(byte*)((arg1 + 18)) = ((*(byte*)&arg2 << 4) | *(byte*)&arg3);    // $9366
    move_unit_grid_flags(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)&arg2, *(byte*)&arg3);    // $9377
    call_in_bank(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $938A
    call_in_bank(2, 238, 0xADB2, arg1);    // $9396
    return wait_for_button(1);    // $939F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $93A0
// $93A0 ai_pursue_enemy
// (body @ $93A5)

word ai_pursue_enemy(word arg1, word arg2, word arg3, word arg4) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $94D0
        *(byte*)&local11 = *(byte*)&arg1;    // $93AC
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $93B2
        if (sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1))) {    // $93C5
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58)) == 6)) goto L_94CC;    // $93DA
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 15)) {    // $93EF
        if (sub_9A1E(*(byte*)&arg3, *(byte*)&arg4, *(byte*)&local11, *(byte*)(fp - 3))) goto L_94CC;    // $9406
        *(word*)(fp - 5) = sub_9857(*(byte*)&local11, *(byte*)(fp - 3));    // $9415
        if (((unsigned)*(byte*)((*(word*)(fp - 5) + 4)) < (unsigned)*(byte*)((battle_active_unit + 4)))) {    // $9423
        if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0)) {    // $9437
        call_in_bank(2, 238, 0xAED5, *(byte*)&local11, *(byte*)(fp - 3));    // $9449
        move_unit_grid_flags(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&arg1, *(byte*)&arg2);    // $945D
        *(byte*)((*(word*)(fp - 5) + 18)) = ((*(byte*)&arg1 << 4) | *(byte*)&arg2);    // $9471
        if (!((*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 32))) goto L_9493;    // $9485
        if (unit_take_casualty(*(word*)(fp - 5), 1)) {    // $948F
        return unit_take_casualty(*(word*)(fp - 5), 1);    // $9492
L_9493:
        }
L_94A0:
        call_in_bank(2, 238, 0xADB2, *(word*)(fp - 5));    // $949C
        return attack_adjacent_enemy(call_in_bank(2, 238, 0xB382, *(byte*)&local11, *(byte*)(fp - 3), *(byte*)&arg1, *(byte*)&arg2), *(byte*)&arg1, *(byte*)&arg2, battle_active_unit);    // $94CB
        }
        }
        }
        }
L_94CC:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $94D0
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)6);    // $94DB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $94DC
// $94DC do_unit_move
// (body @ $94E1)

word do_unit_move(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 3) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $94E7
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $94EA
    *(byte*)&local10 = (*(byte*)((arg1 + 18)) & 15);    // $94F3
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $94F6
L_9512:
    goto L_9547;    // $9513
    *(byte*)(fp - 7) = (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7D58)) == 6)) && ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32) && sub_97CA(*(byte*)(fp - 1), *(byte*)&local11, 1)));    // $953D
    if (*(byte*)(fp - 7)) goto L_9512;    // $9543
L_9547:
    *(byte*)&local9 = 1;    // $9547
    sub_95FF((fp - 3), &local10, *(byte*)&arg2);    // $9556
    if (!(!(call_in_bank(2, 244, 0xA8BC, *(byte*)(fp - 3), *(byte*)&local10, *(byte*)((arg1 + 17)))))) return 0;    // $9572
    if (*(byte*)&arg3) goto L_958D;    // $957A
L_958D:
    call_in_bank(2, 238, 0xB229, *(byte*)&local9, 1);    // $9589
    *(byte*)(fp - 5) = *(byte*)((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7D58)) + 0x9B36));    // $95A2
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) - *(byte*)(fp - 5));    // $95AF
    move_unit_to_cell(arg1, *(byte*)(fp - 3), *(byte*)&local10);    // $95B9
    if (*(byte*)(fp - 7)) {    // $95C0
    }
L_95D7:
    ai_pursue_enemy(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local10);    // $95D3
    if (sub_97CA(*(byte*)(fp - 3), *(byte*)&local10, 0)) {    // $95E4
    attack_adjacent_enemy(*(byte*)&arg2, *(byte*)(fp - 3), *(byte*)&local10, arg1);    // $95F4
    return 0;    // $95F9
    }
L_95FA:
    mem_7D1D = 1;    // $95FB
    return 1;    // $95FE
}
