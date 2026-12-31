module _shift(
    input [15:0] A, B,
    input Select,
    output reg [15:0] Y
);
    always @(*) begin
        case (Select)
            1'b0: Y <= A << B; // Left shift at opcode 010
            1'b1: Y <= A >>> B; // Arithmatic right shift at opcode 011
            default: Y <= 16'd0;
        endcase
    end
endmodule

module _compare(
    input [15:0] A, B,
    input [1:0] Select,
    output Y
);
    wire [3:0] temp;

    assign temp[0] = A == B; // equality comparison at opcode 100
    assign temp[1] = A != B; // inequality comparison at opcode 101
    assign temp[2] = A < B; // less than comparison at opcode 110
    assign temp[3] = A > B; // greater than comparison at opcode 111

    assign Y = temp[Select];
endmodule