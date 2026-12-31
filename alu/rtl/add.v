// 1-bit Full Adder
`timescale 1fs/1fs
module _ripple_carry_adder (
    input A, B, Cin,
    output S, Cout
);
    wire t1, t2, t3;

    // Computing Sum
    xor G1 (S, A, B, Cin);

    // Computing Carry
    and G2 (t1, A, B);
    and G3 (t2, B, Cin);
    and G4 (t3, Cin, A);
    or G5 (Cout, t1, t2, t3);
endmodule

// 4-bit Ripple Carry Full Adder
`timescale 10fs/1fs
module _adder4 (
    input [3:0] A, B,
    input Cin,
    output [3:0] S,
    output Cout
);
    wire C1, C2, C3;

    // Using four 1-bit Ripple Carry Full Adders
    _ripple_carry_adder G1 (.S(S[0]), .Cout(C1), .A(A[0]), .B(B[0]), .Cin(Cin));
    _ripple_carry_adder G2 (.S(S[1]), .Cout(C2), .A(A[1]), .B(B[1]), .Cin(C1));
    _ripple_carry_adder G3 (.S(S[2]), .Cout(C3), .A(A[2]), .B(B[2]), .Cin(C2));
    _ripple_carry_adder G4 (.S(S[3]), .Cout(Cout), .A(A[3]), .B(B[3]), .Cin(C3));
endmodule

`timescale 10fs/1fs
module _adder16 (
    input [15:0] A, B,
    input Cin,
    output [15:0] S,
    output Cout
);
    wire C1, C2, C3;

    // Using four 4-bit Adders
    _adder4 G1 (.S(S[3:0]), .Cout(C1), .A(A[3:0]), .B(B[3:0]), .Cin(Cin));
    _adder4 G2 (.S(S[7:4]), .Cout(C2), .A(A[7:4]), .B(B[7:4]), .Cin(C1));
    _adder4 G3 (.S(S[11:8]), .Cout(C3), .A(A[11:8]), .B(B[11:8]), .Cin(C2));
    _adder4 G4 (.S(S[15:12]), .Cout(Cout), .A(A[15:12]), .B(B[15:12]), .Cin(C3));
endmodule

`timescale 10fs/1fs
module _adder32 (
    input [31:0] A, B,
    input Cin,
    output [31:0] S,
    output Cout
);
    wire C;

    // Using eight 4-bit Adders
    _adder16 G1 (.S(S[15:0]), .Cout(C), .A(A[15:0]), .B(B[15:0]), .Cin(Cin));
    _adder16 G2 (.S(S[31:16]), .Cout(Cout), .A(A[31:16]), .B(B[31:16]), .Cin(C));
endmodule

// 4-bit Carry Lookahead Adder
module _carry_lookahead_adder (
    input [3:0] A, B,
    input Cin,
    output [3:0] S,
    output Cout
);
    // Comuting Carry Generate signals
    wire g0, g1, g2, g3;
    and G0 (g0, A[0], B[0]);
    and G1 (g1, A[1], B[1]);
    and G2 (g2, A[2], B[2]);
    and G3 (g3, A[3], B[3]);

    // Comuting Carry Propagate signals
    wire p0, p1, p2, p3;
    xor P0 (p0, A[0], B[0]);
    xor P1 (p1, A[1], B[1]);
    xor P2 (p2, A[2], B[2]);
    xor P3 (p3, A[3], B[3]);

    // Computing Carries
    wire c1, c2, c3;
    assign c1 = g0 | (p0 & Cin);
    assign c2 = g1 | (p1 & g0) | (p1 & p0 & Cin);
    assign c3 = g2 | (p2 & g1) | (p2 & p1 & g0) | (p2 & p1 & p0 & Cin);
    assign Cout = g3 | (p3 & g2) | (p3 & p2 & g1) | (p3 & p2 & p1 & g0) | (p3 & p2 & p1 & p0 & Cin);

    // Computing sum;
    xor S0 (S[0], p0, Cin);
    xor S1 (S[1], p1, c1);
    xor S2 (S[2], p2, c2);
    xor S3 (S[3], p3, c3);
    
endmodule

module _lcu_16 (
    input [15:0] A, B,
    input Cin,
    output [15:0] S,
    output Cout
);
    wire c1, c2, c3;
    _carry_lookahead_adder G0 (.A(A[3:0]), .B(B[3:0]), .Cin(Cin), .S(S[3:0]), .Cout(c1));
    _carry_lookahead_adder G1 (.A(A[7:4]), .B(B[7:4]), .Cin(c1), .S(S[7:4]), .Cout(c2));
    _carry_lookahead_adder G2 (.A(A[11:8]), .B(B[11:8]), .Cin(c2), .S(S[11:8]), .Cout(c3));
    _carry_lookahead_adder G3 (.A(A[15:12]), .B(B[15:12]), .Cin(c3), .S(S[15:12]), .Cout(Cout));
endmodule
