// Sous-circuit inst_memory : 64 registres de 16 bits.

module inst_memory(output_code, addr, load, reset);

    output [15:0] output_code;
    input [9:0] addr;
    input load, reset;

    reg [15:0] DIP [0:63];       
    wire [16*64-1:0] S;

    integer i;
    initial begin
        for (i = 0; i < 64; i = i + 1)
            DIP[i] = 16'b0;
        $readmemb("programme.txt", DIP);
    end

    REG16BIT reg0  (.Q(S[0*16 +: 16]),  .D(DIP[0]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg1  (.Q(S[1*16 +: 16]),  .D(DIP[1]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg2  (.Q(S[2*16 +: 16]),  .D(DIP[2]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg3  (.Q(S[3*16 +: 16]),  .D(DIP[3]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg4  (.Q(S[4*16 +: 16]),  .D(DIP[4]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg5  (.Q(S[5*16 +: 16]),  .D(DIP[5]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg6  (.Q(S[6*16 +: 16]),  .D(DIP[6]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg7  (.Q(S[7*16 +: 16]),  .D(DIP[7]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg8  (.Q(S[8*16 +: 16]),  .D(DIP[8]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg9  (.Q(S[9*16 +: 16]),  .D(DIP[9]),  .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg10 (.Q(S[10*16 +: 16]), .D(DIP[10]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg11 (.Q(S[11*16 +: 16]), .D(DIP[11]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg12 (.Q(S[12*16 +: 16]), .D(DIP[12]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg13 (.Q(S[13*16 +: 16]), .D(DIP[13]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg14 (.Q(S[14*16 +: 16]), .D(DIP[14]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg15 (.Q(S[15*16 +: 16]), .D(DIP[15]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg16 (.Q(S[16*16 +: 16]), .D(DIP[16]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg17 (.Q(S[17*16 +: 16]), .D(DIP[17]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg18 (.Q(S[18*16 +: 16]), .D(DIP[18]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg19 (.Q(S[19*16 +: 16]), .D(DIP[19]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg20 (.Q(S[20*16 +: 16]), .D(DIP[20]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg21 (.Q(S[21*16 +: 16]), .D(DIP[21]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg22 (.Q(S[22*16 +: 16]), .D(DIP[22]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg23 (.Q(S[23*16 +: 16]), .D(DIP[23]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg24 (.Q(S[24*16 +: 16]), .D(DIP[24]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg25 (.Q(S[25*16 +: 16]), .D(DIP[25]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg26 (.Q(S[26*16 +: 16]), .D(DIP[26]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg27 (.Q(S[27*16 +: 16]), .D(DIP[27]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg28 (.Q(S[28*16 +: 16]), .D(DIP[28]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg29 (.Q(S[29*16 +: 16]), .D(DIP[29]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg30 (.Q(S[30*16 +: 16]), .D(DIP[30]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg31 (.Q(S[31*16 +: 16]), .D(DIP[31]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg32 (.Q(S[32*16 +: 16]), .D(DIP[32]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg33 (.Q(S[33*16 +: 16]), .D(DIP[33]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg34 (.Q(S[34*16 +: 16]), .D(DIP[34]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg35 (.Q(S[35*16 +: 16]), .D(DIP[35]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg36 (.Q(S[36*16 +: 16]), .D(DIP[36]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg37 (.Q(S[37*16 +: 16]), .D(DIP[37]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg38 (.Q(S[38*16 +: 16]), .D(DIP[38]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg39 (.Q(S[39*16 +: 16]), .D(DIP[39]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg40 (.Q(S[40*16 +: 16]), .D(DIP[40]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg41 (.Q(S[41*16 +: 16]), .D(DIP[41]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg42 (.Q(S[42*16 +: 16]), .D(DIP[42]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg43 (.Q(S[43*16 +: 16]), .D(DIP[43]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg44 (.Q(S[44*16 +: 16]), .D(DIP[44]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg45 (.Q(S[45*16 +: 16]), .D(DIP[45]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg46 (.Q(S[46*16 +: 16]), .D(DIP[46]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg47 (.Q(S[47*16 +: 16]), .D(DIP[47]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg48 (.Q(S[48*16 +: 16]), .D(DIP[48]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg49 (.Q(S[49*16 +: 16]), .D(DIP[49]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg50 (.Q(S[50*16 +: 16]), .D(DIP[50]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg51 (.Q(S[51*16 +: 16]), .D(DIP[51]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg52 (.Q(S[52*16 +: 16]), .D(DIP[52]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg53 (.Q(S[53*16 +: 16]), .D(DIP[53]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg54 (.Q(S[54*16 +: 16]), .D(DIP[54]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg55 (.Q(S[55*16 +: 16]), .D(DIP[55]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg56 (.Q(S[56*16 +: 16]), .D(DIP[56]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg57 (.Q(S[57*16 +: 16]), .D(DIP[57]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg58 (.Q(S[58*16 +: 16]), .D(DIP[58]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg59 (.Q(S[59*16 +: 16]), .D(DIP[59]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg60 (.Q(S[60*16 +: 16]), .D(DIP[60]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg61 (.Q(S[61*16 +: 16]), .D(DIP[61]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg62 (.Q(S[62*16 +: 16]), .D(DIP[62]), .en(1'b1), .clk(load), .clr(reset));
    REG16BIT reg63 (.Q(S[63*16 +: 16]), .D(DIP[63]), .en(1'b1), .clk(load), .clr(reset));

    MUX #(.SEL(6), .WIDTH(16)) mux(.out(output_code), .in(S), .sel(addr[5:0]));

endmodule
