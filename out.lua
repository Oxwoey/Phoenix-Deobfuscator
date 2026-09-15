return (function(...)
    local f0_r0, f0_r1, f0_r2, f0_r3, f0_r4, f0_r5, f0_r6, f0_r7, f0_r8, f0_r9, f0_r10, f0_r11, f0_r12, f0_r13, f0_r14, f0_r15, f0_r16, f0_r17, f0_r18, f0_r19, f0_r20, f0_r21, f0_r22, f0_r23, f0_r24, f0_r25, f0_r26, f0_r27, f0_r28, f0_r29, f0_r30, f0_r31, f0_r32, f0_r33, f0_r34, f0_r35, f0_r36, f0_r37, f0_r38, f0_r39, f0_r40, f0_r41, f0_r42, f0_r43, f0_r44, f0_r45, f0_r46, f0_r47, f0_r48, f0_r49, f0_r50, f0_r51, f0_r52, f0_r53, f0_r54, f0_r55, f0_r56, f0_r57, f0_r58, f0_r59, f0_r60, f0_r61, f0_r62, f0_r63, f0_r64, f0_r65, f0_r66, f0_r67, f0_r68, f0_r69, f0_r70, f0_r71, f0_r72, f0_r73, f0_r74, f0_r75, f0_r76, f0_r77, f0_r78, f0_r79, f0_r80, f0_r81, f0_r82, f0_r83, f0_r84, f0_r85, f0_r86, f0_r87, f0_r88, f0_r89, f0_r90, f0_r91, f0_r92, f0_r93, f0_r94, f0_r95, f0_r96, f0_r97, f0_r98;
    f0_r0 = true;
    f0_r1 = 0;
    f0_r2 = string;
    f0_r2 = f0_r2.gmatch;
    f0_r3 = string;
    f0_r3 = f0_r3.split;
    if not f0_r3 then
        f0_r3 = function(p1_0, p1_1)
            local f1_r0, f1_r1, f1_r2, f1_r3, f1_r4, f1_r5, f1_r6, f1_r7, f1_r8, f1_r9, f1_r10 = p1_0, p1_1, nil, nil, nil, nil, nil, nil, nil, nil, nil;
            f1_r2 = {};
            f1_r3 = 1;
            f1_r4 = #f1_r0;
            f1_r5 = 1;
            f1_r3 = f1_r3 - f1_r5;
            while true do
                f1_r3 = f1_r3 + f1_r5;
                f1_r6 = f1_r3;
                if not (f1_r5 > 0 and f1_r3 <= f1_r4 or f1_r5 <= 0 and f1_r3 >= f1_r4) then
                    break;
                end;
                f1_r7 = string.sub(f1_r0, f1_r6, f1_r6);
                f1_r2[f1_r6] = f1_r7; 
            end;
            return f1_r2; 
        end;
    end;
    f0_r4 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_0123456789";
    f0_r5 = "";
    f0_r3 = f0_r3(f0_r4, f0_r5);
    f0_r4 = xpcall;
    if not f0_r4 then
        f0_r4 = function()
            local f2_r0, f2_r1;
            while true do end; 
        end;
    end;
    f0_r5 = getfenv;
    f0_r6 = _G;
    if not f0_r6 then
        f0_r6 = {};
    end;
    f0_r7 = type;
    f0_r8 = getfenv;
    f0_r7 = f0_r7(f0_r8);
    if f0_r7 == "function" then
        f0_r7 = getfenv;
        f0_r7 = f0_r7();
        f0_r8 = type;
        f0_r9 = f0_r7;
        f0_r8 = f0_r8(f0_r9);
        if f0_r8 == "table" then
            f0_r6 = f0_r7;
        end;
    end;
    f0_r7 = pcall;
    f0_r8 = type;
    f0_r9 = tostring;
    f0_r10 = setmetatable;
    f0_r11 = print;
    f0_r12 = error;
    f0_r13 = rawget;
    f0_r14 = function(p3_0)
        local f3_r0, f3_r1, f3_r2, f3_r3, f3_r4, f3_r5, f3_r6, f3_r7, f3_r8, f3_r9, f3_r10 = p3_0, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil;
        f3_r1 = "";
        f3_r2 = 1;
        f3_r3 = f3_r0;
        if not f3_r0 then
            f3_r3 = 6;
        end;
        f3_r4 = 1;
        f3_r2 = f3_r2 - f3_r4;
        while true do
            f3_r2 = f3_r2 + f3_r4;
            f3_r5 = f3_r2;
            if not (f3_r4 > 0 and f3_r2 <= f3_r3 or f3_r4 <= 0 and f3_r2 >= f3_r3) then
                break;
            end;
            f3_r6 = f3_r1;
            f3_r8 = math.random;
            f3_r10 = #f0_r3;
            f3_r8 = f3_r8(1, f3_r10);
            f3_r7 = f0_r3[f3_r8];
            f3_r1 = f3_r6 .. f3_r7; 
        end;
        return f3_r1; 
    end;
    f0_r15 = function()
        local f4_r0, f4_r1, f4_r2;
        f4_r0 = pcall;
        f4_r1 = function()
            local f5_r0, f5_r1, f5_r2, f5_r3, f5_r4, f5_r5, f5_r6, f5_r7;
            f5_r0 = type;
            f5_r1 = f0_r6;
            f5_r0 = f5_r0(f5_r1);
            if f5_r0 == "table" then
                f5_r0 = f0_r6;
                f5_r1 = f0_r14;
                f5_r2 = 11;
                f5_r1 = f5_r1(f5_r2);
                f5_r0 = f5_r0[f5_r1];
            end;
            f5_r0 = {};
            f5_r1 = 1;
            f5_r2 = 30000;
            f5_r3 = 1;
            f5_r1 = f5_r1 - f5_r3;
            while true do
                f5_r1 = f5_r1 + f5_r3;
                f5_r4 = f5_r1;
                if not (f5_r3 > 0 and f5_r1 <= f5_r2 or f5_r3 <= 0 and f5_r1 >= f5_r2) then
                    break;
                end;
                f5_r5 = table.insert;
                f5_r7 = math;
                f5_r8 = f5_r7;
                f5_r7 = f5_r7["random"];
                f5_r5(f5_r0, f5_r7()); 
            end;
            f5_r1 = string;
            f5_r1 = f5_r1.find;
            f5_r2 = string;
            f5_r2 = f5_r2.rep;
            f5_r3 = "sigma";
            f5_r4 = 20000;
            f5_r2 = f5_r2(f5_r3, f5_r4);
            f5_r3 = ".*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*#";
            f5_r1(f5_r2, f5_r3);
            return; 
        end;
        f4_r0(f4_r1);
        f4_r0 = "F";
        while true do
            f4_r1 = f4_r0;
            f4_r2 = f4_r0;
            f4_r0 = f4_r1 .. f4_r2; 
        end; 
    end;
    f0_r16 = function(p6_0)
        local f6_r0, f6_r1, f6_r2 = p6_0, nil, nil;
        f6_r1 = f0_r1 + 1;
        f0_r1 = f6_r1;
        f6_r1 = function()
            local f7_r0, f7_r1;
            f6_r1();
            return; 
        end;
        f6_r2 = f6_r1;
        f6_r2();
        while true do
            f6_r2 = f0_r15;
            f6_r2(); 
        end; 
    end;
    f0_r17 = pcall;
    f0_r18 = function()
        local f8_r0, f8_r1;
        f8_r0 = 0;
        return; 
    end;
    f0_r17 = f0_r17(f0_r18);
    if not f0_r17 then
        f0_r17 = f0_r16;
        f0_r17();
    end;
    f0_r17 = pcall;
    if not f0_r17 then
        f0_r17 = f0_r16;
        f0_r17();
    else
        f0_r17 = pcall;
        f0_r18 = function()
            local f9_r0, f9_r1;
            return; 
        end;
        f0_r17 = f0_r17(f0_r18);
        if not f0_r17 then
            f0_r17 = f0_r16;
            f0_r17();
        end;
    end;
    f0_r17 = type;
    f0_r18 = select;
    f0_r17 = f0_r17(f0_r18);
    if f0_r17 == "function" then
        f0_r17 = select;
        f0_r18 = "#";
        f0_r19 = 1;
        f0_r20 = 2;
        f0_r21 = 3;
        f0_r22 = 4;
        f0_r23 = 5;
        f0_r17 = f0_r17(f0_r18, f0_r19, f0_r20, f0_r21, f0_r22, f0_r23);
        if f0_r17 ~= 5 then
            f0_r0 = false;
            f0_r18 = f0_r16;
            f0_r18();
        end;
    end;
    f0_r17 = type;
    f0_r18 = f0_r4;
    f0_r17 = f0_r17(f0_r18);
    if f0_r17 == "function" then
        f0_r17 = false;
        f0_r18 = f0_r4;
        f0_r19 = function()
            local f10_r0, f10_r1;
            f0_r17 = true;
            return; 
        end;
        f0_r20 = function()
            local f11_r0, f11_r1;
            return; 
        end;
        f0_r18 = f0_r18(f0_r19, f0_r20);
        if not f0_r18 then
            f0_r0 = false;
            f0_r19 = f0_r16;
            f0_r19();
        else
            if not f0_r17 then
                f0_r0 = false;
                f0_r19 = f0_r16;
                f0_r19();
            end;
        end;
    end;
    f0_r17 = #f0_r3;
    if f0_r17 ~= 63 then
        f0_r0 = false;
        f0_r17 = f0_r16;
        f0_r17();
    end;
    f0_r17 = pcall;
    f0_r18 = function()
        local f12_r0, f12_r1, f12_r2;
        error("phx_canary", 0);
        return; 
    end;
    f0_r17, f0_r18 = f0_r17(f0_r18);
    if f0_r17 then
        f0_r0 = false;
        f0_r19 = f0_r16;
        f0_r19();
    else
        f0_r19 = type;
        f0_r20 = f0_r18;
        f0_r19 = f0_r19(f0_r20);
        if f0_r19 ~= "string" then
            f0_r0 = false;
            f0_r19 = f0_r16;
            f0_r19();
        else
            f0_r19 = string;
            f0_r19 = f0_r19.find;
            f0_r20 = f0_r18;
            f0_r21 = "phx_canary";
            f0_r19 = f0_r19(f0_r20, f0_r21);
            if not f0_r19 then
                f0_r0 = false;
                f0_r19 = f0_r16;
                f0_r19();
            end;
        end;
    end;
    f0_r19 = type;
    f0_r20 = getfenv;
    f0_r19 = f0_r19(f0_r20);
    if f0_r19 == "function" then
        f0_r19 = getfenv;
        f0_r19 = f0_r19();
        f0_r20 = getfenv;
        f0_r20 = f0_r20();
        if f0_r19 ~= f0_r20 then
            f0_r19 = f0_r16;
            f0_r19();
        end;
    end;
    f0_r19 = type;
    f0_r20 = f0_r5;
    f0_r19 = f0_r19(f0_r20);
    if f0_r19 == "function" then
        f0_r19 = f0_r5;
        f0_r19 = f0_r19();
        f0_r20 = type;
        f0_r21 = f0_r19;
        f0_r20 = f0_r20(f0_r21);
        if f0_r20 == "table" then
            f0_r20 = f0_r10;
            f0_r21 = {};
            f0_r22 = {};
            f0_r23 = function()
                local f13_r0, f13_r1;
                f0_r0 = false;
                return ""; 
            end;
            f0_r22.__tostring = f0_r23;
            f0_r22.__metatable = "AT_LOCKED2";
            f0_r20 = f0_r20(f0_r21, f0_r22);
            f0_r21 = function()
                local f14_r0, f14_r1;
                f0_r0 = false;
                f0_r16();
                return; 
            end;
            f0_r19[f0_r20] = f0_r21;
            f0_r21 = f0_r14;
            f0_r22 = math;
            f0_r22 = f0_r22.random;
            f0_r23 = 1;
            f0_r24 = 100;
            f0_r21 = f0_r21(f0_r22(f0_r23, f0_r24));
            f0_r22 = f0_r19[f0_r21];
            if f0_r22 then
                f0_r0 = false;
                f0_r22 = f0_r16;
                f0_r22();
            end;
        end;
    end;
    f0_r19 = f0_r10;
    f0_r20 = {};
    f0_r21 = {};
    f0_r22 = function()
        local f15_r0, f15_r1, f15_r2, f15_r3, f15_r4, f15_r5, f15_r6;
        f15_r0 = "POISON";
        f15_r1 = 1;
        f15_r2 = 28;
        f15_r3 = 1;
        f15_r1 = f15_r1 - f15_r3;
        while true do
            f15_r1 = f15_r1 + f15_r3;
            f15_r4 = f15_r1;
            if not (f15_r3 > 0 and f15_r1 <= f15_r2 or f15_r3 <= 0 and f15_r1 >= f15_r2) then
                break;
            end;
            f15_r5 = f15_r0;
            f15_r6 = f15_r0;
            f15_r0 = f15_r5 .. f15_r6; 
        end;
        return f15_r0; 
    end;
    f0_r21.__tostring = f0_r22;
    f0_r22 = function()
        local f16_r0, f16_r1, f16_r2, f16_r3, f16_r4, f16_r5, f16_r6;
        f16_r0 = "POISON";
        f16_r1 = 1;
        f16_r2 = 28;
        f16_r3 = 1;
        f16_r1 = f16_r1 - f16_r3;
        while true do
            f16_r1 = f16_r1 + f16_r3;
            f16_r4 = f16_r1;
            if not (f16_r3 > 0 and f16_r1 <= f16_r2 or f16_r3 <= 0 and f16_r1 >= f16_r2) then
                break;
            end;
            f16_r5 = f16_r0;
            f16_r6 = f16_r0;
            f16_r0 = f16_r5 .. f16_r6; 
        end;
        return f16_r0; 
    end;
    f0_r21.__concat = f0_r22;
    f0_r21.__metatable = "AT_POISON";
    f0_r19 = f0_r19(f0_r20, f0_r21);
    f0_r20 = rawget;
    if f0_r20 then
        f0_r20 = type;
        f0_r21 = f0_r6;
        f0_r20 = f0_r20(f0_r21);
        if f0_r20 ~= "table" then
            f0_r20 = false;
        else
            f0_r20 = rawget;
            f0_r21 = f0_r6;
            f0_r22 = "loadstring";
            f0_r20 = f0_r20(f0_r21, f0_r22);
            if not f0_r20 then
                f0_r20 = rawget;
                f0_r21 = f0_r6;
                f0_r22 = "load";
                f0_r20 = f0_r20(f0_r21, f0_r22);
            end;
        end;
    end;
    if f0_r20 then
        f0_r21 = type;
        f0_r22 = f0_r20;
        f0_r21 = f0_r21(f0_r22);
        if f0_r21 == "function" then
            f0_r21 = pcall;
            f0_r22 = f0_r20;
            f0_r23 = f0_r19;
            f0_r21(f0_r22, f0_r23);
        end;
    end;
    f0_r21 = math;
    f0_r21 = f0_r21.random;
    f0_r22 = table;
    if not f0_r22 then
        f0_r22 = unpack;
    else
        f0_r22 = table;
        f0_r22 = f0_r22.unpack;
        if not f0_r22 then
            f0_r22 = unpack;
        end;
    end;
    f0_r23 = f0_r21;
    f0_r24 = 5;
    f0_r25 = 10;
    f0_r23 = f0_r23(f0_r24, f0_r25);
    f0_r24 = 0;
    f0_r25 = 0;
    f0_r26 = {};
    f0_r27 = pcall;
    f0_r28 = function()
        local f17_r0, f17_r1, f17_r2, f17_r3, f17_r4;
        f17_r0 = math.random(1, 16777216);
        f17_r1 = f0_r14(16);
        f17_r1 = f17_r1 .. "x";
        f17_r2 = math.random(1, 16777216);
        f17_r1 = f17_r1 ^ f17_r2;
        f17_r0 = f17_r0 - f17_r1;
        f17_r1 = f0_r14(6);
        f17_r1 = f17_r1 / f17_r0;
        return f17_r1; 
    end;
    do
        local __vals = {
            f0_r27(f0_r28)
        };
        for __i = 1, #__vals do
            f0_r26[0 + __i] = __vals[__i]; 
        end; 
    end;
    f0_r27 = tostring;
    f0_r28 = f0_r26[2];
    f0_r27 = f0_r27(f0_r28);
    f0_r28 = f0_r2;
    f0_r29 = f0_r27;
    f0_r30 = ":(%d*):";
    f0_r28 = f0_r28(f0_r29, f0_r30);
    f0_r28 = f0_r28();
    if not f0_r28 then
        f0_r29 = 0;
    else
        f0_r29 = tonumber;
        f0_r30 = f0_r28;
        f0_r29 = f0_r29(f0_r30);
        if not f0_r29 then
            f0_r29 = 0;
        end;
    end;
    f0_r30 = 1;
    f0_r31 = f0_r23;
    f0_r32 = 1;
    f0_r30 = f0_r30 - f0_r32;
    while true do
        f0_r30 = f0_r30 + f0_r32;
        f0_r33 = f0_r30;
        if not (f0_r32 > 0 and f0_r30 <= f0_r31 or f0_r32 <= 0 and f0_r30 >= f0_r31) then
            break;
        end;
        f0_r34 = f0_r21;
        f0_r35 = 1;
        f0_r36 = 10;
        f0_r34 = f0_r34(f0_r35, f0_r36);
        f0_r35 = f0_r21;
        f0_r36 = 0;
        f0_r37 = 255;
        f0_r35 = f0_r35(f0_r36, f0_r37);
        f0_r36 = f0_r21;
        f0_r37 = 1;
        f0_r38 = f0_r34;
        f0_r36 = f0_r36(f0_r37, f0_r38);
        f0_r37 = f0_r21;
        f0_r38 = 1;
        f0_r39 = 2;
        f0_r37 = f0_r37(f0_r38, f0_r39);
        if f0_r37 == 1 then
            f0_r37 = true;
        else
            f0_r37 = false;
        end;
        f0_r38 = string;
        f0_r38 = f0_r38.gsub;
        f0_r39 = f0_r27;
        f0_r40 = ":(%d*):";
        f0_r41 = ":";
        f0_r42 = tostring;
        f0_r43 = f0_r21;
        f0_r44 = 0;
        f0_r45 = 10000;
        f0_r42 = f0_r42(f0_r43(f0_r44, f0_r45));
        f0_r43 = ":";
        f0_r41 = f0_r41 .. f0_r42 .. f0_r43;
        f0_r38 = f0_r38(f0_r39, f0_r40, f0_r41);
        f0_r39 = {};
        f0_r40 = pcall;
        f0_r41 = function()
            local f18_r0, f18_r1, f18_r2, f18_r3, f18_r4, f18_r5, f18_r6, f18_r7;
            f18_r0 = f0_r21;
            f18_r1 = 1;
            f18_r2 = 2;
            f18_r0 = f18_r0(f18_r1, f18_r2);
            if f18_r0 == 1 then
                f18_r0 = f0_r2;
                f18_r1 = tostring;
                f18_r2 = {};
                f18_r3 = pcall;
                f18_r4 = function()
                    local f19_r0, f19_r1, f19_r2, f19_r3;
                    f19_r0 = math.random(1, 16777216);
                    f19_r1 = math.random(1, 16777216);
                    f19_r1 = "Rx" ^ f19_r1;
                    f19_r0 = f19_r0 - f19_r1;
                    f19_r1 = "S" / f19_r0;
                    return f19_r1; 
                end;
                do
                    local __vals = {
                        f18_r3(f18_r4)
                    };
                    for __i = 1, #__vals do
                        f18_r2[0 + __i] = __vals[__i]; 
                    end; 
                end;
                f18_r2 = f18_r2[2];
                f18_r1 = f18_r1(f18_r2);
                f18_r2 = ":(%d*):";
                f18_r0 = f18_r0(f18_r1, f18_r2);
                f18_r0 = f18_r0();
                if not f18_r0 then
                    f18_r1 = 0;
                else
                    f18_r1 = tonumber;
                    f18_r2 = f18_r0;
                    f18_r1 = f18_r1(f18_r2);
                    if not f18_r1 then
                        f18_r1 = 0;
                    end;
                end;
                f18_r2 = f0_r29;
                if f18_r2 ~= f18_r1 then
                    f18_r2 = false;
                    f0_r0 = f18_r2;
                end;
            else
                f18_r0 = f0_r33;
                f18_r1 = f0_r23;
                if f18_r0 == f18_r1 then
                    f18_r0 = f0_r2;
                    f18_r1 = tostring;
                    f18_r2 = {};
                    f18_r3 = pcall;
                    f18_r4 = function()
                        local f19_r0, f19_r1, f19_r2, f19_r3;
                        f19_r0 = math.random(1, 16777216);
                        f19_r1 = math.random(1, 16777216);
                        f19_r1 = "Rx" ^ f19_r1;
                        f19_r0 = f19_r0 - f19_r1;
                        f19_r1 = "S" / f19_r0;
                        return f19_r1; 
                    end;
                    do
                        local __vals = {
                            f18_r3(f18_r4)
                        };
                        for __i = 1, #__vals do
                            f18_r2[0 + __i] = __vals[__i]; 
                        end; 
                    end;
                    f18_r2 = f18_r2[2];
                    f18_r1 = f18_r1(f18_r2);
                    f18_r2 = ":(%d*):";
                    f18_r0 = f18_r0(f18_r1, f18_r2);
                    f18_r0 = f18_r0();
                    if not f18_r0 then
                        f18_r1 = 0;
                    else
                        f18_r1 = tonumber;
                        f18_r2 = f18_r0;
                        f18_r1 = f18_r1(f18_r2);
                        if not f18_r1 then
                            f18_r1 = 0;
                        end;
                    end;
                    f18_r2 = f0_r29;
                    if f18_r2 ~= f18_r1 then
                        f18_r2 = false;
                        f0_r0 = f18_r2;
                    end;
                end;
            end;
            f18_r0 = f0_r37;
            if f18_r0 then
                f18_r0 = error;
                f18_r1 = f0_r38;
                f18_r2 = 0;
                f18_r0(f18_r1, f18_r2);
            end;
            f18_r0 = {};
            f18_r1 = 1;
            f18_r2 = f0_r34;
            f18_r3 = 1;
            f18_r1 = f18_r1 - f18_r3;
            while true do
                f18_r1 = f18_r1 + f18_r3;
                f18_r4 = f18_r1;
                if not (f18_r3 > 0 and f18_r1 <= f18_r2 or f18_r3 <= 0 and f18_r1 >= f18_r2) then
                    break;
                end;
                f18_r5 = f0_r21(0, 255);
                f18_r0[f18_r4] = f18_r5; 
            end;
            f18_r1 = f0_r36;
            f18_r2 = f0_r35;
            f18_r0[f18_r1] = f18_r2;
            f18_r1 = f0_r22;
            f18_r2 = f18_r0;
            return f18_r1(f18_r2); 
        end;
        do
            local __vals = {
                f0_r40(f0_r41)
            };
            for __i = 1, #__vals do
                f0_r39[0 + __i] = __vals[__i]; 
            end; 
        end;
        if not f0_r37 then
            if f0_r0 then
                f0_r40 = f0_r39[1];
                if f0_r40 == true then
                    f0_r0 = true;
                else
                    f0_r0 = false;
                end;
            end;
            f0_r40 = f0_r39[1];
            if f0_r40 ~= true then
                f0_r0 = false;
            else
                f0_r40 = type;
                f0_r41 = f0_r36 + 1;
                f0_r41 = f0_r39[f0_r41];
                f0_r40 = f0_r40(f0_r41);
                if f0_r40 ~= "number" then
                    f0_r0 = false;
                else
                    f0_r40 = f0_r36 + 1;
                    f0_r40 = f0_r39[f0_r40];
                    f0_r40 = f0_r24 + f0_r40;
                    f0_r24 = f0_r40 % 256;
                end;
            end;
            f0_r40 = f0_r25 + f0_r35;
            f0_r25 = f0_r40 % 256;
        else
            if f0_r0 then
                f0_r40 = f0_r39[1];
                if f0_r40 ~= false then
                    f0_r0 = false;
                else
                    f0_r40 = type;
                    f0_r41 = f0_r39[2];
                    f0_r40 = f0_r40(f0_r41);
                    if f0_r40 == "string" then
                        f0_r0 = true;
                    else
                        f0_r0 = false;
                    end;
                end;
            end;
        end; 
    end;
    if f0_r24 ~= f0_r25 then
        f0_r0 = false;
    end;
    f0_r30 = getfenv;
    if not f0_r30 then
        f0_r30 = _G;
    else
        f0_r30 = getfenv;
        f0_r30 = f0_r30();
        if not f0_r30 then
            f0_r30 = _G;
        end;
    end;
    f0_r31 = f0_r30.game;
    f0_r32 = f0_r30.workspace;
    f0_r33 = f0_r30.Instance;
    f0_r34 = f0_r30.typeof;
    if not f0_r34 then
        f0_r34 = f0_r30.type;
    end;
    f0_r35 = f0_r30.Vector3;
    f0_r36 = f0_r30.Vector2;
    f0_r37 = f0_r30.CFrame;
    f0_r38 = f0_r30.Color3;
    f0_r39 = f0_r30.UDim2;
    f0_r40 = f0_r30.UDim;
    f0_r41 = f0_r30.Rect;
    f0_r42 = f0_r30.Ray;
    f0_r43 = f0_r30.Region3;
    f0_r44 = f0_r30.NumberRange;
    f0_r45 = f0_r30.NumberSequence;
    f0_r46 = f0_r30.ColorSequence;
    f0_r47 = f0_r30.ColorSequenceKeypoint;
    f0_r48 = f0_r30.NumberSequenceKeypoint;
    f0_r49 = f0_r30.PhysicalProperties;
    f0_r50 = f0_r30.Font;
    f0_r51 = f0_r30.PathWaypoint;
    f0_r52 = f0_r30.DateTime;
    f0_r53 = f0_r30.Vector2int16;
    f0_r54 = f0_r30.Vector3int16;
    f0_r55 = f0_r30.Enum;
    f0_r56 = f0_r30.TweenInfo;
    f0_r57 = f0_r30.Random;
    f0_r58 = f0_r30.BrickColor;
    f0_r59 = f0_r30.Faces;
    f0_r60 = f0_r30.Axes;
    f0_r61 = f0_r30.tonumber;
    f0_r62 = f0_r30.tostring;
    f0_r63 = f0_r30.task;
    f0_r64 = f0_r30.table;
    f0_r65 = f0_r30.bit32;
    f0_r66 = f0_r30.buffer;
    if f0_r31 then
        f0_r67 = pcall;
        f0_r68 = f0_r10;
        f0_r69 = f0_r31;
        f0_r70 = {};
        f0_r67 = f0_r67(f0_r68, f0_r69, f0_r70);
        if f0_r67 then
            f0_r0 = false;
            f0_r67 = f0_r16;
            f0_r67();
        end;
        f0_r67 = type;
        f0_r68 = f0_r31;
        f0_r67 = f0_r67(f0_r68);
        if f0_r67 == "table" then
            f0_r0 = false;
            f0_r67 = f0_r16;
            f0_r67();
        else
            f0_r67 = f0_r34;
            f0_r68 = f0_r31;
            f0_r67 = f0_r67(f0_r68);
            if f0_r67 ~= "Instance" then
                f0_r0 = false;
                f0_r67 = f0_r16;
                f0_r67();
            else
                f0_r67 = f0_r31.ClassName;
                if f0_r67 ~= "DataModel" then
                    f0_r0 = false;
                    f0_r67 = f0_r16;
                    f0_r67();
                end;
            end;
        end;
        f0_r67 = type;
        f0_r68 = getmetatable;
        f0_r69 = f0_r31;
        f0_r67 = f0_r67(f0_r68(f0_r69));
        if f0_r67 == "table" then
            f0_r0 = false;
            f0_r67 = f0_r16;
            f0_r67();
        end;
        f0_r67 = {
            [1] = 1
        };
        f0_r68 = f0_r67[f0_r31];
        if f0_r68 then
            f0_r0 = false;
            f0_r69 = f0_r16;
            f0_r69();
        end;
    end;
    f0_r67 = type;
    f0_r68 = f0_r63;
    f0_r67 = f0_r67(f0_r68);
    if f0_r67 == "table" then
        f0_r67 = type;
        f0_r68 = f0_r63.wait;
        f0_r67 = f0_r67(f0_r68);
        if f0_r67 == "function" then
            f0_r67 = _VERSION;
            if f0_r67 ~= "Luau" then
                f0_r0 = false;
                f0_r67 = f0_r16;
                f0_r67();
            end;
        end;
    end;
    if f0_r36 then
        f0_r67 = f0_r36.new;
        if f0_r67 then
            f0_r67 = f0_r36.new;
            f0_r68 = 10;
            f0_r69 = 20;
            f0_r67 = f0_r67(f0_r68, f0_r69);
            f0_r68 = f0_r34;
            f0_r69 = f0_r67;
            f0_r68 = f0_r68(f0_r69);
            if f0_r68 ~= "Vector2" then
                f0_r0 = false;
                f0_r68 = f0_r16;
                f0_r68();
            else
                f0_r68 = f0_r67.X;
                if f0_r68 ~= 10 then
                    f0_r0 = false;
                    f0_r68 = f0_r16;
                    f0_r68();
                else
                    f0_r68 = f0_r67.Y;
                    if f0_r68 ~= 20 then
                        f0_r0 = false;
                        f0_r68 = f0_r16;
                        f0_r68();
                    else
                        f0_r68 = type;
                        f0_r69 = f0_r67;
                        f0_r68 = f0_r68(f0_r69);
                        if f0_r68 == "table" then
                            f0_r0 = false;
                            f0_r68 = f0_r16;
                            f0_r68();
                        end;
                    end;
                end;
            end;
            f0_r68 = f0_r36.new;
            f0_r69 = 5;
            f0_r70 = 5;
            f0_r68 = f0_r68(f0_r69, f0_r70);
            f0_r68 = f0_r67 + f0_r68;
            f0_r69 = f0_r36.new;
            f0_r70 = 15;
            f0_r71 = 25;
            f0_r69 = f0_r69(f0_r70, f0_r71);
            if f0_r68 ~= f0_r69 then
                f0_r0 = false;
                f0_r68 = f0_r16;
                f0_r68();
            end;
        end;
    end;
    if f0_r35 then
        f0_r67 = f0_r35.new;
        if f0_r67 then
            f0_r67 = f0_r35.new;
            f0_r68 = 1;
            f0_r69 = 2;
            f0_r70 = 3;
            f0_r67 = f0_r67(f0_r68, f0_r69, f0_r70);
            f0_r68 = f0_r34;
            f0_r69 = f0_r67;
            f0_r68 = f0_r68(f0_r69);
            if f0_r68 ~= "Vector3" then
                f0_r0 = false;
                f0_r68 = f0_r16;
                f0_r68();
            else
                f0_r68 = f0_r67.X;
                if f0_r68 ~= 1 then
                    f0_r0 = false;
                    f0_r68 = f0_r16;
                    f0_r68();
                else
                    f0_r68 = f0_r67.Y;
                    if f0_r68 ~= 2 then
                        f0_r0 = false;
                        f0_r68 = f0_r16;
                        f0_r68();
                    else
                        f0_r68 = f0_r67.Z;
                        if f0_r68 ~= 3 then
                            f0_r0 = false;
                            f0_r68 = f0_r16;
                            f0_r68();
                        else
                            f0_r68 = type;
                            f0_r69 = f0_r67;
                            f0_r68 = f0_r68(f0_r69);
                            if f0_r68 == "table" then
                                f0_r0 = false;
                                f0_r68 = f0_r16;
                                f0_r68();
                            end;
                        end;
                    end;
                end;
            end;
            f0_r68 = f0_r35.one;
            if f0_r68 then
                f0_r68 = f0_r35.one;
                f0_r69 = 1;
                f0_r70 = 15;
                f0_r71 = 1;
                f0_r69 = f0_r69 - f0_r71;
                while true do
                    f0_r69 = f0_r69 + f0_r71;
                    f0_r72 = f0_r69;
                    if not (f0_r71 > 0 and f0_r69 <= f0_r70 or f0_r71 <= 0 and f0_r69 >= f0_r70) then
                        break;
                    end;
                    f0_r73 = f0_r21;
                    f0_r74 = 1;
                    f0_r75 = 67;
                    f0_r73 = f0_r73(f0_r74, f0_r75);
                    f0_r74 = f0_r68 * f0_r73;
                    f0_r75 = f0_r35.new;
                    f0_r76 = f0_r73;
                    f0_r77 = f0_r73;
                    f0_r78 = f0_r73;
                    f0_r75 = f0_r75(f0_r76, f0_r77, f0_r78);
                    if f0_r74 ~= f0_r75 then
                        f0_r0 = false;
                        f0_r74 = f0_r16;
                        f0_r74();
                    end; 
                end;
            end;
        end;
    end;
    if f0_r37 then
        f0_r67 = f0_r37.new;
        if f0_r67 then
            if f0_r35 then
                f0_r67 = f0_r35.new;
                if f0_r67 then
                    f0_r67 = f0_r37.new;
                    f0_r68 = 1;
                    f0_r69 = 2;
                    f0_r70 = 3;
                    f0_r67 = f0_r67(f0_r68, f0_r69, f0_r70);
                    f0_r68 = f0_r34;
                    f0_r69 = f0_r67;
                    f0_r68 = f0_r68(f0_r69);
                    if f0_r68 ~= "CFrame" then
                        f0_r0 = false;
                        f0_r68 = f0_r16;
                        f0_r68();
                    else
                        f0_r68 = type;
                        f0_r69 = f0_r67;
                        f0_r68 = f0_r68(f0_r69);
                        if f0_r68 == "table" then
                            f0_r0 = false;
                            f0_r68 = f0_r16;
                            f0_r68();
                        else
                            f0_r68 = f0_r67.Position;
                            f0_r69 = f0_r35.new;
                            f0_r70 = 1;
                            f0_r71 = 2;
                            f0_r72 = 3;
                            f0_r69 = f0_r69(f0_r70, f0_r71, f0_r72);
                            if f0_r68 ~= f0_r69 then
                                f0_r0 = false;
                                f0_r68 = f0_r16;
                                f0_r68();
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
    f0_r67 = type;
    if f0_r67 ~= f0_r8 then
        f0_r0 = false;
        f0_r67 = f0_r16;
        f0_r67();
    else
        f0_r67 = tostring;
        if f0_r67 ~= f0_r9 then
            f0_r0 = false;
            f0_r67 = f0_r16;
            f0_r67();
        else
            f0_r67 = rawget;
            if f0_r67 ~= f0_r13 then
                f0_r0 = false;
                f0_r67 = f0_r16;
                f0_r67();
            end;
        end;
    end;
    f0_r67 = pcall;
    f0_r68 = function()
        local f20_r0, f20_r1, f20_r2, f20_r3, f20_r4, f20_r5, f20_r6, f20_r7, f20_r8;
        f20_r0 = {};
        f20_r1 = function()
            local f21_r0, f21_r1, f21_r2;
            f21_r0 = "F";
            while true do
                f21_r1 = f21_r0;
                f21_r2 = f21_r0;
                f21_r0 = f21_r1 .. f21_r2; 
            end; 
        end;
        f20_r0.__tostring = f20_r1;
        f20_r1 = function(p22_0, p22_1)
            local f22_r0, f22_r1 = p22_0, p22_1;
            while true do end; 
        end;
        f20_r0.__index = f20_r1;
        f20_r0.__metatable = "LOCKED_GC_TRAP";
        f20_r1 = f0_r10;
        f20_r2 = {};
        f20_r3 = {};
        f20_r3.__mode = "k";
        f20_r1 = f20_r1(f20_r2, f20_r3);
        f20_r2 = 1;
        f20_r3 = 4;
        f20_r4 = 1;
        f20_r2 = f20_r2 - f20_r4;
        while true do
            f20_r2 = f20_r2 + f20_r4;
            f20_r5 = f20_r2;
            if not (f20_r4 > 0 and f20_r2 <= f20_r3 or f20_r4 <= 0 and f20_r2 >= f20_r3) then
                break;
            end;
            f20_r7 = {};
            f20_r6 = f0_r10(f20_r7, f20_r0);
            f20_r1[f20_r6] = true; 
        end;
        return; 
    end;
    f0_r67(f0_r68);
    f0_r67 = pcall;
    f0_r68 = function()
        local f23_r0, f23_r1;
        f23_r0 = function()
            local f24_r0, f24_r1, f24_r2, f24_r3, f24_r4, f24_r5, f24_r6, f24_r7;
            f24_r0 = 0;
            f24_r1 = debug;
            if not f24_r1 then
                f24_r1 = "";
            else
                f24_r1 = type;
                f24_r2 = debug;
                f24_r2 = f24_r2.traceback;
                f24_r1 = f24_r1(f24_r2);
                if f24_r1 ~= "function" then
                    f24_r1 = "";
                else
                    f24_r1 = debug;
                    f24_r1 = f24_r1.traceback;
                    f24_r2 = "";
                    f24_r3 = 1;
                    f24_r1 = f24_r1(f24_r2, f24_r3);
                    if not f24_r1 then
                        f24_r1 = "";
                    end;
                end;
            end;
            f24_r2 = type;
            f24_r3 = f24_r1;
            f24_r2 = f24_r2(f24_r3);
            if f24_r2 == "string" then
                f24_r2 = #f24_r1;
                if 0 < f24_r2 then
                    f24_r2 = function(p25_0, p25_1, p25_2)
                        local f25_r0, f25_r1, f25_r2, f25_r3, f25_r4, f25_r5, f25_r6 = p25_0, p25_1, p25_2, nil, nil, nil, nil;
                        f25_r3 = type;
                        f25_r4 = f25_r0;
                        f25_r3 = f25_r3(f25_r4);
                        if f25_r3 ~= "table" then
                            f25_r3 = f25_r0;
                            f25_r4 = f25_r1;
                            f25_r5 = f25_r2;
                            return f25_r3, f25_r4, f25_r5;
                        else
                            f25_r3 = getmetatable;
                            f25_r4 = f25_r0;
                            f25_r3 = f25_r3(f25_r4);
                            if not f25_r3 then
                                f25_r4 = next;
                                f25_r5 = f25_r0;
                                return f25_r4, f25_r5, nil;
                            else
                                f25_r4 = f25_r3.__iter;
                                if not f25_r4 then
                                    f25_r4 = next;
                                    f25_r5 = f25_r0;
                                    return f25_r4, f25_r5, nil;
                                else
                                    f25_r4 = f25_r3.__iter;
                                    f25_r5 = f25_r0;
                                    return f25_r4(f25_r5);
                                end;
                            end;
                        end; 
                    end;
                    f24_r3 = f0_r2;
                    f24_r4 = f24_r1;
                    f24_r5 = ":(%d+)[:\r\n]";
                    f24_r2, f24_r3, f24_r4 = f24_r2(f24_r3(f24_r4, f24_r5));
                    while true do
                        local __tf39 = {
                            f24_r2(f24_r3, f24_r4)
                        };
                        f24_r5 = __tf39[1];
                        f24_r4 = __tf39[1];
                        if __tf39[1] == nil then
                            break;
                        end;
                        f24_r6 = tonumber;
                        f24_r7 = f24_r5;
                        f24_r6 = f24_r6(f24_r7);
                        if f24_r6 then
                            if f24_r6 < 0 then
                                f24_r7 = false;
                                f0_r0 = f24_r7;
                                f24_r7 = f0_r16;
                                f24_r7();
                            end;
                        end;
                        f24_r0 = f24_r0 + 1; 
                    end;
                end;
            end;
            f24_r2 = pcall;
            f24_r3 = function()
                local f26_r0, f26_r1, f26_r2;
                error("PHN_STK_CHK", 2);
                return; 
            end;
            f24_r2, f24_r3 = f24_r2(f24_r3);
            if f24_r2 then
                f24_r4 = false;
                f0_r0 = f24_r4;
                f24_r4 = f0_r16;
                f24_r4();
            else
                f24_r4 = type;
                f24_r5 = f24_r3;
                f24_r4 = f24_r4(f24_r5);
                if f24_r4 ~= "string" then
                    f24_r4 = false;
                    f0_r0 = f24_r4;
                    f24_r4 = f0_r16;
                    f24_r4();
                else
                    f24_r4 = string;
                    f24_r4 = f24_r4.find;
                    f24_r5 = f24_r3;
                    f24_r6 = "PHN_STK_CHK";
                    f24_r4 = f24_r4(f24_r5, f24_r6);
                    if not f24_r4 then
                        f24_r4 = false;
                        f0_r0 = f24_r4;
                        f24_r4 = f0_r16;
                        f24_r4();
                    end;
                end;
            end;
            return; 
        end;
        f23_r0();
        return; 
    end;
    f0_r67(f0_r68);
    f0_r67 = type;
    f0_r68 = f0_r63;
    f0_r67 = f0_r67(f0_r68);
    if f0_r67 == "table" then
        f0_r67 = type;
        f0_r68 = f0_r63.wait;
        f0_r67 = f0_r67(f0_r68);
        if f0_r67 == "function" then
            if f0_r31 then
                f0_r67 = function(p27_0)
                    local f27_r0, f27_r1 = p27_0, nil;
                    if not f27_r0 then
                        f0_r0 = false;
                        f0_r16();
                    end;
                    return; 
                end;
                f0_r68 = function(p28_0)
                    local f28_r0, f28_r1, f28_r2, f28_r3 = p28_0, nil, nil, nil;
                    f28_r1, f28_r2 = pcall(f28_r0);
                    if not f28_r1 then
                        f0_r0 = false;
                        f0_r16();
                    else
                        if not f28_r2 then
                            f0_r0 = false;
                            f0_r16();
                        end;
                    end;
                    return; 
                end;
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f29_r0, f29_r1, f29_r2, f29_r3, f29_r4;
                    f29_r0 = f0_r34;
                    f29_r1 = f0_r31;
                    f29_r0 = f29_r0(f29_r1);
                    if f29_r0 ~= "Instance" then
                        f29_r0 = false;
                        return f29_r0;
                    else
                        f29_r0 = f0_r31;
                        f29_r0 = f29_r0.ClassName;
                        if f29_r0 == "DataModel" then
                            f29_r0 = f0_r31;
                            f29_r0 = f29_r0.GetService;
                            f29_r1 = f0_r31;
                            f29_r2 = "Players";
                            f29_r0 = f29_r0(f29_r1, f29_r2);
                            f29_r1 = f0_r31;
                            f29_r1 = f29_r1.FindService;
                            f29_r2 = f0_r31;
                            f29_r3 = "Players";
                            f29_r1 = f29_r1(f29_r2, f29_r3);
                            if not f29_r0 then
                                f29_r2 = false;
                                return f29_r2;
                            else
                                f29_r2 = f0_r34;
                                f29_r3 = f29_r0;
                                f29_r2 = f29_r2(f29_r3);
                                if f29_r2 ~= "Instance" then
                                    f29_r2 = false;
                                    return f29_r2;
                                else
                                    if f29_r0 == f29_r1 then
                                        f29_r2 = f0_r31;
                                        f29_r2 = f29_r2.GetService;
                                        f29_r3 = f0_r31;
                                        f29_r2 = f29_r2(f29_r3, "Workspace");
                                        if not f29_r2 then
                                            f29_r3 = false;
                                            return f29_r3;
                                        else
                                            f29_r3 = f0_r32;
                                            if not f29_r3 then
                                                f29_r3 = true;
                                                return f29_r3;
                                            else
                                                f29_r3 = f0_r32;
                                                if f29_r2 == f29_r3 then
                                                    f29_r3 = true;
                                                    return f29_r3;
                                                else
                                                    f29_r3 = false;
                                                    return f29_r3;
                                                end;
                                            end;
                                        end;
                                    else
                                        f29_r2 = false;
                                        return f29_r2;
                                    end;
                                end;
                            end;
                        else
                            f29_r0 = false;
                            return f29_r0;
                        end;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "Lighting";
                f0_r71 = f0_r71(f0_r72, f0_r73);
                f0_r71 = f0_r71.Brightness;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "number" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "Lighting";
                f0_r71 = f0_r71(f0_r72, f0_r73);
                f0_r71 = f0_r71.Ambient;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "Color3" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "Lighting";
                f0_r71 = f0_r71(f0_r72, f0_r73);
                f0_r71 = f0_r71.OutdoorAmbient;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "Color3" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "Lighting";
                f0_r71 = f0_r71(f0_r72, f0_r73);
                f0_r71 = f0_r71.Technology;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "EnumItem" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.CreatorId;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "number" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.CreatorType;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "EnumItem" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r61;
                f0_r70 = f0_r31.PlaceVersion;
                f0_r69 = f0_r69(f0_r70);
                f0_r70 = f0_r67;
                f0_r71 = f0_r34;
                f0_r72 = f0_r31.PlaceVersion;
                f0_r71 = f0_r71(f0_r72);
                if f0_r71 ~= "number" then
                    f0_r71 = false;
                else
                    f0_r71 = f0_r69;
                    if f0_r69 then
                        if 0 <= f0_r69 then
                            f0_r71 = true;
                        else
                            f0_r71 = false;
                        end;
                    end;
                end;
                f0_r70(f0_r71);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.IsLoaded;
                f0_r72 = f0_r31;
                f0_r70 = f0_r70(f0_r71(f0_r72));
                if f0_r70 == "boolean" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r61;
                f0_r70 = f0_r32;
                if f0_r32 then
                    f0_r70 = f0_r32.Gravity;
                end;
                f0_r69 = f0_r69(f0_r70);
                f0_r70 = f0_r67;
                f0_r71 = f0_r34;
                f0_r72 = f0_r32;
                if f0_r32 then
                    f0_r72 = f0_r32.Gravity;
                end;
                f0_r71 = f0_r71(f0_r72);
                if f0_r71 ~= "number" then
                    f0_r71 = false;
                else
                    f0_r71 = f0_r69;
                    if f0_r69 then
                        if 0 < f0_r69 then
                            f0_r71 = true;
                        else
                            f0_r71 = false;
                        end;
                    end;
                end;
                f0_r70(f0_r71);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r32;
                if f0_r32 then
                    f0_r71 = f0_r32.FallenPartsDestroyHeight;
                end;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "number" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r32;
                if f0_r32 then
                    f0_r71 = f0_r32.DistributedGameTime;
                end;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "number" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f30_r0, f30_r1, f30_r2, f30_r3, f30_r4, f30_r5, f30_r6;
                    f30_r0 = f0_r33;
                    f30_r0 = f30_r0.new;
                    f30_r0 = f30_r0("Part");
                    f30_r1 = f0_r31.GetService;
                    f30_r2 = f0_r31;
                    f30_r3 = "TweenService";
                    f30_r1 = f30_r1(f30_r2, f30_r3);
                    f30_r2 = f30_r1.Create;
                    f30_r3 = f30_r1;
                    f30_r4 = f30_r0;
                    f30_r5 = f0_r56;
                    f30_r5 = f30_r5.new;
                    f30_r5 = f30_r5(0.1);
                    f30_r6 = {};
                    f30_r6.Transparency = 1;
                    f30_r2 = f30_r2(f30_r3, f30_r4, f30_r5, f30_r6);
                    f30_r3 = f0_r34;
                    f30_r4 = f30_r2;
                    f30_r3 = f30_r3(f30_r4);
                    if f30_r3 ~= "Instance" then
                        f30_r3 = false;
                    else
                        f30_r3 = f30_r2.IsA;
                        f30_r4 = f30_r2;
                        f30_r5 = "Tween";
                        f30_r3 = f30_r3(f30_r4, f30_r5);
                    end;
                    f30_r4 = f30_r0.Destroy;
                    f30_r5 = f30_r0;
                    f30_r4(f30_r5);
                    return f30_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f31_r0, f31_r1, f31_r2, f31_r3, f31_r4;
                    f31_r0 = f0_r31.GetService;
                    f31_r2 = "PathfindingService";
                    f31_r0 = f31_r0(f0_r31, f31_r2);
                    f31_r2 = function()
                        local f32_r0, f32_r1;
                        return f31_r0:CreatePath(); 
                    end;
                    f31_r1, f31_r2 = pcall(f31_r2);
                    f31_r3 = f31_r1;
                    if f31_r1 then
                        f31_r3 = f0_r34;
                        f31_r3 = f31_r3(f31_r2);
                        if f31_r3 == "Instance" then
                            f31_r3 = true;
                        else
                            f31_r3 = false;
                        end;
                    end;
                    return f31_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f33_r0, f33_r1, f33_r2, f33_r3, f33_r4, f33_r5;
                    f33_r0 = f0_r33.new("Part");
                    f33_r1 = f0_r31.GetService;
                    f33_r3 = "CollectionService";
                    f33_r1 = f33_r1(f0_r31, f33_r3);
                    f33_r2 = f33_r1.AddTag;
                    f33_r3 = f33_r1;
                    f33_r2(f33_r3, f33_r0, "dtc_tag");
                    f33_r2 = f33_r1.HasTag;
                    f33_r3 = f33_r1;
                    f33_r2 = f33_r2(f33_r3, f33_r0, "dtc_tag");
                    f33_r0:Destroy();
                    if f33_r2 == true then
                        f33_r3 = true;
                    else
                        f33_r3 = false;
                    end;
                    return f33_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f34_r0, f34_r1, f34_r2, f34_r3, f34_r4, f34_r5, f34_r6, f34_r7, f34_r8;
                    f34_r0 = f0_r31.GetService;
                    f34_r2 = "TextService";
                    f34_r0 = f34_r0(f0_r31, f34_r2);
                    f34_r1 = f34_r0.GetTextSize;
                    f34_r2 = f34_r0;
                    f34_r5 = f0_r55.Font;
                    f34_r5 = f34_r5.SourceSans;
                    f34_r6 = f0_r36.new;
                    f34_r1 = f34_r1(f34_r2, "test", 14, f34_r5, f34_r6(200, 50));
                    f34_r2 = f0_r34;
                    f34_r2 = f34_r2(f34_r1);
                    if f34_r2 == "Vector2" then
                        f34_r2 = true;
                    else
                        f34_r2 = false;
                    end;
                    return f34_r2; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r31.GetService;
                f0_r71 = f0_r31;
                f0_r72 = "ProximityPromptService";
                f0_r70 = f0_r70(f0_r71, f0_r72);
                if f0_r70 ~= nil then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f35_r0, f35_r1, f35_r2, f35_r3, f35_r4, f35_r5;
                    f35_r0 = f0_r33.new("Part");
                    f35_r1 = f0_r31:GetService("Debris");
                    f35_r1:AddItem(f35_r0, 1);
                    f35_r0:Destroy();
                    return true; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f36_r0, f36_r1, f36_r2, f36_r3;
                    f36_r0 = f0_r31.GetService;
                    f36_r1 = f0_r31;
                    f36_r2 = "HttpService";
                    f36_r0 = f36_r0(f36_r1, f36_r2);
                    f36_r1 = f36_r0.GenerateGUID;
                    f36_r2 = f36_r0;
                    f36_r1 = f36_r1(f36_r2, false);
                    f36_r2 = f0_r34;
                    f36_r2 = f36_r2(f36_r1);
                    if f36_r2 ~= "string" then
                        f36_r2 = false;
                    else
                        f36_r2 = #f36_r1;
                        if f36_r2 == 36 then
                            f36_r2 = true;
                        else
                            f36_r2 = false;
                        end;
                    end;
                    return f36_r2; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f37_r0, f37_r1, f37_r2, f37_r3, f37_r4;
                    f37_r0 = f0_r31.GetService;
                    f37_r2 = "HttpService";
                    f37_r0 = f37_r0(f0_r31, f37_r2);
                    f37_r1 = f37_r0.JSONEncode;
                    f37_r2 = f37_r0;
                    f37_r3 = {};
                    f37_r3.a = 1;
                    f37_r3.b = "x";
                    f37_r1 = f37_r1(f37_r2, f37_r3);
                    f37_r2 = f37_r0.JSONDecode;
                    f37_r3 = f37_r0;
                    f37_r2 = f37_r2(f37_r3, f37_r1);
                    f37_r3 = f37_r2.a;
                    if f37_r3 ~= 1 then
                        f37_r3 = false;
                    else
                        f37_r3 = f37_r2.b;
                        if f37_r3 == "x" then
                            f37_r3 = true;
                        else
                            f37_r3 = false;
                        end;
                    end;
                    return f37_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f38_r0, f38_r1, f38_r2, f38_r3, f38_r4, f38_r5, f38_r6;
                    f38_r0 = f0_r33;
                    f38_r0 = f38_r0.new;
                    f38_r1 = "BindableEvent";
                    f38_r0 = f38_r0(f38_r1);
                    f38_r1 = f0_r34;
                    f38_r2 = f38_r0;
                    f38_r1 = f38_r1(f38_r2);
                    if f38_r1 ~= "Instance" then
                        f38_r1 = false;
                    else
                        f38_r1 = f38_r0.IsA;
                        f38_r2 = f38_r0;
                        f38_r3 = "BindableEvent";
                        f38_r1 = f38_r1(f38_r2, f38_r3);
                    end;
                    f38_r2 = false;
                    f38_r3 = f38_r0.Event;
                    f38_r3 = f38_r3.Connect;
                    f38_r4 = f38_r0.Event;
                    f38_r5 = function(p39_0)
                        local f39_r0, f39_r1 = p39_0, nil;
                        if f39_r0 == 1234 then
                            f38_r2 = true;
                        end;
                        return; 
                    end;
                    f38_r3 = f38_r3(f38_r4, f38_r5);
                    f38_r0:Fire(1234);
                    f38_r3:Disconnect();
                    f38_r0:Destroy();
                    f38_r4 = f38_r1;
                    if f38_r1 then
                        f38_r4 = f38_r2;
                    end;
                    return f38_r4; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f40_r0, f40_r1, f40_r2, f40_r3, f40_r4, f40_r5, f40_r6;
                    f40_r0 = f0_r33;
                    f40_r0 = f40_r0.new;
                    f40_r1 = "Part";
                    f40_r0 = f40_r0(f40_r1);
                    f40_r0.Name = "dtc_p";
                    f40_r1 = f40_r0.GetFullName;
                    f40_r2 = f40_r0;
                    f40_r1 = f40_r1(f40_r2);
                    f40_r2 = f40_r0.IsA;
                    f40_r3 = f40_r0;
                    f40_r4 = "BasePart";
                    f40_r2 = f40_r2(f40_r3, f40_r4);
                    if f40_r2 then
                        f40_r2 = f40_r0.IsA;
                        f40_r3 = f40_r0;
                        f40_r4 = "PVInstance";
                        f40_r2 = f40_r2(f40_r3, f40_r4);
                    end;
                    f40_r3 = f40_r0.Clone;
                    f40_r4 = f40_r0;
                    f40_r3 = f40_r3(f40_r4);
                    f40_r4 = f40_r3.Name;
                    if f40_r4 ~= "dtc_p" then
                        f40_r4 = false;
                    else
                        if f40_r3 ~= f40_r0 then
                            f40_r4 = true;
                        else
                            f40_r4 = false;
                        end;
                    end;
                    f40_r5 = f40_r0.Destroy;
                    f40_r6 = f40_r0;
                    f40_r5(f40_r6);
                    f40_r5 = f40_r3.Destroy;
                    f40_r6 = f40_r3;
                    f40_r5(f40_r6);
                    f40_r5 = f40_r2;
                    if f40_r2 then
                        f40_r5 = f40_r4;
                        if f40_r4 then
                            f40_r5 = type;
                            f40_r6 = f40_r1;
                            f40_r5 = f40_r5(f40_r6);
                            if f40_r5 == "string" then
                                f40_r5 = true;
                            else
                                f40_r5 = false;
                            end;
                        end;
                    end;
                    return f40_r5; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f41_r0, f41_r1, f41_r2, f41_r3, f41_r4, f41_r5, f41_r6;
                    f41_r0 = f0_r33;
                    f41_r0 = f41_r0.new;
                    f41_r1 = "Model";
                    f41_r0 = f41_r0(f41_r1);
                    f41_r1 = f0_r33;
                    f41_r1 = f41_r1.new;
                    f41_r2 = "Part";
                    f41_r3 = f41_r0;
                    f41_r1 = f41_r1(f41_r2, f41_r3);
                    f41_r2 = f0_r33;
                    f41_r2 = f41_r2.new;
                    f41_r3 = "Part";
                    f41_r4 = f41_r0;
                    f41_r2 = f41_r2(f41_r3, f41_r4);
                    f41_r3 = f41_r0.GetChildren;
                    f41_r4 = f41_r0;
                    f41_r3 = f41_r3(f41_r4);
                    f41_r3 = #f41_r3;
                    if f41_r3 == 2 then
                        f41_r3 = true;
                    else
                        f41_r3 = false;
                    end;
                    f41_r4 = f0_r33;
                    f41_r4 = f41_r4.new;
                    f41_r4 = f41_r4("WeldConstraint");
                    f41_r4.Part0 = f41_r1;
                    f41_r4.Part1 = f41_r2;
                    f41_r4.Parent = f41_r1;
                    f41_r0:Destroy();
                    return f41_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f42_r0, f42_r1, f42_r2, f42_r3, f42_r4;
                    f42_r0 = f0_r33;
                    f42_r0 = f42_r0.new;
                    f42_r0 = f42_r0("Model");
                    f42_r1 = f0_r33.new;
                    f42_r2 = "Humanoid";
                    f42_r3 = f42_r0;
                    f42_r1 = f42_r1(f42_r2, f42_r3);
                    f42_r1.MaxHealth = 100;
                    f42_r1.Health = 100;
                    f42_r2 = f42_r1.TakeDamage;
                    f42_r3 = f42_r1;
                    f42_r4 = 20;
                    f42_r2(f42_r3, f42_r4);
                    f42_r2 = f42_r1.Health;
                    if f42_r2 == 80 then
                        f42_r2 = true;
                    else
                        f42_r2 = false;
                    end;
                    f42_r3 = f42_r0.Destroy;
                    f42_r4 = f42_r0;
                    f42_r3(f42_r4);
                    return f42_r2; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f43_r0, f43_r1, f43_r2, f43_r3, f43_r4;
                    f43_r0 = f0_r33;
                    f43_r0 = f43_r0.new;
                    f43_r1 = "BodyVelocity";
                    f43_r0 = f43_r0(f43_r1);
                    f43_r1 = f0_r35;
                    f43_r1 = f43_r1.new;
                    f43_r2 = 0;
                    f43_r3 = 10;
                    f43_r1 = f43_r1(f43_r2, f43_r3, 0);
                    f43_r0.Velocity = f43_r1;
                    f43_r1 = f43_r0.Velocity;
                    f43_r1 = f43_r1.Y;
                    if f43_r1 == 10 then
                        f43_r1 = true;
                    else
                        f43_r1 = false;
                    end;
                    f43_r2 = f43_r0.Destroy;
                    f43_r3 = f43_r0;
                    f43_r2(f43_r3);
                    return f43_r1; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f44_r0, f44_r1, f44_r2, f44_r3;
                    f44_r0 = f0_r33.new("ForceField");
                    f44_r1 = f44_r0:IsA("ForceField");
                    f44_r0:Destroy();
                    return f44_r1; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f45_r0, f45_r1, f45_r2, f45_r3;
                    f45_r0 = f0_r33.new("Explosion");
                    f45_r1 = f45_r0:IsA("Explosion");
                    f45_r0:Destroy();
                    return f45_r1; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f46_r0, f46_r1, f46_r2, f46_r3, f46_r4;
                    f46_r0 = f0_r33.new("Part");
                    f46_r1 = false;
                    f46_r2 = f46_r0.Changed;
                    f46_r2 = f46_r2.Connect;
                    f46_r3 = f46_r0.Changed;
                    f46_r4 = function()
                        local f47_r0, f47_r1;
                        f46_r1 = true;
                        return; 
                    end;
                    f46_r2 = f46_r2(f46_r3, f46_r4);
                    f46_r0.Transparency = 0.5;
                    f46_r2:Disconnect();
                    f46_r0:Destroy();
                    return f46_r1; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f48_r0, f48_r1, f48_r2, f48_r3, f48_r4;
                    f48_r0 = f0_r33;
                    f48_r0 = f48_r0.new;
                    f48_r1 = "SoundGroup";
                    f48_r0 = f48_r0(f48_r1);
                    f48_r0.Volume = 0.5;
                    f48_r1 = f0_r33;
                    f48_r1 = f48_r1.new;
                    f48_r2 = "Sound";
                    f48_r1 = f48_r1(f48_r2);
                    f48_r1.SoundGroup = f48_r0;
                    f48_r2 = f48_r1.SoundGroup;
                    if f48_r2 == f48_r0 then
                        f48_r2 = true;
                    else
                        f48_r2 = false;
                    end;
                    f48_r1:Destroy();
                    f48_r0:Destroy();
                    return f48_r2; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f49_r0, f49_r1, f49_r2, f49_r3, f49_r4, f49_r5;
                    f49_r0 = f0_r33;
                    f49_r0 = f49_r0.new;
                    f49_r1 = "Attachment";
                    f49_r0 = f49_r0(f49_r1);
                    f49_r1 = f0_r33;
                    f49_r1 = f49_r1.new;
                    f49_r2 = "Attachment";
                    f49_r1 = f49_r1(f49_r2);
                    f49_r2 = f0_r33;
                    f49_r2 = f49_r2.new;
                    f49_r3 = "Trail";
                    f49_r2 = f49_r2(f49_r3);
                    f49_r2.Attachment0 = f49_r0;
                    f49_r2.Attachment1 = f49_r1;
                    f49_r3 = f49_r2.Attachment0;
                    if f49_r3 == f49_r0 then
                        f49_r3 = true;
                    else
                        f49_r3 = false;
                    end;
                    f49_r0:Destroy();
                    f49_r1:Destroy();
                    f49_r2:Destroy();
                    return f49_r3; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f50_r0, f50_r1, f50_r2;
                    f50_r0 = f0_r31;
                    f50_r0 = f50_r0.GetService;
                    f50_r1 = f0_r31;
                    f50_r2 = "RunService";
                    f50_r0 = f50_r0(f50_r1, f50_r2);
                    f50_r1 = f50_r0.IsClient;
                    f50_r2 = f50_r0;
                    f50_r1 = f50_r1(f50_r2);
                    if f50_r1 ~= true then
                        f50_r1 = false;
                    else
                        f50_r1 = f50_r0.IsServer;
                        f50_r2 = f50_r0;
                        f50_r1 = f50_r1(f50_r2);
                        if f50_r1 == false then
                            f50_r1 = true;
                        else
                            f50_r1 = false;
                        end;
                    end;
                    return f50_r1; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f51_r0, f51_r1, f51_r2, f51_r3, f51_r4;
                    f51_r0 = f0_r31.GetService;
                    f51_r1 = f0_r31;
                    f51_r2 = "Players";
                    f51_r0 = f51_r0(f51_r1, f51_r2);
                    f51_r1 = f51_r0.LocalPlayer;
                    if f51_r1 then
                        f51_r2 = f0_r61;
                        f51_r3 = f51_r1.AccountAge;
                        f51_r2 = f51_r2(f51_r3);
                        f51_r3 = f0_r34;
                        f51_r4 = f51_r1.AccountAge;
                        f51_r3 = f51_r3(f51_r4);
                        if f51_r3 ~= "number" then
                            f51_r3 = false;
                        else
                            f51_r3 = f51_r2;
                            if f51_r2 then
                                if 0 > f51_r2 then
                                    f51_r3 = false;
                                else
                                    f51_r3 = f0_r34;
                                    f51_r4 = f51_r1.DisplayName;
                                    f51_r3 = f51_r3(f51_r4);
                                    if f51_r3 ~= "string" then
                                        f51_r3 = false;
                                    else
                                        f51_r3 = f51_r1.DisplayName;
                                        f51_r3 = #f51_r3;
                                        if 0 >= f51_r3 then
                                            f51_r3 = false;
                                        else
                                            f51_r3 = f0_r34;
                                            f51_r4 = f51_r1.Name;
                                            f51_r3 = f51_r3(f51_r4);
                                            if f51_r3 ~= "string" then
                                                f51_r3 = false;
                                            else
                                                f51_r3 = f51_r1.Name;
                                                f51_r3 = #f51_r3;
                                                if 0 < f51_r3 then
                                                    f51_r3 = true;
                                                else
                                                    f51_r3 = false;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        return f51_r3;
                    else
                        f51_r2 = true;
                        return f51_r2;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f52_r0, f52_r1, f52_r2, f52_r3;
                    f52_r0 = f0_r31.GetService;
                    f52_r1 = f0_r31;
                    f52_r2 = "Players";
                    f52_r0 = f52_r0(f52_r1, f52_r2);
                    f52_r1 = f52_r0.GetPlayers;
                    f52_r2 = f52_r0;
                    f52_r1 = f52_r1(f52_r2);
                    f52_r2 = f0_r34;
                    f52_r2 = f52_r2(f52_r1);
                    if f52_r2 ~= "table" then
                        f52_r2 = false;
                    else
                        f52_r2 = #f52_r1;
                        if 0 <= f52_r2 then
                            f52_r2 = true;
                        else
                            f52_r2 = false;
                        end;
                    end;
                    return f52_r2; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.JobId;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "string" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r61;
                f0_r70 = f0_r31.GameId;
                f0_r69 = f0_r69(f0_r70);
                f0_r70 = f0_r67;
                f0_r71 = f0_r34;
                f0_r72 = f0_r31.GameId;
                f0_r71 = f0_r71(f0_r72);
                if f0_r71 ~= "number" then
                    f0_r71 = false;
                else
                    f0_r71 = f0_r69;
                    if f0_r69 then
                        if 0 <= f0_r69 then
                            f0_r71 = true;
                        else
                            f0_r71 = false;
                        end;
                    end;
                end;
                f0_r70(f0_r71);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "Workspace";
                f0_r71 = f0_r71(f0_r72, f0_r73);
                f0_r71 = f0_r71.Name;
                f0_r70 = f0_r70(f0_r71);
                if f0_r70 == "string" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "ReplicatedStorage";
                f0_r70 = f0_r70(f0_r71(f0_r72, f0_r73));
                if f0_r70 == "Instance" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r67;
                f0_r70 = f0_r34;
                f0_r71 = f0_r31.GetService;
                f0_r72 = f0_r31;
                f0_r73 = "SoundService";
                f0_r70 = f0_r70(f0_r71(f0_r72, f0_r73));
                if f0_r70 == "Instance" then
                    f0_r70 = true;
                else
                    f0_r70 = false;
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f53_r0, f53_r1, f53_r2, f53_r3;
                    f53_r0 = type;
                    f53_r1 = f0_r31;
                    f53_r0 = f53_r0(f53_r1);
                    if f53_r0 ~= "table" then
                        f53_r0 = f0_r33;
                        f53_r0 = f53_r0.new;
                        f53_r1 = "Folder";
                        f53_r0 = f53_r0(f53_r1);
                        f53_r1 = type;
                        f53_r2 = f53_r0;
                        f53_r1 = f53_r1(f53_r2);
                        if f53_r1 == "table" then
                            f53_r1 = true;
                        else
                            f53_r1 = false;
                        end;
                        f53_r0:Destroy();
                        f53_r2 = not f53_r1;
                        return f53_r2;
                    else
                        f53_r0 = false;
                        return f53_r0;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f54_r0, f54_r1, f54_r2, f54_r3, f54_r4, f54_r5;
                    f54_r1 = function()
                        local f55_r0, f55_r1;
                        f55_r0 = f0_r31.NonExistentMember_99999;
                        return f55_r0; 
                    end;
                    f54_r0, f54_r1 = pcall(f54_r1);
                    if f54_r0 then
                        f54_r2 = false;
                        return f54_r2;
                    else
                        f54_r2 = type;
                        f54_r3 = f54_r1;
                        f54_r2 = f54_r2(f54_r3);
                        if f54_r2 == "string" then
                            f54_r2 = pcall;
                            f54_r3 = function()
                                local f56_r0, f56_r1, f56_r2;
                                return f0_r31:GetService("NonExistentService_99999"); 
                            end;
                            f54_r2, f54_r3 = f54_r2(f54_r3);
                            if f54_r2 then
                                f54_r4 = false;
                                return f54_r4;
                            else
                                f54_r4 = type;
                                f54_r4 = f54_r4(f54_r3);
                                if f54_r4 == "string" then
                                    f54_r4 = true;
                                    return f54_r4;
                                else
                                    f54_r4 = false;
                                    return f54_r4;
                                end;
                            end;
                        else
                            f54_r2 = false;
                            return f54_r2;
                        end;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f57_r0, f57_r1, f57_r2, f57_r3, f57_r4, f57_r5, f57_r6;
                    f57_r0 = f0_r33.new("Folder");
                    f57_r2 = function()
                        local f58_r0, f58_r1;
                        f57_r0.Parent = f57_r0;
                        return; 
                    end;
                    f57_r1, f57_r2 = pcall(f57_r2);
                    f57_r4 = function()
                        local f59_r0, f59_r1;
                        f57_r0.ClassName = "Part";
                        return; 
                    end;
                    f57_r3, f57_r4 = pcall(f57_r4);
                    f57_r5 = f57_r0.Destroy;
                    f57_r6 = f57_r0;
                    f57_r5(f57_r6);
                    if f57_r1 then
                        f57_r5 = false;
                    else
                        if f57_r3 then
                            f57_r5 = false;
                        else
                            f57_r5 = type;
                            f57_r6 = f57_r2;
                            f57_r5 = f57_r5(f57_r6);
                            if f57_r5 == "string" then
                                f57_r5 = true;
                            else
                                f57_r5 = false;
                            end;
                        end;
                    end;
                    return f57_r5; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f60_r0, f60_r1, f60_r2, f60_r3, f60_r4, f60_r5, f60_r6;
                    f60_r0 = f0_r35;
                    f60_r0 = f60_r0.new;
                    f60_r1 = 1;
                    f60_r2 = 2;
                    f60_r3 = 3;
                    f60_r0 = f60_r0(f60_r1, f60_r2, f60_r3);
                    f60_r1 = f60_r0.Dot;
                    f60_r2 = f60_r0;
                    f60_r3 = f0_r35;
                    f60_r3 = f60_r3.new;
                    f60_r4 = 4;
                    f60_r5 = 5;
                    f60_r6 = 6;
                    f60_r1 = f60_r1(f60_r2, f60_r3(f60_r4, f60_r5, f60_r6));
                    if f60_r1 == 32 then
                        f60_r1 = f60_r0.Cross;
                        f60_r2 = f60_r0;
                        f60_r3 = f0_r35;
                        f60_r3 = f60_r3.new;
                        f60_r4 = 4;
                        f60_r5 = 5;
                        f60_r6 = 6;
                        f60_r1 = f60_r1(f60_r2, f60_r3(f60_r4, f60_r5, f60_r6));
                        f60_r2 = f60_r1.X;
                        if f60_r2 ~= -3 then
                            f60_r2 = false;
                            return f60_r2;
                        else
                            f60_r2 = f60_r1.Y;
                            if f60_r2 ~= 6 then
                                f60_r2 = false;
                                return f60_r2;
                            else
                                f60_r2 = f60_r1.Z;
                                if f60_r2 == -3 then
                                    f60_r2 = f0_r35;
                                    f60_r2 = f60_r2.new;
                                    f60_r3 = 3;
                                    f60_r4 = 4;
                                    f60_r5 = 0;
                                    f60_r2 = f60_r2(f60_r3, f60_r4, f60_r5);
                                    f60_r2 = f60_r2.Magnitude;
                                    if f60_r2 == 5 then
                                        f60_r2 = f0_r37;
                                        f60_r2 = f60_r2.new;
                                        f60_r3 = 1;
                                        f60_r4 = 2;
                                        f60_r5 = 3;
                                        f60_r2 = f60_r2(f60_r3, f60_r4, f60_r5);
                                        f60_r3 = f0_r37;
                                        f60_r3 = f60_r3.Angles;
                                        f60_r4 = 0;
                                        f60_r5 = 3.141592653589793;
                                        f60_r6 = 0;
                                        f60_r3 = f60_r3(f60_r4, f60_r5, f60_r6);
                                        f60_r2 = f60_r2 * f60_r3;
                                        f60_r3 = math;
                                        f60_r3 = f60_r3.abs;
                                        f60_r4 = f60_r2.LookVector;
                                        f60_r4 = f60_r4.Z;
                                        f60_r4 = f60_r4 - 1;
                                        f60_r3 = f60_r3(f60_r4);
                                        if 0.0001 >= f60_r3 then
                                            f60_r3 = pcall;
                                            f60_r4 = function()
                                                local f61_r0, f61_r1;
                                                f61_r0 = f0_r35;
                                                f61_r1 = f61_r0;
                                                f61_r0 = f61_r0["new"];
                                                f61_r0 = f61_r0();
                                                f61_r0.X = 10;
                                                return; 
                                            end;
                                            f60_r3, f60_r4 = f60_r3(f60_r4);
                                            if not f60_r3 then
                                                f60_r5 = true;
                                                return f60_r5;
                                            else
                                                f60_r5 = false;
                                                return f60_r5;
                                            end;
                                        else
                                            f60_r3 = false;
                                            return f60_r3;
                                        end;
                                    else
                                        f60_r2 = false;
                                        return f60_r2;
                                    end;
                                else
                                    f60_r2 = false;
                                    return f60_r2;
                                end;
                            end;
                        end;
                    else
                        f60_r1 = false;
                        return f60_r1;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = f0_r68;
                f0_r70 = function()
                    local f62_r0, f62_r1, f62_r2, f62_r3, f62_r4;
                    f62_r0 = type;
                    f62_r1 = f0_r35;
                    f62_r1 = f62_r1.zero;
                    f62_r0 = f62_r0(f62_r1);
                    if f62_r0 == "table" then
                        f62_r0 = false;
                        return f62_r0;
                    else
                        f62_r0 = type;
                        f62_r1 = f0_r37;
                        f62_r1 = f62_r1.identity;
                        f62_r0 = f62_r0(f62_r1);
                        if f62_r0 == "table" then
                            f62_r0 = false;
                            return f62_r0;
                        else
                            f62_r0 = type;
                            f62_r1 = f0_r38;
                            f62_r1 = f62_r1.new;
                            f62_r2 = 1;
                            f62_r3 = 1;
                            f62_r0 = f62_r0(f62_r1(f62_r2, f62_r3, 1));
                            if f62_r0 ~= "table" then
                                f62_r0 = f0_r33;
                                f62_r0 = f62_r0.new;
                                f62_r1 = "Folder";
                                f62_r0 = f62_r0(f62_r1);
                                f62_r1 = type;
                                f62_r2 = f62_r0;
                                f62_r1 = f62_r1(f62_r2);
                                if f62_r1 == "table" then
                                    f62_r1 = true;
                                else
                                    f62_r1 = false;
                                end;
                                f62_r2 = f62_r0.Destroy;
                                f62_r3 = f62_r0;
                                f62_r2(f62_r3);
                                f62_r2 = not f62_r1;
                                return f62_r2;
                            else
                                f62_r0 = false;
                                return f62_r0;
                            end;
                        end;
                    end; 
                end;
                f0_r69(f0_r70);
                f0_r69 = {};
                f0_r70 = "Part";
                f0_r71 = "WedgePart";
                f0_r72 = "MeshPart";
                f0_r73 = "Model";
                f0_r74 = "Folder";
                f0_r75 = "Frame";
                f0_r76 = "TextLabel";
                f0_r77 = "TextButton";
                f0_r78 = "TextBox";
                f0_r79 = "ImageLabel";
                f0_r80 = "ImageButton";
                f0_r81 = "ScrollingFrame";
                f0_r82 = "ScreenGui";
                f0_r83 = "Sound";
                f0_r84 = "SoundGroup";
                f0_r85 = "ParticleEmitter";
                f0_r86 = "Trail";
                f0_r87 = "Beam";
                f0_r88 = "Smoke";
                f0_r89 = "Fire";
                f0_r90 = "Sparkles";
                f0_r91 = "PointLight";
                f0_r92 = "SpotLight";
                f0_r93 = "SurfaceLight";
                f0_r94 = "Weld";
                f0_r69[1] = f0_r70;
                f0_r69[2] = f0_r71;
                f0_r69[3] = f0_r72;
                f0_r69[4] = f0_r73;
                f0_r69[5] = f0_r74;
                f0_r69[6] = f0_r75;
                f0_r69[7] = f0_r76;
                f0_r69[8] = f0_r77;
                f0_r69[9] = f0_r78;
                f0_r69[10] = f0_r79;
                f0_r69[11] = f0_r80;
                f0_r69[12] = f0_r81;
                f0_r69[13] = f0_r82;
                f0_r69[14] = f0_r83;
                f0_r69[15] = f0_r84;
                f0_r69[16] = f0_r85;
                f0_r69[17] = f0_r86;
                f0_r69[18] = f0_r87;
                f0_r69[19] = f0_r88;
                f0_r69[20] = f0_r89;
                f0_r69[21] = f0_r90;
                f0_r69[22] = f0_r91;
                f0_r69[23] = f0_r92;
                f0_r69[24] = f0_r93;
                f0_r69[25] = f0_r94;
                f0_r69[26] = "WeldConstraint";
                f0_r69[27] = "Motor6D";
                f0_r69[28] = "HingeConstraint";
                f0_r69[29] = "SpringConstraint";
                f0_r70 = 1;
                f0_r71 = #f0_r69;
                f0_r72 = 1;
                f0_r70 = f0_r70 - f0_r72;
                while true do
                    f0_r70 = f0_r70 + f0_r72;
                    f0_r73 = f0_r70;
                    if not (f0_r72 > 0 and f0_r70 <= f0_r71 or f0_r72 <= 0 and f0_r70 >= f0_r71) then
                        break;
                    end;
                    f0_r74 = pcall;
                    f0_r75 = f0_r33.new;
                    f0_r76 = f0_r69[f0_r73];
                    f0_r74, f0_r75 = f0_r74(f0_r75, f0_r76);
                    if not f0_r74 then
                        f0_r0 = false;
                        f0_r76 = f0_r16;
                        f0_r76();
                    else
                        f0_r76 = f0_r34;
                        f0_r77 = f0_r75;
                        f0_r76 = f0_r76(f0_r77);
                        if f0_r76 ~= "Instance" then
                            f0_r0 = false;
                            f0_r76 = f0_r16;
                            f0_r76();
                        end;
                    end;
                    f0_r76 = pcall;
                    f0_r77 = f0_r75.Destroy;
                    f0_r78 = f0_r75;
                    f0_r76(f0_r77, f0_r78); 
                end;
                f0_r70 = {};
                f0_r71 = "KeyCode";
                f0_r72 = "UserInputType";
                f0_r73 = "Material";
                f0_r74 = "PartType";
                f0_r75 = "HumanoidStateType";
                f0_r76 = "Font";
                f0_r77 = "TextXAlignment";
                f0_r78 = "TextYAlignment";
                f0_r79 = "EasingStyle";
                f0_r80 = "EasingDirection";
                f0_r81 = "CameraType";
                f0_r82 = "AnimationPriority";
                f0_r83 = "FrameStyle";
                f0_r84 = "SizeConstraint";
                f0_r85 = "AutomaticSize";
                f0_r86 = "SortOrder";
                f0_r87 = "NormalId";
                f0_r88 = "Axis";
                f0_r70[1] = f0_r71;
                f0_r70[2] = f0_r72;
                f0_r70[3] = f0_r73;
                f0_r70[4] = f0_r74;
                f0_r70[5] = f0_r75;
                f0_r70[6] = f0_r76;
                f0_r70[7] = f0_r77;
                f0_r70[8] = f0_r78;
                f0_r70[9] = f0_r79;
                f0_r70[10] = f0_r80;
                f0_r70[11] = f0_r81;
                f0_r70[12] = f0_r82;
                f0_r70[13] = f0_r83;
                f0_r70[14] = f0_r84;
                f0_r70[15] = f0_r85;
                f0_r70[16] = f0_r86;
                f0_r70[17] = f0_r87;
                f0_r70[18] = f0_r88;
                f0_r71 = 1;
                f0_r72 = #f0_r70;
                f0_r73 = 1;
                f0_r71 = f0_r71 - f0_r73;
                while true do
                    f0_r71 = f0_r71 + f0_r73;
                    f0_r74 = f0_r71;
                    if not (f0_r73 > 0 and f0_r71 <= f0_r72 or f0_r73 <= 0 and f0_r71 >= f0_r72) then
                        break;
                    end;
                    f0_r75 = pcall;
                    f0_r76 = function()
                        local f63_r0, f63_r1, f63_r2, f63_r3;
                        f63_r1 = f0_r70[f0_r74];
                        f63_r0 = f0_r55[f63_r1];
                        f63_r0 = f63_r0.GetEnumItems;
                        f63_r2 = f0_r70[f0_r74];
                        f63_r1 = f0_r55[f63_r2];
                        return f63_r0(f63_r1); 
                    end;
                    f0_r75, f0_r76 = f0_r75(f0_r76);
                    if not f0_r75 then
                        f0_r0 = false;
                        f0_r77 = f0_r16;
                        f0_r77();
                    else
                        f0_r77 = f0_r34;
                        f0_r78 = f0_r76;
                        f0_r77 = f0_r77(f0_r78);
                        if f0_r77 ~= "table" then
                            f0_r0 = false;
                            f0_r77 = f0_r16;
                            f0_r77();
                        else
                            f0_r77 = #f0_r76;
                            if 0 >= f0_r77 then
                                f0_r0 = false;
                                f0_r77 = f0_r16;
                                f0_r77();
                            end;
                        end;
                    end; 
                end;
                f0_r71 = {};
                f0_r72 = "Workspace";
                f0_r73 = "Players";
                f0_r74 = "Lighting";
                f0_r75 = "ReplicatedStorage";
                f0_r76 = "ReplicatedFirst";
                f0_r77 = "StarterGui";
                f0_r78 = "StarterPack";
                f0_r79 = "StarterPlayer";
                f0_r80 = "Teams";
                f0_r81 = "SoundService";
                f0_r82 = "TextService";
                f0_r83 = "TweenService";
                f0_r84 = "RunService";
                f0_r85 = "UserInputService";
                f0_r86 = "ContextActionService";
                f0_r87 = "GuiService";
                f0_r88 = "HttpService";
                f0_r89 = "MarketplaceService";
                f0_r90 = "PathfindingService";
                f0_r91 = "CollectionService";
                f0_r92 = "Debris";
                f0_r93 = "PhysicsService";
                f0_r94 = "ProximityPromptService";
                f0_r71[1] = f0_r72;
                f0_r71[2] = f0_r73;
                f0_r71[3] = f0_r74;
                f0_r71[4] = f0_r75;
                f0_r71[5] = f0_r76;
                f0_r71[6] = f0_r77;
                f0_r71[7] = f0_r78;
                f0_r71[8] = f0_r79;
                f0_r71[9] = f0_r80;
                f0_r71[10] = f0_r81;
                f0_r71[11] = f0_r82;
                f0_r71[12] = f0_r83;
                f0_r71[13] = f0_r84;
                f0_r71[14] = f0_r85;
                f0_r71[15] = f0_r86;
                f0_r71[16] = f0_r87;
                f0_r71[17] = f0_r88;
                f0_r71[18] = f0_r89;
                f0_r71[19] = f0_r90;
                f0_r71[20] = f0_r91;
                f0_r71[21] = f0_r92;
                f0_r71[22] = f0_r93;
                f0_r71[23] = f0_r94;
                f0_r72 = 1;
                f0_r73 = #f0_r71;
                f0_r74 = 1;
                f0_r72 = f0_r72 - f0_r74;
                while true do
                    f0_r72 = f0_r72 + f0_r74;
                    f0_r75 = f0_r72;
                    if not (f0_r74 > 0 and f0_r72 <= f0_r73 or f0_r74 <= 0 and f0_r72 >= f0_r73) then
                        break;
                    end;
                    f0_r76 = pcall;
                    f0_r77 = function()
                        local f64_r0, f64_r1, f64_r2, f64_r3;
                        f64_r0 = f0_r31.GetService;
                        f64_r2 = f0_r71[f0_r75];
                        return f64_r0(f0_r31, f64_r2); 
                    end;
                    f0_r76, f0_r77 = f0_r76(f0_r77);
                    if not f0_r76 then
                        f0_r0 = false;
                        f0_r78 = f0_r16;
                        f0_r78();
                    else
                        f0_r78 = f0_r34;
                        f0_r79 = f0_r77;
                        f0_r78 = f0_r78(f0_r79);
                        if f0_r78 ~= "Instance" then
                            f0_r0 = false;
                            f0_r78 = f0_r16;
                            f0_r78();
                        end;
                    end; 
                end;
                f0_r72 = {};
                f0_r73 = {};
                f0_r74 = function()
                    local f65_r0, f65_r1, f65_r2;
                    return f0_r36.new(1, 2); 
                end;
                f0_r75 = "Vector2";
                f0_r73[1] = f0_r74;
                f0_r73[2] = f0_r75;
                f0_r74 = {};
                f0_r75 = function()
                    local f66_r0, f66_r1, f66_r2, f66_r3;
                    return f0_r35.new(1, 2, 3); 
                end;
                f0_r76 = "Vector3";
                f0_r74[1] = f0_r75;
                f0_r74[2] = f0_r76;
                f0_r75 = {};
                f0_r76 = function()
                    local f67_r0, f67_r1, f67_r2;
                    return f0_r53.new(1, 2); 
                end;
                f0_r77 = "Vector2int16";
                f0_r75[1] = f0_r76;
                f0_r75[2] = f0_r77;
                f0_r76 = {};
                f0_r77 = function()
                    local f68_r0, f68_r1, f68_r2, f68_r3;
                    return f0_r54.new(1, 2, 3); 
                end;
                f0_r78 = "Vector3int16";
                f0_r76[1] = f0_r77;
                f0_r76[2] = f0_r78;
                f0_r77 = {};
                f0_r78 = function()
                    local f69_r0, f69_r1, f69_r2, f69_r3;
                    return f0_r37.new(0, 0, 0); 
                end;
                f0_r79 = "CFrame";
                f0_r77[1] = f0_r78;
                f0_r77[2] = f0_r79;
                f0_r78 = {};
                f0_r79 = function()
                    local f70_r0, f70_r1, f70_r2, f70_r3;
                    return f0_r38.new(1, 1, 1); 
                end;
                f0_r80 = "Color3";
                f0_r78[1] = f0_r79;
                f0_r78[2] = f0_r80;
                f0_r79 = {};
                f0_r80 = function()
                    local f71_r0, f71_r1, f71_r2;
                    return f0_r40.new(0.5, 10); 
                end;
                f0_r81 = "UDim";
                f0_r79[1] = f0_r80;
                f0_r79[2] = f0_r81;
                f0_r80 = {};
                f0_r81 = function()
                    local f72_r0, f72_r1, f72_r2, f72_r3, f72_r4;
                    return f0_r39.new(0.5, 10, 0.5, 10); 
                end;
                f0_r82 = "UDim2";
                f0_r80[1] = f0_r81;
                f0_r80[2] = f0_r82;
                f0_r81 = {};
                f0_r82 = function()
                    local f73_r0, f73_r1, f73_r2, f73_r3, f73_r4;
                    return f0_r41.new(0, 0, 10, 10); 
                end;
                f0_r83 = "Rect";
                f0_r81[1] = f0_r82;
                f0_r81[2] = f0_r83;
                f0_r82 = {};
                f0_r83 = function()
                    local f74_r0, f74_r1, f74_r2, f74_r3, f74_r4, f74_r5;
                    f74_r0 = f0_r42.new;
                    f74_r1 = f0_r35.new(0, 0, 0);
                    f74_r2 = f0_r35.new;
                    f74_r3 = 0;
                    f74_r4 = -1;
                    f74_r5 = 0;
                    f74_r2 = f74_r2(f74_r3, f74_r4, f74_r5);
                    return f74_r0(f74_r1, f74_r2(f74_r3, f74_r4, f74_r5)); 
                end;
                f0_r84 = "Ray";
                f0_r82[1] = f0_r83;
                f0_r82[2] = f0_r84;
                f0_r83 = {};
                f0_r84 = function()
                    local f75_r0, f75_r1, f75_r2, f75_r3, f75_r4, f75_r5;
                    f75_r0 = f0_r43.new;
                    f75_r1 = f0_r35.new(0, 0, 0);
                    f75_r2 = f0_r35.new;
                    f75_r3 = 1;
                    f75_r4 = 1;
                    f75_r5 = 1;
                    f75_r2 = f75_r2(f75_r3, f75_r4, f75_r5);
                    return f75_r0(f75_r1, f75_r2(f75_r3, f75_r4, f75_r5)); 
                end;
                f0_r85 = "Region3";
                f0_r83[1] = f0_r84;
                f0_r83[2] = f0_r85;
                f0_r84 = {};
                f0_r85 = function()
                    local f76_r0, f76_r1, f76_r2;
                    return f0_r44.new(0, 10); 
                end;
                f0_r86 = "NumberRange";
                f0_r84[1] = f0_r85;
                f0_r84[2] = f0_r86;
                f0_r85 = {};
                f0_r86 = function()
                    local f77_r0, f77_r1, f77_r2;
                    return f0_r45.new(0, 1); 
                end;
                f0_r87 = "NumberSequence";
                f0_r85[1] = f0_r86;
                f0_r85[2] = f0_r87;
                f0_r86 = {};
                f0_r87 = function()
                    local f78_r0, f78_r1, f78_r2, f78_r3, f78_r4, f78_r5;
                    f78_r0 = f0_r46.new;
                    f78_r1 = f0_r38.new(1, 0, 0);
                    f78_r2 = f0_r38.new;
                    f78_r3 = 0;
                    f78_r4 = 1;
                    f78_r5 = 0;
                    f78_r2 = f78_r2(f78_r3, f78_r4, f78_r5);
                    return f78_r0(f78_r1, f78_r2(f78_r3, f78_r4, f78_r5)); 
                end;
                f0_r88 = "ColorSequence";
                f0_r86[1] = f0_r87;
                f0_r86[2] = f0_r88;
                f0_r87 = {};
                f0_r88 = function()
                    local f79_r0, f79_r1, f79_r2, f79_r3;
                    return f0_r49.new(1, 1, 1); 
                end;
                f0_r89 = "PhysicalProperties";
                f0_r87[1] = f0_r88;
                f0_r87[2] = f0_r89;
                f0_r88 = {};
                f0_r89 = function()
                    local f80_r0, f80_r1;
                    return f0_r57.new(); 
                end;
                f0_r90 = "Random";
                f0_r88[1] = f0_r89;
                f0_r88[2] = f0_r90;
                f0_r89 = {};
                f0_r90 = function()
                    local f81_r0, f81_r1;
                    return f0_r58.new("Bright red"); 
                end;
                f0_r91 = "BrickColor";
                f0_r89[1] = f0_r90;
                f0_r89[2] = f0_r91;
                f0_r90 = {};
                f0_r91 = function()
                    local f82_r0, f82_r1;
                    f82_r0 = f0_r59.new;
                    f82_r1 = f0_r55.NormalId;
                    f82_r1 = f82_r1.Top;
                    return f82_r0(f82_r1); 
                end;
                f0_r92 = "Faces";
                f0_r90[1] = f0_r91;
                f0_r90[2] = f0_r92;
                f0_r91 = {};
                f0_r92 = function()
                    local f83_r0, f83_r1;
                    f83_r0 = f0_r60.new;
                    f83_r1 = f0_r55.Axis;
                    f83_r1 = f83_r1.X;
                    return f83_r0(f83_r1); 
                end;
                f0_r93 = "Axes";
                f0_r91[1] = f0_r92;
                f0_r91[2] = f0_r93;
                f0_r72[1] = f0_r73;
                f0_r72[2] = f0_r74;
                f0_r72[3] = f0_r75;
                f0_r72[4] = f0_r76;
                f0_r72[5] = f0_r77;
                f0_r72[6] = f0_r78;
                f0_r72[7] = f0_r79;
                f0_r72[8] = f0_r80;
                f0_r72[9] = f0_r81;
                f0_r72[10] = f0_r82;
                f0_r72[11] = f0_r83;
                f0_r72[12] = f0_r84;
                f0_r72[13] = f0_r85;
                f0_r72[14] = f0_r86;
                f0_r72[15] = f0_r87;
                f0_r72[16] = f0_r88;
                f0_r72[17] = f0_r89;
                f0_r72[18] = f0_r90;
                f0_r72[19] = f0_r91;
                f0_r73 = 1;
                f0_r74 = #f0_r72;
                f0_r75 = 1;
                f0_r73 = f0_r73 - f0_r75;
                while true do
                    f0_r73 = f0_r73 + f0_r75;
                    f0_r76 = f0_r73;
                    if not (f0_r75 > 0 and f0_r73 <= f0_r74 or f0_r75 <= 0 and f0_r73 >= f0_r74) then
                        break;
                    end;
                    f0_r77 = f0_r72[f0_r76];
                    f0_r78 = pcall;
                    f0_r79 = f0_r77[1];
                    f0_r78, f0_r79 = f0_r78(f0_r79);
                    if not f0_r78 then
                        f0_r0 = false;
                        f0_r80 = f0_r16;
                        f0_r80();
                    else
                        f0_r80 = f0_r34;
                        f0_r81 = f0_r79;
                        f0_r80 = f0_r80(f0_r81);
                        f0_r81 = f0_r77[2];
                        if f0_r80 ~= f0_r81 then
                            f0_r0 = false;
                            f0_r80 = f0_r16;
                            f0_r80();
                        end;
                    end; 
                end;
                if f0_r64 then
                    f0_r73 = f0_r64.freeze;
                    if f0_r73 then
                        f0_r73 = f0_r64.isfrozen;
                        if f0_r73 then
                            f0_r73 = f0_r64.freeze;
                            f0_r74 = {};
                            f0_r75 = 1;
                            f0_r76 = 2;
                            f0_r77 = 3;
                            f0_r74[1] = f0_r75;
                            f0_r74[2] = f0_r76;
                            f0_r74[3] = f0_r77;
                            f0_r73 = f0_r73(f0_r74);
                            f0_r74 = f0_r64.isfrozen;
                            f0_r75 = f0_r73;
                            f0_r74 = f0_r74(f0_r75);
                            if not f0_r74 then
                                f0_r0 = false;
                                f0_r74 = f0_r16;
                                f0_r74();
                            else
                                f0_r74 = pcall;
                                f0_r75 = function()
                                    local f84_r0, f84_r1;
                                    f0_r73[1] = 99;
                                    return; 
                                end;
                                f0_r74 = f0_r74(f0_r75);
                                if f0_r74 then
                                    f0_r0 = false;
                                    f0_r74 = f0_r16;
                                    f0_r74();
                                end;
                            end;
                        end;
                    end;
                end;
                if f0_r64 then
                    f0_r73 = f0_r64.clone;
                    if f0_r73 then
                        f0_r73 = f0_r64.clone;
                        f0_r74 = {};
                        f0_r75 = 1;
                        f0_r76 = 2;
                        f0_r77 = 3;
                        f0_r74[1] = f0_r75;
                        f0_r74[2] = f0_r76;
                        f0_r74[3] = f0_r77;
                        f0_r73 = f0_r73(f0_r74);
                        f0_r74 = f0_r34;
                        f0_r75 = f0_r73;
                        f0_r74 = f0_r74(f0_r75);
                        if f0_r74 ~= "table" then
                            f0_r0 = false;
                            f0_r74 = f0_r16;
                            f0_r74();
                        else
                            f0_r74 = f0_r73[1];
                            if f0_r74 ~= 1 then
                                f0_r0 = false;
                                f0_r74 = f0_r16;
                                f0_r74();
                            else
                                f0_r74 = #f0_r73;
                                if f0_r74 ~= 3 then
                                    f0_r0 = false;
                                    f0_r74 = f0_r16;
                                    f0_r74();
                                end;
                            end;
                        end;
                    end;
                end;
                if f0_r65 then
                    f0_r73 = f0_r65.bxor;
                    f0_r74 = 305419896;
                    f0_r75 = 1431655765;
                    f0_r73 = f0_r73(f0_r74, f0_r75);
                    if f0_r73 ~= 1197540141 then
                        f0_r0 = false;
                        f0_r73 = f0_r16;
                        f0_r73();
                    else
                        f0_r73 = f0_r65.lshift;
                        f0_r74 = 1;
                        f0_r75 = 10;
                        f0_r73 = f0_r73(f0_r74, f0_r75);
                        if f0_r73 ~= 1024 then
                            f0_r0 = false;
                            f0_r73 = f0_r16;
                            f0_r73();
                        else
                            f0_r73 = f0_r65.band;
                            f0_r74 = 255;
                            f0_r75 = 15;
                            f0_r73 = f0_r73(f0_r74, f0_r75);
                            if f0_r73 ~= 15 then
                                f0_r0 = false;
                                f0_r73 = f0_r16;
                                f0_r73();
                            end;
                        end;
                    end;
                end;
                if f0_r66 then
                    f0_r73 = f0_r34;
                    f0_r74 = f0_r66.create;
                    f0_r73 = f0_r73(f0_r74);
                    if f0_r73 == "function" then
                        f0_r73 = f0_r66.create;
                        f0_r74 = 4;
                        f0_r73 = f0_r73(f0_r74);
                        f0_r74 = f0_r66.len;
                        f0_r75 = f0_r73;
                        f0_r74 = f0_r74(f0_r75);
                        if f0_r74 ~= 4 then
                            f0_r0 = false;
                            f0_r74 = f0_r16;
                            f0_r74();
                        end;
                        f0_r74 = f0_r66.writeu8;
                        f0_r75 = f0_r73;
                        f0_r76 = 0;
                        f0_r77 = 42;
                        f0_r74(f0_r75, f0_r76, f0_r77);
                        f0_r74 = f0_r66.readu8;
                        f0_r75 = f0_r73;
                        f0_r76 = 0;
                        f0_r74 = f0_r74(f0_r75, f0_r76);
                        if f0_r74 ~= 42 then
                            f0_r0 = false;
                            f0_r74 = f0_r16;
                            f0_r74();
                        end;
                    end;
                end;
            end;
        end;
    end;
    if not f0_r0 then
        f0_r1 = f0_r1 + 1;
        f0_r67 = f0_r1 * 31337;
        f0_r67 = 4549446 + f0_r67;
        f0_r6.__AT_82a419 = f0_r67;
        f0_r67 = f0_r16;
        f0_r67();
    else
        if 0 >= f0_r1 then
            f0_r6.__AT_82a419 = 4549446;
        else
            f0_r1 = f0_r1 + 1;
            f0_r67 = f0_r1 * 31337;
            f0_r67 = 4549446 + f0_r67;
            f0_r6.__AT_82a419 = f0_r67;
            f0_r67 = f0_r16;
            f0_r67();
        end;
    end;
    f0_r0 = "https://phoenixdevelopment.xyz/v1/legacy/auth";
    f0_r1 = "5fe5c43994a6c2916ce58463";
    f0_r2 = function()
        local f85_r0, f85_r1, f85_r2, f85_r3;
        f85_r0 = function(p86_0)
            local f86_r0, f86_r1, f86_r2, f86_r3, f86_r4, f86_r5 = p86_0, nil, nil, nil, nil, nil;
            f86_r1 = type;
            f86_r2 = f86_r0;
            f86_r1 = f86_r1(f86_r2);
            if f86_r1 == "table" then
                f86_r1 = rawget;
                f86_r2 = f86_r0;
                f86_r3 = "loadstring";
                f86_r1 = f86_r1(f86_r2, f86_r3);
                f86_r2 = type;
                f86_r3 = f86_r1;
                f86_r2 = f86_r2(f86_r3);
                if f86_r2 ~= "function" then
                    f86_r1 = f86_r0.loadstring;
                end;
                f86_r2 = type;
                f86_r3 = f86_r1;
                f86_r2 = f86_r2(f86_r3);
                if f86_r2 ~= "function" then
                    f86_r2 = rawget;
                    f86_r3 = f86_r0;
                    f86_r4 = "load";
                    f86_r2 = f86_r2(f86_r3, f86_r4);
                    f86_r3 = type;
                    f86_r4 = f86_r2;
                    f86_r3 = f86_r3(f86_r4);
                    if f86_r3 ~= "function" then
                        f86_r2 = f86_r0.load;
                    end;
                    f86_r3 = type;
                    f86_r4 = f86_r2;
                    f86_r3 = f86_r3(f86_r4);
                    if f86_r3 ~= "function" then
                        f86_r3 = rawget;
                        f86_r4 = f86_r0;
                        f86_r5 = "load_string";
                        f86_r3 = f86_r3(f86_r4, f86_r5);
                        f86_r4 = type;
                        f86_r5 = f86_r3;
                        f86_r4 = f86_r4(f86_r5);
                        if f86_r4 ~= "function" then
                            f86_r3 = f86_r0.load_string;
                        end;
                        f86_r4 = type;
                        f86_r5 = f86_r3;
                        f86_r4 = f86_r4(f86_r5);
                        if f86_r4 ~= "function" then
                            f86_r4 = nil;
                            return f86_r4;
                        else
                            return f86_r3;
                        end;
                    else
                        return f86_r2;
                    end;
                else
                    return f86_r1;
                end;
            else
                f86_r1 = nil;
                return f86_r1;
            end; 
        end;
        f85_r1 = nil;
        f85_r2 = pcall;
        f85_r3 = function()
            local f87_r0, f87_r1;
            f87_r0 = type;
            f87_r1 = getgenv;
            f87_r0 = f87_r0(f87_r1);
            if f87_r0 == "function" then
                f87_r0 = f85_r0;
                f87_r1 = getgenv;
                f87_r0 = f87_r0(f87_r1());
                f85_r1 = f87_r0;
            end;
            return; 
        end;
        f85_r2(f85_r3);
        f85_r2 = type;
        f85_r3 = f85_r1;
        f85_r2 = f85_r2(f85_r3);
        if f85_r2 ~= "function" then
            f85_r2 = f85_r0;
            f85_r3 = _G;
            f85_r2 = f85_r2(f85_r3);
            f85_r1 = f85_r2;
        end;
        f85_r2 = type;
        f85_r3 = f85_r1;
        f85_r2 = f85_r2(f85_r3);
        if f85_r2 ~= "function" then
            f85_r2 = f85_r0;
            f85_r3 = shared;
            f85_r2 = f85_r2(f85_r3);
            f85_r1 = f85_r2;
        end;
        f85_r2 = type;
        f85_r3 = f85_r1;
        f85_r2 = f85_r2(f85_r3);
        if f85_r2 ~= "function" then
            f85_r2 = pcall;
            f85_r3 = function()
                local f88_r0, f88_r1;
                f88_r0 = type;
                f88_r0 = f88_r0(load_string);
                if f88_r0 == "function" then
                    f88_r0 = load_string;
                    f85_r1 = f88_r0;
                end;
                return; 
            end;
            f85_r2(f85_r3);
        end;
        f85_r2 = type;
        f85_r3 = f85_r1;
        f85_r2 = f85_r2(f85_r3);
        if f85_r2 ~= "function" then
            f85_r2 = pcall;
            f85_r3 = function()
                local f89_r0, f89_r1, f89_r2;
                f89_r0 = loadstring;
                f89_r1 = type(f89_r0);
                if f89_r1 == "function" then
                    f85_r1 = f89_r0;
                end;
                return; 
            end;
            f85_r2(f85_r3);
        end;
        f85_r2 = type;
        f85_r3 = f85_r1;
        f85_r2 = f85_r2(f85_r3);
        if f85_r2 ~= "function" then
            f85_r2 = pcall;
            f85_r3 = function()
                local f90_r0, f90_r1, f90_r2;
                f90_r0 = load;
                f90_r1 = type(f90_r0);
                if f90_r1 == "function" then
                    f85_r1 = f90_r0;
                end;
                return; 
            end;
            f85_r2(f85_r3);
        end;
        return f85_r1; 
    end;
    f0_r3 = {};
    f0_r4 = "writefile";
    f0_r5 = "appendfile";
    f0_r6 = "saveinstance";
    f0_r7 = "saveplace";
    f0_r8 = "setclipboard";
    f0_r9 = "toclipboard";
    f0_r10 = "set_clipboard";
    f0_r11 = "rconsoleprint";
    f0_r12 = "rconsoleinfo";
    f0_r13 = "rconsolewarn";
    f0_r14 = "rconsoleerr";
    f0_r15 = "printconsole";
    f0_r3[1] = f0_r4;
    f0_r3[2] = f0_r5;
    f0_r3[3] = f0_r6;
    f0_r3[4] = f0_r7;
    f0_r3[5] = f0_r8;
    f0_r3[6] = f0_r9;
    f0_r3[7] = f0_r10;
    f0_r3[8] = f0_r11;
    f0_r3[9] = f0_r12;
    f0_r3[10] = f0_r13;
    f0_r3[11] = f0_r14;
    f0_r3[12] = f0_r15;
    f0_r4 = {};
    f0_r5 = function()
        local f91_r0, f91_r1, f91_r2, f91_r3, f91_r4, f91_r5, f91_r6, f91_r7;
        f91_r0 = function(...)
            local f92_r0, f92_r1;
            return true; 
        end;
        f91_r1 = function(p93_0, p93_1, p93_2)
            local f93_r0, f93_r1, f93_r2, f93_r3, f93_r4, f93_r5, f93_r6 = p93_0, p93_1, p93_2, nil, nil, nil, nil;
            f93_r3 = type;
            f93_r4 = f93_r0;
            f93_r3 = f93_r3(f93_r4);
            if f93_r3 ~= "table" then
                f93_r3 = f93_r0;
                f93_r4 = f93_r1;
                f93_r5 = f93_r2;
                return f93_r3, f93_r4, f93_r5;
            else
                f93_r3 = getmetatable;
                f93_r4 = f93_r0;
                f93_r3 = f93_r3(f93_r4);
                if not f93_r3 then
                    f93_r4 = next;
                    f93_r5 = f93_r0;
                    return f93_r4, f93_r5, nil;
                else
                    f93_r4 = f93_r3.__iter;
                    if not f93_r4 then
                        f93_r4 = next;
                        f93_r5 = f93_r0;
                        return f93_r4, f93_r5, nil;
                    else
                        f93_r4 = f93_r3.__iter;
                        f93_r5 = f93_r0;
                        return f93_r4(f93_r5);
                    end;
                end;
            end; 
        end;
        f91_r2 = ipairs;
        f91_r3 = f0_r3;
        f91_r1, f91_r2, f91_r3 = f91_r1(f91_r2(f91_r3));
        while true do
            local __tf21 = {
                f91_r1(f91_r2, f91_r3)
            };
            f91_r4 = __tf21[1];
            f91_r5 = __tf21[2];
            f91_r3 = __tf21[1];
            if __tf21[1] == nil then
                break;
            end;
            f91_r7 = function()
                local f94_r0, f94_r1, f94_r2, f94_r3;
                f94_r0 = type;
                f94_r1 = getgenv;
                f94_r0 = f94_r0(f94_r1);
                if f94_r0 == "function" then
                    f94_r0 = getgenv;
                    f94_r0 = f94_r0();
                    f94_r1 = f91_r5;
                    f94_r0 = f94_r0[f94_r1];
                    if f94_r0 ~= nil then
                        f94_r0 = f0_r4;
                        f94_r1 = f91_r5;
                        f94_r2 = getgenv();
                        f94_r2 = f94_r2[f91_r5];
                        f94_r0[f94_r1] = f94_r2;
                        f94_r0 = getgenv;
                        f94_r0 = f94_r0();
                        f94_r1 = f91_r5;
                        f94_r0[f94_r1] = f91_r0;
                    end;
                end;
                return; 
            end;
            pcall(f91_r7);
            f91_r7 = function()
                local f95_r0, f95_r1, f95_r2, f95_r3, f95_r4;
                f95_r0 = rawget;
                f95_r1 = _G;
                f95_r2 = f91_r5;
                f95_r0 = f95_r0(f95_r1, f95_r2);
                if f95_r0 ~= nil then
                    f95_r0 = f0_r4;
                    f95_r1 = "_G_";
                    f95_r2 = f91_r5;
                    f95_r1 = f95_r1 .. f95_r2;
                    f95_r2 = rawget;
                    f95_r2 = f95_r2(_G, f91_r5);
                    f95_r0[f95_r1] = f95_r2;
                    f95_r0 = rawset;
                    f95_r1 = _G;
                    f95_r2 = f91_r5;
                    f95_r0(f95_r1, f95_r2, f91_r0);
                end;
                return; 
            end;
            pcall(f91_r7); 
        end;
        return; 
    end;
    f0_r6 = function()
        local f96_r0, f96_r1, f96_r2, f96_r3, f96_r4, f96_r5, f96_r6;
        f96_r0 = function(p97_0, p97_1, p97_2)
            local f97_r0, f97_r1, f97_r2, f97_r3, f97_r4, f97_r5, f97_r6 = p97_0, p97_1, p97_2, nil, nil, nil, nil;
            f97_r3 = type;
            f97_r4 = f97_r0;
            f97_r3 = f97_r3(f97_r4);
            if f97_r3 ~= "table" then
                f97_r3 = f97_r0;
                f97_r4 = f97_r1;
                f97_r5 = f97_r2;
                return f97_r3, f97_r4, f97_r5;
            else
                f97_r3 = getmetatable;
                f97_r4 = f97_r0;
                f97_r3 = f97_r3(f97_r4);
                if not f97_r3 then
                    f97_r4 = next;
                    f97_r5 = f97_r0;
                    return f97_r4, f97_r5, nil;
                else
                    f97_r4 = f97_r3.__iter;
                    if not f97_r4 then
                        f97_r4 = next;
                        f97_r5 = f97_r0;
                        return f97_r4, f97_r5, nil;
                    else
                        f97_r4 = f97_r3.__iter;
                        f97_r5 = f97_r0;
                        return f97_r4(f97_r5);
                    end;
                end;
            end; 
        end;
        f96_r1 = ipairs;
        f96_r2 = f0_r3;
        f96_r0, f96_r1, f96_r2 = f96_r0(f96_r1(f96_r2));
        while true do
            local __tf18 = {
                f96_r0(f96_r1, f96_r2)
            };
            f96_r3 = __tf18[1];
            f96_r4 = __tf18[2];
            f96_r2 = __tf18[1];
            if __tf18[1] == nil then
                break;
            end;
            f96_r6 = function()
                local f98_r0, f98_r1, f98_r2, f98_r3;
                f98_r0 = f0_r4;
                f98_r1 = f96_r4;
                f98_r0 = f98_r0[f98_r1];
                if f98_r0 ~= nil then
                    f98_r0 = type;
                    f98_r1 = getgenv;
                    f98_r0 = f98_r0(f98_r1);
                    if f98_r0 == "function" then
                        f98_r0 = getgenv;
                        f98_r0 = f98_r0();
                        f98_r1 = f96_r4;
                        f98_r2 = f0_r4[f96_r4];
                        f98_r0[f98_r1] = f98_r2;
                    end;
                end;
                return; 
            end;
            pcall(f96_r6);
            f96_r6 = function()
                local f99_r0, f99_r1, f99_r2, f99_r3, f99_r4, f99_r5;
                f99_r0 = f0_r4;
                f99_r1 = "_G_";
                f99_r2 = f96_r4;
                f99_r1 = f99_r1 .. f99_r2;
                f99_r0 = f99_r0[f99_r1];
                if f99_r0 ~= nil then
                    f99_r0 = rawset;
                    f99_r1 = _G;
                    f99_r2 = f96_r4;
                    f99_r4 = "_G_" .. f96_r4;
                    f99_r3 = f0_r4[f99_r4];
                    f99_r0(f99_r1, f99_r2, f99_r3);
                end;
                return; 
            end;
            pcall(f96_r6); 
        end;
        f96_r0 = {};
        f0_r4 = f96_r0;
        return; 
    end;
    f0_r7 = function(p100_0)
        local f100_r0, f100_r1, f100_r2, f100_r3 = p100_0, nil, nil, nil;
        f100_r1 = tonumber;
        f100_r2 = f100_r0;
        f100_r1 = f100_r1(f100_r2);
        f100_r0 = f100_r1;
        if not f100_r1 then
            f100_r0 = 1;
        end;
        f100_r1 = false;
        f100_r2 = pcall;
        f100_r3 = function()
            local f101_r0, f101_r1, f101_r2;
            f101_r0 = rawget;
            f101_r1 = _G;
            f101_r2 = "task";
            f101_r0 = f101_r0(f101_r1, f101_r2);
            f101_r1 = type;
            f101_r2 = f101_r0;
            f101_r1 = f101_r1(f101_r2);
            if f101_r1 == "table" then
                f101_r1 = type;
                f101_r2 = f101_r0.wait;
                f101_r1 = f101_r1(f101_r2);
                if f101_r1 == "function" then
                    f101_r1 = f101_r0.wait;
                    f101_r2 = f100_r0;
                    f101_r1(f101_r2);
                    f101_r1 = true;
                    f100_r1 = f101_r1;
                end;
            end;
            return; 
        end;
        f100_r2(f100_r3);
        if not f100_r1 then
            f100_r2 = pcall;
            f100_r3 = function()
                local f102_r0, f102_r1, f102_r2;
                f102_r0 = rawget;
                f102_r1 = _G;
                f102_r2 = "wait";
                f102_r0 = f102_r0(f102_r1, f102_r2);
                f102_r1 = type;
                f102_r2 = f102_r0;
                f102_r1 = f102_r1(f102_r2);
                if f102_r1 == "function" then
                    f102_r1 = f102_r0;
                    f102_r2 = f100_r0;
                    f102_r1(f102_r2);
                end;
                return; 
            end;
            f100_r2(f100_r3);
        end;
        return; 
    end;
    f0_r8 = function(p103_0)
        local f103_r0, f103_r1, f103_r2, f103_r3 = p103_0, nil, nil, nil;
        f103_r1 = type;
        f103_r2 = f103_r0;
        f103_r1 = f103_r1(f103_r2);
        if f103_r1 == "function" then
            f103_r1 = false;
            f103_r2 = pcall;
            f103_r3 = function()
                local f104_r0, f104_r1, f104_r2;
                f104_r0 = rawget;
                f104_r1 = _G;
                f104_r2 = "task";
                f104_r0 = f104_r0(f104_r1, f104_r2);
                f104_r1 = type;
                f104_r2 = f104_r0;
                f104_r1 = f104_r1(f104_r2);
                if f104_r1 == "table" then
                    f104_r1 = type;
                    f104_r2 = f104_r0.spawn;
                    f104_r1 = f104_r1(f104_r2);
                    if f104_r1 == "function" then
                        f104_r1 = f104_r0.spawn;
                        f104_r2 = f103_r0;
                        f104_r1(f104_r2);
                        f104_r1 = true;
                        f103_r1 = f104_r1;
                    end;
                end;
                return; 
            end;
            f103_r2(f103_r3);
            if not f103_r1 then
                f103_r2 = pcall;
                f103_r3 = function()
                    local f105_r0, f105_r1, f105_r2;
                    f105_r0 = rawget;
                    f105_r1 = _G;
                    f105_r2 = "spawn";
                    f105_r0 = f105_r0(f105_r1, f105_r2);
                    f105_r1 = type;
                    f105_r2 = f105_r0;
                    f105_r1 = f105_r1(f105_r2);
                    if f105_r1 == "function" then
                        f105_r1 = f105_r0;
                        f105_r2 = f103_r0;
                        f105_r1(f105_r2);
                        f105_r1 = true;
                        f103_r1 = f105_r1;
                    end;
                    return; 
                end;
                f103_r2(f103_r3);
            end;
            return f103_r1;
        else
            f103_r1 = false;
            return f103_r1;
        end; 
    end;
    f0_r9 = function(p106_0)
        local f106_r0, f106_r1, f106_r2, f106_r3, f106_r4 = p106_0, nil, nil, nil, nil;
        f106_r2 = function()
            local f107_r0, f107_r1, f107_r2, f107_r3, f107_r4;
            f107_r0 = game;
            f107_r1 = f107_r0;
            f107_r0 = f107_r0["GetService"];
            f107_r2 = "Players";
            f107_r0 = f107_r0(f107_r1, f107_r2);
            f107_r0 = f107_r0.LocalPlayer;
            if f107_r0 then
                f107_r0:Kick(tostring(f106_r0));
            end;
            return; 
        end;
        pcall(f106_r2);
        f106_r3 = tostring(f106_r0);
        f106_r2 = "[Phoenix] " .. f106_r3;
        error(f106_r2, 0);
        return; 
    end;
    f0_r10 = function()
        local f108_r0, f108_r1, f108_r2, f108_r3, f108_r4;
        f108_r0 = function(p109_0)
            local f109_r0, f109_r1, f109_r2 = p109_0, nil, nil;
            f109_r1 = type;
            f109_r1 = f109_r1(f109_r0);
            if f109_r1 ~= "function" then
                f109_r1 = nil;
                return f109_r1;
            else
                return f109_r0;
            end; 
        end;
        f108_r1 = function(p110_0)
            local f110_r0, f110_r1, f110_r2, f110_r3, f110_r4, f110_r5, f110_r6 = p110_0, nil, nil, nil, nil, nil, nil;
            f110_r1 = type;
            f110_r2 = f110_r0;
            f110_r1 = f110_r1(f110_r2);
            if f110_r1 == "table" then
                f110_r1 = rawget;
                f110_r2 = f110_r0;
                f110_r3 = "syn";
                f110_r1 = f110_r1(f110_r2, f110_r3);
                f110_r2 = type;
                f110_r3 = f110_r1;
                f110_r2 = f110_r2(f110_r3);
                if f110_r2 ~= "table" then
                    f110_r2 = rawget;
                    f110_r3 = f110_r0;
                    f110_r4 = "http";
                    f110_r2 = f110_r2(f110_r3, f110_r4);
                    f110_r3 = type;
                    f110_r4 = f110_r2;
                    f110_r3 = f110_r3(f110_r4);
                    if f110_r3 ~= "table" then
                        f110_r3 = f108_r0;
                        f110_r4 = rawget;
                        f110_r5 = f110_r0;
                        f110_r6 = "http_request";
                        f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                        if not f110_r3 then
                            f110_r3 = f108_r0;
                            f110_r4 = rawget;
                            f110_r5 = f110_r0;
                            f110_r6 = "request";
                            f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                        end;
                        return f110_r3;
                    else
                        f110_r3 = f108_r0;
                        f110_r4 = rawget;
                        f110_r5 = f110_r2;
                        f110_r6 = "request";
                        f110_r4 = f110_r4(f110_r5, f110_r6);
                        if not f110_r4 then
                            f110_r4 = f110_r2.request;
                        end;
                        f110_r3 = f110_r3(f110_r4);
                        if not f110_r3 then
                            f110_r3 = f108_r0;
                            f110_r4 = rawget;
                            f110_r5 = f110_r0;
                            f110_r6 = "http_request";
                            f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                            if not f110_r3 then
                                f110_r3 = f108_r0;
                                f110_r4 = rawget;
                                f110_r5 = f110_r0;
                                f110_r6 = "request";
                                f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                            end;
                            return f110_r3;
                        else
                            return f110_r3;
                        end;
                    end;
                else
                    f110_r2 = f108_r0;
                    f110_r3 = rawget;
                    f110_r4 = f110_r1;
                    f110_r5 = "request";
                    f110_r3 = f110_r3(f110_r4, f110_r5);
                    if not f110_r3 then
                        f110_r3 = f110_r1.request;
                    end;
                    f110_r2 = f110_r2(f110_r3);
                    if not f110_r2 then
                        f110_r2 = rawget;
                        f110_r3 = f110_r0;
                        f110_r4 = "http";
                        f110_r2 = f110_r2(f110_r3, f110_r4);
                        f110_r3 = type;
                        f110_r4 = f110_r2;
                        f110_r3 = f110_r3(f110_r4);
                        if f110_r3 ~= "table" then
                            f110_r3 = f108_r0;
                            f110_r4 = rawget;
                            f110_r5 = f110_r0;
                            f110_r6 = "http_request";
                            f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                            if not f110_r3 then
                                f110_r3 = f108_r0;
                                f110_r4 = rawget;
                                f110_r5 = f110_r0;
                                f110_r6 = "request";
                                f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                            end;
                            return f110_r3;
                        else
                            f110_r3 = f108_r0;
                            f110_r4 = rawget;
                            f110_r5 = f110_r2;
                            f110_r6 = "request";
                            f110_r4 = f110_r4(f110_r5, f110_r6);
                            if not f110_r4 then
                                f110_r4 = f110_r2.request;
                            end;
                            f110_r3 = f110_r3(f110_r4);
                            if not f110_r3 then
                                f110_r3 = f108_r0;
                                f110_r4 = rawget;
                                f110_r5 = f110_r0;
                                f110_r6 = "http_request";
                                f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                                if not f110_r3 then
                                    f110_r3 = f108_r0;
                                    f110_r4 = rawget;
                                    f110_r5 = f110_r0;
                                    f110_r6 = "request";
                                    f110_r3 = f110_r3(f110_r4(f110_r5, f110_r6));
                                end;
                                return f110_r3;
                            else
                                return f110_r3;
                            end;
                        end;
                    else
                        return f110_r2;
                    end;
                end;
            else
                f110_r1 = nil;
                return f110_r1;
            end; 
        end;
        f108_r2 = nil;
        f108_r3 = pcall;
        f108_r4 = function()
            local f111_r0, f111_r1;
            f111_r0 = type;
            f111_r1 = getgenv;
            f111_r0 = f111_r0(f111_r1);
            if f111_r0 == "function" then
                f111_r0 = f108_r1;
                f111_r1 = getgenv;
                f111_r0 = f111_r0(f111_r1());
                f108_r2 = f111_r0;
            end;
            return; 
        end;
        f108_r3(f108_r4);
        f108_r3 = type;
        f108_r4 = f108_r2;
        f108_r3 = f108_r3(f108_r4);
        if f108_r3 ~= "function" then
            f108_r3 = pcall;
            f108_r4 = function()
                local f112_r0, f112_r1;
                f112_r0 = type;
                f112_r1 = getrenv;
                f112_r0 = f112_r0(f112_r1);
                if f112_r0 == "function" then
                    f112_r0 = f108_r1;
                    f112_r1 = getrenv;
                    f112_r0 = f112_r0(f112_r1());
                    f108_r2 = f112_r0;
                end;
                return; 
            end;
            f108_r3(f108_r4);
        end;
        f108_r3 = type;
        f108_r4 = f108_r2;
        f108_r3 = f108_r3(f108_r4);
        if f108_r3 ~= "function" then
            f108_r3 = f108_r1;
            f108_r4 = _G;
            f108_r3 = f108_r3(f108_r4);
            f108_r2 = f108_r3;
        end;
        f108_r3 = type;
        f108_r4 = f108_r2;
        f108_r3 = f108_r3(f108_r4);
        if f108_r3 ~= "function" then
            f108_r3 = pcall;
            f108_r4 = function()
                local f113_r0, f113_r1;
                f113_r0 = type;
                f113_r0 = f113_r0(http_request);
                if f113_r0 == "function" then
                    f113_r0 = http_request;
                    f108_r2 = f113_r0;
                end;
                return; 
            end;
            f108_r3(f108_r4);
        end;
        f108_r3 = type;
        f108_r4 = f108_r2;
        f108_r3 = f108_r3(f108_r4);
        if f108_r3 ~= "function" then
            f108_r3 = pcall;
            f108_r4 = function()
                local f114_r0, f114_r1;
                f114_r0 = type;
                f114_r0 = f114_r0(request);
                if f114_r0 == "function" then
                    f114_r0 = request;
                    f108_r2 = f114_r0;
                end;
                return; 
            end;
            f108_r3(f108_r4);
        end;
        return f108_r2; 
    end;
    f0_r11 = f0_r10;
    f0_r11 = f0_r11();
    f0_r12 = nil;
    f0_r13 = pcall;
    f0_r14 = function()
        local f115_r0, f115_r1, f115_r2;
        f115_r0 = type;
        f115_r1 = getfenv;
        f115_r0 = f115_r0(f115_r1);
        if f115_r0 == "function" then
            f115_r0 = getfenv;
            f115_r1 = 0;
            f115_r0 = f115_r0(f115_r1);
            f115_r1 = type;
            f115_r1 = f115_r1(f115_r0);
            if f115_r1 == "table" then
                f115_r1 = f115_r0.script_key;
                if not f115_r1 then
                    f115_r1 = f115_r0.Key;
                end;
                f0_r12 = f115_r1;
            end;
        end;
        return; 
    end;
    f0_r13(f0_r14);
    if not f0_r12 then
        f0_r13 = pcall;
        f0_r14 = function()
            local f116_r0, f116_r1, f116_r2;
            f116_r0 = type;
            f116_r1 = getgenv;
            f116_r0 = f116_r0(f116_r1);
            if f116_r0 == "function" then
                f116_r0 = getgenv;
                f116_r0 = f116_r0();
                f116_r1 = type;
                f116_r1 = f116_r1(f116_r0);
                if f116_r1 == "table" then
                    f116_r1 = f116_r0.script_key;
                    if not f116_r1 then
                        f116_r1 = f116_r0.Key;
                    end;
                    f0_r12 = f116_r1;
                end;
            end;
            return; 
        end;
        f0_r13(f0_r14);
    end;
    if not f0_r12 then
        f0_r13 = rawget;
        f0_r14 = _G;
        f0_r15 = "script_key";
        f0_r13 = f0_r13(f0_r14, f0_r15);
        f0_r12 = f0_r13;
        if not f0_r13 then
            f0_r13 = rawget;
            f0_r14 = _G;
            f0_r15 = "Key";
            f0_r13 = f0_r13(f0_r14, f0_r15);
            f0_r12 = f0_r13;
        end;
    end;
    if f0_r12 then
        f0_r13 = pcall;
        f0_r14 = function()
            local f117_r0, f117_r1;
            _G.script_key = f0_r12;
            return; 
        end;
        f0_r13(f0_r14);
        f0_r13 = pcall;
        f0_r14 = function()
            local f118_r0, f118_r1;
            f118_r0 = type;
            f118_r1 = getgenv;
            f118_r0 = f118_r0(f118_r1);
            if f118_r0 == "function" then
                f118_r0 = getgenv;
                f118_r0 = f118_r0();
                f118_r1 = f0_r12;
                f118_r0.script_key = f118_r1;
            end;
            return; 
        end;
        f0_r13(f0_r14);
    end;
    f0_r12 = "\x1f\x92%\x19}0\xf7L\xc5\xab\x0e\xd0R\x17l\x9d";
    f0_r13 = {};
    f0_r14 = "w\xe6Qi\x0e\n\xd8c\xb5\xc3a\xb5<~\x14\xf9z\xe4@u\x12@\x9a)\xab\xdf \xa8+mC";
    f0_r15 = "s\xfdD}\x18B\xd8t\xa7\x9e8\xe6a#\r\xady\xf1\x15}N\x07\x92c\xa4\x84>\xe0j%\\";
    f0_r16 = "y\xf1A\x7f\x1c\x02\x93(\xf7\x93:\xe17$\\\xf9,\xa6\x10+\x1bT\x96(\xf1\xc8>\xef9*_";
    f0_r17 = ".\xf4F*LQ\xce-\xa4\x9ah\xb37 \\\xacy\xf6\x12 \x1b\x02\x95-\xf4\x93j\xb1c!\x0f";
    f0_r13[1] = f0_r14;
    f0_r13[2] = f0_r15;
    f0_r13[3] = f0_r16;
    f0_r13[4] = f0_r17;
    f0_r14 = function(p119_0, p119_1)
        local f119_r0, f119_r1, f119_r2, f119_r3, f119_r4, f119_r5, f119_r6, f119_r7, f119_r8, f119_r9, f119_r10, f119_r11, f119_r12, f119_r13 = p119_0, p119_1, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil;
        f119_r2 = {};
        f119_r3 = 1;
        f119_r4 = #f119_r0;
        f119_r5 = 1;
        f119_r3 = f119_r3 - f119_r5;
        while true do
            f119_r3 = f119_r3 + f119_r5;
            f119_r6 = f119_r3;
            if not (f119_r5 > 0 and f119_r3 <= f119_r4 or f119_r5 <= 0 and f119_r3 >= f119_r4) then
                break;
            end;
            f119_r7 = f119_r6 - 1;
            f119_r8 = #f119_r1;
            f119_r7 = f119_r7 % f119_r8;
            f119_r7 = f119_r7 + 1;
            f119_r8 = string;
            f119_r8 = f119_r8.char;
            f119_r9 = bit32;
            if not f119_r9 then
                f119_r9 = string;
                f119_r9 = f119_r9.byte;
                f119_r10 = f119_r0;
                f119_r11 = f119_r6;
                f119_r9 = f119_r9(f119_r10, f119_r11);
                f119_r10 = string;
                f119_r10 = f119_r10.byte;
                f119_r11 = f119_r1;
                f119_r12 = f119_r7;
                f119_r10 = f119_r10(f119_r11, f119_r12);
                if f119_r9 == f119_r10 then
                    f119_r9 = 0;
                else
                    f119_r9 = 1;
                    if not f119_r9 then
                        f119_r9 = 0;
                    end;
                end;
                if f119_r9 == 0 then
                    f119_r9 = 0;
                else
                    f119_r9 = string;
                    f119_r9 = f119_r9.byte;
                    f119_r10 = f119_r0;
                    f119_r11 = f119_r6;
                    f119_r9 = f119_r9(f119_r10, f119_r11);
                    f119_r10 = string;
                    f119_r10 = f119_r10.byte;
                    f119_r11 = f119_r1;
                    f119_r12 = f119_r7;
                    f119_r10 = f119_r10(f119_r11, f119_r12);
                    f119_r9 = f119_r9 + f119_r10;
                    f119_r9 = f119_r9 % 256;
                    if not f119_r9 then
                        f119_r9 = 0;
                    end;
                end;
            else
                f119_r9 = bit32;
                f119_r9 = f119_r9.bxor;
                f119_r10 = string;
                f119_r10 = f119_r10.byte;
                f119_r11 = f119_r0;
                f119_r12 = f119_r6;
                f119_r10 = f119_r10(f119_r11, f119_r12);
                f119_r11 = string;
                f119_r11 = f119_r11.byte;
                f119_r12 = f119_r1;
                f119_r9 = f119_r9(f119_r10, f119_r11(f119_r12, f119_r7));
                if not f119_r9 then
                    f119_r9 = string;
                    f119_r9 = f119_r9.byte;
                    f119_r10 = f119_r0;
                    f119_r11 = f119_r6;
                    f119_r9 = f119_r9(f119_r10, f119_r11);
                    f119_r10 = string;
                    f119_r10 = f119_r10.byte;
                    f119_r11 = f119_r1;
                    f119_r12 = f119_r7;
                    f119_r10 = f119_r10(f119_r11, f119_r12);
                    if f119_r9 == f119_r10 then
                        f119_r9 = 0;
                    else
                        f119_r9 = 1;
                        if not f119_r9 then
                            f119_r9 = 0;
                        end;
                    end;
                    if f119_r9 == 0 then
                        f119_r9 = 0;
                    else
                        f119_r9 = string;
                        f119_r9 = f119_r9.byte;
                        f119_r10 = f119_r0;
                        f119_r11 = f119_r6;
                        f119_r9 = f119_r9(f119_r10, f119_r11);
                        f119_r10 = string;
                        f119_r10 = f119_r10.byte;
                        f119_r11 = f119_r1;
                        f119_r12 = f119_r7;
                        f119_r10 = f119_r10(f119_r11, f119_r12);
                        f119_r9 = f119_r9 + f119_r10;
                        f119_r9 = f119_r9 % 256;
                        if not f119_r9 then
                            f119_r9 = 0;
                        end;
                    end;
                end;
            end;
            f119_r8 = f119_r8(f119_r9);
            f119_r2[f119_r6] = f119_r8; 
        end;
        f119_r3 = table;
        f119_r3 = f119_r3.concat;
        f119_r4 = f119_r2;
        return f119_r3(f119_r4); 
    end;
    f0_r15 = string;
    f0_r15 = f0_r15.reverse;
    f0_r16 = "540157477b432a26/kcehc/htlaeh/1v/zyx.tnempolevedxineohp//:sptth";
    f0_r15 = f0_r15(f0_r16);
    f0_r16 = tostring;
    f0_r17 = math;
    f0_r17 = f0_r17.random;
    f0_r18 = 100000;
    f0_r19 = 999999;
    f0_r16 = f0_r16(f0_r17(f0_r18, f0_r19));
    f0_r17 = {};
    f0_r18 = 1;
    f0_r19 = #f0_r13;
    f0_r20 = 1;
    f0_r18 = f0_r18 - f0_r20;
    while true do
        f0_r18 = f0_r18 + f0_r20;
        f0_r21 = f0_r18;
        if not (f0_r20 > 0 and f0_r18 <= f0_r19 or f0_r20 <= 0 and f0_r18 >= f0_r19) then
            break;
        end;
        f0_r22 = f0_r14;
        f0_r23 = f0_r13[f0_r21];
        f0_r24 = f0_r12;
        f0_r22 = f0_r22(f0_r23, f0_r24);
        f0_r17[f0_r21] = f0_r22; 
    end;
    f0_r18 = table;
    f0_r18 = f0_r18.concat;
    f0_r19 = f0_r17;
    f0_r18 = f0_r18(f0_r19);
    f0_r19 = {};
    f0_r20 = 0;
    f0_r21 = function(p120_0)
        local f120_r0, f120_r1, f120_r2, f120_r3, f120_r4, f120_r5 = p120_0, nil, nil, nil, nil, nil;
        f120_r1 = type;
        f120_r2 = f120_r0;
        f120_r1 = f120_r1(f120_r2);
        if f120_r1 == "string" then
            f120_r1 = #f120_r0;
            if 100 <= f120_r1 then
                f120_r1 = string;
                f120_r1 = f120_r1.find;
                f120_r2 = f120_r0;
                f120_r1 = f120_r1(f120_r2, "invalid loader", 1, true);
                if not f120_r1 then
                    f120_r1 = f0_r19;
                    f120_r1[1] = f120_r0;
                    f120_r1 = f0_r20;
                    f120_r1 = f120_r1 + 1;
                    f0_r20 = f120_r1;
                end;
            end;
        end;
        return; 
    end;
    f0_r22 = function(p121_0)
        local f121_r0, f121_r1, f121_r2, f121_r3, f121_r4 = p121_0, nil, nil, nil, nil;
        f121_r1 = pcall;
        f121_r2 = function()
            local f122_r0, f122_r1, f122_r2;
            return game:HttpGet(f121_r0); 
        end;
        f121_r1, f121_r2 = f121_r1(f121_r2);
        if not f121_r1 then
            f121_r3 = pcall;
            f121_r4 = function()
                local f123_r0, f123_r1, f123_r2;
                return game:HttpGetAsync(f121_r0); 
            end;
            f121_r3, f121_r4 = f121_r3(f121_r4);
            f121_r2 = f121_r4;
            f121_r1 = f121_r3;
            if not f121_r1 then
                f121_r3 = pcall;
                f121_r4 = function()
                    local f124_r0, f124_r1, f124_r2;
                    f124_r0 = rawget;
                    f124_r1 = _G;
                    f124_r2 = "HttpGet";
                    f124_r0 = f124_r0(f124_r1, f124_r2);
                    if not f124_r0 then
                        f124_r0 = type;
                        f124_r1 = getgenv;
                        f124_r0 = f124_r0(f124_r1);
                        if f124_r0 ~= "function" then
                            f124_r0 = false;
                        else
                            f124_r0 = getgenv;
                            f124_r0 = f124_r0();
                            f124_r0 = f124_r0.HttpGet;
                        end;
                    end;
                    f124_r1 = type;
                    f124_r2 = f124_r0;
                    f124_r1 = f124_r1(f124_r2);
                    if f124_r1 ~= "function" then
                        return;
                    else
                        f124_r1 = f124_r0;
                        f124_r2 = f121_r0;
                        return f124_r1(f124_r2);
                    end; 
                end;
                f121_r3, f121_r4 = f121_r3(f121_r4);
                f121_r2 = f121_r4;
                f121_r1 = f121_r3;
                if not f121_r1 then
                    return;
                else
                    f121_r3 = type;
                    f121_r4 = f121_r2;
                    f121_r3 = f121_r3(f121_r4);
                    if f121_r3 ~= "string" then
                        return;
                    else
                        f121_r3 = #f121_r2;
                        if 100 > f121_r3 then
                            return;
                        else
                            f121_r3 = f0_r21;
                            f121_r4 = f121_r2;
                            f121_r3(f121_r4);
                            return;
                        end;
                    end;
                end;
            else
                f121_r3 = type;
                f121_r4 = f121_r2;
                f121_r3 = f121_r3(f121_r4);
                if f121_r3 ~= "string" then
                    f121_r3 = pcall;
                    f121_r4 = function()
                        local f124_r0, f124_r1, f124_r2;
                        f124_r0 = rawget;
                        f124_r1 = _G;
                        f124_r2 = "HttpGet";
                        f124_r0 = f124_r0(f124_r1, f124_r2);
                        if not f124_r0 then
                            f124_r0 = type;
                            f124_r1 = getgenv;
                            f124_r0 = f124_r0(f124_r1);
                            if f124_r0 ~= "function" then
                                f124_r0 = false;
                            else
                                f124_r0 = getgenv;
                                f124_r0 = f124_r0();
                                f124_r0 = f124_r0.HttpGet;
                            end;
                        end;
                        f124_r1 = type;
                        f124_r2 = f124_r0;
                        f124_r1 = f124_r1(f124_r2);
                        if f124_r1 ~= "function" then
                            return;
                        else
                            f124_r1 = f124_r0;
                            f124_r2 = f121_r0;
                            return f124_r1(f124_r2);
                        end; 
                    end;
                    f121_r3, f121_r4 = f121_r3(f121_r4);
                    f121_r2 = f121_r4;
                    f121_r1 = f121_r3;
                    if not f121_r1 then
                        return;
                    else
                        f121_r3 = type;
                        f121_r4 = f121_r2;
                        f121_r3 = f121_r3(f121_r4);
                        if f121_r3 ~= "string" then
                            return;
                        else
                            f121_r3 = #f121_r2;
                            if 100 > f121_r3 then
                                return;
                            else
                                f121_r3 = f0_r21;
                                f121_r4 = f121_r2;
                                f121_r3(f121_r4);
                                return;
                            end;
                        end;
                    end;
                else
                    f121_r3 = #f121_r2;
                    if 100 > f121_r3 then
                        f121_r3 = pcall;
                        f121_r4 = function()
                            local f124_r0, f124_r1, f124_r2;
                            f124_r0 = rawget;
                            f124_r1 = _G;
                            f124_r2 = "HttpGet";
                            f124_r0 = f124_r0(f124_r1, f124_r2);
                            if not f124_r0 then
                                f124_r0 = type;
                                f124_r1 = getgenv;
                                f124_r0 = f124_r0(f124_r1);
                                if f124_r0 ~= "function" then
                                    f124_r0 = false;
                                else
                                    f124_r0 = getgenv;
                                    f124_r0 = f124_r0();
                                    f124_r0 = f124_r0.HttpGet;
                                end;
                            end;
                            f124_r1 = type;
                            f124_r2 = f124_r0;
                            f124_r1 = f124_r1(f124_r2);
                            if f124_r1 ~= "function" then
                                return;
                            else
                                f124_r1 = f124_r0;
                                f124_r2 = f121_r0;
                                return f124_r1(f124_r2);
                            end; 
                        end;
                        f121_r3, f121_r4 = f121_r3(f121_r4);
                        f121_r2 = f121_r4;
                        f121_r1 = f121_r3;
                        if not f121_r1 then
                            return;
                        else
                            f121_r3 = type;
                            f121_r4 = f121_r2;
                            f121_r3 = f121_r3(f121_r4);
                            if f121_r3 ~= "string" then
                                return;
                            else
                                f121_r3 = #f121_r2;
                                if 100 > f121_r3 then
                                    return;
                                else
                                    f121_r3 = f0_r21;
                                    f121_r4 = f121_r2;
                                    f121_r3(f121_r4);
                                    return;
                                end;
                            end;
                        end;
                    else
                        f121_r3 = f0_r21;
                        f121_r4 = f121_r2;
                        f121_r3(f121_r4);
                        return;
                    end;
                end;
            end;
        else
            f121_r3 = type;
            f121_r4 = f121_r2;
            f121_r3 = f121_r3(f121_r4);
            if f121_r3 ~= "string" then
                f121_r3 = pcall;
                f121_r4 = function()
                    local f123_r0, f123_r1, f123_r2;
                    return game:HttpGetAsync(f121_r0); 
                end;
                f121_r3, f121_r4 = f121_r3(f121_r4);
                f121_r2 = f121_r4;
                f121_r1 = f121_r3;
                if not f121_r1 then
                    f121_r3 = pcall;
                    f121_r4 = function()
                        local f124_r0, f124_r1, f124_r2;
                        f124_r0 = rawget;
                        f124_r1 = _G;
                        f124_r2 = "HttpGet";
                        f124_r0 = f124_r0(f124_r1, f124_r2);
                        if not f124_r0 then
                            f124_r0 = type;
                            f124_r1 = getgenv;
                            f124_r0 = f124_r0(f124_r1);
                            if f124_r0 ~= "function" then
                                f124_r0 = false;
                            else
                                f124_r0 = getgenv;
                                f124_r0 = f124_r0();
                                f124_r0 = f124_r0.HttpGet;
                            end;
                        end;
                        f124_r1 = type;
                        f124_r2 = f124_r0;
                        f124_r1 = f124_r1(f124_r2);
                        if f124_r1 ~= "function" then
                            return;
                        else
                            f124_r1 = f124_r0;
                            f124_r2 = f121_r0;
                            return f124_r1(f124_r2);
                        end; 
                    end;
                    f121_r3, f121_r4 = f121_r3(f121_r4);
                    f121_r2 = f121_r4;
                    f121_r1 = f121_r3;
                    if not f121_r1 then
                        return;
                    else
                        f121_r3 = type;
                        f121_r4 = f121_r2;
                        f121_r3 = f121_r3(f121_r4);
                        if f121_r3 ~= "string" then
                            return;
                        else
                            f121_r3 = #f121_r2;
                            if 100 > f121_r3 then
                                return;
                            else
                                f121_r3 = f0_r21;
                                f121_r4 = f121_r2;
                                f121_r3(f121_r4);
                                return;
                            end;
                        end;
                    end;
                else
                    f121_r3 = type;
                    f121_r4 = f121_r2;
                    f121_r3 = f121_r3(f121_r4);
                    if f121_r3 ~= "string" then
                        f121_r3 = pcall;
                        f121_r4 = function()
                            local f124_r0, f124_r1, f124_r2;
                            f124_r0 = rawget;
                            f124_r1 = _G;
                            f124_r2 = "HttpGet";
                            f124_r0 = f124_r0(f124_r1, f124_r2);
                            if not f124_r0 then
                                f124_r0 = type;
                                f124_r1 = getgenv;
                                f124_r0 = f124_r0(f124_r1);
                                if f124_r0 ~= "function" then
                                    f124_r0 = false;
                                else
                                    f124_r0 = getgenv;
                                    f124_r0 = f124_r0();
                                    f124_r0 = f124_r0.HttpGet;
                                end;
                            end;
                            f124_r1 = type;
                            f124_r2 = f124_r0;
                            f124_r1 = f124_r1(f124_r2);
                            if f124_r1 ~= "function" then
                                return;
                            else
                                f124_r1 = f124_r0;
                                f124_r2 = f121_r0;
                                return f124_r1(f124_r2);
                            end; 
                        end;
                        f121_r3, f121_r4 = f121_r3(f121_r4);
                        f121_r2 = f121_r4;
                        f121_r1 = f121_r3;
                        if not f121_r1 then
                            return;
                        else
                            f121_r3 = type;
                            f121_r4 = f121_r2;
                            f121_r3 = f121_r3(f121_r4);
                            if f121_r3 ~= "string" then
                                return;
                            else
                                f121_r3 = #f121_r2;
                                if 100 > f121_r3 then
                                    return;
                                else
                                    f121_r3 = f0_r21;
                                    f121_r4 = f121_r2;
                                    f121_r3(f121_r4);
                                    return;
                                end;
                            end;
                        end;
                    else
                        f121_r3 = #f121_r2;
                        if 100 > f121_r3 then
                            f121_r3 = pcall;
                            f121_r4 = function()
                                local f124_r0, f124_r1, f124_r2;
                                f124_r0 = rawget;
                                f124_r1 = _G;
                                f124_r2 = "HttpGet";
                                f124_r0 = f124_r0(f124_r1, f124_r2);
                                if not f124_r0 then
                                    f124_r0 = type;
                                    f124_r1 = getgenv;
                                    f124_r0 = f124_r0(f124_r1);
                                    if f124_r0 ~= "function" then
                                        f124_r0 = false;
                                    else
                                        f124_r0 = getgenv;
                                        f124_r0 = f124_r0();
                                        f124_r0 = f124_r0.HttpGet;
                                    end;
                                end;
                                f124_r1 = type;
                                f124_r2 = f124_r0;
                                f124_r1 = f124_r1(f124_r2);
                                if f124_r1 ~= "function" then
                                    return;
                                else
                                    f124_r1 = f124_r0;
                                    f124_r2 = f121_r0;
                                    return f124_r1(f124_r2);
                                end; 
                            end;
                            f121_r3, f121_r4 = f121_r3(f121_r4);
                            f121_r2 = f121_r4;
                            f121_r1 = f121_r3;
                            if not f121_r1 then
                                return;
                            else
                                f121_r3 = type;
                                f121_r4 = f121_r2;
                                f121_r3 = f121_r3(f121_r4);
                                if f121_r3 ~= "string" then
                                    return;
                                else
                                    f121_r3 = #f121_r2;
                                    if 100 > f121_r3 then
                                        return;
                                    else
                                        f121_r3 = f0_r21;
                                        f121_r4 = f121_r2;
                                        f121_r3(f121_r4);
                                        return;
                                    end;
                                end;
                            end;
                        else
                            f121_r3 = f0_r21;
                            f121_r4 = f121_r2;
                            f121_r3(f121_r4);
                            return;
                        end;
                    end;
                end;
            else
                f121_r3 = #f121_r2;
                if 100 > f121_r3 then
                    f121_r3 = pcall;
                    f121_r4 = function()
                        local f123_r0, f123_r1, f123_r2;
                        return game:HttpGetAsync(f121_r0); 
                    end;
                    f121_r3, f121_r4 = f121_r3(f121_r4);
                    f121_r2 = f121_r4;
                    f121_r1 = f121_r3;
                    if not f121_r1 then
                        f121_r3 = pcall;
                        f121_r4 = function()
                            local f124_r0, f124_r1, f124_r2;
                            f124_r0 = rawget;
                            f124_r1 = _G;
                            f124_r2 = "HttpGet";
                            f124_r0 = f124_r0(f124_r1, f124_r2);
                            if not f124_r0 then
                                f124_r0 = type;
                                f124_r1 = getgenv;
                                f124_r0 = f124_r0(f124_r1);
                                if f124_r0 ~= "function" then
                                    f124_r0 = false;
                                else
                                    f124_r0 = getgenv;
                                    f124_r0 = f124_r0();
                                    f124_r0 = f124_r0.HttpGet;
                                end;
                            end;
                            f124_r1 = type;
                            f124_r2 = f124_r0;
                            f124_r1 = f124_r1(f124_r2);
                            if f124_r1 ~= "function" then
                                return;
                            else
                                f124_r1 = f124_r0;
                                f124_r2 = f121_r0;
                                return f124_r1(f124_r2);
                            end; 
                        end;
                        f121_r3, f121_r4 = f121_r3(f121_r4);
                        f121_r2 = f121_r4;
                        f121_r1 = f121_r3;
                        if not f121_r1 then
                            return;
                        else
                            f121_r3 = type;
                            f121_r4 = f121_r2;
                            f121_r3 = f121_r3(f121_r4);
                            if f121_r3 ~= "string" then
                                return;
                            else
                                f121_r3 = #f121_r2;
                                if 100 > f121_r3 then
                                    return;
                                else
                                    f121_r3 = f0_r21;
                                    f121_r4 = f121_r2;
                                    f121_r3(f121_r4);
                                    return;
                                end;
                            end;
                        end;
                    else
                        f121_r3 = type;
                        f121_r4 = f121_r2;
                        f121_r3 = f121_r3(f121_r4);
                        if f121_r3 ~= "string" then
                            f121_r3 = pcall;
                            f121_r4 = function()
                                local f124_r0, f124_r1, f124_r2;
                                f124_r0 = rawget;
                                f124_r1 = _G;
                                f124_r2 = "HttpGet";
                                f124_r0 = f124_r0(f124_r1, f124_r2);
                                if not f124_r0 then
                                    f124_r0 = type;
                                    f124_r1 = getgenv;
                                    f124_r0 = f124_r0(f124_r1);
                                    if f124_r0 ~= "function" then
                                        f124_r0 = false;
                                    else
                                        f124_r0 = getgenv;
                                        f124_r0 = f124_r0();
                                        f124_r0 = f124_r0.HttpGet;
                                    end;
                                end;
                                f124_r1 = type;
                                f124_r2 = f124_r0;
                                f124_r1 = f124_r1(f124_r2);
                                if f124_r1 ~= "function" then
                                    return;
                                else
                                    f124_r1 = f124_r0;
                                    f124_r2 = f121_r0;
                                    return f124_r1(f124_r2);
                                end; 
                            end;
                            f121_r3, f121_r4 = f121_r3(f121_r4);
                            f121_r2 = f121_r4;
                            f121_r1 = f121_r3;
                            if not f121_r1 then
                                return;
                            else
                                f121_r3 = type;
                                f121_r4 = f121_r2;
                                f121_r3 = f121_r3(f121_r4);
                                if f121_r3 ~= "string" then
                                    return;
                                else
                                    f121_r3 = #f121_r2;
                                    if 100 > f121_r3 then
                                        return;
                                    else
                                        f121_r3 = f0_r21;
                                        f121_r4 = f121_r2;
                                        f121_r3(f121_r4);
                                        return;
                                    end;
                                end;
                            end;
                        else
                            f121_r3 = #f121_r2;
                            if 100 > f121_r3 then
                                f121_r3 = pcall;
                                f121_r4 = function()
                                    local f124_r0, f124_r1, f124_r2;
                                    f124_r0 = rawget;
                                    f124_r1 = _G;
                                    f124_r2 = "HttpGet";
                                    f124_r0 = f124_r0(f124_r1, f124_r2);
                                    if not f124_r0 then
                                        f124_r0 = type;
                                        f124_r1 = getgenv;
                                        f124_r0 = f124_r0(f124_r1);
                                        if f124_r0 ~= "function" then
                                            f124_r0 = false;
                                        else
                                            f124_r0 = getgenv;
                                            f124_r0 = f124_r0();
                                            f124_r0 = f124_r0.HttpGet;
                                        end;
                                    end;
                                    f124_r1 = type;
                                    f124_r2 = f124_r0;
                                    f124_r1 = f124_r1(f124_r2);
                                    if f124_r1 ~= "function" then
                                        return;
                                    else
                                        f124_r1 = f124_r0;
                                        f124_r2 = f121_r0;
                                        return f124_r1(f124_r2);
                                    end; 
                                end;
                                f121_r3, f121_r4 = f121_r3(f121_r4);
                                f121_r2 = f121_r4;
                                f121_r1 = f121_r3;
                                if not f121_r1 then
                                    return;
                                else
                                    f121_r3 = type;
                                    f121_r4 = f121_r2;
                                    f121_r3 = f121_r3(f121_r4);
                                    if f121_r3 ~= "string" then
                                        return;
                                    else
                                        f121_r3 = #f121_r2;
                                        if 100 > f121_r3 then
                                            return;
                                        else
                                            f121_r3 = f0_r21;
                                            f121_r4 = f121_r2;
                                            f121_r3(f121_r4);
                                            return;
                                        end;
                                    end;
                                end;
                            else
                                f121_r3 = f0_r21;
                                f121_r4 = f121_r2;
                                f121_r3(f121_r4);
                                return;
                            end;
                        end;
                    end;
                else
                    f121_r3 = f0_r21;
                    f121_r4 = f121_r2;
                    f121_r3(f121_r4);
                    return;
                end;
            end;
        end; 
    end;
    f0_r23 = function(p125_0, p125_1)
        local f125_r0, f125_r1, f125_r2, f125_r3, f125_r4, f125_r5, f125_r6, f125_r7, f125_r8 = p125_0, p125_1, nil, nil, nil, nil, nil, nil, nil;
        f125_r2 = type;
        f125_r3 = f125_r0;
        f125_r2 = f125_r2(f125_r3);
        if f125_r2 == "function" then
            f125_r2 = pcall;
            f125_r3 = f125_r0;
            f125_r4 = {};
            f125_r4.Url = f125_r1;
            f125_r4.url = f125_r1;
            f125_r4.Method = "GET";
            f125_r4.method = "GET";
            f125_r5 = {
                ["User-Agent"] = "Roblox/WinInet"
            };
            f125_r4.Headers = f125_r5;
            f125_r2, f125_r3 = f125_r2(f125_r3, f125_r4);
            if not f125_r2 then
                f125_r4 = pcall;
                f125_r5 = f125_r0;
                f125_r6 = {};
                f125_r6.Url = f125_r1;
                f125_r6.Method = "GET";
                f125_r4, f125_r5 = f125_r4(f125_r5, f125_r6);
                f125_r3 = f125_r5;
                f125_r2 = f125_r4;
            else
                f125_r4 = type;
                f125_r5 = f125_r3;
                f125_r4 = f125_r4(f125_r5);
                if f125_r4 ~= "table" then
                    f125_r4 = pcall;
                    f125_r5 = f125_r0;
                    f125_r6 = {};
                    f125_r6.Url = f125_r1;
                    f125_r6.Method = "GET";
                    f125_r4, f125_r5 = f125_r4(f125_r5, f125_r6);
                    f125_r3 = f125_r5;
                    f125_r2 = f125_r4;
                end;
            end;
            if not f125_r2 then
                return;
            else
                f125_r4 = type;
                f125_r5 = f125_r3;
                f125_r4 = f125_r4(f125_r5);
                if f125_r4 == "table" then
                    f125_r4 = tonumber;
                    f125_r5 = f125_r3.StatusCode;
                    if not f125_r5 then
                        f125_r5 = f125_r3.status_code;
                        if not f125_r5 then
                            f125_r5 = f125_r3.Status;
                            if not f125_r5 then
                                f125_r5 = f125_r3.status;
                                if not f125_r5 then
                                    f125_r5 = 0;
                                end;
                            end;
                        end;
                    end;
                    f125_r4 = f125_r4(f125_r5);
                    if not f125_r4 then
                        f125_r4 = 0;
                    end;
                    f125_r5 = f125_r3.Success;
                    if not f125_r5 then
                        f125_r5 = f125_r3.success;
                    end;
                    if f125_r4 == 200 then
                        f125_r6 = f125_r3.Body;
                        if not f125_r6 then
                            f125_r6 = f125_r3.body;
                            if not f125_r6 then
                                f125_r6 = f125_r3.Data;
                                if not f125_r6 then
                                    f125_r6 = f125_r3.data;
                                end;
                            end;
                        end;
                        f125_r7 = type;
                        f125_r8 = f125_r6;
                        f125_r7 = f125_r7(f125_r8);
                        if f125_r7 == "string" then
                            f125_r7 = #f125_r6;
                            if 100 <= f125_r7 then
                                f125_r7 = f0_r21;
                                f125_r8 = f125_r6;
                                f125_r7(f125_r8);
                            end;
                        end;
                        return;
                    else
                        if f125_r5 == true then
                            f125_r6 = f125_r3.Body;
                            if not f125_r6 then
                                f125_r6 = f125_r3.body;
                                if not f125_r6 then
                                    f125_r6 = f125_r3.Data;
                                    if not f125_r6 then
                                        f125_r6 = f125_r3.data;
                                    end;
                                end;
                            end;
                            f125_r7 = type;
                            f125_r8 = f125_r6;
                            f125_r7 = f125_r7(f125_r8);
                            if f125_r7 == "string" then
                                f125_r7 = #f125_r6;
                                if 100 <= f125_r7 then
                                    f125_r7 = f0_r21;
                                    f125_r8 = f125_r6;
                                    f125_r7(f125_r8);
                                end;
                            end;
                            return;
                        else
                            if f125_r4 == 0 then
                                f125_r6 = f125_r3.Body;
                                if not f125_r6 then
                                    f125_r6 = f125_r3.body;
                                    if not f125_r6 then
                                        f125_r6 = f125_r3.Data;
                                        if not f125_r6 then
                                            f125_r6 = f125_r3.data;
                                        end;
                                    end;
                                end;
                                f125_r7 = type;
                                f125_r8 = f125_r6;
                                f125_r7 = f125_r7(f125_r8);
                                if f125_r7 == "string" then
                                    f125_r7 = #f125_r6;
                                    if 100 <= f125_r7 then
                                        f125_r7 = f0_r21;
                                        f125_r8 = f125_r6;
                                        f125_r7(f125_r8);
                                    end;
                                end;
                                return;
                            else
                                return;
                            end;
                        end;
                    end;
                else
                    return;
                end;
            end;
        else
            return;
        end; 
    end;
    f0_r24 = pcall;
    f0_r25 = function()
        local f126_r0, f126_r1, f126_r2, f126_r3;
        f126_r0 = string.sub(f0_r15, 1, 8);
        f126_r0 = f126_r0 .. f0_r16;
        f126_r2 = function()
            local f127_r0, f127_r1, f127_r2;
            game:HttpGet(f126_r0);
            return; 
        end;
        pcall(f126_r2);
        return; 
    end;
    f0_r24(f0_r25);
    f0_r24 = 1;
    f0_r25 = 4;
    f0_r26 = 1;
    f0_r24 = f0_r24 - f0_r26;
    while true do
        f0_r24 = f0_r24 + f0_r26;
        f0_r27 = f0_r24;
        if not (f0_r26 > 0 and f0_r24 <= f0_r25 or f0_r26 <= 0 and f0_r24 >= f0_r25) then
            break;
        end;
        if 1 <= f0_r20 then
            break;
        end;
        f0_r28 = f0_r22;
        f0_r29 = f0_r18;
        f0_r28(f0_r29);
        if 1 <= f0_r20 then
            break;
        end;
        f0_r28 = f0_r23;
        f0_r29 = f0_r11;
        f0_r30 = f0_r18;
        f0_r28(f0_r29, f0_r30);
        if 1 <= f0_r20 then
            break;
        end;
        f0_r28 = pcall;
        f0_r29 = function()
            local f128_r0, f128_r1;
            f128_r0 = string.len(f0_r15);
            f128_r0 = f128_r0 + f0_r27;
            return; 
        end;
        f0_r28(f0_r29);
        f0_r28 = f0_r7;
        f0_r29 = 0.35;
        f0_r28(f0_r29); 
    end;
    if f0_r20 < 1 then
        f0_r24 = f0_r9;
        f0_r25 = "Disconnected";
        f0_r24(f0_r25);
    else
        f0_r24 = type;
        f0_r25 = f0_r19[1];
        f0_r24 = f0_r24(f0_r25);
        if f0_r24 ~= "string" then
            f0_r24 = f0_r9;
            f0_r25 = "Disconnected";
            f0_r24(f0_r25);
        else
            f0_r24 = f0_r19[1];
            f0_r24 = #f0_r24;
            if f0_r24 < 100 then
                f0_r24 = f0_r9;
                f0_r25 = "Disconnected";
                f0_r24(f0_r25);
            end;
        end;
    end;
    f0_r24 = f0_r2;
    f0_r24 = f0_r24();
    f0_r25 = type;
    f0_r26 = f0_r24;
    f0_r25 = f0_r25(f0_r26);
    if f0_r25 ~= "function" then
        f0_r25 = f0_r9;
        f0_r26 = "Disconnected";
        f0_r25(f0_r26);
    end;
    f0_r25 = f0_r5;
    f0_r25();
    f0_r25 = f0_r24;
    f0_r26 = f0_r19[1];
    f0_r25, f0_r26 = f0_r25(f0_r26);
    f0_r19[1] = nil;
    f0_r27 = pcall;
    f0_r28 = function()
        local f129_r0, f129_r1;
        f129_r0 = type;
        f129_r1 = collectgarbage;
        f129_r0 = f129_r0(f129_r1);
        if f129_r0 == "function" then
            f129_r0 = collectgarbage;
            f129_r1 = "collect";
            f129_r0(f129_r1);
            f129_r0 = collectgarbage;
            f129_r1 = "collect";
            f129_r0(f129_r1);
        end;
        return; 
    end;
    f0_r27(f0_r28);
    f0_r27 = type;
    f0_r28 = f0_r25;
    f0_r27 = f0_r27(f0_r28);
    if f0_r27 ~= "function" then
        f0_r27 = f0_r6;
        f0_r27();
        f0_r27 = f0_r9;
        f0_r28 = "Disconnected";
        f0_r27(f0_r28);
    end;
    f0_r27 = coroutine;
    f0_r27 = f0_r27.create;
    f0_r28 = function()
        local f130_r0, f130_r1;
        return f0_r25(); 
    end;
    f0_r27 = f0_r27(f0_r28);
    f0_r28 = coroutine;
    f0_r28 = f0_r28.resume;
    f0_r29 = f0_r27;
    f0_r28, f0_r29 = f0_r28(f0_r29);
    f0_r25 = nil;
    f0_r27 = nil;
    f0_r30 = f0_r6;
    f0_r30();
    f0_r30 = pcall;
    f0_r31 = function()
        local f131_r0, f131_r1;
        f131_r0 = type;
        f131_r1 = collectgarbage;
        f131_r0 = f131_r0(f131_r1);
        if f131_r0 == "function" then
            f131_r0 = collectgarbage;
            f131_r1 = "collect";
            f131_r0(f131_r1);
        end;
        return; 
    end;
    f0_r30(f0_r31);
    return f0_r29; 
end)(...);