// Additionneur 1 bit :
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

// Additionneur 8 bits :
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

// Additionneur 10 bits :
module adder10bit(S, C_out, A, B, C_in);

    output [9:0] S;
    output C_out;
    input [9:0] A, B;
    input C_in;
    wire c1, c2, c3, c4, c5, c6, c7, c8, c9;

    adder1bit add0(.S(S[0]), .R_plus(c1),    .A(A[0]), .B(B[0]), .R(C_in));
    adder1bit add1(.S(S[1]), .R_plus(c2),    .A(A[1]), .B(B[1]), .R(c1));
    adder1bit add2(.S(S[2]), .R_plus(c3),    .A(A[2]), .B(B[2]), .R(c2));
    adder1bit add3(.S(S[3]), .R_plus(c4),    .A(A[3]), .B(B[3]), .R(c3));
    adder1bit add4(.S(S[4]), .R_plus(c5),    .A(A[4]), .B(B[4]), .R(c4));
    adder1bit add5(.S(S[5]), .R_plus(c6),    .A(A[5]), .B(B[5]), .R(c5));
    adder1bit add6(.S(S[6]), .R_plus(c7),    .A(A[6]), .B(B[6]), .R(c6));
    adder1bit add7(.S(S[7]), .R_plus(c8),    .A(A[7]), .B(B[7]), .R(c7));
    adder1bit add8(.S(S[8]), .R_plus(c9),    .A(A[8]), .B(B[8]), .R(c8));
    adder1bit add9(.S(S[9]), .R_plus(C_out), .A(A[9]), .B(B[9]), .R(c9));

endmodule
