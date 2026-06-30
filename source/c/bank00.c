// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A003
// $A003 draw_face_metasprite
// (body @ $A008)

word draw_face_metasprite(word arg1, word arg2, word arg3) {
    *(word*)(fp - 67) = (arg3 & 7);    // $A00B
    *(word*)(fp - 69) = ((unsigned)(arg3 & 24) >> 3);    // $A013
    *(word*)(fp - 71) = ((unsigned)(arg3 & 96) >> 5);    // $A01B
    *(word*)(fp - 77) = ((unsigned)(arg3 & 0x0180) >> 7);    // $A024
    *(word*)(fp - 75) = ((unsigned)(arg3 & 0x0600) >> 9);    // $A02D
    *(word*)(fp - 73) = ((unsigned)(arg3 & 0x1800) >> 11);    // $A036
    *(byte*)(fp - 61) = 0;    // $A039
    while ((*(byte*)(fp - 61) < 2)) {    // $A0C8
        if (*(byte*)(fp - 61)) {    // $A05B
        } else {
        }
L_A065:
        read_banked_data(2, 247, ((((*(byte*)(fp - 61) * 0x01E0) + (*(word*)(fp - 69) * 15)) + (*(word*)(fp - 67) * 60)) + 0xAF04), ((*(byte*)(fp - 61) ? 15 : 0) + (fp - 30)), 15);    // $A07C
        if (*(byte*)(fp - 61)) {    // $A09C
        } else {
        }
L_A0A6:
        read_banked_data(2, 247, ((((*(byte*)(fp - 61) * 0x01E0) + (*(word*)(fp - 69) * 15)) + (*(word*)(fp - 67) * 60)) + 0xB2C4), ((*(byte*)(fp - 61) ? 15 : 0) + (fp - 60)), 15);    // $A0BD
        *(byte*)(fp - 61) = (*(byte*)(fp - 61) + 1);    // $A0C5
    }
    *(byte*)(fp - 61) = 0;    // $A0D1
    while ((*(byte*)(fp - 61) < 3)) {    // $A231
        if ((!((*(word*)(fp - 67) == 4)) || !((*(byte*)(fp - 61) == 2)))) {    // $A0E3
        } else {
        }
L_A0EB:
        *(byte*)(fp - 78) = 1;    // $A0EB
        *(word*)(fp - 63) = *(word*)((((*(byte*)(fp - 61) << 1) + (*(word*)(fp - 67) * 6)) + 0xDDEF));    // $A0FE
        *(byte*)(fp - 64) = *(byte*)(((*(byte*)(fp - 61) + (*(word*)(fp - 67) * 6)) + 0xDE1F));    // $A10F
        *(byte*)(fp - 65) = *(byte*)(((*(byte*)(fp - 61) + (*(word*)(fp - 67) * 6)) + 0xDE22));    // $A121
        if (*(byte*)(fp - 78)) {    // $A127
        phi_push_a135 = (*(byte*)(fp - 65) / 2);    // $A12F
        } else {
        phi_push_a135 = *(byte*)(fp - 65);    // $A132
        }
L_A135:
        read_banked_data(2, 247, (((*(word*)(((*(byte*)(fp - 61) << 1) + (fp - 77))) * *(byte*)(fp - 65)) << 1) + *(word*)(fp - 63)), (((*(byte*)(fp - 61) * 5) + *(byte*)(fp - 64)) + &local2), phi_push_a135);    // $A162
        if (*(byte*)(fp - 78)) {    // $A169
        phi_push_a177 = (*(byte*)(fp - 65) / 2);    // $A171
        } else {
        phi_push_a177 = *(byte*)(fp - 65);    // $A174
        }
L_A177:
        read_banked_data(2, 247, ((((*(word*)(((*(byte*)(fp - 61) << 1) + (fp - 77))) * *(byte*)(fp - 65)) << 1) + *(byte*)(fp - 65)) + *(word*)(fp - 63)), (((*(byte*)(fp - 61) * 5) + *(byte*)(fp - 64)) + (fp - 50)), phi_push_a177);    // $A1AA
        if (*(byte*)(fp - 78)) {    // $A1B1
        read_banked_data(2, 247, ((((*(word*)(((*(byte*)(fp - 61) << 1) + (fp - 77))) * *(byte*)(fp - 65)) << 1) + *(word*)(fp - 63)) + 4), ((((*(byte*)(fp - 61) + 1) * 5) + *(byte*)(fp - 64)) + &local2), (*(byte*)(fp - 65) / 2));    // $A1E8
        }
L_A22A:
        read_banked_data(2, 247, (((((*(word*)(((*(byte*)(fp - 61) << 1) + (fp - 77))) * *(byte*)(fp - 65)) << 1) + *(byte*)(fp - 65)) + *(word*)(fp - 63)) + 4), ((((*(byte*)(fp - 61) + 1) * 5) + *(byte*)(fp - 64)) + (fp - 50)), (*(byte*)(fp - 65) / 2));    // $A226
        *(byte*)(fp - 61) = (*(byte*)(fp - 61) + 1);    // $A22E
    }
    return vm_syscall(8, arg1, arg2, 5, 6, (fp - 30), (fp - 60), 224);    // $A24D
        }
        }
        }
        }
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A24E
// $A24E draw_face_or_icon
// (body @ $A253)

word draw_face_or_icon(word arg1, word arg2, word arg3) {
    if ((arg3 & 0x8000)) {    // $A258
    phi_ret_a2eb = draw_face_metasprite(arg1, arg2, arg3);    // $A262
    } else {
    if (!(((unsigned)arg3 <= (unsigned)136))) goto L_A290;    // $A26A
    phi_ret_a2eb = vm_syscall(8, arg1, arg2, 5, 6, (((arg3 - 1) * 30) + 0xA004), (((arg3 - 1) * 30) + 0xAFF4), 246);    // $A28D
    goto L_A2EB;    // $A28D
L_A290:
    if (!(((unsigned)arg3 <= (unsigned)200))) goto L_A2BF;    // $A295
    phi_ret_a2eb = vm_syscall(8, arg1, arg2, 5, 6, (((arg3 - 137) * 30) + 0xA004), (((arg3 - 137) * 30) + dismiss_officer), 247);    // $A2BC
    goto L_A2EB;    // $A2BC
L_A2BF:
    phi_ret_a2eb = ((unsigned)arg3 <= (unsigned)228);    // $A2C4
    if (!(phi_ret_a2eb)) goto L_A2EB;    // $A2C4
    phi_ret_a2eb = vm_syscall(8, arg1, arg2, 5, 6, (((arg3 - 201) * 30) + 0xB8CC), (((arg3 - 201) * 30) + 0xBC14), 247);    // $A2E7
    }
L_A2EB:
    return phi_ret_a2eb;    // $A2EB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A2EC
// $A2EC intro_check_player_provinces
// (body @ $A2F1)

word intro_check_player_provinces(void) {
    map_sel_cursor = 0;    // $A2F2
    sel_cursor = 0;    // $A2F5
    *(byte*)(fp - 3) = 0;    // $A2F9
    work_record = 0x73F4;    // $A2FF
    local11 = 1;    // $A303
    goto L_A365;    // $A304
L_A307:
    if (!((*(byte*)((work_record + 15)) != 255))) goto L_A35A;    // $A310
    if (!((*(byte*)((work_record + 16)) & 16))) goto L_A34E;    // $A31C
    play_current_record_theme();    // $A31F
    reset_turn_counters();    // $A322
    clear_render_state();    // $A325
    *(byte*)(fp - 3) = 1;    // $A329
    set_cursor_clamped(6, 14);    // $A32E
    read_button_p0(msg_now_resume_fighting);    // $A335
    set_cursor_clamped(8, 16);    // $A33C
    draw_fmt(msg_in_province, local11);    // $A344
    os_enter_mode_232();    // $A348
    goto L_A35A;    // $A34B
L_A34E:
    *(byte*)((work_record + 16)) = (*(byte*)((work_record + 16)) | 16);    // $A359
L_A35A:
    work_record = (work_record + 25);    // $A35F
    local11 = (local11 + 1);    // $A364
L_A365:
    if (((unsigned)local11 < (unsigned)42)) goto L_A307;    // $A369
    phi_ret_a38a = *(byte*)(fp - 3);    // $A36F
    if (!(phi_ret_a38a)) goto L_A38A;    // $A36F
    maybe_reset_audio();    // $A372
    play_music_track(2);    // $A376
    set_sound_param_wrap(1);    // $A37B
    phi_ret_a38a = (screen_mode & 15);    // $A384
    if (!(phi_ret_a38a)) goto L_A38A;    // $A384
    phi_ret_a38a = enter_strategic_map();    // $A387
L_A38A:
    return phi_ret_a38a;    // $A38A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A38B
// $A38B init_ui_and_map_state
// (body @ $A390)

word init_ui_and_map_state(void) {
    cursor_x_save = 0;    // $A391
    mem_7C8E = 0;    // $A395
    cursor_x = 0;    // $A399
    cursor_x_max = 31;    // $A39E
    mem_7C94 = 0;    // $A3A2
    mem_7C95 = 0x01A3;    // $A3A8
    vm_syscall(1, 0, 1);    // $A3AE
    vm_syscall(6, 0, 0, 0);    // $A3B6
    vm_syscall(5, 0xBDBE);    // $A3BE
    load_palette_set(0);    // $A3C3
    war_gauge_level = 0;    // $A3C8
    select_mode = 0;    // $A3CC
    mem_7921 = 1;    // $A3D0
    roster_scroll = 0;    // $A3D4
    mem_7923 = 0;    // $A3D8
    roster_cursor = 255;    // $A3DE
    work_record = 0;    // $A3E2
    battle_outcome = 255;    // $A3E8
    open_window_count = 0;    // $A3EC
    mem_7C8A = 0;    // $A3F0
    reset_turn_counters();    // $A3F3
    officer_select_keep = 0;    // $A3F7
    mem_7C89 = 255;    // $A3FD
    return 255;    // $A400
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A401
// $A401 boot_mode_dispatch
// (body @ $A406)

word boot_mode_dispatch(void) {
    if (boot_mode) goto L_A412;    // $A409
    phi_ret_a42b = enter_strategic_map();    // $A40F
    goto L_A42B;    // $A40F
L_A412:
    if ((boot_mode == 1)) {    // $A417
    phi_ret_a42b = intro_check_player_provinces();    // $A41D
    } else {
    phi_ret_a42b = (boot_mode == 2);    // $A425
    if (!(phi_ret_a42b)) goto L_A42B;    // $A425
    phi_ret_a42b = init_ui_and_map_state();    // $A428
    }
L_A42B:
    return phi_ret_a42b;    // $A42B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A42C
// $A42C draw_province_owner_sprite
// (body @ $A431)

word draw_province_owner_sprite(word arg1) {
    goto L_A437;    // $A431
L_A434:
L_A437:
    close_window();    // $A434
    if (open_window_count) goto L_A434;    // $A43A
    local11 = get_record_map_coord(arg1, 0);    // $A443
    local10 = get_record_map_coord(arg1, 1);    // $A44A
    *(byte*)(fp - 5) = *(byte*)((arg1 + 14));    // $A44E
    if (!((*(byte*)((arg1 + 14)) == 255))) goto L_A45E;    // $A455
    goto L_A483;    // $A45B
L_A45E:
    *(byte*)&local8 = *(byte*)((*(byte*)(fp - 5) + 0x600A));    // $A466
    *(byte*)&local9 = (*(byte*)((*(byte*)(fp - 5) + 0x600A)) & 15);    // $A46B
    *(byte*)(fp - 7) = ((*(byte*)&local8 & 192) | 45);    // $A478
L_A483:
    return vm_syscall(7, local11, local10, 1, 1, *(byte*)&local9, *(byte*)(fp - 7));    // $A48C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A48D
// $A48D draw_all_province_sprites
// (body @ $A492)

word draw_all_province_sprites(void) {
    local11 = 0x73F4;    // $A495
    do {    // $A496
        draw_province_owner_sprite(local11);    // $A497
        local11 = (local11 + 25);    // $A49E
    } while (((unsigned)local11 < (unsigned)0x77F5));    // $A4A4
    return ((unsigned)local11 < (unsigned)0x77F5);    // $A4A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A4A8
// $A4A8 redraw_strategic_map
// (body @ $A4AD)

word redraw_strategic_map(void) {
    while (open_window_count) {    // $A4B3
        close_window();    // $A4B0
    }
    *(byte*)(fp - 1) = (screen_mode & 15);    // $A4BE
    switch (*(byte*)(fp - 1)) {    // $A4C4
    case 0:
        *(word*)(fp - 5) = 0;    // $A4D2
        *(word*)(fp - 11) = 0x73F4;    // $A4D7
        while (((unsigned)*(word*)(fp - 11) < (unsigned)0x77F5)) {    // $A516
            *(word*)(fp - 7) = (get_record_map_coord(*(word*)(fp - 11), 0) - 1);    // $A4E4
            *(word*)(fp - 9) = get_record_map_coord(*(word*)(fp - 11), 1);    // $A4ED
            vm_syscall(8, *(word*)(fp - 7), *(word*)(fp - 9), 1, 1, (*(word*)(fp - 5) + 0xBEBC), (*(word*)(fp - 5) + 0xBEE5), 249);    // $A507
            *(word*)(fp - 11) = (*(word*)(fp - 11) + 25);    // $A50F
            *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $A514
        }
L_A51F:
        draw_all_province_sprites();    // $A51F
        draw_date_header();    // $A522
        fade_in_palette(0, 16);    // $A528
        screen_mode = (screen_mode & 240);    // $A533
        return screen_mode;    // $A536
    case 1:
        vram_buffer_alloc(2, 3, 28, 24);    // $A53D
        screen_mode = (screen_mode & 15);    // $A547
    default:
        fade_out_palette(0, 16);    // $A54D
        clear_render_state();    // $A551
        vm_syscall(8, 2, 3, 28, 18, 0xB404, 0xB5FC, 245);    // $A564
        goto L_A51F;    // $A568
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A56B
// $A56B enter_strategic_map
// (body @ $A570)

word enter_strategic_map(void) {
    clear_render_state();    // $A570
    reset_turn_counters();    // $A573
    return redraw_strategic_map();    // $A579
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A57A
// $A57A draw_season_banner
// (body @ $A57F)

word draw_season_banner(word arg1) {
    *(byte*)(fp - 1) = ((unsigned)cur_month / (unsigned)3);    // $A584
    read_button_p0(0xBDC6);    // $A58A
    switch (*(byte*)&arg1) {    // $A591
    case 2:
        phi_a5cd_0 = 7;    // $A5CC
        phi_a5cd_1 = 21;    // $A5CC
        phi_a5cd_2 = 25;    // $A5CC
        phi_a5cd_3 = 6;    // $A5CC
        phi_a5cd_4 = 0;    // $A5CC
        phi_a5cd_5 = 0;    // $A5CC
L_A5CD:
        vm_syscall(8, 2, 21, 5, 6, ((*(byte*)(fp - 1) * 30) + 0xB9CC), ((*(byte*)(fp - 1) * 30) + 0xBA44), 245);    // $A5C1
        vm_syscall(7, phi_a5cd_0, phi_a5cd_1, phi_a5cd_2, phi_a5cd_3, phi_a5cd_4, phi_a5cd_5);    // $A5CE
        switch (*(byte*)&arg1) {    // $A5D5
            case 1: goto L_A647;    // $A5D5
            case 3: goto L_A656;    // $A5D5
            default: goto L_A663;    // $A5D5
        }    // $A5D5
    case 3:
        phi_a5cd_0 = 9;    // $A5FE
        phi_a5cd_1 = 22;    // $A5FE
        phi_a5cd_2 = 21;    // $A5FE
        phi_a5cd_3 = 4;    // $A5FE
        phi_a5cd_4 = 0;    // $A5FE
        phi_a5cd_5 = 0;    // $A5FE
        vm_syscall(8, 7, 21, 24, 6, 0xB9EA, 0xB8E2, 250);    // $A5F2
        goto L_A5CD;    // $A5FE
    case 4:
        vm_syscall(8, 2, 21, 5, 6, ((*(byte*)(fp - 1) * 30) + 0xB9CC), ((*(byte*)(fp - 1) * 30) + 0xBA44), 245);    // $A620
        phi_a5cd_0 = 30;    // $A639
        phi_a5cd_1 = 21;    // $A639
        phi_a5cd_2 = 2;    // $A639
        phi_a5cd_3 = 6;    // $A639
        phi_a5cd_4 = 0;    // $A639
        phi_a5cd_5 = 0;    // $A639
        vm_syscall(7, 7, 23, 23, 4, 0, 0);    // $A62D
        goto L_A5CD;    // $A639
    default:
        phi_a5cd_0 = 2;    // $A644
        phi_a5cd_1 = 21;    // $A644
        phi_a5cd_2 = 30;    // $A644
        phi_a5cd_3 = 6;    // $A644
        phi_a5cd_4 = 0;    // $A644
        phi_a5cd_5 = 0;    // $A644
        goto L_A5CD;    // $A644
    }
L_A647:
    phi_a651_0 = 0xBDCD;    // $A64E
L_A651:
    set_cursor_clamped(3, 22);    // $A64A
    return read_button_p0(phi_a651_0);    // $A655
L_A656:
    phi_a651_0 = 0xBDD1;    // $A660
    set_cursor_clamped(9, 22);    // $A659
    goto L_A651;    // $A660
L_A663:
    phi_a651_0 = 0xBDD8;    // $A66D
    set_cursor_clamped(7, 21);    // $A666
    goto L_A651;    // $A66D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A670
// $A670 relink_town_record
// (body @ $A675)

word relink_town_record(word arg1, word arg2) {
    local11 = *(word*)(arg2);    // $A677
    local10 = list_find(arg1->general, arg2);    // $A681
    if (local10) goto L_A68C;    // $A683
    goto L_A68D;    // $A689
L_A68C:
L_A68D:
    *(word*)(local10) = local11;    // $A68E
    return local11;    // $A68F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A690
// $A690 load_officer_to_workbuf
// (body @ $A695)

word load_officer_to_workbuf(word arg1) {
    *(byte*)(fp - 3) = vm_syscall(4, 1);    // $A69B
    vm_syscall(3, 1, 0);    // $A6A1
    local11 = ((record_to_province_index(arg1) * 185) + 0x8004);    // $A6B2
    memcpy3(local11, battle_side_records, 36);    // $A6B9
    memcpy3((local11 + 36), battle_troop_counts, 71);    // $A6C6
    return vm_syscall(3, 1, *(byte*)(fp - 3));    // $A6D4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A6D5
// $A6D5 select_record
// (body @ $A6DA)

word select_record(word arg1) {
    officer_work_list = arg1;    // $A6DB
    return os_enter_mode_239();    // $A6E1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A6E2
// $A6E2 clear_officer_post
// (body @ $A6E7)

word clear_officer_post(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 209);    // $A6F0
    *(byte*)((arg1 + 3)) = (*(byte*)((arg1 + 3)) & 15);    // $A6F8
    *(byte*)((arg1 + 10)) = 255;    // $A6FF
    return 255;    // $A700
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A701
// $A701 transfer_officer_to_liege
// (body @ $A706)

word transfer_officer_to_liege(word arg1) {
    *(byte*)((arg1 + 7)) = *(byte*)((arg1 + 10));    // $A70C
    local11 = get_officer_liege(arg1);    // $A712
    phi_val_a721 = (local11 + 2);    // $A715
    while (local10) {    // $A721
        if (!(is_field15_set(local10))) break;    // $A71D
        phi_val_a721 = local10;    // $A720
        local10 = *(word*)(phi_val_a721);    // $A722
    }
L_A727:
    if (!(local10)) return 0;    // $A728
    *(byte*)((arg1 + 8)) = 100;    // $A732
    *(byte*)((arg1 + 9)) = ((*(byte*)((arg1 + 9)) + *(byte*)((arg1 + 11))) - 1);    // $A740
    clear_officer_post(arg1);    // $A742
    relink_officer(local10, arg1);    // $A748
    if (is_province_flag_set(local11)) {    // $A751
    draw_window_msg_df12();    // $A754
    draw_fmt(msg_master, draw_entity_name(*(word*)(local11), 0));    // $A763
    draw_fmt(msg_has_come_out_of_hiding, draw_entity_name(arg1, 0));    // $A771
    sfx_confirm();    // $A775
    read_button_p0(msg_enemy_may_have_known_our);    // $A77B
    }
L_A782:
    sfx_confirm();    // $A77F
    return 1;    // $A783
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A784
// $A784 dismiss_officer
// (body @ $A789)

word dismiss_officer(word arg1, word arg2) {
    local11 = get_officer_liege(arg2);    // $A78E
    if (local11) {    // $A790
    if ((*(word*)((local11 + 4)) == arg2)) {    // $A798
    *(word*)((local11 + 4)) = 0;    // $A79F
    }
    }
L_A7A0:
    arg2->troops = 0;    // $A7A4
    *(byte*)((arg2 + 16)) = 100;    // $A7AB
    if (!((*(byte*)((arg2 + 2)) & 2))) goto L_A7BD;    // $A7B1
    if (!(!(transfer_officer_to_liege(arg2)))) return transfer_officer_to_liege(arg2);    // $A7B9
    clear_officer_post(arg2);    // $A7BE
    return append_officer_to_pool(arg1, arg2);    // $A7C8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A7C9
// $A7C9 apply_loyalty_drop
// (body @ $A7CE)

word apply_loyalty_drop(word arg1, word arg2) {
    *(byte*)((arg1 + 8)) = ((100 - isqrt((((unsigned)*(byte*)((arg1 + 8)) >> 1) * officer_attr_diff(arg1, *(word*)(arg2))))) - wait_for_button_x6_d183(5));    // $A7F3
    return *(byte*)((arg1 + 8));    // $A7F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A7F5
// $A7F5 assign_officer_to_province
// (body @ $A7FA)

word assign_officer_to_province(word arg1, word arg2) {
    local11 = get_officer_liege(arg1);    // $A7FF
    *(byte*)(fp - 3) = record_to_ruler_index(arg2);    // $A805
    *(byte*)((arg1 + 7)) = *(byte*)(fp - 3);    // $A80E
    if ((*(byte*)((arg1 + 2)) & 2)) {    // $A814
    if (!((*(byte*)((arg1 + 10)) == *(byte*)(fp - 3)))) goto L_A839;    // $A820
    *(byte*)((arg1 + 8)) = 100;    // $A828
    } else {
    apply_loyalty_drop(arg1, arg2);    // $A83B
    }
L_A843:
    *(byte*)((arg1 + 9)) = 1;    // $A843
    clear_officer_post(arg1);    // $A845
    phi_ret_a856 = (*(word*)((local11 + 4)) == arg1);    // $A84E
    if (phi_ret_a856) {    // $A84E
    *(word*)((local11 + 4)) = 0;    // $A855
    phi_ret_a856 = 0;    // $A855
    }
L_A856:
    return phi_ret_a856;    // $A856
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A857
// $A857 lookup_terrain_combat_mod
// (body @ $A85C)

word lookup_terrain_combat_mod(word arg1, word arg2, word arg3) {
    *(byte*)&local11 = (*(byte*)(arg2) + *(byte*)(((((*(byte*)(arg1) & 1) * 6) + *(byte*)&arg3) + 0xBE3B)));    // $A872
    *(byte*)(fp - 1) = (((unsigned)*(byte*)&arg3 % (unsigned)3) + *(byte*)(arg1));    // $A87F
    if (*(byte*)(fp - 1)) {    // $A885
    if (((unsigned)*(byte*)(fp - 1) <= (unsigned)8)) {    // $A88D
    if (*(byte*)&local11) {    // $A893
    if (((unsigned)*(byte*)&local11 <= (unsigned)9)) {    // $A89B
    *(byte*)(arg1) = (*(byte*)(fp - 1) - 1);    // $A8A3
    *(byte*)(arg2) = (*(byte*)&local11 - 1);    // $A8A9
    read_banked_data(2, 248, (((*(byte*)(arg2) << 3) + *(byte*)(arg1)) + 0xBA8C), (fp - 3), 1);    // $A8C1
    return *(byte*)(fp - 3);    // $A8C8
    }
    }
    }
    }
L_A8C9:
    return 255;    // $A8CC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A8CD
// $A8CD get_officer_skill_244
// (body @ $A8D2)

word get_officer_skill_244(word arg1, word arg2) {
    read_banked_data(2, 244, (((((unsigned)(arg1 - 0x73F4) / (unsigned)25) * 6) + *(byte*)&arg2) + 0xA004), (fp - 1), 1);    // $A8F0
    if ((*(byte*)(fp - 1) != 255)) {    // $A8FB
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 1);    // $A902
    }
L_A905:
    return *(byte*)(fp - 1);    // $A908
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A909
// $A909 build_officer_skill_list
// (body @ $A90E)

word build_officer_skill_list(word arg1) {
    local10 = 0;    // $A90F
    *(word*)(fp - 7) = 0x7BE1;    // $A913
    call_in_bank(2, 240, 0xB32A);    // $A91C
    local11 = 0;    // $A921
    do {    // $A922
        *(byte*)(fp - 5) = get_officer_skill_244(arg1, skill_order[local11]);    // $A92E
        if ((get_officer_skill_244(arg1, skill_order[local11]) != 255)) {    // $A935
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 2);    // $A93B
        *(word*)((*(word*)(fp - 7) + -2)) = province_index_to_ptr(*(byte*)(fp - 5));    // $A948
        local10 = (local10 + 1);    // $A94B
        }
L_A94C:
        local11 = (local11 + 1);    // $A94E
    } while (((unsigned)local11 < (unsigned)6));    // $A952
    *(word*)(*(word*)(fp - 7)) = 0;    // $A958
    return local10;    // $A95A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A95B
// $A95B link_officer_into_province
// (body @ $A960)

word link_officer_into_province(word arg1, word arg2) {
    *(byte*)((arg2 + 14)) = record_to_ruler_index(arg1);    // $A968
    local11 = arg1->list_next;    // $A96C
    if (arg1->list_next) goto L_A979;    // $A96D
    arg1->list_next = arg2;    // $A974
    *(word*)(arg2) = 0;    // $A977
    return 0;    // $A978
L_A979:
    if (is_list_head(arg2->list_next)) {    // $A981
    *(word*)(arg2) = arg1->list_next;    // $A988
    } else {
    local10 = list_tail(local11);    // $A995
    *(word*)(local10) = arg2;    // $A998
    }
L_A99B:
    *(word*)(arg2) = 0;    // $A99B
    return 0;    // $A99C
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A99D
// $A99D clear_officer_record
// (body @ $A9A2)

word clear_officer_record(word arg1) {
    arg1->list_next = 0;    // $A9A6
    *(byte*)((arg1 + 16)) = 0;    // $A9AC
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) & 3);    // $A9B5
    *(byte*)((arg1 + 14)) = 255;    // $A9BC
    *(byte*)((arg1 + 18)) = 255;    // $A9C4
    *(byte*)((arg1 + 19)) = 255;    // $A9CC
    return 255;    // $A9CD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $A9CE
// $A9CE unlink_officer_from_list
// (body @ $A9D3)

word unlink_officer_from_list(word arg1, word arg2) {
    local11 = *(word*)(arg2);    // $A9D5
    local10 = list_find_v2(arg1, arg2);    // $A9DC
    if (local11) goto L_A9F3;    // $A9DE
    if ((arg1->list_next == arg2)) {    // $A9E6
    } else {
    }
L_A9F0:
    *(word*)(local10) = 0;    // $A9F1
    return 0;    // $A9F2
L_A9F3:
    if (local10) goto L_A9FD;    // $A9F4
    goto L_A9FE;    // $A9FA
L_A9FD:
L_A9FE:
    *(word*)(local10) = local11;    // $A9FF
    return local11;    // $AA00
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AA01
// $AA01 append_officer_to_pool
// (body @ $AA06)

word append_officer_to_pool(word arg1, word arg2) {
    *(byte*)((arg2 + 7)) = 255;    // $AA0C
    arg2->troops = 0;    // $AA11
    *(byte*)((arg2 + 16)) = 100;    // $AA18
    local11 = arg1->general;    // $AA1C
    if (arg1->general) goto L_AA26;    // $AA1D
    goto L_AA2D;    // $AA23
L_AA26:
    local10 = list_tail(local11);    // $AA2B
L_AA2D:
    *(word*)(local10) = arg2;    // $AA2E
    *(word*)(arg2) = 0;    // $AA31
    return 0;    // $AA32
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AA33
// $AA33 relink_officer
// (body @ $AA38)

word relink_officer(word arg1, word arg2) {
    local11 = arg1->list_next;    // $AA3B
    local9 = get_officer_liege(arg2);    // $AA41
    if (is_list_head(arg2)) {    // $AA47
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $AA54
    arg1->list_next = arg2;    // $AA59
    } else {
    if (!(local11)) goto L_AA6D;    // $AA60
    local10 = list_tail(local11);    // $AA68
    goto L_AA70;    // $AA6A
L_AA6D:
L_AA70:
    arg1->list_next = arg2;    // $AA71
    }
L_AA74:
    *(word*)(arg2) = 0;    // $AA74
    if (!(!(is_field15_set(arg1)))) return is_field15_set(arg1);    // $AA7A
    if (local11) goto L_AA92;    // $AA7F
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) | 48);    // $AA8B
L_AA92:
    link_officer_into_province(local9, arg1);    // $AA8E
    phi_ret_aaaa = is_list_head(arg2);    // $AA97
    if (phi_ret_aaaa) {    // $AA97
    unlink_officer_from_list(local9, arg1);    // $AA9C
    *(word*)(arg1) = *(word*)((local9 + 2));    // $AAA4
    *(word*)((local9 + 2)) = arg1;    // $AAA9
    phi_ret_aaaa = arg1;    // $AAA9
    }
L_AAAA:
    return phi_ret_aaaa;    // $AAAA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AAAB
// $AAAB push_free_record
// (body @ $AAB0)

word push_free_record(word arg1) {
    *(word*)(arg1) = free_officer_pool;    // $AAB4
    arg1->field_19 = -1;    // $AABB
    free_officer_pool = arg1;    // $AABD
    return arg1;    // $AAC0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AAC1
// $AAC1 unlink_record
// (body @ $AAC6)

word unlink_record(word arg1, word arg2) {
    local11 = *(word*)(arg2);    // $AAC8
    local10 = list_find(arg1->list_next, arg2);    // $AAD2
    if (local10) goto L_AAEC;    // $AAD4
    if (local11) goto L_AAE6;    // $AAD8
L_AAE6:
    unlink_officer_from_list(get_officer_liege(arg2), arg1);    // $AAE2
    goto L_AAED;    // $AAE9
L_AAEC:
L_AAED:
    *(word*)(local10) = local11;    // $AAEE
    return local11;    // $AAEF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AAF0
// $AAF0 set_field2_bit0
// (body @ $AAF5)

word set_field2_bit0(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 1);    // $AAFC
    return *(byte*)((arg1 + 2));    // $AAFD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AAFE
// $AAFE set_window_origin
// (body @ $AB03)

word set_window_origin(word arg1, word arg2, word arg3) {
    if ((*(byte*)&arg1 != 255)) {    // $AB14
    } else {
    }
L_AB27:
    *(byte*)((((open_window_count - 1) << 1) + 0x791A)) = *(byte*)((((open_window_count - 1) << 1) + 0x791A));    // $AB27
    if ((*(byte*)&arg2 != 255)) {    // $AB39
    } else {
    }
L_AB4C:
    *(byte*)((((open_window_count - 1) << 1) + 0x791B)) = *(byte*)((((open_window_count - 1) << 1) + 0x791A));    // $AB4C
    if ((*(byte*)&arg3 != 255)) {    // $AB5C
    } else {
    }
L_AB6D:
    select_mode[open_window_count] = select_mode[open_window_count];    // $AB6D
    return select_mode[open_window_count];    // $AB6E
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AB6F
// $AB6F open_window
// (body @ $AB74)

word open_window(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = *(byte*)(((*(byte*)&arg3 << 1) + window_pos_table));    // $AB7D
    *(byte*)&local11 = *(byte*)(((*(byte*)&arg3 << 1) + 0xBE48));    // $AB89
    open_window_count = (open_window_count + 1);    // $AB90
    set_window_origin(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3);    // $AB9F
    vram_buffer_alloc(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 1), *(byte*)&local11);    // $ABB3
    local10 = *(word*)((((*(byte*)&arg3 << 1) << 1) + 0xBE51));    // $ABC1
    local9 = *(word*)((((*(byte*)&arg3 << 1) << 1) + 0xBE53));    // $ABCC
    vm_syscall(8, *(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 1), *(byte*)&local11, local10, local9, 250);    // $ABE3
    cursor_x = (*(byte*)&arg1 + 1);    // $ABEB
    return set_cursor_clamped((*(byte*)&arg1 + 1), (*(byte*)&arg2 + 1));    // $ABFC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $ABFD
// $ABFD close_window
// (body @ $AC02)

word close_window(void) {
    if (!(open_window_count)) return open_window_count;    // $AC05
    open_window_count = (open_window_count - 1);    // $AC0D
    *(byte*)&local11 = *(byte*)((open_window_count + 0x7917));    // $AC18
    return vram_buffer_free(*(byte*)(((open_window_count << 1) + 0x791A)), *(byte*)(((open_window_count << 1) + 0x791B)), *(byte*)(((*(byte*)&local11 << 1) + window_pos_table)), *(byte*)(((*(byte*)&local11 << 1) + 0xBE48)));    // $AC47
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AC48
// $AC48 save_screen_region
// (body @ $AC4D)

word save_screen_region(word arg1, word arg2, word arg3, word arg4) {
    vm_syscall(3, 0, 0);    // $AC50
    vm_syscall(24, arg1, arg2, arg3, arg4, 0x7DAC, ((arg3 * arg4) + 0x7DAC), 255);    // $AC68
    return vm_syscall(3, 0, 1);    // $AC73
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AC74
// $AC74 restore_screen_region
// (body @ $AC79)

word restore_screen_region(word arg1, word arg2, word arg3, word arg4) {
    vm_syscall(3, 0, 0);    // $AC7C
    vm_syscall(8, arg1, arg2, arg3, arg4, 0x7DAC, ((arg3 * arg4) + 0x7DAC), 255);    // $AC93
    return vm_syscall(3, 0, 1);    // $AC9E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AC9F
// $AC9F move_window
// (body @ $ACA4)

word move_window(word arg1, word arg2) {
    *(byte*)&local11 = select_mode[open_window_count];    // $ACAC
    *(byte*)(fp - 3) = *(byte*)((((open_window_count - 1) << 1) + 0x791A));    // $ACB9
    *(byte*)&local10 = *(byte*)((((open_window_count - 1) << 1) + 0x791B));    // $ACC6
    *(byte*)(fp - 5) = *(byte*)(((*(byte*)&local11 << 1) + window_pos_table));    // $ACD2
    *(byte*)&local9 = *(byte*)(((*(byte*)&local11 << 1) + 0xBE48));    // $ACDE
    save_screen_region(*(byte*)(fp - 3), *(byte*)&local10, *(byte*)(fp - 5), *(byte*)&local9);    // $ACF1
    vram_buffer_free(*(byte*)(fp - 3), *(byte*)&local10, *(byte*)(fp - 5), *(byte*)&local9);    // $AD05
    vram_buffer_alloc(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 5), *(byte*)&local9);    // $AD19
    restore_screen_region(*(byte*)&arg1, *(byte*)&arg2, *(byte*)(fp - 5), *(byte*)&local9);    // $AD2D
    return set_window_origin(*(byte*)&arg1, *(byte*)&arg2, 255);    // $AD40
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AD41
// $AD41 get_officer_display_stat
// (body @ $AD46)

word get_officer_display_stat(word arg1, word arg2) {
    switch (*(byte*)&arg2) {    // $AD49
    case 1:
    case 2:
    case 3:
        return *(byte*)(((*(byte*)&arg2 + arg1) + 3));    // $AD63
    case 4:
        return arg1->troops;    // $AD67
    case 5:
        return *(byte*)((arg1 + 8));    // $AD6B
    case 6:
        return ((unsigned)arg1->field_14 / (unsigned)100);    // $AD72
    default:
        return ((unsigned)arg1->field_14 / (unsigned)100);    // $AD73
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AD74
// $AD74 draw_officer_roster_row
// (body @ $AD79)

word draw_officer_roster_row(word arg1, word arg2, word arg3) {
    local11 = *(word*)(((*(byte*)&arg1 << 1) + 0x7A0F));    // $AD82
    local9 = (((*(byte*)&arg1 & 7) << 1) + 6);    // $AD8A
    set_text_color_clamp3(0);    // $AD8C
    if (!((roster_scroll & 1))) goto L_ADA5;    // $AD95
    if (!(is_field2_bit0(local11))) goto L_ADA5;    // $AD9D
L_ADA5:
    set_text_color_clamp3(3);    // $ADA1
    if (!((roster_scroll & 2))) goto L_ADBA;    // $ADAA
    if (is_field3_lonib_zero(local11)) goto L_ADBA;    // $ADB2
L_ADBA:
    set_text_color_clamp3(1);    // $ADB6
    set_cursor_clamped(8, local9);    // $ADBC
    draw_fmt(0xBE66, draw_entity_name(local11, 2));    // $ADCA
    set_cursor_clamped(4, (local9 + 1));    // $ADD2
    draw_fmt(0xBE6B, (*(byte*)&arg1 + 1), draw_entity_name(local11, 3));    // $ADE5
    set_text_color_clamp3(0);    // $ADEA
    set_cursor_clamped(18, local9);    // $ADF1
    if (!((*(byte*)&arg2 == 5))) goto L_AE0F;    // $ADFA
    if (!(is_list_head(local11))) goto L_AE0F;    // $AE02
    draw_fmt_mode1(0xBE75);    // $AE08
    goto L_AE26;    // $AE0C
L_AE0F:
    if (!(*(byte*)&arg2)) goto L_AE26;    // $AE12
L_AE26:
    draw_fmt_mode1_c69d(0xBE79, get_officer_display_stat(local11, *(byte*)&arg2));    // $AE22
    if (!(*(byte*)&arg3)) goto L_AE50;    // $AE29
    set_cursor_clamped(6, local9);    // $AE2E
    set_text_color_clamp3(3);    // $AE33
L_AE50:
    read_button_p0((*(byte*)((*(byte*)&arg1 + 0x7926)) ? 0xBE7D : 0xBE7F));    // $AE4C
    return set_text_color_clamp3(0);    // $AE55
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AE56
// $AE56 draw_officer_roster_page
// (body @ $AE5B)

word draw_officer_roster_page(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (*(byte*)&arg1 - 1);    // $AE5F
    set_cursor_clamped(5, 5);    // $AE64
    draw_fmt(msg_no_name, *(word*)(((*(byte*)&arg2 << 1) + 0xBE81)));    // $AE75
    do {    // $AE79
        draw_officer_roster_row(*(byte*)(fp - 1), *(byte*)&arg2, *(byte*)&arg3);    // $AE85
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AE8D
        if (!(*(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F)))) break;    // $AE99
    } while ((*(byte*)(fp - 1) & 7));    // $AEA1
L_AEA4:
    *(byte*)&local11 = (*(byte*)(fp - 1) & 7);    // $AEA9
    if ((*(byte*)(fp - 1) & 7)) {    // $AEAC
    }
L_AEC8:
    vm_syscall(7, 3, ((*(byte*)&local11 << 1) + 6), 18, ((8 - *(byte*)&local11) << 1), 0, 0);    // $AEC4
    return *(byte*)(fp - 1);    // $AECB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AECC
// $AECC clear_selection_flags
// (body @ $AED1)

word clear_selection_flags(void) {
    return memset(select_flags, 233, 0);    // $AEDC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AEDD
// $AEDD draw_info_message
// (body @ $AEE2)

word draw_info_message(word arg1, word arg2) {
    read_button_p0(0xBEE2);    // $AEE5
    switch (*(byte*)&arg1) {    // $AEEC
    case 0:
        local11 = *(byte*)((*(byte*)&arg2 + 0xBEC1));    // $AF03
        switch (local11) {    // $AF05
            case 0: goto L_AF14;    // $AF05
            case 1: goto L_AF2B;    // $AF05
            case 2: goto L_AF3D;    // $AF05
            case 3: goto L_AF1B;    // $AF05
            default: goto L_AF23;    // $AF05
        }    // $AF05
L_AF14:
L_AF1B:
        read_button_p0(msg_who_will);    // $AF17
        phi_af1f_0 = *(byte*)&arg2;    // $AF1E
L_AF1F:
L_AF23:
        draw_banked_message(phi_af1f_0);    // $AF1F
    default:
L_AF2A:
        return read_button_p0(0xBEF6);    // $AF2A
L_AF2B:
        draw_banked_message(*(byte*)&arg2);    // $AF2F
        read_button_p0(msg_whom);    // $AF36
        goto L_AF23;    // $AF3A
L_AF3D:
        phi_af1f_0 = 9;    // $AF3E
        goto L_AF1F;    // $AF3E
    case 1:
        phi_af4d_0 = 0xBEF8;    // $AF4A
        phi_af4d_1 = draw_entity_name(mem_7923, 0);    // $AF4A
L_AF4D:
        draw_fmt(phi_af4d_0, phi_af4d_1);    // $AF4D
        goto L_AF2A;    // $AF51
    case 2:
        draw_fmt(msg_master_who_will_rule_province, draw_entity_name(*(word*)(get_province_owner(province_index_to_ptr(roster_cursor))), 0), (roster_cursor + 1));    // $AF71
        goto L_AF2A;    // $AF75
    case 3:
        phi_af4d_0 = 0xBF35;    // $AF84
        phi_af4d_1 = draw_entity_name(mem_7923, 0);    // $AF84
        goto L_AF4D;    // $AF84
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AF87
// $AF87 draw_confirm_window
// (body @ $AF8C)

word draw_confirm_window(void) {
    vm_syscall(7, 3, 22, 26, 4, 0, 0);    // $AF95
    return read_button_p0(0xBF46);    // $AFA0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AFA1
// $AFA1 begin_fullscreen
// (body @ $AFA6)

word begin_fullscreen(void) {
    vram_buffer_alloc(0, 0, 32, 30);    // $AFAC
    fade_out_palette(0, 16);    // $AFB3
    set_screen_enable(1);    // $AFB8
    return clear_render_state();    // $AFBF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AFC0
// $AFC0 end_fullscreen
// (body @ $AFC5)

word end_fullscreen(void) {
    if (officer_select_keep) goto L_AFEB;    // $AFC8
    fade_out_palette(0, 16);    // $AFCE
    clear_render_state();    // $AFD2
    set_screen_enable(0);    // $AFD6
    vram_buffer_free(0, 0, 32, 30);    // $AFE0
L_AFEB:
    fade_in_palette(0, 16);    // $AFE7
    officer_select_keep = 0;    // $AFEC
    return 0;    // $AFEF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $AFF0
// $AFF0 draw_icon_2x2
// (body @ $AFF5)

word draw_icon_2x2(word arg1, word arg2, word arg3) {
    return vm_syscall(8, *(byte*)&arg1, *(byte*)&arg2, 2, 2, (((*(byte*)&arg3 << 1) << 1) + 0xB9AC), 0xB9C8, 245);    // $B014
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B015
// $B015 draw_labeled_box
// (body @ $B01A)

word draw_labeled_box(word arg1, word arg2, word arg3, word arg4) {
    if (*(byte*)&arg4) {    // $B01D
    } else {
    }
L_B039:
    *(byte*)(fp - 1) = (((unsigned)arg3 > (unsigned)5) ? 1 : 3);    // $B039
    return vm_syscall(8, *(byte*)&arg1, *(byte*)&arg2, 7, 2, ((arg3 * 14) + 0xB89C), ((*(byte*)(fp - 1) * 14) + 0xB864), 245);    // $B060
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B061
// $B061 draw_map_frame
// (body @ $B066)

word draw_map_frame(void) {
    vm_syscall(7, 2, 3, 1, 1, 58, 44);    // $B06F
    vm_syscall(7, 3, 3, 26, 1, 59, 44);    // $B07D
    vm_syscall(7, 29, 3, 1, 1, 60, 44);    // $B08B
    vm_syscall(7, 29, 4, 1, 22, 63, 44);    // $B09A
    vm_syscall(7, 29, 26, 1, 1, 66, 44);    // $B0A9
    vm_syscall(7, 3, 26, 26, 1, 65, 44);    // $B0B8
    vm_syscall(7, 2, 26, 1, 1, 64, 44);    // $B0C6
    vm_syscall(7, 2, 4, 1, 22, 61, 44);    // $B0D4
    return vm_syscall(7, 3, 22, 26, 1, 59, 44);    // $B0E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B0E8
// $B0E8 draw_command_panel
// (body @ $B0ED)

word draw_command_panel(void) {
    draw_map_frame();    // $B0ED
    draw_labeled_box(21, 10, 5, 1);    // $B0F5
    draw_labeled_box(21, 13, 0, 1);    // $B0FE
    return draw_labeled_box(21, 16, 6, 1);    // $B10C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B10D
// $B10D draw_status_number
// (body @ $B112)

word draw_status_number(word arg1) {
    set_cursor_clamped(3, 25);    // $B115
    return draw_fmt(msg_c0_generals_chosen, *(byte*)&arg1);    // $B124
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B125
// $B125 command_menu_nav
// (body @ $B12A)

word command_menu_nav(word arg1) {
    local9 = 0;    // $B12B
    local11 = 0;    // $B12C
    phi_val_b12f = *(word*)(arg1);    // $B12E
L_B12F:
    local10 = phi_val_b12f;    // $B12F
L_B130:
    if ((local11 == 1)) {    // $B133
    } else {
    }
L_B143:
    local9 = (local11 ? 6 : 5);    // $B143
    *(byte*)(fp - 9) = ((local11 * 3) + 10);    // $B148
L_B157:
    draw_labeled_box(21, *(byte*)(fp - 9), local9, 0);    // $B153
    if (read_button(0)) goto L_B157;    // $B15C
L_B15F:
    local8 = read_button(0);    // $B164
    if (!(read_button(0))) goto L_B15F;    // $B165
    if ((local8 != 128)) {    // $B16D
    }
L_B17C:
    draw_labeled_box(21, *(byte*)(fp - 9), local9, 1);    // $B178
    switch (local8) {    // $B17D
        case 1: goto L_B19A;    // $B17D
        case 2: goto L_B19F;    // $B17D
        case 16: goto L_B1A4;    // $B17D
        case 32: goto L_B1B6;    // $B17D
        case 64: goto L_B19F;    // $B17D
        case 128: goto L_B1C1;    // $B17D
        default: goto L_B130;    // $B17D
    }    // $B17D
L_B19A:
    *(word*)(arg1) = local10;    // $B19C
    return local11;    // $B19E
L_B19F:
    *(word*)(arg1) = local10;    // $B1A1
    return 3;    // $B1A3
L_B1A4:
    goto L_B1B2;    // $B1AE
L_B1B1:
L_B1B2:
    local11 = (local11 ? (local11 - 1) : 0);    // $B1B2
    goto L_B130;    // $B1B3
L_B1B6:
    if ((local11 == 2)) goto L_B1B1;    // $B1B9
    goto L_B1B2;    // $B1BE
L_B1C1:
    if ((local11 != 1)) goto L_B130;    // $B1C4
    if ((local10 != 4)) goto L_B1D1;    // $B1CA
    phi_val_b12f = 0;    // $B1CE
    goto L_B12F;    // $B1CE
L_B1D1:
    phi_val_b12f = (local10 + 1);    // $B1D3
    goto L_B12F;    // $B1D3
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B1D6
// $B1D6 draw_roster_count_header
// (body @ $B1DB)

word draw_roster_count_header(word arg1, word arg2, word arg3) {
    if ((!(((unsigned)*(byte*)&arg2 > (unsigned)(*(byte*)&arg3 ? 2 : 1))))) return ((unsigned)*(byte*)&arg2 <= (unsigned)(*(byte*)&arg3 ? 2 : 1));    // $B1EC
    if (*(byte*)&arg3) {    // $B1F3
    *(word*)(fp - 15) = 0x7927;    // $B1F9
    *(word*)(fp - 7) = 0x7A11;    // $B1FE
    } else {
    *(word*)(fp - 15) = 0x7926;    // $B206
    *(word*)(fp - 7) = 0x7A0F;    // $B20B
    *(byte*)&arg2 = (*(byte*)&arg2 + 1);    // $B211
    }
L_B214:
    *(byte*)&arg2 = (*(byte*)&arg2 - 1);    // $B21C
    call_in_bank(2, 240, 0xB37D, *(word*)(fp - 7), *(word*)(fp - 15), *(byte*)&arg2, *(byte*)&arg1);    // $B22B
    phi_ret_b23c = select_mode;    // $B232
    if (phi_ret_b23c) {    // $B232
    phi_ret_b23c = list_walk_bd3e(officer_work_list);    // $B238
    }
L_B23C:
    return phi_ret_b23c;    // $B23C
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B23D
// $B23D list_scroll_select
// (body @ $B242)

word list_scroll_select(word arg1, word arg2, word arg3, word arg4, word arg5) {
    do {    // $B242
    } while (read_button(0));    // $B247
    local10 = *(word*)(arg2);    // $B24C
    local4 = (((arg1 - 1) * arg5) + arg4);    // $B254
    if (((unsigned)local10 > (unsigned)local4)) {    // $B258
    local10 = local4;    // $B25C
    }
L_B25D:
    local7 = 0;    // $B25E
    local3 = 0;    // $B260
L_B261:
    vm_syscall(9, 0, (arg3 << 3), (((local10 << 3) - 1) - (mem_7C8A ? 4 : 0)), 1, 225);    // $B27E
    local8 = (((unsigned)(local10 - arg4) / (unsigned)arg5) + 1);    // $B289
    if (local3) {    // $B28B
    }
L_B294:
    wait_button_change_or_timeout(local7, 6);    // $B290
    local7 = local3;    // $B295
    local3 = 0;    // $B297
    local3 = read_button(0);    // $B29D
    switch (read_button(0)) {    // $B29E
        case 1: goto L_B2BB;    // $B29E
        case 2: goto L_B2D6;    // $B29E
        case 16: goto L_B2F2;    // $B29E
        case 32: goto L_B30F;    // $B29E
        case 64: goto L_B320;    // $B29E
        case 128: goto L_B33B;    // $B29E
        default: goto L_B261;    // $B29E
    }    // $B29E
L_B2BB:
    vm_syscall(9, 0, 0, 248, 1, 225);    // $B2C5
    do {    // $B2C9
    } while (read_button(0));    // $B2CE
    *(word*)(arg2) = local10;    // $B2D3
    return local8;    // $B2D5
L_B2D6:
    vm_syscall(9, 0, 0, 248, 1, 225);    // $B2E0
    do {    // $B2E4
    } while (read_button(0));    // $B2E9
    *(word*)(arg2) = local10;    // $B2EE
    return -1;    // $B2F1
L_B2F2:
    if (((unsigned)local10 > (unsigned)arg4)) {    // $B2F5
    phi_val_b31c = (local10 - arg5);    // $B2FC
    } else {
L_B305:
    phi_val_b31c = (((arg1 - 1) * arg5) + arg4);    // $B306
    goto L_B31C;    // $B306
L_B309:
    goto L_B305;    // $B30C
L_B30F:
    if (((unsigned)(((unsigned)(local10 - arg4) / (unsigned)arg5) + 1) < (unsigned)arg1)) goto L_B309;    // $B318
    phi_val_b31c = arg4;    // $B31B
    }
L_B31C:
    local10 = phi_val_b31c;    // $B31C
    goto L_B261;    // $B31D
L_B320:
    if (mem_7C8A) goto L_B261;    // $B323
    vm_syscall(9, 0, 0, 248, 1, 225);    // $B330
    *(word*)(arg2) = local10;    // $B336
    return 0x4000;    // $B33A
L_B33B:
    if (mem_7C8A) goto L_B261;    // $B33E
    vm_syscall(9, 0, 0, 248, 1, 225);    // $B34B
    *(word*)(arg2) = local10;    // $B351
    return 0x8000;    // $B355
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B356
// $B356 select_one_officer
// (body @ $B35B)

word select_one_officer(word arg1, word arg2, word arg3, word arg4, word arg5) {
    *(byte*)(fp - 3) = officer_select_screen(0, *(byte*)&arg2, *(byte*)&arg5, *(byte*)&arg1, *(byte*)&arg4, 1, *(byte*)&arg3);    // $B375
    if (!(*(byte*)(fp - 3))) return 0;    // $B37B
    while (((unsigned)*(byte*)&local10 < (unsigned)*(byte*)&arg2)) {    // $B39F
        if (*(byte*)((*(byte*)&local10 + 0x7926))) {    // $B38C
        local11 = *(word*)(((*(byte*)&local10 << 1) + 0x7A0F));    // $B398
        return local11;    // $B39A
        }
L_B39B:
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $B39F
    }
    return 0;    // $B3AF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B3B0
// $B3B0 officer_select_screen
// (body @ $B3B5)

word officer_select_screen(word arg1, word arg2, word arg3, word arg4, word arg5, word arg6, word arg7) {
    *(byte*)(fp - 19) = ((select_mode & 128) ? 0 : 1);    // $B3C4
    select_mode = (select_mode & 127);    // $B3CE
    if (!((*(byte*)&arg2 == 255))) goto L_B3F1;    // $B3D8
    *(byte*)&arg2 = collect_officers(arg1->list_next, 9);    // $B3E4
    if (*(byte*)&arg2) goto L_B3F1;    // $B3EA
    return 255;    // $B3F0
L_B3F1:
    begin_fullscreen();    // $B3F1
    draw_command_panel();    // $B3F4
    *(byte*)&local9 = (((unsigned)*(byte*)&arg2 > (unsigned)8) ? 0 : 1);    // $B404
    clear_selection_flags();    // $B407
    if (!((*(byte*)&arg7 != 255))) goto L_B41A;    // $B411
    goto L_B427;    // $B417
L_B41A:
L_B427:
    roster_scroll = ((turn_phase_flags & 1) ? 2 : 3);    // $B427
    *(byte*)&local10 = draw_officer_roster_page(1, *(byte*)&arg4, 1);    // $B434
    fade_in_palette(0, 16);    // $B43A
    *(byte*)(fp - 5) = 0;    // $B43F
    local7 = 0;    // $B443
    local4 = 0;    // $B445
    *(byte*)(fp - 3) = 1;    // $B447
    local3 = 7;    // $B44B
L_B44C:
    set_cursor_clamped(3, 23);    // $B44F
    if (!((*(byte*)&arg7 != 255))) goto L_B48A;    // $B45A
    draw_info_message(*(byte*)&arg5, *(byte*)&arg3);    // $B465
    set_cursor_clamped(3, 25);    // $B46C
    draw_fmt(0xBF98, (mem_7921 ? 0xBF9B : 0xBFA4));    // $B483
    goto L_B4BD;    // $B487
L_B48A:
    switch (*(byte*)&arg3) {    // $B48D
        case 0: goto L_B49C;    // $B48D
        case 1: goto L_B49C;    // $B48D
        case 2: goto L_B49C;    // $B48D
        case 3: goto L_B4CB;    // $B48D
        default: goto L_B4D1;    // $B48D
    }    // $B48D
L_B49C:
    phi_b49f_0 = 0xBFB5;    // $B49C
L_B49F:
L_B4A3:
    read_button_p0(phi_b49f_0);    // $B49F
    read_button_p0(0xBFD3);    // $B4A6
    if (!((*(byte*)&arg5 != 255))) goto L_B4BD;    // $B4B1
L_B4BD:
    draw_status_number(*(byte*)(fp - 5), local7);    // $B4B9
    local5 = (*(byte*)&local10 & 7);    // $B4C2
L_B4CB:
    phi_b49f_0 = 0xBFBF;    // $B4CE
    goto L_B49F;    // $B4CE
L_B4D1:
    read_button_p0(msg_who_will_bfc9);    // $B4D4
    draw_fmt(*(word*)((((*(byte*)&arg3 + -4) << 1) + 0xBF65)));    // $B4E4
    goto L_B4A3;    // $B4E8
    local5 = (local5 ? draw_fmt(*(word*)((((*(byte*)&arg3 + -4) << 1) + 0xBF65))) : 8);    // $B4EC
    local6 = list_scroll_select(local5, &local3, 3, 7, 2);    // $B4F9
    switch (local6) {    // $B4FB
        case 65535: goto L_B50C;    // $B4FB
        case 16384: goto L_B44C;    // $B4FB
        case 32768: goto L_B521;    // $B4FB
        default: goto L_B59D;    // $B4FB
    }    // $B4FB
L_B50C:
    if (!((*(byte*)&arg7 != 255))) goto L_B51C;    // $B513
    if (!(mem_7921)) goto L_B44C;    // $B519
L_B51C:
    end_fullscreen();    // $B51C
    return 0;    // $B520
L_B521:
    switch (command_menu_nav(&local4)) {    // $B529
        case 2: goto L_B53A;    // $B529
        case 1: goto L_B55B;    // $B529
        case 0: goto L_B57D;    // $B529
        default: goto L_B44C;    // $B529
    }    // $B529
L_B53A:
    if (!((*(byte*)&arg7 != 255))) goto L_B550;    // $B541
    if (mem_7921) goto L_B550;    // $B547
    if (!(*(byte*)(fp - 5))) goto L_B44C;    // $B54D
L_B550:
    mem_7921 = 1;    // $B551
    end_fullscreen();    // $B554
    return *(byte*)(fp - 5);    // $B55A
L_B55B:
L_B56A:
    draw_roster_count_header((local4 + 1), *(byte*)&arg2, *(byte*)(fp - 19));    // $B566
    *(byte*)&local10 = draw_officer_roster_page(*(byte*)(fp - 3), *(byte*)&arg4, 1);    // $B577
    goto L_B44C;    // $B57A
L_B57D:
    if (*(byte*)&local9) goto L_B44C;    // $B580
    if (*(word*)(((*(byte*)&local10 << 1) + 0x7A0F))) goto L_B593;    // $B58C
    goto L_B597;    // $B590
L_B593:
L_B597:
    *(byte*)(fp - 3) = (*(byte*)&local10 + 1);    // $B597
    goto L_B56A;    // $B59A
L_B59D:
    local8 = ((*(byte*)(fp - 3) + local6) + -2);    // $B5A4
    local11 = *(word*)(((local8 << 1) + 0x7A0F));    // $B5AC
    if (!((*(byte*)&arg7 != 255))) goto L_B5DA;    // $B5B4
    if (!((roster_scroll & 1))) goto L_B5C7;    // $B5BC
    if (is_field2_bit0(local11)) goto L_B44C;    // $B5C4
L_B5C7:
    if (!((roster_scroll & 2))) goto L_B5F2;    // $B5CC
    if (is_field3_lonib_zero(local11)) goto L_B5F2;    // $B5D4
    goto L_B44C;    // $B5D7
L_B5DA:
    if (!(is_field3_lonib_zero(local11))) goto L_B44C;    // $B5DF
    if ((turn_phase_flags & 1)) goto L_B5F2;    // $B5E7
    if (is_field2_bit0(local11)) goto L_B44C;    // $B5EF
L_B5F2:
    if (!(select_flags[local8])) goto L_B60C;    // $B5F8
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) - 1);    // $B5FF
    goto L_B626;    // $B609
L_B60C:
    if ((*(byte*)(fp - 5) == *(byte*)&arg6)) goto L_B44C;    // $B615
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $B61C
L_B626:
    select_flags[local8] = 1;    // $B626
    if (!(((unsigned)local8 < (unsigned)*(byte*)&local10))) goto L_B646;    // $B62E
    if (!(((unsigned)local8 >= (unsigned)(*(byte*)(fp - 3) - 1)))) goto L_B646;    // $B639
L_B646:
    draw_officer_roster_row(local8, *(byte*)&arg4, 1);    // $B642
    if (!((*(byte*)(fp - 5) == *(byte*)&arg6))) goto L_B44C;    // $B64F
    if (!((*(byte*)&arg6 == 1))) goto L_B44C;    // $B657
    if (!((*(byte*)&arg7 != 255))) goto L_B670;    // $B661
    if (mem_7921) goto L_B670;    // $B667
    if (!(*(byte*)(fp - 5))) goto L_B44C;    // $B66D
L_B670:
    mem_7921 = 1;    // $B671
    end_fullscreen();    // $B674
    return *(byte*)(fp - 5);    // $B67A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B67B
// $B67B officer_rank_value
// (body @ $B680)

word officer_rank_value(word arg1) {
    local11 = (arg1 + 4);    // $B682
    return max16(*(byte*)(local11), max16(*(byte*)((local11 + 1)), *(byte*)((local11 + 2))));    // $B697
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B698
// $B698 officer_avg_attr
// (body @ $B69D)

word officer_avg_attr(word arg1) {
    local11 = (arg1 + 4);    // $B69F
    return ((unsigned)((*(byte*)(local11) + *(byte*)((local11 + 1))) + *(byte*)((local11 + 2))) / (unsigned)3);    // $B6B0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B6B1
// $B6B1 pick_best_officer
// (body @ $B6B6)

word pick_best_officer(word arg1, word arg2) {
    *(byte*)(fp - 1) = 0;    // $B6B7
    *(word*)(fp - 9) = *(word*)(get_province_owner(arg1));    // $B6C0
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)*(byte*)&arg2)) {    // $B721
        *(word*)(fp - 5) = *(word*)(((*(byte*)(fp - 3) << 1) + 0x7A0F));    // $B6CF
        if (!(!((get_entity_namefield_word(*(word*)(fp - 5), 0) & get_entity_namefield_word(*(word*)(fp - 9), 0))))) return *(word*)(fp - 5);    // $B6E2
        *(byte*)&local11 = ((((unsigned)officer_avg_attr(*(word*)(fp - 5)) >> 1) + *(byte*)((*(word*)(fp - 5) + 8))) + min16((*(byte*)((*(word*)(fp - 5) + 9)) * 5), 100));    // $B70B
        if (((unsigned)((((unsigned)officer_avg_attr(*(word*)(fp - 5)) >> 1) + *(byte*)((*(word*)(fp - 5) + 8))) + min16((*(byte*)((*(word*)(fp - 5) + 9)) * 5), 100)) > (unsigned)*(byte*)(fp - 1))) {    // $B710
        *(byte*)(fp - 1) = *(byte*)&local11;    // $B716
        *(word*)(fp - 7) = *(word*)(fp - 5);    // $B71B
        }
L_B71D:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B721
    }
    return *(word*)(fp - 7);    // $B732
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B733
// $B733 move_officer_to_front
// (body @ $B738)

word move_officer_to_front(word arg1, word arg2) {
    phi_ret_b757 = (arg1->list_next != arg2);    // $B73D
    if (phi_ret_b757) {    // $B73D
    *(word*)(list_find(arg1->list_next, arg2)) = *(word*)(arg2);    // $B74C
    *(word*)(arg2) = arg1->list_next;    // $B751
    arg1->list_next = arg2;    // $B756
    phi_ret_b757 = arg2;    // $B756
    }
L_B757:
    return phi_ret_b757;    // $B757
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B758
// $B758 choose_province_officer
// (body @ $B75D)

word choose_province_officer(word arg1) {
    if (!(arg1->list_next)) goto L_B77B;    // $B760
    if (is_list_head(arg1->list_next)) goto L_B77B;    // $B76B
    if ((list_count(arg1->list_next) == 1)) {    // $B778
L_B77B:
    return (list_count(arg1->list_next) == 1);    // $B77B
    }
L_B77C:
    *(byte*)(fp - 3) = collect_officers(arg1, 1);    // $B782
    if (is_province_flag_set(get_province_owner(arg1))) {    // $B78F
    if (is_field16_bit2(arg1)) goto L_B7E9;    // $B797
    local9 = map_sel_cursor;    // $B79D
    if (map_sel_cursor) goto L_B7B0;    // $B7A1
    if ((sel_cursor == arg1)) goto L_B7B0;    // $B7A9
    map_sel_cursor = arg1;    // $B7AD
L_B7B0:
    *(byte*)&local10 = record_to_province_index(arg1);    // $B7B5
    mem_7921 = 0;    // $B7B9
    roster_cursor = *(byte*)&local10;    // $B7BF
    local8 = active_record;    // $B7C5
    active_record = 0;    // $B7C7
    select_mode = -128;    // $B7CC
    local11 = select_one_officer(5, *(byte*)(fp - 3), 0, 2, 255);    // $B7DD
    active_record = local8;    // $B7DF
    map_sel_cursor = local9;    // $B7E3
    } else {
    local11 = pick_best_officer(arg1, *(byte*)(fp - 3));    // $B7F2
    }
L_B7F3:
    return move_officer_to_front(arg1, local11);    // $B7F9
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B7FA
// $B7FA draw_map_select_cursor
// (body @ $B7FF)

word draw_map_select_cursor(word arg1, word arg2, word arg3) {
    return vm_syscall(9, 63, ((arg1 << 3) + 4), (*(byte*)&arg3 ? ((arg2 << 3) + 3) : 248), 3, 81);    // $B81F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B820
// $B820 is_field17_bit6
// (body @ $B825)

word is_field17_bit6(word arg1) {
    return ((*(byte*)((arg1 + 17)) & 64) ? 1 : 0);    // $B834
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B835
// $B835 province_at_map_cell
// (body @ $B83A)

word province_at_map_cell(word arg1, word arg2) {
    read_banked_data(2, 240, ((((arg2 + -3) * 28) + arg1) + 0xB7D2), (fp - 1), 1);    // $B850
    if ((*(byte*)(fp - 1) == 255)) {    // $B85B
    phi_ret_b86d = 0;    // $B85F
    } else {
    phi_ret_b86d = (((*(byte*)(fp - 1) - 1) * 25) + 0x73F4);    // $B86C
    }
L_B86D:
    return phi_ret_b86d;    // $B86D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B86E
// $B86E button_repeat_delay
// (body @ $B873)

word button_repeat_delay(word arg1, word arg2) {
    while ((arg2 + 1)) {    // $B887
        if ((!((read_button(0) == arg1)))) return 15;    // $B87D
        vm_syscall(14);    // $B883
        arg2 = (arg2 - 1);    // $B889
    }
    arg2 = (arg1 ? (arg2 - 1) : 15);    // $B898
    return ((arg2 >= 2) ? arg2 : 2);    // $B8A4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B8A5
// $B8A5 select_province_on_map
// (body @ $B8AA)

word select_province_on_map(word arg1) {
    vm_syscall(5, 0xDE4F);    // $B8AE
    local11 = (active_record ? active_record : 0x75B6);    // $B8C1
    native_vm_callback_bc2d();    // $B8C2
    local10 = get_record_map_coord(local11, 0);    // $B8CB
    local9 = get_record_map_coord(local11, 1);    // $B8D2
    draw_selection_cursors();    // $B8D3
    local7 = 15;    // $B8D7
    while (1) {    // $B8D8
L_B8D8:
        draw_map_select_cursor(local10, local9, 1);    // $B8DB
        blink_selection_cursors();    // $B8DF
        local8 = read_button(0);    // $B8E7
        local7 = button_repeat_delay(local8, local7);    // $B8EE
        switch (local8) {    // $B8F0
            case 1: goto L_B90D;    // $B8F0
            case 2: goto L_B93B;    // $B8F0
            case 16: goto L_B956;    // $B8F0
            case 32: goto L_B96C;    // $B8F0
            case 64: goto L_B977;    // $B8F0
            case 128: goto L_B98D;    // $B8F0
            default: goto L_B8D8;    // $B8F0
        }    // $B8F0
L_B90D:
        local11 = province_at_map_cell(local10, local9);    // $B913
        if (!(province_at_map_cell(local10, local9))) continue;    // $B914
        if (!(is_field17_bit6(local11))) continue;    // $B91C
        draw_map_select_cursor(local10, local9, 0);    // $B922
        guarded_call_c958();    // $B926
        vm_syscall(5, 0xDE57);    // $B92D
        return (((unsigned)(local11 - 0x73F4) / (unsigned)25) + 1);    // $B93A
L_B93B:
        if (!(*(byte*)&arg1)) continue;    // $B93E
        draw_map_select_cursor(local10, local9, 0);    // $B944
        guarded_call_c958();    // $B948
        vm_syscall(5, 0xDE57);    // $B94F
        return -1;    // $B955
L_B956:
        goto L_B968;    // $B963
L_B966:
L_B968:
        local9 = (((unsigned)local9 > (unsigned)3) ? (local9 - 1) : (local9 + 1));    // $B968
        continue;    // $B969
L_B96C:
        if (((unsigned)local9 < (unsigned)20)) goto L_B966;    // $B970
        goto L_B968;    // $B974
L_B977:
        goto L_B989;    // $B984
L_B987:
L_B989:
        local10 = (((unsigned)local10 > (unsigned)2) ? (local10 - 1) : (local10 + 1));    // $B989
        continue;    // $B98A
L_B98D:
        if (((unsigned)local10 < (unsigned)29)) goto L_B987;    // $B991
        goto L_B989;    // $B995
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B998
// $B998 officer_attr_diff
// (body @ $B99D)

word officer_attr_diff(word arg1, word arg2) {
    local11 = (get_entity_namefield_b847(arg1, 0) - get_entity_namefield_b847(arg2, 0));    // $B9AC
    return ((local11 < 0) ? (-local11) : local11);    // $B9B9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $B9BA
// $B9BA find_free_popup_pos
// (body @ $B9BF)

word find_free_popup_pos(word arg1, word arg2) {
    local10 = -1;    // $B9C1
    local11 = -1;    // $B9C2
    if (sel_cursor) {    // $B9C6
    local11 = ((((unsigned)get_record_map_coord(sel_cursor, 1) / (unsigned)12) << 1) + ((unsigned)get_record_map_coord(sel_cursor, 0) >> 4));    // $B9E1
    }
L_B9E2:
    if (map_sel_cursor) {    // $B9E5
    local10 = ((((unsigned)get_record_map_coord(map_sel_cursor, 1) / (unsigned)12) << 1) + ((unsigned)get_record_map_coord(map_sel_cursor, 0) >> 4));    // $BA00
    }
L_BA01:
    local9 = (open_window_count ? 2 : 1);    // $BA0C
    phi_val_ba22 = 0;    // $BA0E
    while (local9) {    // $BA22
        if ((local11 != local8)) {    // $BA14
        if ((local10 != local8)) {    // $BA1A
        local9 = (local9 - 1);    // $BA1F
        }
        }
L_BA20:
        phi_val_ba22 = (local8 + 1);    // $BA21
        local8 = phi_val_ba22;    // $BA22
    }
    *(byte*)(arg1) = *(byte*)((((local8 - 1) << 1) + 0xBFD5));    // $BA30
    *(byte*)(arg2) = *(byte*)((((local8 - 1) << 1) + 0xBFD6));    // $BA3A
    return *(byte*)((((local8 - 1) << 1) + 0xBFD6));    // $BA3B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank00.asm sub $BA3C
// $BA3C draw_map_popup
// (body @ $BA41)

word draw_map_popup(word arg1) {
    phi_ret_ba88 = (option_flags & 4);    // $BA46
    if (phi_ret_ba88) {    // $BA46
    find_free_popup_pos((fp - 3), &local10);    // $BA51
    open_window(*(byte*)(fp - 3), *(byte*)&local10, 4);    // $BA5E
    phi_ret_ba88 = vm_syscall(8, (*(byte*)(fp - 3) + 3), (*(byte*)&local10 + 2), 7, 5, ((arg1 * 35) + 0xBABC), ((arg1 * 35) + 0xBC3D), 245);    // $BA84
    }
L_BA88:
    return phi_ret_ba88;    // $BA88
}
