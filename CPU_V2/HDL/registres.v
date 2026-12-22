// Registres :

module REG4BIT(Q, D, en, clk, clr);
    output [3:0] Q;
    input [3:0] D;
    input en, clk, clr;
    wire [3:0] D_mux;

    assign D_mux = en ? D : Q;

    D_FLIPFLOP d[3:0] (.Q(Q), .Qbar(), .D(D_mux), .C(clk), .res(clr));

endmodule

module REG8BIT(Q, D, en, clk, clr);
    output [7:0] Q;
    input [7:0] D;
    input en, clk, clr;
    wire [7:0] D_mux;

    assign D_mux = en ? D : Q;

    D_FLIPFLOP d[7:0] (.Q(Q), .Qbar(), .D(D_mux), .C(clk), .res(clr));

endmodule

module REG10BIT(Q, D, en, clk, clr);
    output [9:0] Q;
    input [9:0] D;
    input en, clk, clr;
    wire [9:0] D_mux;

    assign D_mux = en ? D : Q;

    D_FLIPFLOP d[9:0] (.Q(Q), .Qbar(), .D(D_mux), .C(clk), .res(clr));

endmodule

module REG16BIT(Q, D, en, clk, clr);
    output [15:0] Q;
    input [15:0] D;
    input en, clk, clr;
    wire [15:0] D_mux;

    assign D_mux = en ? D : Q;

    D_FLIPFLOP d[15:0] (.Q(Q), .Qbar(), .D(D_mux), .C(clk), .res(clr));

endmodule
