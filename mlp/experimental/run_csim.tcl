# Run all 5,000 images using the experimental model.
set source_dir [file dirname [file normalize [info script]]]
set build_dir [file join $source_dir build]
file mkdir $build_dir
cd $build_dir

open_component csim -flow_target vivado
set_top MLP

foreach name {mlp.cpp mlp.h weights.h} {
    add_files [file join $source_dir $name]
}
foreach name {csim_runner.cpp input_int.csv truth.csv} {
    add_files -tb [file join $source_dir $name]
}

set_part {xc7z010clg400-1}
create_clock -period 10
csim_design
exit
