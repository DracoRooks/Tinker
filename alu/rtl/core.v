`timescale 10fs/1fs
module _core(
    // Input registers
    input reg [15:0] A, B,
    input reg [2:0] opcode,

    // Clock signal
    input reg clk,

    // Output registers and flags
    output reg [15:0] Result,
    output reg Carry, Compare, Sign, Zero, Parity, Overflow
);
    // Declaring temporary
    reg [15:0] _a, _b;
    reg [2:0] _opcode;
    wire [15:0] _result;
    wire _carry, _compare, _sign, _zero, _parity, _overflow;

    _ALU ALU(
        .A(_a),
        .B(_b),
        .Select(_opcode),
        .Result(_result),
        .Carry(_carry),
        .Compare(_compare),
        .Sign(_sign),
        .Zero(_zero),
        .Parity(_parity),
        .Overflow(_overflow)
    );

    always @(posedge clk) begin
        _a <= A;
        _b <= B;
        _opcode <= opcode;
    end

    always @(posedge clk) begin
        Result <= _result;
        Carry <= _carry;
        Compare <= _compare;
        Sign <= _sign;
        Zero <= _zero;
        Parity <= _parity;
        Overflow <= _overflow;
    end
endmodule