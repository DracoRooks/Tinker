// 1-bit Full Adder
`timescale 1fs/1fs
module ripple_carry_adder (
    S, Cout, A, B, Cin
);
    input A, B, Cin;
    output S, Cout;

    wire t1, t2, t3;

    // Computing Sum
    xor #1 G1 (S, A, B, Cin);

    // Computing Carry
    and G2 (t1, A, B);
    and G3 (t2, B, Cin);
    and G4 (t3, Cin, A);
    or #1 G5 (Cout, t1, t2, t3);
endmodule

// 4-bit Ripple Carry Full Adder
`timescale 10fs/1fs
module adder4 (
    S, Cout, A, B, Cin
);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;

    wire C1, C2, C3;

    // Using four 1-bit Ripple Carry Full Adders
    ripple_carry_adder G1 (.S(S[0]), .Cout(C1), .A(A[0]), .B(B[0]), .Cin(Cin));
    ripple_carry_adder G2 (.S(S[1]), .Cout(C2), .A(A[1]), .B(B[1]), .Cin(C1));
    ripple_carry_adder G3 (.S(S[2]), .Cout(C3), .A(A[2]), .B(B[2]), .Cin(C2));
    ripple_carry_adder G4 (.S(S[3]), .Cout(Cout), .A(A[3]), .B(B[3]), .Cin(C3));
endmodule

`timescale 10fs/1fs
module adder16 (
    S, Cout, A, B, Cin
);
    input [15:0] A, B;
    input Cin;
    output [15:0] S;
    output Cout;

    wire C1, C2, C3;

    // Using four 4-bit Adders
    adder4 G1 (.S(S[3:0]), .Cout(C1), .A(A[3:0]), .B(B[3:0]), .Cin(Cin));
    adder4 G2 (.S(S[7:4]), .Cout(C2), .A(A[7:4]), .B(B[7:4]), .Cin(C1));
    adder4 G3 (.S(S[11:8]), .Cout(C3), .A(A[11:8]), .B(B[11:8]), .Cin(C2));
    adder4 G4 (.S(S[15:12]), .Cout(Cout), .A(A[15:12]), .B(B[15:12]), .Cin(C3));
endmodule

`timescale 10fs/1fs
module adder32 (
    S, Cout, A, B, Cin
);
    input [31:0] A, B;
    input Cin;
    output [31:0] S;
    output Cout;

    wire C;

    // Using eight 4-bit Adders
    adder16 G1 (.S(S[15:0]), .Cout(C), .A(A[15:0]), .B(B[15:0]), .Cin(Cin));
    adder16 G2 (.S(S[31:16]), .Cout(Cout), .A(A[31:16]), .B(B[31:16]), .Cin(C));
endmodule

// 4-bit Carry Lookahead Adder
module carry_lookahead_adder (
    S, Cout, A, B, Cin
);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;

    // Computing sum;
    
endmodule

