module adder1bit(S, R_plus, A, B, R);

	output S, R_plus;
    input A, B, R;
    wire and_or1, and_or2, xor_xor;

    xor gate0(xor_xor, A, B);
    xor gate1(S, xor_xor, R);
    and gate2(and_or1, A, B);
    and gate3(and_or2, xor_xor, R);
    or gate4(R_plus, and_or1, and_or2);

endmodule

module adder8bit(S, C_out, A, B, C_in);

    output [7:0] S;
    output C_out;
    input [7:0] A, B;
    input C_in;
    wire c1, c2, c3, c4, c5, c6, c7;

    adder1bit add0(.S(S[0]), .R_plus(c1),    .A(A[0]), .B(B[0]), .R(C_in));
    adder1bit add1(.S(S[1]), .R_plus(c2),    .A(A[1]), .B(B[1]), .R(c1));
    adder1bit add2(.S(S[2]), .R_plus(c3),    .A(A[2]), .B(B[2]), .R(c2));
    adder1bit add3(.S(S[3]), .R_plus(c4),    .A(A[3]), .B(B[3]), .R(c3));
    adder1bit add4(.S(S[4]), .R_plus(c5),    .A(A[4]), .B(B[4]), .R(c4));
    adder1bit add5(.S(S[5]), .R_plus(c6),    .A(A[5]), .B(B[5]), .R(c5));
    adder1bit add6(.S(S[6]), .R_plus(c7),    .A(A[6]), .B(B[6]), .R(c6));
    adder1bit add7(.S(S[7]), .R_plus(C_out), .A(A[7]), .B(B[7]), .R(c7));

endmodule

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

module MUX6bits(OUTPUT, opp, ADD, RSH, SUB, AND, NOR, XOR);

    output reg [7:0] OUTPUT;
    input wire [5:0] opp;
    input wire [7:0] ADD, RSH, NOR, XOR, SUB, AND;
    
    always @(*) begin
        case (opp)
            6'b000000: OUTPUT = ADD;
            6'b000001: OUTPUT = RSH;
            6'b000110: OUTPUT = NOR;
            6'b010100: OUTPUT = XOR;
            6'b011000: OUTPUT = SUB;
            6'b110110: OUTPUT = AND;
            default: OUTPUT = 8'b00000000;
        endcase
    end

endmodule

module ALU_HDL(S, carry, A, B, opp);

    output [7:0] S;
    output carry;
    input [7:0] A, B;
    input [5:0] opp;
    wire [7:0] ADD, RSH, SUB, AND, NOR, XOR, notB;

    not8bit gate7(.S(notB), .A(B));

    xor8bit gate0(.S(XOR), .A(A), .B(B));
    nor8bit gate1(.S(NOR), .A(A), .B(B));
    and8bit gate2(.S(AND), .A(A), .B(B));
    adder8bit gate3(.S(ADD), .C_out(carry), .A(A), .B(B), .C_in(1'b0));
    adder8bit gate4(.S(SUB), .C_out(), .A(A), .B(notB), .C_in(1'b1));
    adder8bit gate5(.S(RSH), .C_out(), .A(A), .B(A), .C_in(1'b0));

    MUX6bits gate6(.OUTPUT(S), .opp(opp), .ADD(ADD), .RSH(RSH), .SUB(SUB), .AND(AND), .NOR(NOR), .XOR(XOR));

endmodule