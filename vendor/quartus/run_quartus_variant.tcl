package require ::quartus::project
load_package flow

if {[llength $argv] != 2} {
    post_message -type error "Usage: quartus_sh -t vendor/quartus/run_quartus_variant.tcl <revision> <top>"
    qexit -error
}

set revision [lindex $argv 0]
set top_name [lindex $argv 1]
set repo_root [pwd]
set project_dir [file join $repo_root build quartus $revision]

file mkdir $project_dir

project_new $revision -overwrite -revision $revision

set_global_assignment -name FAMILY "Cyclone V"
set_global_assignment -name DEVICE 5CGXFC9E6F35C7
set_global_assignment -name TOP_LEVEL_ENTITY $top_name
set_global_assignment -name PROJECT_OUTPUT_DIRECTORY $project_dir
set_global_assignment -name SDC_FILE [file join $repo_root vendor quartus mixed_pipeline.sdc]
set_global_assignment -name NUM_PARALLEL_PROCESSORS 4

foreach source_file {
    rtl/include/pipeline_coeffs_pkg.sv
    rtl/src/const_mult_shift_add.sv
    rtl/src/prefilter_direct.sv
    rtl/src/prefilter_mcm.sv
    rtl/src/exact_two_sample_accum.sv
    rtl/src/mixed_pipeline_direct.sv
    rtl/src/mixed_pipeline_mcm.sv
} {
    set_global_assignment -name SYSTEMVERILOG_FILE [file join $repo_root $source_file]
}

execute_flow -compile
project_close
