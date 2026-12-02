`timescale 1ns/1ps

module cla4_tb;

    reg clk;
    reg [3:0] A, B;
    reg Cin;

    wire [3:0] S;
    wire Cout;

    cla4_top DUT (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("CLA4.vcd");
        $dumpvars(0, cla4_tb);
    end

    initial begin

        A = 0;
        B = 0;
        Cin = 0;

        @(negedge clk);
        A = 4'b0000; B = 4'b0000; Cin = 0;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b0011; B = 4'b0010; Cin = 0;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b1111; B = 4'b0001; Cin = 0;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b0111; B = 4'b0001; Cin = 0;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b1111; B = 4'b0000; Cin = 1;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b1010; B = 4'b0101; Cin = 1;
        @(posedge clk);
        @(posedge clk);
        #1;

        @(negedge clk);
        A = 4'b1111; B = 4'b1111; Cin = 1;
        @(posedge clk);
        @(posedge clk);
        #1;

        #10;
        $finish;

    end

endmodule