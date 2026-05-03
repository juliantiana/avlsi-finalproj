package pipeline_coeffs_pkg;
  localparam int DATA_W = 12;
  localparam int COEFF_W = 12;
  localparam int FRAC_BITS = 11;
  localparam int N_TAPS = 9;
  localparam int N_UNIQUE = 5;
  localparam int PREFILT_W = 28;
  localparam int OUT_W = 29;

  localparam logic signed [COEFF_W-1:0] C0 = 12'sd10;
  localparam logic signed [COEFF_W-1:0] C1 = 12'sd60;
  localparam logic signed [COEFF_W-1:0] C2 = 12'sd227;
  localparam logic signed [COEFF_W-1:0] C3 = 12'sd449;
  localparam logic signed [COEFF_W-1:0] C4 = 12'sd555;
endpackage
