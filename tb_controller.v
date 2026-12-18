// Self-checking testbench: 16 rows from practice-data.csv + 2 extra cases.
`timescale 1ns/1ps
module tb_controller;
    reg clk = 0, reset, enable, input_a, input_b;
    wire out;
    integer errors = 0, i;
    reg [5:0] vec [0:15];   // {reset,enable,a,b,expected} packed as 5 bits in [4:0]

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .out(out));
    always #5 clk = ~clk;

    task check(input [8*24-1:0] name, input exp);
        begin
            @(posedge clk); #1;
            if (out === exp) $display("PASS %0s: reset=%b en=%b a=%b b=%b out=%b (exp %b)", name, reset, enable, input_a, input_b, out, exp);
            else begin errors = errors + 1;
                 $display("FAIL %0s: reset=%b en=%b a=%b b=%b out=%b (exp %b)", name, reset, enable, input_a, input_b, out, exp); end
        end
    endtask

    initial begin
        $dumpfile("controller.vcd"); $dumpvars(0, tb_controller);
        // practice-data.csv rows T01..T16: {reset,enable,a,b,expected}
        vec[0]=5'b00000; vec[1]=5'b00010; vec[2]=5'b00100; vec[3]=5'b00110;
        vec[4]=5'b01000; vec[5]=5'b01010; vec[6]=5'b01100; vec[7]=5'b01111;
        vec[8]=5'b10000; vec[9]=5'b10010; vec[10]=5'b10100; vec[11]=5'b10110;
        vec[12]=5'b11000; vec[13]=5'b11010; vec[14]=5'b11100; vec[15]=5'b11110;
        for (i = 0; i < 16; i = i + 1) begin
            {reset,enable,input_a,input_b} = vec[i][4:1];
            check("practice row", vec[i][0]);
        end
        // Extra test: missing input (unknown) must not be silently treated as 0 or 1
        reset=0; enable=1; input_a=1; input_b=1'bx;
        check("missing input_b (x)", 1'bx);
        // Extra test: reset overrides after output was 1
        reset=0; enable=1; input_a=1; input_b=1; @(posedge clk);
        reset=1;
        check("reset priority", 1'b0);
        if (errors == 0) $display("ALL TESTS PASSED"); else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
