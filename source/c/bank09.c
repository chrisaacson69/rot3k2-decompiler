// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A003
// $A003 has_adjacent_enemy
// (body @ $A008)

word has_adjacent_enemy(word arg1, word arg2) {
    while (((unsigned)*(byte*)&local11 < (unsigned)6)) {    // $A066
        *(byte*)(fp - 1) = *(byte*)((*(byte*)&local11 + 0x78FF));    // $A014
        set_target_cell(*(byte*)&arg1, *(byte*)&arg2);    // $A01F
        if (!(sub_95FF(melee_target_col, melee_target_row, *(byte*)(fp - 1)))) goto L_A062;    // $A031
        if (!((*(byte*)((((melee_target_row * 13) + melee_target_col) + 0x7DF4)) & 15))) goto L_A062;    // $A046
        if (!(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, melee_target_col, melee_target_row))) return 1;    // $A05D
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A066
    }
    return 0;    // $A072
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A073
// $A073 find_two_step_attack
// (body @ $A078)

word find_two_step_attack(word arg1, word arg2) {
    goto L_A136;    // $A079
L_A07C:
    *(byte*)(fp - 7) = *(byte*)((*(byte*)(fp - 1) + 0x78FF));    // $A084
    *(byte*)(fp - 3) = *(byte*)&arg1;    // $A08A
    *(byte*)&local10 = *(byte*)&arg2;    // $A090
    if (sub_95FF((fp - 3), &local10, *(byte*)(fp - 7))) {    // $A0A3
    goto L_A127;    // $A0A7
L_A0AA:
    *(byte*)(fp - 7) = *(byte*)((*(byte*)&local11 + 0x78FF));    // $A0B2
    *(byte*)(fp - 5) = *(byte*)(fp - 3);    // $A0B8
    *(byte*)&local9 = *(byte*)&local10;    // $A0BE
    if (sub_95FF((fp - 5), &local9, *(byte*)(fp - 7))) {    // $A0D1
    if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 15)) {    // $A0E6
    if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58)) == 1)) goto L_A123;    // $A0FB
    if (sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 5), *(byte*)&local9)) goto L_A123;    // $A112
    set_target_cell(*(byte*)(fp - 5), *(byte*)&local9);    // $A11D
    return 1;    // $A122
    }
    }
L_A123:
L_A127:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A127
    if (((unsigned)*(byte*)&local11 < (unsigned)6)) goto L_A0AA;    // $A12F
    }
L_A132:
L_A136:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A136
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_A07C;    // $A13E
    return 0;    // $A142
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A143
// $A143 ai_attack_worthwhile
// (body @ $A148)

word ai_attack_worthwhile(word arg1, word arg2) {
    *(word*)(fp - 7) = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $A152
    *(byte*)(fp - 5) = *(byte*)((*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)) + 18));    // $A157
    local11 = (unit_combat_rating(*(word*)(fp - 7)) + ((unsigned)*(word*)((*(word*)(fp - 7) + 12)) / (unsigned)50));    // $A16A
    if (arg2) {    // $A16C
    phi_val_a182 = (unit_combat_rating(arg2) + ((unsigned)arg2->troops / (unsigned)50));    // $A17D
    } else {
    phi_val_a182 = (local11 + 1);    // $A181
    }
L_A182:
    local10 = phi_val_a182;    // $A182
    if (((*(byte*)(((((*(byte*)(fp - 5) & 15) * 13) + ((unsigned)*(byte*)(fp - 5) >> 4)) + 0x7D58)) == 6) || (local11 >= local10))) {    // $A19F
    phi_ret_a1a7 = 0;    // $A1A3
    } else {
    phi_ret_a1a7 = 1;    // $A1A6
    }
L_A1A7:
    return phi_ret_a1a7;    // $A1A7
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A1A8
// $A1A8 ai_should_flee_cell
// (body @ $A1AD)

word ai_should_flee_cell(word arg1, word arg2, word arg3) {
    if ((*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 32)) goto L_A1E8;    // $A1C0
    if (!(has_adjacent_cell_type(*(byte*)&arg2, *(byte*)&arg3, 6))) goto L_A1E8;    // $A1D0
    if ((!((((unsigned)*(byte*)((arg1 + 17)) <= (unsigned)2) || ((unsigned)*(byte*)((arg1 + 16)) > (unsigned)20))))) return 1;    // $A1E3
    return 0;    // $A1E9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A1EA
// $A1EA ai_any_unit_should_flee
// (body @ $A1EF)

word ai_any_unit_should_flee(word arg1) {
    while (arg1) {    // $A223
        *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $A1F8
        *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $A201
        if (!(ai_should_flee_cell(arg1, *(byte*)(fp - 1), *(byte*)&local11))) goto L_A220;    // $A211
        if ((!(((unsigned)arg1->troops <= (unsigned)0x1388)))) return 1;    // $A21B
        arg1 = *(word*)(arg1);    // $A222
    }
    return 0;    // $A228
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A229
// $A229 ai_handle_duel_or_move
// (body @ $A22E)

word ai_handle_duel_or_move(word arg1, word arg2, word arg3) {
    set_target_cell(ai_move_col, ai_move_row);    // $A236
    if ((mem_7D07 != 1)) goto L_A29E;    // $A23F
    if (!(ai_should_flee_cell(arg1, *(byte*)&arg2, *(byte*)&arg3))) goto L_A268;    // $A24F
    if (!(*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 15)) return (*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 15);    // $A264
    *(byte*)(fp - 1) = *(byte*)((ai_path_cursor + 18));    // $A26E
    set_target_cell(((unsigned)*(byte*)(fp - 1) >> 4), (*(byte*)(fp - 1) & 15));    // $A27D
    phi_ret_a29d = sub_97CA(melee_target_col, melee_target_row, 1);    // $A28E
    if (phi_ret_a29d) {    // $A28E
    phi_ret_a29d = has_adjacent_enemy(melee_target_col, melee_target_row);    // $A299
    }
L_A29D:
    return phi_ret_a29d;    // $A29D
L_A29E:
    *(word*)(fp - 3) = sub_9857(ai_move_col, ai_move_row);    // $A2AA
    if (ai_attack_worthwhile(0, sub_9857(ai_move_col, ai_move_row))) {    // $A2B2
    if (ai_should_flee_cell(arg1, *(byte*)&arg2, *(byte*)&arg3)) goto L_A2DF;    // $A2C2
    *(byte*)(fp - 1) = *(byte*)((mem_7BF9 + 18));    // $A2CB
    return set_target_cell(((unsigned)*(byte*)(fp - 1) >> 4), (*(byte*)(fp - 1) & 15));    // $A2DE
    }
L_A2DF:
    phi_ret_a31d = has_adjacent_cell_type(*(byte*)&arg2, *(byte*)&arg3, 6);    // $A2EC
    if (phi_ret_a31d) {    // $A2EC
    phi_ret_a31d = has_nearby_ally_general();    // $A2F2
    if (phi_ret_a31d) {    // $A2F2
    phi_ret_a31d = has_free_adjacent(*(byte*)&arg2, *(byte*)&arg3);    // $A301
    if (phi_ret_a31d) {    // $A301
    phi_ret_a31d = 0;    // $A315
    if ((((unsigned)vm_rng_mod(100) < (unsigned)40) ? 1 : phi_ret_a31d)) {    // $A315
    phi_ret_a31d = ai_move_toward_target(arg1);    // $A319
    }
    }
    }
    }
L_A31D:
    return phi_ret_a31d;    // $A31D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A31E
// $A31E ai_decide_movement
// (body @ $A323)

word ai_decide_movement(word arg1, word arg2, word arg3) {
    set_target_cell(ai_move_col, ai_move_row);    // $A32B
    *(word*)(fp - 3) = ai_path_cursor;    // $A332
    *(byte*)(fp - 1) = *(byte*)((ai_path_cursor + 18));    // $A337
    *(byte*)&local9 = call_in_bank(2, 238, 0xAD12, arg1);    // $A346
    if (!(*(byte*)&local9)) goto L_A381;    // $A34C
    if (!(((unsigned)arg1->troops < (unsigned)0x07D0))) goto L_A381;    // $A356
    if (!(sub_97CA(*(byte*)&arg2, *(byte*)&arg3, 0))) goto L_A381;    // $A366
    if (!(!(ai_any_unit_should_flee(*(word*)(arg1))))) return ai_move_to_safest_cell(arg1, *(byte*)&arg2, *(byte*)&arg3);    // $A370
    if ((!((*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)) != 6)))) return (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)) == 6);    // $A393
    *(byte*)(fp - 5) = has_adjacent_cell_type(*(byte*)&arg2, *(byte*)&arg3, 6);    // $A3A4
    if ((*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 15)) goto L_A3C3;    // $A3B9
    if (!(!(*(byte*)(fp - 5)))) return *(byte*)(fp - 5);    // $A3BF
    if (!((*(byte*)(fp - 5) || (!(((unsigned)*(word*)((*(word*)(fp - 3) + 12)) < (unsigned)0x07D0)) || (!(((unsigned)arg1->troops > (unsigned)*(word*)((*(word*)(fp - 3) + 12)))) || !((*(byte*)((arg1 + 2)) & 128))))))) goto L_A403;    // $A3E8
    if (*(byte*)&local9) goto L_A414;    // $A3EE
    if ((*(byte*)((arg1 + 2)) & 128)) goto L_A403;    // $A3F8
    if ((mem_7D07 == 1)) {    // $A400
L_A403:
    return set_target_cell(((unsigned)*(byte*)(fp - 1) >> 4), (*(byte*)(fp - 1) & 15));    // $A413
    }
L_A414:
    *(byte*)&local10 = sub_97CA(*(byte*)&arg2, *(byte*)&arg3, 1);    // $A421
    if (!(sub_97CA(ai_move_col, ai_move_row, 0))) goto L_A460;    // $A431
    if (!((!(*(byte*)&local10) || !(*(byte*)(fp - 5))))) goto L_A460;    // $A43D
    if (has_adjacent_ally(*(byte*)&arg2, *(byte*)&arg3, 2)) goto L_A460;    // $A44D
    if (!(!(has_adjacent_enemy(ai_move_col, ai_move_row)))) return has_adjacent_enemy(ai_move_col, ai_move_row);    // $A45C
    if (*(byte*)&local10) goto L_A476;    // $A463
    if (!(!(find_two_step_attack(ai_move_col, ai_move_row)))) return find_two_step_attack(ai_move_col, ai_move_row);    // $A472
    if ((!((*(byte*)&local10 || (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)) != 1))))) return set_target_cell(*(byte*)&arg2, *(byte*)&arg3);    // $A48E
    return set_target_cell(*(byte*)&arg2, *(byte*)&arg3);    // $A49E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A49F
// $A49F ai_should_retreat
// (body @ $A4A4)

word ai_should_retreat(word arg1) {
    *(byte*)&local11 = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $A4AA
    *(byte*)(fp - 3) = (*(byte*)((arg1 + 18)) & 15);    // $A4B3
    *(byte*)&local9 = count_attackable_adjacent(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local11, *(byte*)(fp - 3));    // $A4CA
    local7 = arg1->troops;    // $A4D0
    local6 = ((call_in_bank(2, 238, 0xAD12, arg1) ? 0x0320 : 0x01F4) * *(byte*)&local9);    // $A4EF
    if (((unsigned)local7 < (unsigned)100)) {    // $A4F4
    if ((call_in_bank(2, 244, 0xA82B, arg1) & 12)) goto L_A51C;    // $A505
    if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0)) {    // $A519
L_A51C:
    return 1;    // $A51D
    }
    }
L_A51E:
    if (!(((unsigned)local7 < (unsigned)local6))) goto L_A585;    // $A521
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $A57A
        *(byte*)&local10 = *(byte*)&local11;    // $A52B
        *(byte*)(fp - 5) = *(byte*)(fp - 3);    // $A531
        if (!(sub_9682(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)(fp - 3), 0))) goto L_A576;    // $A545
        if (!(sub_95FF(&local10, (fp - 5), *(byte*)(fp - 1)))) goto L_A576;    // $A558
        local8 = sub_9857(*(byte*)&local10, *(byte*)(fp - 5));    // $A567
        if ((!(((unsigned)*(word*)((local8 + 12)) <= (unsigned)(local7 * 3))))) return 1;    // $A571
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A57A
    }
L_A585:
    return 0;    // $A586
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A587
// $A587 ai_try_unit_actions
// (body @ $A58C)

word ai_try_unit_actions(word arg1, word arg2) {
    *(byte*)&local11 = ((unsigned)*(byte*)((arg2 + 18)) >> 4);    // $A592
    *(byte*)(fp - 3) = (*(byte*)((arg2 + 18)) & 15);    // $A59B
    *(byte*)(fp - 5) = call_in_bank(2, 244, 0xA82B, arg2);    // $A5AA
    *(byte*)(fp - 7) = ((*(byte*)(fp - 5) & 3) ? 2 : 0);    // $A5BA
    *(byte*)&local9 = ((*(byte*)&arg1 == 1) ? 4 : 16);    // $A5CB
    *(byte*)&local8 = call_in_bank(2, 244, 0xA7F5, arg2, 0);    // $A5DB
    if (!(((*(byte*)&arg1 & 1) || !((*(byte*)((((unsigned)*(byte*)&arg1 >> 1) + 0x7D06)) == 3))))) goto L_A60B;    // $A5F2
    if (((*(byte*)&arg1 & 1) == 1)) {    // $A5FC
    if ((mem_7C5F & *(byte*)&local9)) {    // $A608
L_A60B:
    return set_target_cell(*(byte*)&local11, *(byte*)(fp - 3));    // $A617
    }
    }
L_A618:
    if (!((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 32))) goto L_A6DC;    // $A62B
    if (has_adjacent_ally(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)(fp - 7))) {    // $A63E
    if (((unsigned)*(word*)((*(word*)(((*(byte*)(fp - 7) * 9) + 0x7BF9)) + 12)) < (unsigned)0x03E8)) {    // $A651
    if (((unsigned)arg2->troops > (unsigned)0x0BB8)) {    // $A65B
    set_target_cell(*(byte*)&local11, *(byte*)(fp - 3));    // $A666
    battle_target_unit = *(word*)(((*(byte*)(fp - 7) * 9) + 0x7BF9));    // $A674
    return *(word*)(((*(byte*)(fp - 7) * 9) + 0x7BF9));    // $A677
    }
    }
    }
L_A678:
    if (!(!(ai_move_toward_target(arg2)))) return ai_move_toward_target(arg2);    // $A67D
    while (((unsigned)*(byte*)&local10 < (unsigned)6)) {    // $A6D1
        *(byte*)(fp - 1) = remap_dir_by_wind(hazard_param_b, *(byte*)&local10);    // $A691
        set_target_cell(*(byte*)&local11, *(byte*)(fp - 3));    // $A69C
        if (!(sub_95FF(melee_target_col, melee_target_row, *(byte*)(fp - 1)))) goto L_A6CD;    // $A6AE
        if (!(call_in_bank(2, 244, 0xA8BC, melee_target_col, melee_target_row, *(byte*)((arg2 + 17))))) return call_in_bank(2, 244, 0xA8BC, melee_target_col, melee_target_row, *(byte*)((arg2 + 17)));    // $A6C9
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $A6D1
    }
L_A6DC:
    if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58)) == 6)) goto L_A717;    // $A6EE
    if (!(ai_evaluate_attack(arg2, *(byte*)&local11, *(byte*)(fp - 3)))) goto L_A717;    // $A6FE
    if (!(ai_should_retreat(arg2))) return ai_move_to_safest_cell(arg2, *(byte*)&local11, *(byte*)(fp - 3));    // $A706
    if (!(call_in_bank(2, 238, 0xAD12, arg2))) goto L_A74B;    // $A723
    if (!(*(word*)(arg2))) goto L_A74B;    // $A728
    if (((unsigned)arg2->troops < (unsigned)0x0BB8)) goto L_A754;    // $A732
    if (!(((unsigned)ai_battle_target < (unsigned)*(byte*)&local8))) goto L_A74B;    // $A73E
    if (!(is_field16_bit4(work_record))) goto L_A754;    // $A748
L_A74B:
    if (((unsigned)arg2->troops < (unsigned)100)) {    // $A751
L_A754:
    return set_target_cell(*(byte*)&local11, *(byte*)(fp - 3));    // $A760
    }
L_A761:
    switch (*(byte*)(fp - 5)) {    // $A764
    case 1:
    case 2:
    case 3:
    case 5:
    case 6:
    case 7:
    default:
L_A788:
        return ai_decide_movement(arg2, *(byte*)&local11, *(byte*)(fp - 3));    // $A788
    case 4:
    case 8:
        ai_handle_duel_or_move(arg2, *(byte*)&local11, *(byte*)(fp - 3));    // $A792
        goto L_A788;    // $A796
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A799
// $A799 draw_duel_intro
// (body @ $A79E)

word draw_duel_intro(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $A7A5
    set_cursor_in_window(1, 1);    // $A7AB
    draw_fmt(0xBC3C, draw_entity_name(arg1, 2));    // $A7B9
    draw_fmt(0xBC40, draw_entity_name(arg1, 3));    // $A7C7
    return read_button_p0(msg_strategy);    // $A7D2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A7D3
// $A7D3 set_active_unit_cell
// (body @ $A7D8)

word set_active_unit_cell(word arg1, word arg2) {
    battle_cursor_col = *(byte*)&arg1;    // $A7DB
    battle_cursor_row = *(byte*)&arg2;    // $A7E1
    if ((*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7D58)) == 1)) goto L_A7FD;    // $A7F6
    phi_a7fe_0 = 1;    // $A7FA
    goto L_A7FE;    // $A7FA
L_A7FD:
    phi_a7fe_0 = 0;    // $A7FD
L_A7FE:
    return call_in_bank(2, 238, 0xB014, phi_a7fe_0);    // $A809
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A80A
// $A80A ai_find_charge_target
// (body @ $A80F)

word ai_find_charge_target(word arg1) {
    *(byte*)&local8 = sub_996C(arg1);    // $A814
    local10 = arg1->troops;    // $A81A
    battle_target_unit = 0;    // $A81C
    while (((unsigned)*(byte*)(fp - 5) < (unsigned)6)) {    // $A899
        *(byte*)(fp - 9) = *(byte*)((*(byte*)(fp - 5) + 0x78FF));    // $A82B
        *(byte*)&local9 = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $A834
        *(byte*)(fp - 7) = (*(byte*)((arg1 + 18)) & 15);    // $A83D
        if (sub_9682(*(byte*)(fp - 9), *(byte*)&local9, *(byte*)(fp - 7), 1)) {    // $A851
        if (sub_95FF(&local9, (fp - 7), *(byte*)(fp - 9))) {    // $A864
        local11 = sub_9857(*(byte*)&local9, *(byte*)(fp - 7));    // $A873
        if (((*(byte*)((((unsigned)*(byte*)&local8 >> 1) + 0x7D06)) == 2) || ((unsigned)*(word*)((local11 + 12)) < (unsigned)(local10 * 3)))) {    // $A88C
        battle_target_unit = local11;    // $A890
        return 1;    // $A894
        }
        }
        }
L_A895:
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $A899
    }
    return 0;    // $A8A5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A8A6
// $A8A6 ai_consider_special
// (body @ $A8AB)

word ai_consider_special(word arg1, word arg2) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $A8B1
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $A8BA
    *(byte*)(fp - 3) = ((*(byte*)&arg2 == 1) ? 4 : 16);    // $A8CB
    if (mem_7F5F) {    // $A8D1
    if ((*(byte*)((((unsigned)*(byte*)&arg2 >> 1) + 0x7D06)) == 3)) goto L_A963;    // $A8E0
    if (ai_should_retreat(arg1)) goto L_A963;    // $A8E8
    if (call_in_bank(2, 238, 0xAD12, arg1)) goto L_A91D;    // $A8F7
    if ((*(byte*)&arg2 & 1)) goto L_A91D;    // $A8FF
    if (!(apply_battle_ploy(arg1, *(byte*)&arg2))) goto L_A91D;    // $A90B
    if ((*(byte*)((((unsigned)*(byte*)&arg2 >> 1) + 0x7D06)) == 4)) goto L_A963;    // $A91A
L_A91D:
    if (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32))) goto L_A94D;    // $A930
    if (!(all_adjacent_blocked(*(byte*)(fp - 1), *(byte*)&local11, arg1))) goto L_A94D;    // $A940
    if (((unsigned)arg1->troops < (unsigned)0x0BB8)) goto L_A963;    // $A94A
L_A94D:
    if (((*(byte*)&arg2 & 1) == 1)) {    // $A954
    if ((mem_7C5F & *(byte*)(fp - 3))) {    // $A960
L_A963:
    return 1;    // $A964
    }
    }
    }
L_A965:
    return 0;    // $A966
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A967
// $A967 exec_battle_action
// (body @ $A96C)

word exec_battle_action(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = (*(byte*)&arg2 != 3);    // $A971
    call_in_bank(2, 238, 0xB229, *(byte*)&arg1, *(byte*)(fp - 1));    // $A983
    battle_action_type = *(byte*)&arg2;    // $A98A
    return battle_dispatch_cmd(*(byte*)&arg4, *(byte*)&arg3);    // $A999
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $A99A
// $A99A ai_attack_or_charge
// (body @ $A99F)

word ai_attack_or_charge(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $A9A4
    if (ai_consider_special(arg1, *(byte*)(fp - 1))) {    // $A9B0
    *(byte*)&local11 = (call_in_bank(2, 238, 0xAD12, arg1) ? 9 : 10);    // $A9C7
    exec_battle_action(*(byte*)&local11, 0, 1, 236);    // $A9D3
    return 1;    // $A9D8
    }
L_A9D9:
    if ((*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 32)) {    // $A9EC
    if (battle_target_unit) goto L_A9FD;    // $A9F2
    if (ai_find_charge_target(arg1)) {    // $A9FA
L_A9FD:
    exec_battle_action(5, 4, 5, 236);    // $AA03
    battle_target_unit = 0;    // $AA08
    return 1;    // $AA0C
    }
    }
L_AA0D:
    return 0;    // $AA0E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AA0F
// $AA0F ai_resolve_melee_decision
// (body @ $AA14)

word ai_resolve_melee_decision(word arg1, word arg2, word arg3) {
    if (!(sub_97CA(*(byte*)&arg2, *(byte*)&arg3, 1))) goto L_AB39;    // $AA21
    *(byte*)(fp - 7) = call_in_bank(2, 244, 0xA82B, arg1);    // $AA30
    *(byte*)&local9 = ((*(byte*)(fp - 7) & 3) ? 0 : 2);    // $AA40
    *(byte*)(fp - 5) = ((*(byte*)(fp - 7) & 3) ? 2 : 0);    // $AA50
    local11 = arg1->troops;    // $AA56
    ai_pick_move_target(arg1);    // $AA58
    if (!(battle_target_unit)) return 0;    // $AA5F
    local10 = *(word*)((battle_target_unit + 12));    // $AA69
    if (call_in_bank(2, 238, 0xAD12, arg1)) goto L_AAF1;    // $AA76
    if (((unsigned)local11 > (unsigned)0x0BB8)) {    // $AA7E
    if (has_adjacent_cell_type(*(byte*)&arg2, *(byte*)&arg3, 6)) goto L_AAA4;    // $AA8E
    if ((((unsigned)vm_rng_mod(100) < (unsigned)5) ? 1 : 0)) goto L_AAE1;    // $AAA1
L_AAA4:
    if ((*(byte*)((((unsigned)*(byte*)&local9 >> 1) + 0x7D06)) == 2)) goto L_AAE1;    // $AAB0
    if (has_adjacent_ally(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 5))) {    // $AAC3
    if ((is_general_vulnerable(*(byte*)&local9) || (mem_7D08 == 1))) {    // $AAD6
    if ((*(byte*)(fp - 7) & 3)) {    // $AADE
L_AAE1:
    exec_battle_action(5, 4, 5, 236);    // $AAE7
    battle_target_unit = 0;    // $AAEC
    return 1;    // $AAF0
    }
    }
    }
    }
L_AAF1:
    if (ai_should_duel(arg1, local11, local10)) {    // $AAF8
    exec_battle_action(4, 3, 3, 236);    // $AB01
    close_window();    // $AB0C
    } else {
    if (!(((unsigned)local11 < (unsigned)0x01F4))) goto L_AB23;    // $AB18
    if ((!(((unsigned)local11 >= (unsigned)local10)))) return 0;    // $AB1E
    battle_action_type = 2;    // $AB24
    battle_phase = 1;    // $AB28
    }
L_AB33:
    battle_dispatch_cmd(236, 2);    // $AB2F
    battle_target_unit = 0;    // $AB34
    return 1;    // $AB38
L_AB39:
    if ((arg1 == mem_7BF9)) {    // $AB3E
    if (find_two_step_attack(ai_move_col, ai_move_row)) {    // $AB4D
    *(byte*)(fp - 9) = call_in_bank(2, 238, 0xB382, *(byte*)&arg2, *(byte*)&arg3, melee_target_col, melee_target_row);    // $AB6B
    while (((unsigned)*(byte*)&local7 < (unsigned)3)) {    // $ABFA
        *(byte*)&local8 = remap_dir_by_wind(*(byte*)(fp - 9), *(byte*)&local7);    // $AB7E
        *(byte*)(fp - 11) = *(byte*)&arg2;    // $AB84
        *(byte*)&local6 = *(byte*)&arg3;    // $AB8A
        if (sub_95FF((fp - 11), &local6, *(byte*)&local8)) {    // $AB9D
        if ((*(byte*)((((*(byte*)&local6 * 13) + *(byte*)(fp - 11)) + 0x7DF4)) & 15)) goto L_ABF6;    // $ABB2
        if (is_cell_passable(*(byte*)(fp - 11), *(byte*)&local6)) {    // $ABC1
        if ((*(byte*)((((*(byte*)&local6 * 13) + *(byte*)(fp - 11)) + 0x7DF4)) & 32)) goto L_ABF6;    // $ABD7
        set_target_cell(*(byte*)(fp - 11), *(byte*)&local6);    // $ABE2
        battle_target_unit = 0;    // $ABE7
        exec_battle_action(4, 3, 3, 236);    // $ABF0
        return 1;    // $ABF5
        }
        }
L_ABF6:
        *(byte*)&local7 = (*(byte*)&local7 + 1);    // $ABFA
    }
    }
    }
L_AC05:
    return 0;    // $AC06
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AC07
// $AC07 ai_try_fire_attack
// (body @ $AC0C)

word ai_try_fire_attack(word arg1) {
    if (call_in_bank(2, 238, 0xAD12, arg1)) {    // $AC18
    if (ai_try_recruit_officer()) {    // $AC1E
    exec_battle_action(8, 0, 6, 234);    // $AC27
    battle_target_unit = 0;    // $AC2C
    return 1;    // $AC30
    }
    }
L_AC31:
    return 0;    // $AC32
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AC33
// $AC33 animate_unit_move
// (body @ $AC38)

word animate_unit_move(word arg1, word arg2) {
    ai_try_unit_actions(*(byte*)&arg2, arg1);    // $AC3D
    call_in_bank(2, 243, 0xABC3, ((unsigned)*(byte*)((arg1 + 18)) >> 4), (*(byte*)((arg1 + 18)) & 15), 1);    // $AC57
    return call_in_bank(2, 243, has_adjacent_enemy, arg1, *(byte*)&arg2);    // $AC6B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AC6C
// $AC6C run_unit_ai_turn
// (body @ $AC71)

word run_unit_ai_turn(word arg1, word arg2) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $AC77
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $AC80
    set_active_unit_cell(*(byte*)(fp - 1), *(byte*)&local11);    // $AC8B
    draw_duel_intro(arg1);    // $AC90
    if (!(!(animate_unit_move(arg1, *(byte*)&arg2)))) return animate_unit_move(arg1, *(byte*)&arg2);    // $AC9D
    if (!(!(ai_attack_or_charge(arg1, *(byte*)(fp - 1), *(byte*)&local11)))) return ai_attack_or_charge(arg1, *(byte*)(fp - 1), *(byte*)&local11);    // $ACAE
    if (*(byte*)&arg2) goto L_ACEA;    // $ACB5
    if (((unsigned)ai_battle_target > (unsigned)5)) {    // $ACBD
    if (((unsigned)call_in_bank(2, 244, 0xA7F5, mem_7BF9, 0) < (unsigned)10)) {    // $ACD1
    if (list_has_undeployed(work_record)) {    // $ACDB
    battle_phase = 2;    // $ACDF
    }
    }
    }
L_ACEA:
    battle_dispatch_cmd(234, 5);    // $ACE6
    if (mem_7F61) {    // $ACED
    draw_duel_intro(arg1);    // $ACF1
    mem_7F61 = 0;    // $ACF6
    }
L_ACF9:
    if (!(!(ai_try_fire_attack(arg1)))) return ai_try_fire_attack(arg1);    // $ACFE
    if (!(!(ai_resolve_melee_decision(arg1, *(byte*)(fp - 1), *(byte*)&local11)))) return ai_resolve_melee_decision(arg1, *(byte*)(fp - 1), *(byte*)&local11);    // $AD0F
    call_in_bank(2, 238, 0xB229, 6, 1);    // $AD1C
    return register_unit_attack(0);    // $AD25
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AD26
// $AD26 run_ai_side_units
// (body @ $AD2B)

word run_ai_side_units(void) {
    local11 = ((mem_7F33 * 9) + 0x7BF5);    // $AD34
    if (*(word*)((local11 + 4))) goto L_AD40;    // $AD38
    mem_7F34 = 0;    // $AD3C
    return 0;    // $AD3F
L_AD40:
    build_retreat_targets(*(word*)((local11 + 4)));    // $AD44
    battle_dispatch_cmd(236, 4);    // $AD4C
    phi_val_ad90 = *(word*)((local11 + 4));    // $AD53
    while (local10) {    // $AD90
        call_in_bank(2, 240, 0xB32A);    // $AD5D
        battle_active_unit = local10;    // $AD62
        menu_state = *(word*)(local10);    // $AD67
        sub_99AF(local10);    // $AD6B
        battle_target_unit = 0;    // $AD70
        run_unit_ai_turn(battle_active_unit, mem_7F33);    // $AD7A
        if (post_command_check()) {    // $AD81
        mem_7F34 = 1;    // $AD85
        return 1;    // $AD88
        }
L_AD89:
        mem_7D1D = 0;    // $AD8A
        phi_val_ad90 = menu_state;    // $AD8D
        local10 = phi_val_ad90;    // $AD90
    }
    mem_7F34 = 0;    // $AD96
    return 0;    // $AD99
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AD9A
// $AD9A is_general_vulnerable
// (body @ $AD9F)

word is_general_vulnerable(word arg1) {
    local11 = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $ADA9
    return (((unsigned)*(word*)((local11 + 12)) < (unsigned)0x0BB8) && sub_97CA(((unsigned)*(byte*)((local11 + 18)) >> 4), (*(byte*)((local11 + 18)) & 15), 0));    // $ADCF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $ADD0
// $ADD0 has_adjacent_ally
// (body @ $ADD5)

word has_adjacent_ally(word arg1, word arg2, word arg3) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $AE2F
        *(byte*)&local11 = *(byte*)&arg1;    // $ADDC
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $ADE2
        if (!(sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1)))) goto L_AE2B;    // $ADF5
        if (!((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 15))) goto L_AE2B;    // $AE0A
        if ((!((*(word*)(((*(byte*)&arg3 * 9) + 0x7BF9)) != sub_9857(*(byte*)&local11, *(byte*)(fp - 3)))))) return 1;    // $AE26
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AE2F
    }
    return 0;    // $AE3B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AE3C
// $AE3C ai_move_to_safest_cell
// (body @ $AE41)

word ai_move_to_safest_cell(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 7) = *(byte*)&arg2;    // $AE44
    *(byte*)&local8 = *(byte*)&arg3;    // $AE4A
    goto L_AEF8;    // $AE4E
L_AE51:
    call_in_bank(2, 240, 0xB32A);    // $AE58
    *(byte*)&local10 = 6;    // $AE5D
    goto L_AED9;    // $AE61
L_AE64:
    *(byte*)(fp - 3) = *(byte*)((*(byte*)&local11 + 0x78FF));    // $AE6C
    *(byte*)(fp - 5) = *(byte*)&arg2;    // $AE72
    *(byte*)&local9 = *(byte*)&arg3;    // $AE78
    if (sub_95FF((fp - 5), &local9, *(byte*)(fp - 3))) {    // $AE8B
    if (call_in_bank(2, 244, 0xA8BC, *(byte*)(fp - 5), *(byte*)&local9, *(byte*)((arg1 + 17)))) goto L_AED5;    // $AEA6
    *(byte*)(fp - 9) = count_attackable_adjacent(*(byte*)(fp - 7), *(byte*)&local8, *(byte*)(fp - 5), *(byte*)&local9);    // $AEC1
    if (((unsigned)count_attackable_adjacent(*(byte*)(fp - 7), *(byte*)&local8, *(byte*)(fp - 5), *(byte*)&local9) < (unsigned)*(byte*)&local10)) {    // $AEC6
    *(byte*)&local10 = *(byte*)(fp - 9);    // $AECC
    *(byte*)&local7 = *(byte*)(fp - 3);    // $AED2
    }
    }
L_AED5:
L_AED9:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $AED9
    if (((unsigned)*(byte*)&local11 < (unsigned)6)) goto L_AE64;    // $AEE1
    sub_95FF(&arg2, &arg3, *(byte*)&local7);    // $AEF0
L_AEF8:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AEF8
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) goto L_AE51;    // $AF00
    return set_target_cell(*(byte*)&arg2, *(byte*)&arg3);    // $AF0F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AF10
// $AF10 ai_evaluate_attack
// (body @ $AF15)

word ai_evaluate_attack(word arg1, word arg2, word arg3) {
    *(byte*)&local10 = sub_996C(arg1);    // $AF1B
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA37E, sub_996C(arg1), 0);    // $AF2A
    *(byte*)&local11 = count_attackable_adjacent(*(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg2, *(byte*)&arg3);    // $AF41
    local8 = unit_combat_rating(arg1);    // $AF49
    local6 = *(word*)(((((*(byte*)&local10 == 2) ? 0 : 2) * 9) + 0x7BF9));    // $AF5E
    local7 = unit_combat_rating(local6);    // $AF64
    *(byte*)(fp - 3) = (((unsigned)arg1->troops > (unsigned)0x0BB8) ? 2 : 0);    // $AF74
    local9 = (*(byte*)&local11 * 0x03E8);    // $AF7E
    if (!(call_in_bank(2, 238, 0xAD12, arg1))) goto L_AFCC;    // $AF8B
    if (!(((unsigned)*(byte*)(fp - 1) > (unsigned)2))) goto L_AFCC;    // $AF93
    if (!(((local8 < local7) || ((unsigned)*(word*)((local6 + 12)) > (unsigned)arg1->troops)))) goto L_AFCC;    // $AFA5
    if (all_adjacent_blocked(*(byte*)&arg2, *(byte*)&arg3, arg1)) goto L_AFCC;    // $AFB5
    if (((unsigned)*(byte*)&local11 > (unsigned)*(byte*)(fp - 3))) goto L_AFD0;    // $AFC1
    if (((unsigned)arg1->troops < (unsigned)local9)) goto L_AFD0;    // $AFC9
L_AFCC:
    phi_ret_afd1 = 0;    // $AFCD
    goto L_AFD1;    // $AFCD
L_AFD0:
    phi_ret_afd1 = 1;    // $AFD0
L_AFD1:
    return phi_ret_afd1;    // $AFD1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AFD2
// $AFD2 is_captive_of
// (body @ $AFD7)

word is_captive_of(word arg1, word arg2) {
    return ((*(byte*)((arg1 + 2)) & 4) && (*(byte*)((arg1 + 10)) == *(byte*)((arg2 + 7))));    // $AFF0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $AFF1
// $AFF1 calc_recruit_score
// (body @ $AFF6)

word calc_recruit_score(word arg1) {
    *(byte*)(fp - 1) = ((((unsigned)(*(byte*)((arg1 + 8)) << 1) / (unsigned)3) + (call_in_bank(2, 238, 0xAD12, arg1) ? 18 : 8)) + ((unsigned)get_entity_namefield_byte(arg1, 0) / (unsigned)3));    // $B01F
    if ((*(byte*)((arg1 + 8)) == 100)) {    // $B028
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 7);    // $B031
    }
L_B034:
    return *(byte*)(fp - 1);    // $B037
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B038
// $B038 ai_try_recruit_officer
// (body @ $B03D)

word ai_try_recruit_officer(void) {
    battle_target_unit = 0;    // $B03E
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, battle_active_unit);    // $B04F
    *(word*)(fp - 5) = *(word*)(((((unsigned)*(byte*)(fp - 1) >> 2) << 1) + 0x7C19));    // $B05D
    if (!(((unsigned)*(word*)(((((unsigned)*(byte*)(fp - 1) >> 2) << 1) + 0x7C19)) < (unsigned)50))) goto L_B067;    // $B062
    return 0;    // $B066
L_B067:
    *(byte*)&local11 = min16(100, *(word*)(fp - 5));    // $B06F
    *(word*)(fp - 5) = min16((isqrt(*(word*)(fp - 5)) / 3), 30);    // $B081
    phi_val_b0f2 = ((((*(byte*)(fp - 1) & 1) ? 2 : 0) * 9) + 0x7BF9);    // $B096
    goto L_B0F2;    // $B096
L_B099:
    if (is_list_head(*(word*)(fp - 7))) goto L_B0F0;    // $B09F
    if (is_captive_of(*(word*)(fp - 7), battle_active_unit)) goto L_B0E9;    // $B0AB
    if ((*(byte*)((*(word*)(fp - 7) + 3)) & 240)) goto L_B0E9;    // $B0B6
    *(byte*)(fp - 3) = calc_recruit_score(*(word*)(fp - 7));    // $B0C3
    if (!(((unsigned)calc_recruit_score(*(word*)(fp - 7)) < (unsigned)*(byte*)&local11))) goto L_B0F0;    // $B0C8
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)((*(word*)(fp - 5) + 97) - *(byte*)(fp - 3))) ? 1 : 0))) goto L_B0F0;    // $B0E6
L_B0E9:
    battle_target_unit = *(word*)(fp - 7);    // $B0EB
    return 1;    // $B0EF
L_B0F0:
    phi_val_b0f2 = *(word*)(fp - 7);    // $B0F0
L_B0F2:
    *(word*)(fp - 7) = *(word*)(phi_val_b0f2);    // $B0F3
    if (*(word*)(fp - 7)) goto L_B099;    // $B0F7
    return 0;    // $B0FB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B0FC
// $B0FC has_nearby_ally_general
// (body @ $B101)

word has_nearby_ally_general(void) {
    goto L_B147;    // $B102
L_B105:
    *(byte*)&local11 = *(byte*)((*(byte*)(fp - 1) + 0x7D24));    // $B10D
    if (((unsigned)*(byte*)&local11 < (unsigned)4)) {    // $B115
    phi_val_b13d = ((*(byte*)&local11 * 9) + 0x7BF9);    // $B121
    goto L_B13D;    // $B121
L_B124:
    if (!(has_adjacent_cell_type(((unsigned)*(byte*)((local10 + 18)) >> 4), (*(byte*)((local10 + 18)) & 15), 6))) return 1;    // $B137
    phi_val_b13d = local10;    // $B13C
L_B13D:
    local10 = *(word*)(phi_val_b13d);    // $B13E
    if (local10) goto L_B124;    // $B140
    }
L_B143:
L_B147:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B147
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) goto L_B105;    // $B14F
    return 0;    // $B153
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B154
// $B154 ai_move_toward_target
// (body @ $B159)

word ai_move_toward_target(word arg1) {
    if ((*(byte*)((((ai_move_row * 13) + ai_move_col) + 0x7DF4)) & 15)) goto L_B197;    // $B16B
    if (call_in_bank(2, 244, 0xA8BC, ai_move_col, ai_move_row, *(byte*)((arg1 + 17)))) goto L_B197;    // $B186
    set_target_cell(ai_move_col, ai_move_row);    // $B191
    return 1;    // $B196
L_B197:
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $B20C
        *(byte*)&local10 = remap_dir_by_wind(hazard_param_b, *(byte*)(fp - 1));    // $B1A7
        *(byte*)&local11 = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $B1B0
        *(byte*)(fp - 3) = (*(byte*)((arg1 + 18)) & 15);    // $B1B9
        if (sub_95FF(&local11, (fp - 3), *(byte*)&local10)) {    // $B1CC
        if (has_adjacent_cell_type(*(byte*)&local11, *(byte*)(fp - 3), 6)) {    // $B1DC
        if (call_in_bank(2, 244, 0xA8BC, *(byte*)&local11, *(byte*)(fp - 3), *(byte*)((arg1 + 17)))) goto L_B208;    // $B1F7
        set_target_cell(*(byte*)&local11, *(byte*)(fp - 3));    // $B202
        return 1;    // $B207
        }
        }
L_B208:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B20C
    }
    return 0;    // $B218
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B219
// $B219 apply_battle_ploy
// (body @ $B21E)

word apply_battle_ploy(word arg1, word arg2) {
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA31A, *(byte*)&arg2, arg1);    // $B22A
    // ext_op ext_store_a_at_pop
    // ext_op ext_pop_to_a
    // ext_op ext_pop_to_b
    // ext_op ext_cmp_gt32
    return call_in_bank(2, 244, 0xA31A, (*(byte*)&arg2 ? 0 : 2), 0);    // $B258
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B259
// $B259 classify_officer_stats
// (body @ $B25E)

word classify_officer_stats(word arg1) {
    *(byte*)(fp - 1) = *(byte*)((arg1 + 4));    // $B261
    *(byte*)&local11 = *(byte*)((arg1 + 5));    // $B267
    if ((!(((unsigned)min16(*(byte*)(fp - 1), *(byte*)&local11) <= (unsigned)70)))) return 0;    // $B279
    if ((!(((unsigned)max16(*(byte*)(fp - 1), *(byte*)&local11) >= (unsigned)50)))) return 1;    // $B28D
    if ((!(((unsigned)*(byte*)(fp - 1) <= (unsigned)70)))) return 2;    // $B298
    if ((!(((unsigned)*(byte*)&local11 <= (unsigned)70)))) return 3;    // $B2A3
    return (((unsigned)*(byte*)(fp - 1) > (unsigned)*(byte*)&local11) ? 4 : 5);    // $B2B9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B2BA
// $B2BA is_cell_passable
// (body @ $B2BF)

word is_cell_passable(word arg1, word arg2) {
    return !(((*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7D58)) == 4) || (hazard_param_a == 3)));    // $B2E1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B2E2
// $B2E2 ai_should_duel
// (body @ $B2E7)

word ai_should_duel(word arg1, word arg2, word arg3) {
    if (!(is_cell_passable(((unsigned)*(byte*)((battle_target_unit + 18)) >> 4), (*(byte*)((battle_target_unit + 18)) & 15)))) goto L_B373;    // $B2FD
    if ((call_in_bank(2, 244, 0xA82B, arg1) & 12)) {    // $B30E
    } else {
    }
L_B31A:
    *(byte*)(fp - 1) = classify_officer_stats(arg1);    // $B31A
    *(byte*)&local11 = classify_officer_stats(battle_target_unit);    // $B324
    if (!((!(((unsigned)arg2 < (unsigned)0x01F4)) || !(((unsigned)arg2 < (unsigned)arg3))))) goto L_B34D;    // $B332
    if ((arg1 == mem_7BF9)) {    // $B33A
    if ((*(byte*)(fp - 1) != 3)) goto L_B34D;    // $B342
    if ((*(byte*)&local11 != 2)) {    // $B34A
L_B34D:
    return 1;    // $B34E
    }
    }
L_B34F:
    if (!(((unsigned)arg2 < (unsigned)arg3))) goto L_B373;    // $B352
    if ((!((((unsigned)vm_rng_mod(100) >= (unsigned)*(byte*)((*(byte*)(fp - 1) + 0xBC52))) ? 1 : 0)))) return 1;    // $B36E
    return 0;    // $B374
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B375
// $B375 has_free_adjacent
// (body @ $B37A)

word has_free_adjacent(word arg1, word arg2) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $B3BA
        *(byte*)&local11 = *(byte*)&arg1;    // $B381
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $B387
        if (!(sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1)))) goto L_B3B6;    // $B39A
        if (!(!(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&local11, *(byte*)(fp - 3))))) return 1;    // $B3B1
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B3BA
    }
    return 0;    // $B3C6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B3C7
// $B3C7 set_target_cell
// (body @ $B3CC)

word set_target_cell(word arg1, word arg2) {
    melee_target_col = *(byte*)&arg1;    // $B3CF
    melee_target_row = *(byte*)&arg2;    // $B3D5
    return *(byte*)&arg2;    // $B3D8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B3D9
// $B3D9 find_attackable_adjacent
// (body @ $B3DE)

word find_attackable_adjacent(word arg1, word arg2, word arg3) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $B44D
        *(byte*)&local11 = *(byte*)&arg2;    // $B3E5
        *(byte*)(fp - 3) = *(byte*)&arg3;    // $B3EB
        if (sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1))) {    // $B3FE
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 15)) {    // $B413
        if (sub_9A1E(*(byte*)&arg2, *(byte*)&arg3, *(byte*)&local11, *(byte*)(fp - 3))) {    // $B42A
        local9 = sub_9857(*(byte*)&local11, *(byte*)(fp - 3));    // $B439
        if (can_attack(arg1, sub_9857(*(byte*)&local11, *(byte*)(fp - 3)))) {    // $B440
        battle_target_unit = local9;    // $B444
        return 1;    // $B448
        }
        }
        }
        }
L_B449:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B44D
    }
    return 0;    // $B459
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B45A
// $B45A ai_pick_move_target
// (body @ $B45F)

word ai_pick_move_target(word arg1) {
    battle_target_unit = 0;    // $B460
    *(byte*)(fp - 11) = sub_996C(arg1);    // $B468
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $B471
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $B47A
    *(byte*)&local8 = call_in_bank(2, 244, 0xA82B, arg1);    // $B489
    *(byte*)(fp - 9) = ((*(byte*)(fp - 11) == 1) ? 2 : 8);    // $B499
    *(byte*)&local7 = ((*(byte*)(fp - 11) == 1) ? 1 : 32);    // $B4AA
    if (!((*(byte*)&local8 & 10))) goto L_B4DE;    // $B4B2
    if (!((*(byte*)&local8 == *(byte*)(fp - 9)))) goto L_B4DE;    // $B4BE
    if (!((mem_7C5F & *(byte*)&local7))) goto L_B4DE;    // $B4CA
    if (!(!(find_attackable_adjacent(arg1, *(byte*)(fp - 1), *(byte*)&local11)))) return find_attackable_adjacent(arg1, *(byte*)(fp - 1), *(byte*)&local11);    // $B4DA
    *(byte*)(fp - 5) = 0;    // $B4DF
    *(byte*)(fp - 7) = 0;    // $B4E3
    while (((unsigned)*(byte*)(fp - 5) < (unsigned)6)) {    // $B5C5
        *(byte*)&local6 = *(byte*)((*(byte*)(fp - 5) + 0x78FF));    // $B4F1
        *(byte*)(fp - 3) = *(byte*)(fp - 1);    // $B4F7
        *(byte*)&local10 = *(byte*)&local11;    // $B4FD
        if (sub_95FF((fp - 3), &local10, *(byte*)&local6)) {    // $B510
        if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 15)) {    // $B525
        if (sub_9A1E(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local10)) goto L_B5BE;    // $B53C
        if (!((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 128))) goto L_B570;    // $B553
        if ((((unsigned)vm_rng_mod(100) < (unsigned)(difficulty * 20)) ? 1 : 0)) {    // $B56D
L_B570:
        local5 = sub_9857(*(byte*)(fp - 3), *(byte*)&local10);    // $B57C
        if (call_in_bank(2, 238, 0xAD12, local5)) {    // $B589
        battle_target_unit = local5;    // $B58D
        return local5;    // $B590
        }
L_B591:
        *(byte*)&local9 = count_attackable_adjacent(*(byte*)(fp - 3), *(byte*)&local10, *(byte*)(fp - 3), *(byte*)&local10);    // $B5A5
        if (((unsigned)*(byte*)(fp - 7) < (unsigned)*(byte*)&local9)) {    // $B5B1
        battle_target_unit = local5;    // $B5B5
        *(byte*)(fp - 7) = *(byte*)&local9;    // $B5BB
        }
        }
        }
        }
L_B5BE:
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $B5C2
    }
    return ((unsigned)*(byte*)(fp - 5) < (unsigned)6);    // $B5CD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B5CE
// $B5CE all_adjacent_blocked
// (body @ $B5D3)

word all_adjacent_blocked(word arg1, word arg2, word arg3) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $B617
        *(byte*)&local11 = *(byte*)&arg1;    // $B5DA
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $B5E0
        if (!(sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1)))) goto L_B613;    // $B5F3
        if (!(call_in_bank(2, 244, 0xA8BC, *(byte*)&local11, *(byte*)(fp - 3), *(byte*)((arg3 + 17))))) return 0;    // $B60E
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B617
    }
    return 1;    // $B623
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B624
// $B624 has_adjacent_cell_type
// (body @ $B629)

word has_adjacent_cell_type(word arg1, word arg2, word arg3) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $B66B
        *(byte*)&local11 = *(byte*)&arg1;    // $B630
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $B636
        if (!(sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1)))) goto L_B667;    // $B649
        if ((!((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58)) != *(byte*)&arg3)))) return 1;    // $B662
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B66B
    }
    return 0;    // $B677
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B678
// $B678 remap_dir_by_wind
// (body @ $B67D)

word remap_dir_by_wind(word arg1, word arg2) {
    if ((*(byte*)&arg1 == 6)) {    // $B682
    } else {
    }
L_B69C:
    return *(byte*)((((*(byte*)&arg1 * 6) + *(byte*)&arg2) + 0xBC59));    // $B69E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B69F
// $B69F redraw_units
// (body @ $B6A4)

word redraw_units(word arg1, word arg2, word arg3) {
    if ((!((*(byte*)&arg3 == 255)))) return call_in_bank(2, 238, 0xADB2, ((*(byte*)&arg3 == 1) ? arg2 : arg1));    // $B6AB
    call_in_bank(2, 238, 0xADB2, arg1);    // $B6D0
    return call_in_bank(2, 238, 0xADB2, arg2);    // $B6E0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B6E1
// $B6E1 duel_outcome
// (body @ $B6E6)

word duel_outcome(word arg1, word arg2) {
    if ((!(((unsigned)arg1->troops >= (unsigned)mem_7D16)))) return (((unsigned)arg2->troops < (unsigned)mem_7D18) ? 2 : 1);    // $B6ED
    return (((unsigned)arg2->troops < (unsigned)mem_7D18) ? 0 : 255);    // $B711
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B712
// $B712 apply_duel_result
// (body @ $B717)

word apply_duel_result(word arg1, word arg2, word arg3, word arg4, word arg5) {
    *(byte*)&local9 = 0;    // $B718
    *(byte*)(fp - 5) = 0;    // $B71B
    local11 = arg1->field_19;    // $B722
    local10 = arg2->field_19;    // $B727
    eliminate_unit(arg1, arg2, *(byte*)&arg4, *(byte*)&arg5);    // $B732
    arg2->troops = (arg2->troops - arg3);    // $B73D
    if ((arg1->field_19 == 1)) {    // $B745
    arg1->field_19 = local11;    // $B74D
    *(byte*)(fp - 5) = 1;    // $B74F
    }
L_B752:
    if ((arg2->field_19 == 1)) {    // $B759
    arg2->field_19 = local10;    // $B761
    *(byte*)&local9 = 1;    // $B763
    }
L_B766:
    announce_unit_result(arg1, arg2, *(byte*)&arg5);    // $B76C
    if (*(byte*)(fp - 5)) {    // $B773
    arg1->field_19 = -1;    // $B77C
    }
L_B77D:
    phi_ret_b78a = *(byte*)&local9;    // $B780
    if (phi_ret_b78a) {    // $B780
    arg2->field_19 = -1;    // $B789
    phi_ret_b78a = -1;    // $B789
    }
L_B78A:
    return phi_ret_b78a;    // $B78A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B78B
// $B78B resolve_duel
// (body @ $B790)

word resolve_duel(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)&local8 = 0;    // $B791
    if (!(*(byte*)&arg4)) goto L_B836;    // $B797
    if (is_unit_active(arg2)) {    // $B79F
    } else {
    }
L_B7AA:
    arg3 = arg3;    // $B7AD
L_B7AE:
L_B7AF:
    *(word*)(fp - 7) = 1;    // $B7AF
    local11 = unit_combat_rating(arg1);    // $B7B6
    local10 = unit_combat_rating(arg2);    // $B7BC
    mem_7D16 = (-calc_melee_damage(local11, local10, attack_result_a, arg3, arg2));    // $B7CA
    mem_7D18 = (-calc_melee_damage(local10, local11, attack_result_b, *(word*)(fp - 7), arg1));    // $B7DB
    reduce_unit_troops(arg1, scale_pct(min16(arg1->troops, mem_7D16), calc_loyalty_pct(arg1)));    // $B7F6
    reduce_unit_troops(arg2, scale_pct(min16(arg2->troops, mem_7D18), calc_loyalty_pct(arg2)));    // $B812
    if ((battle_action_type != 4)) goto L_B84C;    // $B81B
L_B836:
    if (is_unit_active(arg2)) goto L_B7AE;    // $B83B
    goto L_B7AF;    // $B841
    if ((((unsigned)vm_rng_mod(100) < (unsigned)(100 - *(byte*)((arg1 + 4)))) ? difficulty : 0)) {    // $B845
    *(byte*)&local8 = 1;    // $B849
    }
L_B84C:
    *(byte*)(fp - 5) = duel_outcome(arg1, arg2);    // $B852
    switch (duel_outcome(arg1, arg2)) {    // $B855
        case 0: goto L_B86A;    // $B855
        case 1: goto L_B87C;    // $B855
        case 2: goto L_B889;    // $B855
        case 255: goto L_B89C;    // $B855
        default: goto L_B878;    // $B855
    }    // $B855
L_B86A:
L_B872:
    phi_b874_0 = arg2;    // $B873
    phi_b874_1 = arg1;    // $B873
    phi_b874_2 = mem_7D16;    // $B873
    phi_b874_3 = 1;    // $B873
    phi_b874_4 = *(byte*)&local8;    // $B873
L_B874:
L_B878:
    apply_duel_result(phi_b874_0, phi_b874_1, phi_b874_2, phi_b874_3, phi_b874_4);    // $B874
    return *(byte*)(fp - 5);    // $B87B
L_B87C:
    phi_b874_0 = arg1;    // $B886
    phi_b874_1 = arg2;    // $B886
    phi_b874_2 = mem_7D18;    // $B886
    phi_b874_3 = 1;    // $B886
    phi_b874_4 = *(byte*)&local8;    // $B886
    goto L_B874;    // $B886
L_B889:
    *(byte*)((arg1 + 16)) = 100;    // $B88F
    goto L_B872;    // $B899
L_B89C:
    arg2->troops = (arg2->troops - mem_7D18);    // $B8A5
    arg1->troops = (arg1->troops - mem_7D16);    // $B8AF
    goto L_B878;    // $B8B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B8B3
// $B8B3 roll_terrain_attack
// (body @ $B8B8)

word roll_terrain_attack(word arg1, word arg2) {
    *(byte*)(fp - 1) = terrain_attack_base(*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7D58)));    // $B8CD
    if ((!(((hazard_param_a != 3) || !(*(byte*)(fp - 1)))))) return 0;    // $B8DB
    if ((*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 15)) {    // $B8F2
    *(byte*)(fp - 1) = calc_attack_strength(*(byte*)(fp - 1), *(byte*)&arg1, *(byte*)&arg2);    // $B905
    }
L_B908:
    return (((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)(fp - 1)) ? 1 : 0);    // $B91C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B91D
// $B91D relink_unit_list
// (body @ $B922)

word relink_unit_list(word arg1, word arg2) {
    local11 = *(word*)(arg2);    // $B924
    local10 = list_find(arg1->list_next, arg2);    // $B935
    if (local10) goto L_B940;    // $B937
    goto L_B941;    // $B93D
L_B940:
L_B941:
    *(word*)(local10) = local11;    // $B942
    return local11;    // $B943
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B944
// $B944 draw_unit_label
// (body @ $B949)

word draw_unit_label(word arg1, word arg2) {
    set_cursor_xy_signed(((((unsigned)*(byte*)&arg2 / (unsigned)6) * 13) + 54), ((((unsigned)*(byte*)&arg2 % (unsigned)6) << 4) + 24));    // $B95D
    return draw_fmt_mode1_c69d(0xBC7D, draw_entity_name(arg1, 0), arg1->troops);    // $B973
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B974
// $B974 try_move_active_unit
// (body @ $B979)

word try_move_active_unit(word arg1, word arg2) {
    if (!(!(cell_blocks_unit(arg2, battle_cursor_col, battle_cursor_row)))) return 0;    // $B986
    *(byte*)((arg1 + 17)) = 0;    // $B990
    *(byte*)((arg1 + 18)) = ((battle_cursor_col << 4) | battle_cursor_row);    // $B9A0
    return 1;    // $B9A2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $B9A3
// $B9A3 pan_battle_view
// (body @ $B9A8)

word pan_battle_view(void) {
    *(byte*)(fp - 1) = battle_cursor_col;    // $B9AB
    *(byte*)&local11 = battle_cursor_row;    // $B9B1
    switch (mem_7F2D) {    // $B9B7
    case 0:
        if (!((!(((unsigned)*(byte*)(fp - 1) <= (unsigned)4)) || !(((unsigned)*(byte*)&local11 <= (unsigned)6))))) goto L_B9FE;    // $B9D3
        if (!((!(((unsigned)*(byte*)(fp - 1) >= (unsigned)5)) || (!(((unsigned)*(byte*)(fp - 1) <= (unsigned)6)) || !(((unsigned)*(byte*)&local11 <= (unsigned)5)))))) goto L_B9FE;    // $B9EB
        if (!((*(byte*)(fp - 1) == 7))) goto L_BADA;    // $B9F3
        if (!(((unsigned)*(byte*)&local11 <= (unsigned)4))) goto L_BADA;    // $B9FB
L_B9FE:
        mem_7F2D = 3;    // $B9FF
        return 1;    // $BA03
    case 1:
        if (!((!(((unsigned)*(byte*)(fp - 1) >= (unsigned)7)) || ((*(byte*)(fp - 1) & 1) || !(((unsigned)*(byte*)&local11 <= (unsigned)6)))))) goto L_BA56;    // $BA19
        if (!((!(((unsigned)*(byte*)(fp - 1) >= (unsigned)7)) || (!(((*(byte*)(fp - 1) & 1) == 1)) || !(((unsigned)*(byte*)&local11 <= (unsigned)5)))))) goto L_BA56;    // $BA33
        if (!((!((*(byte*)(fp - 1) == 6)) || !(((unsigned)*(byte*)&local11 <= (unsigned)5))))) goto L_BA56;    // $BA43
        if (!((*(byte*)(fp - 1) == 5))) goto L_BADA;    // $BA4B
        if (!(((unsigned)*(byte*)&local11 <= (unsigned)4))) goto L_BADA;    // $BA53
L_BA56:
        mem_7F2D = 2;    // $BA57
        return 1;    // $BA5B
    case 2:
        if (!((!(((unsigned)*(byte*)(fp - 1) <= (unsigned)5)) || !(((unsigned)*(byte*)&local11 >= (unsigned)5))))) goto L_BA84;    // $BA69
        if (!(((unsigned)*(byte*)(fp - 1) >= (unsigned)6))) goto L_BADA;    // $BA71
        if (!(((unsigned)*(byte*)(fp - 1) <= (unsigned)7))) goto L_BADA;    // $BA79
        if (!(((unsigned)*(byte*)&local11 >= (unsigned)6))) goto L_BADA;    // $BA81
L_BA84:
        mem_7F2D = 1;    // $BA85
        return 1;    // $BA89
    case 3:
        if (!((!(((unsigned)*(byte*)(fp - 1) >= (unsigned)7)) || ((*(byte*)(fp - 1) & 1) || !(((unsigned)*(byte*)&local11 >= (unsigned)5)))))) goto L_BAD4;    // $BA9F
        if (!((!(((unsigned)*(byte*)(fp - 1) >= (unsigned)7)) || (!(((*(byte*)(fp - 1) & 1) == 1)) || !(((unsigned)*(byte*)&local11 >= (unsigned)4)))))) goto L_BAD4;    // $BAB9
        if (((unsigned)*(byte*)(fp - 1) >= (unsigned)5)) {    // $BAC1
        if (((unsigned)*(byte*)(fp - 1) <= (unsigned)6)) {    // $BAC9
        if (((unsigned)*(byte*)&local11 >= (unsigned)6)) {    // $BAD1
L_BAD4:
        mem_7F2D = 0;    // $BAD5
        return 1;    // $BAD9
        }
        }
        }
    default:
L_BADA:
        return 0;    // $BADB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BADC
// $BADC recenter_battle_window
// (body @ $BAE1)

word recenter_battle_window(void) {
    call_in_bank(2, 244, 0xA565, (fp - 1), &local11, 12, 10);    // $BAF2
    return move_window(*(byte*)(fp - 1), *(byte*)&local11);    // $BB09
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BB0A
// $BB0A pan_and_recenter
// (body @ $BB0F)

word pan_and_recenter(void) {
    phi_ret_bb18 = pan_battle_view();    // $BB12
    if (phi_ret_bb18) {    // $BB12
    phi_ret_bb18 = recenter_battle_window();    // $BB15
    }
L_BB18:
    return phi_ret_bb18;    // $BB18
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BB19
// $BB19 button_to_direction
// (body @ $BB1E)

word button_to_direction(word arg1, word arg2) {
    switch (*(byte*)&arg1) {    // $BB21
    case 16:
        return 4;    // $BB37
    case 32:
        return 1;    // $BB39
    case 64:
        if (!(!((*(byte*)&arg2 & 1)))) return 3;    // $BB3F
        return 0;    // $BB45
    case 128:
        if (!(!((*(byte*)&arg2 & 1)))) return 5;    // $BB4B
        return 2;    // $BB51
    default:
        return -1;    // $BB54
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BB55
// $BB55 read_move_direction
// (body @ $BB5A)

word read_move_direction(word arg1) {
    goto L_BB61;    // $BB5A
L_BB5D:
    mem_7F32 = 1;    // $BB5E
L_BB61:
    *(byte*)(fp - 1) = read_button(0);    // $BB66
    if (!(read_button(0))) goto L_BB5D;    // $BB69
    if (mem_7F32) {    // $BB6F
    goto L_BB81;    // $BB74
L_BB77:
    return 13;    // $BB78
L_BB79:
    if (!(*(word*)(fp - 3))) goto L_BB8B;    // $BB7B
L_BB81:
    *(word*)(fp - 3) = (*(word*)(fp - 3) - 1);    // $BB81
    if (read_button(0)) goto L_BB79;    // $BB88
L_BB8B:
    mem_7F32 = 0;    // $BB8C
    }
L_BB8F:
    if ((*(byte*)(fp - 1) == 1)) goto L_BB77;    // $BB94
    if ((!((*(byte*)(fp - 1) != 2)))) return 48;    // $BB9C
    *(byte*)(fp - 1) = button_to_direction(*(byte*)(fp - 1), *(byte*)&arg1);    // $BBAE
    if (!((*(byte*)(fp - 1) != 255))) goto L_BB61;    // $BBB8
    return *(byte*)(fp - 1);    // $BBBE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BBBF
// $BBBF player_move_unit_input
// (body @ $BBC4)

word player_move_unit_input(word arg1, word arg2) {
    mem_7F32 = 1;    // $BBC5
    *(byte*)&local11 = -1;    // $BBCA
    while (1) {    // $BBCD
L_BBCD:
        call_in_bank(2, 238, 0xB014, 1);    // $BBD5
        wait_n_frames(10);    // $BBDA
        *(byte*)(fp - 1) = read_move_direction(battle_cursor_col);    // $BBE6
        if (((*(byte*)&local11 % 3) != (*(byte*)(fp - 1) % 3))) {    // $BBF6
        mem_7F32 = 1;    // $BBFA
        }
L_BBFD:
        *(byte*)&local11 = *(byte*)(fp - 1);    // $BC00
        call_in_bank(2, 238, 0xB014, 0);    // $BC0B
        if ((!((*(byte*)(fp - 1) != 13)))) return try_move_active_unit(arg1, arg2);    // $BC14
        sub_95FF(battle_cursor_col, battle_cursor_row, *(byte*)(fp - 1));    // $BC28
        pan_and_recenter(battle_cursor_col, battle_cursor_row);    // $BC34
        continue;    // $BC38
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BE03
// $BE03 battle_setup_province_flags
// (body @ $BE08)

word battle_setup_province_flags(void) {
    local10 = 0x73F4;    // $BE0B
    *(byte*)(fp - 5) = 0;    // $BE0D
    while (((unsigned)*(byte*)(fp - 5) < (unsigned)41)) {    // $BE33
        if (roll_percent(70)) {    // $BE19
        *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 2);    // $BE24
        }
L_BE25:
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $BE29
        local10 = (local10 + 25);    // $BE30
    }
    return vm_syscall(7, 2, 3, 5, 3, 0, 0);    // $BE47
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BE48
// $BE48 inc_clamp_100
// (body @ $BE4D)

word inc_clamp_100(word arg1) {
    if (((unsigned)*(byte*)&arg1 < (unsigned)100)) {    // $BE53
    *(byte*)&arg1 = (*(byte*)&arg1 + 1);    // $BE5A
    }
L_BE5D:
    return *(byte*)&arg1;    // $BE60
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BE61
// $BE61 dec_clamp
// (body @ $BE66)

word dec_clamp(word arg1, word arg2) {
    if (((unsigned)*(byte*)&arg1 > (unsigned)*(byte*)&arg2)) {    // $BE6F
    *(byte*)&arg1 = (*(byte*)&arg1 - 1);    // $BE76
    }
L_BE79:
    return *(byte*)&arg1;    // $BE7C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BE7D
// $BE7D draw_battle_legend
// (body @ $BE82)

word draw_battle_legend(void) {
    local11 = 33;    // $BE84
    phi_val_bec4 = 0;    // $BE86
    goto L_BEC4;    // $BE86
L_BE89:
    local9 = (((local10 & 7) << 1) + 8);    // $BE8E
    local8 = ((((unsigned)local10 >> 3) << 1) + 11);    // $BE94
    local7 = (local11 & 255);    // $BE9A
    local6 = ((unsigned)(local11 & 0xFF00) > (unsigned)8);    // $BEA2
    vm_syscall(7, local9, local8, 1, 1, local7, local6);    // $BEAA
    switch (local10) {    // $BEAF
        case 25: goto L_BEC0;    // $BEAF
        case 26: goto L_BEDC;    // $BEAF
        case 27: goto L_BEE0;    // $BEAF
        case 28: goto L_BEE4;    // $BEAF
        case 29: goto L_BEE8;    // $BEAF
        default: goto L_BEEE;    // $BEAF
    }    // $BEAF
L_BEC0:
    phi_val_bec1 = 14;    // $BEC0
L_BEC1:
    local11 = phi_val_bec1;    // $BEC1
    phi_val_bec4 = (local10 + 1);    // $BEC3
L_BEC4:
    local10 = phi_val_bec4;    // $BEC4
    if (((unsigned)local10 < (unsigned)32)) goto L_BE89;    // $BEC9
    set_cursor_clamped(22, 17);    // $BED0
    return read_button_p0(msg_end);    // $BEDB
L_BEDC:
    phi_val_bec1 = 7;    // $BEDD
    goto L_BEC1;    // $BEDD
L_BEE0:
    phi_val_bec1 = 12;    // $BEE1
    goto L_BEC1;    // $BEE1
L_BEE4:
    phi_val_bec1 = 13;    // $BEE5
    goto L_BEC1;    // $BEE5
L_BEE8:
    phi_val_bec1 = 226;    // $BEEB
    goto L_BEC1;    // $BEEB
L_BEEE:
    phi_val_bec1 = (local11 + 1);    // $BEF0
    goto L_BEC1;    // $BEF0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank09.asm sub $BEF3
// $BEF3 shift_string_chars
// (body @ $BEF8)

word shift_string_chars(word arg1) {
    while (*(byte*)(arg1)) {    // $BF06
        *(byte*)(arg1) = (*(byte*)(arg1) + 32);    // $BF02
        arg1 = (arg1 + 1);    // $BF05
    }
    return *(byte*)(arg1);    // $BF0B
}
