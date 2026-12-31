`timescale 10fs/1fs
module _ALU(
    input signed [15:0] A, B,
    input [2:0] Select, // This makes our ALU have 8 possible opcodes
    output reg signed [3:0] Result,
    output reg Carry,

    // System flags
    output logic Sign,
    output logic Zero,
    output logic Parity,
    output logic Overflow,
    output logic Compare
);
    // Arithmatic result network
    wire [15:0] _add_res, _sub_res;
    wire _add_c, _sub_c;

    assign {_add_c, _add_res} = A + B;
    assign {_sub_c, _sub_res} = A - B;

    // Left/Right shift network
    wire [15:0] _shift_result;
    _shift SHF (.A(A), .B(B), .Select(Select[0]), .Y(_shift_result));

    // Comparison network
    wire _cmp;
    _compare CMP (.A(A), .B(B), .Select(Select[1:0]), .Y(_cmp));

    // Logical network
    wire _not, _and, _or;

    // Running opcode cases
    always @(*) begin
        Result <= '0;
        Carry <= '0;
        Compare <= '0;
        casez (Select)
            3'b000: begin // Addition of two 32-bit integers
                Result <= _add_res;
                Carry <= _add_c;
            end
            3'b001: begin // Subtraction of two 32-bit integers
                Result <= _sub_res;
                Carry <= _sub_c;
            end
            3'b01?: begin
                Result <= _shift_result;
            end
            3'b1??: begin
                Compare <= _cmp;
            end
            default: begin
                Result <= '0;
                Carry <= '0;
                Compare <= '0;
                // $error("This OPCODE is not implemented yet!");
            end
        endcase
    end

    // Updating flags
    assign Sign = Result[15];
    assign Zero = ~|Result;
    assign Parity = ~^Result;
    assign Overflow = A[15] & B[15] & ~Sign | ~A[15] & ~B[15] & Sign;
    // Overflow is fucked, wrong in many cases (e.g. (+1) - (+2) = (-1) and (-1) - (-2) = (+1) )

endmodule
