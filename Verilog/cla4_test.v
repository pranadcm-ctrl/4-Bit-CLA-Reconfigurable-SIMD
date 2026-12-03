`include "cla4.v"

module cla_tb();
    reg clk;
    reg [3:0] a4, b4;
    reg cin4;
    wire [3:0] sum4;
    wire cout4;
    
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

    initial begin
        $dumpfile("cla4_waves.vcd");
        $dumpvars(0, cla_tb);

        a4 = 4'b0000; b4 = 4'b0000; cin4 = 1'b0;
        repeat (2) @(posedge clk);
        // Worst-case full Propagate (1111 + 0000 + 1 = 1_0000)
        @(negedge clk);
        a4 = 4'b1111; b4 = 4'b0000; cin4 = 1'b1;
        repeat (2) @(posedge clk);
      
        // Test 2 (1010 + 0110 + 0 = 1_0000)
        @(negedge clk);
        a4 = 4'b1010; b4 = 4'b0110; cin4 = 1'b0;
        repeat (2) @(posedge clk);

        // Test 3 (0101 + 0010 + 0 = 0_0111)
        @(negedge clk);
        a4 = 4'b0101; b4 = 4'b0010; cin4 = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        $finish;
    end
endmodule
