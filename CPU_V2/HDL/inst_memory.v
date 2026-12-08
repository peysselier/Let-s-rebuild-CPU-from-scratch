module inst_memory(output_code, addr, res, load);
    output [15:0] output_code;
    input [9:0] addr;
    reg [15:0] mem [0:1023];

    initial begin
        $readmemb("inst_mem.txt", mem);
    end

    assign output_code = mem[addr];

endmodule