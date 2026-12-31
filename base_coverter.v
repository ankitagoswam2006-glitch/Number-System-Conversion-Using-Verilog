module base_converter (
    input  wire [31:0] value,
    input  wire [3:0]  target_base,
    output reg  [31:0] digit_out,
    output reg  [3:0]  digit_count,
    output reg         valid
);
    integer temp;
    integer count;
    integer i;
    integer remainder;
    reg [31:0] reversed_digits;

    always @* begin
        digit_out      = 32'd0;
        digit_count    = 4'd0;
        valid          = 1'b1;
        temp           = value;
        count          = 0;
        remainder      = 0;
        reversed_digits = 32'd0;

        if ((target_base != 4'd2) &&
            (target_base != 4'd8) &&
            (target_base != 4'd10) &&
            (target_base != 4'd16)) begin
            valid = 1'b0;
        end
        else if (value == 0) begin
            digit_out   = 32'd0;
            digit_count = 4'd1;
        end
        else begin
            // Repeated division generates digits from LSB to MSB.
            while (temp > 0 && count < 8) begin
                remainder = temp % target_base;
                reversed_digits[count*4 +: 4] = remainder[3:0];
                temp = temp / target_base;
                count = count + 1;
            end

            // Store the generated digits in the same nibble order:
            // least-significant digit in digit_out[3:0].
            digit_out   = reversed_digits;
            digit_count = count[3:0];
        end
    end
endmodule
