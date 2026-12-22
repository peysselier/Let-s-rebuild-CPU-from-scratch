// Sous-circuit ROM_1 :

module ROM_1(settings, en, dest_MUX, data_MUX, alu_MUX, LDSR, PC, push, pop, write, HLT, op_code, cond);

    output [5:0] settings;
    output [1:0] dest_MUX, data_MUX, PC;
    output en, alu_MUX, LDSR, push, pop, write, HLT;
    input [3:0] op_code;
    input cond;

    wire [6:0] table_out;            
    wire n0, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15;
    wire LDI, RSH, ADI, JMP, BRH, LOD, STR, brh_cond, dest0;

    MUX #(.SEL(4), .WIDTH(7)) table_mux(
        .out(table_out),
        .in({ 7'h40, 7'h40,                 // 15 STR, 14 LOD
              7'h00, 7'h00, 7'h00, 7'h00,   // 13 RET, 12 CAL, 11 BRH, 10 JMP
              7'h40, 7'h00,                 //  9 ADI,  8 LDI
              7'h41, 7'h54, 7'h76, 7'h46,   //  7 RSH,  6 XOR,  5 AND,  4 NOR
              7'h58, 7'h40, 7'h00, 7'h01 }),//  3 SUB,  2 ADD,  1 HLT,  0 NOP
        .sel(op_code));

    assign settings = table_out[5:0];

    // inverseurs
    not not0 (n0,  op_code[0]);
    not not1 (n1,  op_code[1]);
    not not2 (n2,  op_code[2]);
    not not3 (n3,  op_code[3]);
    not not4 (n4,  op_code[1]);
    not not5 (n5,  op_code[2]);
    not not6 (n6,  op_code[0]);
    not not7 (n7,  op_code[2]);
    not not8 (n8,  op_code[2]);
    not not9 (n9,  op_code[1]);
    not not10(n10, op_code[0]);
    not not11(n11, op_code[1]);
    not not12(n12, op_code[1]);
    not not13(n13, op_code[0]);
    not not14(n14, op_code[1]);
    not not15(n15, op_code[3]);

    // decodage des op_code
    and  and0(LDI,  n0, n1, n2, op_code[3]);                         // 1000
    and  and1(RSH,  op_code[0], op_code[1], op_code[2], n3);         // 0111
    and  and2(ADI,  op_code[0], n4, n5, op_code[3]);                 // 1001
    and  and3(JMP,  n6, op_code[1], n7, op_code[3]);                 // 1010
    and  and4(BRH,  op_code[0], op_code[1], n8, op_code[3]);         // 1011
    and  and5(push, n10, n11, op_code[2], op_code[3]);               // 1100 CAL
    and  and6(pop,  op_code[0], n12, op_code[2], op_code[3]);        // 1101 RET
    and  and7(LOD,  n13, op_code[1], op_code[2], op_code[3]);        // 1110
    and  and8(STR,  op_code[0], op_code[1], op_code[2], op_code[3]); // 1111
    nand nand0(HLT, op_code[0], n9, n14, n15);                       // 0001 -> HLT = 0

    // en
    or or0(en, table_out[6], LDI);

    // data_MUX
    assign data_MUX[0] = LDI;
    assign data_MUX[1] = LOD;

    // dest_MUX
    or or1(dest0, LDI, ADI, RSH);
    or or2(dest_MUX[0], dest0, STR);
    or or3(dest_MUX[1], STR, LOD);

    // alu_MUX
    or or4(alu_MUX, ADI, LOD, STR);

    // PC
    and and9(brh_cond, BRH, cond);
    or  or5(PC[0], JMP, push, brh_cond);
    assign PC[1] = pop;

    // LDSR, write
    or or6(LDSR, LOD, STR);
    assign write = STR;

endmodule
