

#Create a component
open_component -reset component_interface_stream -flow_target vivado

add_files activation.cpp

add_files -tb tb_activation.cpp
add_files -tb sigmoid.dat
add_files -tb tanh.dat

set_top Activation

set_part {xc7k160tfbg676-2}

create_clock -period 6.67

# Set variable to select which steps to execute
set hls_exec 2


csim_design
# Set any optimization directives
set_directive_pipeline loop_perfect/LOOP_J
# End of directives

if {$hls_exec == 1} {
  # Run Synthesis and Exit
  csynth_design

} elseif {$hls_exec == 2} {
  # Run Synthesis, RTL Simulation and Exit
  csynth_design

  cosim_design
} elseif {$hls_exec == 3} {
  # Run Synthesis, RTL Simulation, RTL implementation and Exit
  csynth_design

  cosim_design
  export_design
} else {
  # Default is to exit after setup
  csynth_design
}

exit
