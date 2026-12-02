module cla4_comb (
    input [3:0] A,
    input [3:0] B,
    input Cin,

    output [3:0] S,
    output Cout
);

    wire [3:0] P;
    wire [3:0] G;

    wire C1, C2, C3, C4;

    assign P = A ^ B;
    assign G = A & B;

    assign C1 = G[0] | (P[0] & Cin);

    assign C2 = G[1] | (P[1] & G[0]) | (P[1] & P[0] & Cin);

    assign C3 = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & Cin);

    assign C4 = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & Cin);

    assign S[0] = P[0] ^ Cin;
    assign S[1] = P[1] ^ C1;
    assign S[2] = P[2] ^ C2;
    assign S[3] = P[3] ^ C3;

    assign Cout = C4;

endmodule


module cla4_top (
    input clk,

    input [3:0] A,
    input [3:0] B,
    input Cin,

    output reg [3:0] S,
    output reg Cout
);

    reg [3:0] A_reg;
    reg [3:0] B_reg;
    reg Cin_reg;

    wire [3:0] sum_comb;
    wire carry_comb;

    always @(posedge clk) begin
        A_reg   <= A;
        B_reg   <= B;
        Cin_reg <= Cin;
    end

    cla4_comb CLA (
        .A(A_reg),
        .B(B_reg),
        .Cin(Cin_reg),
        .S(sum_comb),
        .Cout(carry_comb)
    );

    always @(posedge clk) begin
        S    <= sum_comb;
        Cout <= carry_comb;
    end

endmodule
