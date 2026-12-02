module SIMD8 (
    input [7:0] A,
    input [7:0] B,
    input Cin,
    input SIMD_MODE,

    output [7:0] S,
    output Cout0,
    output Cout1
);

    wire Cin0;
    wire Cin1;

    wire [3:0] S0;
    wire [3:0] S1;

    assign Cin0 = Cin;
    assign Cin1 = (SIMD_MODE == 1'b0) ? Cout0 : 1'b0;

    cla4_comb CLA0 (
        .A(A[3:0]),
        .B(B[3:0]),
        .Cin(Cin0),
        .S(S0),
        .Cout(Cout0)
    );

    cla4_comb CLA1 (
        .A(A[7:4]),
        .B(B[7:4]),
        .Cin(Cin1),
        .S(S1),
        .Cout(Cout1)
    );

    assign S = {S1, S0};

endmodule
