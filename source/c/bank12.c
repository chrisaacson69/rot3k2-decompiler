// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A003
// $A003 relink_conquered_units
// (body @ $A008)

word relink_conquered_units(word arg1) {
    if (arg1->general) goto L_A031;    // $A00B
    arg1->general = *(word*)((arg1->list_next + 2));    // $A016
    *(word*)(fp - 5) = *(word*)((arg1->list_next + 2));    // $A017
    relink_unit_list(arg1->list_next, *(word*)((arg1->list_next + 2)));    // $A02A
    goto L_A042;    // $A02E
L_A031:
    *(word*)(fp - 5) = list_tail(arg1->general);    // $A040
L_A042:
    *(word*)(fp - 3) = 0x7A0F;    // $A045
    *(byte*)(fp - 1) = 0;    // $A048
    goto L_A0A3;    // $A04B
L_A04E:
    if (!(*(byte*)((*(byte*)(fp - 1) + 0x7926)))) goto L_A094;    // $A056
    relink_unit_list(arg1->list_next, *(word*)(*(word*)(fp - 3)));    // $A068
    if (!(is_list_head(*(word*)(*(word*)(fp - 3))))) goto L_A089;    // $A074
    *(word*)(*(word*)(*(word*)(fp - 3))) = arg1->general;    // $A07E
    arg1->general = *(word*)(*(word*)(fp - 3));    // $A085
    goto L_A094;    // $A086
L_A089:
    *(word*)(*(word*)(fp - 5)) = *(word*)(*(word*)(fp - 3));    // $A08E
    *(word*)(fp - 5) = *(word*)(*(word*)(fp - 3));    // $A092
L_A094:
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 2);    // $A097
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A09F
L_A0A3:
    if (*(word*)(*(word*)(fp - 3))) goto L_A04E;    // $A0A6
    *(word*)(*(word*)(fp - 5)) = 0;    // $A0AC
    return 0;    // $A0AD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A0AE
// $A0AE ai_pick_deploy_cell
// (body @ $A0B3)

word ai_pick_deploy_cell(word arg1, word arg2) {
    *(byte*)(fp - 1) = 0;    // $A0B4
    *(byte*)&local9 = 255;    // $A0BA
    *(byte*)&local8 = 0;    // $A0BE
    while ((*(byte*)((*(byte*)(fp - 1) + 0x7D42)) != 255)) {    // $A163
        *(byte*)&local11 = ((unsigned)*(byte*)((*(byte*)(fp - 1) + 0x7D42)) >> 4);    // $A0CE
        *(byte*)(fp - 3) = (*(byte*)((*(byte*)(fp - 1) + 0x7D42)) & 15);    // $A0DB
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 15)) goto L_A15C;    // $A0F0
        *(byte*)(fp - 7) = *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7863));    // $A103
        if (((unsigned)*(byte*)(fp - 7) > (unsigned)*(byte*)&local9)) goto L_A15C;    // $A10F
        if ((!((*(byte*)(fp - 7) == *(byte*)&local9)) || !(((unsigned)*(byte*)&local8 > (unsigned)*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58)))))) {    // $A134
        *(byte*)&local8 = *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58));    // $A147
        *(byte*)&local9 = *(byte*)(fp - 7);    // $A14D
        *(byte*)&local10 = *(byte*)&local11;    // $A153
        *(byte*)(fp - 5) = *(byte*)(fp - 3);    // $A159
        }
L_A15C:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A160
    }
    if ((*(byte*)&local9 != 255)) {    // $A179
    set_cell_flag(*(byte*)&local10, *(byte*)(fp - 5), *(byte*)&arg1);    // $A188
    *(byte*)((arg2 + 18)) = ((*(byte*)&local10 << 4) | *(byte*)(fp - 5));    // $A19B
    if (((unsigned)mem_7D00 < (unsigned)55)) goto L_A1D0;    // $A1A2
    if (((unsigned)*(word*)((ai_path_cursor + 12)) < (unsigned)0x03E8)) goto L_A1D0;    // $A1AE
    if ((*(byte*)((((*(byte*)(fp - 5) * 13) + *(byte*)&local10) + 0x7D58)) == 1)) goto L_A1DA;    // $A1C3
    if (((unsigned)arg2->troops > (unsigned)0x05DB)) {    // $A1CD
L_A1D0:
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 128);    // $A1D9
    }
L_A1DA:
    return 1;    // $A1DB
    }
L_A1DC:
    return 0;    // $A1DD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A1DE
// $A1DE ai_pick_approach_cell
// (body @ $A1E3)

word ai_pick_approach_cell(word arg1, word arg2) {
    *(byte*)(fp - 7) = call_in_bank(2, 244, 0xA7F5, ai_path_cursor, 0);    // $A1F2
    *(byte*)(fp - 9) = call_in_bank(2, 244, 0xA7F5, mem_7BF9, 0);    // $A204
    *(byte*)&local8 = (80 - (*(byte*)(fp - 7) * 10));    // $A211
    *(byte*)&local9 = 255;    // $A217
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $A273
        *(byte*)(fp - 3) = ai_move_col;    // $A221
        *(byte*)&local10 = ai_move_row;    // $A227
        if (sub_95FF((fp - 3), &local10, *(byte*)(fp - 1))) {    // $A23A
        if (((unsigned)*(byte*)&local9 > (unsigned)*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7863)))) {    // $A253
        *(byte*)(fp - 5) = *(byte*)(fp - 1);    // $A259
        *(byte*)&local9 = *(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7863));    // $A26C
        }
        }
L_A26F:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A273
    }
    while (((unsigned)*(byte*)&local11 < (unsigned)6)) {    // $A347
        *(byte*)(fp - 1) = remap_dir_by_wind(*(byte*)(fp - 5), *(byte*)&local11);    // $A295
        *(byte*)(fp - 3) = ai_move_col;    // $A29B
        *(byte*)&local10 = ai_move_row;    // $A2A1
        if (sub_95FF((fp - 3), &local10, *(byte*)(fp - 1))) {    // $A2B4
        if (cell_blocks_unit(work_record, *(byte*)(fp - 3), *(byte*)&local10)) goto L_A343;    // $A2C6
        set_cell_flag(*(byte*)(fp - 3), *(byte*)&local10, *(byte*)&arg2);    // $A2D5
        *(byte*)((arg1 + 18)) = ((*(byte*)(fp - 3) << 4) | *(byte*)&local10);    // $A2E8
        if (((unsigned)*(word*)((ai_path_cursor + 12)) < (unsigned)0x03E8)) goto L_A337;    // $A2F2
        if ((0 || ((unsigned)*(byte*)((arg1 + 5)) > (unsigned)84))) {    // $A312
        if (((unsigned)arg1->troops > (unsigned)0x07CF)) {    // $A31C
        if (((unsigned)*(byte*)(fp - 9) > (unsigned)*(byte*)(fp - 7))) {    // $A328
        if (((unsigned)*(word*)((mem_7BF9 + 12)) > (unsigned)0x02BC)) {    // $A334
L_A337:
        *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 128);    // $A340
        }
        }
        }
        }
L_A341:
        return 1;    // $A342
        }
L_A343:
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A347
    }
    return 0;    // $A353
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A354
// $A354 place_unit_redraw
// (body @ $A359)

word place_unit_redraw(word arg1, word arg2, word arg3) {
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) & 127);    // $A361
    sub_BAF6(*(byte*)&arg1, arg2, *(byte*)&arg3);    // $A36B
    call_in_bank(2, 238, 0xADB2, arg2);    // $A377
    *(byte*)((arg2 + 2)) = (*(byte*)((arg2 + 2)) | 1);    // $A382
    return *(byte*)((arg2 + 2));    // $A383
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A384
// $A384 place_unit_chain
// (body @ $A389)

word place_unit_chain(word arg1, word arg2, word arg3) {
    melee_target_col = deploy_cursor;    // $A38C
    melee_target_row = deploy_state;    // $A392
    call_in_bank(2, 243, 0xABC3, ai_move_col, ai_move_row, 0);    // $A3A5
    *(byte*)&local10 = sub_98EB(arg3);    // $A3AE
    while (arg2) {    // $A3DF
        *(byte*)((arg2 + 18)) = 255;    // $A3BB
        *(byte*)((arg2 + 17)) = 0;    // $A3C1
        if (!(*(byte*)&local10)) break;    // $A3C5
        place_unit_redraw(*(byte*)&arg1, arg2, *(byte*)&local10);    // $A3D1
        *(byte*)&local10 = (*(byte*)&local10 - 1);    // $A3D9
        arg2 = *(word*)(arg2);    // $A3DE
    }
L_A3E3:
    return arg2;    // $A3E3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A3E4
// $A3E4 draw_deploy_prompt
// (body @ $A3E9)

word draw_deploy_prompt(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $A3F0
    draw_fmt(0xBD40, draw_entity_name(arg1, 1));    // $A3FE
    return read_button_p0(msg_position_where);    // $A409
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A40A
// $A40A set_side_start_cursor
// (body @ $A40F)

word set_side_start_cursor(word arg1) {
    if (*(byte*)&arg1) goto L_A41B;    // $A412
    phi_val_a41e = ai_move_col;    // $A418
    goto L_A41E;    // $A418
L_A41B:
    phi_val_a41e = deploy_cursor;    // $A41B
L_A41E:
    battle_cursor_col = phi_val_a41e;    // $A41E
    if (*(byte*)&arg1) goto L_A42D;    // $A424
    phi_val_a430 = ai_move_row;    // $A42A
    goto L_A430;    // $A42A
L_A42D:
    phi_val_a430 = deploy_state;    // $A42D
L_A430:
    battle_cursor_row = phi_val_a430;    // $A430
    return phi_val_a430;    // $A433
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A434
// $A434 deploy_group_input
// (body @ $A439)

word deploy_group_input(word arg1, word arg2, word arg3, word arg4) {
    set_side_start_cursor(*(byte*)&arg2);    // $A43D
    local11 = arg1;    // $A442
    draw_deploy_prompt(local11);    // $A444
    *(byte*)&local10 = 0;    // $A449
    while (local11) {    // $A4B6
        *(byte*)((local11 + 18)) = 255;    // $A456
        if ((!((*(byte*)&local10 != *(byte*)&arg3)))) return (*(byte*)&local10 == *(byte*)&arg3);    // $A460
        if (!(player_move_unit_input(local11, arg4))) continue;    // $A471
        close_window();    // $A47B
        *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) | 1);    // $A486
        set_cell_flag(battle_cursor_col, battle_cursor_row, *(byte*)&arg2);    // $A493
        call_in_bank(2, 238, 0xADB2, local11);    // $A49F
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $A4A7
        local11 = *(word*)(local11);    // $A4AC
        if (!(local11)) continue;    // $A4AE
        draw_deploy_prompt(local11);    // $A4B2
    }
    return local11;    // $A4BA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A4BB
// $A4BB battle_stub_a4bb
// (body @ $A4C0)

word battle_stub_a4bb(void) {
    return ?;    // $A4C0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A4C1
// $A4C1 clear_grid_sprites
// (body @ $A4C6)

word clear_grid_sprites(void) {
    goto L_A4F4;    // $A4C7
L_A4CA:
    goto L_A4E5;    // $A4CB
L_A4CE:
    call_in_bank(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $A4DD
L_A4E5:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A4E5
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)13)) goto L_A4CE;    // $A4ED
L_A4F4:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A4F4
    if (((unsigned)*(byte*)&local11 < (unsigned)12)) goto L_A4CA;    // $A4FC
    return ((unsigned)*(byte*)&local11 < (unsigned)12);    // $A4FF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A500
// $A500 find_home_cells
// (body @ $A505)

word find_home_cells(void) {
    goto L_A56E;    // $A506
L_A509:
    goto L_A55F;    // $A50A
L_A50D:
    if ((*(byte*)((((*(byte*)(fp - 1) * 13) + *(byte*)&local11) + 0x7D58)) == 6)) {    // $A51F
    ai_move_col = *(byte*)&local11;    // $A525
    ai_move_row = *(byte*)(fp - 1);    // $A52B
    }
L_A52E:
    if (((((unsigned)(conquest_attacker_prov - 0x73F4) / (unsigned)25) + 1) == *(byte*)((((*(byte*)(fp - 1) * 13) + *(byte*)&local11) + 0x7E90)))) {    // $A54C
    deploy_cursor = *(byte*)&local11;    // $A552
    deploy_state = *(byte*)(fp - 1);    // $A558
    }
L_A55B:
L_A55F:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A55F
    if (((unsigned)*(byte*)&local11 < (unsigned)13)) goto L_A50D;    // $A567
L_A56E:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A56E
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) goto L_A509;    // $A576
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)12);    // $A579
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A57A
// $A57A map_terrain_display
// (body @ $A57F)

word map_terrain_display(word arg1, word arg2, word arg3) {
    if (!(*(byte*)&arg1)) return 0;    // $A582
    if ((!((*(byte*)&arg1 != 7)))) return *(byte*)&arg3;    // $A58C
    if (!((*(byte*)&arg1 > 0))) goto L_A5AB;    // $A598
    if ((!((*(byte*)&arg1 >= 7)))) return *(byte*)(((*(byte*)&arg1 + arg2) - 1));    // $A5A0
    set_cursor_clamped(20, 24);    // $A5AF
    read_button_p0(msg_data_err);    // $A5B6
    return wait_button_release_then_press();    // $A5BD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A5BE
// $A5BE load_battle_terrain
// (body @ $A5C3)

word load_battle_terrain(void) {
    *(byte*)(fp - 1) = ((unsigned)(work_record - 0x73F4) / (unsigned)25);    // $A5CD
    read_banked_data(2, 243, ((*(byte*)(fp - 1) * 78) + 0xAFE8), battle_grid_terrain, 78);    // $A5E4
    local9 = 0x7DF3;    // $A5EB
    local10 = 0x7DF3;    // $A5EC
    local9 = (local9 - 78);    // $A5F2
    *(byte*)&local11 = 0;    // $A5F4
    while (((unsigned)*(byte*)&local11 < (unsigned)78)) {    // $A619
        *(byte*)(local10) = (*(byte*)(local9) & 15);    // $A5FF
        local10 = (local10 - 1);    // $A602
        *(byte*)(local10) = (*(byte*)(local9) >> 4);    // $A608
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A60D
        local10 = (local10 - 1);    // $A613
        local9 = (local9 - 1);    // $A617
    }
    read_banked_data(2, 244, ((*(byte*)(fp - 1) * 78) + 0xA924), 0x7E90, 156);    // $A637
    read_banked_data(2, 244, ((*(byte*)(fp - 1) * 6) + 0xA004), &local6, 6);    // $A64E
    local9 = 0x7F2B;    // $A655
    local10 = 0x7F2B;    // $A656
    local9 = (local9 - 78);    // $A65C
    *(byte*)&local11 = 0;    // $A65E
    while (((unsigned)*(byte*)&local11 < (unsigned)78)) {    // $A69F
        *(byte*)(local10) = map_terrain_display((*(byte*)(local9) & 15), &local6, (*(byte*)(fp - 1) + 1));    // $A677
        local10 = (local10 - 1);    // $A67A
        *(byte*)(local10) = map_terrain_display((*(byte*)(local9) >> 4), &local6, (*(byte*)(fp - 1) + 1));    // $A68E
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A693
        local10 = (local10 - 1);    // $A699
        local9 = (local9 - 1);    // $A69D
    }
    return memset(battle_grid_flags, 156, 0);    // $A6B3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A6B4
// $A6B4 build_grid_flags
// (body @ $A6B9)

word build_grid_flags(void) {
    memcpy3(battle_grid_flags, (fp - 78), 78);    // $A6C2
    *(word*)(fp - 80) = 0x7DF4;    // $A6C9
    goto L_A73D;    // $A6CC
L_A6CF:
    *(byte*)(fp - 82) = 0;    // $A6D0
    goto L_A731;    // $A6D3
L_A6D6:
    if (*(byte*)(fp - 82)) goto L_A6EB;    // $A6D9
    goto L_A6F7;    // $A6E8
L_A6EB:
L_A6F7:
    *(byte*)(fp - 83) = (*(byte*)((*(byte*)(fp - 81) + (fp - 78))) & 15);    // $A6F7
    switch ((*(byte*)(fp - 83) & 7)) {    // $A6FF
        case 1: goto L_A70E;    // $A6FF
        case 2: goto L_A74A;    // $A6FF
        case 3: goto L_A750;    // $A6FF
        case 4: goto L_A756;    // $A6FF
        default: goto L_A75C;    // $A6FF
    }    // $A6FF
L_A70E:
L_A711:
    *(byte*)(*(word*)(fp - 80)) = 1;    // $A711
    if ((*(byte*)(fp - 83) & 8)) {    // $A717
    *(byte*)(*(word*)(fp - 80)) = (*(byte*)(*(word*)(fp - 80)) | 32);    // $A722
    }
L_A723:
    *(byte*)(fp - 82) = (*(byte*)(fp - 82) + 1);    // $A727
    *(word*)(fp - 80) = (*(word*)(fp - 80) + 1);    // $A72E
L_A731:
    if (((unsigned)*(byte*)(fp - 82) < (unsigned)2)) goto L_A6D6;    // $A736
L_A73D:
    *(byte*)(fp - 81) = (*(byte*)(fp - 81) + 1);    // $A73D
    if (((unsigned)*(byte*)(fp - 81) < (unsigned)78)) goto L_A6CF;    // $A746
    return ((unsigned)*(byte*)(fp - 81) < (unsigned)78);    // $A749
L_A74A:
    goto L_A711;    // $A74D
L_A750:
    goto L_A711;    // $A753
L_A756:
    goto L_A711;    // $A759
L_A75C:
    goto L_A711;    // $A75F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A762
// $A762 load_battle_full
// (body @ $A767)

word load_battle_full(word arg1, word arg2) {
    *(byte*)(fp - 1) = vm_syscall(4, 1);    // $A76D
    vm_syscall(3, 1, 0);    // $A773
    *(word*)(fp - 3) = ((((unsigned)(work_record - 0x73F4) / (unsigned)25) * 185) + 0x8004);    // $A789
    memcpy3(*(word*)(fp - 3), battle_side_records, 36);    // $A792
    memcpy3((*(word*)(fp - 3) + 36), battle_troop_counts, 71);    // $A7A0
    memcpy3((*(word*)(fp - 3) + 107), battle_grid_flags, 78);    // $A7AE
    vm_syscall(3, 1, *(byte*)(fp - 1));    // $A7B8
    build_grid_flags();    // $A7BC
    battle_troop_counts = (battle_troop_counts + *(word*)((work_record + 8)));    // $A7C9
    // ext_op clear_a_high16
    // ext_op umul32
    // ext_op ext_swap_ab
    // ext_op ext_pop_cmp2
    // ext_op ext_add32
    // ext_op ext_pop_cmp_tail
    // ext_op ext_pop_cmp2
    // ext_op ext_cmp_le32
    if ((((*(word*)((work_record + 10)) + 12) + 12) + 12)) {    // $A7F3
    // ext_op ext_pop_cmp_tail
    }
L_A800:
    *(word*)((work_record + 8)) = 0;    // $A806
    *(word*)((work_record + 10)) = 0;    // $A80D
    mem_7F5E = get_coop_ploy_state();    // $A819
    return read_banked_data(2, 244, ((mem_7F5E * 12) + 0xB9C0), coop_formation, 12);    // $A832
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A833
// $A833 build_defender_roster
// (body @ $A838)

word build_defender_roster(void) {
    local11 = 0x7BF5;    // $A83B
    local10 = *(word*)((*(word*)((local11 + 2)) + 2));    // $A841
    relink_unit_list(*(word*)((local11 + 2)), local10);    // $A84E
    local8 = local10;    // $A856
    *(word*)((local11 + 4)) = local10;    // $A857
    local9 = *(word*)(local10);    // $A85A
    *(word*)(local10) = 0;    // $A85D
    goto L_A899;    // $A85F
L_A862:
    local9 = *(word*)(local10);    // $A864
    if (((*(byte*)((local10 + 3)) & 15) ? 0 : 1)) {    // $A872
    if (((unsigned)*(word*)((local10 + 12)) < (unsigned)1)) goto L_A89C;    // $A87A
    relink_unit_list(*(word*)((local11 + 2)), local10);    // $A889
    *(word*)(local8) = local10;    // $A88F
    *(word*)(local10) = 0;    // $A892
    local8 = local10;    // $A894
L_A899:
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) + 1);    // $A899
    }
L_A89C:
    local10 = local9;    // $A89D
    if (!(local10)) goto L_A8AA;    // $A89F
    if (((unsigned)*(byte*)(fp - 9) < (unsigned)9)) goto L_A862;    // $A8A7
L_A8AA:
    return ((unsigned)*(byte*)(fp - 9) < (unsigned)9);    // $A8AA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A8AB
// $A8AB clear_units_grid_pos
// (body @ $A8B0)

word clear_units_grid_pos(word arg1) {
    while (arg1) {    // $A8C4
        *(byte*)((arg1 + 18)) = 255;    // $A8BA
        *(byte*)((arg1 + 17)) = 0;    // $A8C0
        arg1 = *(word*)(arg1);    // $A8C3
    }
    return arg1;    // $A8C8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A8C9
// $A8C9 scale_troops_x100
// (body @ $A8CE)

word scale_troops_x100(word arg1) {
    phi_val_a8dd = arg1;    // $A8CF
    while (local11) {    // $A8DD
        *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) * 100);    // $A8DA
        phi_val_a8dd = *(word*)(local11);    // $A8DC
        local11 = phi_val_a8dd;    // $A8DD
    }
    return local11;    // $A8E2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A8E3
// $A8E3 setup_defender_side
// (body @ $A8E8)

word setup_defender_side(void) {
    *(word*)(fp - 3) = 0x7BF5;    // $A8EB
    clear_units_grid_pos(*(word*)((*(word*)((*(word*)(fp - 3) + 2)) + 2)));    // $A8F4
    if (is_province_flag_set(get_officer_liege(*(word*)((*(word*)((*(word*)(fp - 3) + 2)) + 2))))) {    // $A908
    if (*(byte*)((*(word*)(fp - 3) + 8))) goto L_A964;    // $A90F
    do {    // $A912
        *(word*)(fp - 5) = active_record;    // $A915
        active_record = *(word*)((*(word*)(fp - 3) + 2));    // $A91B
        select_mode = -128;    // $A920
        *(byte*)(fp - 1) = officer_select_screen(*(word*)(fp - 3), 255, 0, 4, 255, 9, 255);    // $A93C
        active_record = *(word*)(fp - 5);    // $A941
        draw_window_msg_df12();    // $A944
        if ((*(byte*)(fp - 1) == 255)) break;    // $A94E
    } while (!(prompt_msg_confirm()));    // $A954
L_A957:
    sel_cursor = 0;    // $A958
    relink_conquered_units(*(word*)(fp - 3));    // $A95D
    } else {
    }
L_A967:
    build_defender_roster();    // $A964
    scale_troops_x100(*(word*)((*(word*)(fp - 3) + 4)));    // $A96C
    return scale_troops_x100(*(word*)((work_record + 2)));    // $A97A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A97B
// $A97B draw_battle_init_stats
// (body @ $A980)

word draw_battle_init_stats(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) {    // $A9BC
        // ext_op ext_store_a_at_pop
        // ext_op ext_cmp_le32
        if (calc_battle_stat_a5ae((*(byte*)(fp - 1) << 1))) {    // $A9A8
        } else {
        // ext_op ext_pop_to_a
        // ext_op ext_noop
        }
L_A9B7:
        *(byte*)((*(byte*)(fp - 1) + 0x7D00)) = 255;    // $A9B7
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A9BC
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)2);    // $A9C7
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $A9C8
// $A9C8 deploy_one_group
// (body @ $A9CD)

word deploy_one_group(word arg1, word arg2, word arg3) {
    if (!(arg1)) return arg1;    // $A9CE
    if (is_unit_town_active(arg1)) {    // $A9D7
    if (*(byte*)((arg1 + 8))) goto L_A9F7;    // $A9DD
    deploy_group_input(arg1->general, *(byte*)&arg2, *(byte*)&arg3, arg1->list_next);    // $A9F0
    } else {
    if (*(byte*)&arg2) goto L_AA00;    // $A9FA
L_AA00:
    draw_battle_init_stats();    // $A9FD
    place_unit_chain(*(byte*)&arg2, arg1->general, arg1->list_next);    // $AA0C
    phi_ret_aa27 = (*(byte*)&arg2 == 2);    // $AA15
    if (!(phi_ret_aa27)) goto L_AA27;    // $AA15
    }
L_AA18:
    phi_ret_aa27 = call_in_bank(2, 244, 0xBDF5, arg1->list_next);    // $AA23
L_AA27:
    return phi_ret_aa27;    // $AA27
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AA28
// $AA28 deploy_all_sides
// (body @ $AA2D)

word deploy_all_sides(void) {
    *(word*)(fp - 5) = 0x7BF5;    // $AA30
    if (is_field16_bit4(*(word*)((*(word*)(fp - 5) + 2)))) goto L_AAC3;    // $AA3B
    if (is_unit_town_active(*(word*)(fp - 5))) {    // $AA44
    if (*(byte*)((*(word*)(fp - 5) + 8))) goto L_AA5F;    // $AA4B
    }
L_AA5F:
    call_in_bank(2, 244, 0xBE5D, *(word*)((*(word*)(fp - 5) + 2)), 0);    // $AA5B
    if (!((!(is_unit_town_active(*(word*)(fp - 5))) || *(byte*)((*(word*)(fp - 5) + 8))))) goto L_AA79;    // $AA6C
    if (is_unit_town_active(conquest_target_prov)) {    // $AA76
L_AA79:
    }
L_AA88:
    call_in_bank(2, 244, 0xBE5D, conquest_attacker_prov, 1);    // $AA84
    *(byte*)(fp - 1) = 0;    // $AA89
    goto L_AAB6;    // $AA8E
L_AA91:
    deploy_one_group(*(word*)(fp - 7), *(byte*)(fp - 1), (*(byte*)(fp - 1) ? 5 : 10));    // $AAA3
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 2);    // $AAAD
L_AAB6:
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 18);    // $AAB6
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) goto L_AA91;    // $AABD
    goto L_AB02;    // $AAC0
L_AAC3:
    *(byte*)(fp - 1) = 0;    // $AAC4
    *(word*)(fp - 7) = *(word*)(fp - 5);    // $AAC9
    goto L_AAFA;    // $AACB
L_AACE:
    phi_val_aae3 = (*(word*)(fp - 7) + 4);    // $AAD1
    goto L_AAE3;    // $AAD1
L_AAD4:
    call_in_bank(2, 238, 0xADB2, *(word*)(fp - 3));    // $AADD
    phi_val_aae3 = *(word*)(fp - 3);    // $AAE1
L_AAE3:
    *(word*)(fp - 3) = *(word*)(phi_val_aae3);    // $AAE4
    if (*(word*)(fp - 3)) goto L_AAD4;    // $AAE8
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AAEF
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 9);    // $AAF6
L_AAFA:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) goto L_AACE;    // $AAFF
L_AB02:
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $AB02
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AB03
// $AB03 find_officer_aide
// (body @ $AB08)

word find_officer_aide(word arg1) {
    goto L_AB8F;    // $AB09
L_AB0C:
    goto L_AB80;    // $AB0D
L_AB10:
    *(byte*)&local11 = get_officer_skill_244(work_record, *(byte*)(fp - 3));    // $AB22
    if (!((get_officer_skill_244(work_record, *(byte*)(fp - 3)) != 255))) goto L_AB7C;    // $AB29
    *(word*)(fp - 5) = ((*(byte*)&local11 * 25) + 0x73F4);    // $AB36
    if (!((get_province_owner(*(word*)(fp - 5)) == arg1))) goto L_AB62;    // $AB40
    if (!(((*(byte*)((*(word*)(fp - 5) + 15)) != 255) ? 1 : 0))) goto L_AB5F;    // $AB53
    if (!(*(byte*)(fp - 1))) goto L_AB7C;    // $AB59
    return *(word*)(fp - 5);    // $AB5E
L_AB5F:
    return *(word*)(fp - 5);    // $AB61
L_AB62:
    if (!((get_province_owner(*(word*)(fp - 5)) ? 0 : 1))) goto L_AB7C;    // $AB70
    if (!(!(*(byte*)(fp - 1)))) return *(word*)(fp - 5);    // $AB76
L_AB80:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $AB80
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) goto L_AB10;    // $AB88
L_AB8F:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AB8F
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_AB0C;    // $AB97
    return 0;    // $AB9B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AB9C
// $AB9C process_coop_links
// (body @ $ABA1)

word process_coop_links(void) {
    *(byte*)(fp - 1) = 1;    // $ABA2
    goto L_AC96;    // $ABA6
L_ABA9:
    local9 = ((*(byte*)(fp - 1) * 9) + 0x7BF5);    // $ABB2
    *(byte*)&local10 = ((*(byte*)(fp - 1) == 1) ? 2 : 8);    // $ABC0
    if ((mem_7C5F & *(byte*)&local10)) goto L_AC87;    // $ABCC
    if (!(*(word*)(local9))) goto L_AC87;    // $ABD1
    if (is_province_bit_set(*(word*)(local9), *(word*)(((*(byte*)&local11 * 9) + 0x7BF5)))) goto L_AC87;    // $ABE6
    *(byte*)(fp - 3) = ((*(byte*)(fp - 1) == 1) ? 4 : 16);    // $ABF7
    mem_7C5F = (mem_7C5F | *(byte*)(fp - 3));    // $AC02
    local8 = *(word*)(((((unsigned)*(byte*)(fp - 1) >> 1) << 1) + 0x7C27));    // $AC10
    if (!(*(word*)(((((unsigned)*(byte*)(fp - 1) >> 1) << 1) + 0x7C27)))) goto L_AC87;    // $AC11
    local6 = *(word*)((*(word*)((local9 + 2)) + 2));    // $AC19
    if (!(*(word*)((*(word*)((local9 + 2)) + 2)))) goto L_AC61;    // $AC1A
    if (!((get_officer_liege(local8) == get_officer_liege(local6)))) goto L_AC31;    // $AC2A
    phi_ac4f_0 = local6;    // $AC2E
    goto L_AC4F;    // $AC2E
L_AC31:
    local5 = find_officer_aide(*(word*)(local9));    // $AC38
    if (!(find_officer_aide(*(word*)(local9)))) goto L_AC41;    // $AC39
L_AC3C:
    phi_val_ac4d = (local5 + 2);    // $AC3E
    goto L_AC4D;    // $AC3E
L_AC41:
    local5 = *(word*)((*(word*)(local9) + 2));    // $AC45
    if (*(word*)((*(word*)(local9) + 2))) goto L_AC3C;    // $AC46
    phi_val_ac4d = (work_record + 4);    // $AC4C
L_AC4D:
    phi_ac4f_0 = *(word*)(phi_val_ac4d);    // $AC4E
L_AC4F:
    local7 = list_tail(phi_ac4f_0);    // $AC5A
    *(word*)(local7) = local8;    // $AC5D
    goto L_AC7A;    // $AC5E
L_AC61:
    *(word*)((*(word*)((local9 + 2)) + 2)) = local8;    // $AC67
L_AC7A:
    link_officer_into_province(*(word*)(local9), *(word*)((local9 + 2)));    // $AC76
    *(word*)(((((unsigned)*(byte*)(fp - 1) >> 1) << 1) + 0x7C27)) = 0;    // $AC86
L_AC87:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 2);    // $AC8D
L_AC96:
    *(byte*)&local11 = (*(byte*)&local11 + 2);    // $AC96
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) goto L_ABA9;    // $AC9E
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $ACA1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $ACA2
// $ACA2 check_commanders_alive
// (body @ $ACA7)

word check_commanders_alive(word arg1) {
    local11 = 0x7BF5;    // $ACAA
    if (is_list_head(*(word*)((work_record + 2)))) {    // $ACB5
    if (is_unit_active(*(word*)((work_record + 2)))) {    // $ACC2
    *(byte*)((local11 + 8)) = 0;    // $ACC9
    return 0;    // $ACCA
    }
    }
L_ACCB:
    phi_ret_acec = *(byte*)&arg1;    // $ACCE
    if (phi_ret_acec) {    // $ACCE
    phi_ret_acec = is_list_head(*(word*)((local11 + 4)));    // $ACD9
    if (phi_ret_acec) {    // $ACD9
    phi_ret_acec = is_unit_active(*(word*)((local11 + 4)));    // $ACE4
    if (phi_ret_acec) {    // $ACE4
    *(byte*)((local11 + 8)) = 0;    // $ACEB
    phi_ret_acec = 0;    // $ACEB
    }
    }
    }
L_ACEC:
    return phi_ret_acec;    // $ACEC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $ACED
// $ACED init_battle_setup
// (body @ $ACF2)

word init_battle_setup(void) {
    battle_outcome = 255;    // $ACF5
    ai_battle_target = 1;    // $ACF9
    load_battle_terrain();    // $ACFC
    check_commanders_alive(0);    // $AD00
    if (is_field16_bit4(work_record)) goto L_AD14;    // $AD0B
    setup_defender_side();    // $AD0E
    goto L_AD1F;    // $AD11
L_AD14:
    load_battle_full();    // $AD14
    check_commanders_alive(1);    // $AD18
L_AD1F:
    process_coop_links();    // $AD1C
    clear_render_state();    // $AD1F
    call_in_bank(2, 238, 0xAF7D, 1);    // $AD2A
    load_palette_set(1);    // $AD2F
    clear_grid_sprites();    // $AD33
    battle_stub_a4bb();    // $AD36
    find_home_cells();    // $AD39
    return deploy_all_sides();    // $AD3F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AD40
// $AD40 battle_setup_dispatch
// (body @ $AD45)

word battle_setup_dispatch(void) {
    return (*(*(word*)(((battle_phase << 1) + battle_setup_handlers))))();    // $AD4F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AD50
// $AD50 sum_list_stat
// (body @ $AD55)

word sum_list_stat(word arg1, word arg2, word arg3) {
    local11 = 0;    // $AD56
    while (arg1) {    // $AD89
        if ((arg1 == arg3)) goto L_AD86;    // $AD5D
        local11 = (local11 + *(byte*)(((*(byte*)&arg2 + arg1) + 4)));    // $AD6A
        if ((*(byte*)&arg2 == 1)) {    // $AD70
        if ((get_entity_namefield_word(arg1, 1) == 163)) {    // $AD7D
        local11 = (local11 + 20);    // $AD85
        }
        }
L_AD86:
        arg1 = *(word*)(arg1);    // $AD88
    }
    return local11;    // $AD8E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AD8F
// $AD8F sum_formation_strength
// (body @ $AD94)

word sum_formation_strength(word arg1, word arg2, word arg3) {
    local9 = 0;    // $AD95
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)3)) {    // $ADD7
        *(byte*)&local10 = *(byte*)(((((((unsigned)*(byte*)&arg1 >> 1) << 1) * 3) + *(byte*)(fp - 3)) + 0x7D1E));    // $ADAD
        if (((unsigned)*(byte*)&local10 < (unsigned)4)) {    // $ADB5
        local11 = ((*(byte*)&local10 * 9) + 0x7BF5);    // $ADC1
        local9 = (local9 + sum_list_stat(*(word*)((local11 + 4)), *(byte*)&arg2, arg3));    // $ADD2
        }
L_ADD3:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $ADD7
    }
    return local9;    // $ADE3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $ADE4
// $ADE4 enemy_within_2steps
// (body @ $ADE9)

word enemy_within_2steps(word arg1, word arg2) {
    goto L_AEAE;    // $ADEA
L_ADED:
    *(byte*)(fp - 3) = *(byte*)&arg1;    // $ADF0
    *(byte*)&local10 = *(byte*)&arg2;    // $ADF6
    if (!(sub_95FF((fp - 3), &local10, *(byte*)(fp - 1)))) goto L_AEAA;    // $AE09
    if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 15)) {    // $AE1E
    if (!(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 3), *(byte*)&local10))) goto L_AE48;    // $AE35
    if (sub_97CA(*(byte*)(fp - 3), *(byte*)&local10, 1)) {    // $AE45
L_AE48:
    return 1;    // $AE49
    }
    }
L_AE4A:
    goto L_AE9F;    // $AE4B
L_AE4E:
    *(byte*)(fp - 5) = *(byte*)(fp - 3);    // $AE51
    *(byte*)&local9 = *(byte*)&local10;    // $AE57
    if (!(sub_95FF((fp - 5), &local9, *(byte*)&local11))) goto L_AE9B;    // $AE6A
    if (!((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 15))) goto L_AE9B;    // $AE7F
    if (!(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 5), *(byte*)&local9))) return 1;    // $AE96
L_AE9F:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $AE9F
    if (((unsigned)*(byte*)&local11 < (unsigned)6)) goto L_AE4E;    // $AEA7
L_AEAA:
L_AEAE:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AEAE
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_ADED;    // $AEB6
    return 0;    // $AEBA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AEBB
// $AEBB ai_should_coordinate_attack
// (body @ $AEC0)

word ai_should_coordinate_attack(word arg1, word arg2) {
    *(byte*)(fp - 11) = *(byte*)((((unsigned)*(byte*)&arg2 >> 1) + 0x7D00));    // $AECA
    *(byte*)&local6 = *(byte*)(((*(byte*)&arg2 ? 0 : 1) + 0x7D00));    // $AEDD
    *(byte*)(fp - 9) = ((30 - ai_battle_target) + 1);    // $AEE9
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA31A, *(byte*)&arg2, 0);    // $AEF8
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA31A, (*(byte*)&arg2 ? 0 : 2), 0);    // $AF14
    *(byte*)&local7 = *(byte*)((*(word*)(((*(byte*)&arg2 * 9) + 0x7BF9)) + 18));    // $AF29
    if (mem_7F5F) {    // $AF2F
    if ((!(((unsigned)*(byte*)(fp - 11) >= (unsigned)min16(*(byte*)(fp - 9), min16(*(byte*)&local6, 4)))))) return 1;    // $AF4A
    if (((unsigned)*(byte*)&local6 > (unsigned)*(byte*)(fp - 9))) {    // $AF58
    // ext_op ext_pop_to_a
    // ext_op umul32
    // ext_op ext_store_a_frame
    // ext_op ext_pop_to_a
    // ext_op ext_load_b_frame
    // ext_op ext_cmp_gt32
    if (((unsigned)*(byte*)&local6 > (unsigned)*(byte*)(fp - 9))) {    // $AF71
    if (*(byte*)&arg2) goto L_AF8D;    // $AF77
    phi_ret_af8e = enemy_within_2steps(((unsigned)*(byte*)&local7 >> 4), (*(byte*)&local7 & 15));    // $AF8A
    goto L_AF8E;    // $AF8A
L_AF8D:
    phi_ret_af8e = 1;    // $AF8D
L_AF8E:
    return phi_ret_af8e;    // $AF8E
    }
    }
    }
L_AF8F:
    return 0;    // $AF90
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AF91
// $AF91 withdraw_unit_list
// (body @ $AF96)

word withdraw_unit_list(word arg1, word arg2, word arg3) {
    while (arg1) {    // $AFB2
        local11 = *(word*)(arg1);    // $AF9B
        resolve_unit_fate(arg1, *(byte*)&arg2, *(byte*)&arg3);    // $AFAC
        arg1 = local11;    // $AFB1
    }
    return arg1;    // $AFB6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $AFB7
// $AFB7 resolve_side_battle_end
// (body @ $AFBC)

word resolve_side_battle_end(void) {
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, battle_active_unit);    // $AFCA
    *(byte*)&local11 = pick_retreat_province(battle_active_unit);    // $AFDB
    if (call_in_bank(2, 238, 0xAD12, battle_active_unit)) {    // $AFEC
    withdraw_unit_list(battle_active_unit, *(byte*)&local11, *(byte*)(fp - 1));    // $AFFA
    phi_ret_b037 = set_battle_result(((*(byte*)(fp - 1) == 1) ? 1 : 0), ((*(byte*)(fp - 1) == 1) ? 2 : 6));    // $B01E
    } else {
    phi_ret_b037 = resolve_unit_fate(battle_active_unit, *(byte*)&local11, *(byte*)(fp - 1));    // $B033
    }
L_B037:
    return phi_ret_b037;    // $B037
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B038
// $B038 mark_attack_cell
// (body @ $B03D)

word mark_attack_cell(word arg1, word arg2, word arg3) {
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) | 32);    // $B052
    call_in_bank(2, 238, 0xAED5, *(byte*)&arg1, *(byte*)&arg2);    // $B062
    phi_ret_b08f = battle_target_unit;    // $B069
    if (phi_ret_b08f) {    // $B069
    if (unit_take_casualty(arg3, 1)) {    // $B072
    battle_target_unit = 0;    // $B076
    }
L_B079:
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 127);    // $B08E
    phi_ret_b08f = *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4));    // $B08E
    }
L_B08F:
    return phi_ret_b08f;    // $B08F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B090
// $B090 draw_battle_msg_b090
// (body @ $B095)

word draw_battle_msg_b090(word arg1) {
    return call_in_bank(2, 244, 0xA404, (*(byte*)&arg1 ? 2 : 3));    // $B0AC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B0AD
// $B0AD resolve_coop_attack
// (body @ $B0B2)

word resolve_coop_attack(void) {
    *(byte*)(fp - 3) = 0;    // $B0B3
    mem_7F63 = 1;    // $B0B7
    if (!(battle_target_unit)) goto L_B130;    // $B0BD
    ai_pick_move_target(battle_active_unit);    // $B0CA
    melee_target_col = ((unsigned)*(byte*)((battle_target_unit + 18)) >> 4);    // $B0D6
    melee_target_row = (*(byte*)((battle_target_unit + 18)) & 15);    // $B0E1
    *(word*)(fp - 5) = battle_target_unit;    // $B0E7
    if (!(are_units_allied(battle_active_unit, *(word*)(fp - 5)))) goto L_B101;    // $B0F2
    can_units_cooperate(battle_active_unit, *(word*)(fp - 5));    // $B0FA
    goto L_B102;    // $B0FE
L_B101:
L_B102:
    *(byte*)(fp - 3) = 0;    // $B102
    set_coop_formation(sub_996C(battle_active_unit), *(byte*)(fp - 3));    // $B118
    *(byte*)(fp - 1) = sub_996C(sub_9857(melee_target_col, melee_target_row));    // $B12D
L_B130:
    *(byte*)&local11 = roll_terrain_attack(melee_target_col, melee_target_row);    // $B143
    if (!(roll_terrain_attack(melee_target_col, melee_target_row))) goto L_B158;    // $B146
L_B158:
    mark_attack_cell(melee_target_col, melee_target_row, battle_target_unit);    // $B154
    if (mem_7F62) goto L_B169;    // $B15B
    draw_battle_msg_b090(*(byte*)&local11);    // $B162
    goto L_B16D;    // $B166
L_B169:
    mem_7F62 = 0;    // $B16A
L_B16D:
    mem_7D1D = 1;    // $B16E
    *(byte*)(((((*(byte*)((battle_active_unit + 18)) & 15) * 13) + ((unsigned)*(byte*)((battle_active_unit + 18)) >> 4)) + 0x7DF4)) = (*(byte*)(((((*(byte*)((battle_active_unit + 18)) & 15) * 13) + ((unsigned)*(byte*)((battle_active_unit + 18)) >> 4)) + 0x7DF4)) & 127);    // $B190
    return merge_defeated_side(sub_996C(battle_active_unit), *(byte*)(fp - 1), *(byte*)(fp - 3));    // $B1A5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B1A6
// $B1A6 ai_target_worth_coordinated
// (body @ $B1AB)

word ai_target_worth_coordinated(word arg1) {
    *(word*)(fp - 3) = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $B1B5
    *(byte*)(fp - 1) = *(byte*)((battle_target_unit + 18));    // $B1BD
    return (has_adjacent_ally(((unsigned)*(byte*)(fp - 1) >> 4), (*(byte*)(fp - 1) & 15), *(byte*)&arg1) && ((battle_active_unit != *(word*)(fp - 3)) && (((unsigned)*(word*)((*(word*)(fp - 3) + 12)) < (unsigned)0x0BB8) && (unit_combat_rating(battle_target_unit) > unit_combat_rating(*(word*)(fp - 3))))));    // $B20A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B20B
// $B20B resolve_coordinated_attack
// (body @ $B210)

word resolve_coordinated_attack(word arg1, word arg2, word arg3) {
    mem_7D1D = 1;    // $B211
    attack_result_b = *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58));    // $B224
    if (are_units_allied(battle_active_unit, arg1)) {    // $B22F
    can_units_cooperate(battle_active_unit, arg1);    // $B236
    } else {
    }
L_B23E:
    *(byte*)&local3 = 0;    // $B23E
    *(byte*)&local6 = sub_996C(battle_active_unit);    // $B248
    set_coop_formation(*(byte*)&local6, *(byte*)&local3);    // $B25A
    *(byte*)(fp - 13) = sub_996C(arg1);    // $B263
    *(byte*)(fp - 1) = 0;    // $B267
    *(word*)(fp - 17) = 0;    // $B26B
    goto L_B300;    // $B26D
L_B270:
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 0;    // $B27B
    *(byte*)(fp - 9) = *(byte*)&arg2;    // $B27F
    *(byte*)&local7 = *(byte*)&arg3;    // $B285
    if (sub_95FF((fp - 9), &local7, *(byte*)(fp - 1))) {    // $B298
    if ((*(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7DF4)) & 15)) {    // $B2AD
    if (sub_9A1E(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 9), *(byte*)&local7)) goto L_B2F9;    // $B2C4
    if (!(ai_target_worth_coordinated((((unsigned)*(byte*)&local6 >> 1) << 1)))) goto L_B2E8;    // $B2D2
    if ((sub_9857(*(byte*)(fp - 9), *(byte*)&local7) == battle_active_unit)) {    // $B2E5
L_B2E8:
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 1;    // $B2F3
    *(word*)(fp - 17) = (*(word*)(fp - 17) + 1);    // $B2F7
    }
    }
    }
L_B2F9:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B2FD
L_B300:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_B270;    // $B305
    call_in_bank(2, 238, 0xB229, ((*(word*)(fp - 17) == 1) ? 3 : 2), 1);    // $B31D
    goto L_B41D;    // $B322
L_B325:
    goto L_B40E;    // $B326
L_B329:
    if (!(*(byte*)((*(byte*)(fp - 1) + &local8)))) goto L_B40A;    // $B333
    *(byte*)(fp - 9) = *(byte*)&arg2;    // $B339
    *(byte*)&local7 = *(byte*)&arg3;    // $B33F
    if (!(sub_95FF((fp - 9), &local7, *(byte*)(fp - 1)))) goto L_B40A;    // $B352
    *(word*)(fp - 15) = sub_9857(*(byte*)(fp - 9), *(byte*)&local7);    // $B361
    if (!((*(byte*)&local11 || !((*(word*)(fp - 15) != battle_active_unit))))) goto L_B40A;    // $B36F
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 0;    // $B37D
    attack_result_a = *(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7D58));    // $B38E
    animate_attack_focus(*(byte*)(fp - 9), *(byte*)&local7, *(byte*)&arg2, *(byte*)&arg3);    // $B3A1
    *(byte*)(fp - 11) = resolve_duel(*(word*)(fp - 15), arg1, *(word*)(fp - 17), 1);    // $B3B6
    redraw_units(*(word*)(fp - 15), arg1, *(byte*)(fp - 11));    // $B3C7
    *(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7DF4)) & 127);    // $B3E0
    if ((!((!(*(byte*)(fp - 11)) || ((*(byte*)(fp - 11) != 2) || (mem_7D0B != 255)))))) return merge_defeated_side(*(byte*)&local6, *(byte*)(fp - 13), *(byte*)&local3);    // $B3F6
L_B40E:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B40E
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_B329;    // $B416
L_B41D:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $B41D
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_B325;    // $B425
    *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 127);    // $B43D
    return merge_defeated_side(*(byte*)&local6, *(byte*)(fp - 13), *(byte*)&local3);    // $B44E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B44F
// $B44F resolve_coordinated_at_target
// (body @ $B454)

word resolve_coordinated_at_target(void) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((battle_target_unit + 18)) >> 4);    // $B45C
    *(byte*)&local11 = (*(byte*)((battle_target_unit + 18)) & 15);    // $B467
    return resolve_coordinated_attack(battle_target_unit, *(byte*)(fp - 1), *(byte*)&local11);    // $B479
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B47A
// $B47A resolve_surprise_attack
// (body @ $B47F)

word resolve_surprise_attack(void) {
    *(byte*)&local5 = 0;    // $B480
    mem_7D1D = 1;    // $B484
    local4 = battle_active_unit;    // $B48A
    if (!(are_units_allied(local4, battle_target_unit))) goto L_B4A1;    // $B493
    can_units_cooperate(local4, battle_target_unit);    // $B49A
    goto L_B4A2;    // $B49E
L_B4A1:
L_B4A2:
    *(byte*)(fp - 13) = 0;    // $B4A2
    *(byte*)(fp - 11) = sub_996C(local4);    // $B4AA
    set_coop_formation(*(byte*)(fp - 11), *(byte*)(fp - 13));    // $B4BC
    *(byte*)&local6 = sub_996C(battle_target_unit);    // $B4C7
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((battle_target_unit + 18)) >> 4);    // $B4D2
    *(byte*)&local11 = (*(byte*)((battle_target_unit + 18)) & 15);    // $B4DD
    *(byte*)&local8 = battle_cursor_col;    // $B4E3
    *(byte*)(fp - 9) = battle_cursor_row;    // $B4E9
    *(byte*)(fp - 3) = *(byte*)(fp - 1);    // $B4EF
    *(byte*)&local10 = *(byte*)&local11;    // $B4F5
    *(byte*)&local7 = call_in_bank(2, 238, 0xB382, battle_cursor_col, battle_cursor_row, *(byte*)(fp - 1), *(byte*)&local11);    // $B513
    sub_95FF((fp - 3), &local10, *(byte*)&local7);    // $B522
    attack_result_b = *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7D58));    // $B536
    attack_result_a = *(byte*)((((*(byte*)(fp - 9) * 13) + *(byte*)&local8) + 0x7D58));    // $B549
    *(byte*)(fp - 5) = (vm_rng_mod(10) + 1);    // $B552
    call_in_bank(2, 238, 0xAED5, battle_cursor_col, battle_cursor_row);    // $B564
    call_in_bank(2, 244, 0xA5AA);    // $B56F
    draw_combat_matchup(local4, battle_target_unit);    // $B57E
    goto L_B685;    // $B583
L_B586:
    animate_attack_focus(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)(fp - 1), *(byte*)&local11);    // $B596
    *(byte*)&local9 = resolve_duel(local4, battle_target_unit, 1, 1);    // $B5AB
    if (!((*(byte*)&local9 != 255))) goto L_B64E;    // $B5B5
    if (!((*(byte*)&local9 == 1))) goto L_B5D1;    // $B5BD
    call_in_bank(2, 238, 0xADB2, battle_target_unit);    // $B5CA
    goto L_B61C;    // $B5CE
L_B5D1:
    *(byte*)((local4 + 18)) = ((*(byte*)(fp - 1) << 4) | *(byte*)&local11);    // $B5E0
    move_unit_grid_flags(*(byte*)&local8, *(byte*)(fp - 9), *(byte*)(fp - 1), *(byte*)&local11);    // $B5F1
    call_in_bank(2, 238, 0xADB2, local4);    // $B5FD
    if ((mem_7D0B != 255)) goto L_B61C;    // $B608
L_B61C:
    attack_adjacent_enemy(*(byte*)&local7, *(byte*)(fp - 1), *(byte*)&local11, local4);    // $B618
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 127);    // $B631
    merge_defeated_side(*(byte*)(fp - 11), *(byte*)&local6, *(byte*)(fp - 13));    // $B63E
    return close_window();    // $B64D
L_B64E:
    draw_combat_matchup(local4, battle_target_unit);    // $B659
    call_in_bank(2, 238, 0xADB2, battle_target_unit);    // $B667
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 127);    // $B680
L_B685:
    *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $B685
    if (((unsigned)*(byte*)(fp - 7) < (unsigned)*(byte*)(fp - 5))) goto L_B586;    // $B691
    if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7D58)) == 3)) goto L_B713;    // $B6A6
    if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 32)) goto L_B713;    // $B6BC
    if ((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 15)) goto L_B713;    // $B6D1
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)((local4 + 5))) ? 1 : 0))) goto L_B713;    // $B6E8
    *(byte*)((local4 + 18)) = ((*(byte*)(fp - 3) << 4) | *(byte*)&local10);    // $B6FA
    move_unit_grid_flags(*(byte*)&local8, *(byte*)(fp - 9), *(byte*)(fp - 3), *(byte*)&local10);    // $B70B
    *(byte*)&local5 = 1;    // $B710
L_B713:
    close_window();    // $B71A
    call_in_bank(2, 238, 0xADB2, local4);    // $B726
    *(byte*)((((*(byte*)(fp - 9) * 13) + *(byte*)&local8) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 9) * 13) + *(byte*)&local8) + 0x7DF4)) & 127);    // $B73F
    merge_defeated_side(*(byte*)(fp - 11), *(byte*)&local6, *(byte*)(fp - 13));    // $B74C
    phi_ret_b77d = *(byte*)&local5;    // $B753
    if (!(phi_ret_b77d)) goto L_B77D;    // $B753
    *(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7DF4)) & 127);    // $B76B
    phi_ret_b77d = attack_adjacent_enemy(*(byte*)&local7, *(byte*)(fp - 3), *(byte*)&local10, local4);    // $B779
L_B77D:
    return phi_ret_b77d;    // $B77D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B77E
// $B77E ge_unsigned
// (body @ $B783)

word ge_unsigned(word arg1, word arg2) {
    return ((unsigned)arg1 >= (unsigned)arg2);    // $B786
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B787
// $B787 build_ally_general_list
// (body @ $B78C)

word build_ally_general_list(word arg1) {
    *(byte*)(fp - 3) = 0;    // $B78D
    local9 = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $B799
    *(byte*)&local10 = 0;    // $B79B
    phi_val_b7d4 = 0x7BE1;    // $B7A1
    while (*(word*)(local11)) {    // $B7D4
        if ((get_officer_liege(*(word*)((local9 + 4))) == get_officer_liege(*(word*)((*(word*)(local11) + 2))))) {    // $B7B8
        *(word*)(((*(byte*)&local10 << 1) + 0x7D30)) = *(word*)(local11);    // $B7C6
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $B7CB
        *(byte*)(fp - 3) = 1;    // $B7CF
        }
L_B7D2:
        phi_val_b7d4 = (local11 + 2);    // $B7D3
        local11 = phi_val_b7d4;    // $B7D4
    }
    *(word*)(((*(byte*)&local10 << 1) + 0x7D30)) = 0;    // $B7E4
    return *(byte*)(fp - 3);    // $B7E8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B7E9
// $B7E9 calc_stat_b7e9
// (body @ $B7EE)

word calc_stat_b7e9(word arg1, word arg2, word arg3) {
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    // ext_op ext_pop_to_a
    // ext_op ext_load_b_frame
    // ext_op sdiv32
    // ext_op ext_noop
    return local0;    // $B7FF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B800
// $B800 ai_should_flee_b800
// (body @ $B805)

word ai_should_flee_b800(word arg1) {
    if (!(arg1->list_next)) return 0;    // $B808
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA7F5, arg1->list_next, 0);    // $B81D
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA867, arg1->list_next, 0);    // $B82C
    // ext_op ext_pop_cmp
    *(word*)(fp - 3) = calc_stat_b7e9(*(byte*)(fp - 1), /*stack underflow*/ regA, /*stack underflow*/ regA);    // $B840
    // ext_op ext_pop_to_a
    // ext_op ext_cmp_le32
    if ((!(((unsigned)*(byte*)(fp - 1) > (unsigned)2)) || (!(((unsigned)*(byte*)(fp - 1) > (unsigned)2)) || !(((unsigned)*(word*)(fp - 3) > (unsigned)0x07D0))))) {    // $B85F
    phi_ret_b867 = 0;    // $B863
    } else {
    phi_ret_b867 = 1;    // $B866
    }
L_B867:
    return phi_ret_b867;    // $B867
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B868
// $B868 any_ally_wants_flee
// (body @ $B86D)

word any_ally_wants_flee(void) {
    phi_val_b881 = 0x7D30;    // $B870
    while (*(word*)(local11)) {    // $B881
        if (!(!(ai_should_flee_b800(*(word*)(local11))))) return 1;    // $B87A
        phi_val_b881 = (local11 + 2);    // $B880
        local11 = phi_val_b881;    // $B881
    }
    return 0;    // $B888
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B889
// $B889 calc_side_battle_power
// (body @ $B88E)

word calc_side_battle_power(word arg1, word arg2) {
    // ext_op ext_store_a_at_pop
    call_in_bank(2, 244, 0xA31A, *(byte*)&arg1, arg2);    // $B89A
    *(word*)(fp - 9) = sum_formation_strength(*(byte*)&arg1, 0, arg2);    // $B8AC
    *(word*)(fp - 11) = sum_formation_strength(*(byte*)&arg1, 1, arg2);    // $B8B8
    *(byte*)(fp - 5) = call_in_bank(2, 244, 0xA37E, *(byte*)&arg1, arg2);    // $B8CA
    // ext_op ext_pop_cmp
    *(word*)(fp - 7) = calc_stat_b7e9(*(byte*)(fp - 5), /*stack underflow*/ regA, /*stack underflow*/ regA);    // $B8D9
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    *(word*)(fp - 9) = calc_stat_b7e9(*(byte*)(fp - 5), /*stack underflow*/ regA, /*stack underflow*/ regA);    // $B8E9
    // ext_op clear_a_high16
    // ext_op ext_store_a_frame
    *(word*)(fp - 11) = calc_stat_b7e9(*(byte*)(fp - 5), /*stack underflow*/ regA, /*stack underflow*/ regA);    // $B8F9
    *(word*)(fp - 13) = ((((unsigned)*(word*)(fp - 7) / (unsigned)50) + *(word*)(fp - 9)) + *(word*)(fp - 11));    // $B906
    return (*(byte*)(fp - 5) * *(word*)(fp - 13));    // $B90E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank12.asm sub $B90F
// $B90F ai_battle_strategy
// (body @ $B914)

word ai_battle_strategy(void) {
    draw_battle_init_stats();    // $B914
    *(byte*)&local11 = 0;    // $B918
    *(byte*)(fp - 3) = 1;    // $B91C
    while (((unsigned)*(byte*)&local11 < (unsigned)2)) {    // $BA5A
        *(word*)(fp - 11) = (((*(byte*)&local11 << 1) * 9) + 0x7BF5);    // $B92C
        *(byte*)(fp - 1) = (30 - ai_battle_target);    // $B936
        *(byte*)&local10 = *(byte*)((*(byte*)&local11 + 0x7D00));    // $B941
        *(byte*)(fp - 5) = *(byte*)((*(byte*)(fp - 3) + 0x7D00));    // $B94C
        *(word*)(fp - 7) = calc_side_battle_power((*(byte*)&local11 << 1), 0);    // $B959
        *(word*)(fp - 9) = calc_side_battle_power((*(byte*)(fp - 3) << 1), 0);    // $B965
        if (*(byte*)&local11) goto L_B974;    // $B96A
        phi_b97a_0 = 0;    // $B971
        phi_b97a_1 = mem_7BF9;    // $B971
        goto L_B97A;    // $B971
L_B974:
        phi_b97a_0 = (*(byte*)&local11 << 1);    // $B979
        phi_b97a_1 = 0;    // $B979
L_B97A:
        // ext_op ext_store_a_at_pop
        call_in_bank(2, 244, 0xA31A, phi_b97a_0, phi_b97a_1);    // $B981
        if (*(byte*)(fp - 3)) goto L_B996;    // $B98C
        phi_b99c_0 = 0;    // $B993
        phi_b99c_1 = mem_7BF9;    // $B993
        goto L_B99C;    // $B993
L_B996:
        phi_b99c_0 = (*(byte*)(fp - 3) << 1);    // $B99B
        phi_b99c_1 = 0;    // $B99B
L_B99C:
        // ext_op ext_store_a_at_pop
        call_in_bank(2, 244, 0xA31A, phi_b99c_0, phi_b99c_1);    // $B9A3
        if (ai_should_coordinate_attack(*(word*)((((*(byte*)&local11 << 1) * 9) + 0x7BF9)), (*(byte*)&local11 << 1))) {    // $B9C0
        } else {
        if (!(((unsigned)*(byte*)&local10 >= (unsigned)*(byte*)(fp - 1)))) goto L_BA63;    // $B9D8
        if (!(((unsigned)*(byte*)(fp - 5) < (unsigned)*(byte*)(fp - 1)))) goto L_B9F3;    // $B9E4
L_B9E7:
L_B9EF:
        goto L_BA49;    // $B9F0
L_B9F3:
        if (!(ge_unsigned(*(word*)(fp - 7), *(word*)(fp - 9)))) goto L_BA17;    // $B9FB
        // ext_op ext_pop_to_a
        // ext_op ext_pop_to_b
        // ext_op ext_cmp_le32
        if (!((*(byte*)&local11 + 0x7D06))) goto L_BAA6;    // $BA10
        goto L_BA49;    // $BA14
L_BA17:
        if (!(mem_7F5F)) goto L_BA40;    // $BA1A
        if (!(build_ally_general_list((*(byte*)&local11 << 1)))) goto L_BAA6;    // $BA2E
        if (!(any_ally_wants_flee())) goto L_BAA6;    // $BA34
        if (*(byte*)&local11) goto L_BAA6;    // $BA3A
        goto L_B9EF;    // $BA3D
L_BA40:
L_BA48:
        }
L_BA49:
        *(byte*)((*(byte*)&local11 + 0x7D06)) = 2;    // $BA49
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $BA4E
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 1);    // $BA56
        return ((unsigned)*(byte*)&local11 < (unsigned)2);    // $BA62
L_BA63:
        if (!(((unsigned)*(byte*)(fp - 5) < (unsigned)*(byte*)(fp - 1)))) goto L_BA7B;    // $BA6C
        if (((unsigned)*(byte*)&local10 >= (unsigned)*(byte*)(fp - 5))) goto L_B9E7;    // $BA78
L_BA7B:
        if (!(ge_unsigned(*(word*)(fp - 7), *(word*)(fp - 9)))) goto L_BA98;    // $BA83
        if (!(mem_7F5F)) goto L_BA48;    // $BA91
        goto L_BA49;    // $BA95
L_BA98:
        if (!(mem_7F5F)) goto L_BA48;    // $BAA3
L_BAA6:
        goto L_BA49;    // $BAA7
    }
        }
}
