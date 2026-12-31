module number_system_top (
    input  wire [31:0] value,
    input  wire [3:0]  target_base,
    input  wire [31:0] operand_a,
    input  wire [31:0] operand_b,
    input  wire [1:0]  operation,
    output wire [31:0] converted_digits,
    output wire [3:0]  digit_count,
    output wire        conversion_valid,
    output wire [31:0] arithmetic_result,
    output wire        arithmetic_valid
);
    base_converter CONVERTER (
        .value(value),
        .target_base(target_base),
        .digit_out(converted_digits),
        .digit_count(digit_count),
        .valid(conversion_valid)
    );

    base_arithmetic ARITHMETIC (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .operation(operation),
        .result(arithmetic_result),
        .valid(arithmetic_valid)
    );
endmodule
