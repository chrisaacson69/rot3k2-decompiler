// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A003
// $A003 draw_general_header
// (body @ $A008)

word draw_general_header(word arg1) {
    local11 = *(word*)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF5)));    // $A013
    call_in_bank(2, 244, 0xA5AA);    // $A01B
    return draw_fmt(msg_master, draw_entity_name(local11, 1));    // $A02D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A02E
// $A02E battle_stub_a02e
// (body @ $A033)

word battle_stub_a02e(void) {
    return ?;    // $A033
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A034
// $A034 battle_stub_a034
// (body @ $A039)

word battle_stub_a034(void) {
    return ?;    // $A039
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A03A
// $A03A list_advance_n
// (body @ $A03F)

word list_advance_n(word arg1, word arg2, word arg3) {
    if (*(byte*)&arg3) {    // $A042
    if (is_list_head(arg1)) {    // $A04A
    arg1 = *(word*)(arg1);    // $A04F
    }
    }
L_A050:
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&arg2)) {    // $A05B
        arg1 = *(word*)(arg1);    // $A056
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A05B
    }
    return arg1;    // $A06B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A06C
// $A06C check_duel_eligible
// (body @ $A071)

word check_duel_eligible(void) {
    *(byte*)(fp - 1) = 0;    // $A072
    *(byte*)&local11 = 1;    // $A076
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) {    // $A0C1
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7D3E));    // $A085
        local9 = *(word*)(((*(byte*)&local11 << 1) + 0x7D3E));    // $A08F
        if (is_captive_of(local10, local9)) goto L_A0AF;    // $A09D
        if (get_field3_hinib(local10)) {    // $A0AC
L_A0AF:
        return 1;    // $A0B0
        }
L_A0B1:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A0B5
        *(byte*)&local11 = (*(byte*)&local11 - 1);    // $A0BD
    }
    return 0;    // $A0CA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A0CB
// $A0CB pick_duel_champion
// (body @ $A0D0)

word pick_duel_champion(word arg1, word arg2) {
    local10 = *(word*)((((*(byte*)&arg1 ? 0 : 1) << 1) + 0x7D3E));    // $A0E1
    local9 = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $A0EC
    if (*(byte*)&arg2) {    // $A0F0
    if (!(((unsigned)(*(byte*)((local10 + 5)) + 19) < (unsigned)*(byte*)((local9 + 5))))) goto L_A105;    // $A0FE
    phi_val_a107 = local9;    // $A102
    } else {
    phi_val_a107 = *(word*)(local9);    // $A106
    }
L_A107:
    local11 = phi_val_a107;    // $A107
    if (*(byte*)&arg2) {    // $A10B
    min16((*(byte*)((local10 + 5)) + 20), 74);    // $A116
    } else {
    }
L_A11F:
    *(byte*)&local8 = 89;    // $A11F
    *(byte*)(fp - 7) = 0;    // $A123
    while (local11) {    // $A15F
        if (((unsigned)*(byte*)((local11 + 5)) > (unsigned)max16(*(byte*)&local8, *(byte*)(fp - 7)))) {    // $A13B
        *(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)) = local11;    // $A14A
        *(byte*)((((unsigned)*(byte*)&arg1 >> 1) + 0x7D02)) = *(byte*)((local11 + 5));    // $A158
        *(byte*)(fp - 7) = *(byte*)((local11 + 5));    // $A159
        }
L_A15C:
        local11 = *(word*)(local11);    // $A15E
    }
    return (*(byte*)(fp - 7) != 0);    // $A168
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A169
// $A169 battle_stub_a169
// (body @ $A16E)

word battle_stub_a169(void) {
    return ?;    // $A16E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A16F
// $A16F draw_duel_screen
// (body @ $A174)

word draw_duel_screen(word arg1) {
    call_in_bank(2, 244, 0xA5AA);    // $A17B
    if (((unsigned)*(byte*)&arg1 > (unsigned)1)) {    // $A184
    read_button_p0(msg_it_s_a_tie);    // $A18A
    phi_ret_a21e = wait_blink(1);    // $A193
    } else {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) {    // $A205
        if (*(byte*)(fp - 1)) goto L_A1AE;    // $A19D
        goto L_A1B1;    // $A1AB
L_A1AE:
L_A1B1:
        *(word*)(fp - 3) = *(word*)((((*(byte*)&arg1 ? 0 : *(byte*)&arg1) << 1) + 0x7D3E));    // $A1B7
        draw_fmt(0xBB9B, draw_entity_name(*(word*)(fp - 3), 1));    // $A1C4
        draw_fmt(0xBB9F, *(word*)(((*(byte*)(fp - 1) << 1) + 0xBB7A)));    // $A1D5
        if (*(byte*)(fp - 1)) goto L_A201;    // $A1DC
        if (!((option_flags & 1))) goto L_A1F5;    // $A1E4
        call_in_bank(2, 244, 0xA3D7);    // $A1EE
        goto L_A1FA;    // $A1F2
L_A1F5:
L_A1FA:
        wait_blink(1);    // $A1F6
L_A201:
        read_button_p0(0xBBA3);    // $A1FD
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A205
    }
    battle_wait_blink();    // $A210
    phi_ret_a21e = close_window();    // $A21A
    }
L_A21E:
    return phi_ret_a21e;    // $A21E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A21F
// $A21F select_duel_challenger
// (body @ $A224)

word select_duel_challenger(word arg1) {
    set_cursor_clamped(19, 4);    // $A227
    read_button_p0(msg_name_war);    // $A22E
    *(byte*)(fp - 1) = 0;    // $A233
    while (arg1) {    // $A289
        set_cursor_clamped(18, ((*(byte*)(fp - 1) << 1) + 5));    // $A241
        draw_fmt(0xBBB0, draw_entity_name(arg1, 2));    // $A24F
        set_cursor_clamped(19, ((*(byte*)(fp - 1) << 1) + 6));    // $A25B
        draw_fmt(0xBBB3, draw_entity_name(arg1, 3));    // $A269
        set_cursor_col_clamped(26);    // $A26F
        draw_fmt(0xBBB6, *(byte*)((arg1 + 5)));    // $A27A
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A282
        arg1 = *(word*)(arg1);    // $A288
    }
    mem_7F2C = 1;    // $A28E
    set_cursor_clamped(18, 26);    // $A295
    read_button_p0(msg_select_whom);    // $A29C
    return menu_grid_select(0xBBC6, *(byte*)(fp - 1), 17, 6, 0, 2, *(byte*)(fp - 1), 1);    // $A2B5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A2B6
// $A2B6 show_duel_target
// (body @ $A2BB)

word show_duel_target(word arg1) {
    if (is_unit_active(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)))) {    // $A2CA
    draw_general_header(*(byte*)&arg1);    // $A2D1
    read_button_p0(msg_the_enemy_refused_to_fight);    // $A2D8
    }
L_A2E1:
    wait_blink(1);    // $A2DD
    return close_window();    // $A2EC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A2ED
// $A2ED draw_duel_arena
// (body @ $A2F2)

word draw_duel_arena(void) {
    call_in_bank(2, 244, 0xBE95, 17, 3, 13, 25);    // $A2FF
    local11 = mem_785B;    // $A306
    local10 = (mem_785B + 325);    // $A30D
    vm_syscall(3, 0, 3);    // $A311
    read_banked_data(2, 250, 0xB742, local11, 130);    // $A320
    read_banked_data(2, 250, 0xB74F, (local11 + 130), 65);    // $A332
    read_banked_data(2, 250, 0xB74F, (local11 + 195), 130);    // $A345
    memset(local10, 0x0145, 44);    // $A34F
    vm_syscall(8, 17, 3, 13, 25, local11, local10, 235);    // $A35F
    return vm_syscall(3, 0, 1);    // $A36A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A36B
// $A36B choose_duel_opponent
// (body @ $A370)

word choose_duel_opponent(word arg1) {
    *(word*)(fp - 5) = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $A37A
    if (!(is_unit_active(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9))))) return is_unit_active(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF9)));    // $A381
    close_window();    // $A38C
    draw_duel_arena();    // $A390
    do {    // $A393
        *(word*)(fp - 3) = select_duel_challenger(*(word*)(fp - 5));    // $A399
        if ((*(word*)(fp - 3) == 1)) {    // $A3A0
        call_in_bank(2, 244, 0xBEE8, 17, 3, 13, 25);    // $A3B0
        return 0;    // $A3B5
        }
L_A3B6:
        *(word*)(fp - 7) = list_advance_n(*(word*)(fp - 5), *(word*)(fp - 3), 0);    // $A3C0
        open_window(2, 17, 4);    // $A3CD
        read_button_p0(0xBBE2);    // $A3D4
        read_button_p0(draw_entity_name(*(word*)(fp - 7), 1));    // $A3E0
        read_button_p0(0xBBE6);    // $A3E7
    } while (!(call_in_bank(2, 238, 0xB02C)));    // $A3F6
    *(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)) = *(word*)(fp - 7);    // $A406
    *(byte*)((((unsigned)*(byte*)&arg1 >> 1) + 0x7D02)) = *(byte*)((*(word*)(fp - 7) + 5));    // $A415
    call_in_bank(2, 244, 0xBEE8, 17, 3, 13, 25);    // $A423
    return 1;    // $A428
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A429
// $A429 ai_pick_duel_champion
// (body @ $A42E)

word ai_pick_duel_champion(word arg1) {
    *(byte*)(fp - 3) = 0;    // $A42F
    phi_val_a49c = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF9));    // $A43C
    while (local11) {    // $A49C
        if (((unsigned)get_entity_namefield_byte(local11, 2) > (unsigned)79)) {    // $A448
        if (((unsigned)*(byte*)((local11 + 5)) > (unsigned)74)) {    // $A451
        if ((((unsigned)vm_rng_mod(100) < (unsigned)50) ? 1 : 0)) {    // $A465
        if (((unsigned)get_entity_namefield_byte(local11, 2) > (unsigned)*(byte*)(fp - 3))) {    // $A474
        *(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)) = local11;    // $A483
        *(byte*)((((unsigned)*(byte*)&arg1 >> 1) + 0x7D02)) = *(byte*)((local11 + 5));    // $A491
        *(byte*)(fp - 3) = get_entity_namefield_byte(local11, 2);    // $A498
        }
        }
        }
        }
L_A49B:
        phi_val_a49c = local11;    // $A49B
        local11 = *(word*)(phi_val_a49c);    // $A49D
    }
    return (*(byte*)(fp - 3) != 0);    // $A4A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A4A8
// $A4A8 draw_duel_matchup
// (body @ $A4AD)

word draw_duel_matchup(word arg1, word arg2) {
    *(byte*)(fp - 1) = 0;    // $A4AE
    *(byte*)(fp - 1) = (*(byte*)&arg2 ? 1 : 0);    // $A4BC
    draw_general_header(*(byte*)&arg1);    // $A4C3
    draw_fmt(0xBC25, draw_entity_name(*(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)), 1));    // $A4DC
    draw_fmt(0xBC29, *(word*)(((*(byte*)(fp - 1) << 1) + 0xBBE8)));    // $A4ED
    return wait_blink(1);    // $A4F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A4F7
// $A4F7 setup_side_duel
// (body @ $A4FC)

word setup_side_duel(word arg1, word arg2) {
    *(byte*)(fp - 1) = (*(byte*)&arg2 ? 1 : 0);    // $A507
    *(word*)(fp - 3) = ((*(byte*)&arg1 * 9) + 0x7BF5);    // $A513
    if (!(is_unit_active(*(word*)((((*(byte*)&arg1 * 9) + 0x7BF5) + 4))))) goto L_A5A8;    // $A51C
    if (*(byte*)((*(word*)(fp - 3) + 8))) goto L_A5A8;    // $A523
    if (*(byte*)&arg2) {    // $A529
    call_in_bank(2, 244, 0xA5AA);    // $A533
    read_button_p0(draw_entity_name(*(word*)((((*(byte*)&arg1 ? 0 : 1) << 1) + 0x7D3E)), 1));    // $A54F
    read_button_p0(msg_challenges_us_to_personal_combat);    // $A556
    }
L_A55F:
    wait_blink(1);    // $A55B
    if (!(ai_pick_duel_champion(*(byte*)&arg1))) goto L_A57C;    // $A567
    draw_duel_matchup(*(byte*)&arg1, *(byte*)&arg2);    // $A572
    phi_ret_a577 = 1;    // $A576
L_A577:
    return phi_ret_a577;    // $A577
L_A578:
    phi_ret_a577 = 0;    // $A579
    goto L_A577;    // $A579
    do {    // $A57C
        draw_general_header(*(byte*)&arg1);    // $A580
        draw_fmt(0xBC7F, *(word*)(((*(byte*)(fp - 1) << 1) + 0xBC2C)));    // $A591
        if (!(prompt_confirm())) goto L_A578;    // $A598
    } while (!(choose_duel_opponent(*(byte*)&arg1)));    // $A5A3
    return 1;    // $A5A7
L_A5A8:
    if (pick_duel_champion(*(byte*)&arg1, *(byte*)&arg2)) {    // $A5B4
    battle_stub_a034(*(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)), *(byte*)&arg1, *(byte*)(fp - 1));    // $A5CB
    if (!(is_unit_town_active((((*(byte*)&arg1 ? 0 : 2) * 9) + 0x7BF5)))) goto L_A5EE;    // $A5E5
    if (*(byte*)&arg2) {    // $A5EB
L_A5EE:
    call_in_bank(2, 244, 0xA5AA);    // $A5F5
    draw_fmt(0xBC83, draw_entity_name(*(word*)(((((unsigned)*(byte*)&arg1 >> 1) << 1) + 0x7D3E)), 1));    // $A60E
    read_button_p0((*(byte*)&arg2 ? 0xBC87 : 0xBC96));    // $A622
    read_button_p0(msg_personal_combat);    // $A629
    }
L_A632:
    wait_blink(1);    // $A62E
    return 1;    // $A633
    }
L_A634:
    if (*(byte*)&arg2) {    // $A637
    if (is_unit_town_active((((*(byte*)&arg1 ? 0 : 2) * 9) + 0x7BF5))) goto L_A68E;    // $A650
    call_in_bank(2, 244, 0xA5AA);    // $A65A
    draw_fmt(0xBCB2, draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF5))), 1));    // $A673
    read_button_p0(msg_army_has_refused_personal_combat);    // $A67A
    wait_blink(1);    // $A67F
    }
L_A68E:
    close_window();    // $A68A
    return 0;    // $A68F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A690
// $A690 draw_duelists
// (body @ $A695)

word draw_duelists(void) {
    vm_syscall(8, 13, 13, 6, 6, 0xBCD9, 0xBCFD, 235);    // $A6A3
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) {    // $A73E
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7D3E));    // $A6B4
        *(byte*)&local11 = ((*(byte*)(fp - 1) * 15) + 6);    // $A6BB
        draw_face_or_icon(*(byte*)&local11, 9, get_entity_namefield_word(local10, 1));    // $A6D1
        *(byte*)&local11 = ((*(byte*)(fp - 1) * 13) + 6);    // $A6DB
        set_cursor_clamped(*(byte*)&local11, 16);    // $A6E4
        read_button_p0(draw_entity_name(local10, 2));    // $A6EF
        set_cursor_clamped(*(byte*)&local11, 17);    // $A6F9
        read_button_p0(draw_entity_name(local10, 3));    // $A704
        set_cursor_clamped(14, 11);    // $A70A
        read_button_p0(msg_power);    // $A711
        *(byte*)&local11 = ((*(byte*)(fp - 1) * 5) + 12);    // $A71B
        set_cursor_clamped(*(byte*)&local11, 12);    // $A723
        draw_fmt(0xBD36, *(byte*)((*(word*)(((*(byte*)(fp - 1) << 1) + 0x7D3E)) + 5)));    // $A736
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A73E
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)2);    // $A749
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A74A
// $A74A run_duel_round
// (body @ $A74F)

word run_duel_round(word arg1, word arg2) {
    *(byte*)(fp - 3) = 255;    // $A752
    goto L_A7E1;    // $A756
L_A759:
    if (*(byte*)(fp - 1)) goto L_A765;    // $A75C
    phi_push_a768 = *(byte*)&arg1;    // $A762
    goto L_A768;    // $A762
L_A765:
    phi_push_a768 = *(byte*)&arg2;    // $A765
L_A768:
    *(byte*)&local11 = vm_rng_mod(phi_push_a768);    // $A76D
    if (!(((unsigned)*(byte*)&local11 >= (unsigned)*(byte*)((*(byte*)(fp - 1) + 0x7D02))))) goto L_A795;    // $A77E
    if (!((*(byte*)(fp - 3) == 255))) goto L_A791;    // $A788
    goto L_A792;    // $A78E
L_A791:
L_A792:
    *(byte*)(fp - 3) = 2;    // $A792
L_A795:
    if (!(((unsigned)*(byte*)&local11 >= (unsigned)*(byte*)((*(byte*)(fp - 1) + 0x7D02))))) goto L_A7B1;    // $A7A3
    phi_push_a7b4 = *(byte*)((*(byte*)(fp - 1) + 0x7D02));    // $A7AE
    goto L_A7B4;    // $A7AE
L_A7B1:
    phi_push_a7b4 = *(byte*)&local11;    // $A7B1
L_A7B4:
    *(byte*)((*(byte*)(fp - 1) + 0x7D02)) = (*(byte*)((*(byte*)(fp - 1) + 0x7D02)) - phi_push_a7b4);    // $A7C0
    set_cursor_clamped(((*(byte*)(fp - 1) * 5) + 12), 12);    // $A7C9
    draw_fmt(0xBD3A, *(byte*)((*(byte*)(fp - 1) + 0x7D02)));    // $A7D9
L_A7E1:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A7E1
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_A759;    // $A7E9
    wait_n_frames(20);    // $A7EE
    return *(byte*)(fp - 3);    // $A7F5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A7F6
// $A7F6 run_duel
// (body @ $A7FB)

word run_duel(void) {
    redraw_full_screen(0);    // $A7FC
    open_window(5, 8, 0);    // $A80A
    draw_duelists();    // $A80E
    *(byte*)(fp - 3) = *(byte*)((duel_champions + 18));    // $A817
    *(byte*)&local11 = *(byte*)((diplo_target_ruler + 18));    // $A820
    *(byte*)(fp - 7) = (max16(input_amount, mem_7D03) - min16(input_amount, mem_7D03));    // $A83E
    *(byte*)&local8 = (20 - max16(((unsigned)*(byte*)(fp - 7) / (unsigned)5), 1));    // $A851
    if (check_duel_eligible()) {    // $A857
    } else {
    if (!(((unsigned)input_amount < (unsigned)mem_7D03))) goto L_A873;    // $A86B
    goto L_A876;    // $A870
L_A873:
    }
L_A876:
    *(byte*)&local9 = *(byte*)&local8;    // $A876
    if (check_duel_eligible()) {    // $A87C
    } else {
    if (!(((unsigned)input_amount > (unsigned)mem_7D03))) goto L_A898;    // $A890
    goto L_A89B;    // $A895
L_A898:
    }
L_A89B:
    *(byte*)(fp - 5) = *(byte*)&local8;    // $A89B
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)10)) {    // $A8EB
        set_cursor_clamped(13, 9);    // $A8A4
        read_button_p0(0xBD3E);    // $A8AB
        set_cursor_clamped(15, 10);    // $A8B1
        draw_fmt(0xBD45, (*(byte*)(fp - 1) + 1));    // $A8BD
        vm_syscall(14);    // $A8C2
        play_sfx(8, 1);    // $A8C8
        wait_for_button_x6(4);    // $A8CD
        *(byte*)&local10 = run_duel_round(*(byte*)&local9, *(byte*)(fp - 5));    // $A8DD
        if ((run_duel_round(*(byte*)&local9, *(byte*)(fp - 5)) != 255)) break;    // $A8E4
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A8EB
    }
L_A8F6:
    wait_blink(1);    // $A8F7
    close_window();    // $A902
    clear_screen_and_wait();    // $A906
    return *(byte*)&local10;    // $A90C
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A90D
// $A90D apply_duel_stat_gain
// (body @ $A912)

word apply_duel_stat_gain(word arg1, word arg2) {
    local11 = *(word*)((((*(byte*)&arg2 ? 0 : 1) << 1) + 0x7D3E));    // $A923
    *(byte*)(fp - 3) = *(byte*)((arg1 + 5));    // $A927
    *(byte*)&local10 = *(byte*)((local11 + 5));    // $A92D
    phi_ret_a979 = ((unsigned)*(byte*)&local10 > (unsigned)*(byte*)(fp - 3));    // $A939
    if (phi_ret_a979) {    // $A939
    *(byte*)((arg1 + 5)) = ((unsigned)((*(byte*)(fp - 3) + *(byte*)&local10) + 1) >> 1);    // $A94B
    call_in_bank(2, 244, 0xA5AA);    // $A953
    draw_fmt(0xBD4A, draw_entity_name(arg1, 1));    // $A961
    draw_fmt(msg_war_ability_increased_from_to, *(byte*)(fp - 3), *(byte*)((arg1 + 5)));    // $A970
    phi_ret_a979 = wait_blink(1);    // $A975
    }
L_A979:
    return phi_ret_a979;    // $A979
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A97A
// $A97A clear_duel_slot
// (body @ $A97F)

word clear_duel_slot(word arg1, word arg2) {
    local10 = *(word*)(((*(byte*)&arg1 << 1) + 0x7D3E));    // $A988
    *(word*)(((*(byte*)&arg1 << 1) + 0x7D3E)) = 0;    // $A993
    phi_ret_a9a3 = *(byte*)&arg2;    // $A997
    if (phi_ret_a9a3) {    // $A997
    phi_ret_a9a3 = apply_duel_stat_gain(local10, *(byte*)&arg1);    // $A99F
    }
L_A9A3:
    return phi_ret_a9a3;    // $A9A3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $A9A4
// $A9A4 remove_duel_loser
// (body @ $A9A9)

word remove_duel_loser(word arg1) {
    close_window();    // $A9B0
    local10 = *(word*)(((*(byte*)&arg1 << 1) + 0x7D3E));    // $A9BD
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((local10 + 18)) >> 4);    // $A9C4
    *(byte*)&local11 = (*(byte*)((local10 + 18)) & 15);    // $A9CD
    *(byte*)((local10 + 18)) = 255;    // $A9D7
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = 0;    // $A9E9
    call_in_bank(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $A9F9
    remove_unit_from_battle(local10, (*(byte*)&arg1 ? 4 : 1));    // $AA0A
    call_in_bank(2, 238, 0xB4A5, local10, (*(byte*)&arg1 ? 0 : 2));    // $AA22
    *(word*)(((*(byte*)&arg1 << 1) + 0x7D3E)) = 0;    // $AA30
    return 0;    // $AA31
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AA32
// $AA32 resolve_duel_aftermath
// (body @ $AA37)

word resolve_duel_aftermath(word arg1) {
    draw_duel_screen(*(byte*)&arg1);    // $AA3B
    if (((unsigned)*(byte*)&arg1 > (unsigned)1)) {    // $AA44
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) {    // $AA58
        clear_duel_slot(*(byte*)(fp - 1), 0);    // $AA50
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AA58
    }
    phi_ret_aa7f = ((unsigned)*(byte*)(fp - 1) < (unsigned)2);    // $AA63
    } else {
    clear_duel_slot((*(byte*)&arg1 ? 0 : 1), 1);    // $AA73
    phi_ret_aa7f = remove_duel_loser(*(byte*)&arg1);    // $AA7B
    }
L_AA7F:
    return phi_ret_aa7f;    // $AA7F
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AA80
// $AA80 apply_postduel_losses
// (body @ $AA85)

word apply_postduel_losses(word arg1) {
    phi_val_aad1 = ((*(byte*)&arg1 * 9) + 0x7BF9);    // $AA8E
    while (local11) {    // $AAD1
        *(byte*)(fp - 3) = (vm_rng_mod(5) + 5);    // $AA97
        apply_morale_troop_loss(local11, *(byte*)(fp - 3));    // $AA9F
        // ext_op clear_a_high16
        // ext_op ext_store_a_frame
        // ext_op ext_noop
        *(word*)(0x7BF9) = call_in_bank(2, 238, 0xB6D6, *(byte*)(fp - 3), (local11 + 12), /*stack underflow*/ regA);    // $AABE
        call_in_bank(2, 238, 0xADB2, local11);    // $AAC7
        wait_for_button(10);    // $AACC
        phi_val_aad1 = local11;    // $AAD0
        local11 = *(word*)(phi_val_aad1);    // $AAD2
    }
    call_in_bank(2, 244, 0xA5AA);    // $AADE
    read_button_p0(draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF5))), 1));    // $AAF4
    return read_button_p0(msg_s_soldiers_are_deserting_w);    // $AAFF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AB00
// $AB00 run_duel_phase
// (body @ $AB05)

word run_duel_phase(void) {
    mem_7F2C = 1;    // $AB06
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) {    // $AB61
        if (!(setup_side_duel(*(byte*)(fp - 1), 0))) goto L_AB5B;    // $AB16
        *(byte*)&local11 = (*(byte*)(fp - 1) ? 0 : 2);    // $AB24
        if (setup_side_duel(*(byte*)&local11, 1)) {    // $AB30
        *(byte*)(fp - 3) = run_duel();    // $AB36
        resolve_duel_aftermath(*(byte*)(fp - 3));    // $AB3D
        } else {
        show_duel_target(*(byte*)(fp - 1));    // $AB48
        apply_postduel_losses(*(byte*)&local11, *(byte*)(fp - 1));    // $AB54
        goto L_AB6C;    // $AB58
L_AB5B:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 2);    // $AB61
    }
        }
L_AB6C:
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)3);    // $AB6C
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AB6D
// $AB6D duel_phase_thunk
// (body @ $AB72)

word duel_phase_thunk(void) {
    return run_duel_phase();    // $AB75
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AB76
// $AB76 get_coop_ploy_state
// (body @ $AB7B)

word get_coop_ploy_state(void) {
    *(byte*)(fp - 1) = mem_7C5F;    // $AB7E
    if ((*(byte*)(fp - 1) & 2)) {    // $AB86
    if (!((*(byte*)(fp - 1) & 8))) goto L_AB95;    // $AB8E
    } else {
    if (!((*(byte*)(fp - 1) & 2))) goto L_ABA1;    // $AB9A
    goto L_ABAE;    // $AB9E
L_ABA1:
    }
L_ABAE:
    return ((*(byte*)(fp - 1) & 8) ? 2 : 0);    // $ABAE
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $ABAF
// $ABAF set_coop_formation
// (body @ $ABB4)

word set_coop_formation(word arg1, word arg2) {
    phi_ret_abf1 = *(byte*)&arg2;    // $ABB7
    if (phi_ret_abf1) {    // $ABB7
    *(byte*)(fp - 1) = ((*(byte*)&arg1 == 1) ? 2 : 8);    // $ABC7
    mem_7C5F = (mem_7C5F | *(byte*)(fp - 1));    // $ABD2
    mem_7F5E = get_coop_ploy_state();    // $ABD8
    phi_ret_abf1 = read_banked_data(2, 244, ((mem_7F5E * 12) + 0xB9C0), coop_formation, 12);    // $ABED
    }
L_ABF1:
    return phi_ret_abf1;    // $ABF1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $ABF2
// $ABF2 draw_combat_matchup
// (body @ $ABF7)

word draw_combat_matchup(word arg1, word arg2) {
    set_cursor_in_window(0, 1);    // $ABF9
    draw_fmt(0xBD90, draw_entity_name(arg2, 2));    // $AC07
    draw_fmt(0xBD96, draw_entity_name(arg2, 3), ((unsigned)arg2->troops / (unsigned)100));    // $AC1C
    draw_fmt(0xBDA0, draw_entity_name(arg1, 2));    // $AC2A
    draw_fmt(0xBDA6, draw_entity_name(arg1, 3), ((unsigned)arg1->troops / (unsigned)100));    // $AC3F
    return wait_for_button(3);    // $AC48
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AC49
// $AC49 attack_all_adjacent
// (body @ $AC4E)

word attack_all_adjacent(word arg1, word arg2, word arg3) {
    close_window();    // $AC55
    mem_7D1D = 1;    // $AC5A
    attack_result_b = *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58));    // $AC6D
    *(byte*)(fp - 1) = 0;    // $AC71
    *(word*)(fp - 15) = 0;    // $AC75
    goto L_ACB2;    // $AC77
L_AC7A:
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 0;    // $AC85
    if (sub_9682(*(byte*)(fp - 1), *(byte*)&arg2, *(byte*)&arg3, 0)) {    // $AC97
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 1;    // $ACA5
    *(word*)(fp - 15) = (*(word*)(fp - 15) + 1);    // $ACA9
    }
L_ACAB:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $ACAF
L_ACB2:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_AC7A;    // $ACB7
    goto L_ADA6;    // $ACBB
L_ACBE:
    goto L_AD97;    // $ACBF
L_ACC2:
    if (!(*(byte*)((*(byte*)(fp - 1) + &local8)))) goto L_AD93;    // $ACCC
    *(byte*)(fp - 9) = *(byte*)&arg2;    // $ACD2
    *(byte*)&local7 = *(byte*)&arg3;    // $ACD8
    if (!(sub_95FF((fp - 9), &local7, *(byte*)(fp - 1)))) goto L_AD93;    // $ACEB
    *(word*)(fp - 13) = sub_9857(*(byte*)(fp - 9), *(byte*)&local7);    // $ACFA
    if (!((*(byte*)&local11 || !((*(word*)(fp - 13) != battle_active_unit))))) goto L_AD93;    // $AD08
    *(byte*)((*(byte*)(fp - 1) + &local8)) = 0;    // $AD16
    attack_result_a = *(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7D58));    // $AD27
    animate_attack_focus(*(byte*)(fp - 9), *(byte*)&local7, *(byte*)&arg2, *(byte*)&arg3);    // $AD3A
    *(byte*)(fp - 11) = resolve_duel(*(word*)(fp - 13), arg1, *(word*)(fp - 15), 0);    // $AD4F
    redraw_units(*(word*)(fp - 13), arg1, *(byte*)(fp - 11));    // $AD60
    *(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local7 * 13) + *(byte*)(fp - 9)) + 0x7DF4)) & 127);    // $AD79
    if ((!((!(*(byte*)(fp - 11)) || ((*(byte*)(fp - 11) != 2) || (mem_7D0B != 255)))))) return (mem_7D0B != 255);    // $AD8F
L_AD97:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AD97
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_ACC2;    // $AD9F
L_ADA6:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $ADA6
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_ACBE;    // $ADAE
    *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 127);    // $ADC6
    return *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4));    // $ADC7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $ADC8
// $ADC8 resolve_single_attack
// (body @ $ADCD)

word resolve_single_attack(word arg1, word arg2, word arg3) {
    mem_7D1D = 1;    // $ADCE
    local11 = battle_active_unit;    // $ADD4
    attack_result_a = *(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7D58));    // $ADE5
    attack_result_b = *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58));    // $ADF8
    animate_attack_focus(battle_cursor_col, battle_cursor_row, *(byte*)&arg2, *(byte*)&arg3);    // $AE0B
    *(byte*)(fp - 3) = resolve_duel(local11, arg1, 1, 0);    // $AE1E
    redraw_units(local11, arg1, *(byte*)(fp - 3));    // $AE2E
    *(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4)) = (*(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4)) & 127);    // $AE47
    return *(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4));    // $AE48
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AE49
// $AE49 animate_attack_step
// (body @ $AE4E)

word animate_attack_step(word arg1, word arg2, word arg3) {
    if ((*(byte*)&arg3 == 4)) {    // $AE53
    call_in_bank(2, 238, 0xAED5, battle_cursor_col, battle_cursor_row);    // $AE65
    animate_attack_focus(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg1, *(byte*)&arg2);    // $AE79
    call_in_bank(2, 238, 0xADB2, battle_active_unit);    // $AE87
    } else {
    }
L_AEA2:
    animate_attack_focus(battle_cursor_col, battle_cursor_row, *(byte*)&arg1, *(byte*)&arg2);    // $AE9E
    mem_7D1D = 1;    // $AEA3
    return 1;    // $AEA6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $AEA7
// $AEA7 resolve_charge_attack
// (body @ $AEAC)

word resolve_charge_attack(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)&local8 = 0;    // $AEAD
    mem_7D1D = 1;    // $AEB1
    local7 = battle_active_unit;    // $AEB7
    *(byte*)&local9 = battle_cursor_col;    // $AEBB
    *(byte*)(fp - 7) = battle_cursor_row;    // $AEC1
    *(byte*)(fp - 1) = *(byte*)&arg2;    // $AEC7
    *(byte*)&local11 = *(byte*)&arg3;    // $AECD
    sub_95FF((fp - 1), &local11, (*(byte*)&arg4 - 1));    // $AEDD
    attack_result_b = *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58));    // $AEF1
    attack_result_a = *(byte*)((((*(byte*)(fp - 7) * 13) + *(byte*)&local9) + 0x7D58));    // $AF04
    *(byte*)(fp - 3) = (vm_rng_mod(10) + 1);    // $AF0D
    call_in_bank(2, 238, 0xAED5, battle_cursor_col, battle_cursor_row);    // $AF1F
    call_in_bank(2, 244, 0xA5AA);    // $AF2A
    draw_combat_matchup(local7, arg1);    // $AF30
    goto L_B00E;    // $AF35
L_AF38:
    animate_attack_focus(*(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg2, *(byte*)&arg3);    // $AF48
    *(byte*)&local10 = resolve_duel(local7, arg1, 1, 0);    // $AF5B
    if (!((*(byte*)&local10 != 255))) goto L_AFE2;    // $AF65
    if (!((*(byte*)&local10 == 1))) goto L_AF7F;    // $AF6D
    call_in_bank(2, 238, 0xADB2, arg1);    // $AF78
    goto L_AFCB;    // $AF7C
L_AF7F:
    *(byte*)((local7 + 18)) = ((*(byte*)&arg2 << 4) | *(byte*)&arg3);    // $AF8E
    move_unit_grid_flags(*(byte*)&local9, *(byte*)(fp - 7), *(byte*)&arg2, *(byte*)&arg3);    // $AF9F
    call_in_bank(2, 238, 0xADB2, local7);    // $AFAB
    if ((mem_7D0B != 255)) goto L_AFCB;    // $AFB6
L_AFCB:
    attack_adjacent_enemy((*(byte*)&arg4 - 1), *(byte*)&arg2, *(byte*)&arg3, local7);    // $AFC7
    *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 127);    // $AFE0
    return *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4));    // $AFE1
L_AFE2:
    draw_combat_matchup(local7, arg1);    // $AFE4
    call_in_bank(2, 238, 0xADB2, arg1);    // $AFF0
    *(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 127);    // $B009
L_B00E:
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $B00E
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)*(byte*)(fp - 3))) goto L_AF38;    // $B01A
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7D58)) == 3)) goto L_B09C;    // $B02F
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32)) goto L_B09C;    // $B045
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 15)) goto L_B09C;    // $B05A
    if (!((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)((local7 + 5))) ? 1 : 0))) goto L_B09C;    // $B071
    *(byte*)((local7 + 18)) = ((*(byte*)(fp - 1) << 4) | *(byte*)&local11);    // $B083
    move_unit_grid_flags(*(byte*)&local9, *(byte*)(fp - 7), *(byte*)(fp - 1), *(byte*)&local11);    // $B094
    *(byte*)&local8 = 1;    // $B099
L_B09C:
    close_window();    // $B0A3
    call_in_bank(2, 238, 0xADB2, local7);    // $B0AF
    *(byte*)((((*(byte*)(fp - 7) * 13) + *(byte*)&local9) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 7) * 13) + *(byte*)&local9) + 0x7DF4)) & 127);    // $B0C8
    phi_ret_b0f7 = *(byte*)&local8;    // $B0CC
    if (!(phi_ret_b0f7)) goto L_B0F7;    // $B0CC
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 127);    // $B0E4
    phi_ret_b0f7 = attack_adjacent_enemy((*(byte*)&arg4 - 1), *(byte*)(fp - 1), *(byte*)&local11, local7);    // $B0F3
L_B0F7:
    return phi_ret_b0f7;    // $B0F7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B0F8
// $B0F8 resolve_attack_by_type
// (body @ $B0FD)

word resolve_attack_by_type(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 15);    // $B10F
    if (*(byte*)(fp - 1)) goto L_B136;    // $B115
    animate_attack_step(*(byte*)&arg1, *(byte*)&arg2, battle_action_type);    // $B124
    show_battle_number(0xBDAE);    // $B12B
    wait_blink(1);    // $B130
    return 1;    // $B135
L_B136:
    *(word*)(fp - 5) = sub_9857(*(byte*)&arg1, *(byte*)&arg2);    // $B142
    if (!(can_attack(battle_active_unit, *(word*)(fp - 5)))) return 0;    // $B14D
    *(byte*)&local11 = sub_996C(battle_active_unit);    // $B159
    *(byte*)(fp - 3) = sub_996C(*(word*)(fp - 5));    // $B162
    switch (battle_action_type) {    // $B168
    case 1:
    default:
L_B187:
        resolve_single_attack(*(word*)(fp - 5), *(byte*)&arg1, *(byte*)&arg2);    // $B183
        merge_defeated_side(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&arg4);    // $B193
        return 1;    // $B198
    case 2:
        attack_all_adjacent(*(word*)(fp - 5), *(byte*)&arg1, *(byte*)&arg2);    // $B1A3
        goto L_B187;    // $B1A7
    case 4:
        resolve_charge_attack(*(word*)(fp - 5), *(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3);    // $B1B8
        goto L_B187;    // $B1BC
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B1BF
// $B1BF apply_cell_fire_damage
// (body @ $B1C4)

word apply_cell_fire_damage(word arg1, word arg2) {
    *(byte*)(fp - 5) = 0;    // $B1C5
    local11 = sub_9857(*(byte*)&arg1, *(byte*)&arg2);    // $B1D4
    *(byte*)&local10 = sub_996C(local11);    // $B1DA
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) | 32);    // $B1F2
    call_in_bank(2, 238, 0xAED5, *(byte*)&arg1, *(byte*)&arg2);    // $B202
    if (local11) {    // $B207
    *(byte*)(fp - 5) = unit_take_casualty(local11, 1);    // $B210
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 127);    // $B228
    }
L_B229:
    return *(byte*)(fp - 5);    // $B22C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B22D
// $B22D defender_response
// (body @ $B232)

word defender_response(word arg1, word arg2, word arg3) {
    local11 = sub_9857(*(byte*)&arg1, *(byte*)&arg2);    // $B23E
    if (is_unit_active(battle_active_unit)) {    // $B246
    } else {
    if (!(is_unit_active(local11))) goto L_B26D;    // $B25C
    goto L_B270;    // $B26A
L_B26D:
    }
L_B270:
    *(byte*)(fp - 3) = (*(byte*)&arg3 ? 2 : 255);    // $B270
    return call_in_bank(2, 244, 0xA404, *(byte*)(fp - 3));    // $B282
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B283
// $B283 confirm_coop_attack
// (body @ $B288)

word confirm_coop_attack(word arg1) {
    local11 = *(word*)(*(word*)(((sub_996C(arg1) * 9) + 0x7BF5)));    // $B295
    call_in_bank(2, 244, 0xA5AA);    // $B29D
    draw_fmt(msg_betray_the_s_army, draw_entity_name(local11, 1));    // $B2AB
    return prompt_confirm();    // $B2B2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B2B3
// $B2B3 cmd_attack
// (body @ $B2B8)

word cmd_attack(void) {
    *(byte*)(fp - 5) = 0;    // $B2B9
    *(byte*)&local9 = 0;    // $B2BD
L_B2C0:
    *(byte*)(fp - 7) = 1;    // $B2C1
L_B2C4:
    battle_target_unit = 0;    // $B2C5
    *(byte*)(fp - 1) = battle_action_prompt(1, 0, *(byte*)(fp - 7), 0);    // $B2DA
    *(byte*)(fp - 7) = 0;    // $B2DE
    if ((!((*(byte*)(fp - 1) != 49)))) return (*(byte*)(fp - 1) == 49);    // $B2E7
    *(byte*)&local11 = battle_cursor_col;    // $B2EE
    *(byte*)(fp - 3) = battle_cursor_row;    // $B2F4
    if (!(sub_95FF(&local11, (fp - 3), (*(byte*)(fp - 1) - 1)))) goto L_B2C4;    // $B308
    *(word*)(fp - 9) = sub_9857(*(byte*)&local11, *(byte*)(fp - 3));    // $B317
    battle_target_unit = *(word*)(fp - 9);    // $B31B
    if (!(*(word*)(fp - 9))) goto L_B35C;    // $B320
    if (!(are_units_allied(battle_active_unit, *(word*)(fp - 9)))) goto L_B35C;    // $B32C
    if (!(can_units_cooperate(battle_active_unit, *(word*)(fp - 9)))) goto L_B2C4;    // $B338
    if (!(confirm_coop_attack(*(word*)(fp - 9)))) goto L_B2C0;    // $B341
    *(byte*)&local9 = 1;    // $B345
L_B35C:
    call_in_bank(2, 235, set_coop_formation, sub_996C(battle_active_unit), 1);    // $B358
    if ((battle_action_type == 3)) {    // $B361
    mem_7F63 = 1;    // $B365
    *(byte*)&local10 = roll_terrain_attack(*(byte*)&local11, *(byte*)(fp - 3));    // $B37B
    if (roll_terrain_attack(*(byte*)&local11, *(byte*)(fp - 3))) {    // $B37E
    *(byte*)(fp - 5) = apply_cell_fire_damage(*(byte*)&local11, *(byte*)(fp - 3));    // $B38D
    }
L_B390:
    if (*(byte*)(fp - 5)) goto L_B3AC;    // $B393
    if (mem_7F62) goto L_B3AC;    // $B399
L_B3AC:
    defender_response(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local10);    // $B3A8
    mem_7F62 = 0;    // $B3AD
    merge_defeated_side(sub_996C(battle_active_unit), sub_996C(*(word*)(fp - 9)), *(byte*)&local9);    // $B3C3
    *(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4)) = (*(byte*)((((battle_cursor_row * 13) + battle_cursor_col) + 0x7DF4)) & 127);    // $B3DC
    mem_7D1D = 1;    // $B3DE
    return 1;    // $B3E1
    }
L_B3E2:
    if (!(resolve_attack_by_type(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)(fp - 1), *(byte*)&local9))) goto L_B2C4;    // $B3F6
    return resolve_attack_by_type(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)(fp - 1), *(byte*)&local9);    // $B3F9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B3FA
// $B3FA battle_action_menu
// (body @ $B3FF)

word battle_action_menu(void) {
    call_in_bank(2, 244, 0xA5AA);    // $B406
    set_cursor_in_window(1, 1);    // $B40C
    read_button_p0(msg_1_simult_2_normal_3);    // $B413
    *(byte*)(fp - 1) = menu_grid_select_in_window(0xBE03, 4, 0, 1, 0, 1, 4, 1);    // $B425
    switch (*(byte*)(fp - 1)) {    // $B42B
        case 65535: goto L_B43E;    // $B42B
        case 0: goto L_B464;    // $B42B
        case 1: goto L_B43F;    // $B42B
        case 2: goto L_B43F;    // $B42B
        case 3: goto L_B43F;    // $B42B
        case 4: goto L_B43F;    // $B42B
        default: goto L_B464;    // $B42B
    }    // $B42B
L_B43E:
    return *(byte*)(fp - 1);    // $B43E
L_B43F:
    if (!((*(byte*)(fp - 1) == 1))) goto L_B44B;    // $B444
    goto L_B454;    // $B448
L_B44B:
    if (!((*(byte*)(fp - 1) == 2))) goto L_B457;    // $B450
L_B454:
    *(byte*)(fp - 1) = 1;    // $B454
L_B457:
    battle_action_type = *(byte*)(fp - 1);    // $B45A
    cmd_attack();    // $B45D
    battle_target_unit = 0;    // $B461
L_B464:
    return 0;    // $B464
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B465
// $B465 withdraw_thunk
// (body @ $B46A)

word withdraw_thunk(void) {
    return run_post_battle_resolution();    // $B46D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B46E
// $B46E duel_phase_dispatch
// (body @ $B473)

word duel_phase_dispatch(void) {
    return (*(*(word*)(((battle_phase << 1) + duel_phase_handlers))))();    // $B47D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B47E
// $B47E roll_unit_escape
// (body @ $B483)

word roll_unit_escape(word arg1) {
    *(byte*)&local11 = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $B489
    *(byte*)(fp - 3) = (*(byte*)((arg1 + 18)) & 15);    // $B492
    if (!(!((*(byte*)((arg1 + 2)) & 64)))) return 1;    // $B49B
    sub_99AF(arg1);    // $B4A1
    *(byte*)(fp - 1) = count_attackable_adjacent(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local11, *(byte*)(fp - 3));    // $B4B9
    *(word*)(fp - 5) = (((((unsigned)((((*(byte*)((arg1 + 17)) * 10) + *(byte*)((arg1 + 5))) + *(byte*)((arg1 + 16))) + ((unsigned)arg1->troops / (unsigned)100)) / (unsigned)(*(byte*)(fp - 1) + 2)) + ((get_entity_namefield_word(arg1, 1) == 163) ? 20 : 0)) + (is_list_head(arg1) ? 20 : 0)) + vm_rng_mod(10));    // $B50E
    return (((unsigned)vm_rng_mod(100) < (unsigned)min16(*(word*)(fp - 5), 100)) ? 1 : 0);    // $B529
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B52A
// $B52A disband_unit_to_province
// (body @ $B52F)

word disband_unit_to_province(word arg1, word arg2) {
    *(word*)(arg1) = 0;    // $B531
    *(byte*)&local11 = sub_996C(arg2);    // $B537
    return call_in_bank(2, 238, 0xB4A5, arg1, *(byte*)&local11);    // $B54A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B54B
// $B54B resolve_unit_fate
// (body @ $B550)

word resolve_unit_fate(word arg1, word arg2, word arg3) {
    call_in_bank(2, 238, 0xB014, 0);    // $B558
    *(byte*)(fp - 5) = (*(byte*)&arg3 != 255);    // $B563
    if (roll_unit_escape(arg1)) {    // $B56B
    local11 = (((arg2 - 1) * 25) + 0x73F4);    // $B577
    if (!(*(byte*)(fp - 5))) goto L_B596;    // $B57B
    remove_unit_from_battle(arg1, *(byte*)&arg3);    // $B583
    call_in_bank(2, 238, 0xB54A, arg1);    // $B58F
    goto L_B599;    // $B593
L_B596:
    *(word*)(arg1) = 0;    // $B598
L_B599:
    if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_B5B4;    // $B5A8
    arg1->troops = ((unsigned)arg1->troops / (unsigned)100);    // $B5B3
L_B5B4:
    phi_ret_b604 = relink_officer(local11, arg1);    // $B5C1
    } else {
    if (!(*(byte*)(fp - 5))) goto L_B5E7;    // $B5C7
    local10 = ((*(byte*)&arg3 & 3) ? ai_path_cursor : mem_7BF9);    // $B5DB
    eliminate_unit(arg1, local10, 0, 0);    // $B5E0
    goto L_B5FD;    // $B5E4
L_B5E7:
    local10 = (mem_7D0B ? ai_path_cursor : mem_7BF9);    // $B5F6
L_B5FD:
    disband_unit_to_province(arg1, local10);    // $B5F9
    phi_ret_b604 = announce_unit_result(arg1, local10, 0);    // $B600
    }
L_B604:
    return phi_ret_b604;    // $B604
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B605
// $B605 pick_retreat_province
// (body @ $B60A)

word pick_retreat_province(word arg1) {
    *(word*)(fp - 5) = *(word*)(((sub_996C(arg1) * 9) + 0x7BF7));    // $B616
    *(byte*)(fp - 1) = 0;    // $B619
    *(word*)(fp - 7) = 0x7BE1;    // $B61F
    while (*(word*)(*(word*)(fp - 7))) {    // $B65D
        if ((*(word*)(*(word*)(fp - 7)) == *(word*)(fp - 5))) goto L_B642;    // $B62A
        if ((get_officer_liege(arg1) == get_officer_liege(*(word*)((*(word*)(*(word*)(fp - 7)) + 2))))) {    // $B63F
L_B642:
        return (((unsigned)(*(word*)(*(word*)(fp - 7)) - 0x73F4) / (unsigned)25) + 1);    // $B64D
        }
L_B64E:
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 2);    // $B651
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B659
    }
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)*(byte*)(fp - 1))) {    // $B694
        *(byte*)&local11 = vm_rng_mod(*(byte*)(fp - 1));    // $B66F
        *(word*)(*(word*)(fp - 7)) = *(word*)(((*(byte*)&local11 << 1) + 0x7BE1));    // $B67D
        if (!(!(*(word*)(*(word*)(fp - 7))))) return (((unsigned)(*(word*)(*(word*)(fp - 7)) - 0x73F4) / (unsigned)25) + 1);    // $B681
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B694
    }
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)*(byte*)(fp - 1));    // $B6A3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B6A4
// $B6A4 battle_stub_b6a4
// (body @ $B6A9)

word battle_stub_b6a4(void) {
    return ?;    // $B6A9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B6AA
// $B6AA select_retreat_province
// (body @ $B6AF)

word select_retreat_province(word arg1, word arg2, word arg3) {
    if (open_window_count) goto L_B740;    // $B6B2
    open_window(6, 8, 0);    // $B6BF
    *(byte*)(fp - 3) = ((unsigned)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF7)) - 0x73F4) / (unsigned)25);    // $B6D4
    read_button_p0(draw_entity_name(arg2, 0));    // $B6DE
    read_button_p0(msg_withdraw_where);    // $B6E5
    phi_val_b73a = 0x7BE1;    // $B6EC
    while (*(word*)(local11)) {    // $B73A
        *(byte*)&local10 = ((unsigned)(*(word*)(local11) - 0x73F4) / (unsigned)25);    // $B6F8
        draw_fmt(0xBE1F, (*(byte*)&local10 + 1));    // $B703
        if ((*(byte*)(fp - 3) == *(byte*)&local10)) {    // $B710
        phi_b734_0 = 0xBE27;    // $B716
        } else {
        if (!((get_province_owner(*(word*)(local11)) ? 0 : 1))) goto L_B731;    // $B728
        phi_b734_0 = 0xBE35;    // $B72E
        goto L_B734;    // $B72E
L_B731:
        phi_b734_0 = 0xBE44;    // $B731
        }
L_B734:
        read_button_p0(phi_b734_0);    // $B734
        phi_val_b73a = (local11 + 2);    // $B739
        local11 = phi_val_b73a;    // $B73A
    }
L_B740:
    local11 = 0x7BE1;    // $B743
    *(byte*)(fp - 7) = 0;    // $B745
    while (*(word*)(local11)) {    // $B758
        local11 = (local11 + 2);    // $B74D
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $B754
    }
    local7 = menu_grid_select_in_window(0xBE54, *(byte*)(fp - 7), 1, 4, 0, 1, *(byte*)(fp - 7), *(byte*)&arg3);    // $B774
    if (((local7 == 1))) return -1;    // $B779
    *(byte*)&local8 = (((unsigned)(*(word*)((((local7 - 1) << 1) + 0x7BE1)) - 0x73F4) / (unsigned)25) + 1);    // $B78F
    return *(byte*)&local8;    // $B795
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B796
// $B796 is_province_not_in_retreatlist
// (body @ $B79B)

word is_province_not_in_retreatlist(word arg1) {
    phi_val_b7b4 = 0x7BE1;    // $B79E
    while (*(word*)(local11)) {    // $B7B4
        if ((!(((((unsigned)(*(word*)(local11) - 0x73F4) / (unsigned)25) + 1) != arg1)))) return 0;    // $B7AD
        phi_val_b7b4 = (local11 + 2);    // $B7B3
        local11 = phi_val_b7b4;    // $B7B4
    }
    return 1;    // $B7BB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B7BC
// $B7BC retreat_side_units
// (body @ $B7C1)

word retreat_side_units(word arg1, word arg2, word arg3) {
    phi_val_b846 = arg1;    // $B7C2
    goto L_B846;    // $B7C2
L_B7C5:
    battle_cursor_col = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $B7CB
    battle_cursor_row = (*(byte*)((arg1 + 18)) & 15);    // $B7D4
    close_window();    // $B7DE
L_B7EE:
    call_in_bank(2, 238, 0xB014, 0);    // $B7EA
    local10 = select_retreat_province(*(byte*)&arg2, arg1, 1);    // $B7F8
    if ((arg1 == battle_active_unit)) {    // $B7FE
    if ((local10 == 1)) {    // $B805
    call_in_bank(2, 238, 0xB014, 1);    // $B810
    return 0;    // $B815
    }
    }
L_B816:
    if (is_province_not_in_retreatlist(local10)) goto L_B7EE;    // $B81B
    close_window();    // $B825
    call_in_bank(2, 238, 0xB014, 1);    // $B831
    resolve_unit_fate(arg1, local10, *(byte*)&arg3);    // $B83B
    arg1 = local11;    // $B840
    if (local11) {    // $B842
    phi_val_b846 = local11;    // $B845
L_B846:
    local11 = *(word*)(phi_val_b846);    // $B847
    }
L_B848:
    if (arg1) goto L_B7C5;    // $B849
    return 1;    // $B84D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B84E
// $B84E cmd_withdraw
// (body @ $B853)

word cmd_withdraw(void) {
    local10 = battle_active_unit;    // $B856
    *(byte*)(fp - 1) = call_in_bank(2, 244, 0xA82B, local10);    // $B863
    *(byte*)&local11 = sub_996C(local10);    // $B86B
    if (!(!(build_retreat_targets(local10)))) return show_battle_number(0xBE55);    // $B873
    if (call_in_bank(2, 238, 0xAD12, local10)) {    // $B88A
    call_in_bank(2, 244, 0xA5AA);    // $B894
    read_button_p0(0xBE61);    // $B89B
    phi_ret_b8d9 = prompt_confirm();    // $B8A2
    if (phi_ret_b8d9) {    // $B8A2
    phi_ret_b8d9 = retreat_side_units(local10, *(byte*)&local11, *(byte*)(fp - 1));    // $B8B2
    if (phi_ret_b8d9) {    // $B8B2
    mem_7D1D = 1;    // $B8B6
    phi_ret_b8d9 = set_battle_result(((*(byte*)(fp - 1) & 1) ? 1 : 0), ((*(byte*)(fp - 1) & 1) ? 2 : 6));    // $B8D5
    }
    }
L_B8D9:
    return phi_ret_b8d9;    // $B8D9
    }
L_B8DA:
    close_window();    // $B8E1
L_B8F1:
    call_in_bank(2, 238, 0xB014, 0);    // $B8ED
    local9 = select_retreat_province(*(byte*)&local11, local10, 1);    // $B8FB
    if ((local9 == 1)) goto L_B927;    // $B900
    if (is_province_not_in_retreatlist(local9)) goto L_B8F1;    // $B908
    mem_7D1D = 1;    // $B90C
    close_window();    // $B916
    resolve_unit_fate(local10, local9, *(byte*)(fp - 1));    // $B920
    goto L_B932;    // $B924
L_B927:
L_B932:
    close_window();    // $B92E
    return call_in_bank(2, 238, 0xB014, 1);    // $B93E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $B93F
// $B93F resolve_unit_list_fate
// (body @ $B944)

word resolve_unit_list_fate(word arg1, word arg2, word arg3) {
    if (!(arg1)) return arg1;    // $B945
    if ((*(byte*)&arg3 & 128)) {    // $B950
    } else {
    }
L_B965:
    *(byte*)(fp - 3) = call_in_bank(2, 244, 0xA82B, arg1);    // $B965
    *(byte*)&arg3 = (*(byte*)&arg3 & 127);    // $B96F
    goto L_BA1C;    // $B972
L_B975:
    local11 = *(word*)(arg1);    // $B977
    if (build_retreat_targets(arg1)) goto L_BA0A;    // $B97D
    if (is_unit_active(arg1)) {    // $B985
    if (*(byte*)(((*(byte*)&arg3 * 9) + 0x7BFD))) goto L_B9F5;    // $B992
    close_window();    // $B99C
L_B9AC:
    call_in_bank(2, 238, 0xB014, 0);    // $B9A8
    battle_cursor_col = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $B9B2
    battle_cursor_row = (*(byte*)((arg1 + 18)) & 15);    // $B9BB
    *(word*)(fp - 5) = select_retreat_province(*(byte*)&arg3, arg1, 0);    // $B9C8
    if (!((*(word*)(fp - 5) != 1))) goto L_B9AC;    // $B9CF
    if (is_province_not_in_retreatlist(*(word*)(fp - 5))) goto L_B9AC;    // $B9D8
    close_window();    // $B9E2
    call_in_bank(2, 238, 0xB014, 1);    // $B9EE
    } else {
    *(word*)(fp - 5) = pick_retreat_province(arg1);    // $B9FA
    }
L_B9FC:
    resolve_unit_fate(arg1, *(word*)(fp - 5), *(byte*)(fp - 3));    // $BA03
    goto L_BA1A;    // $BA07
L_BA0A:
L_BA1A:
    call_in_bank(2, 238, 0xB4A5, arg1, *(byte*)&arg2);    // $BA16
    arg1 = local11;    // $BA1B
L_BA1C:
    if (arg1) goto L_B975;    // $BA1D
    return arg1;    // $BA20
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank11.asm sub $BA21
// $BA21 run_post_battle_resolution
// (body @ $BA26)

word run_post_battle_resolution(void) {
    *(word*)(fp - 15) = 0x7C19;    // $BA29
    *(byte*)&local7 = ((mem_7D0B == 1) ? 0 : 2);    // $BA38
    *(byte*)(fp - 9) = ((mem_7D0B == 1) ? 2 : 0);    // $BA48
    goto L_BB61;    // $BA4C
L_BA4F:
    *(byte*)&local6 = *(byte*)(((((((unsigned)*(byte*)&local7 >> 1) << 1) * 3) + *(byte*)(fp - 13)) + 0x7D1E));    // $BA62
    if (!(((unsigned)*(byte*)&local6 < (unsigned)4))) goto L_BB5D;    // $BA6A
    local11 = ((*(byte*)&local6 * 9) + 0x7BF5);    // $BA76
    if (!(*(word*)((local11 + 4)))) goto L_BA92;    // $BA7A
    resolve_unit_list_fate(*(word*)((local11 + 4)), *(byte*)(fp - 9), *(byte*)&local6);    // $BA89
    *(word*)((local11 + 4)) = 0;    // $BA91
L_BA92:
    if (!(((*(byte*)&local6 & 1) == 1))) goto L_BADB;    // $BA99
    if (!(((unsigned)ai_battle_target >= (unsigned)*(byte*)(((((unsigned)*(byte*)&local6 >> 1) + *(word*)(fp - 15)) + 18))))) goto L_BADB;    // $BAAD
    resolve_unit_list_fate(*(word*)((((((unsigned)*(byte*)&local6 >> 1) << 1) + *(word*)(fp - 15)) + 14)), *(byte*)(fp - 9), (*(byte*)&local6 + 128));    // $BAC7
    *(word*)((((((unsigned)*(byte*)&local6 >> 1) << 1) + *(word*)(fp - 15)) + 14)) = 0;    // $BAD7
    goto L_BB5D;    // $BAD8
L_BADB:
    if ((*(byte*)&local6 & 1)) goto L_BB5D;    // $BAE0
    goto L_BB52;    // $BAE4
L_BAE7:
    if (!(*(word*)(((((((unsigned)*(byte*)&local6 >> 1) * 12) + (*(byte*)(fp - 11) << 1)) + *(word*)(fp - 15)) + 44)))) goto L_BB4E;    // $BAFB
    resolve_unit_list_fate(*(word*)(((((((unsigned)*(byte*)&local6 >> 1) * 12) + (*(byte*)(fp - 11) << 1)) + *(word*)(fp - 15)) + 44)), *(byte*)(fp - 9), (*(byte*)&local6 + 128));    // $BB1E
    *(word*)(((((((unsigned)*(byte*)&local6 >> 1) * 12) + (*(byte*)(fp - 11) << 1)) + *(word*)(fp - 15)) + 20)) = 0;    // $BB37
    *(word*)(((((((unsigned)*(byte*)&local6 >> 1) * 12) + (*(byte*)(fp - 11) << 1)) + *(word*)(fp - 15)) + 44)) = 0;    // $BB4D
L_BB4E:
L_BB52:
    *(byte*)(fp - 11) = (*(byte*)(fp - 11) + 1);    // $BB52
    if (((unsigned)*(byte*)(fp - 11) < (unsigned)6)) goto L_BAE7;    // $BB5A
L_BB5D:
L_BB61:
    *(byte*)(fp - 13) = (*(byte*)(fp - 13) + 1);    // $BB61
    if (((unsigned)*(byte*)(fp - 13) < (unsigned)3)) goto L_BA4F;    // $BB69
    return ((unsigned)*(byte*)(fp - 13) < (unsigned)3);    // $BB6C
}
