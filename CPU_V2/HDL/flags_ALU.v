// Sous-circuit flags_ALU : memorise zero et carry du dernier resultat de
// l'ALU (bascules D sur front descendant) et donne COND selon param :
//   param = 00 : zero
//   param = 01 : not zero
//   param = 10 : carry
//   param = 11 : not carry

module flags_ALU(COND, OUTPUT_ALU, carry_ALU, param, clk, rst);

    output COND;
    input [7:0] OUTPUT_ALU;
    input [1:0] param;
    input carry_ALU, clk, rst;

    wire [7:0] notALU;
    wire D_zero, zero, zero_bar, carry, carry_bar;
    wire not_zero, not_carry;

    not gate0(notALU[0], OUTPUT_ALU[0]);
    not gate1(notALU[1], OUTPUT_ALU[1]);
    not gate2(notALU[2], OUTPUT_ALU[2]);
    not gate3(notALU[3], OUTPUT_ALU[3]);
    not gate4(notALU[4], OUTPUT_ALU[4]);
    not gate5(notALU[5], OUTPUT_ALU[5]);
    not gate6(notALU[6], OUTPUT_ALU[6]);
    not gate7(notALU[7], OUTPUT_ALU[7]);
    and gate8(D_zero, notALU[0], notALU[1], notALU[2], notALU[3],
                      notALU[4], notALU[5], notALU[6], notALU[7]);

    D_FLIPFLOP_FALLING ff_zero (.Q(zero),  .Qbar(zero_bar),  .res(rst), .D(D_zero),    .C(clk));
    D_FLIPFLOP_FALLING ff_carry(.Q(carry), .Qbar(carry_bar), .res(rst), .D(carry_ALU), .C(clk));

    not gate9 (not_zero, zero);
    not gate10(not_carry, carry);

    MUX #(.SEL(2), .WIDTH(1)) mux(.out(COND), .in({not_carry, carry, not_zero, zero}), .sel(param));

endmodule
