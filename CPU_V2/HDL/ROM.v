module ROM(en, settings, dest_MUX, data_MUX, ALU_MUX, PC_MUX, HLT, op_code);
    output en, dest_MUX, data_MUX, ALU_MUX, PC_MUX, HLT;
    output [5:0] settings;
    input [3:0] op_code;
    wire destmux, fil_en;

    nand gate1(HLT, op_code[0], ~op_code[1], ~op_code[2], ~op_code[3]);
    and gate2(PC_MUX, ~op_code[0], op_code[1], ~op_code[2], op_code[3]);
    and gate3(ALU_MUX, op_code[0], ~op_code[1], ~op_code[2], op_code[3]);
    and gate4(data_MUX, ~op_code[0], ~op_code[1], ~op_code[2], op_code[3]);
    and gate5(destmux, op_code[0], op_code[1], op_code[2], ~op_code[3]);

    always @(*) begin
        case (op_code)
            4'd0: settings = 6'b000001; fil_en = 1'b0;
            4'd2: settings = 6'b000000; fil_en = 1'b1;
            4'd3: settings = 6'b011000; fil_en = 1'b1;
            4'd4: settings = 6'b000110; fil_en = 1'b1;
            4'd5: settings = 6'b110110; fil_en = 1'b1;
            4'd6: settings = 6'b010100; fil_en = 1'b1;
            4'd7: settings = 6'b000001; fil_en = 1'b1;
            4'd9: settings = 6'b000000; fil_en = 1'b1;
            4'd10: settings = 6'b000000; fil_en = 1'b0;
            default: settings = 6'b000000; fil_en = 1'b0;
        endcase
    end

    or gate6(en, fil_en, data_MUX);
    or gate7(dest_MUX, destmux, data_MUX, ALU_MUX);

endmodule
