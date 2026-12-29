`timescale 10fs/1fs
module alu_tb;
    integer A, B;
    reg [2:0] Sel;
    output [31:0] Result;
    output Carry, Sign, Zero, Parity, Overflow, Compare;

    _ALU DUT (A, B, Sel, Result, Carry, Sign, Zero, Parity, Overflow, Compare);
    initial begin
        $dumpfile("ALU.vcd");
        $dumpvars(0, alu_tb);

        $monitor($time, " A: %d, B: %d, op: %b, Result: %d, Carry: %b, Sign: %b, Zero: %b, Parity: %b, Overflow: %b, Compare: %b",
            A, B, Sel, Result, Carry, Sign, Zero, Parity, Overflow, Compare);
        // #5 A = 120034; B = 120035; Sel = 'b001;
        #5 A = 2000; B = 100; Sel = 'b000;
        #5 B = 1200; Sel = 'b001;
        #5 A = 2000000000; B = 2000000000; Sel = 'b000;
        #5 A = -2000000000; B = -2000000000; Sel = 'b001;
        #5 A = 2; B = 2; Sel = 'b010;
        #5 A = -200; B = 2; Sel = 'b010;
        #5 A = -200; B = 1; Sel = 'b010;
        #5 A = -200; B = 1; Sel = 'b011;
        #5 A = 200; B = 4; Sel = 'b010;
        #5 A = 200; B = 4; Sel = 'b111;
        #5 $finish;
    end
endmodule
