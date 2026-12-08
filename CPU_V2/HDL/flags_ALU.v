module D_LATCH(Q, Qbar, D, C, res);
    output Q, Qbar;
    input D, C, res;
    wire Dbar, X, Y, resbar;

    not not1(Dbar, D);
    not not2(resbar, res);
    nand nand1(X, D, C, resbar);
    nand nand2(Y, Dbar, C);
    nand nand3(Q, X, Qbar);
    nand nand4(Qbar, Y, Q, resbar);

endmodule

module D_FLIPFLOP(Q, Qbar, res, D, C);
    output Q, Qbar;
    input D, C, res;
    wire Q1, Q1bar, Cbar;

    not not1(Cbar, C);
    D_LATCH d1(.Q(Q1), .Qbar(Q1bar), .D(D), .C(Cbar), .res(res));
    D_LATCH d2(.Q(Q), .Qbar(Qbar), .D(Q1), .C(C), .res(res));

endmodule

module flags_ALU(zero, carry, ALU, res, clk, carry_ALU);
    output zero, carry;
    input [7:0] ALU;
    input rst, clk, carry_ALU;
    wire D;

    and gate1(D, ~ALU[0], ~ALU[1], ~ALU[2], ~ALU[3], ~ALU[4], ~ALU[5], ~ALU[6], ~ALU[7]);

    D_FLIPFLOP gate2(.Q(carry), .Qbar(), .D(carry_ALU), .C(clk), .res(res));
    D_FLIPFLOP gate3(.Q(zero), .Qbar(), .D(D), .C(clk), .res(res));

endmodule