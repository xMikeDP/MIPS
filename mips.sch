VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL Clk
        SIGNAL New_PC(31:0)
        SIGNAL PC(31:0)
        SIGNAL PC(6:2)
        SIGNAL Instr(31:0)
        SIGNAL RegDest
        SIGNAL Instr(25:21)
        SIGNAL Instr(20:16)
        SIGNAL Instr(15:11)
        SIGNAL WrReg(4:0)
        SIGNAL RegWr
        SIGNAL RdData1(31:0)
        SIGNAL RdData2(31:0)
        SIGNAL Instr(15:0)
        SIGNAL ALUOP(1:0)
        SIGNAL ALUSrc
        SIGNAL ALU_Out(31:0)
        SIGNAL ALU_Out(6:2)
        SIGNAL INW0(31:0)
        SIGNAL INW1(31:0)
        SIGNAL OUTW0(31:0)
        SIGNAL MemOut(31:0)
        SIGNAL Mem2Reg
        SIGNAL WrData(31:0)
        SIGNAL MemWr
        SIGNAL Instr(31:26)
        SIGNAL Instr(5:0)
        PORT Input Clk
        PORT Input INW0(31:0)
        PORT Input INW1(31:0)
        PORT Output OUTW0(31:0)
        BEGIN BLOCKDEF PC_Update
            TIMESTAMP 2025 3 29 20 45 40
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF ProgCnt
            TIMESTAMP 2025 3 29 20 48 40
            RECTANGLE N 64 -128 320 0 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -108 384 -84 
            LINE N 320 -96 384 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF ROM32x32
            TIMESTAMP 2025 3 29 21 3 58
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V5
            TIMESTAMP 2025 3 29 21 13 36
            RECTANGLE N 64 -192 320 0 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            LINE N 64 -32 0 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF File_Regs
            TIMESTAMP 2025 4 12 14 49 40
            LINE N 64 -416 0 -416 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 416 -428 480 -404 
            LINE N 416 -416 480 -416 
            RECTANGLE N 0 -12 64 12 
            LINE N 64 0 0 0 
            RECTANGLE N 416 -364 480 -340 
            LINE N 416 -352 480 -352 
            RECTANGLE N 0 84 64 108 
            LINE N 64 96 0 96 
            RECTANGLE N 64 -448 416 132 
            LINE N 64 -352 0 -352 
        END BLOCKDEF
        BEGIN BLOCKDEF ALU
            TIMESTAMP 2025 4 12 15 49 54
            RECTANGLE N 64 -320 320 0 
            RECTANGLE N 0 -300 64 -276 
            LINE N 64 -288 0 -288 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -76 384 -52 
            LINE N 320 -64 384 -64 
        END BLOCKDEF
        BEGIN BLOCKDEF DataMem
            TIMESTAMP 2025 4 12 14 49 37
            RECTANGLE N 0 68 64 92 
            LINE N 64 80 0 80 
            RECTANGLE N 0 132 64 156 
            LINE N 64 144 0 144 
            RECTANGLE N 384 132 448 156 
            LINE N 384 144 448 144 
            LINE N 64 16 0 16 
            RECTANGLE N 64 -240 384 188 
            LINE N 64 -208 0 -208 
            RECTANGLE N 0 -156 64 -132 
            LINE N 64 -144 0 -144 
            RECTANGLE N 384 -156 448 -132 
            LINE N 384 -144 448 -144 
            RECTANGLE N 0 -92 64 -68 
            LINE N 64 -80 0 -80 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V32
            TIMESTAMP 2025 4 12 15 59 22
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF ctrl
            TIMESTAMP 2025 4 12 16 22 17
            RECTANGLE N 64 -384 320 0 
            RECTANGLE N 0 -364 64 -340 
            LINE N 64 -352 0 -352 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            LINE N 320 -352 384 -352 
            LINE N 320 -288 384 -288 
            LINE N 320 -224 384 -224 
            LINE N 320 -160 384 -160 
            LINE N 320 -96 384 -96 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCK U_New_PC PC_Update
            PIN PC(31:0) PC(31:0)
            PIN New_PC(31:0) New_PC(31:0)
        END BLOCK
        BEGIN BLOCK U_PC ProgCnt
            PIN Clk Clk
            PIN New_PC(31:0) New_PC(31:0)
            PIN PC(31:0) PC(31:0)
        END BLOCK
        BEGIN BLOCK U_ROM ROM32x32
            PIN Addr(4:0) PC(6:2)
            PIN Data(31:0) Instr(31:0)
        END BLOCK
        BEGIN BLOCK U_MUXRegD MUX2V5
            PIN Y(4:0) WrReg(4:0)
            PIN I0(4:0) Instr(20:16)
            PIN I1(4:0) Instr(15:11)
            PIN Sel RegDest
        END BLOCK
        BEGIN BLOCK U_Regs File_Regs
            PIN Clk Clk
            PIN RdReg1(4:0) Instr(25:21)
            PIN RdReg2(4:0) Instr(20:16)
            PIN WrReg(4:0) WrReg(4:0)
            PIN WRData(31:0) WrData(31:0)
            PIN RdData1(31:0) RdData1(31:0)
            PIN RdData2(31:0) RdData2(31:0)
            PIN WrEn RegWr
        END BLOCK
        BEGIN BLOCK U_ALU ALU
            PIN RdData1(31:0) RdData1(31:0)
            PIN RdData2(31:0) RdData2(31:0)
            PIN FAddr(15:0) Instr(15:0)
            PIN ALUOP(1:0) ALUOP(1:0)
            PIN ALUSrc ALUSrc
            PIN Y(31:0) ALU_Out(31:0)
        END BLOCK
        BEGIN BLOCK U_DataMem DataMem
            PIN Wr MemWr
            PIN Addr(4:0) ALU_Out(6:2)
            PIN DataIn(31:0) RdData2(31:0)
            PIN DataOut(31:0) MemOut(31:0)
            PIN Clk Clk
            PIN INW0(31:0) INW0(31:0)
            PIN OUTW0(31:0) OUTW0(31:0)
            PIN INW1(31:0) INW1(31:0)
        END BLOCK
        BEGIN BLOCK U_MuxData MUX2V32
            PIN Sel Mem2Reg
            PIN Y(31:0) WrData(31:0)
            PIN I0(31:0) ALU_Out(31:0)
            PIN I1(31:0) MemOut(31:0)
        END BLOCK
        BEGIN BLOCK U_Ctrl ctrl
            PIN OP(5:0) Instr(31:26)
            PIN Funct(5:0) Instr(5:0)
            PIN ALUSrc ALUSrc
            PIN MemWr MemWr
            PIN Mem2Reg Mem2Reg
            PIN RegWr RegWr
            PIN RegDest RegDest
            PIN ALUOP(1:0) ALUOP(1:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 5440 3520
        BEGIN INSTANCE U_PC 688 784 R0
            BEGIN DISPLAY 0 -248 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_New_PC 1056 528 M0
            BEGIN DISPLAY 0 -184 ATTR InstName
                ALIGNMENT RIGHT
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH Clk
            WIRE 656 688 688 688
        END BRANCH
        IOMARKER 656 688 Clk R180 28
        BEGIN BRANCH New_PC(31:0)
            WIRE 512 496 672 496
            WIRE 512 496 512 608
            WIRE 512 608 512 752
            WIRE 512 752 688 752
            BEGIN DISPLAY 512 608 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH PC(31:0)
            WIRE 1056 496 1168 496
            WIRE 1168 496 1168 624
            WIRE 1168 624 1168 688
            WIRE 1168 688 1168 768
            WIRE 1168 768 1168 784
            WIRE 1168 784 1168 896
            WIRE 1072 688 1168 688
            BEGIN DISPLAY 1168 624 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH PC(6:2)
            WIRE 1264 768 1296 768
            WIRE 1296 768 1392 768
            BEGIN DISPLAY 1296 768 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1168 768 1264 768
        BEGIN INSTANCE U_ROM 1392 800 R0
            BEGIN DISPLAY 0 -184 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH Instr(31:0)
            WIRE 1776 768 1840 768
            WIRE 1840 768 1840 800
            WIRE 1840 800 1840 880
            WIRE 1840 880 1840 992
            WIRE 1840 992 1840 1120
            WIRE 1840 1120 1840 1296
            WIRE 1840 1296 1840 1376
            WIRE 1840 1376 1840 1424
            WIRE 1840 1424 1840 1520
            WIRE 1840 1520 1840 1840
            WIRE 1840 1840 1840 1936
            BEGIN DISPLAY 1840 992 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 1888 1184 1904 1184
            WIRE 1904 1184 1952 1184
            BEGIN DISPLAY 1904 1184 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1840 1120 1936 1120
        BUSTAP 1840 800 1936 800
        BUSTAP 1840 880 1936 880
        BEGIN BRANCH Instr(25:21)
            WIRE 1936 800 2256 800
            WIRE 2256 800 2416 800
            WIRE 2416 800 2416 832
            WIRE 2416 832 2544 832
            BEGIN DISPLAY 2256 800 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(20:16)
            WIRE 1872 976 1952 976
            WIRE 1872 976 1872 1056
            WIRE 1872 1056 1952 1056
            WIRE 1936 880 1952 880
            WIRE 1952 880 2224 880
            WIRE 2224 880 2416 880
            WIRE 2416 880 2416 896
            WIRE 2416 896 2544 896
            WIRE 1952 880 1952 976
            BEGIN DISPLAY 2224 880 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(15:11)
            WIRE 1936 1120 1952 1120
        END BRANCH
        BEGIN BRANCH WrReg(4:0)
            WIRE 2336 1056 2368 1056
            WIRE 2368 1056 2464 1056
            WIRE 2464 1056 2544 1056
            BEGIN DISPLAY 2368 1056 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_MUXRegD 1952 1216 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_Regs 2544 1056 R0
            BEGIN DISPLAY 0 -568 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH Clk
            WIRE 2432 640 2464 640
            WIRE 2464 640 2544 640
            BEGIN DISPLAY 2464 640 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2320 704 2336 704
            WIRE 2336 704 2544 704
            BEGIN DISPLAY 2336 704 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdData1(31:0)
            WIRE 3024 640 3088 640
            WIRE 3088 640 3232 640
            BEGIN DISPLAY 3088 640 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdData2(31:0)
            WIRE 3024 704 3056 704
            WIRE 3056 704 3088 704
            WIRE 3088 704 3232 704
            WIRE 3056 704 3056 976
            WIRE 3056 976 3888 976
            BEGIN DISPLAY 3088 704 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_ALU 3232 928 R0
            BEGIN DISPLAY 0 -440 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BUSTAP 1840 1376 1936 1376
        BEGIN BRANCH Instr(15:0)
            WIRE 1936 1376 2048 1376
            WIRE 2048 1376 3104 1376
            WIRE 3104 768 3104 1376
            WIRE 3104 768 3232 768
            BEGIN DISPLAY 2048 1376 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(1:0)
            WIRE 3152 832 3168 832
            WIRE 3168 832 3232 832
            BEGIN DISPLAY 3168 832 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUSrc
            WIRE 3152 896 3168 896
            WIRE 3168 896 3232 896
            BEGIN DISPLAY 3168 896 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE U_DataMem 3888 832 R0
            BEGIN DISPLAY 0 -348 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN INSTANCE U_MuxData 4544 1072 R0
            BEGIN DISPLAY 0 -312 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH ALU_Out(31:0)
            WIRE 3616 864 3648 864
            WIRE 3648 864 3648 912
            WIRE 3648 912 3648 1200
            WIRE 3648 1200 3904 1200
            WIRE 3904 1200 4496 1200
            WIRE 4496 1040 4544 1040
            WIRE 4496 1040 4496 1200
            BEGIN DISPLAY 3904 1200 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 3648 912 3744 912
        BEGIN BRANCH ALU_Out(6:2)
            WIRE 3744 912 3776 912
            WIRE 3776 912 3888 912
            BEGIN DISPLAY 3776 912 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 3808 624 3824 624
            WIRE 3824 624 3888 624
            BEGIN DISPLAY 3824 624 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH INW0(31:0)
            WIRE 3856 688 3888 688
        END BRANCH
        BEGIN BRANCH INW1(31:0)
            WIRE 3856 752 3888 752
        END BRANCH
        BEGIN BRANCH OUTW0(31:0)
            WIRE 4336 688 4384 688
        END BRANCH
        BEGIN BRANCH MemOut(31:0)
            WIRE 4336 976 4384 976
            WIRE 4384 976 4544 976
            BEGIN DISPLAY 4384 976 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 4464 912 4480 912
            WIRE 4480 912 4544 912
            BEGIN DISPLAY 4480 912 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH WrData(31:0)
            WIRE 2480 1152 2544 1152
            WIRE 2480 1152 2480 1264
            WIRE 2480 1264 3504 1264
            WIRE 3504 1264 5008 1264
            WIRE 4928 912 5008 912
            WIRE 5008 912 5008 1264
            BEGIN DISPLAY 3504 1264 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 3808 848 3824 848
            WIRE 3824 848 3888 848
            BEGIN DISPLAY 3824 848 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 3856 688 INW0(31:0) R180 28
        IOMARKER 3856 752 INW1(31:0) R180 28
        IOMARKER 4384 688 OUTW0(31:0) R0 28
        BUSTAP 1840 1520 1936 1520
        BUSTAP 1840 1840 1936 1840
        BEGIN INSTANCE U_Ctrl 2112 1872 R0
            BEGIN DISPLAY 0 -504 ATTR InstName
                FONT 28 "Arial"
            END DISPLAY
        END INSTANCE
        BEGIN BRANCH Instr(31:26)
            WIRE 1936 1520 1968 1520
            WIRE 1968 1520 2112 1520
            BEGIN DISPLAY 1968 1520 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Instr(5:0)
            WIRE 1936 1840 1952 1840
            WIRE 1952 1840 2112 1840
            BEGIN DISPLAY 1952 1840 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUSrc
            WIRE 2496 1520 2640 1520
            WIRE 2640 1520 2688 1520
            BEGIN DISPLAY 2640 1520 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 2496 1584 2608 1584
            WIRE 2608 1584 2688 1584
            BEGIN DISPLAY 2608 1584 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 2496 1648 2592 1648
            WIRE 2592 1648 2688 1648
            BEGIN DISPLAY 2592 1648 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 2496 1712 2592 1712
            WIRE 2592 1712 2688 1712
            BEGIN DISPLAY 2592 1712 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 2496 1776 2576 1776
            WIRE 2576 1776 2688 1776
            BEGIN DISPLAY 2576 1776 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(1:0)
            WIRE 2496 1840 2576 1840
            WIRE 2576 1840 2688 1840
            BEGIN DISPLAY 2576 1840 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
    END SHEET
END SCHEMATIC
