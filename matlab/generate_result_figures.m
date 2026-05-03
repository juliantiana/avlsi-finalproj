function generate_result_figures()
repo_root = fileparts(fileparts(mfilename('fullpath')));
summary_path = fullfile(repo_root, 'data', 'results', 'implementation_summary.md');
image_dir = fullfile(repo_root, 'assets', 'images');
quartus_direct_summary_path = fullfile(repo_root, 'data', 'results', 'quartus', 'mixed_pipeline_direct_summary.md');
quartus_mcm_summary_path = fullfile(repo_root, 'data', 'results', 'quartus', 'mixed_pipeline_mcm_summary.md');

mkdir_if_missing(image_dir);

summary_text = fileread(summary_path);

metric_names = {'Total generic cells', '`$_DFFE_PN0P_` cells', '`$_NAND_` cells', '`$_XOR_` cells'};
plot_labels = {'Total cells', 'DFFE', 'NAND', 'XOR'};
direct_values = zeros(1, numel(metric_names));
mcm_values = zeros(1, numel(metric_names));

for idx = 1:numel(metric_names)
    pattern = ['\| ' regexptranslate('escape', metric_names{idx}) ' \| (\d+) \| (\d+) \|'];
    tokens = regexp(summary_text, pattern, 'tokens', 'once');
    assert(~isempty(tokens), 'Missing metric row for %s', metric_names{idx});
    direct_values(idx) = str2double(tokens{1});
    mcm_values(idx) = str2double(tokens{2});
end

fig = figure('Visible', 'off');
bar([direct_values; mcm_values]');
grid on;
set(gca, 'XTickLabel', plot_labels);
ylabel('Count');
title('Local Yosys Synthesis Comparison');
legend({'Direct', 'MCM'}, 'Location', 'northwest');
saveas(fig, fullfile(image_dir, 'yosys_cell_comparison.png'));
close(fig);

generate_quartus_figure(quartus_direct_summary_path, quartus_mcm_summary_path, image_dir);

fprintf('Generated result figure.\n');
end

function generate_quartus_figure(direct_summary_path, mcm_summary_path, image_dir)
direct_summary_text = fileread(direct_summary_path);
mcm_summary_text = fileread(mcm_summary_path);

direct_logic = parse_summary_number(direct_summary_text, 'Logic usage');
mcm_logic = parse_summary_number(mcm_summary_text, 'Logic usage');
direct_registers = parse_summary_number(direct_summary_text, 'Registers');
mcm_registers = parse_summary_number(mcm_summary_text, 'Registers');
direct_dsps = parse_summary_number(direct_summary_text, 'DSP blocks');
mcm_dsps = parse_summary_number(mcm_summary_text, 'DSP blocks');
direct_fmax = parse_summary_number(direct_summary_text, 'Fmax');
mcm_fmax = parse_summary_number(mcm_summary_text, 'Fmax');
direct_power = parse_summary_number(direct_summary_text, 'Power');
mcm_power = parse_summary_number(mcm_summary_text, 'Power');

fig = figure('Visible', 'off');

subplot(2, 2, 1);
bar([direct_logic, mcm_logic]);
set(gca, 'XTickLabel', {'Direct', 'MCM'});
title('Logic Usage');
ylabel('ALMs or LEs used');
grid on;

subplot(2, 2, 2);
bar([direct_dsps, mcm_dsps]);
set(gca, 'XTickLabel', {'Direct', 'MCM'});
title('DSP Blocks');
ylabel('Count');
grid on;

subplot(2, 2, 3);
bar([direct_fmax, mcm_fmax]);
set(gca, 'XTickLabel', {'Direct', 'MCM'});
title('Fmax');
ylabel('MHz');
grid on;

subplot(2, 2, 4);
bar([direct_power, mcm_power]);
set(gca, 'XTickLabel', {'Direct', 'MCM'});
title('Vectorless Power');
ylabel('mW');
grid on;

sgtitle('Quartus Comparison on Cyclone V 5CGXFC9E6F35C7');
saveas(fig, fullfile(image_dir, 'quartus_comparison.png'));
close(fig);

fig = figure('Visible', 'off');
bar([direct_registers, mcm_registers]);
set(gca, 'XTickLabel', {'Direct', 'MCM'});
title('Register Count');
ylabel('Registers');
grid on;
saveas(fig, fullfile(image_dir, 'quartus_register_comparison.png'));
close(fig);
end

function value = parse_summary_number(summary_text, metric_name)
pattern = ['\| ' regexptranslate('escape', metric_name) ' \|\s*([0-9]+(?:\.[0-9]+)?)'];
tokens = regexp(summary_text, pattern, 'tokens', 'once');
assert(~isempty(tokens), 'Missing numeric metric for %s', metric_name);
value = str2double(tokens{1});
end

function mkdir_if_missing(path_name)
if ~exist(path_name, 'dir')
    mkdir(path_name);
end
end
