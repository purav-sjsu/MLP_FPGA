# Run from any directory: vivado -mode batch -source recreate.tcl
# Add -tclargs build to also synthesize, implement and export a bitstream/XSA.
set root [file normalize [file join [file dirname [info script]] ..]]
set out [file join $root build vivado]
if {[file exists [file join $out implement2_bom_rev2.xpr]]} {
    error "Output project already exists: $out. Open it, or choose a fresh build directory."
}
set_param board.repoPaths [list [file join $root board_files]]
create_project implement2_bom_rev2 $out -part xc7z010clg400-1
set_property board_part digilentinc.com:zybo-z7-10:part0:1.2 [current_project]
set_property ip_repo_paths [list [file join $root ip_repo]] [current_project]
update_ip_catalog
import_files -norecurse [file join $root hardware design_1.bd]
set bd [get_files design_1.bd]
open_bd_design $bd
validate_bd_design
save_bd_design
generate_target all $bd
set wrappers [make_wrapper -files $bd -top]
add_files -norecurse $wrappers
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1
if {[lsearch -exact $argv build] >= 0} {
    launch_runs synth_1 -jobs 4
    wait_on_run synth_1
    if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {error "Synthesis failed"}
    launch_runs impl_1 -to_step write_bitstream -jobs 4
    wait_on_run impl_1
    if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error "Implementation/bitstream failed"}
    open_run impl_1
    report_timing_summary -file [file join $root build timing_summary.rpt]
    report_utilization -file [file join $root build utilization.rpt]
    write_hw_platform -fixed -include_bit -force -file [file join $root build design_1_wrapper.xsa]
}
# Leave the independent project open for GUI review.
