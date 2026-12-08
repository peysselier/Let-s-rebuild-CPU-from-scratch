module PROGRAM_COUNTER(addr_out, addr_in, res, load);
    output [9:0] addr_out;
    input [9:0] addr_in;
    input res, load;

    REG10BIT_HDL reg1(.Q(addr_out), .Qbar(), .D(addr_in), .clk(clk), .res(res));

endmodule