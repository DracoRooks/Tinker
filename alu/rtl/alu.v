`timescale 10fs/1fs
module ALU(
    A, B, Select, Result, Carry, Sign, Zero, Parity, Overflow, Compare
);
    input integer A, B;
    input [2:0] Select; // This makes our ALU have 8 possible opcodes
    output reg [31:0] Result;
    output reg Carry;

    // System flags
    output reg Sign;
    output reg Zero;
    output reg Parity;
    output reg Overflow;
    output reg Compare;

    // Arithmatic result network
    wire [31:0] _add_res, _sub_res;
    wire _add_c, _sub_c;
    adder32 ADD (.S(_add_res), .Cout(_add_c), .A(A), .B(B), .Cin(1'b0));
    adder32 SUB (.S(_sub_res), .Cout(_sub_c), .A(A), .B(~B), .Cin(1'b1));

    // Left/Right shift network
    wire [31:0] _shift_result;
    shift SHF (.A(A), .B(B), .Select(Select[0]), .Y(_shift_result));

    // Comparison network
    output reg _cmp;
    compare CMP (.A(A), .B(B), .Select(Select[1:0]), .Y(_cmp));

    // Logical network
    output reg _not, _and, _or;

    // Running opcode cases
    always @(*) begin
        casez (Select)
            3'b000: begin // Addition of two 32-bit integers
                assign Result = _add_res;
                assign Carry = _add_c;
            end
            3'b001: begin // Subtraction of two 32-bit integers
                assign Result = _sub_res;
                assign Carry = _sub_c;
            end
            3'b01?: begin
                assign Result = _shift_result;
            end
            3'b1??: begin
                assign Compare = _cmp;
            end
            default: begin
                // assign Result = 32'd0;
                // assign Carry = 1'b0;
                // assign _cmp = 1'b0;
                // assign _not = 1'b0;
                // assign _and = 1'b0;
                // assign _or = 1'b0;
                $error("This OPCODE is not implemented yet!");
            end
        endcase
    end

    // Updating flags
    assign Sign = Result[31];
    assign Zero = ~|Result;
    assign Parity = ~^Result;
    assign Overflow = A[31] & B[31] & ~Sign | ~A[31] & ~B[31] & Sign;
    // Overflow is fucked, wrong in many cases (e.g. (+1) - (+2) = (-1) and (-1) - (-2) = (+1) )

endmodule
