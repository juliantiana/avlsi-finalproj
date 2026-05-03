module const_mult_shift_add #(
    parameter integer IN_W = 13,
    parameter integer OUT_W = 28,
    parameter integer CONST_VALUE = 0
) (
    input  logic signed [IN_W-1:0] value_in,
    output logic signed [OUT_W-1:0] value_out
);
    localparam integer ABS_CONST = (CONST_VALUE < 0) ? -CONST_VALUE : CONST_VALUE;

    logic signed [OUT_W-1:0] extended_in;
    logic signed [OUT_W-1:0] abs_sum;
    integer bit_idx;

    always @* begin
        extended_in = {{(OUT_W - IN_W){value_in[IN_W-1]}}, value_in};
        abs_sum = '0;

        for (bit_idx = 0; bit_idx < 32; bit_idx = bit_idx + 1) begin
            if ((ABS_CONST >> bit_idx) & 1) begin
                abs_sum = abs_sum + (extended_in <<< bit_idx);
            end
        end

        if (CONST_VALUE < 0) begin
            value_out = -abs_sum;
        end else begin
            value_out = abs_sum;
        end
    end
endmodule
