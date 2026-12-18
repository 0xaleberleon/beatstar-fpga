// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon May 11 11:43:33 2026
// Host        : pcasic6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub u:/ip_repo/pr1hpAXI/pr1hpAXI_1_0/src/pr1hp_0/pr1hp_0_stub.v
// Design      : pr1hp_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "pr1hp,Vivado 2023.1" *)
module pr1hp_0(clk100, rst_n, bin, an, sseg)
/* synthesis syn_black_box black_box_pad_pin="rst_n,bin[7:0],an[7:0],sseg[7:0]" */
/* synthesis syn_force_seq_prim="clk100" */;
  input clk100 /* synthesis syn_isclock = 1 */;
  input rst_n;
  input [7:0]bin;
  output [7:0]an;
  output [7:0]sseg;
endmodule
