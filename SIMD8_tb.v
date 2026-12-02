`timescale 1ns/1ps

module SIMD8_tb;

    reg [7:0] A, B;
    reg Cin;
    reg SIMD_MODE;

    wire [7:0] S;
    wire Cout0, Cout1;

    SIMD8 DUT (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SIMD_MODE(SIMD_MODE),
        .S(S),
        .Cout0(Cout0),
        .Cout1(Cout1)
    );

    initial begin
        $dumpfile("SIMD8.vcd");
        $dumpvars(0, SIMD8_tb);
    end

    initial begin

        A = 0;
        B = 0;
        Cin = 0;
        SIMD_MODE = 0;

        #10;

        SIMD_MODE = 0;
        A = 8'h0F;
        B = 8'h01;
        Cin = 0;
        #10;
        SIMD_MODE = 1;
        #10;

        SIMD_MODE = 0;
        A = 8'hFF;
        B = 8'h00;
        Cin = 1;
        #10;
        SIMD_MODE = 1;
        #10;

        SIMD_MODE = 0;
        A = 8'h55;
        B = 8'hAA;
        Cin = 0;
        #10;
        SIMD_MODE = 1;
        #10;

        SIMD_MODE = 0;
        A = 8'h7F;
        B = 8'h01;
        Cin = 0;
        #10;
        SIMD_MODE = 1;
        #10;

        A = 8'hFF;
        B = 8'hFF;
        Cin = 0;
        SIMD_MODE = 1;
        #10;
        SIMD_MODE = 0;
        #10;

        $finish;
    end

endmodule
