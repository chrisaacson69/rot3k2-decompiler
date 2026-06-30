// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8003
// $8003 conquest_entry
// (body @ $8008)

word conquest_entry(void) {
    *(byte*)(fp - 1) = vm_syscall(4, 2);    // $800E
    vm_syscall(3, 2, 240);    // $8016
    if ((screen_state == 4)) {    // $801F
    process_conquest();    // $8022
    } else {
    }
L_802B:
    sub_A2B8();    // $8028
    return vm_syscall(3, 2, *(byte*)(fp - 1));    // $8035
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8036
// $8036 merge_officer_list
// (body @ $803B)

word merge_officer_list(word arg1, word arg2) {
    *(byte*)(fp - 1) = 0;    // $803C
    if (*(word*)(arg1)) {    // $8041
    if (arg1->list_next) {    // $8047
    local10 = find_officer_liege(*(word*)(arg1), arg1->list_next);    // $8055
    if (find_officer_liege(*(word*)(arg1), arg1->list_next)) goto L_8063;    // $8056
    local10 = work_record;    // $805C
    phi_val_8080 = 0xA784;    // $8060
    goto L_8080;    // $8060
L_8063:
    if ((get_province_owner(local10) ? 0 : 1)) {    // $8070
    if (conquest_is_player) {    // $8076
    *(byte*)(fp - 1) = 1;    // $807A
    }
    }
L_807D:
    phi_val_8080 = 0xAA33;    // $807D
L_8080:
    local8 = phi_val_8080;    // $8080
    }
    }
L_8081:
    *(byte*)&local11 = 0;    // $8082
    while (arg2) {    // $80C2
        local9 = *(word*)(arg2);    // $808A
        if ((local8 == 0xAA33)) {    // $8090
        if (((*(byte*)((local10 + 15)) != 255) ? 1 : 0)) goto L_80AE;    // $80A2
        arg2->troops = ((unsigned)arg2->troops / (unsigned)100);    // $80AD
        }
L_80AE:
        call_in_bank(2, 224, local8, local10, arg2);    // $80B5
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $80BD
        arg2 = local9;    // $80C1
    }
    if (*(byte*)(fp - 1)) {    // $80C9
    }
L_80D8:
    draw_province_owner_sprite(local10);    // $80D4
    return *(byte*)&local11;    // $80DB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $80DC
// $80DC move_captives_to_province
// (body @ $80E1)

word move_captives_to_province(void) {
    local10 = *(word*)((attacker_bucket + 4));    // $80E6
    if (!(*(word*)((work_record + 2)))) goto L_811D;    // $80EC
    local11 = list_tail(*(word*)((work_record + 2)));    // $8100
    if (!(is_list_head(*(word*)((work_record + 2))))) goto L_8112;    // $810B
    goto L_8122;    // $810F
L_8112:
    *(word*)(local11) = *(word*)(local10);    // $8115
    *(word*)(local10) = *(word*)((work_record + 2));    // $811C
L_811D:
L_8122:
    *(word*)((work_record + 2)) = local10;    // $8123
    return local10;    // $8124
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8125
// $8125 prepend_officer
// (body @ $812A)

word prepend_officer(word arg1) {
    local11 = list_tail(*(word*)((work_record + 2)));    // $813B
    if (is_list_head(arg1)) {    // $8141
    *(word*)(local11) = *(word*)(arg1);    // $8147
    *(word*)(arg1) = *(word*)((work_record + 2));    // $814E
    } else {
    }
L_8158:
    *(word*)(local11) = arg1;    // $8159
    return arg1;    // $815A
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $815B
// $815B return_grid_units
// (body @ $8160)

word return_grid_units(void) {
    while (((unsigned)*(byte*)&local11 < (unsigned)6)) {    // $8192
        if (*(word*)((((conquest_side_flag * 12) + (*(byte*)&local11 << 1)) + 0x7C2D))) {    // $8175
        }
L_818E:
        prepend_officer(*(word*)((((conquest_side_flag * 12) + (*(byte*)&local11 << 1)) + 0x7C45)));    // $818A
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8192
    }
    return ((unsigned)*(byte*)&local11 < (unsigned)6);    // $819D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $819E
// $819E consolidate_province_officers
// (body @ $81A3)

word consolidate_province_officers(void) {
    move_captives_to_province();    // $81A3
    return_grid_units();    // $81A6
    phi_val_81ba = (work_record + 2);    // $81AD
    while (local11) {    // $81BA
        *(word*)((local11 + 12)) = ((unsigned)*(word*)((local11 + 12)) / (unsigned)100);    // $81B8
        phi_val_81ba = local11;    // $81B9
        local11 = *(word*)(phi_val_81ba);    // $81BB
    }
    return local11;    // $81C0
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $81C1
// $81C1 relink_rice_record_15
// (body @ $81C6)

word relink_rice_record_15(word arg1, word arg2) {
    local11 = *(word*)(arg1);    // $81C8
    local10 = list_find(arg2->field_6, arg1);    // $81D9
    if (local10) goto L_81E4;    // $81DB
    goto L_81E5;    // $81E1
L_81E4:
L_81E5:
    *(word*)(local10) = local11;    // $81E6
    return local11;    // $81E7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $81E8
// $81E8 bucket_officer
// (body @ $81ED)

word bucket_officer(word arg1) {
    if (!((get_officer_liege(arg1) == conquest_attacker))) goto L_820F;    // $81F6
    if (*(word*)((attacker_bucket + 4))) goto L_8208;    // $81FE
    phi_push_8246 = (attacker_bucket + 4);    // $8205
    goto L_8246;    // $8205
L_8208:
    phi_val_8239 = (attacker_bucket + 4);    // $820C
    goto L_8239;    // $820C
L_820F:
    if (*(word*)((attacker_bucket + 6))) goto L_821E;    // $8214
    phi_push_8246 = (attacker_bucket + 6);    // $821B
    goto L_8246;    // $821B
L_821E:
    if (is_list_head(arg1)) {    // $8223
    *(word*)(arg1) = *(word*)((attacker_bucket + 6));    // $822C
    *(word*)((attacker_bucket + 6)) = arg1;    // $8233
    return arg1;    // $8234
    }
L_8235:
    phi_val_8239 = (attacker_bucket + 6);    // $8238
L_8239:
    phi_push_8246 = list_tail(*(word*)(phi_val_8239));    // $8242
L_8246:
    *(word*)(phi_push_8246) = arg1;    // $8248
    *(word*)(arg1) = 0;    // $824B
    return 0;    // $824C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $824D
// $824D distribute_officers
// (body @ $8252)

word distribute_officers(word arg1) {
    if (!(arg1)) return arg1;    // $8253
    phi_val_826c = arg1->field_6;    // $825A
    while (local11) {    // $826C
        local10 = *(word*)(local11);    // $825F
        relink_rice_record_15(local11, arg1);    // $8262
        bucket_officer(local11);    // $8267
        phi_val_826c = local10;    // $826B
        local11 = phi_val_826c;    // $826C
    }
    return local11;    // $8271
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8272
// $8272 extract_faction_officers
// (body @ $8277)

word extract_faction_officers(word arg1, word arg2) {
    if (!(arg1->list_next)) return arg1->list_next;    // $827A
    if (arg1->general) goto L_8288;    // $8281
    phi_val_8297 = 0;    // $8285
    goto L_8297;    // $8285
L_8288:
    phi_val_8297 = list_tail(arg1->general);    // $8293
L_8297:
    local11 = phi_val_8297;    // $8297
    phi_val_82c6 = arg2->field_6;    // $829B
    while (local10) {    // $82C6
        local9 = *(word*)(local10);    // $82A0
        if ((get_officer_liege(local10) == *(word*)(arg1))) {    // $82AB
        if (local11) goto L_82BA;    // $82AF
        arg1->general = local10;    // $82B6
        phi_val_82be = local10;    // $82B7
        goto L_82BE;    // $82B7
L_82BA:
        *(word*)(local11) = local10;    // $82BC
        phi_val_82be = local10;    // $82BD
L_82BE:
        local11 = phi_val_82be;    // $82BE
        }
L_82C5:
        relink_rice_record_15(local10, arg2);    // $82C1
        phi_val_82c6 = local9;    // $82C5
        local10 = phi_val_82c6;    // $82C6
    }
    phi_ret_82d2 = local11;    // $82CC
    if (phi_ret_82d2) {    // $82CC
    *(word*)(local11) = 0;    // $82D1
    phi_ret_82d2 = 0;    // $82D1
    }
L_82D2:
    return phi_ret_82d2;    // $82D2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $82D3
// $82D3 compute_conquest_mode
// (body @ $82D8)

word compute_conquest_mode(void) {
    *(byte*)(fp - 1) = mem_7C5F;    // $82DB
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) & 10);    // $82E4
    if ((conquest_side_flag != 1)) goto L_82FB;    // $82EC
    if ((*(byte*)(fp - 1) & 8)) {    // $82F4
    goto L_830D;    // $82F8
L_82FB:
    *(byte*)(fp - 1) = ((unsigned)*(byte*)(fp - 1) >> 1);    // $8301
    if ((*(byte*)(fp - 1) & 4)) {    // $8309
L_830D:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) | 2);    // $8312
    }
    }
L_8315:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) & 3);    // $831B
    mem_7C5F = *(byte*)(fp - 1);    // $8321
    return *(byte*)(fp - 1);    // $8324
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8325
// $8325 merge_officers_by_mode
// (body @ $832A)

word merge_officers_by_mode(void) {
    *(byte*)&local10 = 0;    // $832B
    compute_conquest_mode();    // $832E
    switch (mem_7C5F) {    // $8334
    case 0:
        local11 = defender_bucket;    // $8346
        *(byte*)(fp - 3) = 0;    // $8348
        while (((unsigned)*(byte*)(fp - 3) < (unsigned)2)) {    // $836A
            extract_faction_officers((attacker_bucket + 9), local11);    // $8354
            distribute_officers(local11);    // $8359
            *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8361
            local11 = (local11 + 9);    // $8367
        }
        consolidate_province_officers();    // $8372
        local11 = (attacker_bucket + 9);    // $8379
        if (*(word*)((local11 + 2))) {    // $837D
        *(byte*)&local10 = merge_officer_list(local11, *(word*)((local11 + 4)));    // $8389
        }
L_838C:
        phi_push_8390 = (defender_bucket + 6);    // $838F
L_8390:
        *(word*)(phi_push_8390) = 0;    // $8392
L_8396:
        phi_push_8397 = (defender_bucket + 15);    // $8396
L_8397:
        *(word*)(phi_push_8397) = 0;    // $8399
    default:
        if ((conquest_side_flag == 1)) goto L_83C8;    // $839F
        unlink_officer_from_list(conquest_attacker, work_record);    // $83AF
L_83C4:
        link_officer_into_province(conquest_attacker, work_record);    // $83C0
        return *(byte*)&local10;    // $83C7
L_83C8:
        link_officer_into_province(conquest_attacker, work_record);    // $83D5
        if (!(conquest_is_player)) goto L_83C4;    // $83DC
        draw_province_owner_sprite(work_record);    // $83E9
        goto L_83C4;    // $83ED
    case 1:
        distribute_officers((attacker_bucket + 9));    // $83F5
        local11 = defender_bucket;    // $83FC
        *(byte*)(fp - 3) = 0;    // $83FE
        while (((unsigned)*(byte*)(fp - 3) < (unsigned)2)) {    // $8416
            distribute_officers(local11);    // $8405
            *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $840D
            local11 = (local11 + 9);    // $8413
        }
        consolidate_province_officers();    // $841E
        *(word*)((defender_bucket + 6)) = 0;    // $8427
        phi_push_8390 = (attacker_bucket + 15);    // $842C
        goto L_8390;    // $842C
    case 2:
        extract_faction_officers((defender_bucket + 9), defender_bucket);    // $8437
        local11 = defender_bucket;    // $843E
        *(byte*)(fp - 3) = 0;    // $8440
        while (((unsigned)*(byte*)(fp - 3) < (unsigned)2)) {    // $8462
            extract_faction_officers((attacker_bucket + 9), local11);    // $844C
            distribute_officers(local11);    // $8451
            *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8459
            local11 = (local11 + 9);    // $845F
        }
        consolidate_province_officers();    // $846A
        merge_officer_list((defender_bucket + 9), *(word*)((defender_bucket + 13)));    // $8478
        *(byte*)&local10 = merge_officer_list((attacker_bucket + 9), *(word*)((attacker_bucket + 13)));    // $848B
        phi_push_8397 = (defender_bucket + 6);    // $8492
        goto L_8397;    // $8492
    case 3:
        extract_faction_officers((defender_bucket + 9), defender_bucket);    // $849D
        local11 = defender_bucket;    // $84A4
        *(byte*)(fp - 3) = 0;    // $84A6
        while (((unsigned)*(byte*)(fp - 3) < (unsigned)2)) {    // $84BE
            distribute_officers(local11);    // $84AD
            *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $84B5
            local11 = (local11 + 9);    // $84BB
        }
        distribute_officers((attacker_bucket + 9));    // $84CB
        consolidate_province_officers();    // $84CF
        merge_officer_list((defender_bucket + 9), *(word*)((defender_bucket + 13)));    // $84DD
        *(word*)((defender_bucket + 6)) = 0;    // $84E7
        goto L_8396;    // $84EB
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $84EE
// $84EE format_officer_name1
// (body @ $84F3)

word format_officer_name1(word arg1) {
    local10 = 0xA544;    // $84F6
    local11 = *(word*)(arg1);    // $84F9
    phi_ret_8515 = *(word*)(arg1);    // $84FA
    if (phi_ret_8515) {    // $84FA
    strcat(0x7E0E, local10);    // $8501
    phi_ret_8515 = strcat(0x7E0E, draw_entity_name(*(word*)(local11), 0));    // $8511
    }
L_8515:
    return phi_ret_8515;    // $8515
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8516
// $8516 format_officer_name2
// (body @ $851B)

word format_officer_name2(word arg1) {
    local10 = 0xA54A;    // $851E
    local11 = *(word*)(arg1);    // $8521
    phi_ret_853d = *(word*)(arg1);    // $8522
    if (phi_ret_853d) {    // $8522
    strcat(0x7E0E, local10);    // $8529
    phi_ret_853d = strcat(0x7E0E, draw_entity_name(*(word*)(local11), 0));    // $8539
    }
L_853D:
    return phi_ret_853d;    // $853D
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $853E
// $853E draw_conquest_window
// (body @ $8543)

word draw_conquest_window(void) {
    vm_syscall(7, 2, 21, 28, 6, 0, 0);    // $854C
    return read_button_p0(0xA54D);    // $8557
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8558
// $8558 draw_commander_name
// (body @ $855D)

word draw_commander_name(word arg1) {
    *(byte*)&local10 = 0;    // $855E
    local11 = *(word*)(arg1);    // $8563
    if ((*(word*)((*(word*)(local11) + 19)) == 1)) {    // $856C
    *(word*)((*(word*)(local11) + 19)) = mem_7C98;    // $8577
    *(byte*)&local10 = 1;    // $8579
    }
L_857C:
    local9 = draw_entity_name(*(word*)(local11), 0);    // $8584
    if (*(byte*)&local10) {    // $8588
    *(word*)((*(word*)(local11) + 19)) = -1;    // $8592
    }
L_8593:
    strcpy(0x7E0E, local9);    // $8597
    local8 = (16 - ((unsigned)strlen(0x7E0E) >> 1));    // $85A9
    *(byte*)(fp - 3) = ((local11 == conquest_attacker) ? 1 : 0);    // $85B7
    switch (mem_7C5F) {    // $85BD
    case 0:
L_85CD:
    default:
L_85D3:
        format_officer_name1((arg1 + 9));    // $85CF
        if (conquest_is_player) goto L_85F9;    // $85D6
        clear_render_state();    // $85D9
        cursor_x = local8;    // $85DD
        set_cursor_clamped(local8, 12);    // $85E2
        draw_fmt_mode1(0x7E0E);    // $85E9
L_85F9:
        draw_conquest_window();    // $85F9
        phi_8643_0 = 0xA581;    // $8606
        draw_fmt_mode1(0x7E0E);    // $85FF
        goto L_8643;    // $8606
    case 1:
        if (*(byte*)(fp - 3)) goto L_85D3;    // $860C
L_8616:
        format_officer_name2((arg1 + 9));    // $8612
        goto L_85CD;    // $8619
    case 2:
        if (!((*(byte*)(fp - 3) == 1))) goto L_85D3;    // $8621
L_862B:
        format_officer_name2((arg1 + 9));    // $8627
        goto L_85CD;    // $862E
    case 3:
        if (!((*(byte*)(fp - 3) == 1))) goto L_8616;    // $8636
        goto L_862B;    // $8639
    }
    cursor_x = ((local11 == conquest_attacker) ? (*(byte*)(fp - 3) == 1) : 2);    // $863D
    phi_8643_0 = 0xA584;    // $8640
L_8643:
    read_button_p0(phi_8643_0);    // $8643
    if ((local11 == conquest_attacker)) {    // $864C
    phi_8658_0 = mem_A555;    // $8652
    } else {
    phi_8658_0 = mem_A557;    // $8655
    }
L_8658:
    draw_fmt_mode1(phi_8658_0);    // $8658
    wait_for_button_x6(30);    // $865E
    phi_ret_866b = conquest_is_player;    // $8665
    if (phi_ret_866b) {    // $8665
    phi_ret_866b = draw_conquest_window();    // $8668
    }
L_866B:
    return phi_ret_866b;    // $866B
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $866C
// $866C draw_conquest_result
// (body @ $8671)

word draw_conquest_result(void) {
    *(byte*)&local11 = 0;    // $8672
    *(byte*)(fp - 1) = is_province_flag_set(conquest_attacker);    // $867C
    if ((*(word*)((*(word*)(conquest_defender) + 19)) == 1)) {    // $8689
    *(word*)((*(word*)(conquest_defender) + 19)) = mem_7C98;    // $8696
    *(byte*)&local11 = 1;    // $8698
    }
L_869B:
    local10 = draw_entity_name(*(word*)(conquest_defender), 0);    // $86A5
    if (((battle_outcome != 3) || !(*(byte*)(fp - 1)))) {    // $86B1
    }
L_86BC:
    strcpy(0x7E0E, local10);    // $86B8
    local9 = (16 - ((unsigned)strlen(0x7E0E) >> 1));    // $86CA
    if (*(byte*)&local11) {    // $86CE
    *(byte*)&local11 = 0;    // $86DC
    }
L_86DF:
    switch (battle_outcome) {    // $86E2
        case 0: goto L_86F7;    // $86E2
        case 1: goto L_871F;    // $86E2
        case 2: goto L_878C;    // $86E2
        case 3: goto L_87AE;    // $86E2
        case 4: goto L_86F7;    // $86E2
        case 5: goto L_871F;    // $86E2
        case 6: goto L_878C;    // $86E2
        default: goto L_8708;    // $86E2
    }    // $86E2
L_86F7:
    strcat(0x7E0E, 0xA587);    // $86FD
    local9 = (local9 - 1);    // $8703
    phi_val_8705 = 8;    // $8704
L_8705:
    cursor_x = phi_val_8705;    // $8705
L_8708:
    clear_render_state();    // $8708
    set_cursor_clamped(local9, 12);    // $870D
    draw_fmt_mode1(0x7E0E);    // $8714
    return wait_for_button_x6(30);    // $871E
L_871F:
    strcat(0x7E0E, 0xA59B);    // $8725
    local9 = (local9 - 1);    // $872B
    if ((*(word*)((attacker_bucket + 6)) == *(word*)(conquest_defender))) {    // $8738
    strcat(0x7E0E, 0xA59F);    // $8741
    cursor_x = 7;    // $8746
    } else {
    cursor_x = 5;    // $874D
    if ((battle_outcome != 1)) goto L_875E;    // $8755
    phi_8761_0 = 0xA5A5;    // $875B
    goto L_8761;    // $875B
L_875E:
    phi_8761_0 = 0xA5AF;    // $875E
L_8761:
    }
L_8768:
    strcat(0x7E0E, phi_8761_0);    // $8764
    if (!(*(byte*)(fp - 1))) goto L_877B;    // $876B
    strcat(0x7E0E, 0xA5B9);    // $8774
    goto L_8708;    // $8778
L_877B:
    strcat(0x7E0E, 0xA5C7);    // $8781
    phi_val_8705 = (cursor_x + 4);    // $8789
    goto L_8705;    // $8789
L_878C:
    if (!(*(byte*)(fp - 1))) goto L_87A0;    // $878F
L_879C:
    strcat(0x7E0E, 0xA5CD);    // $8798
    phi_val_8705 = 5;    // $879D
    goto L_8705;    // $879D
L_87A0:
    strcat(0x7E0E, 0xA5E6);    // $87A6
    phi_val_8705 = 11;    // $87AB
    goto L_8705;    // $87AB
L_87AE:
    if (!(*(byte*)(fp - 1))) goto L_87C3;    // $87B1
    strcpy(0x7E0E, 0xA5F3);    // $87BA
    local9 = 6;    // $87BF
    goto L_8708;    // $87C0
L_87C3:
    strcat(0x7E0E, 0xA609);    // $87C9
    local9 = (local9 + -5);    // $87D0
    goto L_879C;    // $87D1
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $87D4
// $87D4 setup_conquest_sides
// (body @ $87D9)

word setup_conquest_sides(void) {
    *(word*)(fp - 3) = 0x7C07;    // $87DC
    *(word*)(fp - 5) = 0x7BF5;    // $87E1
    *(word*)(fp - 9) = conquest_target_prov;    // $87E6
    *(word*)(fp - 11) = battle_side_records;    // $87EB
    if (is_province_flag_set(*(word*)(fp - 9))) goto L_8808;    // $87F3
    if (is_province_flag_set(*(word*)(fp - 11))) {    // $87FC
    *(word*)(fp - 7) = *(word*)(fp - 5);    // $8801
    } else {
    *(word*)(fp - 7) = *(word*)(fp - 3);    // $880A
    }
L_880E:
    *(word*)(fp - 13) = *(word*)(fp - 9);    // $880E
    if (((unsigned)battle_outcome < (unsigned)4)) {    // $8815
    conquest_attacker = *(word*)(fp - 9);    // $881A
    conquest_defender = *(word*)(fp - 11);    // $881F
    conquest_side_flag = 1;    // $8823
    attacker_bucket = *(word*)(fp - 3);    // $8828
    phi_val_8845 = *(word*)(fp - 5);    // $882D
    } else {
    conquest_attacker = *(word*)(fp - 11);    // $8832
    conquest_defender = *(word*)(fp - 9);    // $8837
    conquest_side_flag = 0;    // $883B
    attacker_bucket = *(word*)(fp - 5);    // $8840
    phi_val_8845 = *(word*)(fp - 3);    // $8843
    }
L_8845:
    defender_bucket = phi_val_8845;    // $8845
    detach_conquered_officer();    // $8848
    *(byte*)(fp - 1) = merge_officers_by_mode();    // $884E
    if ((*(word*)(*(word*)(fp - 7)) == conquest_attacker)) {    // $8858
    phi_8861_0 = 15;    // $885C
    } else {
    phi_8861_0 = 16;    // $885F
    }
L_8861:
    play_music_track(phi_8861_0);    // $8861
    set_sound_param_wrap(0);    // $8866
    if (conquest_is_player) {    // $886D
    draw_window_msg_df12();    // $8870
    draw_commander_name(*(word*)(fp - 7));    // $8875
    do {    // $8879
    } while (audio_is_playing_wrap());    // $887C
    draw_window_msg_df12();    // $887F
    } else {
    clear_render_state();    // $8885
    vm_syscall(18, 0, 0, 0, 0);    // $888E
    mem_7C8A = 0;    // $8893
    load_palette_set(0);    // $8897
    draw_conquest_result();    // $889B
    draw_commander_name(*(word*)(fp - 7));    // $88A0
    do {    // $88A4
    } while (audio_is_playing_wrap());    // $88A7
    clear_render_state();    // $88AA
    }
L_88B8:
    enter_strategic_map();    // $88B4
    set_text_color_clamp3(7);    // $88B9
    return *(byte*)(fp - 1);    // $88C0
    }
    }
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $88C1
// $88C1 clear_conquest_state
// (body @ $88C6)

word clear_conquest_state(void) {
    conquest_attacker = 0;    // $88C7
    conquest_defender = 0;    // $88CB
    conquest_side_flag = 0;    // $88CF
    attacker_bucket = 0;    // $88D3
    defender_bucket = 0;    // $88D7
    return 0;    // $88DA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $88DB
// $88DB process_conquest
// (body @ $88E0)

word process_conquest(void) {
    clear_conquest_state();    // $88E0
    conquest_is_player = (battle_outcome & 128);    // $88EA
    if (!((battle_outcome & 128))) goto L_88FA;    // $88ED
    battle_outcome = (battle_outcome & 127);    // $88F7
L_88FA:
    *(byte*)((work_record + 15)) = 255;    // $8902
    *(byte*)(fp - 1) = setup_conquest_sides();    // $8906
    process_captives();    // $8909
    transfer_captured_commander();    // $890C
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + redistribute_captured_units());    // $8917
    reset_province_postbattle();    // $891A
    reward_coop_allies();    // $891D
    if (!(*(byte*)(fp - 1))) goto L_892E;    // $8923
L_892E:
    transfer_spoils(*(byte*)(fp - 1));    // $892A
    if ((conquest_attacker != conquest_target_prov)) goto L_894C;    // $8935
    if (!(is_province_flag_set(conquest_attacker))) goto L_894C;    // $893F
L_894C:
    maybe_surrender_event(conquest_attacker, work_record);    // $8948
    close_window();    // $8953
    return vm_syscall(5, 0xA62D);    // $895F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8960
// $8960 set_province_governor
// (body @ $8965)

word set_province_governor(word arg1, word arg2) {
    local11 = conquest_defender;    // $8968
    local9 = draw_entity_name(arg1, 0);    // $896F
    *(byte*)&local10 = ((unsigned)(local11 - 0x71D4) / (unsigned)34);    // $8978
    select_record(arg1);    // $8983
    if (*(word*)(local11)) {    // $8989
    *(byte*)(((((unsigned)(arg2 - 0x71D4) / (unsigned)34) + local11) + 14)) = 100;    // $899A
    *(byte*)((local11 + 9)) = ((unsigned)(arg2 - 0x71D4) / (unsigned)34);    // $89A6
    phi_ret_89ad = ((unsigned)(arg2 - 0x71D4) / (unsigned)34);    // $89A7
    } else {
    phi_ret_89ad = transfer_eliminated_holdings();    // $89AA
    }
L_89AD:
    return phi_ret_89ad;    // $89AD
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $89AE
// $89AE draw_conquest_summary
// (body @ $89B3)

word draw_conquest_summary(word arg1) {
    draw_fmt_mode1_c69d(0xA636, draw_record_icon(work_record, 0), (((unsigned)(work_record - 0x73F4) / (unsigned)25) + 1));    // $89CB
    local11 = *(word*)(arg1);    // $89D2
    draw_face_or_icon(70, 12, get_entity_namefield_word(*(word*)(arg1), 1));    // $89E3
    set_cursor_xy_signed(38, 40);    // $89EB
    draw_fmt_mode1(0xA64A);    // $89F2
    if ((arg1 == conquest_attacker)) {    // $89FB
    phi_8a07_0 = 0xA64F;    // $8A01
    } else {
    phi_8a07_0 = 0xA653;    // $8A04
    }
L_8A07:
    draw_fmt_mode1_c69d(phi_8a07_0);    // $8A07
    draw_fmt_mode1_c69d(0xA659, draw_entity_name(local11, 0));    // $8A15
    draw_fmt_mode1(0xA662);    // $8A1C
    draw_fmt(0xA667, draw_entity_name(local11, 1));    // $8A2A
    return draw_fmt_mode1(0xA66E);    // $8A35
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8A36
// $8A36 draw_officer_card
// (body @ $8A3B)

word draw_officer_card(word arg1) {
    draw_face_or_icon(7, 9, get_entity_namefield_word(arg1, 1));    // $8A4B
    set_cursor_in_window(0, 7);    // $8A51
    draw_fmt(0xA676, draw_entity_name(arg1, 2));    // $8A5F
    set_cursor_in_window(0, 8);    // $8A65
    draw_fmt(0xA67B, draw_entity_name(arg1, 3));    // $8A73
    if (is_list_head(arg1)) {    // $8A7C
    vm_syscall(7, 12, 9, 15, 2, 0, 0);    // $8A86
    phi_8ada_0 = 0xA680;    // $8A93
    set_cursor_in_window(6, 0);    // $8A8C
    } else {
    if ((*(byte*)((arg1 + 7)) == 255)) goto L_8ADE;    // $8A9D
    set_cursor_in_window(5, 0);    // $8AA2
    strcpy((fp - 30), draw_entity_name(*(word*)(get_officer_liege(arg1)), 0));    // $8AB7
    strcat((fp - 30), 0xA686);    // $8AC2
    draw_fmt(0xA689, (fp - 30));    // $8ACD
    phi_8ada_0 = 0xA68F;    // $8AD7
    }
L_8ADA:
    set_cursor_in_window(5, 1);    // $8AD3
L_8ADE:
    read_button_p0(phi_8ada_0);    // $8ADA
    set_cursor_clamped(15, 11);    // $8AE0
    return draw_fmt(msg_r_age_soldr_int_war, ((cur_year - get_entity_namefield_b847(arg1, 1)) + 1), arg1->troops, *(byte*)((arg1 + 4)), *(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $8B09
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8B0A
// $8B0A append_to_defender_bucket
// (body @ $8B0F)

word append_to_defender_bucket(word arg1) {
    if (*(word*)((attacker_bucket + 6))) goto L_8B1F;    // $8B14
    goto L_8B32;    // $8B1C
L_8B1F:
    local11 = list_tail(*(word*)((attacker_bucket + 6)));    // $8B30
L_8B32:
    *(word*)(local11) = arg1;    // $8B33
    return arg1;    // $8B34
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8B35
// $8B35 move_loser_grid_units
// (body @ $8B3A)

word move_loser_grid_units(void) {
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)6)) {    // $8B70
        if (*(word*)(((((conquest_side_flag ^ 1) * 12) + (*(byte*)(fp - 1) << 1)) + 0x7C2D))) {    // $8B51
        }
L_8B6C:
        append_to_defender_bucket(*(word*)(((((conquest_side_flag ^ 1) * 12) + (*(byte*)(fp - 1) << 1)) + 0x7C45)));    // $8B68
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $8B70
    }
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)6);    // $8B7B
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8B7C
// $8B7C detach_conquered_officer
// (body @ $8B81)

word detach_conquered_officer(void) {
    if (!(conquest_side_flag)) return conquest_side_flag;    // $8B84
    local11 = *(word*)((work_record + 2));    // $8B8D
    if (*(word*)((work_record + 2))) {    // $8B8E
    if (*(word*)((attacker_bucket + 6))) goto L_8BA1;    // $8B96
L_8B99:
    goto L_8BCA;    // $8B9E
L_8BA1:
    local10 = list_tail(*(word*)((attacker_bucket + 6)));    // $8BB2
    if (!(is_list_head(local11))) goto L_8BC9;    // $8BB8
    *(word*)(local10) = *(word*)(local11);    // $8BBE
    *(word*)(local11) = *(word*)((attacker_bucket + 6));    // $8BC5
    goto L_8B99;    // $8BC6
L_8BC9:
L_8BCA:
    *(word*)(local10) = local11;    // $8BCB
    *(word*)((work_record + 2)) = 0;    // $8BD2
    }
L_8BD3:
    unlink_officer_from_list(conquest_defender, work_record);    // $8BE0
    return clear_officer_record(work_record);    // $8BF2
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8BF3
// $8BF3 transfer_spoils
// (body @ $8BF8)

word transfer_spoils(word arg1) {
    local8 = *(word*)((attacker_bucket + 9));    // $8BFD
    local9 = *(word*)((local8 + 2));    // $8C01
    phi_ret_8cda = local9;    // $8C03
    if (phi_ret_8cda) {    // $8C03
    local11 = mul_div(*(word*)((work_record + 8)), *(byte*)&arg1, 10);    // $8C15
    add_word_capped((local9 + 8), local11, 0x7530);    // $8C1D
    *(word*)((work_record + 8)) = (*(word*)((work_record + 8)) - local11);    // $8C2A
    local10 = ((unsigned)(*(byte*)&arg1 * *(word*)((work_record + 10))) / (unsigned)10);    // $8C38
    *(word*)((local9 + 10)) = (*(word*)((local9 + 10)) + local10);    // $8C40
    if (((unsigned)*(word*)((local9 + 10)) > (unsigned)0x7530)) {    // $8C48
    *(word*)((local9 + 10)) = 0x7530;    // $8C51
    }
L_8C52:
    *(word*)((work_record + 10)) = (*(word*)((work_record + 10)) - local10);    // $8C5B
    add_byte_capped((local8 + 6), (*(byte*)&arg1 << 1), 100);    // $8C66
    draw_window_msg_df12();    // $8C6A
    if (is_province_flag_set(conquest_attacker)) {    // $8C74
    draw_fmt(0xA6D5, draw_entity_name(*(word*)(local8), 0));    // $8C83
    draw_fmt(msg_gold_and_rice, local11, local10);    // $8C8C
    draw_fmt(msg_as_thanks_for_their_cooperation);    // $8C93
    } else {
    draw_fmt(msg_gave, draw_entity_name(*(word*)(conquest_attacker), 0));    // $8CA8
    draw_fmt((is_province_flag_set(local8) ? 0xA720 : 0xA724), draw_entity_name(*(word*)(local8), 0));    // $8CC7
    }
L_8CD4:
    draw_fmt(msg_gold_and_rice_as_thanks, local11, local10);    // $8CD0
    phi_ret_8cda = wait_for_button_x6(20);    // $8CD6
L_8CDA:
    return phi_ret_8cda;    // $8CDA
    }
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8CDB
// $8CDB reset_province_postbattle
// (body @ $8CE0)

word reset_province_postbattle(word arg1, word arg2) {
    *(byte*)((work_record + 16)) = (*(byte*)((work_record + 16)) & 139);    // $8CEC
    *(byte*)((work_record + 17)) = (*(byte*)((work_record + 17)) & 199);    // $8CF9
    *(byte*)((work_record + 18)) = 255;    // $8D03
    *(byte*)((work_record + 19)) = 255;    // $8D0D
    *(word*)((work_record + 8)) = (mem_7C1B + battle_troop_counts);    // $8D1A
    if (((unsigned)*(word*)((work_record + 8)) > (unsigned)0x7530)) {    // $8D24
    *(word*)((work_record + 8)) = 0x7530;    // $8D2F
    }
L_8D30:
    // ext_op ext_pop_cmp2
    local1 = (work_record + 10);    // $8D37
    // ext_op ext_pop_cmp3
    // ext_op ext_add32
    // ext_op sdiv32
    // ext_op ext_noop
    *(word*)((work_record + 10)) = (((work_record + 10) + 12) + 12);    // $8D49
    phi_ret_8d5f = ((unsigned)*(word*)((work_record + 10)) > (unsigned)0x7530);    // $8D53
    if (phi_ret_8d5f) {    // $8D53
    *(word*)((work_record + 10)) = 0x7530;    // $8D5E
    phi_ret_8d5f = 0x7530;    // $8D5E
    }
L_8D5F:
    return phi_ret_8d5f;    // $8D5F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8D60
// $8D60 redistribute_captured_units
// (body @ $8D65)

word redistribute_captured_units(void) {
    *(byte*)&local10 = 0;    // $8D66
    local11 = 0x7BFE;    // $8D6C
    *(byte*)(fp - 3) = 0;    // $8D6E
    goto L_8DC2;    // $8D71
L_8D74:
    local9 = *(word*)((local11 + 2));    // $8D77
    if (!(*(word*)((local11 + 2)))) goto L_8DB4;    // $8D78
    if (!(*(word*)(((*(byte*)(fp - 3) << 1) + 0x7C27)))) goto L_8DB4;    // $8D84
    if (!(((defender_bucket + 9) == local11))) goto L_8DA2;    // $8D8D
    merge_officer_list(local11, *(word*)(((*(byte*)(fp - 3) << 1) + 0x7C27)));    // $8D9B
    goto L_8DB4;    // $8D9F
L_8DA2:
    *(byte*)&local10 = merge_officer_list(local11, *(word*)(((*(byte*)(fp - 3) << 1) + 0x7C27)));    // $8DB1
L_8DB4:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8DB8
    local11 = (local11 + 18);    // $8DC1
L_8DC2:
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)2)) goto L_8D74;    // $8DC7
    return *(byte*)&local10;    // $8DCD
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8DCE
// $8DCE clear_unit_aftermath_cell
// (body @ $8DD3)

word clear_unit_aftermath_cell(word arg1) {
    *(byte*)(fp - 1) = ((unsigned)*(byte*)((arg1 + 18)) >> 4);    // $8DD9
    *(byte*)&local11 = (*(byte*)((arg1 + 18)) & 15);    // $8DE2
    *(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7863)) = (*(byte*)((((*(byte*)&local11 * 13) + *(byte*)(fp - 1)) + 0x7863)) & 32);    // $8DFA
    *(byte*)((arg1 + 18)) = 255;    // $8E02
    *(byte*)((arg1 + 17)) = 0;    // $8E08
    return 0;    // $8E09
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8E0A
// $8E0A build_aftermath_grid
// (body @ $8E0F)

word build_aftermath_grid(void) {
    memcpy3(aftermath_grid, (fp - 78), 78);    // $8E18
    *(word*)(fp - 80) = 0x7863;    // $8E1F
    goto L_8E93;    // $8E22
L_8E25:
    *(byte*)(fp - 82) = 0;    // $8E26
    goto L_8E87;    // $8E29
L_8E2C:
    if (*(byte*)(fp - 82)) goto L_8E41;    // $8E2F
    goto L_8E4D;    // $8E3E
L_8E41:
L_8E4D:
    *(byte*)(fp - 83) = (*(byte*)((*(byte*)(fp - 81) + (fp - 78))) & 15);    // $8E4D
    switch ((*(byte*)(fp - 83) & 7)) {    // $8E55
        case 1: goto L_8E64;    // $8E55
        case 2: goto L_8EA0;    // $8E55
        case 3: goto L_8EA6;    // $8E55
        case 4: goto L_8EAC;    // $8E55
        default: goto L_8EB2;    // $8E55
    }    // $8E55
L_8E64:
L_8E67:
    *(byte*)(*(word*)(fp - 80)) = 1;    // $8E67
    if ((*(byte*)(fp - 83) & 8)) {    // $8E6D
    *(byte*)(*(word*)(fp - 80)) = (*(byte*)(*(word*)(fp - 80)) | 32);    // $8E78
    }
L_8E79:
    *(byte*)(fp - 82) = (*(byte*)(fp - 82) + 1);    // $8E7D
    *(word*)(fp - 80) = (*(word*)(fp - 80) + 1);    // $8E84
L_8E87:
    if (((unsigned)*(byte*)(fp - 82) < (unsigned)2)) goto L_8E2C;    // $8E8C
L_8E93:
    *(byte*)(fp - 81) = (*(byte*)(fp - 81) + 1);    // $8E93
    if (((unsigned)*(byte*)(fp - 81) < (unsigned)78)) goto L_8E25;    // $8E9C
    return ((unsigned)*(byte*)(fp - 81) < (unsigned)78);    // $8E9F
L_8EA0:
    goto L_8E67;    // $8EA3
L_8EA6:
    goto L_8E67;    // $8EA9
L_8EAC:
    goto L_8E67;    // $8EAF
L_8EB2:
    goto L_8E67;    // $8EB5
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8EB8
// $8EB8 load_province_aftermath
// (body @ $8EBD)

word load_province_aftermath(word arg1) {
    *(byte*)(fp - 3) = vm_syscall(4, 2);    // $8EC3
    vm_syscall(3, 2, 0);    // $8EC9
    local11 = ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) * 185) + 0xA004);    // $8EDD
    memcpy3(local11, 0x7E4A, 36);    // $8EE4
    memcpy3((local11 + 36), 0x7E6E, 71);    // $8EF1
    memcpy3((local11 + 107), aftermath_grid, 78);    // $8EFE
    build_aftermath_grid();    // $8F02
    return vm_syscall(3, 2, *(byte*)(fp - 3));    // $8F0F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8F10
// $8F10 aftermath_cell_addr
// (body @ $8F15)

word aftermath_cell_addr(word arg1, word arg2) {
    return (((*(byte*)&arg2 * 13) + *(byte*)&arg1) + 0x7863);    // $8F24
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8F25
// $8F25 build_aftermath_passability
// (body @ $8F2A)

word build_aftermath_passability(void) {
    *(byte*)&local11 = 0;    // $8F2B
    local9 = 0x7863;    // $8F31
    goto L_8FA4;    // $8F33
L_8F36:
    *(byte*)(fp - 3) = 0;    // $8F37
    goto L_8F98;    // $8F3A
L_8F3D:
    local8 = aftermath_cell_addr(*(byte*)(fp - 3), *(byte*)&local10);    // $8F49
    switch ((*(byte*)(aftermath_cell_addr(*(byte*)(fp - 3), *(byte*)&local10)) & 15)) {    // $8F4D
        case 1: goto L_8F64;    // $8F4D
        case 2: goto L_8FBE;    // $8F4D
        case 3: goto L_8FCA;    // $8F4D
        case 4: goto L_8FC2;    // $8F4D
        case 5: goto L_8FCA;    // $8F4D
        case 6: goto L_8FCA;    // $8F4D
        case 7: goto L_8FCA;    // $8F4D
        case 8: goto L_8FC6;    // $8F4D
        default: goto L_8FCA;    // $8F4D
    }    // $8F4D
L_8F64:
L_8F65:
    *(byte*)(fp - 1) = 1;    // $8F65
    if ((*(byte*)(local8) & 32)) {    // $8F6D
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) | 8);    // $8F76
    }
L_8F79:
    if ((*(byte*)&local11 & 1)) goto L_8FB0;    // $8F7E
L_8F87:
    *(byte*)(local9) = (*(byte*)(fp - 1) << 4);    // $8F87
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $8F8C
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $8F94
L_8F98:
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)13)) goto L_8F3D;    // $8F9D
L_8FA4:
    *(byte*)&local10 = (*(byte*)&local10 + 1);    // $8FA4
    if (((unsigned)*(byte*)&local10 < (unsigned)12)) goto L_8F36;    // $8FAC
    return ((unsigned)*(byte*)&local10 < (unsigned)12);    // $8FAF
L_8FB0:
    local9 = (local9 + 1);    // $8FB5
    goto L_8F87;    // $8FBB
L_8FBE:
    goto L_8F65;    // $8FBF
L_8FC2:
    goto L_8F65;    // $8FC3
L_8FC6:
    goto L_8F65;    // $8FC7
L_8FCA:
    goto L_8F65;    // $8FCB
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $8FCE
// $8FCE save_province_aftermath
// (body @ $8FD3)

word save_province_aftermath(word arg1) {
    build_aftermath_passability();    // $8FD3
    *(byte*)(fp - 1) = vm_syscall(4, 2);    // $8FDC
    vm_syscall(3, 2, 0);    // $8FE2
    *(word*)(fp - 3) = ((((unsigned)(arg1 - 0x73F4) / (unsigned)25) * 185) + 0xA004);    // $8FF6
    memcpy3(0x7E4A, *(word*)(fp - 3), 36);    // $8FFF
    memcpy3(0x7E6E, (*(word*)(fp - 3) + 36), 71);    // $900D
    memcpy3(aftermath_grid, (*(word*)(fp - 3) + 107), 78);    // $901B
    return vm_syscall(3, 2, *(byte*)(fp - 1));    // $9029
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $902A
// $902A clear_eliminated_ruler
// (body @ $902F)

word clear_eliminated_ruler(word arg1, word arg2) {
    goto L_905D;    // $9030
L_9033:
    phi_val_9053 = ((*(byte*)(fp - 9) * 9) + 0x7E50);    // $903C
    goto L_9053;    // $903C
L_903F:
    if ((get_officer_liege(local10) == conquest_defender)) {    // $9048
    *(byte*)((local10 + 7)) = 255;    // $9051
    }
L_9052:
    phi_val_9053 = local10;    // $9052
L_9053:
    local10 = *(word*)(phi_val_9053);    // $9054
    if (local10) goto L_903F;    // $9056
L_905D:
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) + 1);    // $905D
    if (((unsigned)*(byte*)(fp - 9) < (unsigned)4)) goto L_9033;    // $9065
    phi_val_908d = *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E4E));    // $9074
    goto L_908D;    // $9074
L_9077:
    local11 = *(word*)(local10);    // $9079
    clear_unit_aftermath_cell(local10);    // $907B
    dismiss_officer(arg2, local10);    // $9088
    phi_val_908d = local11;    // $908C
L_908D:
    local10 = phi_val_908d;    // $908D
    if (local10) goto L_9077;    // $908F
    phi_val_90af = *(word*)(((*(byte*)&arg1 << 1) + 0x7E7C));    // $909B
    goto L_90AF;    // $909B
L_909E:
    local11 = *(word*)(local10);    // $90A0
    dismiss_officer(arg2, local10);    // $90AA
    phi_val_90af = local11;    // $90AE
L_90AF:
    local10 = phi_val_90af;    // $90AF
    if (local10) goto L_909E;    // $90B1
    *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E4A)) = 0;    // $90C1
    *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E4C)) = 0;    // $90CF
    *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E4E)) = 0;    // $90DD
    *(word*)(((*(byte*)&arg1 << 1) + 0x7E7C)) = 0;    // $90E8
    if (!(*(byte*)&arg1)) goto L_9119;    // $90EC
    if ((mem_7EB4 & 8)) {    // $90F4
    local8 = 0x7E4A;    // $90FA
    goto L_9108;    // $90FE
L_9101:
    local8 = 0x7E5C;    // $9104
L_9108:
    mem_7EB4 = (mem_7EB4 & 253);    // $910D
    } else {
    phi_val_9124 = 0x7E5C;    // $9116
    goto L_9124;    // $9116
L_9119:
    if ((mem_7EB4 & 2)) goto L_9101;    // $911E
    phi_val_9124 = 0x7E4A;    // $9121
L_9124:
    local8 = phi_val_9124;    // $9124
    }
L_9125:
    local10 = *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E50));    // $9131
    phi_ret_9162 = *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E50));    // $9132
    if (phi_ret_9162) {    // $9132
    if (*(word*)((local8 + 6))) goto L_9141;    // $9138
    goto L_9152;    // $913E
L_9141:
    local9 = list_tail(*(word*)((local8 + 6)));    // $9150
L_9152:
    *(word*)(local9) = local10;    // $9153
    *(word*)(((((*(byte*)&arg1 << 1) + 1) * 9) + 0x7E50)) = 0;    // $9161
    phi_ret_9162 = 0;    // $9161
    }
L_9162:
    return phi_ret_9162;    // $9162
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9163
// $9163 transfer_eliminated_holdings
// (body @ $9168)

word transfer_eliminated_holdings(void) {
    *(byte*)&local8 = 0;    // $9169
    *(byte*)(fp - 1) = 0;    // $916D
    *(word*)(fp - 3) = 0x73F4;    // $9173
    goto L_91F5;    // $9175
L_9178:
    if ((get_province_owner(*(word*)(fp - 3)) ? 0 : 1)) goto L_91E5;    // $9186
    if (!((get_province_owner(*(word*)(fp - 3)) != conquest_defender))) goto L_91E5;    // $9193
    if (!(((*(byte*)((*(word*)(fp - 3) + 15)) != 255) ? 1 : 0))) goto L_91E5;    // $91A6
    load_province_aftermath(*(word*)(fp - 3));    // $91AB
    if ((mem_7E65 != conquest_defender)) goto L_91C4;    // $91B6
    clear_eliminated_ruler(1, *(word*)(fp - 3));    // $91BC
    *(byte*)&local8 = 1;    // $91C1
L_91C4:
    if ((mem_7E53 != conquest_defender)) goto L_91D9;    // $91CB
    clear_eliminated_ruler(0, *(word*)(fp - 3));    // $91D1
    *(byte*)&local8 = 1;    // $91D6
L_91D9:
    if (!(*(byte*)&local8)) goto L_91E5;    // $91DC
L_91E5:
    save_province_aftermath(*(word*)(fp - 3));    // $91E1
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $91E9
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $91F1
L_91F5:
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) goto L_9178;    // $91FB
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)41);    // $91FE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $91FF
// $91FF ruler_has_province
// (body @ $9204)

word ruler_has_province(void) {
    *(byte*)(fp - 1) = 0;    // $9205
    *(word*)(fp - 3) = 0x73F4;    // $920B
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)41)) {    // $9269
        if ((get_province_owner(*(word*)(fp - 3)) ? 0 : 1)) goto L_9259;    // $921E
        if (!((get_province_owner(*(word*)(fp - 3)) == conquest_defender))) goto L_9243;    // $922B
        if (!(((*(byte*)((*(word*)(fp - 3) + 15)) != 255) ? 1 : 0))) goto L_9259;    // $923E
        return 1;    // $9242
L_9243:
        if ((!((*(byte*)((*(word*)(fp - 3) + 15)) != ((unsigned)(conquest_defender - 0x71D4) / (unsigned)34))))) return 1;    // $9254
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $925D
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 25);    // $9265
    }
    return 0;    // $9273
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9274
// $9274 set_affinity
// (body @ $9279)

word set_affinity(word arg1, word arg2, word arg3) {
    return add_byte_capped(((((unsigned)(arg2 - 0x71D4) / (unsigned)34) + arg1) + 14), *(byte*)&arg3, 100);    // $928F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9290
// $9290 reward_coop_allies
// (body @ $9295)

word reward_coop_allies(void) {
    if (!(mem_7C5F)) return mem_7C5F;    // $9298
    switch (mem_7C5F) {    // $929F
    case 1:
        local11 = *(word*)((attacker_bucket + 9));    // $92B5
        local10 = (local11 + 6);    // $92B8
        phi_92bf_0 = conquest_attacker;    // $92BC
        phi_92bf_1 = local11;    // $92BC
        phi_92bf_2 = 40;    // $92BC
L_92BF:
        set_affinity(phi_92bf_0, phi_92bf_1, phi_92bf_2);    // $92BF
    default:
        return sub_byte_floored(local10, 25);    // $92CA
    case 3:
        local11 = *(word*)((attacker_bucket + 9));    // $92D0
        local10 = (local11 + 6);    // $92D3
        set_affinity(conquest_attacker, local11, 40);    // $92DA
    case 2:
        sub_byte_floored(local10, 25);    // $92E1
        local11 = *(word*)((defender_bucket + 9));    // $92EA
        local10 = (local11 + 6);    // $92ED
        phi_92bf_0 = conquest_defender;    // $92F4
        phi_92bf_1 = local11;    // $92F4
        phi_92bf_2 = 40;    // $92F4
        goto L_92BF;    // $92F4
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $92F7
// $92F7 transfer_captured_commander
// (body @ $92FC)

word transfer_captured_commander(void) {
    local9 = captured_commander;    // $92FF
    local10 = mem_7C00;    // $9303
    if (!(local9)) return local9;    // $9305
    if ((conquest_side_flag != 1)) goto L_9342;    // $930E
    local11 = *(word*)((conquest_defender + 2));    // $9316
    if (*(word*)((conquest_defender + 2))) goto L_9322;    // $9317
    phi_9352_0 = 0xA784;    // $931F
    phi_9352_1 = local10;    // $931F
    phi_9352_2 = local9;    // $931F
    goto L_9352;    // $931F
L_9322:
    if (((*(byte*)((local11 + 15)) != 255) ? 1 : 0)) goto L_933D;    // $9331
    *(word*)((local9 + 12)) = ((unsigned)*(word*)((local9 + 12)) / (unsigned)100);    // $933C
L_933D:
    goto L_934F;    // $933F
L_9342:
    *(word*)((local9 + 12)) = ((unsigned)*(word*)((local9 + 12)) / (unsigned)100);    // $934A
L_934F:
    phi_9352_0 = 0xAA33;    // $934F
    phi_9352_1 = work_record;    // $934F
    phi_9352_2 = local9;    // $934F
L_9352:
    return call_in_bank(2, 224, phi_9352_0, phi_9352_1, phi_9352_2);    // $935A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $935B
// $935B clear_ruler_refs
// (body @ $9360)

word clear_ruler_refs(void) {
    *(byte*)(fp - 1) = ((unsigned)(conquest_defender - 0x71D4) / (unsigned)34);    // $936A
    collect_provinces(1);    // $9375
    while (*(word*)(*(word*)(fp - 3))) {    // $93A2
        if ((*(word*)(fp - 5) == conquest_defender)) goto L_939F;    // $9385
        if ((*(byte*)((*(word*)(fp - 5) + 30)) == *(byte*)(fp - 1))) {    // $9393
        *(byte*)((*(word*)(fp - 5) + 30)) = 255;    // $939E
        }
L_939F:
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 2);    // $93A2
        *(word*)(fp - 5) = *(word*)(*(word*)(fp - 3));    // $93A7
    }
    return *(word*)(*(word*)(fp - 3));    // $93AC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $93AD
// $93AD dismiss_province_officers
// (body @ $93B2)

word dismiss_province_officers(void) {
    local10 = *(word*)((conquest_defender + 2));    // $93B7
    if (*(word*)((conquest_defender + 2))) goto L_93EA;    // $93B8
    return *(word*)((conquest_defender + 2));    // $93BB
L_93BC:
    unlink_record(local11, local9);    // $93C5
L_93D6:
    dismiss_officer(local11, local9);    // $93D2
    local9 = *(word*)((local11 + 2));    // $93D9
    if (local9) goto L_93BC;    // $93DB
L_93EA:
    clear_officer_record(local11);    // $93E6
    local11 = *(word*)(local10);    // $93EC
    if (local11) goto L_93D6;    // $93EE
    return local11;    // $93F1
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $93F2
// $93F2 relink_rescale_loyalty
// (body @ $93F7)

word relink_rescale_loyalty(word arg1, word arg2) {
    if (((*(byte*)((arg1 + 15)) != 255) ? 1 : 0)) {    // $9406
    arg2->troops = (arg2->troops * 100);    // $9411
    }
L_9412:
    return relink_officer(arg1, arg2);    // $941F
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9420
// $9420 find_loyal_officer
// (body @ $9425)

word find_loyal_officer(word arg1) {
    goto L_94AC;    // $9426
L_9429:
    goto L_949D;    // $942A
L_942D:
    *(byte*)&local11 = get_officer_skill_244(work_record, *(byte*)(fp - 3));    // $943F
    if (!((get_officer_skill_244(work_record, *(byte*)(fp - 3)) != 255))) goto L_9499;    // $9446
    *(word*)(fp - 5) = ((*(byte*)&local11 * 25) + 0x73F4);    // $9453
    if (!((get_province_owner(*(word*)(fp - 5)) == arg1))) goto L_947F;    // $945D
    if (!(((*(byte*)((*(word*)(fp - 5) + 15)) != 255) ? 1 : 0))) goto L_947C;    // $9470
    if (!(*(byte*)(fp - 1))) goto L_9499;    // $9476
    return *(word*)(fp - 5);    // $947B
L_947C:
    return *(word*)(fp - 5);    // $947E
L_947F:
    if (!((get_province_owner(*(word*)(fp - 5)) ? 0 : 1))) goto L_9499;    // $948D
    if (!(!(*(byte*)(fp - 1)))) return *(word*)(fp - 5);    // $9493
L_949D:
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $949D
    if (((unsigned)*(byte*)(fp - 3) < (unsigned)6)) goto L_942D;    // $94A5
L_94AC:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $94AC
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)2)) goto L_9429;    // $94B4
    return 0;    // $94B8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $94B9
// $94B9 find_officer_liege
// (body @ $94BE)

word find_officer_liege(word arg1, word arg2) {
    if ((get_province_owner(arg2) ? 0 : 1)) goto L_94D8;    // $94CB
    if ((get_province_owner(arg2) == arg1)) {    // $94D5
L_94D8:
    return arg2;    // $94D9
    }
L_94DA:
    local11 = find_loyal_officer(arg1);    // $94DF
    if (!(!(find_loyal_officer(arg1)))) return local11;    // $94E0
    return arg1->list_next;    // $94E8
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $94E9
// $94E9 handle_released_officer
// (body @ $94EE)

word handle_released_officer(word arg1) {
    local11 = find_officer_liege(conquest_defender, *(word*)((defender_bucket + 2)));    // $94FB
    if (!(find_officer_liege(conquest_defender, *(word*)((defender_bucket + 2))))) return 1;    // $94FC
    draw_window_msg_df12();    // $9501
    draw_fmt_mode1_c69d(msg_was_set_free, draw_entity_name(arg1, 0));    // $950E
    *(byte*)((local11 + 16)) = (*(byte*)((local11 + 16)) & 251);    // $951C
    relink_rescale_loyalty(local11, arg1);    // $951F
    wait_for_button_x6(10);    // $9524
    return 0;    // $9529
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $952A
// $952A reassign_captured_officer
// (body @ $952F)

word reassign_captured_officer(word arg1) {
    if (!((*(byte*)((arg1 + 7)) == 255))) goto L_9549;    // $9536
    return dismiss_officer(work_record, arg1);    // $9548
L_9549:
    local8 = get_officer_liege(arg1);    // $954E
    if (!((*(word*)(defender_bucket) == local8))) goto L_955E;    // $9555
    goto L_9573;    // $955B
L_955E:
    local9 = (defender_bucket + 9);    // $9562
    if ((*(word*)(local9) == local8)) goto L_9572;    // $9567
    local9 = (attacker_bucket + 9);    // $956E
    local8 = *(word*)(local9);    // $9571
L_9572:
L_9573:
    local10 = *(word*)((local9 + 2));    // $9575
    local11 = find_officer_liege(local8, local10);    // $957C
    if (find_officer_liege(local8, local10)) goto L_9592;    // $957D
    phi_ret_9598 = dismiss_officer(work_record, arg1);    // $958F
    goto L_9598;    // $958F
L_9592:
    phi_ret_9598 = relink_rescale_loyalty(local11, arg1);    // $9594
L_9598:
    return phi_ret_9598;    // $9598
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9599
// $9599 is_rebel_province_officer
// (body @ $959E)

word is_rebel_province_officer(word arg1) {
    return !((!(((unsigned)*(byte*)((((unsigned)(*(word*)(arg1) - 0x71D4) / (unsigned)34) + 0x77F7)) > (unsigned)0)) || *(byte*)((arg1 + 8))));    // $95BC
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $95BD
// $95BD relink_under_faction
// (body @ $95C2)

word relink_under_faction(word arg1, word arg2) {
    if ((arg2 == attacker_bucket)) goto L_95EB;    // $95C7
    local10 = arg2->list_next;    // $95CD
    local9 = *(word*)(arg2);    // $95D0
    local11 = find_officer_liege(local9, local10);    // $95D7
    if (find_officer_liege(local9, local10)) goto L_95F3;    // $95D8
    return dismiss_officer(work_record, arg1);    // $95EA
L_95EB:
    local9 = conquest_attacker;    // $95EE
    local11 = work_record;    // $95F2
L_95F3:
    if ((*(byte*)((arg1 + 7)) != 255)) {    // $95FA
    if ((*(word*)((get_officer_liege(arg1) + 4)) == arg1)) {    // $9606
    *(word*)((get_officer_liege(arg1) + 4)) = 0;    // $9611
    }
    }
L_9612:
    *(byte*)((arg1 + 7)) = ((unsigned)(local9 - 0x71D4) / (unsigned)34);    // $961D
    assign_officer_to_province(arg1, local9);    // $9627
    return relink_officer(local11, arg1);    // $9638
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9639
// $9639 roll_officer_recruit
// (body @ $963E)

word roll_officer_recruit(word arg1, word arg2) {
    if (!(find_officer_liege(get_officer_liege(arg2), work_record))) return 1;    // $964B
    local11 = *(word*)(arg1);    // $9652
    if ((((unsigned)vm_rng_mod(100) < (unsigned)((unsigned)((100 - *(byte*)(((((unsigned)(conquest_defender - 0x71D4) / (unsigned)34) + local11) + 14))) + *(byte*)((arg2 + 6))) >> 1)) ? 1 : 0)) {    // $967F
    if (((unsigned)cur_year < (unsigned)200)) {    // $9689
    sub_byte_floored(((((unsigned)(local11 - 0x71D4) / (unsigned)34) + conquest_defender) + 14), 50);    // $969C
    return 0;    // $96A1
    }
    }
L_96A2:
    return 1;    // $96A3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $96A4
// $96A4 handle_captured_officer
// (body @ $96A9)

word handle_captured_officer(word arg1, word arg2) {
    arg2->troops = ((unsigned)arg2->troops / (unsigned)100);    // $96B1
    if (!(!((*(byte*)((get_officer_liege(arg2) + 7)) & 128)))) return 1;    // $96BD
    if (is_rebel_province_officer(arg1)) goto L_96DB;    // $96C7
    if (!(!(roll_officer_recruit(arg1, arg2)))) return 1;    // $96D0
    return handle_released_officer(arg2);    // $96DA
L_96DB:
    if (mem_7E0C) goto L_96EF;    // $96DE
L_96EF:
    open_window(6, 8, 0);    // $96EB
    draw_officer_card(arg2);    // $96F0
    draw_season_banner(0);    // $96FC
    vm_syscall(7, 14, 16, 12, 3, 0, 0);    // $9708
    if (!(find_officer_liege(get_officer_liege(arg2), work_record))) goto L_9779;    // $9719
    draw_fmt_mode1_c69d(msg_master, draw_entity_name(*(word*)(*(word*)(arg1)), 0));    // $9729
    draw_fmt_mode1_c69d(msg_do_what_with, draw_entity_name(arg2, 0));    // $9737
    set_cursor_in_window(9, 8);    // $973D
    read_button_p0(msg_1_release);    // $9744
    set_cursor_in_window(9, 9);    // $974A
    read_button_p0(msg_2_behead);    // $9751
    phi_val_9763 = menu_grid_select_in_window(0xA790, 2, 8, 8, 0, 1, 2, 0);    // $975F
L_9763:
    local11 = phi_val_9763;    // $9763
    if ((local11 == 1)) goto L_96EF;    // $9768
    if ((local11 != 1)) return 1;    // $976E
    return handle_released_officer(arg2);    // $9778
L_9779:
    draw_fmt_mode1_c69d(msg_master_a791, draw_entity_name(*(word*)(*(word*)(arg1)), 0));    // $9786
    draw_fmt_mode1_c69d(msg_do_what_with_a79c, draw_entity_name(arg2, 0));    // $9794
    set_cursor_in_window(9, 8);    // $979A
    read_button_p0(msg_1_behead);    // $97A1
    local11 = menu_grid_select_in_window(0xA7B7, 1, 8, 8, 0, 1, 1, 0);    // $97B3
    phi_val_9763 = (local11 + 1);    // $97B6
    goto L_9763;    // $97B6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $97B9
// $97B9 is_officer_weak
// (body @ $97BE)

word is_officer_weak(word arg1) {
    return ((unsigned)(*(byte*)((arg1 + 5)) + *(byte*)((arg1 + 4))) < (unsigned)70);    // $97CA
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $97CB
// $97CB process_captives
// (body @ $97D0)

word process_captives(void) {
    mem_7E0C = 0;    // $97D1
    local10 = 0;    // $97D5
    local4 = 0x7BF5;    // $97D9
    *(byte*)(fp - 19) = 0;    // $97DB
    goto L_987A;    // $97DE
L_97E1:
    if ((local4 == defender_bucket)) goto L_986D;    // $97E6
    local11 = *(word*)((local4 + 6));    // $97EC
    if (!(*(word*)((local4 + 6)))) goto L_986D;    // $97ED
    if (is_list_head(local11)) {    // $97F5
    local10 = local11;    // $97F9
    local3 = local4;    // $97FB
    local8 = *(word*)(local4);    // $97FE
    local11 = *(word*)(local11);    // $9801
    }
L_9802:
    if (!(is_rebel_province_officer(local4))) goto L_9869;    // $9807
    play_record_theme(work_record);    // $980D
    local7 = *(word*)(local4);    // $9813
    goto L_9869;    // $9814
L_9817:
    *(word*)((local11 + 12)) = ((unsigned)*(word*)((local11 + 12)) / (unsigned)100);    // $981F
    local9 = *(word*)(local11);    // $9822
    if (!((get_officer_liege(local11) == *(word*)(local4)))) goto L_98CB;    // $982D
    if ((*(word*)((local4 + 2)) != work_record)) {    // $9837
    if (((*(byte*)((*(word*)((local4 + 2)) + 15)) != 255) ? 1 : 0)) {    // $984B
    *(word*)((local11 + 12)) = (*(word*)((local11 + 12)) * 100);    // $9856
    }
    }
L_9857:
L_9867:
    relink_officer(*(word*)((local4 + 2)), local11);    // $9863
    local11 = local9;    // $9868
L_9869:
    if (local11) goto L_9817;    // $986A
L_986D:
    *(byte*)(fp - 19) = (*(byte*)(fp - 19) + 1);    // $9871
    local4 = (local4 + 9);    // $9877
L_987A:
    if (((unsigned)*(byte*)(fp - 19) < (unsigned)4)) goto L_97E1;    // $987F
    if (local10) {    // $9883
    if ((local7 != local8)) {    // $9889
    if (is_rebel_province_officer(local3)) {    // $9891
    }
    }
L_9894:
    if (handle_captured_officer(local3, local10)) {    // $989A
    close_window();    // $98A4
    }
    }
L_98AE:
    set_province_governor(local10, local8);    // $98AA
    close_window();    // $98B5
    screen_mode = 240;    // $98BC
    return redraw_strategic_map();    // $98CA
L_98CB:
    if (is_rebel_province_officer(local4)) goto L_98FF;    // $98D0
    local5 = (is_officer_weak(local11) ? 3 : 1);    // $98E0
L_98E1:
    draw_season_banner(0);    // $98E9
    switch (local5) {    // $98EE
        case 1: goto L_9987;    // $98EE
        case 2: goto L_9990;    // $98EE
        case 3: goto L_9998;    // $98EE
        default: goto L_9867;    // $98EE
    }    // $98EE
L_98FF:
    if (mem_7E0C) goto L_9917;    // $9902
    open_window(6, 8, 0);    // $990F
    mem_7E0C = 1;    // $9914
L_9917:
L_991C:
    draw_officer_card(local11);    // $9918
    draw_season_banner(0);    // $9924
    draw_fmt_mode1_c69d(msg_master_a7b8, draw_entity_name(*(word*)(*(word*)(local4)), 0));    // $9935
    draw_fmt_mode1_c69d(0xA7C3, draw_entity_name(local11, 0));    // $9943
    set_cursor_in_window(9, 7);    // $9949
    read_button_p0(msg_1_recruit);    // $9950
    set_cursor_in_window(9, 8);    // $9956
    read_button_p0(msg_2_release);    // $995D
    set_cursor_in_window(9, 9);    // $9963
    read_button_p0(0xA7E9);    // $996A
    local5 = menu_grid_select_in_window(0xA7F2, 3, 8, 7, 0, 1, 3, 0);    // $997C
    if ((local5 == 1)) goto L_991C;    // $9981
    goto L_98E1;    // $9984
L_9987:
    relink_under_faction(local11, local4);    // $9989
    goto L_9867;    // $998D
L_9990:
    reassign_captured_officer(local11);    // $9991
    goto L_9867;    // $9995
L_9998:
    push_free_record(local11);    // $99A0
    goto L_9867;    // $99A4
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $99A7
// $99A7 clear_ruler_highlights
// (body @ $99AC)

word clear_ruler_highlights(word arg1) {
    local11 = 0x73F4;    // $99AF
    *(byte*)(fp - 3) = 0;    // $99B1
    while (((unsigned)*(byte*)(fp - 3) < (unsigned)41)) {    // $99EC
        if (*(word*)((local11 + 2))) {    // $99BA
        if (!((get_province_owner(local11) == arg1))) goto L_99D3;    // $99C4
        } else {
        }
L_99DD:
        *(byte*)((local11 + 17)) = (*(byte*)((local11 + 17)) & 191);    // $99DD
        local11 = (local11 + 25);    // $99E1
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $99E8
    }
    return ((unsigned)*(byte*)(fp - 3) < (unsigned)41);    // $99F5
        }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $99F6
// $99F6 pick_province_for_officer
// (body @ $99FB)

word pick_province_for_officer(word arg1) {
    draw_season_banner(2);    // $9A03
    draw_fmt_mode1(msg_send_where);    // $9A0A
    clear_ruler_highlights(arg1);    // $9A0F
    local10 = select_province_on_map(0);    // $9A1F
    return (((local10 - 1) * 25) + 0x73F4);    // $9A29
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9A2A
// $9A2A confirm_or_blink
// (body @ $9A2F)

word confirm_or_blink(void) {
    if ((option_flags & 1)) {    // $9A34
    phi_ret_9a42 = sfx_cancel();    // $9A3A
    } else {
    phi_ret_9a42 = wait_blink(1);    // $9A3E
    }
L_9A42:
    return phi_ret_9a42;    // $9A42
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9A43
// $9A43 draw_reward_msg
// (body @ $9A48)

word draw_reward_msg(word arg1, word arg2, word arg3) {
    draw_window_msg_df12();    // $9A48
    draw_fmt(msg_n_out_in_province, draw_entity_name(arg1, 0), *(word*)(((*(byte*)&arg2 << 1) + 0xA9A0)));    // $9A5F
    if (((unsigned)*(byte*)&arg2 < (unsigned)3)) {    // $9A68
    draw_fmt(msg_increased_by, *(byte*)&arg3);    // $9A72
    if (is_list_head(arg1)) goto L_9A85;    // $9A7B
    }
L_9A85:
    read_button_p0(msg_loyalty_has_reached_its_maximum);    // $9A81
    return confirm_or_blink();    // $9A88
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9A89
// $9A89 add_stat_bonus
// (body @ $9A8E)

word add_stat_bonus(word arg1, word arg2, word arg3) {
    *(byte*)(((*(byte*)&arg3 + arg1) + 4)) = (*(byte*)(((*(byte*)&arg3 + arg1) + 4)) + *(byte*)&arg2);    // $9A9B
    phi_ret_9ab3 = ((unsigned)*(byte*)(((*(byte*)&arg3 + arg1) + 4)) > (unsigned)100);    // $9AA6
    if (phi_ret_9ab3) {    // $9AA6
    *(byte*)(((*(byte*)&arg3 + arg1) + 4)) = 100;    // $9AB2
    phi_ret_9ab3 = 100;    // $9AB2
    }
L_9AB3:
    return phi_ret_9ab3;    // $9AB3
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9AB4
// $9AB4 run_reward_ceremony
// (body @ $9AB9)

word run_reward_ceremony(word arg1, word arg2, word arg3) {
    switch (*(byte*)&arg3) {    // $9ABC
        case 0: goto L_9ACB;    // $9ABC
        case 1: goto L_9B42;    // $9ABC
        case 2: goto L_9B46;    // $9ABC
        case 3: goto L_9B4A;    // $9ABC
        default: goto L_9ACF;    // $9ABC
    }    // $9ABC
L_9ACB:
L_9ACC:
    *(byte*)&local9 = 1;    // $9ACC
    while (1) {    // $9ACF
L_9ACF:
        local10 = pick_province_for_officer(arg1);    // $9AD4
        select_mode = 0;    // $9AD6
        local11 = select_one_officer(*(byte*)&local9, call_in_bank(2, 224, 0xBB75, local10, 1), 0, 0, 30);    // $9AFA
        if (!(select_one_officer(*(byte*)&local9, call_in_bank(2, 224, 0xBB75, local10, 1), 0, 0, 30))) goto L_9B4E;    // $9AFB
        draw_season_banner(2);    // $9B06
        draw_fmt_mode1_c69d(0xAA27, draw_entity_name(local11, 0));    // $9B14
        if (!(read_button_p0_cc69())) goto L_9B4E;    // $9B1B
        *(byte*)((local11 + 8)) = 100;    // $9B23
        *(byte*)(fp - 5) = (vm_rng_mod(*(byte*)((arg2 + 1))) + 5);    // $9B2D
        switch (*(byte*)&arg3) {    // $9B33
            case 0: goto L_9B5C;    // $9B33
            case 1: goto L_9B5C;    // $9B33
            case 2: goto L_9B5C;    // $9B33
            case 3: goto L_9B77;    // $9B33
            default: goto L_9B69;    // $9B33
        }    // $9B33
L_9B42:
        goto L_9ACC;    // $9B43
L_9B46:
        goto L_9ACC;    // $9B47
L_9B4A:
        goto L_9ACC;    // $9B4B
L_9B4E:
        redraw_strategic_map();    // $9B55
        continue;    // $9B59
    }
L_9B5C:
L_9B69:
    add_stat_bonus(local11, *(byte*)(fp - 5), *(byte*)&arg3);    // $9B65
    return draw_reward_msg(local11, *(byte*)&arg3, *(byte*)(fp - 5));    // $9B76
L_9B77:
    *(byte*)((local11 + 2)) = (*(byte*)((local11 + 2)) | 64);    // $9B7F
    goto L_9B69;    // $9B80
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9B83
// $9B83 grant_special_status
// (body @ $9B88)

word grant_special_status(word arg1) {
    draw_window_msg_df12();    // $9B88
    *(byte*)((arg1 + 7)) = (*(byte*)((arg1 + 7)) | 64);    // $9B93
    draw_fmt_mode1(msg_we_will_no_longer_fear);    // $9B97
    return confirm_or_blink();    // $9B9E
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9B9F
// $9B9F maximize_officer_support
// (body @ $9BA4)

word maximize_officer_support(word arg1) {
    draw_window_msg_df12();    // $9BA4
    *(byte*)((arg1 + 6)) = 100;    // $9BAC
    *(byte*)((*(word*)(arg1) + 6)) = 100;    // $9BB3
    draw_fmt_mode1_c69d(0xAA4E);    // $9BB7
    return confirm_or_blink();    // $9BBE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9BBF
// $9BBF pick_random_unrevealed_event
// (body @ $9BC4)

word pick_random_unrevealed_event(void) {
    do {    // $9BC4
        *(byte*)(fp - 1) = vm_rng_mod(16);    // $9BCA
    } while (!(((1 << *(byte*)(fp - 1)) & mem_784E)));    // $9BD8
    return *(byte*)(fp - 1);    // $9BDE
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9BDF
// $9BDF draw_event_illustration
// (body @ $9BE4)

word draw_event_illustration(word arg1) {
    load_palette_set(2);    // $9BE5
    vm_syscall(5, 0xAA79);    // $9BED
    *(byte*)(fp - 3) = 28;    // $9BF3
    *(byte*)&local8 = ((((unsigned)(arg1 - 0xA7F4) / (unsigned)26) != 14) ? *(byte*)(arg1) : 0);    // $9C09
    if ((*(byte*)&local8 == 5)) {    // $9C11
    *(byte*)&local8 = (*(byte*)&local8 - 1);    // $9C18
    }
L_9C1B:
    *(word*)(fp - 5) = ((*(byte*)&local8 * 35) + 0xBDBE);    // $9C25
    *(word*)(fp - 7) = ((*(byte*)&local8 * 35) + 0xBE6D);    // $9C31
    goto L_9C9C;    // $9C34
L_9C37:
    goto L_9C8C;    // $9C38
L_9C3B:
    read_banked_data(2, 245, *(word*)(fp - 5), (fp - 9), 1);    // $9C46
    read_banked_data(2, 245, *(word*)(fp - 7), &local7, 1);    // $9C55
    vm_syscall(9, *(byte*)(fp - 3), (*(byte*)(fp - 1) << 3), ((*(byte*)&local11 << 3) - 1), *(byte*)(fp - 9), *(byte*)&local7);    // $9C73
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 1);    // $9C7A
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 1);    // $9C7F
    *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $9C85
L_9C8C:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9C8C
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)19)) goto L_9C3B;    // $9C95
L_9C9C:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $9C9C
    if (((unsigned)*(byte*)&local11 < (unsigned)15)) goto L_9C37;    // $9CA4
    return ((unsigned)*(byte*)&local11 < (unsigned)15);    // $9CA7
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9CA8
// $9CA8 run_special_event
// (body @ $9CAD)

word run_special_event(word arg1) {
    play_record_theme(work_record);    // $9CB0
    open_window(6, 8, 0);    // $9CBE
    *(byte*)(fp - 1) = pick_random_unrevealed_event();    // $9CC5
    local10 = ((pick_random_unrevealed_event() * 26) + 0xA7F4);    // $9CCF
    set_cursor_clamped(7, 15);    // $9CD2
    draw_fmt(msg_master_we_ve_taken, draw_entity_name(*(word*)(arg1), 0));    // $9CE2
    draw_fmt(msg_c1_c0_as_war_spoils, (local10 + 2));    // $9CEC
    draw_event_illustration(local10);    // $9CF1
    confirm_or_blink();    // $9CF5
    wait_blink(3);    // $9CF9
    hide_sprites(28, 35);    // $9D01
    close_window();    // $9D0C
    load_palette_set(0);    // $9D11
    *(byte*)&local11 = *(byte*)(local10);    // $9D17
    switch (*(byte*)(local10)) {    // $9D1A
    case 0:
    case 1:
    case 2:
    case 3:
    default:
L_9D37:
        run_reward_ceremony(arg1, local10, *(byte*)&local11);    // $9D33
        mem_784E = (mem_784E & (~(1 << *(byte*)(fp - 1))));    // $9D44
        return mem_784E;    // $9D47
    case 4:
        grant_special_status(arg1);    // $9D49
        goto L_9D37;    // $9D4D
    case 5:
        maximize_officer_support(arg1);    // $9D51
        goto L_9D37;    // $9D55
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9D58
// $9D58 count_province_officers
// (body @ $9D5D)

word count_province_officers(word arg1) {
    *(byte*)(fp - 1) = 0;    // $9D5E
    phi_val_9d6f = (arg1 + 2);    // $9D63
    while (*(word*)(fp - 3)) {    // $9D6F
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $9D6A
        phi_val_9d6f = *(word*)(fp - 3);    // $9D6D
        *(word*)(fp - 3) = *(word*)(phi_val_9d6f);    // $9D70
    }
    return *(byte*)(fp - 1);    // $9D7A
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9D7B
// $9D7B maybe_surrender_event
// (body @ $9D80)

word maybe_surrender_event(word arg1, word arg2) {
    if (((unify_progress == 16))) return (unify_progress == 16);    // $9D86
    *(byte*)(fp - 1) = count_province_officers(arg1);    // $9D8F
    if ((((unsigned)(arg2 - 0x73F4) / (unsigned)25) == 9)) {    // $9D9C
    } else {
    if (!(((unsigned)*(byte*)(fp - 1) >= (unsigned)((unify_progress * 6) + 4)))) goto L_9DBB;    // $9DAF
    goto L_9DBC;    // $9DB8
L_9DBB:
    }
L_9DBC:
    *(byte*)&local11 = 3;    // $9DBC
    phi_ret_9de7 = 0;    // $9DD8
    if ((((unsigned)vm_rng_mod(100) < (unsigned)*(byte*)((*(byte*)&local11 + 0xAAAE))) ? 1 : phi_ret_9de7)) {    // $9DD8
    run_special_event(arg1);    // $9DDC
    unify_progress = (unify_progress + 1);    // $9DE4
    phi_ret_9de7 = unify_progress;    // $9DE4
    }
L_9DE7:
    return phi_ret_9de7;    // $9DE7
    }
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9DE8
// $9DE8 clear_ruler_officer_assignments
// (body @ $9DED)

word clear_ruler_officer_assignments(word arg1) {
    *(byte*)(fp - 1) = 0;    // $9DEE
    *(byte*)&local11 = 0;    // $9DF2
    local10 = 0;    // $9DF6
    *(byte*)(fp - 1) = ((unsigned)(arg1 - 0x71D4) / (unsigned)34);    // $9DFF
    local10 = 0x6031;    // $9E05
    *(byte*)&local11 = 0;    // $9E07
    while (((unsigned)*(byte*)&local11 < (unsigned)215)) {    // $9E42
        if ((*(word*)((local10 + 19)) != 1)) {    // $9E14
        if ((*(byte*)((local10 + 10)) == *(byte*)(fp - 1))) {    // $9E20
        *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) & 217);    // $9E2C
        *(byte*)((local10 + 10)) = 255;    // $9E33
        }
        }
L_9E34:
        *(byte*)&local11 = (*(byte*)&local11 + 1);    // $9E38
        local10 = (local10 + 21);    // $9E3F
    }
    return ((unsigned)*(byte*)&local11 < (unsigned)215);    // $9E4C
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9E4D
// $9E4D abandon_province_officers
// (body @ $9E52)

word abandon_province_officers(word arg1) {
    local11 = 0;    // $9E53
    local10 = 0;    // $9E55
    local9 = 0;    // $9E57
    *(byte*)(fp - 7) = 0;    // $9E59
    *(byte*)(fp - 7) = is_province_flag_set(arg1);    // $9E61
    phi_val_9f1d = (arg1 + 2);    // $9E66
    goto L_9F1D;    // $9E66
L_9E69:
    if (((*(byte*)((local9 + 15)) != 255) ? 1 : 0)) goto L_9F1C;    // $9E78
    local11 = *(word*)((local9 + 2));    // $9E7E
    apply_loyalty_drop(local11, arg1);    // $9E88
    phi_val_9f17 = *(word*)(local11);    // $9E8E
    goto L_9F17;    // $9E8E
L_9E91:
    local10 = *(word*)(local11);    // $9E93
    apply_loyalty_drop(local11, arg1);    // $9E9D
    if (((unsigned)*(byte*)((local11 + 8)) < (unsigned)(vm_rng_mod(10) + 20))) {    // $9EAE
    unlink_record(local9, local11);    // $9EBA
    if (*(byte*)(fp - 7)) {    // $9EC1
    draw_window_msg_df12();    // $9EC4
    draw_fmt(msg_c1_master, draw_entity_name(*(word*)(arg1), 0));    // $9ED3
    draw_fmt(msg_of_province_has_become_a, draw_entity_name(local11, 0), (((unsigned)(local9 - 0x73F4) / (unsigned)25) + 1));    // $9EEB
    }
L_9EF2:
    sfx_confirm();    // $9EEF
    }
L_9F16:
    dismiss_officer(*(word*)(((vm_rng_mod(call_in_bank(2, 224, 0xA909, local9)) << 1) + 0x7BE1)), local11);    // $9F12
    phi_val_9f17 = local10;    // $9F16
L_9F17:
    local11 = phi_val_9f17;    // $9F17
    if (local11) goto L_9E91;    // $9F19
L_9F1C:
    phi_val_9f1d = local9;    // $9F1C
L_9F1D:
    local9 = *(word*)(phi_val_9f1d);    // $9F1E
    if (local9) goto L_9E69;    // $9F20
    return local9;    // $9F23
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9F24
// $9F24 pick_recruit_target
// (body @ $9F29)

word pick_recruit_target(word arg1) {
    local11 = 0;    // $9F2A
    local10 = 0;    // $9F2C
    local9 = 0;    // $9F2E
    *(byte*)(fp - 7) = 0;    // $9F30
    *(byte*)&local8 = 0;    // $9F34
    local9 = 0;    // $9F38
    *(byte*)(fp - 7) = 0;    // $9F3A
    phi_val_9f71 = 0x7A0F;    // $9F40
    while (*(word*)(local11)) {    // $9F71
        if ((get_entity_namefield_word(local10, 0) & get_entity_namefield_word(arg1, 0))) {    // $9F52
        *(byte*)&local8 = get_entity_namefield_byte(local10, 2);    // $9F5F
        if (((unsigned)get_entity_namefield_byte(local10, 2) > (unsigned)*(byte*)(fp - 7))) {    // $9F64
        local9 = local10;    // $9F68
        *(byte*)(fp - 7) = *(byte*)&local8;    // $9F6C
        }
        }
L_9F6F:
        phi_val_9f71 = (local11 + 2);    // $9F70
        local11 = phi_val_9f71;    // $9F71
        local10 = *(word*)(local11);    // $9F74
    }
    if (!(!(local9))) return local9;    // $9F79
    *(byte*)(fp - 7) = 0;    // $9F7F
    phi_val_9fbe = 0x7A0F;    // $9F85
    while (*(word*)(local11)) {    // $9FBE
        *(byte*)&local8 = ((officer_avg_attr(local10) + 50) - ((unsigned)officer_attr_diff(local10, arg1) >> 1));    // $9FAC
        if (((unsigned)((officer_avg_attr(local10) + 50) - ((unsigned)officer_attr_diff(local10, arg1) >> 1)) > (unsigned)*(byte*)(fp - 7))) {    // $9FB1
        local9 = local10;    // $9FB5
        *(byte*)(fp - 7) = *(byte*)&local8;    // $9FB9
        }
L_9FBC:
        phi_val_9fbe = (local11 + 2);    // $9FBD
        local11 = phi_val_9fbe;    // $9FBE
        local10 = *(word*)(local11);    // $9FC1
    }
    return local9;    // $9FC6
}

// Decompiled from C:\Users\Chris.Isaacson\rot3k2-decompiler\source\asm\bank15.asm sub $9FC7
// $9FC7 clear_freed_province_flags
// (body @ $9FCC)

word clear_freed_province_flags(word arg1, word arg2) {
    *(word*)(fp - 3) = 0;    // $9FCD
    *(byte*)(fp - 1) = 0;    // $9FD0
    if (!((*(word*)(((*(byte*)(fp - 1) << 1) + 0x7A0F)) == arg2))) goto L_A00D;    // $9FDE
    *(word*)(fp - 3) = ((*(byte*)((*(byte*)(fp - 1) + 0x7EB5)) * 25) + 0x73F4);    // $9FF0
    *(byte*)((*(word*)(fp - 3) + 16)) = (*(byte*)((*(word*)(fp - 3) + 16)) & 251);    // $9FFD
}
