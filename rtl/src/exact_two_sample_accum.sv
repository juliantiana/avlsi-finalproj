module exact_two_sample_accum (
    input  logic                                          clk,
    input  logic                                          rst_n,
    input  logic                                          valid_in,
    input  logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] prefilter_in,
    output logic                                          valid_out,
    output logic signed [pipeline_coeffs_pkg::OUT_W-1:0] sample_out
);
    logic signed [pipeline_coeffs_pkg::PREFILT_W-1:0] previous_prefilter;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_out <= 1'b0;
            sample_out <= '0;
            previous_prefilter <= '0;
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                sample_out <= $signed(prefilter_in) + $signed(previous_prefilter);
                previous_prefilter <= prefilter_in;
            end
        end
    end
endmodule
