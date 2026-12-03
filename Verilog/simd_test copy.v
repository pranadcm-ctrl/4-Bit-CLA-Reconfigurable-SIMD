`timescale 1ns / 1ps
`include "simd.v"

module tb;
    reg        clk;
    reg  [3:0] a4, b4;
    reg        cin4;
    wire [3:0] sum4;
    wire       cout4;
    reg  [7:0] a8, b8;
    reg        cin8;
    reg        simd_mode;
    wire [7:0] sum8;
    wire       cout8;
    
    initial clk = 1'b0;
    always #5 clk = ~clk;

    cla4 U_CLA4 (
        .clk      (clk),
        .a_in     (a4),
        .b_in     (b4),
        .cin_in   (cin4),
        .sum_out  (sum4),
        .cout_out (cout4)
    );

    simd U_SIMD8 (
        .clk          (clk),
        .a_in         (a8),
        .b_in         (b8),
        .cin_in       (cin8),
        .simd_mode_in (simd_mode),
        .sum_out      (sum8),
        .cout_out     (cout8)
    );

    initial begin
        $dumpfile("simd_cla_waves.vcd");
        $dumpvars(0, tb);

        a4 = 4'b0000; b4 = 4'b0000; cin4 = 1'b0;
        a8 = 8'h00;   b8 = 8'h00;   cin8 = 1'b0; simd_mode = 1'b0;
        repeat (2) @(posedge clk);

        // Worst-case full Propagate (1111 + 0000 + 1 = 1_0000)
        @(negedge clk);
        a4 = 4'b1111; b4 = 4'b0000; cin4 = 1'b1;
        repeat (2) @(posedge clk); #1;
      
        // Generate + Propagate (1010 + 0110 + 0 = 1_0000)
        @(negedge clk);
        a4 = 4'b1010; b4 = 4'b0110; cin4 = 1'b0;
        repeat (2) @(posedge clk); #1;
        
        // part2
        // Worst Case Carry Chain 
        @(negedge clk);
        simd_mode = 1'b0; a8 = 8'hFF; b8 = 8'h00; cin8 = 1'b1;
        repeat (2) @(posedge clk); #1;

        // 
        @(negedge clk);
        simd_mode = 1'b0; a8 = 8'h3A; b8 = 8'h27; cin8 = 1'b0;
        repeat (2) @(posedge clk); #1;

       // Dual 4bit Mode Carry
        @(negedge clk);
        simd_mode = 1'b1; a8 = 8'h3F; b8 = 8'h21; cin8 = 1'b0;
        repeat (2) @(posedge clk); #1;

        // Dual 4bit Mode
        @(negedge clk);
        simd_mode = 1'b1; a8 = 8'h9A; b8 = 8'h87; cin8 = 1'b1;
        repeat (2) @(posedge clk); #1;

        // changing to 8bit mode
        @(negedge clk);
        simd_mode = 1'b0; a8 = 8'h0F; b8 = 8'h01; cin8 = 1'b0;
        repeat (2) @(posedge clk); #1; 

        @(negedge clk);
        simd_mode = 1'b1;
        repeat (2) @(posedge clk); #1;
        repeat (2) @(posedge clk);
        $finish;
    end

endmodule
