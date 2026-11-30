#Create a component
open_component -reset mlp3_component -flow_target vivado

add_files mlp3.cpp
add_files mlp.h
add_files activation.cpp
add_files activation.h
add_files weights.h

add_files -tb tb_mlp.cpp
add_files -tb input.csv
add_files -tb truth.csv

set_top MLP

set_part {xc7k160tfbg676-2}

create_clock -period 6.67

# Set variable to select which steps to execute
set hls_exec 3


csim_design

# Set any optimization directives
# End of directives

if {$hls_exec == 1} {
  # Run Synthesis and Exit
  csynth_design

} elseif {$hls_exec == 2} {
  # Run Synthesis, RTL Simulation and Exit
  csynth_design

  cosim_design -argv "2"
} elseif {$hls_exec == 3} {
  # Run Synthesis, RTL Simulation, RTL implementation and Exit
  csynth_design

  cosim_design -argv "2"
  export_design -flow impl
} else {
  # Default is to exit after setup
  csynth_design
}

exit
