// Sous-circuit ALU_maison

module and8bit(S, A, B);

    output [7:0] S;
    input [7:0] A, B;

    and gate0(S[0], A[0], B[0]);
    and gate1(S[1], A[1], B[1]);
    and gate2(S[2], A[2], B[2]);
    and gate3(S[3], A[3], B[3]);
    and gate4(S[4], A[4], B[4]);
    and gate5(S[5], A[5], B[5]);
    and gate6(S[6], A[6], B[6]);
    and gate7(S[7], A[7], B[7]);

endmodule

module nor8bit(S, A, B);

    output [7:0] S;
    input [7:0] A, B;

    nor gate0(S[0], A[0], B[0]);
    nor gate1(S[1], A[1], B[1]);
    nor gate2(S[2], A[2], B[2]);
    nor gate3(S[3], A[3], B[3]);
    nor gate4(S[4], A[4], B[4]);
    nor gate5(S[5], A[5], B[5]);
    nor gate6(S[6], A[6], B[6]);
    nor gate7(S[7], A[7], B[7]);

endmodule

module xor8bit(S, A, B);

    output [7:0] S;
    input [7:0] A, B;

    xor gate0(S[0], A[0], B[0]);
    xor gate1(S[1], A[1], B[1]);
    xor gate2(S[2], A[2], B[2]);
    xor gate3(S[3], A[3], B[3]);
    xor gate4(S[4], A[4], B[4]);
    xor gate5(S[5], A[5], B[5]);
    xor gate6(S[6], A[6], B[6]);
    xor gate7(S[7], A[7], B[7]);

endmodule

module not8bit(S, A);

    output [7:0] S;
    input [7:0] A;

    not gate0(S[0], A[0]);
    not gate1(S[1], A[1]);
    not gate2(S[2], A[2]);
    not gate3(S[3], A[3]);
    not gate4(S[4], A[4]);
    not gate5(S[5], A[5]);
    not gate6(S[6], A[6]);
    not gate7(S[7], A[7]);

endmodule

module ALU_maison(OUTPUT_ALU, carry_ALU, led_carry_ALU, led_carry_SUB, INPUT_A, INPUT_B, opp);

    output [7:0] OUTPUT_ALU;
    output carry_ALU;
    input [7:0] INPUT_A, INPUT_B;
    input [5:0] opp;

    wire [7:0] S_ADD, S_RSH, S_SUB, S_AND, S_NOR, S_XOR, notB;
    wire carry_SUB;

    // portes 8 bits
    and8bit gate0(.S(S_AND), .A(INPUT_A), .B(INPUT_B));
    nor8bit gate1(.S(S_NOR), .A(INPUT_A), .B(INPUT_B));
    xor8bit gate2(.S(S_XOR), .A(INPUT_A), .B(INPUT_B));

    // ADD : A + B, retenue d'entree = Ground
    adder8bit gate3(.S(S_ADD), .C_out(carry_ALU), .A(INPUT_A), .B(INPUT_B), .C_in(1'b0));

    // SUB : A + not(B), retenue d'entree = Power
    not8bit   gate4(.S(notB), .A(INPUT_B));
    adder8bit gate5(.S(S_SUB), .C_out(carry_SUB), .A(INPUT_A), .B(notB), .C_in(1'b1));

    // RSH : bit 7 = Ground, bits 6..0 = INPUT_A[7..1]
    assign S_RSH = {1'b0, INPUT_A[7:1]};

    // Multiplexer 6 bits de selection, 8 bits de donnees
    MUX #(.SEL(6), .WIDTH(8)) gate6(
        .out(OUTPUT_ALU),
        .in({ 8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,    // 63..56
              8'b0, S_AND,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,    // 55..48
              8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,    // 47..40
              8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,    // 39..32
              8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0, S_SUB,    // 31..24
              8'b0,  8'b0,  8'b0, S_XOR,  8'b0,  8'b0,  8'b0,  8'b0,    // 23..16
              8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,  8'b0,    // 15..8
              8'b0, S_NOR,  8'b0,  8'b0,  8'b0,  8'b0, S_RSH, S_ADD }), //  7..0
        .sel(opp));

endmodule
