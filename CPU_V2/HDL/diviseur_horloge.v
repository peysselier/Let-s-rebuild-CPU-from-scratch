// Diviseur d'horloge :

module diviseur_horloge #(parameter DIV = 25_000_000) (clk_out, clk_in);

    output reg clk_out;
    input clk_in;

    reg [31:0] compteur;

    initial begin
        compteur = 0;
        clk_out = 1'b0;
    end

    always @(posedge clk_in) begin
        if (compteur == DIV - 1) begin
            compteur <= 0;
            clk_out <= ~clk_out;
        end
        else
            compteur <= compteur + 1;
    end

endmodule
