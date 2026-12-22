// Multiplexer :
module MUX #(parameter SEL = 1, parameter WIDTH = 1) (out, in, sel);
    output [WIDTH-1:0] out;
    input [WIDTH*(1<<SEL)-1:0] in;
    input [SEL-1:0] sel;

    assign out = in[sel*WIDTH +: WIDTH];

endmodule

// Decoder :
module DECODER #(parameter SEL = 1) (out, sel, en);
    output [(1<<SEL)-1:0] out;
    input [SEL-1:0] sel;
    input en;

    genvar k;
    generate
        for (k = 0; k < (1<<SEL); k = k + 1) begin : sortie
            assign out[k] = en & (sel == k);
        end
    endgenerate

endmodule

// Demultiplexer :
module DEMUX #(parameter SEL = 1, parameter WIDTH = 1) (out, in, sel);
    output [WIDTH*(1<<SEL)-1:0] out;
    input [WIDTH-1:0] in;
    input [SEL-1:0] sel;

    genvar k;
    generate
        for (k = 0; k < (1<<SEL); k = k + 1) begin : sortie
            assign out[k*WIDTH +: WIDTH] = (sel == k) ? in : {WIDTH{1'b0}};
        end
    endgenerate

endmodule
