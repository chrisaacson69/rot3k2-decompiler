// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A003
// (body @ $A008)

word sub_A003(void) {
    sub_97A3();    // $A008
    return sub_8C60(mem_782F, 1);    // $A013
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A014
// (body @ $A019)

word sub_A014(void) {
    phi_val_a02d = (mem_782F + 2);    // $A01D
    while (local11) {    // $A02D
        if ((!((*(byte*)((local11 + 16)) == 100)))) return 0;    // $A027
        phi_val_a02d = local11;    // $A02C
        local11 = *(word*)(phi_val_a02d);    // $A02E
    }
    return 1;    // $A034
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A035
// (body @ $A03A)

word sub_A035(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A03F
    *(byte*)(fp - 5) = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $A052
    mem_7916 = 1;    // $A056
    local11 = sub_F412(2, 224, 0xB3B0, 0, *(byte*)(fp - 5), 7, 2, 0, *(byte*)(fp - 5), 255);    // $A073
    if (!(local11)) return local11;    // $A075
    if ((sub_A014() || !(*(byte*)&local9))) {    // $A085
    phi_push_a08d = 1;    // $A089
    } else {
    phi_push_a08d = 0;    // $A08C
    }
L_A08D:
    if (!(sub_8CF6(phi_push_a08d, 9, 0, 1))) return sub_8CF6(phi_push_a08d, 9, 0, 1);    // $A092
    local10 = 0;    // $A097
    *(byte*)&local9 = 0;    // $A099
    while (((unsigned)local10 < (unsigned)*(byte*)(fp - 5))) {    // $A0C4
        if (*(byte*)((local10 + 0x7926))) {    // $A0A5
        local8 = *(word*)(((local10 << 1) + 0x7A0F));    // $A0AF
        sub_8CE8(local8);    // $A0B1
        if (sub_95B7(local8)) {    // $A0BA
        *(byte*)&local9 = 1;    // $A0BE
        }
        }
L_A0C1:
        local10 = (local10 + 1);    // $A0C3
    }
    local10 = 0;    // $A0CF
    *(byte*)&local9 = 0;    // $A0D1
    while (((unsigned)local10 < (unsigned)*(byte*)(fp - 5))) {    // $A0FE
        if (*(byte*)((local10 + 0x7926))) {    // $A0DD
        local8 = *(word*)(((local10 << 1) + 0x7A0F));    // $A0E7
        if (sub_F412(2, 227, 0xB553, local8)) {    // $A0F4
        *(byte*)&local9 = 1;    // $A0F8
        }
        }
L_A0FB:
        local10 = (local10 + 1);    // $A0FD
    }
    sub_96E5();    // $A108
    if (*(byte*)&local9) {    // $A10E
    draw_fmt_mode1(0xB814);    // $A114
    phi_ret_a128 = sfx_cancel();    // $A11B
    } else {
    draw_fmt_mode1(0xB827);    // $A121
    phi_ret_a128 = sfx_confirm();    // $A125
    }
L_A128:
    return phi_ret_a128;    // $A128
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A129
// (body @ $A12E)

word sub_A129(void) {
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A137
    if (mem_7D02) {    // $A13E
    set_cursor_clamped(3, 24);    // $A144
    }
L_A152:
    draw_fmt(0xB83D, mem_7D02);    // $A14E
    set_cursor_clamped(3, 25);    // $A155
    if (prompt_msg_confirm()) {    // $A15C
    sub_D7F8((mem_782F + 12), mem_7D02, 0x7530);    // $A16A
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A177
    return 1;    // $A17C
    }
L_A17D:
    vm_syscall(7, 3, 24, 26, 2, 0, 0);    // $A186
    return 0;    // $A18B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A18C
// (body @ $A191)

word sub_A18C(void) {
    local4 = 0;    // $A192
    mem_7D04 = 0;    // $A194
    *(byte*)&local11 = sub_F412(2, 224, 0xBB75, mem_782F, 1);    // $A1A6
    *(byte*)(fp - 3) = (((unsigned)sub_F412(2, 224, 0xBB75, mem_782F, 1) > (unsigned)8) ? 0 : 1);    // $A1B3
    sub_F412(2, 224, 0xAECC);    // $A1BD
    mem_7922 = 0;    // $A1C2
    sub_F412(2, 224, 0xAFA1);    // $A1CC
    sub_F412(2, 224, 0xB0E8);    // $A1D7
    fade_in_palette(0, 16);    // $A1DE
    *(byte*)&local10 = sub_F412(2, 224, 0xAE56, 1, 4, 0);    // $A1F0
    *(byte*)(fp - 13) = sub_97BD();    // $A1F6
    if (sub_97BD()) goto L_A20A;    // $A1F9
L_A20A:
    sub_F412(2, 224, 0xAE56, 1, 4, 0);    // $A206
    vm_syscall(7, 3, 23, 26, 3, 0, 0);    // $A213
    *(byte*)(fp - 1) = 1;    // $A218
    local6 = 7;    // $A21C
    while (1) {    // $A21D
L_A21D:
        *(byte*)&local5 = 0;    // $A21E
        set_cursor_clamped(3, 23);    // $A224
        draw_fmt(0xB855, mem_7D02);    // $A22E
        set_cursor_clamped(3, 25);    // $A235
        read_button_p0(0xB86E);    // $A23C
        local8 = (*(byte*)&local10 & 7);    // $A245
        local8 = (local8 ? local8 : 8);    // $A24F
        local7 = sub_F412(2, 224, 0xB23D, local8, &local6, 3, 7, 2);    // $A263
        switch (local7) {    // $A265
            case 65535: goto L_A276;    // $A265
            case 16384: goto L_A28B;    // $A265
            case 32768: goto L_A2B4;    // $A265
            default: goto L_A296;    // $A265
        }    // $A265
L_A276:
        if (!(sub_A129())) continue;    // $A279
        sub_F412(2, 224, 0xAFC0);    // $A283
        return *(byte*)(fp - 13);    // $A28A
L_A28B:
        local7 = (((unsigned)(local6 + -7) >> 1) + 1);    // $A291
        *(byte*)&local5 = 1;    // $A293
L_A296:
        *(byte*)(fp - 13) = 0;    // $A297
        local9 = ((*(byte*)(fp - 1) + local7) + -2);    // $A2A1
L_A2B4:
        switch (sub_F412(2, 224, 0xB125, &local4)) {    // $A2C3
            case 2: goto L_A2D4;    // $A2C3
            case 1: goto L_A2E9;    // $A2C3
            case 0: goto L_A317;    // $A2C3
            default: goto L_A21D;    // $A2C3
        }    // $A2C3
L_A2D4:
        if (!(sub_A129())) continue;    // $A2D7
        sub_F412(2, 224, 0xAFC0);    // $A2E1
        return *(byte*)(fp - 13);    // $A2E8
L_A2E9:
        mem_7916 = 1;    // $A2EA
L_A300:
        sub_F412(2, 224, 0xB1D6, (local4 + 1), *(byte*)&local11, 1);    // $A2FC
        *(byte*)&local10 = sub_F412(2, 224, 0xAE56, *(byte*)(fp - 1), 4, 0);    // $A311
        continue;    // $A314
L_A317:
        if (*(byte*)(fp - 3)) continue;    // $A31A
        if (*(word*)(((*(byte*)&local10 << 1) + 0x7A0F))) goto L_A32D;    // $A326
        goto L_A331;    // $A32A
L_A32D:
L_A331:
        *(byte*)(fp - 1) = (*(byte*)&local10 + 1);    // $A331
        goto L_A300;    // $A334
        sub_F412(2, 226, 0xB868, *(word*)(((local9 << 1) + 0x7A0F)), (((unsigned)mem_7D02 >= (unsigned)100) ? (*(byte*)&local10 + 1) : mem_7D02), *(byte*)&local5);    // $A34A
        sub_F412(2, 224, 0xAD74, local9, 4, 0);    // $A358
        vm_syscall(7, 3, 25, 26, 1, 0, 0);    // $A365
        continue;    // $A369
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A36C
// (body @ $A371)

word sub_A36C(void) {
    if (!(sub_D8F0(mem_782F))) return sub_D8F0(mem_782F);    // $A378
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A381
    mem_7C88 = 1;    // $A386
    mem_7916 = 1;    // $A38A
    local11 = sub_F412(2, 224, 0xB356, 0, sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 2);    // $A3AC
    if (local11) {    // $A3AE
    sub_9724();    // $A3B1
    mem_7D02 = 0;    // $A3B5
    mem_7C88 = 1;    // $A3B9
    if (sub_A18C()) goto L_A3C7;    // $A3BF
L_A3C7:
    sub_8CE8(local11);    // $A3C3
    sub_9724();    // $A3C7
    } else {
    }
L_A3D8:
    sub_F412(2, 224, 0xAFC0);    // $A3D4
    return sub_8C60(mem_782F, 1);    // $A3E0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A3E1
// (body @ $A3E6)

word sub_A3E1(void) {
    phi_val_a410 = (mem_782F + 2);    // $A3EA
    while (local11) {    // $A410
        *(byte*)((local11 + 16)) = sub_E20E(*(byte*)((local11 + 16)), *(word*)((local11 + 12)), 0, (100 - *(word*)((local11 + 12))));    // $A408
        *(word*)((local11 + 12)) = 100;    // $A40E
        phi_val_a410 = local11;    // $A40F
        local11 = *(word*)(phi_val_a410);    // $A411
    }
    return local11;    // $A416
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A417
// (body @ $A41C)

word sub_A417(word arg1) {
    mem_7916 = 1;    // $A41D
    local10 = sub_F412(2, 224, 0xB356, 0, sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 3);    // $A43F
    if (!(local10)) return local10;    // $A441
    sub_96E5();    // $A445
    local11 = set_cursor_clamped_cbe0(0xB87B, 1, arg1);    // $A451
    if (((local11 == 1))) return (local11 == 1);    // $A456
    sub_8CE8(local10);    // $A45B
    sub_F412(2, 227, 0xB59C, local11);    // $A467
    if ((sub_D92F(*(word*)((mem_782F + 2))) == 1)) {    // $A477
    *(byte*)((local10 + 16)) = sub_E20E(*(byte*)((local10 + 16)), *(word*)((local10 + 12)), 0, local11);    // $A48D
    phi_ret_a4b0 = sub_D7F8((local10 + 12), local11, 100);    // $A498
    } else {
    if (!(((unsigned)sub_958B() <= (unsigned)local11))) goto L_A4A9;    // $A4A0
    phi_ret_a4b0 = sub_A3E1();    // $A4A6
    goto L_A4B0;    // $A4A6
L_A4A9:
    mem_7D02 = local11;    // $A4AA
    phi_ret_a4b0 = sub_A18C();    // $A4AD
    }
L_A4B0:
    return phi_ret_a4b0;    // $A4B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A4B1
// (body @ $A4B6)

word sub_A4B1(void) {
    if ((!(((unsigned)*(word*)((mem_782F + 8)) >= (unsigned)10)))) return sub_899F(2);    // $A4BD
    if ((!(((unsigned)*(word*)((mem_782F + 10)) >= (unsigned)1)))) return sub_899F(9);    // $A4CD
    local11 = sub_F412(2, 227, 0xB4DF);    // $A4E1
    if (!(sub_F412(2, 227, 0xB4DF))) return sub_899F(10);    // $A4E2
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A4F0
    sub_A417(local11);    // $A4F5
    mem_7C82 = (mem_7C82 | 15);    // $A4FF
    return sub_8C60(mem_782F, 0);    // $A50A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A50B
// (body @ $A510)

word sub_A50B(void) {
    local10 = 0x7D52;    // $A513
    sub_F412(2, 224, 0xAB6F, 6, 6, 0);    // $A51E
    mem_7D6C = 0;    // $A523
    *(byte*)(fp - 1) = 0;    // $A527
    *(byte*)&local11 = 0;    // $A52B
L_A52E:
    local9 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F));    // $A537
    if (*(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F))) goto L_A5D1;    // $A538
    *(word*)(local10) = 0;    // $A53D
    set_cursor_in_window(12, 0);    // $A540
    read_button_p0(0xB8AA);    // $A547
    set_cursor_in_window(13, 1);    // $A54D
    draw_fmt(0xB8B2, (sub_E1D4(mem_7BF2) + 1));    // $A55D
    set_cursor_in_window(12, 2);    // $A563
    read_button_p0(0xB8BB);    // $A56A
    set_cursor_in_window(13, 3);    // $A570
    draw_fmt(0xB8C3, draw_entity_name(*(word*)(sub_D8BA(mem_7BF2)), 2));    // $A586
    set_cursor_in_window(13, 4);    // $A58C
    draw_fmt(0xB8C8, draw_entity_name(*(word*)(sub_D8BA(mem_7BF2)), 3));    // $A5A2
    set_cursor_in_window(12, 5);    // $A5A8
    read_button_p0(0xB8CD);    // $A5AF
    set_cursor_in_window(12, 6);    // $A5B5
    read_button_p0(0xB8D1);    // $A5BC
    set_cursor_in_window(13, 7);    // $A5C2
    return draw_fmt(0xB8DA, mem_7D6C);    // $A5D0
L_A5D1:
    if (*(byte*)((*(byte*)(fp - 1) + 0x7926))) {    // $A5D9
    *(word*)(local10) = local9;    // $A5DE
    mem_7D6C = (mem_7D6C + *(word*)((local9 + 12)));    // $A5E7
    set_cursor_in_window(3, (*(byte*)&local11 << 1));    // $A5F0
    draw_fmt(0xB89B, draw_entity_name(local9, 2));    // $A5FE
    set_cursor_in_window(1, ((*(byte*)&local11 << 1) + 1));    // $A609
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A618
    draw_fmt(0xB8A0, *(byte*)&local11, draw_entity_name(local9, 3));    // $A61F
    local10 = (local10 + 2);    // $A625
    }
L_A626:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A62A
    goto L_A52E;    // $A62D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A630
// (body @ $A635)

word sub_A630(word arg1) {
    mem_7C88 = 1;    // $A636
    mem_7916 = 1;    // $A63A
    mem_7D69 = sub_F412(2, 224, 0xB3B0, 0, sub_F412(2, 224, 0xBB75, mem_782F, 1), 0, 4, 255, *(byte*)&arg1, 255);    // $A665
    if (mem_7D69) goto L_A67B;    // $A66B
    sub_9724();    // $A66E
    sub_8C60(mem_782F, 1);    // $A675
    return 0;    // $A67A
L_A67B:
    sub_F412(2, 224, 0xAFC0);    // $A682
    mem_7D6A = sub_D92F(*(word*)((mem_782F + 2)));    // $A690
    sub_A50B();    // $A693
    if ((mem_7D50 || (mem_7926 || (mem_7D69 == 1)))) {    // $A6A7
    phi_val_a6db = 0;    // $A6AB
    } else {
    sub_96E5();    // $A6AE
    draw_fmt_mode1(0xB8DF);    // $A6B4
    local10 = menu_grid_select(0xB8F1, mem_7D69, 7, 8, 0, 2, mem_7D69, 1);    // $A6CC
    if ((local10 != 1)) goto L_A6D9;    // $A6D1
    sub_A003();    // $A6D4
    return 0;    // $A6D8
L_A6D9:
    phi_val_a6db = (local10 - 1);    // $A6DA
    }
L_A6DB:
    mem_7D68 = phi_val_a6db;    // $A6DB
    if (mem_7D50) goto L_A6F5;    // $A6E1
    set_cursor_in_window(1, (mem_7D68 << 1));    // $A6EA
L_A6F5:
    read_button_p0(0xB8F2);    // $A6F1
    sub_96E5();    // $A6F5
    draw_fmt_mode1(0xB8F4);    // $A6FB
    mem_7D6E = set_cursor_clamped_cbe0(0xB909, 0, *(word*)((mem_782F + 8)));    // $A70D
    if ((mem_7D6E == 1)) {    // $A716
    sub_A003();    // $A719
    return 0;    // $A71D
    }
L_A71E:
    set_cursor_in_window(12, 8);    // $A720
    draw_fmt(0xB90E, mem_7D6E);    // $A72A
    local11 = ((unsigned)((sub_F36C(((unsigned)(mem_7D6C * 100) / (unsigned)30), 1) * 30) + 99) / (unsigned)100);    // $A745
    sub_96E5();    // $A746
    draw_fmt(0xB914, local11);    // $A74D
    mem_7D70 = prompt_number_input(0, *(word*)((mem_782F + 10)));    // $A75C
    if ((mem_7D70 == 1)) {    // $A765
    sub_A003();    // $A768
    return 0;    // $A76C
    }
L_A76D:
    set_cursor_in_window(12, 9);    // $A76F
    draw_fmt(0xB942, mem_7D70);    // $A779
    sub_96E5();    // $A77D
    draw_fmt_mode1((mem_7D50 ? 0xB948 : 0xB95D));    // $A790
    if (read_button_p0_cc69()) goto L_A79F;    // $A797
    sub_A003();    // $A79A
    return 0;    // $A79E
L_A79F:
    sub_8F3A();    // $A79F
    if (mem_7D50) goto L_A7E7;    // $A7A5
    if ((*(byte*)((mem_782A + 30)) != 255)) {    // $A7B2
    if ((*(byte*)((mem_782A + 31)) == sub_E1D4(mem_7BF2))) {    // $A7C5
    sub_96E5();    // $A7C8
    }
    }
L_A7E7:
    draw_fmt_mode1_c69d(0xB964, draw_entity_name(*(word*)(((*(byte*)((mem_782A + 30)) * 34) + 0x71D4)), 0));    // $A7E3
    sub_97A3();    // $A7E7
    sub_F412(2, 226, 0xA93D);    // $A7F1
    mem_7C81 = (mem_7C81 & 240);    // $A7FD
    return 1;    // $A801
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A802
// (body @ $A807)

word sub_A802(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A80C
    *(byte*)&local8 = 0;    // $A811
    *(word*)(fp - 7) = 0x73F4;    // $A817
    local10 = 0;    // $A81A
    while (((unsigned)local10 < (unsigned)41)) {    // $A8BD
        mem_7BF2 = *(word*)(fp - 7);    // $A820
        if (is_d8ba_zero(mem_7BF2)) goto L_A839;    // $A82A
        if (sub_8E6E(mem_782F, local10)) goto L_A856;    // $A836
L_A839:
        *(byte*)((*(word*)(fp - 7) + 17)) = (*(byte*)((*(word*)(fp - 7) + 17)) & 191);    // $A844
        goto L_A8B1;    // $A845
L_A848:
        sub_96E5();    // $A848
        draw_fmt_mode1(0xB984);    // $A84E
        return sfx_confirm();    // $A855
L_A856:
        if (!(same_d8ba(mem_782F, mem_7BF2))) goto L_A870;    // $A860
        if (is_field15_set(mem_7BF2)) goto L_A88C;    // $A86A
        goto L_A839;    // $A86D
L_A870:
        if (!(is_field15_set(mem_7BF2))) goto L_A88C;    // $A877
        if ((*(byte*)((mem_7BF2 + 15)) != sub_E1C6(mem_782A))) goto L_A839;    // $A889
L_A88C:
        *(byte*)(fp - 5) = sub_F412(2, 227, 0xBB96);    // $A897
        if (!(((unsigned)*(byte*)(fp - 5) > (unsigned)0))) goto L_A839;    // $A89F
        *(byte*)((*(word*)(fp - 7) + 17)) = (*(byte*)((*(word*)(fp - 7) + 17)) | 64);    // $A8AC
        *(byte*)&local8 = 1;    // $A8AE
L_A8B1:
        local10 = (local10 + 1);    // $A8B3
        *(word*)(fp - 7) = (*(word*)(fp - 7) + 25);    // $A8B9
    }
    if (!(*(byte*)&local8)) goto L_A848;    // $A8C7
    sub_9779();    // $A8CA
    sub_96E5();    // $A8CD
    draw_fmt_mode1(0xB993);    // $A8D3
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $A8E3
    if (((local11 == 1))) return sub_8C60(mem_782F, 0);    // $A8E8
    sub_96E5();    // $A8F4
    mem_7BF2 = sub_E1E2((local11 - 1));    // $A8FE
    *(byte*)(fp - 5) = sub_F412(2, 227, 0xBB96);    // $A90C
    reset_turn_counters();    // $A90F
    phi_ret_a94b = sub_A630(*(byte*)(fp - 5));    // $A91A
    if (phi_ret_a94b) {    // $A91A
    if (!(mem_7D50)) goto L_A942;    // $A920
    phi_ret_a94b = is_d8ba_zero(mem_782F);    // $A92A
    if (phi_ret_a94b) goto L_A94B;    // $A92A
    phi_ret_a94b = is_field16_bit7(mem_782F);    // $A934
    if (phi_ret_a94b) goto L_A94B;    // $A934
    phi_ret_a94b = sub_8C60(mem_782F, 1);    // $A93F
    goto L_A94B;    // $A93F
L_A942:
    mem_7831 = (mem_7831 | 1);    // $A948
    phi_ret_a94b = mem_7831;    // $A948
    }
L_A94B:
    return phi_ret_a94b;    // $A94B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A94C
// (body @ $A951)

word sub_A94C(void) {
    *(byte*)&local11 = ((unsigned)(mem_782E & 240) >> 4);    // $A95A
    *(byte*)(fp - 1) = (mem_782E & 15);    // $A962
    switch (*(byte*)&local11) {    // $A968
    case 1:
L_A97C:
    default:
        return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xB9A1))))();    // $A97F
    case 2:
        goto L_A97C;    // $A987
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $A98A
// (body @ $A98F)

word sub_A98A(word arg1) {
    sub_F412(2, 224, 0xAB6F, 9, 7, 1);    // $A999
    sub_F412(2, 224, 0xA24E, 10, 11, get_entity_namefield_word(arg1, 1));    // $A9AD
    draw_fmt(0xB9B6, draw_entity_name(arg1, 2));    // $A9BB
    set_cursor_in_window(1, 1);    // $A9C1
    draw_fmt(0xB9BB, draw_entity_name(arg1, 3));    // $A9CF
    set_cursor_in_window(5, 2);    // $A9D5
    draw_fmt_mode1_c69d(0xB9C0);    // $A9DC
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)3)) {    // $AA02
        set_cursor_in_window(7, ((*(byte*)(fp - 1) << 1) + 4));    // $A9EB
        draw_fmt(0xB9D3, *(byte*)(((*(byte*)(fp - 1) + arg1) + 4)));    // $A9FA
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AA02
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)3);    // $AA0D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AA0E
// (body @ $AA13)

word sub_AA0E(word arg1) {
    mem_7C88 = 1;    // $AA14
    reset_turn_counters();    // $AA17
    mem_7916 = -128;    // $AA1C
    local11 = sub_F412(2, 224, 0xB356, 5, sub_F412(2, 224, 0xBB75, arg1, 5), 0, 0, 4);    // $AA3C
    if (!(sub_973C(local11))) goto L_AA46;    // $AA42
    return sub_973C(local11);    // $AA45
L_AA46:
    sub_96E5();    // $AA46
    draw_fmt_mode1_c69d(0xB9D8, draw_entity_name(local11, 0));    // $AA53
    phi_ret_ab03 = read_button_p0_cc69();    // $AA5A
    if (!(phi_ret_ab03)) goto L_AB03;    // $AA5A
    if (!((*(word*)((mem_782A + 4)) == local11))) goto L_AA6E;    // $AA64
    *(word*)((mem_782A + 4)) = 0;    // $AA6D
L_AA6E:
    *(byte*)(fp - 3) = (list_position_status(local11) == 1);    // $AA75
    sub_F412(2, 224, 0xAAC1, arg1, local11);    // $AA81
    sub_96E5();    // $AA85
    draw_fmt_mode1_c69d(0xB9E4, draw_entity_name(local11, 0));    // $AA92
    sfx_confirm();    // $AA96
    sub_D7F8((arg1 + 12), *(word*)((local11 + 12)), 0x7530);    // $AAA3
    sub_F412(2, 224, 0xA784, *(word*)(((wait_for_button_x6_d183(sub_F412(2, 224, 0xA909, arg1)) << 1) + 0x7BE1)), local11);    // $AAC7
    if (!(*(byte*)(fp - 3))) goto L_AAE5;    // $AACE
    if ((arg1->debt == local11)) goto L_AAE5;    // $AAD6
L_AAE5:
    sub_F412(2, 224, 0xB758, arg1);    // $AAE1
    phi_ret_ab03 = arg1->debt;    // $AAE8
    if (phi_ret_ab03) goto L_AB03;    // $AAE8
    sub_F412(2, 224, 0xA99D, arg1);    // $AAF3
    phi_ret_ab03 = sub_F412(2, 224, 0xA42C, arg1);    // $AAFF
L_AB03:
    return phi_ret_ab03;    // $AB03
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AB04
// (body @ $AB09)

word sub_AB04(void) {
    local11 = *(word*)((mem_782A + 4));    // $AB0E
    if (!(*(word*)((mem_782A + 4)))) return sub_899F(11);    // $AB0F
    sub_96E5();    // $AB18
    draw_fmt_mode1_c69d(0xB9FA, draw_entity_name(local11, 0));    // $AB25
    phi_ret_ab4a = read_button_p0_cc69();    // $AB2C
    if (phi_ret_ab4a) {    // $AB2C
    *(word*)((mem_782A + 4)) = 0;    // $AB35
    sub_96E5();    // $AB36
    draw_fmt_mode1_c69d(0xBA1B, draw_entity_name(local11, 0));    // $AB43
    phi_ret_ab4a = sfx_confirm();    // $AB47
    }
L_AB4A:
    return phi_ret_ab4a;    // $AB4A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AB4B
// (body @ $AB50)

word sub_AB4B(void) {
    local9 = 0x73F4;    // $AB53
    local10 = 0;    // $AB55
    while (((unsigned)local10 < (unsigned)41)) {    // $ABAA
        if (is_d8ba_zero(local9)) goto L_AB89;    // $AB5E
        if (!(same_d8ba(mem_782F, local9))) goto L_AB89;    // $AB69
        if (is_field15_set(local9)) goto L_AB89;    // $AB71
        if ((local9 == mem_782F)) {    // $AB79
        if (!((sub_D92F(*(word*)((local9 + 2))) == 1))) goto L_AB96;    // $AB86
L_AB89:
        } else {
        }
L_AB9F:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $AB9F
        local10 = (local10 + 1);    // $ABA2
        local9 = (local9 + 25);    // $ABA7
    }
    sub_9779();    // $ABB1
    sub_96E5();    // $ABB4
    draw_fmt_mode1(0xBA36);    // $ABBA
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $ABCA
    if (((local11 == 1))) return (local11 == 1);    // $ABCF
    local9 = sub_E1E2((local11 - 1));    // $ABDA
    return sub_AA0E(local9);    // $ABE0
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $ABE1
// (body @ $ABE6)

word sub_ABE1(void) {
    local11 = *(word*)((mem_782F + 2));    // $ABEB
    if (!(is_list_head(*(word*)((mem_782F + 2))))) return sub_899F(0);    // $ABF1
    sub_96E5();    // $ABFA
    draw_fmt_mode1(0xBA54);    // $AC00
    set_cursor_clamped(8, 24);    // $AC07
    read_button_p0(0xBA62);    // $AC0E
    local10 = menu_grid_select(0xBA77, 2, 7, 24, 11, 0, 1, 1);    // $AC21
    if (((local10 == 1))) return (local10 == 1);    // $AC26
    (*(*(word*)((((local10 - 1) << 1) + 0xBA50))))();    // $AC32
    mem_7C82 = (mem_7C82 | 15);    // $AC39
    return sub_8C60(mem_782F, 1);    // $AC44
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AC45
// (body @ $AC4A)

word sub_AC45(word arg1, word arg2) {
    mem_7C88 = 1;    // $AC4B
    reset_turn_counters();    // $AC4E
    mem_7916 = -128;    // $AC53
    local11 = sub_F412(2, 224, 0xB356, (*(byte*)&arg2 ? 1 : 5), sub_F412(2, 224, 0xBB75, arg1, 5), 0, 0, (*(byte*)&arg2 ? 6 : 5));    // $AC89
    sub_9724();    // $AC8A
    sub_8C60(mem_782F, 1);    // $AC91
    if (!(local11)) return local11;    // $AC96
    if ((*(byte*)&arg2 == 1)) {    // $AC9F
    if ((!(((unsigned)*(byte*)((local11 + 4)) >= (unsigned)80)))) return sub_899F(12);    // $ACA8
    if ((*(word*)((mem_782A + 4)) == local11)) {    // $ACB8
    sub_96E5();    // $ACBB
    read_button_p0(0xBA78);    // $ACC1
    return sfx_cancel();    // $ACC8
    }
    }
L_ACC9:
    sub_96E5();    // $ACC9
    draw_fmt_mode1_c69d(0xBA9C, draw_entity_name(local11, 0), (*(byte*)&arg2 ? 0xBAB2 : 0xBAA9));    // $ACE6
    sfx_cancel();    // $ACEA
    if (*(byte*)&arg2) goto L_AD03;    // $ACF0
    phi_ret_ad0a = sub_F412(2, 224, 0xB733, arg1, local11);    // $AD00
    goto L_AD0A;    // $AD00
L_AD03:
    *(word*)((mem_782A + 4)) = local11;    // $AD09
    phi_ret_ad0a = local11;    // $AD09
L_AD0A:
    return phi_ret_ad0a;    // $AD0A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AD0B
// (body @ $AD10)

word sub_AD0B(void) {
    local11 = *(word*)((mem_782F + 2));    // $AD15
    if (is_list_head(*(word*)((mem_782F + 2)))) goto L_AD24;    // $AD1B
    return sub_899F(0);    // $AD23
L_AD24:
    if (*(word*)(mem_782F)) goto L_AD40;    // $AD28
    if (!((sub_D92F(*(word*)((mem_782F + 2))) == 1))) goto L_AD40;    // $AD37
    return sub_899F(13);    // $AD3F
L_AD40:
    sub_96E5();    // $AD40
    draw_fmt_mode1(0xBABA);    // $AD46
    set_cursor_clamped(8, 24);    // $AD4D
    read_button_p0(0xBAC9);    // $AD54
    local9 = menu_grid_select(0xBADF, 2, 7, 24, 12, 0, 1, 1);    // $AD67
    if ((local9 != 1)) goto L_AD70;    // $AD6C
    return (local9 == 1);    // $AD6F
L_AD70:
    *(byte*)&local6 = 0;    // $AD71
    local7 = 0x73F4;    // $AD77
    local8 = 0;    // $AD79
    goto L_ADE5;    // $AD7A
L_AD7D:
    if (is_d8ba_zero(local7)) goto L_AD98;    // $AD82
    if (!(same_d8ba(local7, mem_782F))) goto L_AD98;    // $AD8D
    if (!(is_field15_set(local7))) goto L_ADA5;    // $AD95
L_AD98:
    goto L_ADDA;    // $ADA2
L_ADA5:
    *(byte*)(fp - 11) = sub_D92F(*(word*)((local7 + 2)));    // $ADAD
    if ((local9 != 1)) goto L_ADC9;    // $ADB3
    if ((local7 == mem_782F)) goto L_AD98;    // $ADBB
L_ADBE:
    if (!((*(byte*)(fp - 11) == 1))) goto L_ADD1;    // $ADC3
    goto L_AD98;    // $ADC6
L_ADC9:
    if ((local7 == mem_782F)) goto L_ADBE;    // $ADCE
L_ADD1:
L_ADDA:
    *(byte*)((local7 + 17)) = (*(byte*)((local7 + 17)) | 64);    // $ADDA
    local8 = (local8 + 1);    // $ADDD
    local7 = (local7 + 25);    // $ADE2
L_ADE5:
    if (((unsigned)local8 < (unsigned)41)) goto L_AD7D;    // $ADE9
    sub_9779();    // $ADEC
    sub_96E5();    // $ADEF
    if ((local9 != 2)) goto L_AE1D;    // $ADF5
    if (!(*(word*)((mem_782A + 4)))) goto L_AE16;    // $ADFD
    draw_fmt(0xBAE0, draw_entity_name(*(word*)((mem_782A + 4)), 0));    // $AE0F
    goto L_AE1D;    // $AE13
L_AE16:
L_AE1D:
    read_button_p0(0xBAF8);    // $AE19
    read_button_p0(0xBB19);    // $AE20
    local10 = sub_F412(2, 224, 0xB8A5, 1);    // $AE30
    if ((local10 != 1)) goto L_AE41;    // $AE35
    return sub_8C60(mem_782F, 0);    // $AE40
L_AE41:
    local7 = sub_E1E2((local10 - 1));    // $AE48
    sub_AC45(local7, (local9 - 1));    // $AE4D
    *(byte*)&local6 = 1;    // $AE52
    return sub_8C60(mem_782F, 1);    // $AE5D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AE5E
// (body @ $AE63)

word sub_AE5E(word arg1) {
    if (*(byte*)&arg1) {    // $AE66
    sub_E140(0x7D7A, 0xBB34);    // $AE6F
    sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $AE7F
    sub_E157(0x7D7A, 0xBB3F);    // $AE89
    sub_8A58();    // $AE8D
    phi_ret_aec0 = sfx_cancel();    // $AE93
    } else {
    sub_E140(0x7D7A, 0xBB5A);    // $AE9C
    sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $AEAC
    sub_E157(0x7D7A, 0xBB5C);    // $AEB6
    sub_8A58();    // $AEBA
    phi_ret_aec0 = sfx_confirm();    // $AEBD
    }
L_AEC0:
    return phi_ret_aec0;    // $AEC0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AEC1
// (body @ $AEC6)

word sub_AEC1(void) {
    mem_7916 = 1;    // $AEC7
    mem_7D38 = sub_F412(2, 224, 0xB356, 3, sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 7);    // $AEE9
    if (!(mem_7D38)) return mem_7D38;    // $AEEF
    *(byte*)(fp - 7) = roll_percent(sub_8720(mem_782F, mem_7D38));    // $AF02
    if (!(sub_8CF6(*(byte*)(fp - 7), 11, 1, 0))) return sub_8CF6(*(byte*)(fp - 7), 11, 1, 0);    // $AF10
    sub_8CE8(mem_7D38);    // $AF17
    mem_7D4F = 0;    // $AF1C
    if (*(byte*)(fp - 7)) {    // $AF22
    local11 = sub_F412(2, 227, 0xB4B8, mem_782F, mem_7D38);    // $AF36
    local10 = *(word*)(local11);    // $AF39
    local9 = sub_F412(2, 224, 0xBAC7, *(word*)((mem_782F + 6)), local11);    // $AF4C
    if (local9) goto L_AF59;    // $AF4E
    goto L_AF5A;    // $AF56
L_AF59:
L_AF5A:
    *(word*)(local9) = local10;    // $AF5B
    sub_F412(2, 224, 0xA784, mem_782F, local11);    // $AF67
    sub_A98A(local11);    // $AF6C
    wait_blink(1);    // $AF71
    sub_E140(0x7D7A, draw_entity_name(local11, 0));    // $AF7F
    sub_E157(0x7D7A, 0xBB76);    // $AF89
    sub_8A58();    // $AF8D
    sfx_cancel();    // $AF90
    wait_button_release_then_press();    // $AF93
    phi_ret_afac = sub_97A3();    // $AF99
    } else {
    sub_E140(0x7D7A, 0xBB82);    // $AFA2
    sub_8A58();    // $AFA6
    phi_ret_afac = sfx_confirm();    // $AFA9
    }
L_AFAC:
    return phi_ret_afac;    // $AFAC
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AFAD
// (body @ $AFB2)

word sub_AFAD(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $AFB7
    sub_AEC1();    // $AFBB
    mem_7C82 = (mem_7C82 | 15);    // $AFC4
    return sub_8C60(mem_782F, 0);    // $AFCF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $AFD0
// (body @ $AFD5)

word sub_AFD0(void) {
L_AFD5:
    sub_96E5();    // $AFD5
    draw_fmt_mode1(0xBB99);    // $AFDB
    read_button_p0(0xBBA8);    // $AFE2
    read_button_p0(0xBBCC);    // $AFE9
    local11 = menu_grid_select(0xBBE3, 4, 7, 24, 13, 2, 2, 1);    // $AFFC
    switch (local11) {    // $AFFE
        case 65535: goto L_B00F;    // $AFFE
        case 0: goto L_B044;    // $AFFE
        case 1: goto L_B013;    // $AFFE
        case 2: goto L_B03B;    // $AFFE
        case 3: goto L_B028;    // $AFFE
        default: goto L_B044;    // $AFFE
    }    // $AFFE
L_B00F:
    return 255;    // $B012
L_B013:
    if (pred_active_undammed(*(word*)((mem_782F + 2)))) goto L_B044;    // $B01D
    phi_b034_0 = 1;    // $B021
    goto L_B034;    // $B021
L_B024:
    phi_b034_0 = 14;    // $B025
    goto L_B034;    // $B025
L_B028:
    if (!(((unsigned)*(word*)((mem_782F + 8)) < (unsigned)100))) goto L_B044;    // $B030
    phi_b034_0 = 2;    // $B033
L_B034:
    sub_899F(phi_b034_0);    // $B034
    goto L_AFD5;    // $B038
L_B03B:
    if (!(*(byte*)((mem_782F + 23)))) goto L_B024;    // $B041
L_B044:
    return (local11 - 1);    // $B046
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B047
// (body @ $B04C)

word sub_B047(word arg1) {
    *(byte*)&local11 = mem_7C88;    // $B04F
    mem_7916 = -128;    // $B054
    mem_7D42 = sub_F412(2, 224, 0xB356, 0, sub_F412(2, 224, 0xBB75, arg1, ((mem_782F == arg1) ? 2 : 5)), 0, 0, 8);    // $B081
    if (mem_7D42) goto L_B094;    // $B087
    phi_ret_b093 = *(byte*)&local11;    // $B08D
    if (!(phi_ret_b093)) goto L_B093;    // $B08D
    phi_ret_b093 = sub_9724();    // $B090
L_B093:
    return phi_ret_b093;    // $B093
L_B094:
    if ((mem_782F != arg1)) goto L_B0BA;    // $B099
    if (!(*(byte*)&local11)) goto L_B0B0;    // $B09F
    sub_9724();    // $B0A2
    sub_8C60(mem_782F, 1);    // $B0A9
L_B0B0:
    sub_96E5();    // $B0AD
    sub_A98A(mem_7D42);    // $B0B3
    goto L_B0DF;    // $B0B7
L_B0BA:
    sub_F412(2, 224, 0xAFC0);    // $B0C1
    draw_selection_cursors();    // $B0C5
L_B0DF:
    sub_F412(2, 224, 0xA24E, 2, 21, get_entity_namefield_word(mem_7D42, 1));    // $B0DB
    vm_syscall(7, 7, 21, 25, 6, 0, 0);    // $B0E8
    local10 = mem_7C90;    // $B0EF
    mem_7C90 = 7;    // $B0F1
    set_cursor_clamped(7, 21);    // $B0F7
    draw_fmt_mode1(0xBBE4);    // $B0FE
    draw_fmt_mode1(draw_entity_name(mem_7D42, 0));    // $B10B
    draw_fmt_mode1(0xBBE8);    // $B112
    mem_7C90 = local10;    // $B117
    if (prompt_msg_confirm()) goto L_B124;    // $B11D
    return sub_97A3();    // $B123
L_B124:
    sub_97A3();    // $B124
    mem_7D48 = sub_AFD0();    // $B12A
    if ((mem_7D48 != 255)) goto L_B138;    // $B134
    return (mem_7D48 == 255);    // $B137
L_B138:
    if (mem_7D48) goto L_B154;    // $B13B
    mem_7D38 = *(word*)((mem_782F + 2));    // $B143
    if ((mem_782F == arg1)) goto L_B189;    // $B14B
    guarded_call_c958();    // $B14E
    goto L_B189;    // $B151
L_B154:
    if ((mem_782F == arg1)) goto L_B163;    // $B159
    mem_7C88 = 1;    // $B15D
L_B163:
    guarded_call_c958();    // $B160
    mem_7916 = 1;    // $B164
    mem_7D38 = sub_F412(2, 224, 0xB356, 3, sub_F412(2, 224, 0xBB75, mem_782F, 1), 3, 0, 9);    // $B186
L_B189:
    if (mem_7D38) goto L_B19B;    // $B18C
    phi_ret_b19a = (mem_782F != arg1);    // $B194
    if (!(phi_ret_b19a)) goto L_B19A;    // $B194
    phi_ret_b19a = sub_9724();    // $B197
L_B19A:
    return phi_ret_b19a;    // $B19A
L_B19B:
    if (!(mem_7D48)) goto L_B1B4;    // $B19E
    if ((mem_782F == arg1)) goto L_B1B4;    // $B1A6
L_B1B4:
    sub_F412(2, 224, 0xAFC0);    // $B1B0
    sub_8CE8(mem_7D38);    // $B1B7
    if ((mem_782F != arg1)) goto L_B1D4;    // $B1C0
    phi_push_b1e2 = sub_8844(mem_7D42, mem_7D38, mem_7D48);    // $B1D1
    goto L_B1E2;    // $B1D1
L_B1D4:
    phi_push_b1e2 = sub_87C7(mem_7D42, mem_7D38, mem_7D48);    // $B1DE
L_B1E2:
    *(byte*)(fp - 1) = roll_percent(phi_push_b1e2);    // $B1E7
    if (sub_8CF6(*(byte*)(fp - 1), 13, 2, 0)) goto L_B1F9;    // $B1F5
    return sub_8CF6(*(byte*)(fp - 1), 13, 2, 0);    // $B1F8
L_B1F9:
    switch (mem_7D48) {    // $B1FC
        case 1: goto L_B209;    // $B1FC
        case 2: goto L_B219;    // $B1FC
        default: goto L_B22D;    // $B1FC
    }    // $B1FC
L_B209:
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) - 1);    // $B211
    goto L_B22D;    // $B212
L_B215:
    phi_val_b244 = 0;    // $B216
    goto L_B244;    // $B216
L_B219:
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - 100);    // $B223
    mem_7D44 = 100;    // $B226
    mem_7D46 = 0;    // $B22A
L_B22D:
    if ((arg1 == mem_782F)) goto L_B298;    // $B232
    mem_7D30 = 10;    // $B236
    mem_7D34 = arg1;    // $B23A
    if (*(byte*)(fp - 1)) goto L_B215;    // $B240
    phi_val_b244 = 1;    // $B243
L_B244:
    mem_7D32 = phi_val_b244;    // $B244
    sub_F412(2, 227, 0xB231);    // $B24E
    if (!(((mem_7D31 == 2) || (mem_7D31 == 3)))) goto L_B27B;    // $B25F
    switch (mem_7D48) {    // $B265
        case 1: goto L_B272;    // $B265
        case 2: goto L_B28A;    // $B265
        default: goto L_B27B;    // $B265
    }    // $B265
L_B272:
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) + 1);    // $B27A
L_B27B:
    if (!(sub_F412(2, 227, 0xB360))) goto L_B2AD;    // $B286
    return sub_F412(2, 227, 0xB360);    // $B289
L_B28A:
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + 100);    // $B294
    goto L_B27B;    // $B295
L_B298:
    if (!(*(byte*)(fp - 1))) goto L_B2A9;    // $B29B
L_B2A9:
    sub_93A3(arg1, mem_7D42, mem_7D38);    // $B2A5
    mem_7D4F = 0;    // $B2AA
L_B2AD:
    return sub_AE5E(*(byte*)(fp - 1));    // $B2B5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B2B6
// (body @ $B2BB)

word sub_B2B6(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $B2C0
    if (is_list_head(*(word*)((mem_782F + 2)))) {    // $B2CE
    local9 = 0x73F4;    // $B2D4
    local10 = 0;    // $B2D6
    while (((unsigned)local10 < (unsigned)41)) {    // $B31E
        if (is_d8ba_zero(local9)) goto L_B2FD;    // $B2DF
        if (is_field15_set(local9)) goto L_B2FD;    // $B2E7
        if ((local9 == mem_782F)) goto L_B30A;    // $B2EF
        if (!(same_d8ba(local9, mem_782F))) goto L_B30A;    // $B2FA
L_B2FD:
        goto L_B313;    // $B307
L_B30A:
L_B313:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $B313
        local10 = (local10 + 1);    // $B316
        local9 = (local9 + 25);    // $B31B
    }
    sub_9779();    // $B325
    sub_96E5();    // $B328
    draw_fmt_mode1(0xBBEA);    // $B32E
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $B33E
    if (((local11 == 1))) return sub_8C60(mem_782F, 0);    // $B343
    phi_val_b35c = sub_E1E2((local11 - 1));    // $B356
    } else {
    phi_val_b35c = mem_782F;    // $B359
    }
L_B35C:
    local9 = phi_val_b35c;    // $B35C
    if ((local9 != mem_782F)) goto L_B38C;    // $B362
    if (sub_D92F(*(word*)((local9 + 4)))) goto L_B37E;    // $B36D
    sub_899F(15);    // $B371
    return sub_8C60(mem_782F, 0);    // $B37D
L_B37E:
    if ((mem_7C81 & 15)) goto L_B3C2;    // $B383
    reset_turn_counters();    // $B386
    goto L_B3BE;    // $B389
L_B38C:
    if ((*(word*)((sub_D8A3(*(word*)((local9 + 2))) + 2)) == local9)) {    // $B398
    if ((sub_D92F(*(word*)((local9 + 2))) == 1)) {    // $B3A5
    sub_899F(16);    // $B3AA
    return sub_8C60(mem_782F, 1);    // $B3B6
    }
    }
L_B3B7:
    reset_turn_counters();    // $B3B7
    mem_7860 = local9;    // $B3BB
L_B3BE:
    mem_7C88 = 1;    // $B3BF
L_B3C2:
    sub_B047(local9);    // $B3C3
    if ((mem_782F != local9)) {    // $B3CC
    }
L_B3D2:
    guarded_call_c958();    // $B3CF
    mem_7860 = 0;    // $B3D3
    if (!(!(sub_8F17()))) return sub_9779();    // $B3D9
    mem_7C82 = (mem_7C82 | 15);    // $B3E6
    return sub_8C60(mem_782F, 1);    // $B3F1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B3F2
// (body @ $B3F7)

word sub_B3F2(word arg1) {
    if ((*(byte*)((arg1 + 16)) & 4)) {    // $B3FD
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 251);    // $B40A
    return 1;    // $B40C
    }
L_B40D:
    return 0;    // $B40E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B40F
// (body @ $B414)

word sub_B40F(word arg1, word arg2, word arg3) {
    local11 = -1;    // $B416
    sub_96E5();    // $B417
    draw_fmt_mode1(0xBC04);    // $B41D
    if (!(read_button_p0_cc69())) goto L_B4C2;    // $B424
    local9 = 0x73F4;    // $B42A
    local10 = 0;    // $B42C
    goto L_B46B;    // $B42D
L_B430:
    if (is_d8ba_zero(local9)) goto L_B456;    // $B435
    if (same_d8ba(arg1, local9)) goto L_B456;    // $B43E
    if (!(sub_8E6E(arg1, local10))) goto L_B456;    // $B447
    goto L_B460;    // $B453
L_B456:
L_B460:
    *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $B460
    local10 = (local10 + 1);    // $B463
    local9 = (local9 + 25);    // $B468
L_B46B:
    if (((unsigned)local10 < (unsigned)41)) goto L_B430;    // $B46F
    local8 = mem_785B;    // $B475
    vram_buffer_alloc(arg2, arg3, 12, 9);    // $B47A
    local7 = mem_785B;    // $B481
    mem_785B = local8;    // $B483
    sub_F412(2, 224, 0xABFD);    // $B48D
    sub_96E5();    // $B491
    draw_fmt_mode1(0xBC1B);    // $B497
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $B4A7
    sub_F412(2, 224, 0xAB6F, arg2, arg3, 4);    // $B4B2
    mem_785B = local7;    // $B4B7
L_B4C2:
    vram_buffer_free(arg2, arg3, 12, 9);    // $B4BE
    set_cursor_in_window(6, 6);    // $B4C4
    if ((local11 != 1)) goto L_B4DA;    // $B4CC
    read_button_p0(0xBC29);    // $B4D2
    return 255;    // $B4D9
L_B4DA:
    draw_fmt(0xBC2E, local11);    // $B4DE
    return local11;    // $B4E3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B4E4
// (body @ $B4E9)

word sub_B4E4(word arg1, word arg2, word arg3) {
    local11 = -1;    // $B4EB
    sub_96E5();    // $B4EC
    draw_fmt_mode1(0xBC32);    // $B4F2
    if (!(read_button_p0_cc69())) goto L_B5A6;    // $B4F9
    local9 = 0x73F4;    // $B4FF
    local10 = 0;    // $B501
    goto L_B53D;    // $B502
L_B505:
    if ((local9 == arg1)) goto L_B528;    // $B508
    if (is_d8ba_zero(local9)) goto L_B528;    // $B510
    if (!(same_d8ba(arg1, local9))) goto L_B528;    // $B519
    goto L_B532;    // $B525
L_B528:
L_B532:
    *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $B532
    local10 = (local10 + 1);    // $B535
    local9 = (local9 + 25);    // $B53A
L_B53D:
    if (((unsigned)local10 < (unsigned)41)) goto L_B505;    // $B541
    local8 = mem_785B;    // $B547
    vram_buffer_alloc(*(byte*)&arg2, *(byte*)&arg3, 12, 9);    // $B552
    local7 = mem_785B;    // $B559
    mem_785B = local8;    // $B55B
    sub_F412(2, 224, 0xABFD);    // $B565
    sub_96E5();    // $B569
    draw_fmt_mode1(0xBC4C);    // $B56F
    local11 = sub_F412(2, 224, 0xB8A5, 1);    // $B57F
    sub_F412(2, 224, 0xAB6F, *(byte*)&arg2, *(byte*)&arg3, 4);    // $B590
    mem_785B = local7;    // $B595
L_B5A6:
    vram_buffer_free(*(byte*)&arg2, *(byte*)&arg3, 12, 9);    // $B5A2
    if ((local11 != 1)) goto L_B5BE;    // $B5AA
    set_cursor_in_window(6, 5);    // $B5AF
    read_button_p0(0xBC58);    // $B5B6
    return 255;    // $B5BD
L_B5BE:
    set_cursor_in_window(6, 5);    // $B5C0
    draw_fmt(0xBC5D, local11);    // $B5C8
    return local11;    // $B5CD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B5CE
// (body @ $B5D3)

word sub_B5CE(word arg1) {
    sub_F412(2, 224, 0xB9BA, (fp - 5), &local9);    // $B5E2
    sub_F412(2, 224, 0xAB6F, *(byte*)(fp - 5), *(byte*)&local9, 4);    // $B5F6
    mem_7C90 = (*(byte*)(fp - 5) + 1);    // $B5FE
    draw_fmt(0xBCA4, (sub_E1D4(arg1) + 1));    // $B60B
    local8 = arg1->debt;    // $B612
    sub_F412(2, 224, 0xAFF0, (*(byte*)(fp - 5) + 1), (*(byte*)&local9 + 2), 5);    // $B625
    set_cursor_clamped((*(byte*)(fp - 5) + 3), (*(byte*)&local9 + 2));    // $B633
    draw_fmt(0xBCAE, draw_entity_name(local8, 2));    // $B641
    set_cursor_clamped((*(byte*)(fp - 5) + 3), (*(byte*)&local9 + 3));    // $B64F
    draw_fmt(0xBCB4, draw_entity_name(local8, 3));    // $B65D
    set_cursor_in_window(0, 5);    // $B663
    read_button_p0(0xBCBA);    // $B66A
    read_button_p0(0xBCC1);    // $B671
    do {    // $B675
        vm_syscall(7, (*(byte*)(fp - 5) + 1), (*(byte*)&local9 + 4), 10, 2, 0, 0);    // $B684
        vm_syscall(7, (*(byte*)(fp - 5) + 6), (*(byte*)&local9 + 6), 5, 2, 0, 0);    // $B697
        sub_96E5();    // $B69B
        draw_fmt_mode1(0xBCC8);    // $B6A1
        read_button_p0(0xBCDE);    // $B6A8
        read_button_p0(0xBD0E);    // $B6AF
        local11 = menu_grid_select(0xBD38, 4, 7, 23, 12, 2, 2, 1);    // $B6C2
        if ((local11 == 1)) goto L_B747;    // $B6C7
        set_cursor_in_window(1, 3);    // $B6CC
        mem_7C90 = (*(byte*)(fp - 5) + 2);    // $B6D4
        read_button_p0(*(word*)((((local11 - 1) << 1) + 0xBC61)));    // $B6E0
        *(byte*)(fp - 3) = sub_B4E4(arg1, *(byte*)(fp - 5), *(byte*)&local9);    // $B6F1
        *(byte*)&local10 = sub_B40F(arg1, *(byte*)(fp - 5), *(byte*)&local9);    // $B701
        sub_96E5();    // $B704
        read_button_p0(0xBD39);    // $B70A
    } while (!(prompt_msg_confirm()));    // $B711
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | 4);    // $B71C
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) & 252);    // $B727
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) | (local11 - 1));    // $B732
    *(byte*)((arg1 + 18)) = (*(byte*)(fp - 3) - 1);    // $B73B
    *(byte*)((arg1 + 19)) = (*(byte*)&local10 - 1);    // $B744
    return 1;    // $B746
L_B747:
    return 0;    // $B748
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank05.asm sub $B749
// (body @ $B74E)

word sub_B749(void) {
    local8 = *(word*)((mem_782F + 2));    // $B753
    if (!(is_list_head(*(word*)((mem_782F + 2))))) return sub_899F(0);    // $B759
    if (!(*(word*)(mem_782F))) return sub_899F(17);    // $B766
    sub_96E5();    // $B770
    draw_fmt_mode1(0xBD3F);    // $B776
    set_cursor_clamped(8, 24);    // $B77D
    read_button_p0(0xBD4D);    // $B784
    local10 = menu_grid_select(0xBD62, 2, 7, 24, 12, 0, 1, 1);    // $B797
    if (((local10 == 1))) return (local10 == 1);    // $B79C
    sub_F412(2, 226, 0xBB06, local10);    // $B7A8
    sub_9779();    // $B7AC
    while ((local11 != 1)) {    // $B7ED
        local9 = sub_E1E2((local11 - 1));    // $B7B9
        mem_7860 = local9;    // $B7BB
        if ((*(*(word*)((((local10 - 1) << 1) + 0xBD3B))))(local9)) {    // $B7C9
        sub_96E5();    // $B7CC
        draw_fmt_mode1_c69d(0xBD76, local11);    // $B7D3
        }
L_B7DA:
        sfx_cancel();    // $B7D7
        mem_7860 = 0;    // $B7DB
        sub_F412(2, 226, 0xBB06, local10);    // $B7E6
        sub_97A3();    // $B7EA
        sub_96E5();    // $B7ED
        draw_fmt_mode1(0xBD63);    // $B7F3
        local11 = sub_F412(2, 224, 0xB8A5, 1);    // $B803
    }
    return sub_8C60(mem_782F, 0);    // $B813
}
