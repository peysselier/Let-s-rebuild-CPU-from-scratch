// Sous-circuit call_stack :

module call_stack(addr_out, addr_in, clk, en, push, pop, rst);

    output [9:0] addr_out;
    input [9:0] addr_in;
    input clk, en, push, pop, rst;

    wire [3:0] WRITE, READ;
    wire [15:0] E;         
    wire R0, R1, R2;
    wire n0, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12;
    wire n13, n14, n15, n16, n17, n18;

    wire [9:0] addr_out_1, addr_out_2, addr_out_3, addr_out_4, addr_out_5, addr_out_6, addr_out_7, addr_out_8, addr_out_9, addr_out_10, addr_out_11, addr_out_12, addr_out_13, addr_out_14, addr_out_15;

 
    not gate0(n18, pop);
    or  gate1(n3, push, n18);

    xor gate2(n1, WRITE[0], n3);
    xor gate3(n5, WRITE[1], pop);
    xor gate4(n8, WRITE[2], pop);
    xor gate5(n11, WRITE[3], pop);

    xor gate6(n13, n1, pop);
    and gate7(n0, pop, n1);
    and gate8(n2, n3, WRITE[0]);
    or  gate9(R0, n0, n2);

    xor gate10(n14, n5, R0);
    and gate11(n4, R0, n5);
    and gate12(n6, pop, WRITE[1]);
    or  gate13(R1, n4, n6);

    xor gate14(n15, n8, R1);
    and gate15(n7, R1, n8);
    and gate16(n9, pop, WRITE[2]);
    or  gate17(R2, n7, n9);

    xor gate18(n16, n11, R2);
    and gate19(n10, R2, n11);
    and gate20(n12, pop, WRITE[3]);
    or  gate21(n17, n10, n12);

    and gate22(READ[0], n13, en);
    and gate23(READ[1], n14, en);
    and gate24(READ[2], n15, en);
    and gate25(READ[3], n16, en);

    REG4BIT reg_SP(.Q(WRITE), .D(READ), .en(1'b1), .clk(clk), .clr(rst));

    DECODER #(.SEL(4)) dec(.out(E), .sel(WRITE), .en(1'b1));

    REG10BIT reg1  (.Q(addr_out_1),  .D(addr_in), .en(E[1]),  .clk(clk), .clr(rst));
    REG10BIT reg2  (.Q(addr_out_2),  .D(addr_in), .en(E[2]),  .clk(clk), .clr(rst));
    REG10BIT reg3  (.Q(addr_out_3),  .D(addr_in), .en(E[3]),  .clk(clk), .clr(rst));
    REG10BIT reg4  (.Q(addr_out_4),  .D(addr_in), .en(E[4]),  .clk(clk), .clr(rst));
    REG10BIT reg5  (.Q(addr_out_5),  .D(addr_in), .en(E[5]),  .clk(clk), .clr(rst));
    REG10BIT reg6  (.Q(addr_out_6),  .D(addr_in), .en(E[6]),  .clk(clk), .clr(rst));
    REG10BIT reg7  (.Q(addr_out_7),  .D(addr_in), .en(E[7]),  .clk(clk), .clr(rst));
    REG10BIT reg8  (.Q(addr_out_8),  .D(addr_in), .en(E[8]),  .clk(clk), .clr(rst));
    REG10BIT reg9  (.Q(addr_out_9),  .D(addr_in), .en(E[9]),  .clk(clk), .clr(rst));
    REG10BIT reg10 (.Q(addr_out_10), .D(addr_in), .en(E[10]), .clk(clk), .clr(rst));
    REG10BIT reg11 (.Q(addr_out_11), .D(addr_in), .en(E[11]), .clk(clk), .clr(rst));
    REG10BIT reg12 (.Q(addr_out_12), .D(addr_in), .en(E[12]), .clk(clk), .clr(rst));
    REG10BIT reg13 (.Q(addr_out_13), .D(addr_in), .en(E[13]), .clk(clk), .clr(rst));
    REG10BIT reg14 (.Q(addr_out_14), .D(addr_in), .en(E[14]), .clk(clk), .clr(rst));
    REG10BIT reg15 (.Q(addr_out_15), .D(addr_in), .en(E[15]), .clk(clk), .clr(rst));

    MUX #(.SEL(4), .WIDTH(10)) mux_out(
        .out(addr_out),
        .in({addr_out_15, addr_out_14, addr_out_13, addr_out_12, addr_out_11, addr_out_10, addr_out_9, addr_out_8,
             addr_out_7, addr_out_6, addr_out_5, addr_out_4, addr_out_3, addr_out_2, addr_out_1, 10'b0}),
        .sel(READ));

endmodule
