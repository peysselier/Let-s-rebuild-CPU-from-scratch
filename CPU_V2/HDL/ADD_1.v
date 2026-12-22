// Sous-circuit add_1 :

module add_1(S, led_carry, INPUT_A, INPUT_B);

    output [9:0] S;
    output led_carry;
    input [9:0] INPUT_A, INPUT_B;

    adder10bit add(.S(S), .C_out(led_carry), .A(INPUT_A), .B(INPUT_B), .C_in(1'b0));

endmodule
