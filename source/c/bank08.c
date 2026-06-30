// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8003
// (body @ $8008)

word sub_8003(word arg1, word arg2) {
    mem_7D09 = *(byte*)&arg2;    // $800B
    return vm_syscall(2, 2, *(byte*)&arg1);    // $8018
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8019
// (body @ $801E)

word sub_8019(word arg1, word arg2, word arg3) {
    return ((*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7E90)) != (((unsigned)(arg1 - 0x73F4) / (unsigned)25) + 1)) || (*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7DF4)) & 47));    // $8058
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8059
// (body @ $805E)

word sub_8059(word arg1, word arg2, word arg3) {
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
// (body @ $80B2)

word sub_80AD(word arg1) {
    if (((unsigned)*(byte*)((mem_7D2C + 17)) < (unsigned)6)) {    // $80BA
    *(byte*)((mem_7D2C + 17)) = (*(byte*)((mem_7D2C + 17)) + 1);    // $80C7
    }
L_80C8:
    if (*(byte*)&arg1) {    // $80CB
    sub_F412(2, 224, 0xAB6F, (*(byte*)((((mem_7920 - 1) << 1) + 0x791A)) + 3), (*(byte*)((((mem_7920 - 1) << 1) + 0x791B)) + 5), 2);    // $80EE
    draw_fmt(0x9A74, *(byte*)((mem_7D2C + 17)));    // $80FC
    wait_blink(1);    // $8101
    sub_F412(2, 224, 0xABFD);    // $810C
    }
L_811B:
    sub_F412(2, 224, 0xABFD);    // $8117
    mem_7D1D = 1;    // $811C
    return 1;    // $811F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8120
// (body @ $8125)

word sub_8120(word arg1) {
    while (arg1) {    // $81EF
        mem_7D2C = arg1;    // $8129
        mem_7D2E = *(word*)(arg1);    // $812E
        sub_99AF(arg1);    // $8132
        mem_7D1A = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $813C
        mem_7D1B = (*(byte*)((arg1 + 18)) & 15);    // $8145
        sub_F412(2, 238, 0xAC49);    // $814F
        sub_F412(2, 238, 0xAC89, arg1);    // $815B
        sub_F412(2, 238, 0xB014, 1);    // $8167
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
        sub_80AD(1);    // $819C
        arg1 = mem_7D2E;    // $81A3
        goto L_81C0;    // $81A4
L_81A7:
        return 1;    // $81A8
L_81A9:
        local11 = (local11 - 1);    // $81AB
L_81C0:
        sub_8003(*(byte*)(((local11 << 1) + 0x9A89)), *(byte*)(((local11 << 1) + 0x9A8A)));    // $81BC
        sub_F412(2, 238, 0xB014, 0);    // $81C8
        if (!(mem_7D1D)) goto L_81E0;    // $81CF
        if (sub_8504()) goto L_81A7;    // $81D5
        arg1 = mem_7D2E;    // $81DB
        mem_7D1D = 0;    // $81DD
L_81E0:
        if (arg1) continue;    // $81E1
        phi_81ea_0 = 224;    // $81E7
        phi_81ea_1 = 0xABFD;    // $81E7
L_81EA:
        sub_F412(2, phi_81ea_0, phi_81ea_1);    // $81EB
    }
    return 0;    // $81F4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $81F5
// (body @ $81FA)

word sub_81F5(word arg1) {
    return (*(byte*)((arg1 + 16)) & 16);    // $8201
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8202
// (body @ $8207)

word sub_8202(void) {
    local11 = 0x7BF5;    // $820A
    goto L_8294;    // $820B
L_820E:
    sub_F412(2, 238, 0xBA88);    // $8215
    *(byte*)(fp - 5) = 0;    // $821A
    local10 = local11;    // $821E
    goto L_826C;    // $821F
L_8222:
    if (!(sub_9241(local10))) goto L_823E;    // $8227
    if (*(byte*)((local10 + 8))) goto L_823E;    // $822D
    if (!(sub_8120(*(word*)((local10 + 4))))) goto L_825F;    // $8238
    goto L_8274;    // $823B
L_823E:
    mem_7F33 = *(byte*)(fp - 5);    // $8241
    vm_syscall(2, 2, 233);    // $8249
    sub_F412(2, 238, 0xB014, 0);    // $8255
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
    sub_88BF();    // $827E
    if (((mem_7D0B != 255))) return 0;    // $8288
    mem_7D1C = (mem_7D1C + 1);    // $8291
L_8294:
    if (((unsigned)mem_7D1C < (unsigned)31)) goto L_820E;    // $829A
    return 1;    // $829E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $829F
// (body @ $82A4)

word sub_829F(void) {
    read_button_p0(0x9A9E);    // $82A7
    vm_syscall(5, 0x9A96);    // $82AF
    sub_F412(2, 238, 0xBB0F);    // $82BA
    mem_7D08 = 255;    // $82C1
    sub_8003(236, 0);    // $82C8
    if (sub_81F5(mem_7BF2)) goto L_82DE;    // $82D3
L_82DE:
    sub_8003(235, 3);    // $82DA
    if ((mem_7D0B == 255)) {    // $82E5
    if (!(sub_8202())) goto L_82F5;    // $82EB
    phi_82f9_0 = 234;    // $82F2
    phi_82f9_1 = 2;    // $82F2
    } else {
    phi_82f9_0 = 235;    // $82F6
    phi_82f9_1 = 2;    // $82F6
    }
L_82F9:
    sub_8003(phi_82f9_0, phi_82f9_1);    // $82F9
    sub_F412(2, 238, 0xB8E8);    // $8304
    return sub_F412(2, 224, 0xABFD);    // $8313
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8314
// (body @ $8319)

word sub_8314(word arg1, word arg2) {
    if (((unsigned)arg1->loyalty < (unsigned)100)) {    // $831F
    if (mem_7F63) {    // $8325
    mem_7F62 = 1;    // $8329
    mem_7F63 = 0;    // $832D
    }
L_8330:
    sub_8761(arg1);    // $8331
    return 1;    // $8336
    }
L_8337:
    *(byte*)(fp - 1) = (*(byte*)&arg2 ? 5 : 30);    // $8343
    *(word*)(fp - 3) = sub_D7C5(sub_D7A8(arg1->loyalty, *(byte*)(fp - 1)));    // $8357
    sub_9020(arg1, sub_D7A8(*(word*)(fp - 3), calc_loyalty_pct(arg1)));    // $8367
    arg1->loyalty = (arg1->loyalty - *(word*)(fp - 3));    // $8373
    sub_F412(2, 238, 0xADB2, arg1);    // $837C
    return 0;    // $8381
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8382
// (body @ $8387)

word sub_8382(word arg1, word arg2, word arg3, word arg4) {
    sub_F412(2, 224, 0xABFD);    // $838E
    sub_8B75(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg4);    // $83A2
    local11 = sub_9857(*(byte*)&arg1, *(byte*)&arg2);    // $83B2
    local10 = sub_9857(*(byte*)&arg3, *(byte*)&arg4);    // $83BF
    if (sub_9225(local10)) {    // $83C5
    if (sub_9225(local11)) goto L_83D6;    // $83CD
    phi_val_83d7 = mem_7844;    // $83D3
    } else {
    phi_val_83d7 = 1;    // $83D6
    }
L_83D7:
    local5 = phi_val_83d7;    // $83D7
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 127);    // $83ED
    *(byte*)(fp - 15) = *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7D58));    // $83FE
    local9 = sub_911E(local11);    // $8406
    local8 = sub_911E(local10);    // $840C
    if (((unsigned)*(byte*)((local11 + 4)) > (unsigned)89)) {    // $8413
    phi_val_8429 = 0;    // $8417
    } else {
    phi_val_8429 = ((-sub_9155(local9, local8, *(byte*)(fp - 15), local5, local10)) * 3);    // $8428
    }
L_8429:
    local7 = phi_val_8429;    // $8429
    local6 = sub_D7A8(sub_F34C(*(word*)((local11 + 12)), local7), calc_loyalty_pct(local11));    // $843E
    sub_9020(local11, local6);    // $8441
    if (((unsigned)*(word*)((local11 + 12)) < (unsigned)local7)) {    // $844A
    mem_7D0C = 1;    // $844E
    sub_8CB8(local11, local10, 1, 0);    // $8455
    sub_8D5B(local11, local10, 0);    // $845C
    return 1;    // $8461
    }
L_8462:
    *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) - local7);    // $8469
    sub_F412(2, 238, 0xADB2, local11);    // $8472
    return 0;    // $8477
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8478
// (body @ $847D)

word sub_8478(word arg1, word arg2, word arg3, word arg4) {
    while (((unsigned)*(byte*)(fp - 5) < (unsigned)3)) {    // $84F8
        *(byte*)&local9 = *(byte*)((((*(byte*)&arg1 * 3) + *(byte*)(fp - 5)) + 0x9AA2));    // $8491
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $8497
        *(byte*)&local10 = *(byte*)&arg3;    // $849D
        if (sub_95FF((fp - 3), &local10, *(byte*)&local9)) {    // $84B0
        if (sub_924F(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 3), *(byte*)&local10)) {    // $84C7
        local11 = sub_9857(*(byte*)(fp - 3), *(byte*)&local10);    // $84D6
        if ((local11 != arg4)) {    // $84DA
        if (sub_8382(*(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 3), *(byte*)&local10)) break;    // $84F1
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
// (body @ $8509)

word sub_8504(void) {
    if ((mem_7D0B != 255)) goto L_852E;    // $8510
    sub_87E0(mem_7D2C);    // $8516
    if (!(sub_F412(2, 238, 0xB5F5))) goto L_852E;    // $8525
L_852E:
    sub_8BE2(1, 3);    // $852A
    return (mem_7D0B != 255);    // $8535
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8536
// (body @ $853B)

word sub_8536(word arg1, word arg2, word arg3) {
    phi_val_8606 = (((*(byte*)&arg3 << 1) << 1) + 0x9AB4);    // $8544
    while (*(byte*)(local11)) {    // $8606
        *(byte*)(fp - 5) = *(byte*)&arg1;    // $854A
        *(byte*)&local9 = *(byte*)&arg2;    // $8550
        if (sub_95FF((fp - 5), &local9, (*(byte*)(local11) - 1))) {    // $8563
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 32)) goto L_8604;    // $8579
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58)) == 6)) goto L_8604;    // $858E
        *(byte*)(fp - 3) = *(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7D58));    // $85A1
        *(byte*)&local10 = sub_9067(*(byte*)(fp - 3));    // $85AC
        if ((*(byte*)((((*(byte*)&local9 * 13) + *(byte*)(fp - 5)) + 0x7DF4)) & 15)) {    // $85C1
        *(byte*)&local10 = sub_908F(*(byte*)&local10, *(byte*)(fp - 5), *(byte*)&local9);    // $85D4
        }
L_85D7:
        if ((((unsigned)sub_D7C5(100) < (unsigned)*(byte*)&local10) ? 1 : 0)) {    // $85EB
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
// (body @ $8612)

word sub_860D(void) {
    goto L_86CC;    // $8613
L_8616:
    goto L_86BD;    // $8617
L_861A:
    if ((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32)) {    // $862D
    sub_F412(2, 238, 0xB60D, *(byte*)(fp - 1), *(byte*)&local11);    // $863F
    } else {
    if (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 64))) goto L_86B9;    // $8659
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) | 32);    // $8671
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 191);    // $8688
    sub_F412(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $8698
    local10 = sub_9857(*(byte*)(fp - 1), *(byte*)&local11);    // $86A8
    if (!(local10)) goto L_86B9;    // $86AA
    }
L_86B9:
    sub_F412(2, 238, 0xADB2, local10);    // $86B5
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
// (body @ $86DD)

word sub_86D8(void) {
    if ((mem_7C25 == 3)) {    // $86E2
    phi_ret_8760 = sub_F412(2, 238, 0xB65B);    // $86F0
    } else {
    goto L_8752;    // $86F4
L_86F7:
    goto L_8743;    // $86F8
L_86FB:
    if (!((*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32))) goto L_873F;    // $870E
    if ((mem_7C26 != 6)) goto L_872F;    // $8716
    sub_F412(2, 238, 0xB60D, *(byte*)(fp - 1), *(byte*)&local11);    // $8728
    goto L_873F;    // $872C
L_872F:
L_873F:
    sub_8536(*(byte*)(fp - 1), *(byte*)&local11, mem_7C26);    // $873B
L_8743:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8743
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)13)) goto L_86FB;    // $874B
L_8752:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8752
    if (((unsigned)*(byte*)&local11 < (unsigned)12)) goto L_86F7;    // $875A
    phi_ret_8760 = sub_860D();    // $875D
    }
L_8760:
    return phi_ret_8760;    // $8760
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8761
// (body @ $8766)

word sub_8761(word arg1) {
    mem_7F62 = 1;    // $8767
    *(byte*)(fp - 1) = sub_F412(2, 244, 0xA82B, arg1);    // $8776
    *(word*)(fp - 3) = *(word*)(((((*(byte*)(fp - 1) & 3) ? 2 : 0) * 9) + 0x7BF9));    // $878D
    *(word*)(fp - 5) = arg1->field_19;    // $8793
    sub_8CB8(arg1, *(word*)(fp - 3), 1, 1);    // $879A
    arg1->field_19 = *(word*)(fp - 5);    // $87A4
    mem_7C98 = *(word*)(fp - 5);    // $87A7
    sub_F412(2, 244, 0xA5AA);    // $87B1
    draw_fmt(0x9ACC, draw_entity_name(arg1, 1));    // $87BF
    read_button_p0(0x9AD0);    // $87C6
    sub_8ABE();    // $87CA
    arg1->field_19 = -1;    // $87D3
    return sub_F412(2, 224, 0xABFD);    // $87DF
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $87E0
// (body @ $87E5)

word sub_87E0(word arg1) {
    if (!(arg1)) return arg1;    // $87E6
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $87F0
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $87F9
    phi_ret_882c = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 32);    // $880F
    if (phi_ret_882c) {    // $880F
    if ((arg1 == mem_7C0B)) {    // $8817
    }
L_8826:
    sub_F412(2, 238, 0xB6F4, 1);    // $8822
    phi_ret_882c = sub_8314(arg1, 0);    // $8828
    }
L_882C:
    return phi_ret_882c;    // $882C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $882D
// (body @ $8832)

word sub_882D(word arg1) {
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
    if (!(sub_F412(2, 238, 0xB957, local10))) goto L_88B8;    // $887E
    sub_F412(2, 244, 0xA5AA);    // $8888
    sub_8DE5(local10);    // $888D
L_88B8:
    sub_8D85(local10, ((unsigned)(*(word*)((((*(byte*)&arg1 ? 0 : 2) * 9) + 0x7BF5)) - 0x71D4) / (unsigned)34), (sub_D7C5(10) + 90));    // $88B4
    phi_val_88b9 = local9;    // $88B8
L_88B9:
    local10 = phi_val_88b9;    // $88B9
    if (local10) goto L_8854;    // $88BB
    return local10;    // $88BE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $88BF
// (body @ $88C4)

word sub_88BF(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $894B
        sub_882D(*(byte*)(fp - 1));    // $88CC
        *(byte*)&local11 = ((*(byte*)(fp - 1) == 1) ? 1 : 32);    // $88DE
        if (((*(byte*)(fp - 1) & 1) == 1)) {    // $88E8
        if ((mem_7C5F & *(byte*)&local11)) goto L_8947;    // $88F4
        if (*(word*)(((*(byte*)(fp - 1) * 9) + 0x7BF9))) {    // $8901
        if (sub_9225(*(word*)(((*(byte*)(fp - 1) * 9) + 0x7BF9)))) goto L_8947;    // $8913
        if ((((unsigned)sub_D7C5(100) < (unsigned)30) ? 1 : 0)) {    // $8927
        if (sub_F412(2, 238, 0xB2BB, *(byte*)(fp - 1))) {    // $8939
        mem_7C5F = (mem_7C5F | *(byte*)&local11);    // $8944
        }
        }
        }
        }
L_8947:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $894B
    }
    sub_F412(2, 238, 0xB847);    // $895D
    if ((((unsigned)sub_D7C5(100) < (unsigned)40) ? 1 : 0)) {    // $8972
    }
L_8980:
    sub_F412(2, 238, 0xB573);    // $897C
    sub_86D8();    // $8980
    return sub_F412(2, 238, 0xB774);    // $898E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $898F
// (body @ $8994)

word sub_898F(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $8999
    *(byte*)&local11 = sub_996C(arg2);    // $89A1
    if ((!((!((*(byte*)(fp - 1) & 1)) || ((*(byte*)&local11 & 1) != 1))))) return 0;    // $89B3
    *(byte*)(fp - 3) = ((*(byte*)(fp - 1) == 1) ? 2 : 8);    // $89C5
    if (!(!((mem_7C5F & *(byte*)(fp - 3))))) return 0;    // $89D1
    return 1;    // $89D7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $89D8
// (body @ $89DD)

word sub_89D8(word arg1, word arg2, word arg3) {
    phi_ret_8abd = *(byte*)&arg3;    // $89E0
    if (phi_ret_8abd) {    // $89E0
    sub_F412(2, 224, 0xABFD);    // $89EA
    *(byte*)(fp - 1) = ((*(byte*)&arg1 == 1) ? 8 : 2);    // $89FB
    phi_val_8a5b = ((*(byte*)&arg1 * 9) + 0x7BF9);    // $8A07
    while (*(word*)(fp - 5)) {    // $8A5B
        *(byte*)&local11 = ((unsigned)*(byte*)((*(word*)(fp - 5) + 18)) >> 4);    // $8A11
        *(byte*)(fp - 3) = (*(byte*)((*(word*)(fp - 5) + 18)) & 15);    // $8A1B
        *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 240);    // $8A34
        *(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) = (*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) | *(byte*)(fp - 1));    // $8A4B
        sub_F412(2, 238, 0xADB2, *(word*)(fp - 5));    // $8A55
        phi_val_8a5b = *(word*)(fp - 5);    // $8A59
        *(word*)(fp - 5) = *(word*)(phi_val_8a5b);    // $8A5C
    }
    sub_F412(2, 244, 0xA5AA);    // $8A6A
    *(word*)(fp - 7) = *(word*)(((*(byte*)&arg1 * 9) + 0x7BF5));    // $8A79
    draw_fmt(0x9AE0, draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg1 * 9) + 0x7BF5))), 1));    // $8A85
    read_button_p0(0x9AE6);    // $8A8C
    *(word*)(fp - 9) = *(word*)(((*(byte*)&arg2 * 9) + 0x7BF5));    // $8A9B
    draw_fmt(0x9AF9, draw_entity_name(*(word*)(*(word*)(((*(byte*)&arg2 * 9) + 0x7BF5))), 1));    // $8AA7
    sub_8ABE();    // $8AAB
    phi_ret_8abd = sub_F412(2, 238, 0xB43F, *(word*)(fp - 7), *(word*)(fp - 9));    // $8AB9
    }
L_8ABD:
    return phi_ret_8abd;    // $8ABD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8ABE
// (body @ $8AC3)

word sub_8ABE(void) {
    return wait_blink(1);    // $8AC8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8AC9
// (body @ $8ACE)

word sub_8AC9(void) {
    *(byte*)&local11 = mem_7D1A;    // $8AD1
    *(byte*)(fp - 3) = mem_7D1B;    // $8AD7
    sub_F412(2, 238, 0xAEBC, &local11, (fp - 3));    // $8AE9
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
// (body @ $8B54)

word sub_8B4F(void) {
    sub_8AC9();    // $8B54
    vm_syscall(14);    // $8B58
    local11 = 0;    // $8B5D
    do {    // $8B5E
        play_sfx(3, 1);    // $8B60
        sub_D646(32, 4);    // $8B67
        local11 = (local11 + 1);    // $8B6D
    } while ((local11 < 5));    // $8B71
    return (local11 < 5);    // $8B74
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8B75
// (body @ $8B7A)

word sub_8B75(word arg1, word arg2, word arg3, word arg4) {
    sub_F412(2, 238, 0xB014, 0);    // $8B82
    goto L_8BCA;    // $8B87
L_8B8A:
    *(byte*)(fp - 3) = 1;    // $8B8B
    goto L_8BBB;    // $8B8F
L_8B92:
    if (*(byte*)(fp - 3)) {    // $8B95
    mem_7D1A = *(byte*)&arg1;    // $8B9B
    phi_val_8bad = *(byte*)&arg2;    // $8BA1
    } else {
    mem_7D1A = *(byte*)&arg3;    // $8BA7
    phi_val_8bad = *(byte*)&arg4;    // $8BAA
    }
L_8BAD:
    mem_7D1B = phi_val_8bad;    // $8BAD
    sub_8B4F();    // $8BB0
    *(byte*)(fp - 3) = 0;    // $8BB4
L_8BBB:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8BBB
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_8B92;    // $8BC3
L_8BCA:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8BCA
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_8B8A;    // $8BD2
    mem_7D1A = *(byte*)&arg1;    // $8BD8
    mem_7D1B = *(byte*)&arg2;    // $8BDE
    return *(byte*)&arg2;    // $8BE1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8BE2
// (body @ $8BE7)

word sub_8BE2(word arg1, word arg2) {
    mem_7D0B = *(byte*)&arg1;    // $8BEA
    mem_7BF4 = *(byte*)&arg2;    // $8BF0
    return *(byte*)&arg2;    // $8BF3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8BF4
// (body @ $8BF9)

word sub_8BF4(word arg1, word arg2) {
    local9 = ((sub_996C(arg1) * 9) + 0x7BF5);    // $8C04
    local11 = *(word*)(arg1);    // $8C07
    local10 = sub_F412(2, 224, 0xBAC7, *(word*)((local9 + 4)), arg1);    // $8C18
    if ((arg1 != mem_7D2C)) goto L_8C25;    // $8C1E
    mem_7D2C = 0;    // $8C22
L_8C25:
    if ((arg1 != mem_7D2E)) goto L_8C31;    // $8C2A
    mem_7D2E = local11;    // $8C2E
L_8C31:
    if (local11) goto L_8C75;    // $8C32
    if (local10) goto L_8C71;    // $8C36
    *(word*)((local9 + 4)) = 0;    // $8C3D
    if (!((*(byte*)&arg2 == 1))) goto L_8C56;    // $8C43
    if ((mem_7D0B != 255)) goto L_8C56;    // $8C4D
L_8C56:
    sub_8BE2(1, 2);    // $8C52
    phi_ret_8cb7 = (*(byte*)&arg2 == 4);    // $8C5B
    if (!(phi_ret_8cb7)) goto L_8CB7;    // $8C5B
    phi_ret_8cb7 = (mem_7D0B == 255);    // $8C65
    if (!(phi_ret_8cb7)) goto L_8CB7;    // $8C65
    phi_ret_8cb7 = sub_8BE2(0, 6);    // $8C6E
    goto L_8CB7;    // $8C6E
L_8C71:
    goto L_8CB5;    // $8C72
L_8C75:
    if (local10) goto L_8CB1;    // $8C76
    *(word*)((local9 + 4)) = local11;    // $8C7D
    if (!((*(byte*)&arg2 == 1))) goto L_8C96;    // $8C83
    if ((mem_7D0B != 255)) goto L_8C96;    // $8C8D
L_8C96:
    sub_8BE2(1, 1);    // $8C92
    if (!((*(byte*)&arg2 == 4))) goto L_8CB4;    // $8C9B
    if ((mem_7D0B != 255)) goto L_8CB4;    // $8CA5
    sub_8BE2(0, 5);    // $8CAA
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
// (body @ $8CBD)

word sub_8CB8(word arg1, word arg2, word arg3, word arg4) {
    if (*(byte*)&arg3) {    // $8CC0
    *(byte*)((arg1 + 16)) = 100;    // $8CC9
    arg1->loyalty = 0;    // $8CCE
    arg1->wealth = 0;    // $8CD3
    }
L_8CD4:
    *(byte*)(fp - 1) = sub_F412(2, 244, 0xA82B, arg1);    // $8CE0
    *(byte*)&local11 = sub_996C(arg2);    // $8CE8
    sub_8BF4(arg1, *(byte*)(fp - 1));    // $8CF0
    if (!(*(byte*)&arg4)) goto L_8D10;    // $8CF7
    if (is_list_head(arg1)) {    // $8CFF
    *(byte*)((sub_D8A3(arg1) + 7)) = (*(byte*)((sub_D8A3(arg1) + 7)) | 128);    // $8D0F
L_8D10:
    sub_F412(2, 238, 0xB4A5, arg1, *(byte*)&local11);    // $8D1C
    return sub_F412(2, 238, 0xB54A, arg1);    // $8D2C
    }
L_8D2D:
    if ((*(word*)((sub_D8A3(arg1) + 4)) == arg1)) {    // $8D36
    *(word*)((sub_D8A3(arg1) + 4)) = 0;    // $8D41
    }
L_8D42:
    sub_F412(2, 224, 0xAAAB, arg1);    // $8D4A
    return sub_F412(2, 238, 0xB54A, arg1);    // $8D5A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8D5B
// (body @ $8D60)

word sub_8D5B(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = (sub_9225(arg2) ? 0 : 1);    // $8D6D
    return sub_F412(2, 238, 0xBB4D, arg1, *(byte*)(fp - 1), *(byte*)&arg3);    // $8D84
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8D85
// (body @ $8D8A)

word sub_8D85(word arg1, word arg2, word arg3) {
    *(byte*)((arg1 + 7)) = *(byte*)&arg2;    // $8D90
    *(byte*)((arg1 + 9)) = 1;    // $8D95
    *(byte*)((arg1 + 8)) = *(byte*)&arg3;    // $8D9C
    return sub_F412(2, 224, 0xA6E2, arg1);    // $8DA9
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8DAA
// (body @ $8DAF)

word sub_8DAA(word arg1, word arg2) {
    local11 = ((*(byte*)&arg2 & 3) ? 0x7C07 : 0x7BF5);    // $8DC0
    local10 = sub_F412(2, 224, 0xBA89, *(word*)((local11 + 4)));    // $8DD0
    *(word*)(local10) = arg1;    // $8DD3
    *(word*)(arg1) = 0;    // $8DD6
    *(byte*)((arg1 + 7)) = ((unsigned)(*(word*)(local11) - 0x71D4) / (unsigned)34);    // $8DE3
    return ((unsigned)(*(word*)(local11) - 0x71D4) / (unsigned)34);    // $8DE4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8DE5
// (body @ $8DEA)

word sub_8DE5(word arg1) {
    if ((*(word*)((sub_D8A3(arg1) + 4)) == arg1)) {    // $8DF3
    *(word*)((sub_D8A3(arg1) + 4)) = 0;    // $8DFE
    }
L_8DFF:
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $8E05
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $8E0E
    *(byte*)(fp - 3) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 15);    // $8E23
    sub_8BF4(arg1, *(byte*)(fp - 3));    // $8E2B
    sub_8DAA(arg1, *(byte*)(fp - 3));    // $8E34
    *(byte*)(fp - 3) = ((*(byte*)(fp - 3) & 3) ? 4 : 1);    // $8E45
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) & 240);    // $8E5E
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7DF4)) | *(byte*)(fp - 3));    // $8E75
    set_cursor_in_window(0, 3);    // $8E78
    draw_fmt(0x9B04, draw_entity_name(arg1, 1));    // $8E86
    read_button_p0(0x9B08);    // $8E8D
    sub_F412(2, 224, 0xABFD);    // $8E98
    sub_F412(2, 238, 0xADB2, arg1);    // $8EA4
    return sub_8ABE();    // $8EAB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8EAC
// (body @ $8EB1)

word sub_8EAC(word arg1) {
    *(word*)(fp - 7) = 0x7BE1;    // $8EB4
    sub_F412(2, 240, 0xB32A);    // $8EBD
    *(byte*)(fp - 1) = 0;    // $8EC2
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) {    // $8F31
        *(byte*)&local11 = sub_F412(2, 224, 0xA8CD, mem_7BF2, *(byte*)((*(byte*)(fp - 3) + 0x78FF)));    // $8EE0
        if ((sub_F412(2, 224, 0xA8CD, mem_7BF2, *(byte*)((*(byte*)(fp - 3) + 0x78FF))) != 255)) {    // $8EE7
        *(word*)(fp - 5) = ((*(byte*)&local11 * 25) + 0x73F4);    // $8EF4
        if ((sub_D8BA(*(word*)(fp - 5)) ? 0 : 1)) goto L_8F1B;    // $8F04
        if ((sub_D8A3(arg1) == sub_D8A3(*(word*)((*(word*)(fp - 5) + 2))))) {    // $8F18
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
// (body @ $8F51)

word sub_8F4C(word arg1) {
    sub_F412(2, 224, 0xAB6F, (*(byte*)((((mem_7920 - 1) << 1) + 0x791A)) + 3), (*(byte*)((((mem_7920 - 1) << 1) + 0x791B)) + 5), 2);    // $8F71
    draw_fmt(0x9B19, arg1);    // $8F79
    return sub_F412(2, 224, 0xABFD);    // $8F88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8F89
// (body @ $8F8E)

word sub_8F89(word arg1) {
    phi_val_8fa6 = (arg1 + 2);    // $8F90
    while (local11) {    // $8FA6
        if (!(!(((*(byte*)((local11 + 3)) & 15) ? 0 : 1)))) return 1;    // $8FA0
        phi_val_8fa6 = local11;    // $8FA5
        local11 = *(word*)(phi_val_8fa6);    // $8FA7
    }
    return 0;    // $8FAD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $8FAE
// (body @ $8FB3)

word sub_8FAE(word arg1, word arg2, word arg3, word arg4) {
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
// (body @ $9025)

word sub_9020(word arg1, word arg2) {
    arg1->wealth = (arg1->wealth - sub_F34C(arg1->wealth, arg2));    // $9035
    return arg1->wealth;    // $9036
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9037
// (body @ $903C)

word sub_9037(word arg1, word arg2) {
    local11 = sub_D7A8(arg1->loyalty, arg2);    // $9045
    return sub_9020(arg1, sub_D7A8(sub_F34C(local11, arg1->loyalty), calc_loyalty_pct(arg1)));    // $9060
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9061
// (body @ $9066)

word sub_9061(void) {
    return ?;    // $9066
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9067
// (body @ $906C)

word sub_9067(word arg1) {
    if ((*(byte*)&arg1 == 4)) {    // $907A
    } else {
    }
L_9086:
    *(byte*)(fp - 1) = (sub_D7C5(10) + *(byte*)((*(byte*)&arg1 + 0x9B1E)));    // $9088
    return *(byte*)(fp - 1);    // $908E
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $908F
// (body @ $9094)

word sub_908F(word arg1, word arg2, word arg3) {
    local10 = sub_9857(*(byte*)&arg2, *(byte*)&arg3);    // $90A0
    if (!(!((!(local10) || !(mem_7D2C))))) return sub_9067(*(byte*)((((*(byte*)&arg3 * 13) + *(byte*)&arg2) + 0x7D58)));    // $90A8
    *(byte*)&local9 = *(byte*)((mem_7D2C + 4));    // $90C6
    *(byte*)(fp - 5) = *(byte*)((local10 + 4));    // $90CC
    if (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 5))) {    // $90D8
    } else {
    }
L_90E8:
    *(byte*)(fp - 7) = (*(byte*)&local9 - *(byte*)(fp - 5));    // $90E8
    local11 = (((unsigned)((101 - *(byte*)(fp - 5)) * *(byte*)&arg1) / (unsigned)100) + ((unsigned)sub_D7C5(*(byte*)(fp - 7)) >> 1));    // $9109
    if (*(byte*)&arg1) goto L_9116;    // $910D
    phi_ret_911d = *(byte*)&arg1;    // $9113
    goto L_911D;    // $9113
L_9116:
    phi_ret_911d = sub_F34C(local11, 100);    // $9119
L_911D:
    return phi_ret_911d;    // $911D
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $911E
// (body @ $9123)

word sub_911E(word arg1) {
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
// (body @ $915A)

word sub_9155(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local10 = *(word*)((arg5 + 12));    // $915E
    if (mem_7D2A) {    // $9162
    *(byte*)(fp - 5) = *(byte*)((mem_7D2A + 18));    // $916B
    if ((arg5 == mem_7D2A)) {    // $9174
    if ((*(byte*)(((((*(byte*)(fp - 5) & 15) * 13) + ((unsigned)*(byte*)(fp - 5) >> 4)) + 0x7D58)) == 6)) {    // $918D
    *(byte*)&arg3 = 7;    // $9191
    }
    }
    }
L_9194:
    local11 = (((((arg1 - arg2) - sub_F34C(local10, sub_D7C5(0x012C))) * 10) / *(word*)(((*(byte*)&arg3 << 1) + 0x9B25))) / arg4);    // $91B7
    if ((local11 >= 0)) {    // $91BB
    phi_ret_91ca = (-(sub_D7C5(30) + 1));    // $91C6
    } else {
    phi_ret_91ca = local11;    // $91C9
    }
L_91CA:
    return phi_ret_91ca;    // $91CA
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $91CB
// (body @ $91D0)

word sub_91CB(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 240);    // $91E6
    *(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) | (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 15));    // $920D
    *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) = (*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 32);    // $9223
    return *(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4));    // $9224
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9225
// (body @ $922A)

word sub_9225(word arg1) {
    return (arg1 && is_province_flag_set(sub_D8A3(arg1)));    // $9240
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9241
// (body @ $9246)

word sub_9241(word arg1) {
    return sub_9225(arg1->town);    // $924E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $924F
// (body @ $9254)

word sub_924F(word arg1, word arg2, word arg3, word arg4) {
    return ((*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7D58)) == 1) && ((*(byte*)((((*(byte*)&arg4 * 13) + *(byte*)&arg3) + 0x7DF4)) & 15) && !(sub_9A1E(*(byte*)&arg1, *(byte*)&arg2, *(byte*)&arg3, *(byte*)&arg4))));    // $929A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $929B
// (body @ $92A0)

word sub_929B(word arg1, word arg2) {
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
    if (!(!(sub_92FB(arg1, arg2)))) return 0;    // $92F4
    return 1;    // $92FA
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $92FB
// (body @ $9300)

word sub_92FB(word arg1, word arg2) {
    *(byte*)(fp - 1) = sub_996C(arg1);    // $9305
    *(byte*)&local11 = sub_996C(arg2);    // $930D
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)3)) {    // $9333
        if ((!((*(byte*)((((*(byte*)(fp - 1) * 3) + *(byte*)(fp - 3)) + 0x7D1E)) != *(byte*)&local11)))) return 1;    // $932A
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $9333
    }
    return 0;    // $933F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $9340
// (body @ $9345)

word sub_9340(word arg1, word arg2, word arg3) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $934B
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $9354
    *(byte*)((arg1 + 18)) = ((*(byte*)&arg2 << 4) | *(byte*)&arg3);    // $9366
    sub_91CB(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)&arg2, *(byte*)&arg3);    // $9377
    sub_F412(2, 238, 0xAED5, *(byte*)(fp - 1), *(byte*)&local11);    // $938A
    sub_F412(2, 238, 0xADB2, arg1);    // $9396
    return wait_for_button(1);    // $939F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank08.asm sub $93A0
// (body @ $93A5)

word sub_93A0(word arg1, word arg2, word arg3, word arg4) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $94D0
        *(byte*)&local11 = *(byte*)&arg1;    // $93AC
        *(byte*)(fp - 3) = *(byte*)&arg2;    // $93B2
        if (sub_95FF(&local11, (fp - 3), *(byte*)(fp - 1))) {    // $93C5
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7D58)) == 6)) goto L_94CC;    // $93DA
        if ((*(byte*)((((*(byte*)(fp - 3) * 13) + *(byte*)&local11) + 0x7DF4)) & 15)) {    // $93EF
        if (sub_9A1E(*(byte*)&arg3, *(byte*)&arg4, *(byte*)&local11, *(byte*)(fp - 3))) goto L_94CC;    // $9406
        *(word*)(fp - 5) = sub_9857(*(byte*)&local11, *(byte*)(fp - 3));    // $9415
        if (((unsigned)*(byte*)((*(word*)(fp - 5) + 4)) < (unsigned)*(byte*)((mem_7D2C + 4)))) {    // $9423
        if ((((unsigned)sub_D7C5(100) < (unsigned)50) ? 1 : 0)) {    // $9437
        sub_F412(2, 238, 0xAED5, *(byte*)&local11, *(byte*)(fp - 3));    // $9449
        sub_91CB(*(byte*)&local11, *(byte*)(fp - 3), *(byte*)&arg1, *(byte*)&arg2);    // $945D
        *(byte*)((*(word*)(fp - 5) + 18)) = ((*(byte*)&arg1 << 4) | *(byte*)&arg2);    // $9471
        if (!((*(byte*)((((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7DF4)) & 32))) goto L_9493;    // $9485
        if (sub_8314(*(word*)(fp - 5), 1)) {    // $948F
        return sub_8314(*(word*)(fp - 5), 1);    // $9492
L_9493:
        }
L_94A0:
        sub_F412(2, 238, 0xADB2, *(word*)(fp - 5));    // $949C
        return sub_8478(sub_F412(2, 238, 0xB382, *(byte*)&local11, *(byte*)(fp - 3), *(byte*)&arg1, *(byte*)&arg2), *(byte*)&arg1, *(byte*)&arg2, mem_7D2C);    // $94CB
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
// (body @ $94E1)

word sub_94DC(word arg1, word arg2, word arg3) {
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
    if (!(!(sub_F412(2, 244, 0xA8BC, *(byte*)(fp - 3), *(byte*)&local10, *(byte*)((arg1 + 17)))))) return 0;    // $9572
    if (*(byte*)&arg3) goto L_958D;    // $957A
L_958D:
    sub_F412(2, 238, 0xB229, *(byte*)&local9, 1);    // $9589
    *(byte*)(fp - 5) = *(byte*)((*(byte*)((((*(byte*)&local10 * 13) + *(byte*)(fp - 3)) + 0x7D58)) + 0x9B36));    // $95A2
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) - *(byte*)(fp - 5));    // $95AF
    sub_9340(arg1, *(byte*)(fp - 3), *(byte*)&local10);    // $95B9
    if (*(byte*)(fp - 7)) {    // $95C0
    }
L_95D7:
    sub_93A0(*(byte*)(fp - 1), *(byte*)&local11, *(byte*)(fp - 3), *(byte*)&local10);    // $95D3
    if (sub_97CA(*(byte*)(fp - 3), *(byte*)&local10, 0)) {    // $95E4
    sub_8478(*(byte*)&arg2, *(byte*)(fp - 3), *(byte*)&local10, arg1);    // $95F4
    return 0;    // $95F9
    }
L_95FA:
    mem_7D1D = 1;    // $95FB
    return 1;    // $95FE
}
