// Sous-circuit reg_file : 15 registres CPU (R1..R15) de 8 bits.

module reg_file(L1, L2, Data, R1, R2, W, en, clk, reset);

    output [7:0] L1, L2;
    input [7:0] Data;
    input [3:0] R1, R2, W;
    input en, clk, reset;

    wire [3:0] WRITE, READ1, READ2;
    wire [7:0] bit_in;
    wire [15:0] E;          

    wire [7:0] L1_1, L1_2, L1_3, L1_4, L1_5, L1_6, L1_7, L1_8, L1_9, L1_10, L1_11, L1_12, L1_13, L1_14, L1_15;
    wire [7:0] L2_1, L2_2, L2_3, L2_4, L2_5, L2_6, L2_7, L2_8, L2_9, L2_10, L2_11, L2_12, L2_13, L2_14, L2_15;

    and and00(WRITE[0], W[0], en);
    and and01(WRITE[1], W[1], en);
    and and02(WRITE[2], W[2], en);
    and and03(WRITE[3], W[3], en);

    and and40(bit_in[0], Data[0], en);
    and and41(bit_in[1], Data[1], en);
    and and42(bit_in[2], Data[2], en);
    and and43(bit_in[3], Data[3], en);
    and and44(bit_in[4], Data[4], en);
    and and45(bit_in[5], Data[5], en);
    and and46(bit_in[6], Data[6], en);
    and and47(bit_in[7], Data[7], en);

    and and20(READ2[0], R2[0], en);
    and and21(READ2[1], R2[1], en);
    and and22(READ2[2], R2[2], en);
    and and23(READ2[3], R2[3], en);

    and and10(READ1[0], R1[0], en);
    and and11(READ1[1], R1[1], en);
    and and12(READ1[2], R1[2], en);
    and and13(READ1[3], R1[3], en);

    DECODER #(.SEL(4)) dec(.out(E), .sel(WRITE), .en(1'b1));

    REG8BIT reg1_1  (.Q(L1_1),  .D(bit_in), .en(E[1]),  .clk(clk), .clr(reset));
    REG8BIT reg1_2  (.Q(L1_2),  .D(bit_in), .en(E[2]),  .clk(clk), .clr(reset));
    REG8BIT reg1_3  (.Q(L1_3),  .D(bit_in), .en(E[3]),  .clk(clk), .clr(reset));
    REG8BIT reg1_4  (.Q(L1_4),  .D(bit_in), .en(E[4]),  .clk(clk), .clr(reset));
    REG8BIT reg1_5  (.Q(L1_5),  .D(bit_in), .en(E[5]),  .clk(clk), .clr(reset));
    REG8BIT reg1_6  (.Q(L1_6),  .D(bit_in), .en(E[6]),  .clk(clk), .clr(reset));
    REG8BIT reg1_7  (.Q(L1_7),  .D(bit_in), .en(E[7]),  .clk(clk), .clr(reset));
    REG8BIT reg1_8  (.Q(L1_8),  .D(bit_in), .en(E[8]),  .clk(clk), .clr(reset));
    REG8BIT reg1_9  (.Q(L1_9),  .D(bit_in), .en(E[9]),  .clk(clk), .clr(reset));
    REG8BIT reg1_10 (.Q(L1_10), .D(bit_in), .en(E[10]), .clk(clk), .clr(reset));
    REG8BIT reg1_11 (.Q(L1_11), .D(bit_in), .en(E[11]), .clk(clk), .clr(reset));
    REG8BIT reg1_12 (.Q(L1_12), .D(bit_in), .en(E[12]), .clk(clk), .clr(reset));
    REG8BIT reg1_13 (.Q(L1_13), .D(bit_in), .en(E[13]), .clk(clk), .clr(reset));
    REG8BIT reg1_14 (.Q(L1_14), .D(bit_in), .en(E[14]), .clk(clk), .clr(reset));
    REG8BIT reg1_15 (.Q(L1_15), .D(bit_in), .en(E[15]), .clk(clk), .clr(reset));

    REG8BIT reg2_1  (.Q(L2_1),  .D(bit_in), .en(E[1]),  .clk(clk), .clr(reset));
    REG8BIT reg2_2  (.Q(L2_2),  .D(bit_in), .en(E[2]),  .clk(clk), .clr(reset));
    REG8BIT reg2_3  (.Q(L2_3),  .D(bit_in), .en(E[3]),  .clk(clk), .clr(reset));
    REG8BIT reg2_4  (.Q(L2_4),  .D(bit_in), .en(E[4]),  .clk(clk), .clr(reset));
    REG8BIT reg2_5  (.Q(L2_5),  .D(bit_in), .en(E[5]),  .clk(clk), .clr(reset));
    REG8BIT reg2_6  (.Q(L2_6),  .D(bit_in), .en(E[6]),  .clk(clk), .clr(reset));
    REG8BIT reg2_7  (.Q(L2_7),  .D(bit_in), .en(E[7]),  .clk(clk), .clr(reset));
    REG8BIT reg2_8  (.Q(L2_8),  .D(bit_in), .en(E[8]),  .clk(clk), .clr(reset));
    REG8BIT reg2_9  (.Q(L2_9),  .D(bit_in), .en(E[9]),  .clk(clk), .clr(reset));
    REG8BIT reg2_10 (.Q(L2_10), .D(bit_in), .en(E[10]), .clk(clk), .clr(reset));
    REG8BIT reg2_11 (.Q(L2_11), .D(bit_in), .en(E[11]), .clk(clk), .clr(reset));
    REG8BIT reg2_12 (.Q(L2_12), .D(bit_in), .en(E[12]), .clk(clk), .clr(reset));
    REG8BIT reg2_13 (.Q(L2_13), .D(bit_in), .en(E[13]), .clk(clk), .clr(reset));
    REG8BIT reg2_14 (.Q(L2_14), .D(bit_in), .en(E[14]), .clk(clk), .clr(reset));
    REG8BIT reg2_15 (.Q(L2_15), .D(bit_in), .en(E[15]), .clk(clk), .clr(reset));

    MUX #(.SEL(4), .WIDTH(8)) mux_L1(
        .out(L1),
        .in({L1_15, L1_14, L1_13, L1_12, L1_11, L1_10, L1_9, L1_8,
             L1_7, L1_6, L1_5, L1_4, L1_3, L1_2, L1_1, 8'b0}),
        .sel(READ1));

    MUX #(.SEL(4), .WIDTH(8)) mux_L2(
        .out(L2),
        .in({L2_15, L2_14, L2_13, L2_12, L2_11, L2_10, L2_9, L2_8,
             L2_7, L2_6, L2_5, L2_4, L2_3, L2_2, L2_1, 8'b0}),
        .sel(READ2));

endmodule
