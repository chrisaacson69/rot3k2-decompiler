// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8003
// $8003 reveal_image_palette_ramp
// (body @ $8008)

word reveal_image_palette_ramp(word arg1, word arg2, word arg3, word arg4) {
    goto L_808C;    // $8009
L_800C:
    local10 = arg4;    // $800D
    local11 = (arg2 + arg3);    // $8011
    goto L_8082;    // $8012
L_8015:
    *(byte*)&local9 = ((*(byte*)(fp - 5) << 4) + (*(byte*)((((*(byte*)&arg1 << 4) + ((local11 - 1) & 15)) + 0x8CB8)) & 15));    // $8030
    if (((unsigned)*(byte*)&local9 > (unsigned)*(byte*)((((*(byte*)&arg1 << 4) + ((local11 - 1) & 15)) + 0x8CB8)))) {    // $804A
    *(byte*)&local9 = *(byte*)((((*(byte*)&arg1 << 4) + ((local11 - 1) & 15)) + 0x8CB8));    // $805E
    }
L_8061:
    vm_syscall(10, (local11 - 1), *(byte*)&local9);    // $8069
    goto L_8075;    // $806D
L_8070:
L_8075:
    vm_syscall(14);    // $8071
    local10 = (local10 - 1);    // $8077
    if ((local10 + 1)) goto L_8070;    // $8079
    local11 = (local11 - 1);    // $807E
    local10 = arg4;    // $8081
L_8082:
    if (((unsigned)local11 > (unsigned)arg2)) goto L_8015;    // $8085
L_808C:
    *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $808C
    if (((unsigned)*(byte*)(fp - 5) < (unsigned)4)) goto L_800C;    // $8094
    mem_7C87 = 1;    // $8098
    return 1;    // $809B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $809C
// $809C wait_or_skip_frames
// (body @ $80A1)

word wait_or_skip_frames(word arg1) {
    while (arg1) {    // $80C2
        if ((read_button(0) == 8)) goto L_80B8;    // $80AB
        if ((read_button(0) == 9)) {    // $80B5
L_80B8:
        return 1;    // $80B9
        }
L_80BA:
        vm_syscall(14);    // $80BB
        arg1 = (arg1 - 1);    // $80C1
    }
    return 0;    // $80C7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $80C8
// $80C8 fill_palette_color
// (body @ $80CD)

word fill_palette_color(word arg1) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)20)) {    // $80E3
        vm_syscall(10, *(byte*)(fp - 1), *(byte*)&arg1);    // $80DB
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $80E3
    }
    return wait_n_frames(5);    // $80F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $80F5
// $80F5 draw_sprite_grid
// (body @ $80FA)

word draw_sprite_grid(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local9 = 0;    // $80FB
    phi_val_8130 = 0;    // $80FD
    goto L_8130;    // $80FD
L_8100:
    phi_val_8127 = 0;    // $8101
    goto L_8127;    // $8101
L_8104:
    local9 = (local9 + 1);    // $811D
    vm_syscall(9, (local9 - 1), ((local11 << 3) + arg2), (((local10 << 3) + arg3) - 1), 0, *(byte*)((((local10 * arg4) + arg1) + local11)));    // $8121
    phi_val_8127 = (local11 + 1);    // $8126
L_8127:
    local11 = phi_val_8127;    // $8127
    if (((unsigned)local11 < (unsigned)arg4)) goto L_8104;    // $812B
    phi_val_8130 = (local10 + 1);    // $812F
L_8130:
    local10 = phi_val_8130;    // $8130
    if (((unsigned)local10 < (unsigned)arg5)) goto L_8100;    // $8135
    return ((unsigned)local10 < (unsigned)arg5);    // $8138
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8139
// $8139 play_ending_cutscene
// (body @ $813E)

word play_ending_cutscene(void) {
    vm_syscall(8, 11, 9, 10, 6, 0xBD04, 0xBD40, 243);    // $814C
    reveal_image_palette_ramp(1, 0, 16, 0);    // $8155
    vm_syscall(8, 8, 17, 16, 2, 0x9EA8, 0x9EC8, 242);    // $8169
    if (wait_or_skip_frames(120)) goto L_8449;    // $8173
    fade_out_palette(0, 16);    // $8179
    clear_render_state();    // $817D
    reveal_image_palette_ramp(1, 0, 16, 0);    // $8185
    vm_syscall(8, 3, 14, 26, 2, 0x9F58, 0x9F8C, 242);    // $8198
    if (wait_or_skip_frames(120)) goto L_8449;    // $81A2
    fade_out_palette(0, 16);    // $81A8
    clear_render_state();    // $81AC
    reveal_image_palette_ramp(1, 0, 16, 0);    // $81B4
    vm_syscall(8, 13, 10, 7, 3, 0x9FC0, 0x9FD5, 242);    // $81C6
    vm_syscall(8, 3, 14, 28, 2, 0x9EE8, 0x9F20, 242);    // $81D9
    if (wait_or_skip_frames(120)) goto L_8449;    // $81E3
    clear_render_state();    // $81E6
    if (wait_or_skip_frames(60)) goto L_8449;    // $81EF
    palette_copy_to_shadow(0, 16, 0x8CB8);    // $81F8
    vm_syscall(14);    // $81FD
    vm_syscall(8, 5, 10, 21, 9, 0x9D2E, 0x9DEB, 242);    // $8210
    vm_syscall(8, 13, 3, 7, 9, 0xBED2, 0xBF11, 243);    // $8222
    vm_syscall(8, 14, 18, 5, 4, 0xBF50, 0xBF64, 243);    // $8235
    maybe_reset_audio();    // $8239
    play_music_track(17);    // $823E
    set_sound_param_wrap(0);    // $8243
    goto L_8260;    // $8248
L_824B:
    vm_syscall(10, *(byte*)(fp - 1), 1);    // $8251
    vm_syscall(14);    // $8256
L_8260:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 4);    // $8260
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) goto L_824B;    // $8268
    *(byte*)(fp - 1) = 0;    // $826C
    *(byte*)(fp - 5) = 1;    // $8270
    goto L_82BC;    // $8273
L_8276:
    vm_syscall(10, 7, 48);    // $827A
    vm_syscall(14);    // $827F
    vm_syscall(10, 3, 48);    // $8287
    vm_syscall(14);    // $828C
    vm_syscall(10, 7, 15);    // $8293
    vm_syscall(14);    // $8298
    vm_syscall(10, 3, 1);    // $829F
    vm_syscall(14);    // $82A4
    if (wait_or_skip_frames(45)) {    // $82AE
    *(byte*)(fp - 5) = 0;    // $82B2
    }
L_82B5:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $82B9
L_82BC:
    if (!(((unsigned)*(byte*)(fp - 1) < (unsigned)3))) goto L_82CA;    // $82C1
    if (*(byte*)(fp - 5)) goto L_8276;    // $82C7
L_82CA:
    if (*(byte*)(fp - 5)) goto L_82D6;    // $82CD
L_82D0:
    maybe_reset_audio();    // $82D0
    goto L_8449;    // $82D3
L_82D6:
    if (wait_or_skip_frames(120)) goto L_82D0;    // $82DC
    vm_syscall(7, 13, 3, 7, 9, 0, 0);    // $82E6
    vm_syscall(7, 14, 18, 5, 4, 0, 0);    // $82F2
    palette_copy_to_shadow(12, 4, 0x8D34);    // $82FB
    vm_syscall(14);    // $8300
    if (wait_or_skip_frames(120)) goto L_82D0;    // $830A
L_8315:
    reveal_image_palette_ramp(7, 0, 12, 0);    // $8311
    if (audio_is_playing_wrap()) goto L_8315;    // $8318
    if (wait_or_skip_frames(60)) goto L_8449;    // $8321
    maybe_reset_audio();    // $8324
    play_music_track(0);    // $8328
    set_sound_param_wrap(1);    // $832D
    if (wait_or_skip_frames(30)) goto L_8449;    // $8337
    goto L_83C9;    // $833B
L_833E:
    palette_copy_to_shadow(0, 16, 0x8CB8);    // $8344
    vm_syscall(14);    // $8349
    clear_render_state();    // $834D
    vm_syscall(8, 12, 7, 8, 8, ((*(byte*)(fp - 1) << 6) + 0x9A2E), ((*(byte*)(fp - 1) << 6) + 0x9B2E), 242);    // $836C
    palette_copy_to_shadow(0, 16, (((*(byte*)(fp - 1) + 2) << 4) + 0x8CB8));    // $837E
    vm_syscall(14);    // $8383
    goto L_83B0;    // $8388
L_838B:
    set_cursor_clamped(7, (*(byte*)(fp - 3) + 17));    // $8392
    read_button_p0(*(word*)((((*(byte*)(fp - 1) * 12) + (*(byte*)(fp - 3) << 1)) + 0x8D58)));    // $83A8
L_83B0:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $83B0
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) goto L_838B;    // $83B8
    if (wait_or_skip_frames(0x012C)) goto L_8449;    // $83C2
L_83C9:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $83C9
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) goto L_833E;    // $83D1
    palette_copy_to_shadow(0, 16, 0x8CB8);    // $83DA
    vm_syscall(14);    // $83DF
    clear_render_state();    // $83E3
    vm_syscall(8, 8, 7, 16, 8, 0x9C2E, 0x9CAE, 242);    // $83F5
    palette_copy_to_shadow(0, 16, 0x8D18);    // $83FF
    vm_syscall(14);    // $8404
    goto L_8429;    // $8409
L_840C:
    set_cursor_clamped(7, (*(byte*)(fp - 3) + 17));    // $8413
    read_button_p0(*(word*)(((*(byte*)(fp - 3) << 1) + 0x8D88)));    // $8421
L_8429:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8429
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) goto L_840C;    // $8431
    if (wait_or_skip_frames(0x012C)) goto L_8449;    // $843B
    mem_7C87 = 1;    // $843F
L_8449:
    fade_out_palette(0, 16);    // $8445
    clear_render_state();    // $8449
    if (audio_is_playing_wrap()) goto L_845C;    // $844F
    play_music_track(0);    // $8453
L_845C:
    set_sound_param_wrap(1);    // $8458
    wait_n_frames(120);    // $845E
    palette_copy_to_shadow(0, 16, 0x8D28);    // $8468
    vm_syscall(8, 3, 9, 21, 9, 0x9D2E, 0x9DEB, 242);    // $847B
    wait_n_frames(120);    // $8481
    vm_syscall(8, 18, 21, 6, 5, 0xBE3C, 0xBE5A, 243);    // $8495
    vm_syscall(8, 24, 17, 5, 9, 0xBE78, 0xBEA5, 243);    // $84A9
    wait_n_frames(120);    // $84AF
    vm_syscall(8, 4, 2, 12, 8, 0xBD7C, 0xBDDC, 243);    // $84C1
    wait_n_frames(120);    // $84C7
    palette_copy_to_shadow(16, 16, 0x8D38);    // $84D2
    goto L_84EF;    // $84D7
L_84DA:
    draw_sprite_grid(0x8F62, (*(byte*)&local11 << 3), 88, 5, 6);    // $84E7
L_84EF:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $84EF
    if (((unsigned)*(byte*)&local11 < (unsigned)25)) goto L_84DA;    // $84F8
    wait_n_frames(60);    // $84FD
    fill_palette_color(17);    // $8503
    fill_palette_color(33);    // $8509
    fill_palette_color(48);    // $850F
    vm_syscall(8, 24, 11, 5, 6, 0xBF78, 0xBF96, 243);    // $8522
    hide_sprites(0, 30);    // $8529
    palette_copy_to_shadow(16, 16, 0x8D48);    // $8534
    goto L_8663;    // $8539
L_853C:
    goto L_8647;    // $853D
L_8540:
    draw_sprite_grid(0x8F80, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 80), 3, 2);    // $855B
    wait_n_frames(3);    // $8560
    draw_sprite_grid(0x8F86, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 80), 3, 2);    // $857F
    wait_n_frames(3);    // $8584
    draw_sprite_grid(0x8F8C, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 72), 4, 4);    // $85A3
    wait_n_frames(3);    // $85A8
    draw_sprite_grid(0x8F9C, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 72), 4, 4);    // $85C7
    wait_n_frames(3);    // $85CC
    draw_sprite_grid(0x8F8C, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 72), 4, 4);    // $85EB
    wait_n_frames(2);    // $85F0
    hide_sprites(0, 64);    // $85F7
    draw_sprite_grid(0x8F86, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 80), 3, 2);    // $8616
    wait_n_frames(3);    // $861B
    draw_sprite_grid(0x8F80, (208 - (*(byte*)(fp - 1) * 24)), ((*(byte*)(fp - 1) * 34) + 80), 3, 2);    // $863A
    wait_n_frames(3);    // $863F
L_8647:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8647
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_8540;    // $864F
    hide_sprites(0, 64);    // $8655
    wait_n_frames(60);    // $865B
L_8663:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8663
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_853C;    // $866B
    vm_syscall(8, 2, 26, 28, 1, 0xBFB4, 0xBFD0, 243);    // $867E
    *(byte*)(fp - 5) = wait_or_skip_frames(120);    // $8688
    if (*(byte*)(fp - 5)) {    // $868E
    } else {
    }
L_869D:
    *(byte*)(fp - 5) = wait_or_skip_frames(120);    // $869D
    wait_n_frames(100);    // $86A2
    set_cursor_clamped(10, 19);    // $86A9
    read_button_p0(msg_push_start);    // $86B0
L_86B9:
    set_sound_param_wrap(0);    // $86B5
    if (!((read_button(0) != 8))) goto L_86CD;    // $86C0
    if ((read_button(0) != 9)) goto L_86B9;    // $86CA
L_86CD:
    maybe_reset_audio();    // $86CD
    hide_sprites(0, 64);    // $86D3
    palette_copy_to_shadow(0, 16, 0x8CB8);    // $86DD
    vm_syscall(14);    // $86E2
    palette_copy_to_shadow(16, 16, 0x8CB8);    // $86ED
    vm_syscall(14);    // $86F2
    return clear_render_state();    // $86F9
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $86FA
// $86FA ending_entry_dispatch
// (body @ $86FF)

word ending_entry_dispatch(void) {
    option_flags = 79;    // $8701
    msg_speed = 5;    // $8705
    switch (boot_mode) {    // $870B
    case 255:
        mem_7C87 = 0;    // $8719
        clear_render_state();    // $871C
        hide_sprites(0, 64);    // $8722
        vm_syscall(1, 0, 1);    // $8729
        vm_syscall(5, 0x8CA8);    // $8731
        palette_copy_to_shadow(0, 16, 0x8CB8);    // $873B
        vm_syscall(14);    // $8740
        palette_copy_to_shadow(16, 16, 0x8CB8);    // $874B
        vm_syscall(14);    // $8750
        play_ending_cutscene();    // $8754
        vm_syscall(5, 0x8CB0);    // $875B
        set_sound_param_wrap(0);    // $8760
        maybe_reset_audio();    // $8764
        mem_7C87 = 0;    // $8768
    default:
L_876E:
        return clear_render_state();    // $876E
    case 254:
        play_grand_ending();    // $876F
        goto L_876E;    // $8772
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8775
// $8775 flash_screen_loop
// (body @ $877A)

word flash_screen_loop(void) {
    maybe_reset_audio();    // $877A
    local11 = 0;    // $877E
    do {    // $877F
        if ((local11 & 1)) {    // $8782
        load_palette_set(0);    // $8786
        } else {
        }
L_8797:
        palette_copy_to_shadow(0, 32, 0x8FB8);    // $8793
        local11 = (local11 + 1);    // $8799
    } while (((unsigned)local11 < (unsigned)0x01F4));    // $879F
    return ((unsigned)local11 < (unsigned)0x01F4);    // $87A2
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $87A3
// $87A3 show_victor_ruler
// (body @ $87A8)

word show_victor_ruler(void) {
    input_amount = ((mem_7402 * 34) + 0x71D4);    // $87B2
    mem_7D00 = *(word*)(input_amount);    // $87B9
    flash_screen_loop();    // $87BC
    play_music_track(12);    // $87C0
    set_sound_param_wrap(1);    // $87C5
    wait_n_frames(60);    // $87CB
    draw_window_msg_df12();    // $87CF
    draw_face_or_icon(2, 21, get_entity_namefield_word(mem_7D00, 1));    // $87E5
    set_cursor_clamped(8, 21);    // $87EC
    draw_fmt_mode1_c69d(msg_in_a_d_unified_china, cur_year, draw_entity_name(mem_7D00, 0));    // $87FF
    wait_n_frames(0x0258);    // $8806
    return clear_render_state();    // $880D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $880E
// $880E draw_ending_frames_880e
// (body @ $8813)

word draw_ending_frames_880e(void) {
    vm_syscall(7, 3, 16, 26, 10, 104, 44);    // $881E
    return vm_syscall(7, 4, 17, 24, 8, 0, 0);    // $882F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8830
// $8830 draw_record_title_5_18
// (body @ $8835)

word draw_record_title_5_18(word arg1) {
    return draw_face_or_icon(5, 18, get_entity_namefield_word(arg1, 1));    // $884A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $884B
// $884B draw_scene_with_prompt
// (body @ $8850)

word draw_scene_with_prompt(word arg1) {
    vm_syscall(7, 5, 18, 23, 6, 0, 0);    // $8859
    if (*(byte*)&arg1) {    // $8860
    phi_886c_0 = 0x8FF8;    // $8866
    } else {
    phi_886c_0 = 0x9000;    // $8869
    }
L_886C:
    return read_button_p0(phi_886c_0);    // $8870
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8871
// $8871 collect_allied_provinces
// (body @ $8876)

word collect_allied_provinces(word arg1) {
    local7 = *(word*)(arg1);    // $8878
    local9 = 0x7A0F;    // $887C
    *(byte*)&local10 = 0;    // $887E
    local11 = 0x73F4;    // $8884
    *(byte*)(fp - 3) = 0;    // $8886
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $88BF
        local8 = *(word*)((local11 + 2));    // $888F
        if (local8) {    // $8891
        if ((local8 != local7)) {    // $8897
        if ((arg1->general != local8)) {    // $889F
        local9 = (local9 + 2);    // $88A4
        *(word*)((local9 + -2)) = local8;    // $88A9
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $88AE
        }
        }
        }
L_88B1:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $88B5
        local11 = (local11 + 25);    // $88BC
    }
    *(word*)(local9) = 0;    // $88CA
    return *(byte*)&local10;    // $88CE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $88CF
// $88CF sort_province_list
// (body @ $88D4)

word sort_province_list(word arg1) {
    *(byte*)&arg1 = (*(byte*)&arg1 - 1);    // $88D8
    *(byte*)(fp - 1) = (*(byte*)&arg1 + 1);    // $88DC
    local9 = 0x7A0F;    // $88E2
    *(byte*)&local11 = 0;    // $88E4
    goto L_895E;    // $88E7
L_88EA:
    *(byte*)&local10 = officer_rank_value(*(word*)(local9));    // $88F8
    local8 = (local9 + 2);    // $88FD
    *(byte*)(fp - 3) = (*(byte*)&local11 + 1);    // $8902
    goto L_8945;    // $8905
L_8908:
    if (((unsigned)*(byte*)&local10 < (unsigned)officer_rank_value(*(word*)(local8)))) {    // $891C
    local7 = *(word*)(local8);    // $8921
    *(word*)(local8) = *(word*)(local9);    // $8925
    *(word*)(local9) = local7;    // $8928
    *(byte*)&local10 = officer_rank_value(local7);    // $8935
    }
L_8938:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $893C
    local8 = (local8 + 2);    // $8942
L_8945:
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)*(byte*)&arg1)) goto L_8908;    // $894E
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8955
    local9 = (local9 + 2);    // $895B
L_895E:
    if (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 1))) goto L_88EA;    // $8967
    return ((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 1));    // $896A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $896B
// $896B show_ending_lord_summary
// (body @ $8970)

word show_ending_lord_summary(void) {
    palette_fill_black(0, 32);    // $8973
    draw_ending_frames_880e();    // $8977
    vm_syscall(8, 11, 6, 10, 8, 0x9496, 0x94E6, 242);    // $8988
    load_palette_set(0);    // $898D
    local9 = *(word*)((input_amount + 4));    // $8996
    if (local9) {    // $8998
    draw_scene_with_prompt(1);    // $899C
    draw_record_title_5_18(local9);    // $89A1
    draw_fmt(msg_master, draw_entity_name(mem_7D00, 0));    // $89B1
    read_button_p0(msg_congratulations);    // $89B8
    }
L_89C3:
    wait_n_frames(0x012C);    // $89BF
    sort_province_list(collect_allied_provinces(input_amount));    // $89CB
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)3)) {    // $89FF
        draw_scene_with_prompt(0);    // $89D4
        draw_record_title_5_18(*(word*)(((*(byte*)(fp - 7) << 1) + 0x7A0F)));    // $89E2
        read_button_p0(*(word*)(((*(byte*)(fp - 7) << 1) + 0x9008)));    // $89F0
        wait_n_frames(0x0258);    // $89F7
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $89FF
    }
    clear_render_state();    // $8A0A
    return wait_n_frames(120);    // $8A13
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8A14
// $8A14 draw_ending_column
// (body @ $8A19)

word draw_ending_column(word arg1) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $8A6A
        if (*(byte*)&arg1) {    // $8A20
        } else {
        }
L_8A54:
        vm_syscall(8, 20, 19, 8, 6, ((*(byte*)(fp - 1) * 48) + 0x9716), ((*(byte*)(fp - 1) * 48) + 0x9806), 242);    // $8A5D
        wait_n_frames(10);    // $8A62
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8A6A
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $8A75
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8A76
// $8A76 draw_ending_mural
// (body @ $8A7B)

word draw_ending_mural(void) {
    palette_copy_to_shadow(0, 16, 0x90A5);    // $8A81
    goto L_8A97;    // $8A86
L_8A89:
    draw_ending_column(((unsigned)*(byte*)(fp - 1) / (unsigned)6));    // $8A8F
L_8A97:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8A97
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) goto L_8A89;    // $8A9F
    goto L_8B11;    // $8AA3
L_8AA6:
    vm_syscall(8, 4, 5, 10, 8, ((*(byte*)&local11 * 80) + 0x90D6), ((*(byte*)&local11 * 80) + 0x92B6), 242);    // $8AC4
    goto L_8ADA;    // $8AC9
L_8ACC:
    draw_ending_column(((unsigned)*(byte*)(fp - 1) / (unsigned)6));    // $8AD2
L_8ADA:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8ADA
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)12)) goto L_8ACC;    // $8AE2
    vm_syscall(7, 4, 5, 10, 8, 0, 0);    // $8AEC
    goto L_8B02;    // $8AF1
L_8AF4:
    draw_ending_column(((unsigned)*(byte*)(fp - 1) >> 1));    // $8AFA
L_8B02:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8B02
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_8AF4;    // $8B0A
L_8B11:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8B11
    if (((unsigned)*(byte*)&local11 < (unsigned)6)) goto L_8AA6;    // $8B19
    return ((unsigned)*(byte*)&local11 < (unsigned)6);    // $8B1C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8B1D
// $8B1D draw_ending_blocks
// (body @ $8B22)

word draw_ending_blocks(word arg1, word arg2, word arg3, word arg4) {
    if (*(byte*)&arg4) goto L_8B34;    // $8B25
L_8B34:
    vm_syscall(7, 15, 19, 13, 6, 0, 0);    // $8B30
    goto L_8B8B;    // $8B35
L_8B38:
    if (*(byte*)&arg3) {    // $8B3B
    } else {
    }
L_8B75:
    vm_syscall(8, *(byte*)&arg1, *(byte*)&arg2, 3, 4, ((*(byte*)(fp - 1) * 12) + 0x99E6), ((*(byte*)(fp - 1) * 12) + 0x9A0A), 242);    // $8B7E
    wait_n_frames(10);    // $8B83
L_8B8B:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8B8B
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)(*(byte*)&arg3 ? 5 : 3))) goto L_8B38;    // $8B9F
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)(*(byte*)&arg3 ? 5 : 3));    // $8BA2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8BA3
// $8BA3 draw_ending_scene
// (body @ $8BA8)

word draw_ending_scene(void) {
    *(byte*)(fp - 3) = 20;    // $8BAA
    *(byte*)&local10 = 19;    // $8BAF
    goto L_8BE5;    // $8BB3
L_8BB6:
    goto L_8BCF;    // $8BB7
L_8BBA:
    draw_ending_blocks(*(byte*)(fp - 3), *(byte*)&local10, 1, *(byte*)&local11);    // $8BC7
L_8BCF:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8BCF
    if (((unsigned)*(byte*)&local11 < (unsigned)3)) goto L_8BBA;    // $8BD7
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 1);    // $8BDE
L_8BE5:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8BE5
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_8BB6;    // $8BED
    vm_syscall(7, 15, 19, 13, 6, 0, 0);    // $8BF8
    *(byte*)&local10 = 21;    // $8BFE
    goto L_8C34;    // $8C02
L_8C05:
    goto L_8C1E;    // $8C06
L_8C09:
    draw_ending_blocks(*(byte*)(fp - 3), *(byte*)&local10, 0, *(byte*)&local11);    // $8C16
L_8C1E:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8C1E
    if (((unsigned)*(byte*)&local11 < (unsigned)3)) goto L_8C09;    // $8C26
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 1);    // $8C2D
L_8C34:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8C34
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) goto L_8C05;    // $8C3C
    return vm_syscall(7, 15, 19, 13, 6, 0, 0);    // $8C4B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8C4C
// $8C4C show_final_the_end
// (body @ $8C51)

word show_final_the_end(void) {
    clear_render_state();    // $8C51
    palette_copy_to_shadow(0, 16, 0x90C5);    // $8C5A
    wait_n_frames(60);    // $8C60
    vm_syscall(8, 11, 11, 10, 6, 0xBD04, 0xBD40, 243);    // $8C72
    wait_n_frames(20);    // $8C78
L_8C8F:
    vm_syscall(8, 9, 19, 14, 1, 0xA8BA, 0xA8C8, 245);    // $8C8B
    goto L_8C8F;    // $8C8F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank18.asm sub $8C92
// $8C92 play_grand_ending
// (body @ $8C97)

word play_grand_ending(void) {
    show_victor_ruler();    // $8C97
    show_ending_lord_summary();    // $8C9A
    draw_ending_mural();    // $8C9D
    draw_ending_scene();    // $8CA0
    return show_final_the_end();    // $8CA6
}
