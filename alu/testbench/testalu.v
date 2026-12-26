module alu_tb;
    integer A, B;
    reg [2:0] Sel;
    output [31:0] Result;
    output Carry, Sign, Zero, Parity, Overflow;

    ALU DUT (A, B, Sel, Result, Carry, Sign, Zero, Parity, Overflow);
    initial begin
        $dumpfile("ALU.vcd");
        $dumpvars(0, alu_tb);

        $monitor($time, " A: %d, B: %d, op: %b, Result: %d, Carry: %b, Sign: %b, Zero: %b, Parity: %b, Overflow: %b",
            A, B, Sel, Result, Carry, Sign, Zero, Parity, Overflow);
        #2 A = 1200; B = 20; Sel = 'b000;
        #2 Sel = 'b001;
        #2 B = 1200; Sel = 'b001;
        #2 A = 2000000000;B = 2000000000; Sel = 'b000;
        #2 A = -2000000000;B = -2000000000; Sel = 'b000;
        #2 $finish;
    end
endmodule
