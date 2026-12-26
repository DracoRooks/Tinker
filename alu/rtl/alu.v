module ALU(
    A, B, Select, Result, Carry, Sign, Zero, Parity, Overflow,
);
    input [31:0] A, B;
    input [2:0] Select; // This makes our ALU have 8 possible opcodes
    output reg [31:0] Result;
    output reg Carry;

    // System flags
    output Sign;
    output Zero;
    output Parity;
    output Overflow;

    wire [31:0] add_res, sub_res;
    wire add_c, sub_c;
    adder32 G1 (add_res, add_c, A, B, 1'b0);
    adder32 G2 (sub_res, sub_c, A, ~B, 1'b1);

    // Running opcode cases
    always @(A, B, Select) begin
        case (Select)
            3'b000: begin // Addition of two 32-bit integers
                assign Result = add_res;
                assign Carry = add_c;
            end
            3'b001: begin // Subtraction of two 32-bit integers
                assign Result = sub_res;
                assign Carry = sub_c;
            end
            default: $error("This OPCODE is not implemented yet!");
        endcase
    end

    // Updating flags
    assign Sign = Result[31];
    assign Zero = ~|Result;
    assign Parity = ~^Result;
    assign Overflow = A[31] & B[31] & ~Sign | ~A[31] & ~B[31] & Sign;

endmodule
