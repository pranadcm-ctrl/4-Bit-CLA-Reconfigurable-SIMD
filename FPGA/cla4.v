
module cla4_core (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire Cin,
    output wire [3:0] Sum,
    output wire Cout
);
    wire [3:0] P = A ^ B;
    wire [3:0] G = A & B;
    wire [4:1] C;

    assign C[1] = G[0] | (P[0] & Cin);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & Cin);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & Cin);
    assign C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & Cin);

    assign Sum  = P ^ {C[3:1], Cin};
    assign Cout = C[4];
endmodule

module cla4 (
    input wire clk,
    input wire [3:0] a_in,
    input wire [3:0] b_in,
    input wire cin_in,
    output reg [3:0] led_sum_out,
    output reg led_cout_out
);
    reg [3:0] a_reg, b_reg;
    reg cin_reg;
    wire [3:0] sum_comb;
    wire cout_comb;

    always @(posedge clk) begin
        a_reg <= a_in;
        b_reg <= b_in;
        cin_reg <= cin_in;
    end

    cla4_core CLA4_DUT (
        .A(a_reg),
        .B(b_reg),
        .Cin(cin_reg),
        .Sum(sum_comb),
        .Cout(cout_comb)
    );
    always @(posedge clk) begin
        led_sum_out <= sum_comb;
        led_cout_out <= cout_comb;
    end
    
        
endmodule
