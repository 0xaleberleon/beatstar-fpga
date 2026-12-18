############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
## Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
############################################################
open_project pr1hpAXI_HLS
set_top pr1hpAXI_HLS
add_files C:/Users/gitthp2510/Downloads/pr1hpAXI_HLS/pr1hpAXI_HLS/pr1hpAXI_HLS.cpp
add_files -tb C:/Users/gitthp2510/Downloads/pr1hpAXI_HLS/pr1hpAXI_HLS/out_gold.dat
add_files -tb C:/Users/gitthp2510/Downloads/pr1hpAXI_HLS/pr1hpAXI_HLS/pr1hpAXI_HLS_tb.cpp
open_solution "solution1" -flow_target vivado
set_part {xc7a100tcsg324-1}
create_clock -period 10 -name default
config_cosim -rtl vhdl -tool xsim
config_export -display_name pr1hpAXI_HLS -output U:/ip_repo/pr1hpAXI_HLS/pr1hpAXI_HLS.zip
#source "./pr1hpAXI_HLS/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -rtl vhdl
export_design -rtl verilog -format ip_catalog -output U:/ip_repo/pr1hpAXI_HLS/pr1hpAXI_HLS.zip
