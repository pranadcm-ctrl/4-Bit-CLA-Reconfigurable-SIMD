`include "cla4.v"

module simd (
    input wire clk,
    input wire [7:0] a_in,
    input wire [7:0] b_in,
    input wire cin_in,
    input wire simd_mode_in, 
    output reg [7:0] sum_out,
    output reg cout_out
);
    reg [7:0] a_reg, b_reg;
    reg cin_reg, mode_reg;
    wire c4_cla0;
    wire cin_cla1;
    wire [7:0] sum_comb;
    wire cout_comb;

    always @(posedge clk) begin
        a_reg <= a_in;
        b_reg <= b_in;
        cin_reg <= cin_in;
        mode_reg <= simd_mode_in;
    end

    assign cin_cla1 = (~mode_reg) & c4_cla0; // MUX

    cla4_core CLA0 (
        .A (a_reg[3:0]),
        .B (b_reg[3:0]),
        .Cin (cin_reg),
        .Sum (sum_comb[3:0]),
        .Cout (c4_cla0)
    );

    cla4_core CLA1 (
        .A (a_reg[7:4]),
        .B (b_reg[7:4]),
        .Cin (cin_cla1),
        .Sum (sum_comb[7:4]),
        .Cout (cout_comb)
    );
    always @(posedge clk) begin
        sum_out <= sum_comb;
        cout_out <= cout_comb;
    end
    
endmodule
