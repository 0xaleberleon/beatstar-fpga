############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
## Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
############################################################
open_project psx_control_axi
set_top psx_control_axi
add_files psx_control_axi.cpp
add_files -tb in.dat
add_files -tb out_gold.dat
add_files -tb psx_control_axi_tb.cpp
open_solution "solution1" -flow_target vivado
set_part {xc7a100tcsg324-1}
create_clock -period 10 -name default
config_cosim -rtl vhdl -tool xsim
config_export -display_name pr7hpAXI_control -output U:/ip_repo/pr7hpAXI_control/pr7hpAXI_control.zip
#source "./psx_control_axi/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -rtl vhdl
export_design -rtl verilog -format ip_catalog -output U:/ip_repo/pr7hpAXI_control/pr7hpAXI_control.zip
