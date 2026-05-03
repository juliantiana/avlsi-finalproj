module prefilter_mcm (
    input  logic                                          clk,
    input  logic                                          rst_n,
    input  logic                                          valid_in,
    input  logic signed [pipeline_coeffs_pkg::DATA_W-1:0] sample_in,
    output logic                                          valid_out,
    output logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prefilter_out
);
    logic signed [pipeline_coeffs_pkg::DATA_W-1:0] delay_line [0:pipeline_coeffs_pkg::N_TAPS-2];

    logic signed [pipeline_coeffs_pkg::DATA_W:0] pair0;
    logic signed [pipeline_coeffs_pkg::DATA_W:0] pair1;
    logic signed [pipeline_coeffs_pkg::DATA_W:0] pair2;
    logic signed [pipeline_coeffs_pkg::DATA_W:0] pair3;
    logic signed [pipeline_coeffs_pkg::DATA_W-1:0] center_sample;

    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prod0;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prod1;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prod2;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prod3;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prod4;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prefilter_comb;

    integer idx;

    always_comb begin
        pair0 = $signed(sample_in) + $signed(delay_line[7]);
        pair1 = $signed(delay_line[0]) + $signed(delay_line[6]);
        pair2 = $signed(delay_line[1]) + $signed(delay_line[5]);
        pair3 = $signed(delay_line[2]) + $signed(delay_line[4]);
        center_sample = delay_line[3];
        prefilter_comb = prod0 + prod1 + prod2 + prod3 + prod4;
    end

    const_mult_shift_add #(
        .IN_W(pipeline_coeffs_pkg::DATA_W + 1),
        .OUT_W(pipeline_coeffs_pkg::PREFILT_W),
        .CONST_VALUE(pipeline_coeffs_pkg::C0)
    ) u_const_mult_c0 (
        .value_in(pair0),
        .value_out(prod0)
    );

    const_mult_shift_add #(
        .IN_W(pipeline_coeffs_pkg::DATA_W + 1),
        .OUT_W(pipeline_coeffs_pkg::PREFILT_W),
        .CONST_VALUE(pipeline_coeffs_pkg::C1)
    ) u_const_mult_c1 (
        .value_in(pair1),
        .value_out(prod1)
    );

    const_mult_shift_add #(
        .IN_W(pipeline_coeffs_pkg::DATA_W + 1),
        .OUT_W(pipeline_coeffs_pkg::PREFILT_W),
        .CONST_VALUE(pipeline_coeffs_pkg::C2)
    ) u_const_mult_c2 (
        .value_in(pair2),
        .value_out(prod2)
    );

    const_mult_shift_add #(
        .IN_W(pipeline_coeffs_pkg::DATA_W + 1),
        .OUT_W(pipeline_coeffs_pkg::PREFILT_W),
        .CONST_VALUE(pipeline_coeffs_pkg::C3)
    ) u_const_mult_c3 (
        .value_in(pair3),
        .value_out(prod3)
    );

    const_mult_shift_add #(
        .IN_W(pipeline_coeffs_pkg::DATA_W),
        .OUT_W(pipeline_coeffs_pkg::PREFILT_W),
        .CONST_VALUE(pipeline_coeffs_pkg::C4)
    ) u_const_mult_c4 (
        .value_in(center_sample),
        .value_out(prod4)
    );

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_out <= 1'b0;
            prefilter_out <= '0;
            for (idx = 0; idx < pipeline_coeffs_pkg::N_TAPS - 1; idx = idx + 1) begin
                delay_line[idx] <= '0;
            end
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                prefilter_out <= prefilter_comb;
                delay_line[0] <= sample_in;
                for (idx = 1; idx < pipeline_coeffs_pkg::N_TAPS - 1; idx = idx + 1) begin
                    delay_line[idx] <= delay_line[idx - 1];
                end
            end
        end
    end
endmodule
