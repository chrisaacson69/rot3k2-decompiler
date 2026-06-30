// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A003
// (body @ $A008)

word sub_A003(void) {
    if (!(!(sub_8F17()))) return sub_8F17();    // $A00B
    mem_7C82 = (mem_7C82 | 15);    // $A015
    return sub_8C60(mem_782F, 1);    // $A020
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A021
// (body @ $A026)

word sub_A021(void) {
    mem_7C88 = 1;    // $A027
    mem_7916 = 1;    // $A02B
    return select_one_officer(3, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 0, 10);    // $A04D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A04E
// (body @ $A053)

word sub_A04E(void) {
    local11 = call_in_bank(2, 226, 0xB35C, 1, 1, 0);    // $A061
    if (local11) {    // $A063
    sub_96E5();    // $A066
    draw_fmt_mode1_c69d(0xB91C, draw_entity_name(*(word*)(local11), 0));    // $A075
    sfx_cancel();    // $A079
    }
L_A085:
    sub_90D3(mem_782A, local11, 1);    // $A081
    return sub_8C60(mem_782F, 1);    // $A08D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A08E
// (body @ $A093)

word sub_A08E(word arg1) {
    mem_7D38 = sub_A021();    // $A096
    sub_9724();    // $A099
    if (!(mem_7D38)) return mem_7D38;    // $A09F
    sub_9779();    // $A0A3
    draw_selection_cursors();    // $A0A6
    sub_96E5();    // $A0A9
    local11 = set_cursor_clamped_cbe0(0xB942, 100, sub_F34C(*(word*)((mem_782F + 8)), 0x03E8));    // $A0C3
    guarded_call_c958();    // $A0C4
    if (((local11 == 1))) return (local11 == 1);    // $A0CB
    sub_8CE8(mem_7D38);    // $A0D2
    mem_7D30 = 3;    // $A0D7
    mem_7D34 = arg1->debt;    // $A0DD
    mem_7D44 = local11;    // $A0E1
    mem_7D46 = 0;    // $A0E5
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local11);    // $A0F1
    mem_7D32 = 0;    // $A0F3
    call_in_bank(2, 227, 0xB231);    // $A0FD
    if (((mem_7D31 == 2) || (mem_7D31 == 3))) {    // $A10E
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + local11);    // $A11A
    }
L_A11B:
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A126
    switch (mem_7D32) {    // $A12D
    case 0:
        sub_E140(0x7D7A, 0xB959);    // $A144
        sub_E157(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A154
        sub_E157(0x7D7A, 0xB973);    // $A15E
        sub_8A58();    // $A162
        phi_ret_a168 = sfx_cancel();    // $A165
L_A168:
        return phi_ret_a168;    // $A168
    case 1:
        sub_E140(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A175
        sub_E157(0x7D7A, 0xB980);    // $A17F
        sub_8A58();    // $A183
        sfx_confirm();    // $A186
        *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + local11);    // $A192
        phi_ret_a168 = *(word*)((mem_782F + 8));    // $A193
        goto L_A168;    // $A193
    case 3:
        *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + local11);    // $A19F
    default:
        phi_ret_a168 = call_in_bank(2, 227, 0xB34F);    // $A1AB
        goto L_A168;    // $A1AB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A1AE
// (body @ $A1B3)

word sub_A1AE(void) {
    local11 = call_in_bank(2, 226, 0xB35C, 2, 3, 0);    // $A1C1
    if (!(local11)) return sub_8C60(mem_782F, 1);    // $A1C3
    if (((unsigned)*(word*)((mem_782F + 8)) < (unsigned)100)) {    // $A1D7
    sub_8C60(mem_782F, 1);    // $A1DE
    return sub_899F(2);    // $A1E7
    }
L_A1E8:
    if (!(!(sub_9757(1)))) return sub_9757(1);    // $A1ED
    sub_9724();    // $A1F1
    sub_A08E(local11);    // $A1F5
    return sub_A003();    // $A1FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A1FD
// (body @ $A202)

word sub_A1FD(word arg1) {
    mem_7D38 = sub_A021();    // $A205
    sub_9724();    // $A208
    if (!(mem_7D38)) return mem_7D38;    // $A20E
    sub_8CE8(mem_7D38);    // $A215
    *(byte*)(fp - 1) = roll_percent(sub_85A1(arg1, mem_7D38));    // $A226
    sub_9779();    // $A229
    if (!(sub_8CF6(*(byte*)(fp - 1), 17, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 17, 2, 0);    // $A238
    mem_7D30 = 2;    // $A23D
    mem_7D34 = arg1->debt;    // $A243
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A251
    call_in_bank(2, 227, 0xB231);    // $A25B
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A26A
    switch (mem_7D32) {    // $A271
    case 0:
        sub_E140(0x7D7A, 0xB996);    // $A284
        sub_8A58();    // $A288
        phi_ret_a28e = sfx_cancel();    // $A28B
L_A28E:
        return phi_ret_a28e;    // $A28E
    case 1:
        sub_E140(0x7D7A, 0xB9C2);    // $A295
        sub_E157(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A2A5
        sub_E157(0x7D7A, 0xB9D5);    // $A2AF
        sub_8A58();    // $A2B3
        phi_ret_a28e = sfx_confirm();    // $A2B9
        goto L_A28E;    // $A2B9
    default:
        phi_ret_a28e = call_in_bank(2, 227, 0xB34F);    // $A2C7
        goto L_A28E;    // $A2C7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A2CA
// (body @ $A2CF)

word sub_A2CA(void) {
    local11 = call_in_bank(2, 226, 0xB35C, 3, 3, 1);    // $A2DD
    if (!(local11)) return sub_8C60(mem_782F, 1);    // $A2DF
    if ((*(byte*)((mem_782A + 7)) & 2)) {    // $A2F2
    sub_8C60(mem_782F, 1);    // $A2F9
    return sub_899F(19);    // $A303
    }
L_A304:
    if ((*(byte*)((mem_782A + 33)) != 255)) {    // $A30E
    sub_8C60(mem_782F, 1);    // $A315
    return sub_899F(20);    // $A31F
    }
L_A320:
    if (!(!(sub_9757(1)))) return sub_9757(1);    // $A325
    sub_9724();    // $A329
    sub_A1FD(local11);    // $A32D
    return sub_A003();    // $A334
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A335
// (body @ $A33A)

word sub_A335(word arg1) {
    mem_7D38 = sub_A021();    // $A33D
    sub_9724();    // $A340
    if (!(mem_7D38)) return mem_7D38;    // $A346
    sub_8CE8(mem_7D38);    // $A34D
    *(byte*)(fp - 1) = roll_percent(sub_865C(arg1, mem_7D38));    // $A35E
    sub_9779();    // $A361
    if (!(sub_8CF6(*(byte*)(fp - 1), 19, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 19, 2, 0);    // $A370
    mem_7D30 = 1;    // $A375
    mem_7D34 = arg1->debt;    // $A37B
    mem_7D3E = mem_7BF2;    // $A381
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A38F
    call_in_bank(2, 227, 0xB231);    // $A399
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A3A8
    switch (mem_7D32) {    // $A3AF
    case 0:
        sub_E140(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A3C8
        sub_E157(0x7D7A, 0xB9E5);    // $A3D2
        sub_8A58();    // $A3D6
        phi_ret_a3dc = sfx_cancel();    // $A3D9
L_A3DC:
        return phi_ret_a3dc;    // $A3DC
    case 1:
        sub_E140(0x7D7A, 0xBA05);    // $A3E3
        sub_E157(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A3F3
        sub_E157(0x7D7A, 0xBA17);    // $A3FD
        sub_8A58();    // $A401
        phi_ret_a3dc = sfx_confirm();    // $A407
        goto L_A3DC;    // $A407
    default:
        phi_ret_a3dc = call_in_bank(2, 227, 0xB34F);    // $A415
        goto L_A3DC;    // $A415
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A418
// (body @ $A41D)

word sub_A418(word arg1) {
    if (!(is_field15_set(arg1))) goto L_A427;    // $A422
    return 0;    // $A426
L_A427:
    *(byte*)&local9 = 0;    // $A428
    *(byte*)(fp - 5) = 0;    // $A42B
    goto L_A482;    // $A42F
L_A432:
    *(byte*)&local11 = get_officer_skill_244(mem_7BF2, *(byte*)(fp - 1));    // $A444
    if (!((get_officer_skill_244(mem_7BF2, *(byte*)(fp - 1)) != 255))) goto L_A47E;    // $A44B
    local10 = sub_E1E2(*(byte*)&local11);    // $A456
    if (is_d8ba_zero(local10)) goto L_A47E;    // $A45C
    if (!(same_d8ba(mem_782F, local10))) goto L_A471;    // $A467
    *(byte*)(fp - 5) = 1;    // $A46B
    goto L_A47E;    // $A46E
L_A471:
    if (!(same_d8ba(arg1, local10))) goto L_A47E;    // $A477
    *(byte*)&local9 = 1;    // $A47B
L_A47E:
L_A482:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A482
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) goto L_A432;    // $A48A
    if (!((!(*(byte*)(fp - 5)) || !(*(byte*)&local9)))) goto L_A49D;    // $A496
    phi_ret_a49e = 0;    // $A49A
    goto L_A49E;    // $A49A
L_A49D:
    phi_ret_a49e = 1;    // $A49D
L_A49E:
    return phi_ret_a49e;    // $A49E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A49F
// (body @ $A4A4)

word sub_A49F(word arg1) {
    mem_7BF2 = 0x73F4;    // $A4A7
    local10 = 0;    // $A4AB
    while (((unsigned)local10 < (unsigned)41)) {    // $A512
        if (is_d8ba_zero(mem_7BF2)) goto L_A4E9;    // $A4B6
        if (same_d8ba(mem_7BF2, arg1->debt)) goto L_A4E9;    // $A4C4
        if (is_field15_set(mem_7BF2)) goto L_A4E9;    // $A4CE
        if (same_d8ba(mem_7BF2, mem_782F)) goto L_A4E9;    // $A4DB
        if (sub_A418(arg1->debt)) goto L_A4F8;    // $A4E6
L_A4E9:
        goto L_A503;    // $A4F5
L_A4F8:
L_A503:
        *(byte*)((mem_7BF2 + 17)) = (*(byte*)((mem_7BF2 + 17)) | 64);    // $A503
        local10 = (local10 + 1);    // $A506
        mem_7BF2 = (mem_7BF2 + 25);    // $A50D
    }
    call_in_bank(2, 224, 0xBC2D);    // $A520
    sub_96E5();    // $A524
    draw_fmt_mode1(0xBA39);    // $A52A
    local11 = select_province_on_map(1);    // $A53A
    if (((local11 == 1))) return 0;    // $A53F
    local11 = (local11 - 1);    // $A546
    mem_7BF2 = sub_E1E2(local11);    // $A54C
    return 1;    // $A550
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A551
// (body @ $A556)

word sub_A551(void) {
    sub_8F3A();    // $A556
    if ((*(byte*)((mem_782A + 30)) != 255)) {    // $A563
    sub_96E5();    // $A566
    draw_fmt(0xBA50, (*(byte*)((mem_782A + 31)) + 1), draw_entity_name(*(word*)(((*(byte*)((mem_782A + 30)) * 34) + 0x71D4)), 0));    // $A589
    if (!(read_button_p0_cc69())) return read_button_p0_cc69();    // $A590
    *(byte*)((mem_782A + 30)) = 255;    // $A59D
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) & 247);    // $A5A9
    }
L_A5AA:
    *(word*)(fp - 3) = call_in_bank(2, 226, 0xB35C, 4, 1, 0);    // $A5B8
    if (!(!(sub_9757(1)))) return sub_9757(1);    // $A5BF
    if (!(*(word*)(fp - 3))) goto L_A5D1;    // $A5C5
    if (sub_A49F(*(word*)(fp - 3))) goto L_A5DA;    // $A5CE
L_A5D1:
    return sub_8C60(mem_782F, 1);    // $A5D9
L_A5DA:
    sub_9724();    // $A5DA
    sub_A335(*(word*)(fp - 3));    // $A5DF
    return sub_A003();    // $A5E6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A5E7
// (body @ $A5EC)

word sub_A5E7(word arg1) {
    mem_7D38 = sub_A021();    // $A5EF
    sub_9724();    // $A5F2
    if (!(mem_7D38)) return mem_7D38;    // $A5F8
    sub_8CE8(mem_7D38);    // $A5FF
    *(byte*)(fp - 1) = roll_percent(sub_8693(arg1, mem_7D38));    // $A610
    sub_9779();    // $A613
    if (!(sub_8CF6(*(byte*)(fp - 1), 21, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 21, 2, 0);    // $A622
    mem_7D30 = 0;    // $A627
    mem_7D34 = arg1->debt;    // $A62D
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A63B
    call_in_bank(2, 227, 0xB231);    // $A645
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A654
    switch (mem_7D32) {    // $A65B
    case 0:
        sub_E140(0x7D7A, 0xBA98);    // $A66E
        sub_8A58();    // $A672
        phi_ret_a678 = sfx_cancel();    // $A675
L_A678:
        return phi_ret_a678;    // $A678
    case 1:
        sub_E140(0x7D7A, 0xBABE);    // $A67F
        sub_E157(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $A68F
        sub_E157(0x7D7A, 0xBAD0);    // $A699
        sub_8A58();    // $A69D
        phi_ret_a678 = sfx_confirm();    // $A6A3
        goto L_A678;    // $A6A3
    default:
        phi_ret_a678 = call_in_bank(2, 227, 0xB34F);    // $A6B1
        goto L_A678;    // $A6B1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A6B4
// (body @ $A6B9)

word sub_A6B4(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A6BE
    local11 = call_in_bank(2, 226, 0xB35C, 5, 2, 0);    // $A6D0
    if (!(local11)) return sub_8C60(mem_782F, 1);    // $A6D2
    sub_9724();    // $A6DE
    sub_A5E7(local11);    // $A6E2
    return sub_A003();    // $A6E9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A6EA
// (body @ $A6EF)

word sub_A6EA(void) {
    *(byte*)&local11 = ((unsigned)(mem_782E & 240) >> 4);    // $A6F8
    *(byte*)(fp - 1) = (mem_782E & 15);    // $A700
    switch (*(byte*)&local11) {    // $A706
    case 5:
        *(byte*)(fp - 3) = 0;    // $A718
        if (!((*(byte*)(fp - 1) != 3))) goto L_A75F;    // $A720
        if (is_list_head(*(word*)((mem_782F + 2)))) goto L_A75F;    // $A72D
        return sub_899F(0);    // $A735
    case 6:
        *(byte*)(fp - 3) = 1;    // $A737
        if (is_list_head(*(word*)((mem_782F + 2)))) goto L_A75F;    // $A744
        return sub_899F(0);    // $A74C
    case 8:
        return sub_B758();    // $A750
    default:
        phi_ret_a75e = ((*(byte*)&local11 & 12) == 12);    // $A758
        if (phi_ret_a75e) {    // $A758
        phi_ret_a75e = sub_B83F();    // $A75B
        }
L_A75E:
        return phi_ret_a75e;    // $A75E
L_A75F:
        return (*(*(word*)((((*(byte*)(fp - 3) * 10) + (*(byte*)(fp - 1) << 1)) + 0xBAE9))))();    // $A771
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A772
// (body @ $A777)

word sub_A772(word arg1) {
    mem_7C88 = 1;    // $A778
    mem_7916 = 1;    // $A77C
    return select_one_officer(*(byte*)&arg1, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 0, 11);    // $A7A1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A7A2
// (body @ $A7A7)

word sub_A7A2(word arg1) {
    local9 = 0x73F4;    // $A7AA
    local10 = 0;    // $A7AC
    while (((unsigned)local10 < (unsigned)41)) {    // $A7E1
        if (sub_8EBA(local9)) {    // $A7B5
        if (is_d8ba_zero(local9)) goto L_A7CC;    // $A7BD
        } else {
        }
L_A7D6:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) & 191);    // $A7D6
        local10 = (local10 + 1);    // $A7D9
        local9 = (local9 + 25);    // $A7DE
    }
    sub_9779();    // $A7E8
    sub_96E5();    // $A7EB
    draw_fmt_mode1(arg1);    // $A7EF
    local11 = select_province_on_map(1);    // $A7FF
    if (((local11 == 1))) return 0;    // $A804
    mem_7D34 = sub_E1E2((local11 - 1));    // $A810
    return 1;    // $A814
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A815
// (body @ $A81A)

word sub_A815(void) {
    *(byte*)(fp - 1) = roll_percent(sub_8433(sub_D8BA(mem_7D34), mem_7D42, mem_7D38));    // $A831
    sub_8CE8(mem_7D38);    // $A837
    if (!(sub_8CF6(*(byte*)(fp - 1), 23, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 23, 2, 0);    // $A847
    mem_7D30 = 11;    // $A84C
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A85A
    call_in_bank(2, 227, 0xB231);    // $A864
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A873
    switch (mem_7D32) {    // $A87A
    case 0:
        sub_E140(0x7D7A, 0xBB32);    // $A88D
        sub_E157(0x7D7A, draw_entity_name(*(word*)(sub_D8A3(mem_7D42)), 0));    // $A8A3
        sub_E157(0x7D7A, 0xBB3C);    // $A8AD
        sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $A8BD
        sub_8A58();    // $A8C1
        phi_ret_a8c7 = sfx_cancel();    // $A8C4
L_A8C7:
        return phi_ret_a8c7;    // $A8C7
    case 1:
        sub_E140(0x7D7A, 0xBB54);    // $A8CE
        sub_8A58();    // $A8D2
        phi_ret_a8c7 = sfx_confirm();    // $A8D8
        goto L_A8C7;    // $A8D8
    default:
        phi_ret_a8c7 = call_in_bank(2, 227, 0xB34F);    // $A8E6
        goto L_A8C7;    // $A8E6
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A8E9
// (body @ $A8EE)

word sub_A8E9(void) {
    *(byte*)(fp - 1) = call_in_bank(2, 224, 0xBB75, mem_7D34, 5);    // $A8FD
    if (call_in_bank(2, 224, 0xBB75, mem_7D34, 5)) goto L_A90B;    // $A900
    sub_899F(23);    // $A905
    return 0;    // $A90A
L_A90B:
    reset_turn_counters();    // $A90B
    mem_7C88 = 1;    // $A90F
    mem_7916 = -128;    // $A914
    mem_7D42 = select_one_officer(0, *(byte*)(fp - 1), 0, 0, 12);    // $A92A
    sub_9724();    // $A92D
    if (mem_7D42) {    // $A933
    mem_7D38 = sub_A772(1);    // $A93B
    sub_9724();    // $A93E
    if (mem_7D38) {    // $A944
    sub_9779();    // $A947
    }
    }
L_A94D:
    sub_A815();    // $A94A
    return 1;    // $A94E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A94F
// (body @ $A954)

word sub_A94F(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $A959
    if (!(sub_A7A2(mem_BB16))) return sub_8C60(mem_782F, 1);    // $A964
    sub_A8E9();    // $A970
    return sub_A003();    // $A976
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $A977
// (body @ $A97C)

word sub_A977(void) {
    *(byte*)(fp - 1) = roll_percent(sub_84A8(sub_D8BA(mem_7D34), mem_7D42, mem_7D38));    // $A993
    sub_8CE8(mem_7D38);    // $A999
    if (!(sub_8CF6(*(byte*)(fp - 1), 25, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 25, 2, 0);    // $A9A9
    mem_7D30 = 9;    // $A9AE
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $A9BC
    call_in_bank(2, 227, 0xB231);    // $A9C6
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $A9D5
    switch (mem_7D32) {    // $A9DC
    case 0:
        sub_E140(0x7D7A, 0xBB7B);    // $A9EF
        sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $A9FF
        sub_E157(0x7D7A, 0xBB86);    // $AA09
        sub_8A58();    // $AA0D
        return sfx_cancel();    // $AA13
    case 1:
        sub_E140(0x7D7A, draw_entity_name(mem_7D42, 0));    // $AA20
        sub_E157(0x7D7A, 0xBB9F);    // $AA2A
        sub_8A58();    // $AA2E
        return sfx_confirm();    // $AA34
    default:
        return call_in_bank(2, 227, 0xB34F);    // $AA40
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AA41
// (body @ $AA46)

word sub_AA41(void) {
    *(byte*)(fp - 1) = call_in_bank(2, 224, 0xBB75, mem_7D34, 5);    // $AA55
    if (call_in_bank(2, 224, 0xBB75, mem_7D34, 5)) goto L_AA63;    // $AA58
    sub_899F(23);    // $AA5D
    return 0;    // $AA62
L_AA63:
    reset_turn_counters();    // $AA63
    mem_7C88 = 1;    // $AA67
    mem_7916 = -128;    // $AA6C
    mem_7D42 = select_one_officer(0, *(byte*)(fp - 1), 0, 0, 14);    // $AA82
    sub_9724();    // $AA85
    if (mem_7D42) {    // $AA8B
    mem_7D38 = sub_A772(3);    // $AA93
    sub_9724();    // $AA96
    if (mem_7D38) {    // $AA9C
    sub_9779();    // $AA9F
    }
    }
L_AAA5:
    sub_A977();    // $AAA2
    return 1;    // $AAA6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AAA7
// (body @ $AAAC)

word sub_AAA7(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $AAB1
    if (!(sub_A7A2(mem_BB16))) return sub_8C60(mem_782F, 1);    // $AABC
    sub_AA41();    // $AAC8
    return sub_A003();    // $AACE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AACF
// (body @ $AAD4)

word sub_AACF(void) {
    *(byte*)(fp - 1) = roll_percent(sub_850B(sub_D8BA(mem_7D34), mem_7D42, mem_7D38));    // $AAEB
    sub_8CE8(mem_7D38);    // $AAF1
    if (!(sub_8CF6(*(byte*)(fp - 1), 27, 2, 0))) return sub_8CF6(*(byte*)(fp - 1), 27, 2, 0);    // $AB01
    mem_7D30 = 7;    // $AB06
    mem_7D32 = (*(byte*)(fp - 1) ? 0 : 1);    // $AB14
    call_in_bank(2, 227, 0xB231);    // $AB1E
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $AB2D
    switch (mem_7D32) {    // $AB34
    case 0:
        sub_E140(0x7D7A, 0xBBC1);    // $AB47
        sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $AB57
        sub_E157(0x7D7A, 0xBBCC);    // $AB61
        sub_8A58();    // $AB65
        return sfx_cancel();    // $AB6B
    case 1:
        sub_E140(0x7D7A, 0xBBE1);    // $AB72
        sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $AB82
        sub_E157(0x7D7A, 0xBBEB);    // $AB8C
        sub_8A58();    // $AB90
        return sfx_confirm();    // $AB96
    default:
        return call_in_bank(2, 227, 0xB34F);    // $ABA2
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ABA3
// (body @ $ABA8)

word sub_ABA3(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $ABAD
    local9 = 0x73F4;    // $ABB4
    local10 = 0;    // $ABB6
    while (((unsigned)local10 < (unsigned)41)) {    // $ABF6
        if (!(sub_8EBA(local9))) goto L_ABD5;    // $ABBF
        if (is_list_head(*(word*)((local9 + 2)))) goto L_ABD5;    // $ABCA
        if (is_d8ba_zero(local9)) {    // $ABD2
L_ABD5:
        } else {
        }
L_ABEB:
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $ABEB
        local10 = (local10 + 1);    // $ABEE
        local9 = (local9 + 25);    // $ABF3
    }
    sub_9779();    // $ABFD
    sub_96E5();    // $AC00
L_AC0A:
    draw_fmt_mode1(0xBBFB);    // $AC06
    local11 = select_province_on_map(1);    // $AC16
    if (((local11 == 1))) return sub_8C60(mem_782F, 0);    // $AC1B
    mem_7D34 = sub_E1E2((local11 - 1));    // $AC2E
    mem_7D42 = *(word*)((mem_7D34 + 2));    // $AC36
    find_free_popup_pos((fp - 7), &local8);    // $AC48
    open_window(*(byte*)(fp - 7), *(byte*)&local8, 4);    // $AC5C
    draw_face_or_icon((*(byte*)(fp - 7) + 3), (*(byte*)&local8 + 2), get_entity_namefield_word(mem_7D42, 1));    // $AC7A
    find_free_popup_pos((fp - 7), &local8);    // $AC8D
    open_window(*(byte*)(fp - 7), *(byte*)&local8, 4);    // $ACA1
    draw_fmt(0xBC1F, draw_entity_name(mem_7D42, 1));    // $ACB1
    if (!(read_button_p0_cc69())) goto L_ACDB;    // $ACB8
    sub_97A3();    // $ACBB
    reset_turn_counters();    // $ACBE
    mem_7D38 = sub_A772(3);    // $ACC6
    if (mem_7D38) goto L_ACE1;    // $ACCC
    sub_9724();    // $ACCF
    return sub_8C60(mem_782F, 1);    // $ACDA
L_ACDB:
    sub_97A3();    // $ACDB
    goto L_AC0A;    // $ACDE
L_ACE1:
    end_fullscreen();    // $ACE8
    sub_AACF();    // $ACEC
    return sub_A003();    // $ACF2
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ACF3
// (body @ $ACF8)

word sub_ACF3(word arg1, word arg2) {
    switch (mem_7D32) {    // $ACFB
    case 0:
        sub_E140(0x7D7A, (*(byte*)&arg2 ? 0xBC27 : 0xBC53));    // $AD1B
        sub_8A58();    // $AD1F
        phi_ret_ad25 = sfx_cancel();    // $AD22
L_AD25:
        return phi_ret_ad25;    // $AD25
    case 1:
        sub_E140(0x7D7A, (*(byte*)&arg2 ? 0xBC79 : 0xBCA6));    // $AD39
        sub_8A58();    // $AD3D
        phi_ret_ad25 = sfx_confirm();    // $AD43
        goto L_AD25;    // $AD43
    default:
        phi_ret_ad25 = call_in_bank(2, 227, 0xB34F);    // $AD51
        goto L_AD25;    // $AD51
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AD54
// (body @ $AD59)

word sub_AD54(word arg1) {
    switch (mem_7D32) {    // $AD5C
    case 0:
        sub_E140(0x7D7A, 0xBCD5);    // $AD6F
        sub_E157(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $AD7F
        sub_E157(0x7D7A, 0xBCDF);    // $AD89
        sub_8A58();    // $AD8D
        sfx_cancel();    // $AD90
        return 1;    // $AD94
    case 1:
        sub_E140(0x7D7A, draw_entity_name(*(word*)(arg1), 0));    // $ADA1
        sub_E157(0x7D7A, 0xBCF7);    // $ADAB
        sub_8A58();    // $ADAF
        sfx_confirm();    // $ADB2
        return 0;    // $ADB6
    default:
        call_in_bank(2, 227, 0xB34F);    // $ADBE
        return 0;    // $ADC3
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ADC4
// (body @ $ADC9)

word sub_ADC4(word arg1) {
    mem_7923 = *(word*)(arg1);    // $ADCB
    mem_7916 = 1;    // $ADCF
    return select_one_officer(1, call_in_bank(2, 224, 0xBB75, mem_782F, 1), 3, 3, 255);    // $ADF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $ADF4
// (body @ $ADF9)

word sub_ADF4(word arg1, word arg2) {
    mem_7C88 = 1;    // $ADFA
    local11 = sub_ADC4(arg1);    // $AE02
    sub_9724();    // $AE03
    if (!(local11)) return local11;    // $AE07
    sub_8CE8(local11);    // $AE0C
    mem_7C88 = 1;    // $AE11
    local10 = sub_ADC4(arg2);    // $AE19
    sub_9724();    // $AE1A
    if (local10) goto L_AE2C;    // $AE1E
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) & 254);    // $AE2A
    return *(byte*)((local11 + 2));    // $AE2B
L_AE2C:
    sub_9779();    // $AE2C
    sub_8CE8(local10);    // $AE30
    *(byte*)(fp - 5) = roll_percent(sub_855C(arg1, local11));    // $AE3F
    *(byte*)&local9 = roll_percent(sub_855C(arg2, local10));    // $AE4D
    if ((!(*(byte*)(fp - 5)) || !(*(byte*)&local9))) {    // $AE5D
    phi_push_ae65 = 0;    // $AE61
    } else {
    phi_push_ae65 = 1;    // $AE64
    }
L_AE65:
    if (!(sub_8CF6(phi_push_ae65, 29, 2, 0))) return sub_8CF6(phi_push_ae65, 29, 2, 0);    // $AE6A
    mem_7D30 = 6;    // $AE6F
    mem_7D32 = (*(byte*)(fp - 5) ? 0 : 1);    // $AE7D
    mem_7D38 = local11;    // $AE81
    mem_7D34 = arg1->debt;    // $AE87
    mem_7D40 = arg2;    // $AE8B
    call_in_bank(2, 227, 0xB231);    // $AE95
    if (call_in_bank(2, 227, 0xB360)) {    // $AEA4
    } else {
    }
L_AEB0:
    *(byte*)(fp - 5) = sub_AD54(arg1);    // $AEB0
    if (!(!(sub_8E59()))) return sub_8E59();    // $AEB6
    mem_7D32 = (*(byte*)&local9 ? 0 : 1);    // $AEC5
    mem_7D38 = local10;    // $AEC9
    mem_7D34 = arg2->debt;    // $AECF
    mem_7D40 = arg1;    // $AED3
    call_in_bank(2, 227, 0xB231);    // $AEDD
    phi_ret_aef8 = call_in_bank(2, 227, 0xB360);    // $AEEC
    if (phi_ret_aef8) goto L_AEF8;    // $AEEC
    phi_ret_aef8 = sub_ACF3(arg2, *(byte*)(fp - 5));    // $AEF4
L_AEF8:
    return phi_ret_aef8;    // $AEF8
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AEF9
// (body @ $AEFE)

word sub_AEF9(void) {
    if ((!(((unsigned)sub_83E8() >= (unsigned)2)))) return sub_899F(1);    // $AF03
    if (!(call_in_bank(2, 226, 0xB475, 7, 0, 1, 2))) return sub_8C60(mem_782F, 1);    // $AF1B
    *(byte*)&local11 = 0;    // $AF28
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)16)) {    // $AF5F
        if (!(*(byte*)((*(byte*)(fp - 1) + 0x7926)))) goto L_AF5B;    // $AF37
        if (*(byte*)&local11) {    // $AF3D
        local9 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7BBF));    // $AF49
        } else {
        *(byte*)&local11 = 1;    // $AF4E
        local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7BBF));    // $AF5A
L_AF5B:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AF5F
    }
        }
L_AF6B:
    sub_9724();    // $AF6B
    sub_ADF4(local10, local9);    // $AF70
    return sub_A003();    // $AF77
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AF78
// (body @ $AF7D)

word sub_AF78(word arg1) {
    *(byte*)&local8 = sub_E1C6(mem_782A);    // $AF84
    call_in_bank(2, 224, 0xBB75, mem_7D34, (*(byte*)&arg1 ? 2 : 5));    // $AF9D
    *(byte*)(fp - 7) = 0;    // $AFA2
    local11 = 0x7A0F;    // $AFA8
    local10 = 0x7A0F;    // $AFA9
    while (*(word*)(local11)) {    // $AFDB
        if ((!((*(byte*)&arg1 == 1)) || (*(byte*)((local9 + 2)) & 2))) {    // $AFBA
        if ((*(byte*)((local9 + 10)) == *(byte*)&local8)) {    // $AFC6
        local10 = (local10 + 2);    // $AFCB
        *(word*)((local10 + -2)) = local9;    // $AFD0
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $AFD5
        }
        }
L_AFD8:
        local11 = (local11 + 2);    // $AFDA
        local9 = *(word*)(local11);    // $AFDD
    }
    *(word*)(((*(byte*)(fp - 7) << 1) + 0x7A0F)) = 0;    // $AFEB
    return *(byte*)(fp - 7);    // $AFEF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $AFF0
// (body @ $AFF5)

word sub_AFF0(void) {
    reset_turn_counters();    // $AFF5
    *(byte*)(fp - 3) = sub_AF78(1);    // $AFFD
    mem_7C88 = 1;    // $B001
    mem_7916 = -128;    // $B006
    local11 = select_one_officer(0, *(byte*)(fp - 3), 0, 0, 15);    // $B01C
    sub_9724();    // $B01D
    sub_8C60(mem_782F, 1);    // $B024
    if (local11) {    // $B029
    sub_8CE8(local11);    // $B02D
    *(byte*)((local11 + 7)) = *(byte*)((local11 + 10));    // $B037
    *(byte*)((local11 + 9)) = *(byte*)((local11 + 11));    // $B03E
    clear_officer_post(local11);    // $B047
    relink_town_record(mem_7D34, local11);    // $B056
    relink_officer(mem_782F, local11);    // $B065
    *(byte*)((local11 + 8)) = 100;    // $B06E
    sub_96E5();    // $B06F
    draw_fmt_mode1_c69d(0xBD1B, draw_entity_name(local11, 0));    // $B07C
    }
L_B083:
    sfx_confirm();    // $B080
    return 1;    // $B084
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B085
// (body @ $B08A)

word sub_B085(void) {
    mem_7D34 = 0x73F4;    // $B08D
    local10 = 0;    // $B091
    while (((unsigned)local10 < (unsigned)41)) {    // $B0C6
        if (sub_AF78(1)) goto L_B0AC;    // $B09A
        goto L_B0B7;    // $B0A9
L_B0AC:
L_B0B7:
        *(byte*)((mem_7D34 + 17)) = (*(byte*)((mem_7D34 + 17)) | 64);    // $B0B7
        local10 = (local10 + 1);    // $B0BA
        mem_7D34 = (mem_7D34 + 25);    // $B0C1
    }
    sub_9779();    // $B0CD
    sub_96E5();    // $B0D0
    draw_fmt_mode1(mem_BAFE);    // $B0D6
    local11 = select_province_on_map(1);    // $B0E6
    if (((local11 == 1))) return (local11 == 1);    // $B0EB
    mem_7D34 = sub_E1E2((local11 - 1));    // $B0F6
    return sub_AFF0();    // $B0FC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B0FD
// (body @ $B102)

word sub_B0FD(void) {
    sub_8CE8(mem_7D38);    // $B105
    mem_7D30 = 8;    // $B10A
    mem_7D32 = !(((*(byte*)((mem_7D42 + 2)) & 2) && (*(byte*)((mem_7D42 + 10)) == sub_E1C6(mem_782A))));    // $B12E
    call_in_bank(2, 227, 0xB231);    // $B138
    if (!(!(call_in_bank(2, 227, 0xB360)))) return call_in_bank(2, 227, 0xB360);    // $B147
    switch (mem_7D32) {    // $B14E
    case 0:
        sub_E140(0x7D7A, 0xBD2D);    // $B161
        sub_8A58();    // $B165
        phi_ret_b16b = sfx_cancel();    // $B168
L_B16B:
        return phi_ret_b16b;    // $B16B
    case 1:
        sub_E140(0x7D7A, 0xBD56);    // $B172
        sub_E157(0x7D7A, draw_entity_name(mem_7D42, 0));    // $B182
        sub_E157(0x7D7A, 0xBD67);    // $B18C
        sub_8A58();    // $B190
        sfx_confirm();    // $B193
        *(byte*)((mem_7D42 + 2)) = (*(byte*)((mem_7D42 + 2)) & 253);    // $B1A1
        phi_ret_b16b = *(byte*)((mem_7D42 + 2));    // $B1A2
        goto L_B16B;    // $B1A2
    default:
        phi_ret_b16b = call_in_bank(2, 227, 0xB34F);    // $B1B0
        goto L_B16B;    // $B1B0
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B1B3
// (body @ $B1B8)

word sub_B1B3(word arg1) {
    reset_turn_counters();    // $B1B8
    mem_7C88 = 1;    // $B1BC
    mem_7916 = -128;    // $B1C1
    mem_7D42 = select_one_officer(0, *(byte*)&arg1, 0, 0, 16);    // $B1D8
    sub_9724();    // $B1DB
    if (!(mem_7D42)) return mem_7D42;    // $B1E1
    mem_7D38 = sub_A772(0);    // $B1EA
    sub_9724();    // $B1ED
    if (!(mem_7D38)) return mem_7D38;    // $B1F3
    sub_9779();    // $B1F7
    return sub_B0FD();    // $B1FD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B1FE
// (body @ $B203)

word sub_B1FE(void) {
    if (!(!(sub_9757(0)))) return sub_9757(0);    // $B208
    mem_7D34 = 0x73F4;    // $B20F
    local10 = 0;    // $B213
    while (((unsigned)local10 < (unsigned)41)) {    // $B252
        if (!(sub_8EBA(mem_7D34))) goto L_B229;    // $B21E
        if (sub_AF78(0)) goto L_B238;    // $B226
L_B229:
        goto L_B243;    // $B235
L_B238:
L_B243:
        *(byte*)((mem_7D34 + 17)) = (*(byte*)((mem_7D34 + 17)) | 64);    // $B243
        local10 = (local10 + 1);    // $B246
        mem_7D34 = (mem_7D34 + 25);    // $B24D
    }
    sub_9779();    // $B259
    sub_96E5();    // $B25C
    draw_fmt_mode1(mem_BAFE);    // $B262
    local11 = select_province_on_map(1);    // $B272
    if (((local11 == 1))) return (local11 == 1);    // $B277
    mem_7D34 = sub_E1E2((local11 - 1));    // $B282
    *(byte*)(fp - 5) = sub_AF78(0);    // $B28A
    return sub_B1B3(*(byte*)(fp - 5));    // $B295
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B296
// (body @ $B29B)

word sub_B296(void) {
    call_in_bank(2, 224, 0xBB75, mem_782F, 5);    // $B2A6
    *(byte*)(fp - 5) = 0;    // $B2AB
    local11 = 0x7A0F;    // $B2B1
    local10 = 0x7A0F;    // $B2B2
    while (*(word*)(local11)) {    // $B2D3
        if ((*(byte*)((*(word*)(local11) + 8)) == 100)) {    // $B2BD
        local10 = (local10 + 2);    // $B2C2
        *(word*)((local10 + -2)) = *(word*)(local11);    // $B2C8
        *(byte*)(fp - 5) = (*(byte*)(fp - 5) + 1);    // $B2CD
        }
L_B2D0:
        local11 = (local11 + 2);    // $B2D2
    }
    *(word*)(local10) = 0;    // $B2DA
    return *(byte*)(fp - 5);    // $B2DE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B2DF
// (body @ $B2E4)

word sub_B2DF(void) {
    if (!(sub_83E8())) goto L_B2F3;    // $B2E7
    *(byte*)(fp - 3) = sub_B296();    // $B2ED
    if (sub_B296()) goto L_B2FA;    // $B2F0
L_B2F3:
    sub_899F(1);    // $B2F4
    return 0;    // $B2F9
L_B2FA:
    reset_turn_counters();    // $B2FA
    mem_7C88 = 1;    // $B2FE
    mem_7916 = -128;    // $B303
    local11 = select_one_officer(4, *(byte*)(fp - 3), 3, 0, 17);    // $B31A
    if (!(!(sub_973C(local11)))) return 1;    // $B320
    sub_96E5();    // $B325
    draw_fmt_mode1(0xBD79);    // $B32B
    if (!(read_button_p0_cc69())) return 1;    // $B332
    unlink_record(mem_782F, local11);    // $B342
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) & 247);    // $B34F
    *(byte*)((local11 + 3)) = (*(byte*)((local11 + 3)) & 15);    // $B357
    if ((*(word*)((mem_782A + 4)) == local11)) {    // $B35F
    *(word*)((mem_782A + 4)) = 0;    // $B368
    }
L_B369:
    sub_96E5();    // $B369
    if ((*(byte*)((local11 + 2)) & 2)) {    // $B371
    draw_fmt(0xBD8C, draw_entity_name(local11, 0));    // $B37E
    sfx_confirm();    // $B382
    read_button_p0(0xBDA4);    // $B388
    sfx_confirm();    // $B38C
    dismiss_officer(mem_7D34, local11);    // $B39A
    } else {
    *(byte*)((local11 + 10)) = *(byte*)((local11 + 7));    // $B3A7
    *(byte*)((local11 + 11)) = *(byte*)((local11 + 9));    // $B3AE
    append_officer_to_pool(mem_7D34, local11);    // $B3BA
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) | 2);    // $B3C5
    draw_fmt_mode1(0xBDCA);    // $B3C9
    }
L_B3D0:
    sfx_cancel();    // $B3CD
    return 1;    // $B3D1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B3D2
// (body @ $B3D7)

word sub_B3D2(void) {
    phi_ret_b3e4 = sub_A7A2(0xBDD6);    // $B3DE
    if (phi_ret_b3e4) {    // $B3DE
    phi_ret_b3e4 = sub_B2DF();    // $B3E1
    }
L_B3E4:
    return phi_ret_b3e4;    // $B3E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B3E5
// (body @ $B3EA)

word sub_B3E5(void) {
    sub_96E5();    // $B3EA
    draw_fmt_mode1(0xBDE8);    // $B3F0
    set_cursor_clamped(8, 24);    // $B3F7
    read_button_p0(0xBDF6);    // $B3FE
    local11 = menu_grid_select(0xBE13, 3, 7, 24, 8, 1, 2, 1);    // $B411
    if ((local11 != 1)) {    // $B416
    }
L_B422:
    (*(*(word*)((((local11 - 1) << 1) + 0xBDE2))))();    // $B421
    return sub_A003();    // $B425
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B426
// (body @ $B42B)

word sub_B426(word arg1) {
    *(word*)(fp - 5) = (fp - 3);    // $B42E
    if (((unsigned)*(byte*)&arg1 > (unsigned)9)) {    // $B435
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $B43B
    *(byte*)((*(word*)(fp - 5) - 1)) = (((unsigned)*(byte*)&arg1 / (unsigned)10) + 48);    // $B446
    }
L_B447:
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $B44A
    *(byte*)((*(word*)(fp - 5) - 1)) = (((unsigned)*(byte*)&arg1 % (unsigned)10) + 48);    // $B455
    *(byte*)(*(word*)(fp - 5)) = 0;    // $B459
    return sub_E157(0x7D7A, (fp - 3));    // $B465
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B466
// (body @ $B46B)

word sub_B466(word arg1) {
    local11 = sub_D8F0(mem_782F);    // $B472
    *(byte*)(arg1) = 0;    // $B475
    phi_val_b4d2 = 0x7BE1;    // $B479
    while (*(word*)(local9)) {    // $B4D2
        if (!(sub_8EBA(local8))) goto L_B4D0;    // $B481
        local10 = ((unsigned)sub_D8F0(local8) >> 1);    // $B48B
        if (((unsigned)local10 > (unsigned)*(word*)((local8 + 10)))) {    // $B494
        } else {
        if (!(((unsigned)local10 > (unsigned)local11))) goto L_B4A5;    // $B49E
        goto L_B4C6;    // $B4A2
L_B4A5:
        if (!(((unsigned)local10 < (unsigned)((unsigned)local11 / (unsigned)6)))) goto L_B4B3;    // $B4AC
        goto L_B4C6;    // $B4B0
L_B4B3:
        }
L_B4C6:
        *(byte*)(arg1) = (((unsigned)sub_D92F(*(word*)((local8 + 2))) >= (unsigned)20) ? 3 : 4);    // $B4C6
        if ((!((*(byte*)(arg1) == 4)))) return local8;    // $B4CB
        phi_val_b4d2 = (local9 + 2);    // $B4D1
        local9 = phi_val_b4d2;    // $B4D2
        local8 = *(word*)(local9);    // $B4D5
    }
    return 0;    // $B4DA
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B4DB
// (body @ $B4E0)

word sub_B4DB(void) {
L_B4E0:
    local11 = sub_D7C5(16);    // $B4F1
    if (!((sub_D7C5(16) != ((unsigned)(mem_782A - 0x71D4) / (unsigned)34)))) goto L_B4E0;    // $B4F4
    local10 = ((local11 * 34) + 0x71D4);    // $B4FF
    if (*(word*)(local10)) goto L_B50A;    // $B502
    return 0;    // $B506
    goto L_B4E0;    // $B507
L_B50A:
    if (*(word*)((local10 + 4))) goto L_B530;    // $B50D
    sub_E157(0x7D7A, 0xBE14);    // $B516
    phi_b55e_0 = 0xBE16;    // $B52D
    sub_E157(0x7D7A, draw_entity_name(*(word*)(local10), 0));    // $B526
    goto L_B55E;    // $B52D
L_B530:
    sub_E157(0x7D7A, draw_entity_name(*(word*)((local10 + 4)), 0));    // $B53D
    sub_E157(0x7D7A, 0xBE42);    // $B547
    phi_b55e_0 = 0xBE59;    // $B55B
L_B55E:
    sub_E157(0x7D7A, draw_entity_name(*(word*)(local10), 0));    // $B557
    sub_E157(0x7D7A, phi_b55e_0);    // $B561
    return 1;    // $B566
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B567
// (body @ $B56C)

word sub_B567(void) {
    sub_8A21((wait_for_button_x6_d183(14) + 12));    // $B573
    return 1;    // $B578
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B579
// (body @ $B57E)

word sub_B579(void) {
    *(byte*)(fp - 1) = 0;    // $B57F
    *(word*)(fp - 5) = 0x7A0F;    // $B585
    phi_val_b5d4 = (mem_782A + 2);    // $B58B
    goto L_B5D4;    // $B58B
L_B58E:
    if (is_field15_set(*(word*)(fp - 3))) goto L_B5D2;    // $B594
    phi_val_b5ca = (*(word*)(fp - 3) + 2);    // $B59A
    goto L_B5CA;    // $B59A
L_B59D:
    if (is_list_head(*(word*)(fp - 7))) goto L_B5C8;    // $B5A3
    if (call_in_bank(2, 240, 0xB1C4, *(word*)(fp - 7))) {    // $B5B3
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 2);    // $B5B9
    *(word*)((*(word*)(fp - 5) + -2)) = *(word*)(fp - 7);    // $B5C0
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B5C5
    }
L_B5C8:
    phi_val_b5ca = *(word*)(fp - 7);    // $B5C8
L_B5CA:
    *(word*)(fp - 7) = *(word*)(phi_val_b5ca);    // $B5CB
    if (*(word*)(fp - 7)) goto L_B59D;    // $B5CF
L_B5D2:
    phi_val_b5d4 = *(word*)(fp - 3);    // $B5D2
L_B5D4:
    *(word*)(fp - 3) = *(word*)(phi_val_b5d4);    // $B5D5
    if (*(word*)(fp - 3)) goto L_B58E;    // $B5D9
    return *(byte*)(fp - 1);    // $B5DF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B5E0
// (body @ $B5E5)

word sub_B5E0(void) {
    if (!(!((*(byte*)((*(word*)((mem_782A + 4)) + 2)) & 2)))) return 0;    // $B5EE
    *(byte*)(fp - 1) = sub_B579();    // $B5F6
    if (sub_B579()) {    // $B5F9
    sub_E157(0x7D7A, 0xBE6D);    // $B602
    sub_E157(0x7D7A, draw_entity_name(*(word*)(((sub_D7C5(*(byte*)(fp - 1)) << 1) + 0x7A0F)), 0));    // $B61E
    sub_8A21((sub_D7C5(1) + 10));    // $B629
    return 1;    // $B62E
    }
L_B62F:
    return 0;    // $B630
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B631
// (body @ $B636)

word sub_B631(void) {
    build_officer_skill_list(mem_782F);    // $B640
    local10 = sub_B466(&local11);    // $B64C
    if (sub_B466(&local11)) {    // $B64D
    *(byte*)(fp - 1) = (((*(byte*)&local11 << 1) + wait_for_button_x6_d183(2)) + 2);    // $B65D
    if ((*(byte*)(fp - 1) == 8)) {    // $B665
    }
L_B672:
    sub_E157(0x7D7A, 0xBE6F);    // $B66E
    if (((*(byte*)(fp - 1) == 2) || (*(byte*)(fp - 1) == 7))) {    // $B67F
    }
L_B68C:
    sub_E157(0x7D7A, 0xBE90);    // $B688
    if ((*(byte*)(fp - 1) != 6)) {    // $B691
    sub_E157(0x7D7A, 0xBE92);    // $B69A
    }
L_B6A9:
    sub_B426((sub_E1D4(local10) + 1));    // $B6A5
    sub_8A21(*(byte*)(fp - 1));    // $B6AD
    if ((*(byte*)(fp - 1) == 6)) {    // $B6B6
    sub_E157(0x7D7A, 0xBE9C);    // $B6BF
    }
L_B6CE:
    sub_B426((sub_E1D4(local10) + 1));    // $B6CA
    return 1;    // $B6CF
    }
L_B6D0:
    return 0;    // $B6D1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B6D2
// (body @ $B6D7)

word sub_B6D2(void) {
    if (*(word*)((mem_782F + 6))) {    // $B6DC
    sub_8A21(0);    // $B6E0
    return 1;    // $B6E5
    }
L_B6E6:
    return 0;    // $B6E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B6E8
// (body @ $B6ED)

word sub_B6E8(void) {
    phi_val_b727 = 0x7807;    // $B6F0
    while (*(word*)(local11)) {    // $B727
        if (*(word*)(*(word*)(local11))) {    // $B6F6
        if ((*(byte*)((*(word*)(local11) + 9)) == ((unsigned)(mem_782A - 0x71D4) / (unsigned)34))) {    // $B70A
        sub_E157(0x7D7A, draw_entity_name(*(word*)(*(word*)(local11)), 0));    // $B71A
        sub_8A21(1);    // $B71F
        return 1;    // $B724
        }
        }
L_B725:
        phi_val_b727 = (local11 + 2);    // $B726
        local11 = phi_val_b727;    // $B727
    }
    return 0;    // $B72E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B72F
// (body @ $B734)

word sub_B72F(void) {
    *(byte*)(fp - 1) = wait_for_button_x6_d183(6);    // $B739
    if (!(!((*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBEA6))))()))) return (*(*(word*)(((*(byte*)(fp - 1) << 1) + 0xBEA6))))();    // $B746
    sub_E140(0x7D7A, 0xBEB2);    // $B750
    return sub_B567();    // $B757
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B758
// (body @ $B75D)

word sub_B758(void) {
    local11 = *(word*)((mem_782A + 4));    // $B762
    *(byte*)(fp - 3) = (101 - *(byte*)((local11 + 4)));    // $B76B
    phi_ret_b7c0 = (*(byte*)((mem_782A + 7)) & 32);    // $B776
    if (phi_ret_b7c0) goto L_B7C0;    // $B776
    *(byte*)((mem_782A + 7)) = (*(byte*)((mem_782A + 7)) | 32);    // $B783
    if ((!(((unsigned)wait_for_button_x6_d183(30) >= (unsigned)*(byte*)(fp - 3))))) return ((unsigned)wait_for_button_x6_d183(30) < (unsigned)*(byte*)(fp - 3));    // $B790
    sub_96E5();    // $B794
    draw_fmt_mode1(0xBEB3);    // $B79A
    if (!(read_button_p0_cc69())) return read_button_p0_cc69();    // $B7A1
    sub_E140(0x7D7A, 0xBEC8);    // $B7AB
    sub_B72F();    // $B7AF
    sub_8A09(get_entity_namefield_word(local11, 1));    // $B7B9
    phi_ret_b7c0 = wait_button_release_then_press();    // $B7BD
L_B7C0:
    return phi_ret_b7c0;    // $B7C0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B7C1
// (body @ $B7C6)

word sub_B7C1(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $B7DC
        sub_9846((*(byte*)(fp - 1) + mem_7915));    // $B7D4
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B7DC
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)4);    // $B7E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B7E8
// (body @ $B7ED)

word sub_B7E8(word arg1) {
    if (((unsigned)*(byte*)&arg1 > (unsigned)3)) {    // $B7F2
    } else {
    }
L_B825:
    return vm_syscall(8, *(byte*)(((*(byte*)&arg1 << 1) + 0xBEC9)), *(byte*)(((*(byte*)&arg1 << 1) + 0xBECA)), 4, 2, ((*(byte*)&arg1 << 3) + 0xB936), ((*(byte*)&arg1 << 3) + 0xB956), 245);    // $B83E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank06.asm sub $B83F
// (body @ $B844)

word sub_B83F(void) {
    local11 = (((mem_782E & 63) * 25) + 0x73F4);    // $B851
    if ((mem_7C82 & 240)) {    // $B859
    }
L_B85F:
    sub_B7C1();    // $B85C
    if ((mem_7C82 & 15)) {    // $B864
    *(word*)(fp - 28) = *(word*)((local11 + 12));    // $B86A
    *(word*)(fp - 26) = *(word*)((local11 + 8));    // $B86F
    local0 = sub_D8F0(local11);    // $B876
    local1 = *(word*)((local11 + 10));    // $B87A
    local2 = *(byte*)((local11 + 21));    // $B87F
    local3 = *(byte*)((local11 + 20));    // $B884
    local4 = *(byte*)((local11 + 22));    // $B889
    if (is_d8ba_zero(local11)) goto L_B89C;    // $B88F
    phi_val_b89d = *(byte*)((sub_D8BA(local11) + 6));    // $B899
    goto L_B89D;    // $B899
L_B89C:
    phi_val_b89d = 0;    // $B89C
L_B89D:
    local5 = phi_val_b89d;    // $B89D
    local6 = sub_D92F(*(word*)((local11 + 2)));    // $B8A6
    local7 = sub_D92F(*(word*)((local11 + 4)));    // $B8AF
    local8 = *(byte*)((local11 + 23));    // $B8B4
    local9 = *(byte*)((local11 + 24));    // $B8B9
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)12)) {    // $B90C
        *(byte*)&local10 = (((unsigned)*(byte*)(fp - 3) > (unsigned)3) ? 3 : 5);    // $B8CB
        sub_B7E8(*(byte*)(fp - 3));    // $B8D2
        set_cursor_clamped((*(byte*)(((*(byte*)(fp - 3) << 1) + 0xBEC9)) + *(byte*)&local10), *(byte*)(((*(byte*)(fp - 3) << 1) + 0xBECA)));    // $B8F0
        draw_framed_number(*(byte*)&local10, *(word*)(((*(byte*)(fp - 3) << 1) + (fp - 28))));    // $B904
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B90C
    }
    }
L_B917:
    mem_7C82 = 0;    // $B918
    return 0;    // $B91B
}
