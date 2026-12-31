`timescale 1fs/1fs
module alu_tb;
    reg signed [15:0] A, B;
    reg [2:0] Sel;
    reg clk = 1'b0;
    wire [15:0] Result;
    wire Carry, Sign, Zero, Parity, Overflow, Compare;

    initial begin
        $dumpfile("ALU.vcd");
        $dumpvars(0, alu_tb);

        $monitor($time, " A: %d, B: %d, op: %b, Result: %d, Carry: %b, Sign: %b, Zero: %b, Parity: %b, Overflow: %b, Compare: %b",
            A, B, Sel, Result, Carry, Sign, Zero, Parity, Overflow, Compare);
    end

    always #5 clk <= ~clk;

    _core DUT (
        .A(A),
        .B(B),
        .opcode(Sel),
        .clk(clk),
        .Result(Result),
        .Carry(Carry),
        .Sign(Sign),
        .Zero(Zero),
        .Parity(Parity),
        .Overflow(Overflow),
        .Compare(Compare)
    );

    initial begin
        #1 A = 12003; B = 12002; Sel = 'b001;
        #10 A = 2000; B = 100; Sel = 'b000;
        #10 B = 1200; Sel = 'b001;
        #10 A = 2000000000; B = 2000000000; Sel = 'b000;
        #10 A = -2000000000; B = -2000000000; Sel = 'b001;
        #10 A = 2; B = 2; Sel = 'b010;
        #10 A = -200; B = 2; Sel = 'b010;
        #10 A = -200; B = 1; Sel = 'b010;
        #10 A = -200; B = 1; Sel = 'b011;
        #10 A = 200; B = 4; Sel = 'b010;
        #10 A = 200; B = 4; Sel = 'b111;
        #10 $finish;
    end
endmodule
