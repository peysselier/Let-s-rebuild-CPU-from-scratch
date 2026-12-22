// Circuit main :


module CPU_V2(PC_out, instruction, ALU_out, cond, led_carry_ALU, led_carry_SUB, led_carry_add_1,
              clk_50, load, rst);

    output [9:0] PC_out;
    output [15:0] instruction;
    output [7:0] ALU_out;
    output cond;
    output led_carry_ALU, led_carry_SUB, led_carry_add_1;
    input clk_50, load, rst;

    // horloge
    wire clock, clk, hlt;

    // instruction
    wire [3:0] I3t0I, I7t4I, I11t8I, I15t12I;
    wire [7:0] I7t0I;
    wire [9:0] I9t0I;
    wire [1:0] I11t10I;

    // signaux de la ROM
    wire [5:0] set;
    wire [1:0] dest, data, PC;
    wire en, alu, LDSR, push, pop, R_W;

    // chemin de donnees
    wire [3:0] W;
    wire [7:0] Data, L1, LEC2, LDSR_out, INPUT_B, data_out;
    wire carry_ALU;
    wire [9:0] PC_plus_1, stack_out, PC_in;

    assign I3t0I   = instruction[3:0];
    assign I7t4I   = instruction[7:4];
    assign I11t8I  = instruction[11:8];
    assign I15t12I = instruction[15:12];
    assign I7t0I   = instruction[7:0];
    assign I9t0I   = instruction[9:0];
    assign I11t10I = instruction[11:10];

    // ---------------- horloge ----------------
    diviseur_horloge div(.clk_out(clock), .clk_in(clk_50));

    // clk = Clock & hlt (HLT met hlt a 0 et arrete l'horloge)
    and gate0(clk, clock, hlt);

    // ---------------- program counter ----------------
    // PC + 1 (constante 1 sur 10 bits)
    add_1 add(.S(PC_plus_1), .led_carry(led_carry_add_1), .INPUT_A(10'd1), .INPUT_B(PC_out));

    call_stack stack(.addr_out(stack_out), .addr_in(PC_plus_1), .clk(clk), .en(en),
                     .push(push), .pop(pop), .rst(rst));

    // PC = 00 : PC + 1 / 01 : I9t0I (JMP, BRH, CAL) / 10 : call_stack (RET) / 11 : 0
    MUX #(.SEL(2), .WIDTH(10)) mux_PC(.out(PC_in), .in({10'd0, stack_out, I9t0I, PC_plus_1}), .sel(PC));

    Program_Counter pc(.addr_out(PC_out), .addr(PC_in), .clk(clk), .rst(rst));

    // ---------------- memoire d'instruction ----------------
    inst_memory inst(.output_code(instruction), .addr(PC_out), .load(load), .reset(rst));

    // ---------------- ROM ----------------
    ROM_1 rom(.settings(set), .en(en), .dest_MUX(dest), .data_MUX(data), .alu_MUX(alu),
              .LDSR(LDSR), .PC(PC), .push(push), .pop(pop), .write(R_W), .HLT(hlt),
              .op_code(I15t12I), .cond(cond));

    // ---------------- registres CPU ----------------
    // registre ecrit : 00 : I3t0I / 01 : I11t8I / 10 : I7t4I / 11 : 0
    MUX #(.SEL(2), .WIDTH(4)) mux_dest(.out(W), .in({4'd0, I7t4I, I11t8I, I3t0I}), .sel(dest));

    // donnee ecrite : 00 : ALU_out / 01 : I7t0I / 10 : data_out / 11 : 0
    MUX #(.SEL(2), .WIDTH(8)) mux_data(.out(Data), .in({8'd0, data_out, I7t0I, ALU_out}), .sel(data));

    reg_file regs(.L1(L1), .L2(LEC2), .Data(Data), .R1(I11t8I), .R2(I7t4I), .W(W),
                  .en(en), .clk(clk), .reset(rst));

    // ---------------- ALU ----------------
    // LDSR = 0 : I7t0I / 1 : {0000, I3t0I} (offset de LOD et STR)
    MUX #(.SEL(1), .WIDTH(8)) mux_LDSR(.out(LDSR_out), .in({{4'd0, I3t0I}, I7t0I}), .sel(LDSR));

    // alu = 0 : LEC2 / 1 : sortie de mux_LDSR
    MUX #(.SEL(1), .WIDTH(8)) mux_alu(.out(INPUT_B), .in({LDSR_out, LEC2}), .sel(alu));

    ALU_maison ALU(.OUTPUT_ALU(ALU_out), .carry_ALU(carry_ALU), .led_carry_ALU(led_carry_ALU),
                   .led_carry_SUB(led_carry_SUB), .INPUT_A(L1), .INPUT_B(INPUT_B), .opp(set));

    flags_ALU flags(.COND(cond), .OUTPUT_ALU(ALU_out), .carry_ALU(carry_ALU), .param(I11t10I),
                    .clk(clk), .rst(rst));

    // ---------------- memoire de donnees ----------------
    data_memory ram(.value(data_out), .addr(ALU_out), .data(LEC2), .R_W(R_W), .en(en),
                    .clk(clk), .reset(rst));

endmodule
