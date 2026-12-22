// Sous-circuit Program_Counter :

module Program_Counter(addr_out, addr, clk, rst);

    output [9:0] addr_out;
    input [9:0] addr;
    input clk, rst;

    REG10BIT reg1(.Q(addr_out), .D(addr), .en(1'b1), .clk(clk), .clr(rst));

endmodule
