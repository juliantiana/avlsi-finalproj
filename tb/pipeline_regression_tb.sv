module pipeline_regression_tb;
    import pipeline_coeffs_pkg::*;

    localparam int VECTOR_COUNT = 256;

    logic clk;
    logic rst_n;
    logic valid_in;
    logic signed [DATA_W-1:0] sample_in;

    logic valid_out_direct;
    logic signed [OUT_W-1:0] sample_out_direct;
    logic valid_out_mcm;
    logic signed [OUT_W-1:0] sample_out_mcm;

    logic signed [DATA_W-1:0] input_vectors [0:VECTOR_COUNT-1];
    logic signed [OUT_W-1:0] expected_vectors [0:VECTOR_COUNT-1];

    integer input_fd;
    integer expect_fd;
    integer scan_status;
    integer idx;
    integer direct_count;
    integer mcm_count;
    integer direct_errors;
    integer mcm_errors;
    integer compare_value;

    mixed_pipeline_direct u_mixed_pipeline_direct (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .sample_in(sample_in),
        .valid_out(valid_out_direct),
        .sample_out(sample_out_direct)
    );

    mixed_pipeline_mcm u_mixed_pipeline_mcm (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .sample_in(sample_in),
        .valid_out(valid_out_mcm),
        .sample_out(sample_out_mcm)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        valid_in = 1'b0;
        sample_in = '0;
        direct_count = 0;
        mcm_count = 0;
        direct_errors = 0;
        mcm_errors = 0;

        $dumpfile("tb/pipeline_regression_tb.vcd");
        $dumpvars(0, pipeline_regression_tb);

        load_vectors();

        repeat (3) @(posedge clk);
        rst_n = 1'b1;

        for (idx = 0; idx < VECTOR_COUNT; idx = idx + 1) begin
            @(negedge clk);
            valid_in = 1'b1;
            sample_in = input_vectors[idx];
        end

        @(negedge clk);
        valid_in = 1'b0;
        sample_in = '0;

        while ((direct_count < VECTOR_COUNT) || (mcm_count < VECTOR_COUNT)) begin
            @(posedge clk);
        end

        if ((direct_errors == 0) && (mcm_errors == 0)) begin
            $display("PASS: direct and MCM pipelines matched %0d expected outputs.", VECTOR_COUNT);
        end else begin
            $fatal(1, "FAIL: direct_errors=%0d mcm_errors=%0d", direct_errors, mcm_errors);
        end

        $finish;
    end

    always @(posedge clk) begin
        if (rst_n) begin
            #1;

            if (valid_out_direct) begin
                if (sample_out_direct !== expected_vectors[direct_count]) begin
                    $display(
                        "DIRECT mismatch at output %0d: got %0d expected %0d",
                        direct_count,
                        sample_out_direct,
                        expected_vectors[direct_count]
                    );
                    direct_errors = direct_errors + 1;
                end
                direct_count = direct_count + 1;
            end

            if (valid_out_mcm) begin
                if (sample_out_mcm !== expected_vectors[mcm_count]) begin
                    $display(
                        "MCM mismatch at output %0d: got %0d expected %0d",
                        mcm_count,
                        sample_out_mcm,
                        expected_vectors[mcm_count]
                    );
                    mcm_errors = mcm_errors + 1;
                end

                if (sample_out_mcm !== sample_out_direct) begin
                    $display(
                        "CROSS mismatch at output %0d: MCM %0d direct %0d",
                        mcm_count,
                        sample_out_mcm,
                        sample_out_direct
                    );
                    mcm_errors = mcm_errors + 1;
                end

                mcm_count = mcm_count + 1;
            end
        end
    end

    task load_vectors;
        begin
            input_fd = $fopen("data/vectors/input_samples.txt", "r");
            expect_fd = $fopen("data/vectors/expected_pipeline_outputs.txt", "r");

            if (input_fd == 0) begin
                $fatal(1, "Failed to open input vector file.");
            end

            if (expect_fd == 0) begin
                $fatal(1, "Failed to open expected output file.");
            end

            for (idx = 0; idx < VECTOR_COUNT; idx = idx + 1) begin
                scan_status = $fscanf(input_fd, "%d\n", compare_value);
                if (scan_status != 1) begin
                    $fatal(1, "Failed to read input vector %0d.", idx);
                end
                input_vectors[idx] = compare_value;

                scan_status = $fscanf(expect_fd, "%d\n", compare_value);
                if (scan_status != 1) begin
                    $fatal(1, "Failed to read expected output %0d.", idx);
                end
                expected_vectors[idx] = compare_value;
            end

            $fclose(input_fd);
            $fclose(expect_fd);
        end
    endtask
endmodule
