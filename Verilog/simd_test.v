`include "simd.v"

module simd_tb;
    reg clk;
    reg [3:0] a4, b4;
    reg cin4;
    wire [3:0] sum4;
    wire cout4;
    reg [7:0] a8, b8;
    reg cin8;
    reg  simd_mode;
    wire [7:0] sum8;
    wire cout8;
    
    initial clk = 1'b0;
    always #5 clk = ~clk;

    cla4 CLA4_DUT (
        .clk      (clk),
        .a_in     (a4),
        .b_in     (b4),
        .cin_in   (cin4),
        .sum_out  (sum4),
        .cout_out (cout4)
    );

    simd SIMD_DUT (
        .clk          (clk),
        .a_in         (a8),
        .b_in         (b8),
        .cin_in       (cin8),
        .simd_mode_in (simd_mode),
        .sum_out      (sum8),
        .cout_out     (cout8)
    );

    initial begin
        $dumpfile("simd_waves.vcd");
        $dumpvars(0, simd_tb);

        a4 = 4'b0000; b4 = 4'b0000; cin4 = 1'b0;
        a8 = 8'h00;   b8 = 8'h00;   cin8 = 1'b0; simd_mode = 1'b0;
        repeat (2) @(posedge clk);

        // Part 1 - SIMD_MODE = 0
        simd_mode = 1'b0;
        a8 = 8'b0000_0000; b8 = 8'b0000_0000; cin8 = 1'b0;
        repeat (2) @(posedge clk);

        // Worst-case full Propagate (1111_1111 + 0000_0000 + 1 = 1_0000_0000)
        @(negedge clk);
        a8 = 8'b1111_1111; b8 = 8'b0000_0000; cin8 = 1'b1;
        repeat (2) @(posedge clk);

        // Test 2 (0000_1010 + 0000_0110 + 0 = 0_0001_0000)
        @(negedge clk);
        a8 = 8'b0000_1010; b8 = 8'b0000_0110; cin8 = 1'b0;
        repeat (2) @(posedge clk);

        // Test 3 (0101_0101 + 0010_0010 + 0 = 0_0111_0111)
        @(negedge clk);
        a8 = 8'b0101_0101; b8 = 8'b0010_0010; cin8 = 1'b0;
        repeat (2) @(posedge clk);

        // Part 2 SIMD_MODE = 1
        @(negedge clk);
        simd_mode = 1'b1;
        a8 = 8'b0000_0000; b8 = 8'b0000_0000; cin8 = 1'b0;
        repeat (2) @(posedge clk);

        // Test 1: Lower = 1111 + 0000 + 1 = 0000 (cout_low=1) | Upper = 0000 + 0000 + 0 = 0000 (cout_high=0)
        @(negedge clk);
        a8 = 8'b0000_1111; b8 = 8'b0000_0000; cin8 = 1'b1;
        repeat (2) @(posedge clk);

        // Test 2: Lower = 1010 + 0110 + 0 = 0000 (cout_low=1, blocked) | Upper = 0101 + 0010 + 0 = 0111 (cout_high=0)
        @(negedge clk);
        a8 = 8'b0101_1010; b8 = 8'b0010_0110; cin8 = 1'b0;
        repeat (2) @(posedge clk);

        // Test 3: Lower = 1100 + 0100 + 0 = 0000 (cout_low=1, blocked) | Upper = 1111 + 0001 + 0 = 0000 (cout_high=1)
        @(negedge clk);
        a8 = 8'b1111_1100; b8 = 8'b0001_0100; cin8 = 1'b0;
        repeat (2) @(posedge clk);
        $finish;
    end

endmodule
