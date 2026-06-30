// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A003
// (body @ $A008)

word sub_A003(word arg1) {
    phi_val_a024 = 0;    // $A009
    while (((unsigned)local11 < (unsigned)*(byte*)&arg1)) {    // $A024
        if (*(byte*)((local11 + 0x7926))) {    // $A012
        local10 = *(word*)(((local11 << 1) + 0x7A0F));    // $A01C
        }
L_A022:
        sub_8CE8(local10);    // $A01E
        phi_val_a024 = (local11 + 1);    // $A023
        local11 = phi_val_a024;    // $A024
    }
    return ((unsigned)local11 < (unsigned)*(byte*)&arg1);    // $A02F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A030
// (body @ $A035)

word sub_A030(word arg1) {
    draw_fmt_mode1_c69d(0xB8D4, arg1);    // $A039
    return sfx_cancel();    // $A040
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A041
// (body @ $A046)

word sub_A041(void) {
    draw_fmt_mode1(0xB8DF);    // $A049
    return sfx_confirm();    // $A050
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A051
// (body @ $A056)

word sub_A051(void) {
    *(byte*)&local5 = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $A065
    mem_7916 = 1;    // $A069
    local9 = sub_F412(2, 224, 0xB3B0, 0, *(byte*)&local5, 4, 1, 0, *(byte*)&local5, 255);    // $A086
    if (!(local9)) return local9;    // $A088
    local11 = sub_F34C((local9 * 100), *(word*)((mem_782F + 8)));    // $A09B
    sub_96E5();    // $A09C
    local10 = set_cursor_clamped_cbe0(mem_B8BE, 1, local11);    // $A0A8
    if (((local10 == 1))) return (local10 == 1);    // $A0AD
    *(byte*)(fp - 15) = *(byte*)((mem_782F + 20));    // $A0B7
    local11 = local10;    // $A0BB
    local7 = local10;    // $A0BC
    local10 = ((unsigned)local10 / (unsigned)local9);    // $A0C1
    phi_val_a108 = 0;    // $A0C3
    while (((unsigned)local8 < (unsigned)*(byte*)&local5)) {    // $A108
        if (*(byte*)((local8 + 0x7926))) {    // $A0CC
        *(word*)(fp - 13) = *(word*)(((local8 << 1) + 0x7A0F));    // $A0D6
        local10 = (((unsigned)local11 < (unsigned)(local10 << 1)) ? local11 : local10);    // $A0E6
        *(byte*)(fp - 11) = sub_90B2(*(word*)(fp - 13), local10);    // $A0EE
        local11 = (local11 - local10);    // $A0F5
        }
L_A106:
        sub_D802((mem_782F + 20), *(byte*)(fp - 11), 100);    // $A102
        phi_val_a108 = (local8 + 1);    // $A107
        local8 = phi_val_a108;    // $A108
    }
    if (sub_8CF6((((unsigned)*(byte*)((mem_782F + 20)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 31, 3, 1)) goto L_A13E;    // $A130
    *(byte*)((mem_782F + 20)) = *(byte*)(fp - 15);    // $A13C
    return *(byte*)(fp - 15);    // $A13D
L_A13E:
    sub_A003(*(byte*)&local5);    // $A142
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local7);    // $A14F
    sub_96E5();    // $A150
    if (((unsigned)*(byte*)((mem_782F + 20)) > (unsigned)*(byte*)(fp - 15))) {    // $A15F
    draw_fmt_mode1(0xB8F2);    // $A165
    sub_A030(*(byte*)((mem_782F + 20)));    // $A170
    } else {
    }
L_A17A:
    sub_A041();    // $A177
    mem_7C82 = (mem_7C82 | 15);    // $A180
    return mem_7C82;    // $A183
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A184
// (body @ $A189)

word sub_A184(void) {
    if (!(*(word*)((mem_782F + 8)))) return sub_899F(24);    // $A18E
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A19D
    sub_A051();    // $A1A1
    return sub_8C60(mem_782F, 0);    // $A1AC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A1AD
// (body @ $A1B2)

word sub_A1AD(void) {
    *(byte*)&local5 = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $A1C1
    mem_7916 = 1;    // $A1C5
    local9 = sub_F412(2, 224, 0xB3B0, 0, *(byte*)&local5, 5, 1, 0, *(byte*)&local5, 255);    // $A1E2
    if (!(local9)) return local9;    // $A1E4
    local11 = sub_F34C((local9 * 100), *(word*)((mem_782F + 8)));    // $A1F7
    sub_96E5();    // $A1F8
    local10 = set_cursor_clamped_cbe0(mem_B8BE, 1, local11);    // $A204
    if (((local10 == 1))) return (local10 == 1);    // $A209
    *(byte*)(fp - 15) = *(byte*)((mem_782F + 22));    // $A213
    local11 = local10;    // $A217
    local7 = local10;    // $A218
    local10 = ((unsigned)local10 / (unsigned)local9);    // $A21D
    phi_val_a264 = 0;    // $A21F
    while (((unsigned)local8 < (unsigned)*(byte*)&local5)) {    // $A264
        if (*(byte*)((local8 + 0x7926))) {    // $A228
        *(word*)(fp - 13) = *(word*)(((local8 << 1) + 0x7A0F));    // $A232
        local10 = (((unsigned)local11 < (unsigned)(local10 << 1)) ? local11 : local10);    // $A242
        *(byte*)(fp - 11) = sub_9091(*(word*)(fp - 13), local10);    // $A24A
        local11 = (local11 - local10);    // $A251
        }
L_A262:
        sub_D802((mem_782F + 22), *(byte*)(fp - 11), 100);    // $A25E
        phi_val_a264 = (local8 + 1);    // $A263
        local8 = phi_val_a264;    // $A264
    }
    if (sub_8CF6((((unsigned)*(byte*)((mem_782F + 22)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 33, 4, 1)) goto L_A29A;    // $A28C
    *(byte*)((mem_782F + 22)) = *(byte*)(fp - 15);    // $A298
    return *(byte*)(fp - 15);    // $A299
L_A29A:
    sub_A003(*(byte*)&local5);    // $A29E
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local7);    // $A2AB
    sub_96E5();    // $A2AC
    if (((unsigned)*(byte*)((mem_782F + 22)) > (unsigned)*(byte*)(fp - 15))) {    // $A2BB
    draw_fmt_mode1(0xB907);    // $A2C1
    sub_A030(*(byte*)((mem_782F + 22)));    // $A2CC
    } else {
    }
L_A2D6:
    sub_A041();    // $A2D3
    mem_7C82 = (mem_7C82 | 15);    // $A2DC
    return mem_7C82;    // $A2DF
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A2E0
// (body @ $A2E5)

word sub_A2E0(void) {
    if (!(*(word*)((mem_782F + 8)))) return sub_899F(24);    // $A2EA
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A2F9
    sub_A1AD();    // $A2FD
    return sub_8C60(mem_782F, 0);    // $A308
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A309
// (body @ $A30E)

word sub_A309(word arg1) {
    mem_7916 = -128;    // $A310
    *(word*)(fp - 3) = sub_F412(2, 224, 0xB356, 1, *(byte*)&arg1, 0, 0, 22);    // $A327
    phi_ret_a38a = *(word*)(fp - 3);    // $A32B
    if (phi_ret_a38a) {    // $A32B
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((*(word*)((mem_782A + 4)) + 4)) > (unsigned)(*(byte*)((*(word*)(fp - 3) + 4)) + 1));    // $A33D
    if (!(sub_8CF6((*(byte*)(fp - 1) ? 0 : 1), 35, 5, 0))) return sub_8CF6((*(byte*)(fp - 1) ? 0 : 1), 35, 5, 0);    // $A354
    sub_8CE8(*(word*)((mem_782F + 2)));    // $A35E
    sub_96E5();    // $A362
    if (*(byte*)(fp - 1)) {    // $A368
    *(byte*)((*(word*)(fp - 3) + 4)) = (*(byte*)((*(word*)(fp - 3) + 4)) + 1);    // $A371
    draw_fmt_mode1_c69d(0xB915, draw_entity_name(*(word*)(fp - 3), 0));    // $A37D
    phi_ret_a38a = sfx_cancel();    // $A384
    } else {
    phi_ret_a38a = sub_A041();    // $A387
    }
L_A38A:
    return phi_ret_a38a;    // $A38A
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A38B
// (body @ $A390)

word sub_A38B(word arg1, word arg2) {
    sub_96E5();    // $A390
    sub_D802((arg1 + 8), *(byte*)&arg2, 100);    // $A39C
    if (((unsigned)*(byte*)&arg2 > (unsigned)0)) {    // $A3A5
    draw_fmt_mode1_c69d(0xB92E, draw_entity_name(arg1, 0));    // $A3B2
    sub_A030(*(byte*)((arg1 + 8)));    // $A3BA
    } else {
    draw_fmt_mode1_c69d(0xB93B, draw_entity_name(arg1, 0));    // $A3CB
    }
L_A3D2:
    sfx_confirm();    // $A3CF
    mem_7C82 = (mem_7C82 | 15);    // $A3D8
    return mem_7C82;    // $A3DB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A3DC
// (body @ $A3E1)

word sub_A3DC(word arg1) {
    mem_7916 = -128;    // $A3E3
    local11 = sub_F412(2, 224, 0xB356, 5, *(byte*)&arg1, 0, 0, 23);    // $A3FA
    phi_ret_a43e = local11;    // $A3FC
    if (phi_ret_a43e) {    // $A3FC
    *(byte*)(fp - 3) = sub_9015(local11, 0);    // $A405
    if ((sub_8CF6((((unsigned)*(byte*)(fp - 3) <= (unsigned)0) ? 0 : 1), 37, 6, 1))) return sub_8CF6((((unsigned)*(byte*)(fp - 3) > (unsigned)0) ? 0 : 1), 37, 6, 1);    // $A41E
    sub_8CE8(*(word*)((mem_782F + 2)));    // $A428
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) - 1);    // $A434
    phi_ret_a43e = sub_A38B(local11, *(byte*)(fp - 3));    // $A43A
    }
L_A43E:
    return phi_ret_a43e;    // $A43E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A43F
// (body @ $A444)

word sub_A43F(word arg1) {
    mem_7916 = -128;    // $A446
    local10 = sub_F412(2, 224, 0xB356, 5, *(byte*)&arg1, 0, 0, 24);    // $A45D
    phi_ret_a4c2 = local10;    // $A45F
    if (phi_ret_a4c2) {    // $A45F
    sub_96E5();    // $A462
    local11 = set_cursor_clamped_cbe0(0xB957, 1, sub_F34C(100, *(word*)((mem_782F + 8))));    // $A47A
    phi_ret_a4c2 = (local11 != 1);    // $A47F
    if (phi_ret_a4c2) {    // $A47F
    *(byte*)(fp - 5) = sub_9015(local10, local11);    // $A488
    if ((sub_8CF6((((unsigned)*(byte*)(fp - 5) <= (unsigned)0) ? 0 : 1), 37, 7, 1))) return sub_8CF6((((unsigned)*(byte*)(fp - 5) > (unsigned)0) ? 0 : 1), 37, 7, 1);    // $A4A1
    sub_8CE8(*(word*)((mem_782F + 2)));    // $A4AB
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local11);    // $A4B8
    phi_ret_a4c2 = sub_A38B(local10, *(byte*)(fp - 5));    // $A4BE
    }
    }
L_A4C2:
    return phi_ret_a4c2;    // $A4C2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A4C3
// (body @ $A4C8)

word sub_A4C3(void) {
L_A4C8:
    sub_96E5();    // $A4C8
    local11 = menu_grid_select(0xB96C, 3, 7, 22, 8, 1, 2, 1);    // $A4DA
    switch (local11) {    // $A4DC
        case 65535: goto L_A4ED;    // $A4DC
        case 0: goto L_A52B;    // $A4DC
        case 1: goto L_A4F1;    // $A4DC
        case 2: goto L_A522;    // $A4DC
        case 3: goto L_A501;    // $A4DC
        default: goto L_A52B;    // $A4DC
    }    // $A4DC
L_A4ED:
    return 255;    // $A4F0
L_A4F1:
    if (*(word*)((mem_782F + 8))) goto L_A52B;    // $A4F6
    phi_a51b_0 = 2;    // $A4FA
    goto L_A51B;    // $A4FA
L_A4FD:
    phi_a51b_0 = 14;    // $A4FE
    goto L_A51B;    // $A4FE
L_A501:
    if (!(*(word*)((mem_782A + 4)))) goto L_A519;    // $A506
    if (list_contains(*(word*)((mem_782A + 4)), mem_782F)) goto L_A52B;    // $A516
L_A519:
    phi_a51b_0 = 25;    // $A519
L_A51B:
    sub_899F(phi_a51b_0);    // $A51B
    goto L_A4C8;    // $A51F
L_A522:
    if (!(*(byte*)((mem_782F + 23)))) goto L_A4FD;    // $A528
L_A52B:
    return local11;    // $A52C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A52D
// (body @ $A532)

word sub_A52D(void) {
    if (!(pred_active_undammed(*(word*)((mem_782F + 2))))) return sub_899F(1);    // $A53C
    *(byte*)(fp - 3) = sub_F412(2, 224, 0xBB75, mem_782F, 5);    // $A554
    if (!(sub_F412(2, 224, 0xBB75, mem_782F, 5))) return sub_899F(22);    // $A557
    switch (sub_A4C3()) {    // $A564
    case 1:
    case 255:
    default:
L_A581:
        sub_A43F(*(byte*)(fp - 3));    // $A57D
        return sub_8C60(mem_782F, 0);    // $A589
    case 2:
        sub_A3DC(*(byte*)(fp - 3));    // $A58E
        goto L_A581;    // $A592
    case 3:
        sub_A309(*(byte*)(fp - 3));    // $A599
        goto L_A581;    // $A59D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A5A0
// (body @ $A5A5)

word sub_A5A0(void) {
    if (!(*(word*)((mem_782F + 10)))) return sub_899F(26);    // $A5AA
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A5B9
    *(byte*)&local5 = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $A5CC
    mem_7916 = 1;    // $A5D0
    local8 = sub_F412(2, 224, 0xB3B0, 0, *(byte*)&local5, 6, 3, 0, *(byte*)&local5, 255);    // $A5ED
    if (!(local8)) return local8;    // $A5EF
    local10 = sub_F34C((local8 * 100), *(word*)((mem_782F + 10)));    // $A602
    sub_96E5();    // $A603
    local9 = set_cursor_clamped_cbe0(0xB996, 1, local10);    // $A60F
    if (((local9 == 1))) return (local9 == 1);    // $A614
    *(byte*)(fp - 15) = *(byte*)((mem_782F + 21));    // $A61E
    local10 = local9;    // $A622
    local6 = local9;    // $A623
    local9 = ((unsigned)local9 / (unsigned)local8);    // $A628
    phi_val_a674 = 0;    // $A62A
    while (((unsigned)local7 < (unsigned)*(byte*)&local5)) {    // $A674
        if (*(byte*)((local7 + 0x7926))) {    // $A633
        local11 = *(word*)(((local7 << 1) + 0x7A0F));    // $A63D
        local9 = (((unsigned)local10 < (unsigned)(local9 << 1)) ? local10 : local9);    // $A64C
        *(byte*)(fp - 13) = sub_F412(2, 227, 0xB46E, local11, local9);    // $A65A
        local10 = (local10 - local9);    // $A661
        }
L_A672:
        sub_D802((mem_782F + 21), *(byte*)(fp - 13), 100);    // $A66E
        phi_val_a674 = (local7 + 1);    // $A673
        local7 = phi_val_a674;    // $A674
    }
    if (sub_8CF6((((unsigned)*(byte*)((mem_782F + 21)) > (unsigned)*(byte*)(fp - 15)) ? 0 : 1), 39, 8, 1)) goto L_A6AA;    // $A69C
    *(byte*)((mem_782F + 21)) = *(byte*)(fp - 15);    // $A6A8
    return *(byte*)(fp - 15);    // $A6A9
L_A6AA:
    sub_A003(*(byte*)&local5);    // $A6AE
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) - local6);    // $A6BB
    sub_96E5();    // $A6BC
    if (((unsigned)*(byte*)((mem_782F + 21)) > (unsigned)*(byte*)(fp - 15))) {    // $A6CB
    draw_fmt_mode1(0xB9AB);    // $A6D1
    sub_A030(*(byte*)((mem_782F + 21)));    // $A6DC
    } else {
    draw_fmt_mode1(0xB9BC);    // $A6E6
    }
L_A6ED:
    sfx_confirm();    // $A6EA
    mem_7C82 = (mem_7C82 | 15);    // $A6F3
    return sub_8C60(mem_782F, 0);    // $A6FE
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A6FF
// (body @ $A704)

word sub_A6FF(void) {
    sub_96E5();    // $A704
    draw_fmt_mode1(0xB9DC);    // $A70A
    phi_ret_a7e2 = read_button_p0_cc69();    // $A711
    if (phi_ret_a7e2) {    // $A711
    sub_8CE8(*(word*)((mem_782F + 2)));    // $A71A
    *(byte*)(fp - 1) = ((*(byte*)((mem_782A + 6)) + *(byte*)((mem_782F + 21))) + sub_F36C(((unsigned)sub_D5D1(*(word*)((mem_782F + 12))) / (unsigned)10), 7));    // $A741
    *(word*)(fp - 3) = sub_D763((sub_D7C5(0x0385) + 100), *(byte*)(fp - 1), 200);    // $A759
    sub_D7F8((mem_782F + 8), *(word*)(fp - 3), 0x7530);    // $A765
    *(word*)(fp - 5) = sub_D763((sub_D7C5(0x01C3) + 50), *(byte*)(fp - 1), 200);    // $A77E
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) + *(word*)(fp - 5));    // $A78A
    if (((unsigned)*(word*)((mem_782F + 10)) > (unsigned)0x7530)) {    // $A794
    *(word*)((mem_782F + 10)) = 0x7530;    // $A79F
    }
L_A7A0:
    sub_D83B((mem_782F + 21), 10);    // $A7A7
    sub_D83B((mem_782A + 6), 5);    // $A7B1
    sub_96E5();    // $A7B5
    draw_fmt_mode1_c69d(0xB9F0, *(word*)(fp - 3), *(word*)(fp - 5));    // $A7BF
    sfx_cancel();    // $A7C3
    *(byte*)((mem_782F + 17)) = (*(byte*)((mem_782F + 17)) | 4);    // $A7D0
    mem_7C82 = (mem_7C82 | 15);    // $A7D7
    phi_ret_a7e2 = sub_8C60(mem_782F, 0);    // $A7DE
    }
L_A7E2:
    return phi_ret_a7e2;    // $A7E2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A7E3
// (body @ $A7E8)

word sub_A7E3(void) {
    if ((!((((unsigned)mem_6008 / (unsigned)3) != 2)))) return sub_899F(27);    // $A7EF
    if (!(!((*(byte*)((mem_782F + 17)) & 4)))) return sub_899F(28);    // $A801
    if (!(pred_active_undammed(*(word*)((mem_782F + 2))))) return sub_899F(1);    // $A815
    return sub_A6FF();    // $A821
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A822
// (body @ $A827)

word sub_A822(word arg1) {
    if (((arg1->wealth == 0x2710))) return sub_899F(29);    // $A82E
    if (!(*(word*)((mem_782F + 8)))) return sub_899F(2);    // $A83D
    sub_96E5();    // $A846
    local11 = set_cursor_clamped_cbe0(0xBA11, 1, sub_F34C(*(word*)((mem_782F + 8)), (100 - ((unsigned)arg1->wealth / (unsigned)100))));    // $A868
    if (((local11 == 1))) return (local11 == 1);    // $A86D
    sub_8CE8(arg1);    // $A872
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local11);    // $A87F
    sub_D7F8((arg1 + 14), (local11 * 100), 0x2710);    // $A88B
    sub_96E5();    // $A88F
    draw_fmt_mode1_c69d(0xBA30, draw_entity_name(arg1, 0), ((unsigned)arg1->wealth / (unsigned)100), calc_loyalty_pct_div(arg1));    // $A8A9
    sfx_cancel();    // $A8AD
    mem_7C82 = (mem_7C82 | 15);    // $A8B6
    return mem_7C82;    // $A8B9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A8BA
// (body @ $A8BF)

word sub_A8BA(word arg1) {
    *(byte*)(fp - 1) = sub_F34C((100 - *(byte*)((mem_782F + 23))), ((unsigned)*(word*)((mem_782F + 8)) / (unsigned)100));    // $A8D8
    if (!(*(byte*)(fp - 1))) return sub_899F(30);    // $A8DE
    sub_96E5();    // $A8E8
    *(word*)(fp - 3) = set_cursor_clamped_cbe0(0xBA5A, 1, *(byte*)(fp - 1));    // $A8F7
    phi_ret_a93f = (*(word*)(fp - 3) != 1);    // $A8FE
    if (phi_ret_a93f) {    // $A8FE
    sub_8CE8(arg1);    // $A902
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) + *(word*)(fp - 3));    // $A912
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - (*(word*)(fp - 3) * 100));    // $A921
    sub_96E5();    // $A922
    draw_fmt_mode1_c69d(0xBA70, *(byte*)((mem_782F + 23)));    // $A92F
    sfx_cancel();    // $A933
    mem_7C82 = (mem_7C82 | 15);    // $A93C
    phi_ret_a93f = mem_7C82;    // $A93C
    }
L_A93F:
    return phi_ret_a93f;    // $A93F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A940
// (body @ $A945)

word sub_A940(void) {
    sub_96E5();    // $A945
    draw_fmt_mode1_c69d(0xBA8A, *(word*)((mem_782F + 8)), *(word*)((mem_782F + 10)));    // $A957
    sfx_cancel();    // $A95B
    mem_7C82 = (mem_7C82 | 15);    // $A964
    return mem_7C82;    // $A967
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A968
// (body @ $A96D)

word sub_A968(word arg1) {
    *(word*)(fp - 3) = sub_D7A8(*(word*)((mem_782F + 8)), *(byte*)((mem_782F + 24)));    // $A97E
    *(word*)(fp - 7) = (0x7530 - *(word*)((mem_782F + 10)));    // $A98B
    if (((unsigned)*(word*)(fp - 3) > (unsigned)*(word*)(fp - 7))) {    // $A992
    *(word*)(fp - 3) = *(word*)(fp - 7);    // $A997
    }
L_A999:
    if (!(*(word*)(fp - 3))) return sub_899F(31);    // $A99B
    sub_96E5();    // $A9A5
    draw_fmt_mode1(0xBAA4);    // $A9AB
    *(word*)(fp - 5) = prompt_number_input(1, *(word*)(fp - 3));    // $A9B6
    if ((!((*(word*)(fp - 5) != 1)))) return (*(word*)(fp - 5) == 1);    // $A9BD
    sub_8CE8(arg1);    // $A9C2
    sub_8FC9(*(word*)(fp - 5));    // $A9C8
    return sub_A940();    // $A9CF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $A9D0
// (body @ $A9D5)

word sub_A9D0(word arg1) {
    local11 = sub_D7A8((0x7530 - *(word*)((mem_782F + 8))), *(byte*)((mem_782F + 24)));    // $A9EC
    if (((unsigned)local11 > (unsigned)*(word*)((mem_782F + 10)))) {    // $A9F6
    local11 = *(word*)((mem_782F + 10));    // $A9FE
    }
L_A9FF:
    if (!(local11)) return sub_899F(32);    // $AA00
    sub_96E5();    // $AA0A
    draw_fmt_mode1(0xBAB7);    // $AA10
    local10 = prompt_number_input(1, local11);    // $AA1A
    if (((local10 == 1))) return (local10 == 1);    // $AA1F
    sub_8CE8(arg1);    // $AA24
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + sub_D763(local10, 100, *(byte*)((mem_782F + 24))));    // $AA3F
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) - local10);    // $AA49
    return sub_A940();    // $AA4D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AA4E
// (body @ $AA53)

word sub_AA4E(word arg1, word arg2) {
    sub_F412(2, 240, 0xAF60);    // $AA5A
    local10 = sub_D8BA(arg1);    // $AA63
    *(byte*)(fp - 5) = list_position_status(arg2);    // $AA69
    sub_F412(2, 224, 0xA24E, 3, 13, get_entity_namefield_word(arg2, 1));    // $AA7C
    if ((*(byte*)(fp - 5) != 3)) {    // $AA85
    }
L_AA9E:
    sub_F412(2, 224, 0xAFF0, 8, 12, *(byte*)((*(byte*)(fp - 5) + 0xBACB)));    // $AA9A
    set_cursor_clamped(11, 12);    // $AAA0
    draw_fmt(0xBAFF, *(word*)(((*(byte*)(fp - 5) << 1) + 0xBAD0)));    // $AAB1
    set_cursor_clamped(11, 13);    // $AAB7
    draw_fmt(0xBB02, draw_entity_name(arg2, 0));    // $AAC5
    set_cursor_clamped(8, 14);    // $AACB
    read_button_p0(0xBB05);    // $AAD2
    switch (*(byte*)(fp - 5)) {    // $AAD9
    case 0:
        read_button_p0(0xBB07);    // $AAE9
        set_cursor_clamped(10, 15);    // $AAEF
        if ((*(byte*)((local10 + 33)) == 255)) {    // $AAFB
        phi_push_ab16 = 0xBB14;    // $AB01
        } else {
        phi_push_ab16 = draw_entity_name(*(word*)(((*(byte*)((local10 + 33)) * 34) + 0x71D4)), 0);    // $AB12
        }
L_AB16:
        phi_ab21_0 = 0xBB19;    // $AB1E
L_AB21:
        draw_fmt(0xBB11, phi_push_ab16);    // $AB1A
L_AB25:
        read_button_p0(phi_ab21_0);    // $AB21
        read_button_p0(0xBB43);    // $AB28
        set_cursor_clamped(9, 16);    // $AB2F
        draw_fmt(0xBB47, calc_loyalty_pct_div(arg2), *(byte*)((arg2 + 16)), arg2->loyalty);    // $AB45
        set_cursor_clamped(15, 16);    // $AB4C
        if (!((!(*(byte*)(fp - 5)) || (*(byte*)(fp - 5) == 4)))) goto L_ABA8;    // $AB5B
        read_button_p0(0xBB6C);    // $AB61
        goto L_ABB3;    // $AB65
    case 4:
        phi_ab21_0 = 0xBB28;    // $AB72
        read_button_p0(0xBB1B);    // $AB6B
        goto L_AB21;    // $AB72
    default:
        local11 = *(word*)(local10);    // $AB77
        draw_fmt(0xBB2A, draw_entity_name(local11, 0));    // $AB82
        set_cursor_clamped(9, 15);    // $AB88
        read_button_p0(0xBB2F);    // $AB8F
        set_cursor_clamped(19, 15);    // $AB96
        draw_fmt(0xBB39, *(byte*)((arg2 + 9)));    // $ABA1
        goto L_AB25;    // $ABA5
    }
L_ABA8:
L_ABB3:
    draw_fmt(0xBB70, *(byte*)((arg2 + 8)));    // $ABAF
    read_button_p0(0xBB74);    // $ABB6
    set_cursor_clamped(19, 16);    // $ABBE
    draw_fmt(0xBB78, *(byte*)((arg2 + 4)), *(byte*)((arg2 + 5)), *(byte*)((arg2 + 6)), ((mem_6006 - get_entity_namefield_b847(arg2, 1)) + 1));    // $ABDF
    return read_button_p0(0xBBA0);    // $ABEA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $ABEB
// (body @ $ABF0)

word sub_ABEB(word arg1) {
    *(byte*)(fp - 1) = sub_F412(2, 224, 0xBB75, arg1, 3);    // $ABFD
    if (!(*(byte*)(fp - 1))) return *(byte*)(fp - 1);    // $AC03
L_AC10:
    vram_buffer_alloc(2, 11, 28, 10);    // $AC0C
    mem_7C88 = 1;    // $AC11
    mem_7916 = 0;    // $AC15
    *(word*)(fp - 3) = sub_F412(2, 224, 0xB356, 0, *(byte*)(fp - 1), 0, 0, 31);    // $AC2C
    fade_out_palette(0, 16);    // $AC31
    sub_E1F2();    // $AC35
    set_screen_enable(0);    // $AC39
    vram_buffer_free(0, 0, 32, 30);    // $AC43
    if (*(word*)(fp - 3)) goto L_AC5D;    // $AC49
    vram_buffer_free(2, 11, 28, 10);    // $AC51
    return fade_in_palette(0, 16);    // $AC5C
L_AC5D:
    mem_7C82 = 255;    // $AC60
    sub_AA4E(arg1, *(word*)(fp - 3));    // $AC66
    sub_96E5();    // $AC6A
    fade_in_palette(0, 16);    // $AC70
    wait_button_release_then_press();    // $AC74
    goto L_AC10;    // $AC77
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AC7A
// (body @ $AC7F)

word sub_AC7A(word arg1) {
    sub_F412(2, 224, 0xAFA1);    // $AC86
    *(byte*)&local11 = ((unsigned)*(byte*)&arg1 >> 1);    // $AC8F
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)(6 - *(byte*)&local11))) {    // $ACCB
        mem_7C90 = *(byte*)((((*(byte*)&local11 * 6) + *(byte*)(fp - 1)) + 0xBBC8));    // $ACA6
        set_cursor_clamped(mem_7C90, 3);    // $ACAD
        read_button_p0(*(word*)((((*(byte*)&arg1 * 12) + (*(byte*)(fp - 1) << 1)) + 0xBBA4)));    // $ACC3
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $ACCB
    }
    mem_7C90 = 2;    // $ACDF
    return 2;    // $ACE2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $ACE3
// (body @ $ACE8)

word sub_ACE3(void) {
    set_cursor_clamped(5, 26);    // $ACEB
    read_button_p0(0xBC3B);    // $ACF2
    do {    // $ACF6
        local11 = read_button(0);    // $ACFB
    } while (!(read_button(0)));    // $ACFC
    return local11;    // $AD00
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AD01
// (body @ $AD06)

word sub_AD01(void) {
    local10 = *(word*)((mem_782A + 2));    // $AD0B
    if (!(*(word*)((mem_782A + 2)))) return *(word*)((mem_782A + 2));    // $AD0C
    sub_AC7A(2);    // $AD11
    fade_in_palette(0, 16);    // $AD18
    *(byte*)(fp - 5) = 0;    // $AD1D
    *(byte*)(fp - 1) = 0;    // $AD21
L_AD24:
    *(byte*)&local11 = ((((unsigned)*(byte*)(fp - 1) % (unsigned)7) * 3) + 6);    // $AD2C
    vm_syscall(7, 2, *(byte*)&local11, 28, 2, 0, 0);    // $AD3A
    set_cursor_clamped(3, *(byte*)&local11);    // $AD43
    draw_fmt_mode1_c69d(0xBC4F, (sub_E1D4(local10) + 1), ((*(byte*)((local10 + 16)) & 4) ? 42 : 32));    // $AD62
    set_cursor_clamped(6, *(byte*)&local11);    // $AD6B
    if (is_field15_set(local10)) {    // $AD74
    read_button_p0(0xBC55);    // $AD7A
    set_cursor_clamped(7, (*(byte*)&local11 + 1));    // $AD84
    read_button_p0(0xBC5C);    // $AD8B
    } else {
    draw_fmt(0xBC63, draw_entity_name(*(word*)((local10 + 2)), 2));    // $AD9F
    set_cursor_clamped(7, (*(byte*)&local11 + 1));    // $ADA9
    draw_fmt(0xBC68, draw_entity_name(*(word*)((local10 + 2)), 3));    // $ADBA
    set_cursor_clamped(15, *(byte*)&local11);    // $ADC3
    draw_fmt(0xBC6D, *(word*)((local10 + 8)), *(byte*)((local10 + 21)));    // $ADD3
    set_cursor_clamped(15, (*(byte*)&local11 + 1));    // $ADDD
    }
L_ADFB:
    draw_fmt(0xBC7B, *(word*)((local10 + 10)), sub_D8F0(local10), sub_D92F(*(word*)((local10 + 2))));    // $ADF7
    local10 = *(word*)(local10);    // $ADFD
    if (local10) goto L_AE2B;    // $ADFE
    *(byte*)(fp - 5) = 1;    // $AE02
    if (!(((unsigned)24 > (unsigned)*(byte*)&local11))) goto L_AE37;    // $AE0D
    vm_syscall(7, 2, (*(byte*)&local11 + 3), 28, (24 - *(byte*)&local11), 0, 0);    // $AE24
    goto L_AE37;    // $AE28
L_AE2B:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AE2F
    if (((unsigned)*(byte*)(fp - 1) % (unsigned)7)) goto L_AD24;    // $AE34
L_AE37:
    *(word*)(fp - 7) = sub_ACE3();    // $AE3A
    if (*(byte*)(fp - 5)) goto L_AE49;    // $AE3F
    if (!((*(word*)(fp - 7) == 2))) goto L_AD24;    // $AE46
L_AE49:
    return sub_F412(2, 224, 0xAFC0);    // $AE54
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AE55
// (body @ $AE5A)

word sub_AE55(word arg1, word arg2) {
    *(byte*)&local11 = sub_F412(2, 224, 0xBB75, arg1, 3);    // $AE67
    if (!(sub_F412(2, 224, 0xBB75, arg1, 3))) return sub_F412(2, 224, 0xBB75, arg1, 3);    // $AE6A
    sub_AC7A(*(byte*)&arg2);    // $AE72
    fade_in_palette(0, 16);    // $AE79
    local5 = sub_D8BA(arg1);    // $AE82
    local7 = (local5 ? *(word*)(local5) : 0);    // $AE8D
    local6 = 0x7A0F;    // $AE91
    local8 = *(word*)(local6);    // $AE94
    *(byte*)(fp - 15) = 0;    // $AE96
    *(byte*)(fp - 1) = 0;    // $AE9A
L_AE9D:
    *(byte*)(fp - 3) = ((((unsigned)*(byte*)(fp - 1) % (unsigned)10) << 1) + 5);    // $AEA4
    *(byte*)&local10 = list_position_status(local8);    // $AEAC
    if ((*(byte*)&local10 != 3)) {    // $AEB4
    sub_F412(2, 224, 0xAFF0, 3, *(byte*)(fp - 3), *(byte*)((*(byte*)&local10 + 0xBACB)));    // $AECC
    } else {
    }
L_AEE1:
    vm_syscall(7, 3, *(byte*)(fp - 3), 2, 2, 0, 0);    // $AEDD
    set_text_color_clamp3((is_field3_lonib_zero(local8) ? 0 : 1));    // $AEEF
    set_cursor_clamped(7, *(byte*)(fp - 3));    // $AEF8
    draw_fmt(0xBC87, draw_entity_name(local8, 2));    // $AF06
    set_cursor_clamped(8, (*(byte*)(fp - 3) + 1));    // $AF10
    draw_fmt(0xBC8C, draw_entity_name(local8, 3));    // $AF1E
    set_text_color_clamp3(0);    // $AF23
    set_cursor_clamped(15, *(byte*)(fp - 3));    // $AF2C
    if ((local8 == local7)) goto L_AF40;    // $AF33
    if ((list_position_status(local8) == 4)) {    // $AF3D
L_AF40:
    draw_fmt_mode1(0xBC91);    // $AF43
    } else {
    }
L_AF60:
    draw_fmt_mode1_c69d(0xBC95, *(byte*)((*(byte*)&arg2 ? (local8 + 9) : (local8 + 8))));    // $AF5C
    if (*(byte*)&arg2) goto L_AF78;    // $AF63
    phi_af8a_0 = 0xBC99;    // $AF75
    phi_af8a_1 = *(byte*)((local8 + 4));    // $AF75
    phi_af8a_2 = *(byte*)((local8 + 5));    // $AF75
    phi_af8a_3 = *(byte*)((local8 + 6));    // $AF75
    goto L_AF8A;    // $AF75
L_AF78:
    phi_af8a_0 = 0xBCA6;    // $AF87
    phi_af8a_1 = *(byte*)((local8 + 16));    // $AF87
    phi_af8a_2 = calc_loyalty_pct_div(local8);    // $AF87
    phi_af8a_3 = *(word*)((local8 + 12));    // $AF87
L_AF8A:
    draw_fmt_mode1_c69d(phi_af8a_0, phi_af8a_1, phi_af8a_2, phi_af8a_3);    // $AF8A
    local6 = (local6 + 2);    // $AF90
    local8 = *(word*)(local6);    // $AF92
    if (*(word*)(local6)) goto L_AFC0;    // $AF93
    *(byte*)(fp - 15) = 1;    // $AF97
    if (!(((unsigned)23 > (unsigned)*(byte*)(fp - 3)))) goto L_AFCC;    // $AFA2
    vm_syscall(7, 3, (*(byte*)(fp - 3) + 2), 28, (23 - *(byte*)(fp - 3)), 0, 0);    // $AFB9
    goto L_AFCC;    // $AFBD
L_AFC0:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AFC4
    if (((unsigned)*(byte*)(fp - 1) % (unsigned)10)) goto L_AE9D;    // $AFC9
L_AFCC:
    local9 = sub_ACE3();    // $AFCF
    if (*(byte*)(fp - 15)) goto L_AFDC;    // $AFD3
    if ((local9 != 2)) goto L_AE9D;    // $AFD9
L_AFDC:
    return sub_F412(2, 224, 0xAFC0);    // $AFE7
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $AFE8
// (body @ $AFED)

word sub_AFE8(word arg1, word arg2) {
    phi_val_affd = (arg2->debt + 2);    // $AFF1
    while (local11) {    // $AFFD
        if (((arg1 == local11))) return 1;    // $AFF7
        phi_val_affd = local11;    // $AFFC
        local11 = *(word*)(phi_val_affd);    // $AFFE
    }
    phi_val_b011 = (arg2 + 4);    // $B005
    while (local11) {    // $B011
        if (((arg1 == local11))) return 1;    // $B00B
        phi_val_b011 = local11;    // $B010
        local11 = *(word*)(phi_val_b011);    // $B012
    }
    return local11;    // $B017
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B018
// (body @ $B01D)

word sub_B018(word arg1) {
    local10 = 0x7BF5;    // $B020
    local9 = 0x7C19;    // $B024
    sub_F412(2, 240, 0xB1F5);    // $B02C
    set_cursor_clamped(2, 9);    // $B032
    draw_fmt(0xBCB3, draw_record_icon(arg1, 0), (sub_E1D4(arg1) + 1));    // $B047
    sub_F412(2, 224, 0xA24E, 9, 5, get_entity_namefield_word(*(word*)((local10 + 4)), 1));    // $B05E
    set_cursor_clamped(14, 5);    // $B064
    draw_fmt(0xBCC4);    // $B06B
    set_cursor_clamped(15, 6);    // $B071
    local11 = *(word*)(sub_D8BA(arg1));    // $B07C
    draw_fmt(0xBCCA, draw_entity_name(*(word*)(sub_D8BA(arg1)), 2));    // $B086
    set_cursor_clamped(15, 7);    // $B08C
    local11 = *(word*)(sub_D8BA(arg1));    // $B097
    draw_fmt(0xBCCF, draw_entity_name(*(word*)(sub_D8BA(arg1)), 3));    // $B0A1
    set_cursor_clamped(14, 8);    // $B0A7
    draw_fmt(0xBCD4);    // $B0AE
    set_cursor_clamped(15, 9);    // $B0B4
    local11 = *(word*)(sub_D8BA(arg1));    // $B0BF
    draw_fmt(0xBCDD, draw_entity_name(*(word*)(sub_D8BA(arg1)), 2));    // $B0C9
    set_cursor_clamped(15, 10);    // $B0CF
    local11 = *(word*)(sub_D8BA(arg1));    // $B0DA
    draw_fmt(0xBCE2, draw_entity_name(*(word*)(sub_D8BA(arg1)), 3));    // $B0E4
    local11 = *(word*)((sub_D8BA(arg1) + 4));    // $B0EF
    phi_ret_b134 = *(word*)((sub_D8BA(arg1) + 4));    // $B0F0
    if (phi_ret_b134) {    // $B0F0
    phi_ret_b134 = sub_AFE8(local11, local10);    // $B0F9
    if (phi_ret_b134) {    // $B0F9
    set_cursor_clamped(22, 5);    // $B0FF
    draw_fmt(0xBCE7);    // $B106
    set_cursor_clamped(23, 6);    // $B10D
    draw_fmt(0xBCEF, draw_entity_name(local11, 2));    // $B11B
    set_cursor_clamped(23, 7);    // $B122
    phi_ret_b134 = draw_fmt(0xBCF4, draw_entity_name(local11, 3));    // $B130
    }
    }
L_B134:
    return phi_ret_b134;    // $B134
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B135
// (body @ $B13A)

word sub_B135(word arg1) {
    sub_F412(2, 224, 0xA690, arg1);    // $B142
    sub_E1F2();    // $B146
    sub_B018(arg1);    // $B14A
    return sub_F412(2, 240, 0xAFE2);    // $B159
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B15A
// (body @ $B15F)

word sub_B15A(void) {
    if (!(!(sub_9757(0)))) return 0;    // $B164
    reset_turn_counters();    // $B169
    mem_7C88 = 1;    // $B16D
    mem_7916 = 1;    // $B171
    local11 = sub_F412(2, 224, 0xB356, 0, sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 32);    // $B194
    sub_9724();    // $B195
    sub_E1F2();    // $B198
    if (!(local11)) return 0;    // $B19C
    sub_8CE8(local11);    // $B1A2
    return 1;    // $B1A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B1A8
// (body @ $B1AD)

word sub_B1A8(word arg1, word arg2, word arg3) {
    if (*(byte*)&arg1) {    // $B1B0
    phi_ret_b1da = sub_978A(*(byte*)&arg3);    // $B1BB
    } else {
    phi_ret_b1da = sub_F412(2, 224, 0xB015, ((*(byte*)&arg2 * 7) + 2), 3, (*(byte*)&arg2 + 7), *(byte*)&arg3);    // $B1D6
    }
L_B1DA:
    return phi_ret_b1da;    // $B1DA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B1DB
// (body @ $B1E0)

word sub_B1DB(void) {
L_B1E0:
    local10 = 0x73F4;    // $B1E3
    local8 = 0;    // $B1E5
    goto L_B1FD;    // $B1E6
L_B1E9:
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 64);    // $B1F2
    local8 = (local8 + 1);    // $B1F5
    local10 = (local10 + 25);    // $B1FA
L_B1FD:
    if (((unsigned)local8 < (unsigned)41)) goto L_B1E9;    // $B201
    sub_9779();    // $B204
    sub_96E5();    // $B207
    draw_fmt_mode1(0xBD4E);    // $B20D
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $B21D
    if (((local11 == 1))) return (local11 == 1);    // $B222
    local11 = (local11 - 1);    // $B228
    local10 = sub_E1E2(local11);    // $B22E
    if (*(byte*)((local11 + 0x7D05))) goto L_B24C;    // $B235
    if (!(sub_B15A(local10))) return sub_B15A(local10);    // $B23D
    *(byte*)((local11 + 0x7D05)) = 1;    // $B248
    goto L_B253;    // $B249
L_B24C:
L_B253:
    fade_out_palette(0, 16);    // $B24F
    reset_turn_counters();    // $B253
    *(byte*)(fp - 5) = is_field15_set(local10);    // $B25B
    if (is_field15_set(local10)) {    // $B25E
    sub_B135(local10);    // $B262
    } else {
    mem_7C81 = 241;    // $B26C
    sub_E1F2();    // $B26F
    sub_F412(2, 240, 0xB23B);    // $B279
    sub_8C60(local10, 1);    // $B27F
    if (is_d8ba_zero(local10)) goto L_B2DF;    // $B288
    if (!(is_province_flag_set(sub_D8BA(local10)))) goto L_B2DF;    // $B295
    if (!(same_d8ba(mem_782F, local10))) goto L_B2DF;    // $B2A0
    if (!(is_field16_bit2(local10))) goto L_B2DF;    // $B2A8
    set_cursor_clamped(2, 7);    // $B2AD
    draw_fmt(0xBD5E, *(word*)((((*(byte*)((local10 + 16)) & 3) << 1) + 0xBCF9)));    // $B2C1
    set_cursor_clamped(2, 8);    // $B2C7
    }
L_B2DF:
    draw_fmt(0xBD66, *(word*)((((*(byte*)((local10 + 16)) & 3) << 1) + 0xBD01)));    // $B2DB
    sub_B1A8(1, 255, 1);    // $B2E4
    local8 = 0;    // $B2E9
L_B2EA:
    sub_B1A8(0, local8, 1);    // $B2ED
    local8 = (local8 + 1);    // $B2F3
    if (((unsigned)local8 < (unsigned)4)) goto L_B2EA;    // $B2F7
    fade_in_palette(0, 16);    // $B2FD
    if (!(*(byte*)(fp - 5))) goto L_B318;    // $B304
    sub_96E5();    // $B307
    draw_fmt_mode1(0xBD6E);    // $B30D
    if (read_button_p0_cc69()) goto L_B1E0;    // $B314
    return read_button_p0_cc69();    // $B317
L_B318:
    sub_96E5();    // $B318
    *(byte*)&local7 = 0;    // $B31C
    *(byte*)(fp - 9) = 0;    // $B31F
L_B323:
    *(byte*)&local9 = 1;    // $B323
L_B326:
    if (!(*(byte*)&local9)) goto L_B1E0;    // $B329
    sub_B1A8(*(byte*)(fp - 9), *(byte*)&local7, 0);    // $B335
    set_cursor_clamped(7, 21);    // $B33C
L_B347:
    draw_fmt_mode1(0xBD85);    // $B343
    local8 = read_button(0);    // $B34C
    if (!(read_button(0))) goto L_B347;    // $B34D
L_B350:
    if (read_button(0)) goto L_B350;    // $B355
    sub_B1A8(*(byte*)(fp - 9), *(byte*)&local7, 1);    // $B361
    switch (local8) {    // $B366
        case 1: goto L_B383;    // $B366
        case 2: goto L_B3BA;    // $B366
        case 16: goto L_B3D9;    // $B366
        case 32: goto L_B3E0;    // $B366
        case 64: goto L_B3E4;    // $B366
        case 128: goto L_B3FF;    // $B366
        default: goto L_B326;    // $B366
    }    // $B366
L_B383:
    if (!(!(*(byte*)(fp - 9)))) return *(byte*)(fp - 9);    // $B386
    switch (*(byte*)&local7) {    // $B38D
        case 1: goto L_B39E;    // $B38D
        case 2: goto L_B3A9;    // $B38D
        case 3: goto L_B3B2;    // $B38D
        default: goto L_B3B6;    // $B38D
    }    // $B38D
L_B39E:
    reset_turn_counters();    // $B39E
    sub_ABEB(local10);    // $B3A2
    goto L_B326;    // $B3A6
L_B3A9:
L_B3AA:
    sub_AE55(local10, 0);    // $B3AB
    goto L_B326;    // $B3AF
L_B3B2:
    goto L_B3AA;    // $B3B3
L_B3B6:
    goto L_B323;    // $B3B7
L_B3BA:
    mem_7C81 = 241;    // $B3BD
    mem_7C82 = 0;    // $B3C1
    sub_9779();    // $B3C4
    sub_96E5();    // $B3C7
    sub_96F7();    // $B3CA
    sub_8C60(local10, 0);    // $B3CF
    reset_turn_counters();    // $B3D3
    goto L_B326;    // $B3D6
L_B3D9:
L_B3DA:
    *(byte*)(fp - 9) = 0;    // $B3DA
    goto L_B326;    // $B3DD
L_B3E0:
    goto L_B3DA;    // $B3E1
L_B3E4:
    if (*(byte*)&local7) {    // $B3E7
    } else {
    goto L_B3F9;    // $B3F2
L_B3F5:
    }
L_B3F9:
    *(byte*)&local7 = (*(byte*)&local7 + 1);    // $B3F9
    goto L_B326;    // $B3FC
L_B3FF:
    if (((unsigned)*(byte*)&local7 < (unsigned)3)) goto L_B3F5;    // $B404
    goto L_B3F9;    // $B408
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B40B
// (body @ $B410)

word sub_B40B(word arg1) {
    switch (*(byte*)&arg1) {    // $B413
    case 0:
        sub_B1DB();    // $B424
        reset_turn_counters();    // $B427
        return sub_8C60(mem_782F, 1);    // $B432
    case 1:
        return sub_ABEB(mem_782F);    // $B43A
    case 2:
        return sub_AE55(mem_782F, 0);    // $B443
    case 3:
        return sub_AE55(mem_782F, 1);    // $B44C
    case 4:
    default:
        return sub_AD01();    // $B450
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B451
// (body @ $B456)

word sub_B451(void) {
    *(byte*)&local11 = ((unsigned)(mem_782E & 240) >> 4);    // $B45F
    *(byte*)(fp - 1) = (mem_782E & 15);    // $B467
    switch (*(byte*)&local11) {    // $B46D
    case 2:
        return sub_A52D();    // $B489
    case 0:
        local10 = 0;    // $B48B
        do {    // $B48C
            *(byte*)((local10 + 0x7D05)) = (same_d8ba(mem_782F, sub_E1E2(local10)) ? 1 : 0);    // $B4A7
            local10 = (local10 + 1);    // $B4AA
        } while (((unsigned)local10 < (unsigned)41));    // $B4AF
        return sub_B40B(*(byte*)(fp - 1));    // $B4BA
    case 4:
        return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBD90))))();    // $B4C5
    case 3:
        if (!(!(sub_9757(0)))) return sub_9757(0);    // $B4CB
        if (!(sub_8F01())) return sub_899F(33);    // $B4D2
        mem_7916 = 1;    // $B4DD
        local9 = sub_F412(2, 224, 0xB356, ((*(byte*)(fp - 1) == 3) ? 6 : 0), sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 26);    // $B50D
        if (local9) {    // $B50F
        }
L_B51E:
        (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBD98))))(local9);    // $B51C
        return sub_8C60(mem_782F, 0);    // $B526
    case 14:
        return sub_B873();    // $B52A
    default:
        return sub_B873();    // $B52B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B52C
// (body @ $B531)

word sub_B52C(void) {
    local11 = sub_D8BA(mem_7BF2);    // $B538
    if (is_province_flag_set(local11)) {    // $B53E
    if (is_field16_bit2(mem_7BF2)) goto L_B5FD;    // $B548
    sub_96E5();    // $B54B
    draw_fmt_mode1_c69d(0xBDA0, draw_entity_name(*(word*)(local11), 0));    // $B55A
    draw_fmt_mode1_c69d(0xBDAC, draw_entity_name(mem_782C, 0));    // $B56A
    draw_fmt_mode1_c69d(0xBDB7, (((unsigned)(mem_7BF2 - 0x73F4) / (unsigned)25) + 1));    // $B57D
    wait_n_frames(90);    // $B583
    sub_96E5();    // $B587
    set_cursor_clamped(7, 22);    // $B58D
    draw_fmt(0xBDD0, draw_entity_name(mem_782C, 0));    // $B59D
    draw_fmt(0xBDEC, mem_7D69);    // $B5A8
    draw_fmt(0xBE06, mem_7D6C, mem_7D70);    // $B5B5
    sub_F412(2, 224, 0xB9BA, (fp - 5), &local9);    // $B5C8
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 5), *(byte*)&local9, 4);    // $B5DC
    set_cursor_in_window(0, 0);    // $B5E2
    read_button_p0(0xBE1F);    // $B5E9
    if (read_button_p0_cc69()) {    // $B5F0
    sub_97A3();    // $B5F3
    return 1;    // $B5F7
    }
L_B5F8:
L_B5FB:
    sub_97A3();    // $B5F8
    return 0;    // $B5FC
    }
L_B5FD:
    local10 = sub_D8F0(mem_7BF2);    // $B604
    if (!(((unsigned)((unsigned)mem_7D6C / (unsigned)5) > (unsigned)((unsigned)local10 >> 2)))) goto L_B5FB;    // $B610
    if (!(((unsigned)local10 < (unsigned)((unsigned)*(word*)((mem_7BF2 + 10)) >> 1)))) goto L_B5FB;    // $B61E
    return 1;    // $B622
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B623
// (body @ $B628)

word sub_B623(word arg1, word arg2) {
    sub_F412(2, 224, 0xBAF6, 0);    // $B630
    phi_val_b6ed = 0x7BBF;    // $B637
    while (*(word*)(local11)) {    // $B6ED
        if (is_province_bit_set(mem_782A, local10)) {    // $B642
        if ((local10 == arg1)) goto L_B6EB;    // $B648
        if (pred_debt_self(local10)) {    // $B650
        if (sub_96A1(local10, (is_province_flag_set(local10) ? 0 : 1))) {    // $B666
        sub_96E5();    // $B669
        if (is_province_flag_set(local10)) goto L_B6A2;    // $B671
        draw_fmt(0xBE3B, draw_entity_name(mem_782C, 0));    // $B680
        draw_fmt(0xBE3F, draw_entity_name(arg2, 0));    // $B68E
L_B6A2:
        draw_fmt(0xBE4C, draw_entity_name(*(word*)(local10), 0));    // $B69E
        mem_7D30 = 5;    // $B6A3
        mem_7D38 = arg2;    // $B6A7
        mem_7D34 = *(word*)((local10 + 2));    // $B6AD
        mem_7D32 = (roll_percent(sub_8671(local10, arg2)) ? 0 : 1);    // $B6C3
        sub_F412(2, 224, 0xAAC1, mem_782F, arg2);    // $B6D1
        arg2->loyalty = (arg2->loyalty * 100);    // $B6DD
        *(word*)(arg2) = 0;    // $B6E0
        mem_7C5D = arg2;    // $B6E2
        mem_7C2B = 2;    // $B6E6
        return 1;    // $B6EA
        }
        }
        }
L_B6EB:
        phi_val_b6ed = (local11 + 2);    // $B6EC
        local11 = phi_val_b6ed;    // $B6ED
        local10 = *(word*)(local11);    // $B6F0
    }
    return 0;    // $B6F5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B6F6
// (body @ $B6FB)

word sub_B6F6(void) {
    local11 = mem_7C07;    // $B6FE
    if (is_province_flag_set(mem_782A)) goto L_B70E;    // $B706
L_B70E:
    sub_8DF4(3);    // $B70A
    local8 = 0x2711;    // $B711
    local9 = 0;    // $B713
    phi_val_b733 = *(word*)((mem_782F + 2));    // $B719
    while (local10) {    // $B733
        if (is_field3_lonib_zero(local10)) {    // $B721
        if (((unsigned)*(word*)((local10 + 12)) < (unsigned)local8)) {    // $B729
        local9 = local10;    // $B72D
        local8 = *(word*)((local10 + 12));    // $B731
        }
        }
L_B732:
        phi_val_b733 = local10;    // $B732
        local10 = *(word*)(phi_val_b733);    // $B734
    }
    if (local9) goto L_B74A;    // $B73A
    if (mem_7BFD) goto L_B748;    // $B740
L_B748:
    sub_899F(7);    // $B744
    return 0;    // $B749
L_B74A:
    if (!(mem_7BFD)) return sub_F412(2, 226, 0xAE0C, local11);    // $B74D
    return sub_B623(local11, local9);    // $B763
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B764
// (body @ $B769)

word sub_B764(void) {
    local11 = ((*(byte*)((mem_782A + 30)) * 34) + 0x71D4);    // $B776
    *(byte*)((mem_782A + 30)) = 255;    // $B780
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 247);    // $B78C
    if (is_province_flag_set(local11)) {    // $B792
    sub_96E5();    // $B795
    draw_fmt_mode1_c69d(0xBE68, draw_entity_name(*(word*)(local11), 0));    // $B7A4
    draw_fmt_mode1_c69d(0xBE74, draw_entity_name(mem_782C, 0));    // $B7B4
    }
L_B7C8:
    draw_fmt_mode1_c69d(0xBE81, (sub_E1D4(mem_7BF2) + 1));    // $B7C4
    *(byte*)(fp - 3) = 0;    // $B7C9
    if (sub_96A1(local11, 0)) goto L_B7E5;    // $B7D2
    if (is_province_flag_set(local11)) {    // $B7DA
    sub_899F(5);    // $B7DE
    goto L_B813;    // $B7E2
L_B7E5:
    if (!(is_province_flag_set(local11))) goto L_B804;    // $B7EA
    sub_96E5();    // $B7ED
    draw_fmt_mode1(0xBE9C);    // $B7F3
    if (read_button_p0_cc69()) {    // $B7FA
    phi_b808_0 = 0xADBC;    // $B801
    phi_b808_1 = local11;    // $B801
    goto L_B808;    // $B801
L_B804:
    phi_b808_0 = 0xACEE;    // $B805
    phi_b808_1 = local11;    // $B805
L_B808:
    *(byte*)(fp - 3) = sub_F412(2, 226, phi_b808_0, phi_b808_1);    // $B810
    }
    }
L_B813:
    if (*(byte*)(fp - 3)) goto L_B829;    // $B816
    sub_83C3(local11, -5);    // $B81C
L_B829:
    sub_83D1(mem_782A, local11, 5);    // $B825
    return *(byte*)(fp - 3);    // $B82C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B82D
// (body @ $B832)

word sub_B82D(void) {
    local10 = sub_D8BA(mem_7BF2);    // $B839
    local11 = mem_782A;    // $B83D
    local9 = mem_782F;    // $B841
    local8 = mem_782C;    // $B845
    mem_782A = local10;    // $B847
    mem_782C = *(word*)(local10);    // $B84C
    mem_782F = mem_7BF2;    // $B852
    if (sub_B6F6()) {    // $B858
    }
L_B866:
    sub_F412(2, 227, 0xB231);    // $B862
    mem_782A = local11;    // $B867
    mem_782C = local8;    // $B86B
    mem_782F = local9;    // $B86F
    return local9;    // $B872
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank07.asm sub $B873
// (body @ $B878)

word sub_B873(void) {
    if (!((*(byte*)((mem_782A + 30)) != 255))) goto L_B89B;    // $B882
    if (!((*(byte*)((mem_782A + 31)) == sub_E1D4(mem_7BF2)))) goto L_B89B;    // $B895
L_B89B:
    sub_B764();    // $B898
    mem_785E = mem_7BF2;    // $B89E
    if (!(sub_B52C())) goto L_B8AA;    // $B8A4
L_B8AA:
    sub_B82D();    // $B8A7
    mem_785E = 0;    // $B8AB
    *(word*)((mem_7BF2 + 8)) = 0;    // $B8B4
    *(word*)((mem_7BF2 + 10)) = 0;    // $B8BB
    return 0;    // $B8BC
}
