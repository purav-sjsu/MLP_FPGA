# Zybo Z7-10 system: Zynq PS7 + mlp_axi HLS IP on M_AXI_GP0 (AXI-Lite)
#
# Run from the repo root AFTER mlp_axi_run_hls.tcl has exported the IP:
#   vivado -mode batch -source vivado/build_bd.tcl
#
# Outputs:
#   vivado/mlp_system/                 Vivado project
#   vivado/mlp_system.xsa              hardware platform (with bitstream) for Vitis
#
# Requires the Digilent board files (zybo-z7-10). If they are missing, see README.

set script_dir [file dirname [file normalize [info script]]]
set repo_dir   [file dirname $script_dir]
set proj_name  mlp_system
set proj_dir   $script_dir/$proj_name
set bd_name    design_1
set part       xc7z010clg400-1

# ---------------------------------------------------------------- IP repo ---
# Locate the HLS-exported IP: any directory under mlp_axi_component/ holding
# a component.xml for mlp_axi (layout differs between Vitis versions).
proc find_component_xml {dir} {
  foreach f [glob -nocomplain -directory $dir -type f component.xml] {
    if {[string match "*mlp_axi*" [read [set fh [open $f]]][close $fh]]} { return [file dirname $f] }
  }
  foreach d [glob -nocomplain -directory $dir -type d *] {
    set r [find_component_xml $d]
    if {$r ne ""} { return $r }
  }
  return ""
}

# Override: set MLP_IP to the exported IP (mlp_axi_ip.zip, or a folder
# containing component.xml / the HLS component folder) if HLS ran elsewhere.
set search_dir $repo_dir/mlp_axi_component
set zips {}
if {[info exists env(MLP_IP)]} {
  set mlp_ip [file normalize $env(MLP_IP)]
  if {[file isfile $mlp_ip]} {
    set zips [list $mlp_ip]
  } elseif {[file isdirectory $mlp_ip]} {
    set search_dir $mlp_ip
  } else {
    error "MLP_IP=$mlp_ip does not exist"
  }
}

set ip_repo ""
if {[llength $zips] == 0 && [file isdirectory $search_dir]} {
  set ip_repo [find_component_xml $search_dir]
}
if {$ip_repo eq ""} {
  # Fall back to extracting the exported archive (unzip on Linux, tar on Windows 10+)
  if {[llength $zips] == 0} {
    set zips [concat [glob -nocomplain $repo_dir/mlp_axi_ip.zip] \
                     [glob -nocomplain -directory $search_dir -type f *.zip] \
                     [glob -nocomplain -directory $search_dir/hls -type f *.zip]]
  }
  if {[llength $zips] == 0} {
    error "HLS IP not found under $search_dir. Either run 'vitis-run --mode hls --tcl mlp_axi_run_hls.tcl' from $repo_dir, or set MLP_IP to your exported mlp_axi_ip.zip (or the folder with component.xml)."
  }
  set ip_repo $script_dir/ip_repo
  file delete -force $ip_repo
  file mkdir $ip_repo
  set zip [file normalize [lindex $zips 0]]
  if {[catch {exec unzip -o $zip -d $ip_repo}]} {
    if {[catch {exec tar -xf $zip -C $ip_repo} err]} {
      error "Could not extract $zip ($err). Extract it manually into $ip_repo and re-run."
    }
  }
}
puts "INFO: using HLS IP repo $ip_repo"

# ---------------------------------------------------------------- project ---
# Board files: if Digilent's vivado-boards is cloned somewhere instead of
# installed into Vivado, point to it with:  set env(BOARD_REPO) <path>/new/board_files
# (or export BOARD_REPO=... before launching Vivado)
if {[info exists env(BOARD_REPO)]} {
  set_param board.repoPaths [list $env(BOARD_REPO)]
}

file delete -force $proj_dir
create_project $proj_name $proj_dir -part $part

set board [lindex [lsort -decreasing [get_board_parts -quiet digilentinc.com:zybo-z7-10:part0:*]] 0]
if {$board eq ""} {
  error "Zybo Z7-10 board files not found (digilentinc.com:zybo-z7-10). Install them or set BOARD_REPO. See README."
}
set_property board_part $board [current_project]
puts "INFO: board part $board"

set_property ip_repo_paths [list $ip_repo] [current_project]
update_ip_catalog -rebuild

# ----------------------------------------------------------- block design ---
create_bd_design $bd_name

# Zynq PS7 with the Zybo Z7-10 board preset (DDR, MIO, UART1, FCLK0 = 100 MHz)
set ps7 [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7 processing_system7_0]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
  -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps7

# M_AXI_GP0 enabled, FCLK_CLK0 at 100 MHz to match the HLS clock constraint
set_property -dict [list \
  CONFIG.PCW_USE_M_AXI_GP0 {1} \
  CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {100} \
  CONFIG.PCW_EN_CLK0_PORT {1} \
  CONFIG.PCW_EN_RST0_PORT {1} \
] $ps7

# HLS MLP accelerator
set ip_vlnv [lindex [get_ipdefs -filter {NAME == mlp_axi}] 0]
if {$ip_vlnv eq ""} { error "mlp_axi IP not found in catalog" }
set mlp [create_bd_cell -type ip -vlnv $ip_vlnv mlp_axi_0]

# Connect PS7 M_AXI_GP0 -> AXI interconnect -> mlp_axi s_axi_CTRL (AXI-Lite),
# with proc_sys_reset and FCLK_CLK0 for clock/reset
apply_bd_automation -rule xilinx.com:bd_rule:axi4 -config [list \
  Clk_master {Auto} \
  Clk_slave  {Auto} \
  Clk_xbar   {Auto} \
  Master     {/processing_system7_0/M_AXI_GP0} \
  Slave      {/mlp_axi_0/s_axi_CTRL} \
  ddr_seg    {Auto} \
  intc_ip    {New AXI Interconnect} \
  master_apm {0} \
] [get_bd_intf_pins mlp_axi_0/s_axi_CTRL]

assign_bd_address
validate_bd_design
regenerate_bd_layout
save_bd_design

foreach seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces processing_system7_0/Data]] {
  puts "INFO: address segment [get_property NAME $seg] offset [get_property OFFSET $seg] range [get_property RANGE $seg]"
}

# ------------------------------------------------------------------ build ---
set bd_file [get_files $bd_name.bd]
generate_target all $bd_file
set wrapper [make_wrapper -files $bd_file -top]
add_files -norecurse $wrapper
set_property top ${bd_name}_wrapper [current_fileset]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { error "Synthesis failed" }

launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "Implementation failed" }

# Timing / utilization reports for the write-up
open_run impl_1
report_timing_summary -file $script_dir/timing_summary.rpt
report_utilization    -file $script_dir/utilization.rpt
set wns [get_property STATS.WNS [get_runs impl_1]]
puts "INFO: post-route WNS = $wns ns"
if {$wns < 0} { puts "WARNING: timing not met" }

write_hw_platform -fixed -include_bit -force -file $script_dir/$proj_name.xsa
puts "INFO: wrote $script_dir/$proj_name.xsa"
