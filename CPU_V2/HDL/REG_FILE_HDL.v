module REG_FILE_HDL(L1, L2, R1, R2, W, data, res, en, clk);
    output [7:0] L1, L2;
    input [7:0] data;
    input [3:0] R1, R2, W;
    input res, en, clk;
    wire E1, E2, E3, E4, E5, E6, E7, E8, E9, E10, E11, E12, E13, E14, E15;
    wire [3:0] WRITE,  READ1, READ2;
    wire [7:0] bit_in, L1_1, L1_2, L1_3, L1_4, L1_5, L1_6, L1_7, L1_8, L1_9, L1_10, L1_11, L1_12, L1_13, L1_14, L1_15, L2_1, L2_2, L2_3, L2_4, L2_5, L2_6, L2_7, L2_8, L2_9, L2_10, L2_11, L2_12, L2_13, L2_14, L2_15;
    
    and and00(WRITE[0], en, W[0]);
    and and01(WRITE[1], en, W[1]);
    and and02(WRITE[2], en, W[2]);
    and and03(WRITE[3], en, W[3]);

    and and10(READ1[0], en, R1[0]);
    and and11(READ1[1], en, R1[1]);
    and and12(READ1[2], en, R1[2]);
    and and13(READ1[3], en, R1[3]);

    and and20(READ2[0], en, R2[0]);
    and and21(READ2[1], en, R2[1]);
    and and22(READ2[2], en, R2[2]);
    and and23(READ2[3], en, R2[3]);

    and and40(bit_in[0], en, data[0]);
    and and41(bit_in[1], en, data[1]);
    and and42(bit_in[2], en, data[2]);
    and and43(bit_in[3], en, data[3]);
    and and44(bit_in[4], en, data[4]);
    and and45(bit_in[5], en, data[5]);
    and and46(bit_in[6], en, data[6]);
    and and47(bit_in[7], en, data[7]);

    REG8BIT_HDL reg1_1 (.Q(L1_1), .Qbar(), .D(bit_in), .en(E1), .clk(clk), .res(res));
    REG8BIT_HDL reg1_2 (.Q(L1_2), .Qbar(), .D(bit_in), .en(E2), .clk(clk), .res(res));
    REG8BIT_HDL reg1_3 (.Q(L1_3), .Qbar(), .D(bit_in), .en(E3), .clk(clk), .res(res));
    REG8BIT_HDL reg1_4 (.Q(L1_4), .Qbar(), .D(bit_in), .en(E4), .clk(clk), .res(res));
    REG8BIT_HDL reg1_5 (.Q(L1_5), .Qbar(), .D(bit_in), .en(E5), .clk(clk), .res(res));
    REG8BIT_HDL reg1_6 (.Q(L1_6), .Qbar(), .D(bit_in), .en(E6), .clk(clk), .res(res));
    REG8BIT_HDL reg1_7 (.Q(L1_7), .Qbar(), .D(bit_in), .en(E7), .clk(clk), .res(res));
    REG8BIT_HDL reg1_8 (.Q(L1_8), .Qbar(), .D(bit_in), .en(E8), .clk(clk), .res(res));
    REG8BIT_HDL reg1_9 (.Q(L1_9), .Qbar(), .D(bit_in), .en(E9), .clk(clk), .res(res));
    REG8BIT_HDL reg1_10 (.Q(L1_10), .Qbar(), .D(bit_in), .en(E10), .clk(clk), .res(res));
    REG8BIT_HDL reg1_11 (.Q(L1_11), .Qbar(), .D(bit_in), .en(E11), .clk(clk), .res(res));
    REG8BIT_HDL reg1_12 (.Q(L1_12), .Qbar(), .D(bit_in), .en(E12), .clk(clk), .res(res));
    REG8BIT_HDL reg1_13 (.Q(L1_13), .Qbar(), .D(bit_in), .en(E13), .clk(clk), .res(res));
    REG8BIT_HDL reg1_14 (.Q(L1_14), .Qbar(), .D(bit_in), .en(E14), .clk(clk), .res(res));
    REG8BIT_HDL reg1_15 (.Q(L1_15), .Qbar(), .D(bit_in), .en(E15), .clk(clk), .res(res));

    REG8BIT_HDL reg2_1 (.Q(L2_1), .Qbar(), .D(bit_in), .en(E1), .clk(clk), .res(res));
    REG8BIT_HDL reg2_2 (.Q(L2_2), .Qbar(), .D(bit_in), .en(E2), .clk(clk), .res(res));
    REG8BIT_HDL reg2_3 (.Q(L2_3), .Qbar(), .D(bit_in), .en(E3), .clk(clk), .res(res));
    REG8BIT_HDL reg2_4 (.Q(L2_4), .Qbar(), .D(bit_in), .en(E4), .clk(clk), .res(res));
    REG8BIT_HDL reg2_5 (.Q(L2_5), .Qbar(), .D(bit_in), .en(E5), .clk(clk), .res(res));
    REG8BIT_HDL reg2_6 (.Q(L2_6), .Qbar(), .D(bit_in), .en(E6), .clk(clk), .res(res));
    REG8BIT_HDL reg2_7 (.Q(L2_7), .Qbar(), .D(bit_in), .en(E7), .clk(clk), .res(res));
    REG8BIT_HDL reg2_8 (.Q(L2_8), .Qbar(), .D(bit_in), .en(E8), .clk(clk), .res(res));
    REG8BIT_HDL reg2_9 (.Q(L2_9), .Qbar(), .D(bit_in), .en(E9), .clk(clk), .res(res));
    REG8BIT_HDL reg2_10 (.Q(L2_10), .Qbar(), .D(bit_in), .en(E10), .clk(clk), .res(res));
    REG8BIT_HDL reg2_11 (.Q(L2_11), .Qbar(), .D(bit_in), .en(E11), .clk(clk), .res(res));
    REG8BIT_HDL reg2_12 (.Q(L2_12), .Qbar(), .D(bit_in), .en(E12), .clk(clk), .res(res));
    REG8BIT_HDL reg2_13 (.Q(L2_13), .Qbar(), .D(bit_in), .en(E13), .clk(clk), .res(res));
    REG8BIT_HDL reg2_14 (.Q(L2_14), .Qbar(), .D(bit_in), .en(E14), .clk(clk), .res(res));
    REG8BIT_HDL reg2_15 (.Q(L2_15), .Qbar(), .D(bit_in), .en(E15), .clk(clk), .res(res));

    always @(*) begin
        case (READ1)
            4'b0001: L1 = L1_1;
            4'b0010: L1 = L1_2;
            4'b0011: L1 = L1_3;
            4'b0100: L1 = L1_4;
            4'b0101: L1 = L1_5;
            4'b0110: L1 = L1_6;
            4'b0111: L1 = L1_7;
            4'b1000: L1 = L1_8;
            4'b1001: L1 = L1_9;
            4'b1010: L1 = L1_10;
            4'b1011: L1 = L1_11;
            4'b1100: L1 = L1_12;
            4'b1101: L1 = L1_13;
            4'b1110: L1 = L1_14;
            4'b1111: L1 = L1_15;
            default: L1 = 8'b00000000;
            
        endcase
    end

    always @(*) begin
        case (READ2)
            4'b0001: L2 = L2_1;
            4'b0010: L2 = L2_2;
            4'b0011: L2 = L2_3;
            4'b0100: L2 = L2_4;
            4'b0101: L2 = L2_5;
            4'b0110: L2 = L2_6;
            4'b0111: L2 = L2_7;
            4'b1000: L2 = L2_8;
            4'b1001: L2 = L2_9;
            4'b1010: L2 = L2_10;
            4'b1011: L2 = L2_11;
            4'b1100: L2 = L2_12;
            4'b1101: L2 = L2_13;
            4'b1110: L2 = L2_14;
            4'b1111: L2 = L2_15;
            default: L2 = 8'b00000000;
            
        endcase
    end

    assign E1  = (WRITE == 4'b0001);
    assign E2  = (WRITE == 4'b0010);
    assign E3  = (WRITE == 4'b0011);
    assign E4  = (WRITE == 4'b0100);
    assign E5  = (WRITE == 4'b0101);
    assign E6  = (WRITE == 4'b0110);
    assign E7  = (WRITE == 4'b0111);
    assign E8  = (WRITE == 4'b1000);
    assign E9  = (WRITE == 4'b1001);
    assign E10 = (WRITE == 4'b1010);
    assign E11 = (WRITE == 4'b1011);
    assign E12 = (WRITE == 4'b1100);
    assign E13 = (WRITE == 4'b1101);
    assign E14 = (WRITE == 4'b1110);
    assign E15 = (WRITE == 4'b1111);

endmodule