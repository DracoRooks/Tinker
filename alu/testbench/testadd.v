module and_tb;
    integer A, B;
    reg Cin;
    integer Sum;
    output Cout;

    adder32 G(Sum, Cout, A, B, Cin);

    initial begin
        $dumpfile("adder.vcd");
        $dumpvars(0, and_tb);

        $monitor($time, " A: %b, B: %b, Cin: %b, Sum: %b, Cout: %b", A, B, Cin, Sum, Cout);
        #2 A = 2000000000; B = 15; Cin = 1'b0;
        #2 A = -2000000000; B = 101; Cin = 1'b1;
        #2 $finish;
    end
endmodule
