function generate_project_artifacts()
repo_root = fileparts(fileparts(mfilename('fullpath')));

data_w = 12;
coeff_w = 12;
frac_bits = 11;
n_taps = 9;
n_unique = (n_taps + 1) / 2;
n_vectors = 256;

coeff_dir = fullfile(repo_root, 'data', 'coeffs', 'final');
vector_dir = fullfile(repo_root, 'data', 'vectors');
image_dir = fullfile(repo_root, 'assets', 'images');
include_dir = fullfile(repo_root, 'rtl', 'include');

mkdir_if_missing(coeff_dir);
mkdir_if_missing(vector_dir);
mkdir_if_missing(image_dir);
mkdir_if_missing(include_dir);

rng(7, 'twister');

coeff_real = fir1(n_taps - 1, 0.20, hamming(n_taps));
coeff_int = round(coeff_real .* (2 ^ frac_bits));
coeff_quant = coeff_int ./ (2 ^ frac_bits);

coeff_int = enforce_symmetry(coeff_int);
coeff_quant = coeff_int ./ (2 ^ frac_bits);
unique_coeffs = coeff_int(1:n_unique);

input_samples = randi([-(2 ^ (data_w - 1)), (2 ^ (data_w - 1)) - 1], n_vectors, 1, 'int32');

[prefilter_out, pipeline_out] = run_integer_reference(input_samples, coeff_int);

write_numeric_file(fullfile(coeff_dir, 'prefilter_coeffs_int.txt'), coeff_int);
write_real_file(fullfile(coeff_dir, 'prefilter_coeffs_real.txt'), coeff_real);
write_real_file(fullfile(coeff_dir, 'prefilter_coeffs_quantized.txt'), coeff_quant);
write_numeric_file(fullfile(vector_dir, 'input_samples.txt'), input_samples);
write_numeric_file(fullfile(vector_dir, 'expected_prefilter_outputs.txt'), prefilter_out);
write_numeric_file(fullfile(vector_dir, 'expected_pipeline_outputs.txt'), pipeline_out);

write_coeff_package(fullfile(include_dir, 'pipeline_coeffs_pkg.sv'), data_w, coeff_w, frac_bits, n_taps, unique_coeffs);
write_summary(fullfile(coeff_dir, 'quantization_summary.md'), coeff_real, coeff_quant, coeff_int, data_w, coeff_w, frac_bits, n_vectors);
write_metadata(fullfile(vector_dir, 'vector_metadata.txt'), numel(input_samples), -(2 ^ (data_w - 1)), (2 ^ (data_w - 1)) - 1);
write_response_plot(fullfile(image_dir, 'prefilter_response.png'), coeff_real, coeff_quant);

fprintf('Generated coefficients, vectors, package, and response figure.\n');
end

function coeff_int = enforce_symmetry(coeff_int)
for idx = 1:floor(numel(coeff_int) / 2)
    mirrored = numel(coeff_int) - idx + 1;
    avg_value = round((coeff_int(idx) + coeff_int(mirrored)) / 2);
    coeff_int(idx) = avg_value;
    coeff_int(mirrored) = avg_value;
end
end

function [prefilter_out, pipeline_out] = run_integer_reference(input_samples, coeff_int)
n_taps = numel(coeff_int);
history = zeros(n_taps, 1, 'int64');
prefilter_out = zeros(numel(input_samples), 1, 'int64');
pipeline_out = zeros(numel(input_samples), 1, 'int64');
previous_prefilter = int64(0);

for idx = 1:numel(input_samples)
    history = [int64(input_samples(idx)); history(1:end-1)];
    current_prefilter = sum(int64(coeff_int(:)) .* history);
    prefilter_out(idx) = current_prefilter;
    pipeline_out(idx) = current_prefilter + previous_prefilter;
    previous_prefilter = current_prefilter;
end
end

function write_numeric_file(path_name, values)
file_id = fopen(path_name, 'w');
assert(file_id ~= -1, 'Failed to open %s', path_name);
cleanup = onCleanup(@() fclose(file_id));
for idx = 1:numel(values)
    fprintf(file_id, '%.0f\n', double(values(idx)));
end
end

function write_real_file(path_name, values)
file_id = fopen(path_name, 'w');
assert(file_id ~= -1, 'Failed to open %s', path_name);
cleanup = onCleanup(@() fclose(file_id));
for idx = 1:numel(values)
    fprintf(file_id, '%.12f\n', values(idx));
end
end

function write_coeff_package(path_name, data_w, coeff_w, frac_bits, n_taps, unique_coeffs)
prefilt_w = data_w + coeff_w + ceil(log2(n_taps));
out_w = prefilt_w + 1;

file_id = fopen(path_name, 'w');
assert(file_id ~= -1, 'Failed to open %s', path_name);
cleanup = onCleanup(@() fclose(file_id));

fprintf(file_id, 'package pipeline_coeffs_pkg;\n');
fprintf(file_id, '  localparam int DATA_W = %d;\n', data_w);
fprintf(file_id, '  localparam int COEFF_W = %d;\n', coeff_w);
fprintf(file_id, '  localparam int FRAC_BITS = %d;\n', frac_bits);
fprintf(file_id, '  localparam int N_TAPS = %d;\n', n_taps);
fprintf(file_id, '  localparam int N_UNIQUE = %d;\n', numel(unique_coeffs));
fprintf(file_id, '  localparam int PREFILT_W = %d;\n', prefilt_w);
fprintf(file_id, '  localparam int OUT_W = %d;\n', out_w);
fprintf(file_id, '\n');
for idx = 1:numel(unique_coeffs)
    fprintf(file_id, '  localparam logic signed [COEFF_W-1:0] C%d = %d''sd%d;\n', idx - 1, coeff_w, unique_coeffs(idx));
end
fprintf(file_id, 'endpackage\n');
end

function write_summary(path_name, coeff_real, coeff_quant, coeff_int, data_w, coeff_w, frac_bits, n_vectors)
file_id = fopen(path_name, 'w');
assert(file_id ~= -1, 'Failed to open %s', path_name);
cleanup = onCleanup(@() fclose(file_id));

fprintf(file_id, '# Quantization Summary\n\n');
fprintf(file_id, '- Data width: `%d`\n', data_w);
fprintf(file_id, '- Coefficient width: `%d`\n', coeff_w);
fprintf(file_id, '- Fractional bits: `%d`\n', frac_bits);
fprintf(file_id, '- Vector count: `%d`\n\n', n_vectors);
fprintf(file_id, '| Tap | Real coefficient | Quantized coefficient | Integer |\n');
fprintf(file_id, '| --- | --- | --- | --- |\n');
for idx = 1:numel(coeff_real)
    fprintf(file_id, '| %d | %.8f | %.8f | %d |\n', idx - 1, coeff_real(idx), coeff_quant(idx), coeff_int(idx));
end
end

function write_metadata(path_name, n_vectors, min_value, max_value)
file_id = fopen(path_name, 'w');
assert(file_id ~= -1, 'Failed to open %s', path_name);
cleanup = onCleanup(@() fclose(file_id));
fprintf(file_id, 'vector_count=%d\n', n_vectors);
fprintf(file_id, 'generator_seed=7\n');
fprintf(file_id, 'generator_range=[%d,%d]\n', min_value, max_value);
end

function write_response_plot(path_name, coeff_real, coeff_quant)
[h_real, w] = freqz(coeff_real, 1, 1024);
[h_quant, ~] = freqz(coeff_quant, 1, 1024);

fig = figure('Visible', 'off');
plot(w / pi, 20 * log10(abs(h_real) + eps), 'LineWidth', 1.5);
hold on;
plot(w / pi, 20 * log10(abs(h_quant) + eps), '--', 'LineWidth', 1.5);
grid on;
xlabel('Normalized Frequency (x pi rad/sample)');
ylabel('Magnitude (dB)');
title('9-Tap Prefilter Response');
legend('Original', 'Quantized', 'Location', 'SouthWest');
saveas(fig, path_name);
close(fig);
end

function mkdir_if_missing(path_name)
if ~exist(path_name, 'dir')
    mkdir(path_name);
end
end
