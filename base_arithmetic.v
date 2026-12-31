module base_arithmetic (
    input  wire [31:0] operand_a,
    input  wire [31:0] operand_b,
    input  wire [1:0]  operation,
    output reg  [31:0] result,
    output reg         valid
);
    always @* begin
        result = 32'd0;
        valid  = 1'b1;

        case (operation)
            2'b00: result = operand_a + operand_b;
            2'b01: begin
                if (operand_a >= operand_b)
                    result = operand_a - operand_b;
                else
                    valid = 1'b0; // Unsigned underflow is not allowed.
            end
            2'b10: result = operand_a * operand_b;
            2'b11: begin
                if (operand_b != 0)
                    result = operand_a / operand_b;
                else
                    valid = 1'b0;
            end
            default: valid = 1'b0;
        endcase
    end
endmodule
