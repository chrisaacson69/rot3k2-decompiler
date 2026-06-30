// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A003
// (body @ $A008)

word sub_A003(word arg1) {
    if ((!(((*(byte*)((arg1 + 15)) == 255) ? 1 : 0)))) return 0;    // $A017
    mem_7D34 = arg1;    // $A01D
    local11 = sub_D8BA(arg1);    // $A025
    mem_7D42 = call_in_bank(2, 227, 0xA0CF);    // $A031
    if (!(call_in_bank(2, 227, 0xA0CF))) return 0;    // $A034
    if ((((unsigned)sub_D7C5(100) < (unsigned)20) ? 1 : 0)) {    // $A04A
    call_in_bank(2, 226, 0xAF0E);    // $A054
    return sub_9E14();    // $A05B
    }
L_A05C:
    if (!(is_province_bit_set(local11, mem_782A))) goto L_A07D;    // $A064
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)50) ? 1 : 0)))) return 0;    // $A078
    if (!((((unsigned)sub_D7C5(100) < (unsigned)50) ? 1 : 0))) goto L_A0B9;    // $A08E
    mem_7D30 = 9;    // $A092
    phi_push_a0dd = sub_84A8(local11, mem_7D42, mem_7D72);    // $A0A0
    goto L_A0DD;    // $A0A0
L_A0A3:
    mem_7D30 = 11;    // $A0A4
    phi_push_a0dd = sub_8433(local11, mem_7D42, mem_7D72);    // $A0B2
    goto L_A0DD;    // $A0B2
L_A0B5:
    goto L_A0EA;    // $A0B6
L_A0B9:
    if (is_list_head(*(word*)((mem_7D34 + 2)))) goto L_A0A3;    // $A0C3
    mem_7D30 = 7;    // $A0C7
    mem_7D42 = *(word*)((mem_7D34 + 2));    // $A0CF
    phi_push_a0dd = sub_850B(local11, mem_7D42, mem_7D72);    // $A0D9
L_A0DD:
    if (((unsigned)sub_D7C5(100) < (unsigned)phi_push_a0dd)) goto L_A0B5;    // $A0E6
L_A0EA:
    *(byte*)(fp - 3) = 0;    // $A0EA
    sub_8CE8(mem_7D72);    // $A0F0
    mem_7D38 = mem_7D72;    // $A0F7
    mem_7D32 = (*(byte*)(fp - 3) ? 0 : 1);    // $A105
    call_in_bank(2, 227, 0xB231);    // $A10F
    if (!(!(sub_8F17()))) return 1;    // $A116
    return sub_9DA0();    // $A11E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A11F
// (body @ $A124)

word sub_A11F(void) {
    if ((!((*(byte*)((mem_782A + 9)) != 255)))) return 0;    // $A12D
    local11 = ((*(byte*)((mem_782A + 9)) * 34) + 0x71D4);    // $A13E
    phi_val_a1a6 = (local11 + 2);    // $A141
    goto L_A1A6;    // $A141
L_A144:
    if (((*(byte*)((local10 + 15)) != 255) ? 1 : 0)) goto L_A1A5;    // $A153
    build_officer_skill_list(local10);    // $A15E
    phi_val_a194 = 0x7BE1;    // $A165
    goto L_A194;    // $A165
L_A168:
    if ((sub_D8BA(local9) ? 0 : 1)) goto L_A192;    // $A175
    if (((sub_D8BA(local9) == sub_D8BA(mem_782F)) ? 1 : 0)) goto L_A19B;    // $A18F
L_A192:
    phi_val_a194 = (local8 + 2);    // $A193
L_A194:
    local8 = phi_val_a194;    // $A194
    local9 = *(word*)(local8);    // $A197
    if (*(word*)(local8)) goto L_A168;    // $A198
L_A19B:
    if (!(!(local9))) return sub_A003(local10);    // $A19C
    phi_val_a1a6 = local10;    // $A1A5
L_A1A6:
    local10 = *(word*)(phi_val_a1a6);    // $A1A7
    if (local10) goto L_A144;    // $A1A9
    return 0;    // $A1AD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A1AE
// (body @ $A1B3)

word sub_A1AE(void) {
    sub_8F3A();    // $A1B3
    if ((!((*(byte*)((mem_782A + 30)) == 255)))) return 0;    // $A1C0
    phi_val_a226 = (mem_782A + 2);    // $A1C9
    while (local9) {    // $A226
        if (((*(byte*)((local9 + 15)) != 255) ? 1 : 0)) goto L_A225;    // $A1DB
        if ((*(byte*)((local9 + 19)) != 255)) {    // $A1E6
        local10 = sub_E1E2(*(byte*)((local9 + 19)));    // $A1F2
        if ((sub_D8BA(local10) ? 0 : 1)) goto L_A21D;    // $A200
        if (!(((sub_D8BA(mem_782F) == sub_D8BA(local10)) ? 1 : 0))) break;    // $A21A
L_A21D:
        *(byte*)((local9 + 19)) = 255;    // $A224
        }
L_A225:
        phi_val_a226 = local9;    // $A225
        local9 = *(word*)(phi_val_a226);    // $A227
    }
L_A22C:
    if (!(local9)) goto L_A242;    // $A22D
    if (((*(byte*)((local10 + 15)) != 255) ? 1 : 0)) {    // $A23F
L_A242:
    return 0;    // $A243
    }
L_A244:
    local8 = call_in_bank(2, 227, 0xA24A, local10);    // $A250
    if (!(call_in_bank(2, 227, 0xA24A, local10))) goto L_A268;    // $A251
    if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $A265
L_A268:
    return sub_A003(local10);    // $A26D
    }
L_A26E:
    if (!(pred_debt_self(local8))) goto L_A286;    // $A273
    if (call_in_bank(2, 245, 0xAD83, local8, 0)) {    // $A283
L_A286:
    return 1;    // $A287
    }
L_A288:
    if (!(is_province_bit_set(local8, mem_782A))) return 0;    // $A290
    mem_7BF2 = local10;    // $A296
    sub_8CE8(mem_7D72);    // $A29C
    mem_7D30 = 1;    // $A2A1
    mem_7D38 = mem_7D72;    // $A2A7
    mem_7D34 = *(word*)((local8 + 2));    // $A2AD
    mem_7D3E = local10;    // $A2B1
    mem_7D32 = ((((unsigned)sub_D7C5(100) < (unsigned)sub_865C(local8, mem_7D72)) ? 1 : 0) ? 0 : 1);    // $A2D5
    call_in_bank(2, 227, 0xB231);    // $A2DF
    if (!(!(sub_8F17()))) return 1;    // $A2E6
    return sub_9DA0();    // $A2EE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A2EF
// (body @ $A2F4)

word sub_A2EF(void) {
    if ((!((*(byte*)((mem_782A + 8)) == *(byte*)((mem_782A + 9)))))) return call_in_bank(2, 245, 0xAD83, ((*(byte*)((mem_782A + 8)) * 34) + 0x71D4), 1);    // $A301
    return 0;    // $A31F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A320
// (body @ $A325)

word sub_A320(void) {
    call_in_bank(2, 227, 0xA2E1);    // $A32C
    if ((((unsigned)sub_D7C5(100) < (unsigned)((mem_7844 * 10) + 20)) ? 1 : 0)) {    // $A348
    }
L_A356:
    call_in_bank(2, 226, 0xB166);    // $A352
    *(byte*)(fp - 5) = sub_D92F(*(word*)((mem_782F + 2)));    // $A360
    *(byte*)&local10 = (((unsigned)*(byte*)(fp - 5) >> 1) + wait_for_button_x6_d183(2));    // $A370
    *(byte*)&local11 = wait_for_button_x6_d183(3);    // $A378
    *(byte*)(fp - 3) = ((mem_7844 << 1) + *(byte*)&local11);    // $A385
    while (((unsigned)*(byte*)&local11 < (unsigned)*(byte*)(fp - 3))) {    // $A3E9
        if (!(*(byte*)&local10)) break;    // $A38E
        *(byte*)(fp - 1) = 0;    // $A392
        switch (((unsigned)*(byte*)&local11 % (unsigned)5)) {    // $A39A
        case 0:
L_A3AE:
            *(byte*)(fp - 1) = sub_A2EF();    // $A3AE
        default:
            if (!(*(byte*)(fp - 1))) goto L_A3D9;    // $A3B4
            return 1;    // $A3B8
        case 1:
            sub_A1AE();    // $A3B9
            goto L_A3AE;    // $A3BC
        case 2:
            phi_a3c2_0 = 0xB879;    // $A3BF
L_A3C2:
            call_in_bank(2, 227, phi_a3c2_0);    // $A3C6
            goto L_A3AE;    // $A3CA
        case 3:
            sub_A11F();    // $A3CD
            goto L_A3AE;    // $A3D0
        case 4:
            phi_a3c2_0 = 0xB7DA;    // $A3D6
            goto L_A3C2;    // $A3D6
        }
L_A3D9:
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A3DD
        *(byte*)&local10 = (*(byte*)&local10 - 1);    // $A3E5
    }
L_A3F5:
    return 0;    // $A3F6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A3F7
// (body @ $A3FC)

word sub_A3F7(void) {
    phi_val_a41e = (mem_782A + 2);    // $A400
    while (local11) {    // $A41E
        if (!((0 || (local11 == mem_782F)))) break;    // $A41A
        phi_val_a41e = local11;    // $A41D
        local11 = *(word*)(phi_val_a41e);    // $A41F
    }
L_A424:
    if (!(local11)) return 0;    // $A425
    call_in_bank(2, 240, 0xBA9A, local11, mem_782F, 0);    // $A436
    local10 = 0;    // $A43B
    *(byte*)(fp - 5) = 41;    // $A43E
    phi_val_a49f = (mem_782A + 2);    // $A445
    while (local11) {    // $A49F
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_A49E;    // $A457
        if ((local11 != mem_782F)) {    // $A45F
        if (call_in_bank(2, 227, 0xA070, local11)) {    // $A46E
        *(byte*)&local9 = *(byte*)((((get_record_field248(local11, 2) << 3) + get_record_field248(local11, 1)) + 0x7863));    // $A487
        if (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 5))) {    // $A493
        *(byte*)&local9 = *(byte*)(fp - 5);    // $A499
        local10 = local11;    // $A49D
        }
        }
        }
L_A49E:
        phi_val_a49f = local11;    // $A49E
        local11 = *(word*)(phi_val_a49f);    // $A4A0
    }
    if (local10) {    // $A4A6
    call_in_bank(2, 240, 0xBA9A, mem_782F, local10, 1);    // $A4B5
    local10 = 0;    // $A4BA
    *(byte*)(fp - 5) = 250;    // $A4BE
    *(byte*)(fp - 11) = get_record_field248(mem_782F, 1);    // $A4C9
    *(byte*)&local6 = get_record_field248(mem_782F, 2);    // $A4D4
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)6)) {    // $A578
        *(byte*)(fp - 9) = *(byte*)(fp - 11);    // $A4DE
        *(byte*)&local7 = *(byte*)&local6;    // $A4E4
        *(byte*)&local8 = lookup_terrain_combat_mod((fp - 9), &local7, *(byte*)(fp - 7));    // $A4FE
        if ((lookup_terrain_combat_mod((fp - 9), &local7, *(byte*)(fp - 7)) != 255)) {    // $A505
        local11 = sub_E1E2(*(byte*)&local8);    // $A510
        if ((sub_D8BA(local11) ? 0 : 1)) goto L_A54D;    // $A51E
        if (((sub_D8BA(local11) == sub_D8BA(mem_782F)) ? 1 : 0)) {    // $A538
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_A574;    // $A54A
L_A54D:
        *(byte*)&local9 = *(byte*)((((*(byte*)&local7 << 3) + *(byte*)(fp - 9)) + 0x7863));    // $A55D
        if (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 5))) {    // $A569
        local10 = local11;    // $A56D
        *(byte*)(fp - 5) = *(byte*)&local9;    // $A571
        }
        }
        }
L_A574:
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $A578
    }
    }
L_A583:
    return local10;    // $A584
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A585
// (body @ $A58A)

word sub_A585(void) {
    build_officer_skill_list(mem_782F);    // $A594
    phi_val_a5f8 = 0x7BE1;    // $A59B
    while (*(word*)(local11)) {    // $A5F8
        if (!(!((sub_D8BA(local10) ? 0 : 1)))) return local10;    // $A5AB
        if (!(((sub_D8BA(local10) == sub_D8BA(mem_782F)) ? 1 : 0))) goto L_A5F6;    // $A5C7
        if (((*(byte*)((local10 + 15)) != 255) ? 1 : 0)) goto L_A5F6;    // $A5D9
        if (!(is_list_head(*(word*)((local10 + 2))))) goto L_A5F6;    // $A5E4
        if ((!(((unsigned)sub_D92F(*(word*)((local10 + 2))) >= (unsigned)5)))) return local10;    // $A5F1
        phi_val_a5f8 = (local11 + 2);    // $A5F7
        local11 = phi_val_a5f8;    // $A5F8
        local10 = *(word*)(local11);    // $A5FB
    }
    return 0;    // $A600
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A601
// (body @ $A606)

word sub_A601(void) {
    if (call_in_bank(2, 227, 0xA003)) goto L_A616;    // $A611
    return 0;    // $A615
L_A616:
    *(byte*)&local7 = call_in_bank(2, 227, 0xA070, mem_782F);    // $A624
    if (!(is_list_head(*(word*)((mem_782F + 2))))) goto L_A63E;    // $A631
    if (*(byte*)&local7) goto L_A63E;    // $A637
    phi_push_a63f = 1;    // $A63B
    goto L_A63F;    // $A63B
L_A63E:
    phi_push_a63f = 9;    // $A63E
L_A63F:
    *(byte*)(fp - 7) = call_in_bank(2, 224, 0xBB75, mem_782F, phi_push_a63f);    // $A64E
    if (!(((unsigned)*(byte*)(fp - 7) < (unsigned)((is_list_head(*(word*)((mem_782F + 2))) ? 7 : 2) + (*(byte*)&local7 ? 3 : 0))))) goto L_A67C;    // $A677
    return 0;    // $A67B
L_A67C:
    local10 = sub_D8F0(mem_782F);    // $A683
    if (!(((unsigned)((unsigned)*(word*)((mem_782F + 10)) >> 1) < (unsigned)local10))) goto L_A692;    // $A68D
    return 0;    // $A691
L_A692:
    if (!((((unsigned)sub_D7C5(100) < (unsigned)70) ? 1 : 0))) goto L_A6AC;    // $A6A3
    phi_val_a6af = sub_A585();    // $A6A9
    goto L_A6AF;    // $A6A9
L_A6AC:
    phi_val_a6af = sub_A3F7();    // $A6AC
L_A6AF:
    local11 = phi_val_a6af;    // $A6AF
    if (!(local11)) goto L_A6C5;    // $A6B1
    if (!(((unsigned)sub_D92F(*(word*)((local11 + 2))) >= (unsigned)*(byte*)(fp - 7)))) goto L_A6C7;    // $A6C2
L_A6C5:
    return 0;    // $A6C6
L_A6C7:
    clear_selection_flags();    // $A6CE
    local9 = 0;    // $A6D3
    *(byte*)(fp - 9) = 0;    // $A6D5
    goto L_A711;    // $A6D9
L_A6DC:
    *(byte*)((*(byte*)&local8 + 0x7926)) = 1;    // $A6E5
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) + 1);    // $A6EA
    local9 = (local9 + *(word*)((*(word*)(((*(byte*)&local8 << 1) + 0x7A0F)) + 12)));    // $A6FB
    if (((unsigned)local9 > (unsigned)((unsigned)local10 / (unsigned)3))) goto L_A720;    // $A703
L_A711:
    *(byte*)&local8 = (*(byte*)&local8 + (wait_for_button_x6_d183(2) + 1));    // $A711
    if (((unsigned)*(byte*)&local8 < (unsigned)*(byte*)(fp - 7))) goto L_A6DC;    // $A71D
L_A720:
    if (!(*(byte*)(fp - 9))) goto L_A749;    // $A723
    if (!((sub_D8BA(local11) ? 0 : 1))) goto L_A74B;    // $A733
    if (!(((unsigned)((unsigned)call_in_bank(2, 227, 0xA030, local11) >> 1) > (unsigned)local9))) goto L_A74B;    // $A746
L_A749:
    return 0;    // $A74A
L_A74B:
    mem_7D44 = ((unsigned)*(word*)((mem_782F + 8)) / (unsigned)3);    // $A752
    mem_7D46 = ((unsigned)(*(word*)((mem_782F + 10)) * local9) / (unsigned)(local10 + 1));    // $A761
    mem_7BEF = 48;    // $A766
    mem_7BF1 = 0;    // $A76A
    if (!(is_province_flag_set(mem_782A))) goto L_A77F;    // $A774
L_A77F:
    sub_9C8B(mem_782F, local11);    // $A77B
    call_in_bank(2, 226, 0xB5D2, local11, *(byte*)(fp - 7));    // $A78B
    return sub_9E14();    // $A792
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A793
// (body @ $A798)

word sub_A793(void) {
    *(byte*)&local11 = is_field16_bit2(mem_782F);    // $A79F
    if (!(*(byte*)&local11)) goto L_A7B7;    // $A7A5
    if ((!(((*(byte*)((mem_782F + 16)) & 3) == 2)))) return 0;    // $A7B2
    local6 = 200;    // $A7BA
    mem_7BF2 = 0;    // $A7BC
    build_officer_skill_list(mem_782F);    // $A7C9
    phi_val_a80d = 0x7BE1;    // $A7D0
    while (*(word*)(local10)) {    // $A80D
        if (!(sub_8EBA(local9))) goto L_A80B;    // $A7D8
        if (((unsigned)*(word*)((local9 + 10)) < (unsigned)((unsigned)sub_D8F0(local9) >> 1))) {    // $A7E8
        mem_7BF2 = local9;    // $A7EC
        } else {
        local7 = call_in_bank(2, 227, 0xBC22, local9);    // $A7FE
        if (!(((unsigned)local7 < (unsigned)local6))) goto L_A80B;    // $A802
        local6 = local7;    // $A806
        mem_7BF2 = local9;    // $A808
L_A80B:
        phi_val_a80d = (local10 + 2);    // $A80C
        local10 = phi_val_a80d;    // $A80D
        local9 = *(word*)(local10);    // $A810
    }
        }
L_A814:
    if (mem_7BF2) {    // $A817
    local8 = sub_D8BA(mem_7BF2);    // $A821
    *(byte*)(fp - 1) = ((unsigned)(100 - *(byte*)(((sub_E1C6(local8) + mem_782A) + 14))) >> 1);    // $A834
    if (is_province_bit_set(local8, mem_782A)) goto L_A84D;    // $A83F
    if (sub_8E2A(local8, mem_782A)) {    // $A84A
L_A84D:
    if (!(!(*(byte*)&local11))) return 0;    // $A850
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + (((unsigned)get_entity_namefield_byte(mem_782C, 1) / (unsigned)5) + 5));    // $A865
    }
L_A868:
    if ((((unsigned)sub_D7C5(100) < (unsigned)*(byte*)(fp - 1)) ? 1 : 0)) {    // $A87C
    mem_7BF2 = 0;    // $A880
    }
    }
L_A883:
    return (mem_7BF2 != 0);    // $A888
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A889
// (body @ $A88E)

word sub_A889(word arg1) {
    clear_selection_flags();    // $A895
    mem_7D6A = sub_D92F(*(word*)((mem_782F + 2)));    // $A8A3
    if (mem_7D50) goto L_A8C0;    // $A8A9
    if ((((unsigned)sub_D7C5(100) < (unsigned)80) ? 1 : 0)) {    // $A8BD
L_A8C0:
    phi_push_a8c5 = 9;    // $A8C1
    } else {
    phi_push_a8c5 = 1;    // $A8C4
    }
L_A8C5:
    *(byte*)&local11 = call_in_bank(2, 224, 0xBB75, mem_782F, phi_push_a8c5);    // $A8D4
    mem_7D6C = 0;    // $A8D8
    mem_7D69 = 0;    // $A8DC
    local9 = 0x7D52;    // $A8E2
    local7 = sub_D763(sub_D8F0(mem_782F), 2, 3);    // $A8F1
    if (mem_7D50) {    // $A8F5
    phi_val_a905 = ((unsigned)local7 / (unsigned)3);    // $A8FB
    } else {
    phi_val_a905 = sub_D8F0(mem_7BF2);    // $A901
    }
L_A905:
    local8 = phi_val_a905;    // $A905
    goto L_A980;    // $A907
L_A90A:
    local10 = *(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F));    // $A913
    *(byte*)((*(byte*)(fp - 1) + 0x7926)) = 1;    // $A91D
    if (((unsigned)*(word*)((local10 + 12)) < (unsigned)((*(word*)((mem_782F + 2)) == local10) ? 80 : 15))) goto L_A97C;    // $A934
    if (!(pred_active_undammed(local10))) goto L_A97C;    // $A93C
    if (!((is_list_head(local10) || !(((unsigned)*(byte*)((local10 + 8)) < (unsigned)75))))) goto L_A97C;    // $A94D
    local9 = (local9 + 2);    // $A952
    *(word*)((local9 + -2)) = local10;    // $A957
    mem_7D6C = (mem_7D6C + *(word*)((local10 + 12)));    // $A960
    mem_7D69 = (mem_7D69 + 1);    // $A967
    if (((unsigned)mem_7D6C > (unsigned)local7)) goto L_A99B;    // $A96F
    if (((unsigned)((unsigned)mem_7D6C / (unsigned)3) > (unsigned)local8)) goto L_A99B;    // $A979
L_A97C:
L_A980:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A980
    if (!(((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11))) goto L_A99B;    // $A98C
    if (((unsigned)mem_7D69 < (unsigned)*(byte*)&arg1)) goto L_A90A;    // $A998
L_A99B:
    *(word*)(local9) = 0;    // $A99D
    return ((unsigned)mem_7D69 > (unsigned)0);    // $A9A3
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A9A4
// (body @ $A9A9)

word sub_A9A4(word arg1, word arg2, word arg3) {
    return sub_D7A8(arg1, (((unsigned)(calc_loyalty_pct_div(arg3) + *(byte*)((arg3 + 16))) / (unsigned)10) + arg2));    // $A9BF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $A9C0
// (body @ $A9C5)

word sub_A9C0(void) {
    *(byte*)(fp - 7) = 0;    // $A9C6
    sub_8F3A();    // $A9C9
    if (mem_7D50) goto L_AAB1;    // $A9CF
    local11 = sub_A9A4(sub_F34C(0x01C2, call_in_bank(2, 227, 0xBC22, mem_7BF2)), 85, *(word*)((mem_7BF2 + 2)));    // $A9F5
    local10 = sub_A9A4(mem_7D6C, 50, mem_7D52);    // $AA02
    if (is_list_head(mem_7D52)) {    // $AA0A
    local10 = sub_D7A8(local10, 70);    // $AA14
    }
L_AA15:
    local9 = sub_D8F0(mem_782F);    // $AA1C
    if (((unsigned)local9 > (unsigned)0x01F4)) {    // $AA22
    local10 = (local10 + ((unsigned)(local9 - 500) >> 1));    // $AA2E
    }
L_AA2F:
    if ((*(byte*)((mem_782A + 30)) != 255)) {    // $AA39
    if ((*(byte*)((mem_782A + 31)) == sub_E1D4(mem_7BF2))) {    // $AA4C
    if ((*(byte*)((mem_782A + 7)) & 8)) goto L_AA6D;    // $AA56
    if ((((unsigned)sub_D7C5(100) < (unsigned)70) ? 1 : 0)) {    // $AA6A
L_AA6D:
    *(byte*)(fp - 7) = 1;    // $AA6E
    local10 = (local10 * 2);    // $AA75
    }
    }
    }
L_AA76:
    if (((unsigned)local11 > (unsigned)local10)) {    // $AA79
    if (((unsigned)*(word*)((mem_7BF2 + 10)) > (unsigned)((unsigned)local11 >> 1))) {    // $AA87
    if (((unsigned)((unsigned)local11 / (unsigned)3) < (unsigned)local10)) {    // $AA8F
    if (((unsigned)sub_D92F(*(word*)((mem_782F + 2))) > (unsigned)2)) {    // $AA9E
    *(byte*)((mem_782F + 19)) = sub_E1D4(mem_7BF2);    // $AAAE
    }
    }
L_AAAF:
    return 0;    // $AAB0
    }
    }
L_AAB1:
    mem_7D6E = sub_F34C(((unsigned)*(word*)((mem_782F + 8)) / (unsigned)5), sub_F36C(0x012C, ((mem_7D6C << 1) << 1)));    // $AACB
    mem_7D70 = (sub_D7C5(((unsigned)mem_7D6C >> 1)) + ((unsigned)(mem_7D6C * 5) / (unsigned)(*(byte*)(fp - 7) ? 2 : 4)));    // $AAEE
    mem_7D68 = 0;    // $AAF2
    call_in_bank(2, 226, 0xA93D);    // $AAFC
    if (mem_7D50) goto L_AB36;    // $AB03
    mem_7831 = (mem_7831 | 1);    // $AB0C
    sub_96E5();    // $AB0F
    draw_fmt_mode1_c69d(0xBDC8, draw_entity_name(mem_782C, 0), (sub_E1D4(mem_782F) + 1), (sub_E1D4(mem_7BF2) + 1));    // $AB30
    return 1;    // $AB35
L_AB36:
    return sub_9E14();    // $AB39
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AB3A
// (body @ $AB3F)

word sub_AB3A(void) {
    if (!((*(byte*)((mem_782F + 19)) == 255))) goto L_AB5C;    // $AB49
    if (!(call_in_bank(2, 227, 0xA003))) return 0;    // $AB57
    if (!((*(byte*)((mem_782F + 19)) != 255))) goto L_AB99;    // $AB66
    mem_7BF2 = sub_E1E2(*(byte*)((mem_782F + 19)));    // $AB74
L_AB77:
    *(byte*)(fp - 1) = call_in_bank(2, 227, 0xBB96);    // $AB82
    sub_8DF4(4);    // $AB86
    if (!(sub_A889(*(byte*)(fp - 1)))) goto L_ABA1;    // $AB92
    return sub_A9C0();    // $AB98
L_AB99:
    if (sub_A793()) goto L_AB77;    // $AB9C
    return 0;    // $ABA0
L_ABA1:
    return 0;    // $ABA2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $ABA3
// (body @ $ABA8)

word sub_ABA3(word arg1, word arg2) {
    *(byte*)((arg1 + 3)) = (*(byte*)((arg1 + 3)) & 15);    // $ABAF
    *(byte*)((arg1 + 3)) = (*(byte*)((arg1 + 3)) | ((wait_for_button_x6_d183(2) + 3) - ((unsigned)*(byte*)((arg1 + 5)) / (unsigned)30)));    // $ABC6
    local9 = ((*(byte*)&arg2 * 9) + 0x7BF5);    // $ABD0
    if (*(word*)((local9 + 6))) goto L_ABE0;    // $ABD4
    *(word*)((local9 + 6)) = arg1;    // $ABDB
    *(word*)(arg1) = 0;    // $ABDE
    return 0;    // $ABDF
L_ABE0:
    if (is_list_head(arg1)) {    // $ABE5
    local11 = *(word*)((local9 + 6));    // $ABEB
    *(word*)((local9 + 6)) = arg1;    // $ABF0
    *(word*)(arg1) = local11;    // $ABF3
    return local11;    // $ABF4
    }
L_ABF5:
    local11 = call_in_bank(2, 224, 0xBA89, *(word*)((local9 + 6)));    // $AC04
    *(word*)(local11) = arg1;    // $AC07
    *(word*)(arg1) = 0;    // $AC0A
    return 0;    // $AC0B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AC0C
// (body @ $AC11)

word sub_AC0C(word arg1) {
    local11 = ((unsigned)((((sub_D7C5(50) + *(byte*)((arg1 + 5))) + *(byte*)((arg1 + 4))) + *(byte*)((arg1 + 16))) + ((unsigned)arg1->loyalty / (unsigned)10)) / (unsigned)(sub_D7C5(3) + 5));    // $AC3B
    if (mem_7D00) {    // $AC3F
    local11 = (local11 + 50);    // $AC47
    }
L_AC48:
    if (is_list_head(arg1)) goto L_AC5D;    // $AC4D
    if ((get_entity_namefield_word(arg1, 1) == 163)) {    // $AC5A
L_AC5D:
    local11 = (local11 + 20);    // $AC62
    }
L_AC63:
    if ((!(((unsigned)sub_D7C5(100) >= (unsigned)local11)))) return 1;    // $AC6B
    return 0;    // $AC71
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AC72
// (body @ $AC77)

word sub_AC72(word arg1) {
    local11 = 0;    // $AC78
L_AC79:
    goto L_ACC8;    // $AC7A
L_AC7D:
    *(byte*)(fp - 3) = get_officer_skill_244(mem_7BF2, *(byte*)&local10);    // $AC8F
    if (!((get_officer_skill_244(mem_7BF2, *(byte*)&local10) != 255))) goto L_ACC4;    // $AC96
    local9 = sub_E1E2(*(byte*)(fp - 3));    // $ACA1
    if (!((sub_D8BA(local9) ? 0 : 1))) goto L_ACB8;    // $ACAF
    if (!(local11)) goto L_ACC4;    // $ACB3
    return local9;    // $ACB7
L_ACB8:
    if ((!((sub_D8BA(local9) != arg1)))) return local9;    // $ACBF
L_ACC8:
    *(byte*)&local10 = (*(byte*)&local10 + 1);    // $ACC8
    if (((unsigned)*(byte*)&local10 < (unsigned)6)) goto L_AC7D;    // $ACD0
    local11 = (local11 + 1);    // $ACD5
    if ((local11 < 2)) goto L_AC79;    // $ACD9
    return 0;    // $ACDD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $ACDE
// (body @ $ACE3)

word sub_ACDE(word arg1, word arg2) {
    phi_val_addf = arg1->town;    // $ACE6
    while (local9) {    // $ADDF
        local10 = *(word*)(local9);    // $ACEB
        if ((*(byte*)&arg2 == 2)) {    // $ACF1
        if ((arg1 != 0x7BF5)) goto L_AD06;    // $ACF9
        phi_val_ad09 = sub_AC72(*(word*)(arg1));    // $AD03
        } else {
        phi_val_ad09 = arg1->debt;    // $AD08
        }
L_AD09:
        local11 = phi_val_ad09;    // $AD09
        if (!(local11)) goto L_AD7A;    // $AD0B
        if (!(sub_AC0C(local9))) goto L_AD7A;    // $AD13
        if ((sub_D8BA(local11) ? 0 : 1)) {    // $AD23
        *(word*)((local9 + 12)) = ((unsigned)*(word*)((local9 + 12)) / (unsigned)100);    // $AD2E
        mem_7D00 = 1;    // $AD30
        relink_officer(local11, local9);    // $AD3C
        draw_province_owner_sprite(local11);    // $AD48
        } else {
        if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_AD6A;    // $AD5E
        *(word*)((local9 + 12)) = ((unsigned)*(word*)((local9 + 12)) / (unsigned)100);    // $AD69
L_AD6A:
        relink_officer(local11, local9);    // $AD73
        goto L_ADDE;    // $AD77
L_AD7A:
        *(byte*)(fp - 7) = *(byte*)&arg2;    // $AD7D
        if (!(*(word*)((((*(byte*)&arg2 + 1) * 9) + 0x7BF5)))) goto L_ADD5;    // $AD8B
        if (!((((unsigned)sub_D7C5(100) < (unsigned)call_in_bank(2, 226, 0xB94D, call_in_bank(2, 226, 0xB976, (*(byte*)&arg2 + 1)), call_in_bank(2, 226, 0xB976, *(byte*)&arg2))) ? 1 : 0))) goto L_ADD5;    // $ADCB
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $ADD2
L_ADD5:
        }
L_ADDE:
        sub_ABA3(local9, *(byte*)(fp - 7));    // $ADDA
        phi_val_addf = local10;    // $ADDE
        local9 = phi_val_addf;    // $ADDF
    }
    return local9;    // $ADE4
        }
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $ADE5
// (body @ $ADEA)

word sub_ADE5(void) {
    if (((unsigned)mem_7BF4 < (unsigned)4)) {    // $ADEF
    *(byte*)&local10 = 0;    // $ADF3
    } else {
    *(byte*)&local10 = 2;    // $ADFB
    }
L_ADFF:
    *(byte*)(fp - 3) = 0;    // $ADFF
    *(byte*)(fp - 5) = (*(byte*)&local10 + 2);    // $AE06
    while (((unsigned)*(byte*)&local10 < (unsigned)*(byte*)(fp - 5))) {    // $AE31
        local11 = ((*(byte*)&local10 * 9) + 0x7BF5);    // $AE15
        if (*(word*)((local11 + 4))) {    // $AE19
        sub_ACDE(local11, *(byte*)(fp - 3));    // $AE21
        *(word*)((local11 + 4)) = 0;    // $AE29
        }
L_AE2A:
        *(byte*)&local10 = (*(byte*)&local10 + 1);    // $AE2E
    }
    return ((unsigned)*(byte*)&local10 < (unsigned)*(byte*)(fp - 5));    // $AE3D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AE3E
// (body @ $AE43)

word sub_AE3E(word arg1, word arg2, word arg3) {
    *(byte*)((arg1 + 7)) = *(byte*)&arg2;    // $AE49
    *(byte*)((arg1 + 10)) = 255;    // $AE50
    *(byte*)((arg1 + 9)) = 1;    // $AE55
    *(byte*)((arg1 + 8)) = *(byte*)&arg3;    // $AE5C
    clear_officer_post(arg1);    // $AE65
    local11 = 0x7C07;    // $AE6C
    local10 = call_in_bank(2, 224, 0xBA89, *(word*)((local11 + 4)));    // $AE7C
    *(word*)(local10) = arg1;    // $AE7F
    *(word*)(arg1) = 0;    // $AE82
    return 0;    // $AE83
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AE84
// (body @ $AE89)

word sub_AE84(word arg1) {
    local11 = *(word*)(arg1);    // $AE8B
    local10 = call_in_bank(2, 224, 0xBAC7, *(word*)((mem_7BF2 + 2)), arg1);    // $AE9E
    if (local10) goto L_AEAB;    // $AEA0
    goto L_AEAC;    // $AEA8
L_AEAB:
L_AEAC:
    *(word*)(local10) = local11;    // $AEAD
    return local11;    // $AEAE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AEAF
// (body @ $AEB4)

word sub_AEAF(word arg1) {
    local11 = mem_7C0B;    // $AEB7
    if ((*(byte*)((arg1 + 2)) & 4)) {    // $AEBD
    if ((*(byte*)((arg1 + 10)) == *(byte*)((local11 + 7)))) {    // $AEC9
    sub_AE84(arg1);    // $AECD
    sub_AE3E(arg1, *(byte*)((arg1 + 10)), 100);    // $AED8
    sub_96E5();    // $AEDC
    draw_fmt_mode1_c69d(0xBDF8, draw_entity_name(*(word*)(mem_7BF5), 0));    // $AEED
    draw_fmt_mode1_c69d(0xBDFF, draw_entity_name(arg1, 0));    // $AEFB
    return 1;    // $AF00
    }
    }
L_AF01:
    if ((*(byte*)((arg1 + 3)) & 240)) {    // $AF08
    sub_AE84(arg1);    // $AF0C
    sub_AE3E(arg1, *(byte*)((local11 + 7)), 100);    // $AF17
    sub_96E5();    // $AF1B
    draw_fmt(0xBE21, draw_entity_name(arg1, 0));    // $AF28
    draw_fmt(0xBE29, draw_entity_name(*(word*)(mem_7BF5), 0));    // $AF3A
    return 1;    // $AF3F
    }
L_AF40:
    return 0;    // $AF41
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AF42
// (body @ $AF47)

word sub_AF42(word arg1) {
    *(byte*)(fp - 7) = 0;    // $AF48
    while (arg1) {    // $AF8E
        local9 = *(word*)(arg1);    // $AF50
        if (sub_AEAF(arg1)) goto L_AF84;    // $AF56
        sub_AE84(arg1);    // $AF5A
        local11 = 0x7BF5;    // $AF61
        if (*(word*)((local11 + 4))) goto L_AF6E;    // $AF65
        goto L_AF7F;    // $AF6B
L_AF6E:
        local10 = call_in_bank(2, 224, 0xBA89, *(word*)((local11 + 4)));    // $AF7D
L_AF7F:
        *(word*)(local10) = arg1;    // $AF80
        *(word*)(arg1) = 0;    // $AF83
L_AF84:
        arg1 = local9;    // $AF85
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $AF8A
    }
    return arg1;    // $AF92
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $AF93
// (body @ $AF98)

word sub_AF93(void) {
    local11 = 0x7BF5;    // $AF9B
    *(word*)(fp - 11) = draw_entity_name(*(word*)(*(word*)(local11)), 0);    // $AFA5
    local10 = *(word*)((*(word*)((local11 + 2)) + 2));    // $AFAC
    local9 = *(word*)(local10);    // $AFAF
    if (sub_AEAF(local10)) {    // $AFB5
    sub_AF42(local9);    // $AFB9
    mem_7BF4 = 2;    // $AFBE
    sub_96E5();    // $AFC1
    draw_fmt_mode1_c69d(0xBE58, *(word*)(fp - 11));    // $AFC9
    return 0;    // $AFCE
    }
L_AFCF:
    sub_AE84(local10);    // $AFD0
    local8 = local10;    // $AFD8
    *(word*)((local11 + 4)) = local10;    // $AFD9
    *(word*)(local10) = 0;    // $AFDC
    goto L_B016;    // $AFDE
L_AFE1:
    local9 = *(word*)(local10);    // $AFE3
    if (sub_AEAF(local10)) goto L_B019;    // $AFE9
    if (((*(byte*)((local10 + 3)) & 15) ? 0 : 1)) {    // $AFF9
    if (((unsigned)*(word*)((local10 + 12)) < (unsigned)100)) goto L_B019;    // $B002
    sub_AE84(local10);    // $B006
    *(word*)(local8) = local10;    // $B00C
    *(word*)(local10) = 0;    // $B00F
    local8 = local10;    // $B011
L_B016:
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) + 1);    // $B016
    }
L_B019:
    local10 = local9;    // $B01A
    if (!(local10)) goto L_B027;    // $B01C
    if (((unsigned)*(byte*)(fp - 9) < (unsigned)9)) goto L_AFE1;    // $B024
L_B027:
    return 1;    // $B028
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B029
// (body @ $B02E)

word sub_B029(void) {
    local10 = mem_7C5D;    // $B031
    local11 = call_in_bank(2, 224, 0xBA89, mem_7BF9);    // $B040
    *(word*)(local11) = local10;    // $B043
    *(word*)(local10) = 0;    // $B046
    mem_7C5D = 0;    // $B048
    return 0;    // $B04B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B04C
// (body @ $B051)

word sub_B04C(void) {
    local11 = 0x7BFE;    // $B054
    *(byte*)(fp - 7) = 0;    // $B056
    while (((unsigned)*(byte*)(fp - 7) < (unsigned)2)) {    // $B0B2
        if (*(word*)(((*(byte*)(fp - 7) << 1) + 0x7C27))) {    // $B065
        *(word*)((local11 + 4)) = *(word*)(((*(byte*)(fp - 7) << 1) + 0x7C27));    // $B074
        *(word*)(((*(byte*)(fp - 7) << 1) + 0x7C27)) = 0;    // $B07F
        mem_7BF1 = (*(byte*)(fp - 7) + 2);    // $B084
        sub_9C8B(*(word*)((local11 + 2)), mem_7BF2);    // $B08E
        } else {
        if (!(*(word*)((local11 + 2)))) goto L_B0A4;    // $B098
        }
L_B09B:
        if (*(byte*)(fp - 7)) goto L_B0A4;    // $B09E
L_B0A4:
        sub_B029();    // $B0A1
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) + 1);    // $B0A8
        local11 = (local11 + 18);    // $B0B1
    }
    return ((unsigned)*(byte*)(fp - 7) < (unsigned)2);    // $B0BA
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B0BB
// (body @ $B0C0)

word sub_B0BB(void) {
    mem_7D00 = 0;    // $B0C1
    mem_7BF4 = 0;    // $B0C5
    local10 = mem_7C09;    // $B0CB
    local5 = get_record_map_coord(mem_7BF2, 0);    // $B0D4
    local4 = get_record_map_coord(mem_7BF2, 1);    // $B0DD
    local3 = 0;    // $B0DF
    local7 = (((sub_D7C5(3) + 4) * call_in_bank(2, 226, 0xB976, 0)) + 1);    // $B0F6
    local6 = (((sub_D7C5(2) + 3) * call_in_bank(2, 226, 0xB976, 2)) + 1);    // $B10D
    local7 = call_in_bank(2, 226, 0xB94D, local7, local6);    // $B11B
    local6 = (100 - local7);    // $B120
    call_in_bank(2, 227, 0xB672, local7, local6);    // $B12A
    call_in_bank(2, 226, 0xBA67, (local5 << 3), (local4 << 3));    // $B13D
    // ext_op ext_op_F43B
    if (call_in_bank(2, 226, 0xBA2E, 0)) goto L_B157;    // $B14F
    mem_7BF4 = 2;    // $B153
    return 2;    // $B156
L_B157:
    // ext_op ext_op_F43B
    if (call_in_bank(2, 226, 0xBA2E, 2)) goto L_B16D;    // $B165
    mem_7BF4 = 6;    // $B169
    return 6;    // $B16C
L_B16D:
    // ext_op ext_op_F37F
    // ext_op ext_op_F5A3
    call_in_bank(2, 226, 0xBA43, 0);    // $B175
    // ext_op ext_op_F5AC
    // ext_op ext_op_F2F0
    // ext_op ext_op_F4AC
    if (call_in_bank(2, 226, 0xBA43, 2)) {    // $B19B
    if (sub_AC72(mem_7BF5)) {    // $B1A5
    mem_7D00 = 1;    // $B1A9
    mem_7BF4 = 3;    // $B1AD
    return 3;    // $B1B0
    }
    }
L_B1B1:
    mem_7BEF = 48;    // $B1B3
    sub_B04C();    // $B1B6
    while (((unsigned)*(byte*)&local8 < (unsigned)6)) {    // $B2EA
        call_in_bank(2, 226, 0xBA67, (local5 << 3), (local4 << 3));    // $B1CC
        if (call_in_bank(2, 227, 0xB703, 0)) {    // $B1DC
        mem_7BF4 = 0;    // $B1E0
        return 0;    // $B1E3
        }
L_B1E4:
        if (call_in_bank(2, 227, 0xB703, 1)) {    // $B1F0
        mem_7BF4 = 4;    // $B1F4
        return 4;    // $B1F7
        }
L_B1F8:
        local7 = (((sub_D7C5(2) + 4) * call_in_bank(2, 226, 0xB976, 0)) + 1);    // $B20E
        local6 = (((sub_D7C5(2) + 3) * call_in_bank(2, 226, 0xB976, 2)) + 1);    // $B225
        local7 = (local7 + (((sub_D7C5(2) + 3) * call_in_bank(2, 226, 0xB976, 1)) + 1));    // $B23F
        local6 = (local6 + (((sub_D7C5(2) + 3) * call_in_bank(2, 226, 0xB976, 3)) + 1));    // $B259
        local7 = call_in_bank(2, 226, 0xB94D, local7, local6);    // $B267
        local6 = (100 - local7);    // $B26C
        call_in_bank(2, 227, 0xB672, local7, local6);    // $B276
        // ext_op ext_op_F43B
        if (call_in_bank(2, 226, 0xB9F5, 0)) goto L_B290;    // $B288
        mem_7BF4 = 2;    // $B28C
        return 2;    // $B28F
L_B290:
        // ext_op ext_op_F43B
        if (call_in_bank(2, 226, 0xB9F5, 2)) goto L_B2A6;    // $B29E
        mem_7BF4 = 6;    // $B2A2
        return 6;    // $B2A5
L_B2A6:
        // ext_op ext_op_F37F
        // ext_op ext_op_F5A3
        call_in_bank(2, 226, 0xBA43, 0);    // $B2AE
        // ext_op ext_op_F5AC
        // ext_op ext_op_F2F0
        // ext_op ext_op_F4AC
        if (call_in_bank(2, 226, 0xBA43, 2)) {    // $B2D4
        if (sub_AC72(mem_7BF5)) {    // $B2DE
        mem_7BF4 = 3;    // $B2E2
        return 3;    // $B2E5
        }
        }
L_B2E6:
        *(byte*)&local8 = (*(byte*)&local8 + 1);    // $B2EA
    }
    // ext_op ext_op_F37F
    // ext_op ext_op_F5A3
    call_in_bank(2, 226, 0xBA43, 0);    // $B2FD
    // ext_op ext_op_F5AC
    // ext_op ext_op_F2F0
    // ext_op ext_op_F4AC
    mem_7BF4 = (call_in_bank(2, 226, 0xBA43, 2) ? 3 : 6);    // $B32B
    return (call_in_bank(2, 226, 0xBA43, 2) ? 3 : 6);    // $B32E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B32F
// (body @ $B334)

word sub_B32F(void) {
    phi_val_b345 = (mem_7BF2 + 2);    // $B338
    while (local11) {    // $B345
        *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) * 100);    // $B343
        phi_val_b345 = local11;    // $B344
        local11 = *(word*)(phi_val_b345);    // $B346
    }
    return local11;    // $B34B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B34C
// (body @ $B351)

word sub_B34C(void) {
    sub_B32F();    // $B351
    if (sub_AF93()) {    // $B357
    }
L_B35D:
    sub_B0BB();    // $B35A
    sub_ADE5();    // $B35D
    mem_7C5F = 0;    // $B361
    mem_7BF4 = (mem_7BF4 | 128);    // $B36C
    local11 = 0;    // $B370
    local10 = 0x73F4;    // $B374
    while (((unsigned)local11 < (unsigned)41)) {    // $B38C
        *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 64);    // $B381
        local11 = (local11 + 1);    // $B384
        local10 = (local10 + 25);    // $B389
    }
    return sub_9779();    // $B396
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B397
// (body @ $B39C)

word sub_B397(void) {
    if (!(((unsigned)((unsigned)*(word*)((mem_782F + 10)) / (unsigned)3) > (unsigned)sub_D8F0(mem_782F)))) goto L_B3B8;    // $B3AD
    if (!(!(sub_AB3A()))) return 1;    // $B3B3
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)30) ? 1 : 0)))) return sub_A601();    // $B3C9
    return 0;    // $B3D1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B3D2
// (body @ $B3D7)

word sub_B3D2(void) {
    if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $B3E8
    }
L_B3F0:
    sub_8DF4(2);    // $B3EC
    if (!(!(sub_9E14()))) return 1;    // $B3F3
    *(byte*)(fp - 1) = wait_for_button_x6_d183(4);    // $B3FD
    *(byte*)&local11 = ((((unsigned)mem_7844 >> 1) + *(byte*)(fp - 1)) + 2);    // $B40C
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) {    // $B42F
        *(byte*)(fp - 3) = ((*(byte*)(fp - 1) & 3) + 9);    // $B418
        if (!(!(sub_BDB7(*(byte*)(fp - 3))))) return 1;    // $B423
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B42C
    }
    return 0;    // $B43C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B43D
// (body @ $B442)

word sub_B43D(void) {
    if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $B453
    }
L_B45B:
    sub_8DF4(3);    // $B457
    if (!(!(sub_9E14()))) return 1;    // $B45E
    *(byte*)(fp - 1) = wait_for_button_x6_d183(4);    // $B468
    *(byte*)&local11 = ((*(byte*)(fp - 1) + mem_7844) + 1);    // $B475
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) {    // $B498
        *(byte*)(fp - 3) = ((*(byte*)(fp - 1) & 3) + 5);    // $B481
        if (!(!(sub_BDB7(*(byte*)(fp - 3))))) return 1;    // $B48C
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B495
    }
    return 0;    // $B4A5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B4A6
// (body @ $B4AB)

word sub_B4A6(void) {
    if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $B4BC
    }
L_B4C4:
    sub_8DF4(1);    // $B4C0
    if (!(!(sub_9E14()))) return 1;    // $B4C7
    *(byte*)(fp - 1) = wait_for_button_x6_d183(5);    // $B4D1
    *(byte*)&local11 = ((*(byte*)(fp - 1) + mem_7844) + 1);    // $B4DE
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) {    // $B500
        *(byte*)(fp - 3) = ((unsigned)*(byte*)(fp - 1) % (unsigned)5);    // $B4E9
        if (!(!(sub_BDB7(*(byte*)(fp - 3))))) return 1;    // $B4F4
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B4FD
    }
    return 0;    // $B50D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B50E
// (body @ $B513)

word sub_B50E(void) {
    local11 = *(word*)((mem_782F + 2));    // $B518
    if ((!(((unsigned)get_entity_namefield_byte(local11, 2) < (unsigned)80)))) return (wait_for_button_x6_d183(2) + 1);    // $B522
    return 0;    // $B52D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B52E
// (body @ $B533)

word sub_B52E(void) {
    if (!(is_province_flag_set(mem_782A))) goto L_B553;    // $B53A
    *(byte*)(fp - 1) = (*(byte*)((mem_782F + 16)) & 3);    // $B545
    if (!(!(*(byte*)(fp - 1)))) return (*(byte*)(fp - 1) - 1);    // $B54B
    return sub_B50E();    // $B556
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B557
// (body @ $B55C)

word sub_B557(void) {
    *(byte*)(fp - 3) = 0;    // $B55D
    local11 = 0x7BF5;    // $B563
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)4)) {    // $B583
        if (!(*(word*)(local11))) goto L_B576;    // $B569
        if ((!((*(byte*)((local11 + 8)) == 1)))) return 1;    // $B571
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B57A
        local11 = (local11 + 9);    // $B580
    }
    return 0;    // $B58C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B58D
// (body @ $B592)

word sub_B58D(void) {
    if (!(scan_records_for_flag())) goto L_B5D1;    // $B595
    if ((mem_782A != mem_7807)) goto L_B5D1;    // $B59F
    if (!((*(word*)((mem_782A + 2)) == mem_782F))) goto L_B5D1;    // $B5AB
    reset_turn_counters();    // $B5AE
    sub_8C60(mem_782F, 1);    // $B5B5
    sub_96E5();    // $B5B9
    reset_turn_counters();    // $B5BC
    wait_blink(2);    // $B5C0
    sub_9779();    // $B5C4
    sub_96E5();    // $B5C7
L_B5D1:
    play_record_theme(mem_782F);    // $B5CD
    if (!(sub_9E14())) goto L_B5D8;    // $B5D4
    return sub_9E14();    // $B5D7
L_B5D8:
    if (!(call_in_bank(2, 227, 0xA693))) goto L_B5EE;    // $B5E3
    return sub_8DE3(mem_782F);    // $B5ED
L_B5EE:
    if (!((*(word*)((mem_782F + 2)) == mem_782C))) goto L_B608;    // $B5F7
    if (!(sub_A320())) goto L_B608;    // $B5FD
    return sub_8DE3(mem_782F);    // $B607
L_B608:
    mem_7D76 = 0;    // $B609
    *(byte*)&local11 = sub_B52E();    // $B60F
    *(byte*)&local10 = 0;    // $B613
    *(byte*)(fp - 1) = 0;    // $B617
L_B61A:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)5)) goto L_B62A;    // $B61F
L_B622:
    return sub_8DE3(mem_782F);    // $B629
L_B62A:
    if (*(byte*)&local10) goto L_B64A;    // $B62D
    if (!((*(byte*)((mem_782F + 19)) != 255))) goto L_B64A;    // $B63A
    *(byte*)(fp - 3) = sub_B397();    // $B640
    *(byte*)&local10 = 1;    // $B644
    goto L_B664;    // $B647
L_B64A:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B64E
    *(byte*)(fp - 3) = (*(*(word*)((((*(byte*)&local11 * 10) + ((*(byte*)(fp - 1) - 1) << 1)) + 0xBE8C))))();    // $B661
L_B664:
    if (!((mem_7831 & 1))) goto L_B69E;    // $B669
    play_current_record_theme();    // $B66C
    sub_9C38();    // $B66F
    if (!((sub_B557() || (mem_7845 & 8)))) goto L_B686;    // $B67D
    sub_E0B4();    // $B680
    goto L_B68C;    // $B683
L_B686:
    sub_B34C();    // $B686
L_B68C:
    sub_E04C();    // $B689
    play_record_theme(mem_782F);    // $B68F
    mem_7831 = (mem_7831 & 254);    // $B69B
L_B69E:
    if (*(byte*)(fp - 3)) goto L_B622;    // $B6A1
    if (is_field16_bit7(mem_782F)) goto L_B622;    // $B6AB
    if ((sub_D8BA(mem_782F) ? 0 : 1)) goto L_B622;    // $B6BD
    if (!((sub_D8BA(mem_782F) != mem_782A))) goto L_B61A;    // $B6CB
    goto L_B622;    // $B6CE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B6D1
// (body @ $B6D6)

word sub_B6D1(void) {
    if ((!((!(sub_8F01()) || (((unsigned)*(byte*)((mem_782F + 21)) >= (unsigned)50) || ((unsigned)*(word*)((mem_782F + 8)) < (unsigned)0x0190)))))) return 0;    // $B6F1
    while (((unsigned)*(byte*)(fp - 3) <= (unsigned)mem_7844)) {    // $B751
        if (!(((unsigned)calc_loyalty_pct_div(mem_7D72) < (unsigned)100))) goto L_B74D;    // $B704
        local11 = ((unsigned)(((*(word*)((mem_7D72 + 12)) * 100) - *(word*)((mem_7D72 + 14))) + 99) / (unsigned)100);    // $B71C
        if (((unsigned)local11 > (unsigned)0)) {    // $B720
        sub_8CE8(mem_7D72);    // $B726
        *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local11);    // $B733
        }
L_B745:
        sub_D7F8((mem_7D72 + 14), (local11 * 100), 0x2710);    // $B741
        if (!(!(sub_9DA0()))) return 1;    // $B748
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $B751
    }
    return 0;    // $B761
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B762
// (body @ $B767)

word sub_B762(void) {
    phi_val_b79c = (mem_782F + 2);    // $B76B
    while (local11) {    // $B79C
        local10 = *(word*)((local11 + 12));    // $B771
        mem_7D78 = sub_E20E(*(byte*)((local11 + 16)), local10, mem_7D78, mem_7D76);    // $B783
        mem_7D76 = (mem_7D76 + local10);    // $B78C
        *(word*)((local11 + 12)) = 0;    // $B793
        *(byte*)((local11 + 16)) = 100;    // $B79A
        phi_val_b79c = local11;    // $B79B
        local11 = *(word*)(phi_val_b79c);    // $B79D
    }
    return ((unsigned)mem_7D76 > (unsigned)0);    // $B7A7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B7A8
// (body @ $B7AD)

word sub_B7A8(void) {
    if (mem_7D76) goto L_B7CD;    // $B7B0
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)33) ? 1 : 0)))) return 0;    // $B7C4
    mem_7D78 = 0;    // $B7CA
L_B7CD:
    sub_B762();    // $B7CD
    sub_8CE8(mem_7D72);    // $B7D3
    sub_8DF4(2);    // $B7D8
    sub_8DF4(5);    // $B7DD
    *(byte*)(fp - 5) = 60;    // $B7E3
    phi_val_b833 = (mem_782F + 2);    // $B7EA
    goto L_B833;    // $B7EA
L_B7ED:
    if (*(word*)(local11)) goto L_B7F7;    // $B7EF
    *(byte*)(fp - 5) = 100;    // $B7F4
L_B7F7:
    local10 = sub_F34C(100, sub_D7A8(mem_7D76, *(byte*)(fp - 5)));    // $B809
    *(byte*)((local11 + 16)) = mem_7D78;    // $B811
    *(word*)((local11 + 12)) = local10;    // $B816
    mem_7D76 = (mem_7D76 - local10);    // $B81D
    if (((unsigned)local10 < (unsigned)100)) {    // $B824
    }
L_B832:
    sub_D802((fp - 5), 10, 100);    // $B82E
    phi_val_b833 = local11;    // $B832
L_B833:
    local11 = *(word*)(phi_val_b833);    // $B834
    if (!(((unsigned)mem_7D76 > (unsigned)0))) goto L_B841;    // $B83A
    if (local11) goto L_B7ED;    // $B83E
L_B841:
    return sub_9E14();    // $B844
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B845
// (body @ $B84A)

word sub_B845(void) {
    local10 = sub_D8F0(mem_782F);    // $B851
    local9 = sub_D763(*(word*)((mem_782F + 10)), 2, 5);    // $B85E
    if ((!(((unsigned)local10 <= (unsigned)local9)))) return 0;    // $B862
    if (!(((unsigned)local10 > (unsigned)(sub_D5D1(*(word*)((mem_782F + 12))) * 10)))) goto L_B898;    // $B877
    if ((((unsigned)sub_D7C5(100) >= (unsigned)((unsigned)*(byte*)((mem_782F + 20)) / (unsigned)5)) ? 1 : 0)) return 0;    // $B893
    local11 = sub_F34C(sub_F34C((*(word*)((mem_782F + 10)) - (local10 << 1)), call_in_bank(2, 227, 0xB4DF)), ((unsigned)*(word*)((mem_782F + 8)) / (unsigned)15));    // $B8C0
    if (((unsigned)local11 > (unsigned)10)) {    // $B8C4
    call_in_bank(2, 227, 0xB59C, local11);    // $B8CF
    mem_7D76 = local11;    // $B8D4
    mem_7D78 = 10;    // $B8D8
    return sub_B7A8();    // $B8DE
    }
L_B8DF:
    return 0;    // $B8E0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B8E1
// (body @ $B8E6)

word sub_B8E1(void) {
    while (((unsigned)*(byte*)(fp - 1) <= (unsigned)mem_7844)) {    // $B917
        if (((unsigned)*(byte*)((mem_7D72 + 16)) < (unsigned)100)) {    // $B8F3
        sub_8CE8(mem_7D72);    // $B8F9
        }
L_B90B:
        call_in_bank(2, 227, 0xB553, mem_7D72);    // $B907
        if (!(!(sub_9DA0()))) return 1;    // $B90E
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B917
    }
    return 0;    // $B927
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B928
// (body @ $B92D)

word sub_B928(word arg1) {
    *(byte*)(fp - 3) = *(byte*)((arg1 + 4));    // $B930
    phi_val_b94a = (mem_782F + 2);    // $B937
    while (local11) {    // $B94A
        if ((!(((unsigned)(*(byte*)((local11 + 4)) + 1) >= (unsigned)*(byte*)(fp - 3))))) return local11;    // $B944
        phi_val_b94a = local11;    // $B949
        local11 = *(word*)(phi_val_b94a);    // $B94B
    }
    return 0;    // $B951
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B952
// (body @ $B957)

word sub_B952(void) {
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)90) ? 1 : 0)))) return 0;    // $B968
    local11 = *(word*)((mem_782A + 4));    // $B972
    if (!(*(word*)((mem_782A + 4)))) return 0;    // $B973
    if (!(list_contains(local11, mem_782F))) goto L_B98C;    // $B980
    local10 = sub_B928(local11);    // $B988
    if (sub_B928(local11)) goto L_B98E;    // $B989
L_B98C:
    return 0;    // $B98D
L_B98E:
    *(byte*)((local10 + 4)) = (*(byte*)((local10 + 4)) + 1);    // $B993
    return sub_9E14();    // $B997
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B998
// (body @ $B99D)

word sub_B998(void) {
    local11 = *(word*)((mem_782F + 2));    // $B9A2
    if (is_list_head(local11)) {    // $B9A8
L_B9AB:
    local11 = *(word*)(local11);    // $B9AD
    }
L_B9AE:
    if (!(local11)) return 0;    // $B9AF
    if ((*(byte*)((local11 + 8)) == 100)) goto L_B9AB;    // $B9BA
    if ((list_position_status(local11) == 1)) goto L_B9E3;    // $B9C4
    if (!((((unsigned)sub_D7C5(100) < (unsigned)(120 - *(byte*)((local11 + 8)))) ? 1 : 0))) goto L_B9AB;    // $B9E0
L_B9E3:
    return local11;    // $B9E4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $B9E5
// (body @ $B9EA)

word sub_B9E5(void) {
    if (!(pred_active_undammed(*(word*)((mem_782F + 2))))) return 0;    // $B9F4
    local11 = sub_B998();    // $B9FC
    if (sub_B998()) {    // $B9FD
    if (!(((unsigned)*(byte*)((mem_782F + 23)) > (unsigned)0))) goto L_BA43;    // $BA08
    local10 = 0;    // $BA0C
L_BA0D:
    sub_8CE8(*(word*)((mem_782F + 2)));    // $BA13
    sub_D802((local11 + 8), ((wait_for_button_x6_d183(mem_7844) + sub_9015(local11, local10)) + 1), 100);    // $BA2F
    if (local10) goto L_BA68;    // $BA34
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) - 1);    // $BA3F
    goto L_BA72;    // $BA40
L_BA43:
    local10 = sub_F34C(sub_F34C(*(word*)((mem_782F + 8)), ((100 - *(byte*)((local11 + 8))) * 5)), 100);    // $BA5F
    if (!(((unsigned)local10 < (unsigned)10))) goto L_BA0D;    // $BA63
    return 0;    // $BA67
L_BA68:
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local10);    // $BA71
    }
L_BA72:
    return sub_9E14();    // $BA75
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BA76
// (body @ $BA7B)

word sub_BA76(void) {
    if (*(word*)((mem_782F + 6))) {    // $BA80
    sub_8CE8(mem_7D72);    // $BA86
    if ((((unsigned)sub_D7C5(100) < (unsigned)sub_8720(mem_782F, mem_7D72)) ? 1 : 0)) {    // $BAA5
    local11 = call_in_bank(2, 227, 0xB4B8, mem_782F, mem_7D72);    // $BAB9
    local10 = *(word*)(local11);    // $BABC
    local9 = call_in_bank(2, 224, 0xBAC7, *(word*)((mem_782F + 6)), local11);    // $BACF
    if (local9) goto L_BADC;    // $BAD1
    goto L_BADD;    // $BAD9
L_BADC:
L_BADD:
    *(word*)(local9) = local10;    // $BADE
    }
L_BAEE:
    dismiss_officer(mem_782F, local11);    // $BAEA
    return sub_9DA0();    // $BAF1
    }
L_BAF2:
    return 0;    // $BAF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BAF4
// (body @ $BAF9)

word sub_BAF4(void) {
    if (*(word*)((mem_782F + 4))) {    // $BAFE
    local11 = *(word*)((mem_782F + 4));    // $BB06
    sub_8CE8(mem_7D72);    // $BB0A
    if ((((unsigned)sub_D7C5(100) < (unsigned)sub_8844(local11, mem_7D72, 3)) ? 1 : 0)) {    // $BB28
    }
L_BB36:
    sub_93A3(mem_782F, local11, mem_7D72);    // $BB32
    return sub_9DA0();    // $BB39
    }
L_BB3A:
    return 0;    // $BB3B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BB3C
// (body @ $BB41)

word sub_BB3C(void) {
    if (!(sub_8F01())) goto L_BB65;    // $BB44
    if ((((unsigned)sub_D7C5(100) < (unsigned)(((unsigned)*(byte*)((mem_782F + 23)) / (unsigned)3) + 60)) ? 1 : 0)) {    // $BB62
L_BB65:
    return 0;    // $BB66
    }
L_BB67:
    if (((unsigned)*(word*)((mem_782F + 8)) > (unsigned)0x01F4)) {    // $BB70
    if (((unsigned)*(byte*)((mem_782F + 20)) > (unsigned)70)) {    // $BB7C
    *(byte*)(fp - 1) = sub_F34C((100 - *(byte*)((mem_782F + 23))), sub_D5D1((*(word*)((mem_782F + 8)) / 50)));    // $BB9D
    if (((unsigned)*(byte*)(fp - 1) > (unsigned)0)) {    // $BBA5
    sub_8CE8(mem_7D72);    // $BBAB
    *(byte*)((mem_782F + 23)) = (*(byte*)((mem_782F + 23)) + *(byte*)(fp - 1));    // $BBBB
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - (*(byte*)(fp - 1) * 100));    // $BBCB
    return sub_9DA0();    // $BBCF
    }
    }
    }
L_BBD0:
    return 0;    // $BBD1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BBD2
// (body @ $BBD7)

word sub_BBD2(void) {
    if (!(sub_8F01())) return 0;    // $BBDA
    if (((unsigned)((unsigned)*(word*)((mem_782F + 10)) / (unsigned)5) > (unsigned)sub_D8F0(mem_782F))) {    // $BBF0
    local11 = ((unsigned)*(word*)((mem_782F + 10)) >> 2);    // $BBFA
    local10 = sub_D7A8((0x7530 - *(word*)((mem_782F + 8))), *(byte*)((mem_782F + 24)));    // $BC12
    if (((unsigned)local11 > (unsigned)local10)) {    // $BC16
    local11 = local10;    // $BC1A
    }
L_BC1B:
    if (((unsigned)local11 > (unsigned)200)) {    // $BC20
    sub_8CE8(mem_7D72);    // $BC26
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) + sub_D763(local11, 100, *(byte*)((mem_782F + 24))));    // $BC41
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) - local11);    // $BC4B
    return sub_9DA0();    // $BC4F
    }
    }
L_BC50:
    return 0;    // $BC51
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BC52
// (body @ $BC57)

word sub_BC52(void) {
    local11 = sub_D763(*(word*)((mem_782F + 10)), 2, 3);    // $BC63
    local10 = sub_D8F0(mem_782F);    // $BC6B
    if (((unsigned)*(byte*)((mem_782F + 21)) < (unsigned)100)) {    // $BC75
    if (((unsigned)local11 > (unsigned)(local10 + 20))) {    // $BC7F
    local9 = sub_F34C(100, sub_F34C((120 - *(byte*)((mem_782F + 21))), (local11 - local10)));    // $BC9D
    sub_8CE8(mem_7D72);    // $BCA1
    sub_D802((mem_782F + 21), call_in_bank(2, 227, 0xB46E, mem_7D72, local9), 100);    // $BCBD
    *(word*)((mem_782F + 10)) = (*(word*)((mem_782F + 10)) - local9);    // $BCCA
    return sub_9DA0();    // $BCCE
    }
    }
L_BCCF:
    return 0;    // $BCD0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BCD1
// (body @ $BCD6)

word sub_BCD1(word arg1, word arg2) {
    local11 = (sub_D5D1(*(word*)((mem_782F + 8))) / 2);    // $BCE2
    if ((!(((unsigned)local11 >= (unsigned)((mem_7844 << 1) << 1))))) return 0;    // $BCEC
    sub_D802(arg1, (*(arg2))(mem_7D72, local11), 100);    // $BCFC
    sub_8CE8(mem_7D72);    // $BD03
    *(word*)((mem_782F + 8)) = (*(word*)((mem_782F + 8)) - local11);    // $BD10
    return sub_9DA0();    // $BD14
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BD15
// (body @ $BD1A)

word sub_BD15(void) {
    *(byte*)(fp - 1) = *(byte*)((mem_782F + 22));    // $BD20
    if (!(((unsigned)*(byte*)(fp - 1) < (unsigned)100))) goto L_BD64;    // $BD29
    if (!(((unsigned)*(word*)((mem_782F + 8)) > (unsigned)*(byte*)(fp - 1)))) goto L_BD64;    // $BD37
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)(105 - *(byte*)(fp - 1))) ? 1 : 0)))) return sub_BCD1((mem_782F + 22), 0x9091);    // $BD53
    return 0;    // $BD65
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BD66
// (body @ $BD6B)

word sub_BD66(void) {
    *(byte*)(fp - 1) = *(byte*)((mem_782F + 20));    // $BD71
    if (!(((unsigned)*(byte*)(fp - 1) < (unsigned)100))) goto L_BDB5;    // $BD7A
    if (!(((unsigned)*(word*)((mem_782F + 8)) > (unsigned)*(byte*)(fp - 1)))) goto L_BDB5;    // $BD88
    if ((!((((unsigned)sub_D7C5(100) >= (unsigned)(110 - *(byte*)(fp - 1))) ? 1 : 0)))) return sub_BCD1((mem_782F + 20), 0x90B2);    // $BDA4
    return 0;    // $BDB6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank04.asm sub $BDB7
// (body @ $BDBC)

word sub_BDB7(word arg1) {
    return (*(*(word*)(((*(byte*)&arg1 << 1) + 0xBEAA))))();    // $BDC6
}
