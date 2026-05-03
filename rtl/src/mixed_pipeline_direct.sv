module mixed_pipeline_direct (
    input  logic                                          clk,
    input  logic                                          rst_n,
    input  logic                                          valid_in,
    input  logic signed [pipeline_coeffs_pkg::DATA_W-1:0] sample_in,
    output logic                                          valid_out,
    output logic signed [pipeline_coeffs_pkg::OUT_W-1:0] sample_out
);
    logic valid_prefilter;
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prefilter_value;

    prefilter_direct u_prefilter_direct (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .sample_in(sample_in),
        .valid_out(valid_prefilter),
        .prefilter_out(prefilter_value)
    );

    exact_two_sample_accum u_exact_two_sample_accum (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_prefilter),
        .prefilter_in(prefilter_value),
        .valid_out(valid_out),
        .sample_out(sample_out)
    );
endmodule
