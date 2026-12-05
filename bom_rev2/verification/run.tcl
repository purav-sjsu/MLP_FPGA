# Run: vivado -mode batch -source run.tcl
set root [file normalize [file join [file dirname [info script]] ..]]
file mkdir [file join $root build control_sim]
cd [file join $root build control_sim]
exec xvlog --sv [file join $root verification MLP_control_stub.v] [file join $root ip_repo mlp_wrapper_1_0 hdl mlp_wrapper_slave_lite_v1_0_S00_AXI.v] [file join $root verification wrapper_control_tb.sv] >@ stdout 2>@ stderr
exec xelab wrapper_control_tb -s wrapper_control_test >@ stdout 2>@ stderr
exec xsim wrapper_control_test -runall >@ stdout 2>@ stderr
set f [open xsim.log r]
set log [read $f]
close $f
if {[string first "PASS: AXI ordering" $log] < 0 || [string first "FAIL" $log] >= 0} {
    error "Control test did not pass; inspect build/control_sim/xsim.log"
}
