// Verrou D a portes NAND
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

// Bascule D, front montant
module D_FLIPFLOP(Q, Qbar, res, D, C);
    output Q, Qbar;
    input D, C, res;
    wire Q1, Q1bar, Cbar;

    not not1(Cbar, C);
    D_LATCH d1(.Q(Q1), .Qbar(Q1bar), .D(D), .C(Cbar), .res(res));
    D_LATCH d2(.Q(Q), .Qbar(Qbar), .D(Q1), .C(C), .res(res));

endmodule

// Bascule D, front descendant
module D_FLIPFLOP_FALLING(Q, Qbar, res, D, C);
    output Q, Qbar;
    input D, C, res;
    wire Q1, Q1bar, Cbar;

    not not1(Cbar, C);
    D_LATCH d1(.Q(Q1), .Qbar(Q1bar), .D(D), .C(C), .res(res));
    D_LATCH d2(.Q(Q), .Qbar(Qbar), .D(Q1), .C(Cbar), .res(res));

endmodule
