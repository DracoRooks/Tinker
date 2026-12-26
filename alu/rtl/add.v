// 1-bit Full Adder
module ripple_carry_adder (
    S, Cout, A, B, Cin
);
    input A, B, Cin;
    output S, Cout;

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
module adder4 (
    S, Cout, A, B, Cin
);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;

    wire C1, C2, C3;

    // Using four 1-bit Ripple Carry Full Adders
    ripple_carry_adder G1 (S[0], C1, A[0], B[0], Cin);
    ripple_carry_adder G2 (S[1], C2, A[1], B[1], C1);
    ripple_carry_adder G3 (S[2], C3, A[2], B[2], C2);
    ripple_carry_adder G4 (S[3], Cout, A[3], B[3], C3);
endmodule

module adder16 (
    S, Cout, A, B, Cin
);
    input [15:0] A, B;
    input Cin;
    output [15:0] S;
    output Cout;

    wire C1, C2, C3;

    // Using four 4-bit Adders
    adder4 G1 (S[3:0], C1, A[3:0], B[3:0], Cin);
    adder4 G2 (S[7:4], C2, A[7:4], B[7:4], C1);
    adder4 G3 (S[11:8], C3, A[11:8], B[11:8], C2);
    adder4 G4 (S[15:12], Cout, A[15:12], B[15:12], C3);
endmodule

module adder32 (
    S, Cout, A, B, Cin
);
    input [31:0] A, B;
    input Cin;
    output [31:0] S;
    output Cout;

    wire C;

    // Using eight 4-bit Adders
    adder16 G1 (S[15:0], C, A[15:0], B[15:0], Cin);
    adder16 G2 (S[31:16], Cout, A[31:16], B[31:16], C);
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

