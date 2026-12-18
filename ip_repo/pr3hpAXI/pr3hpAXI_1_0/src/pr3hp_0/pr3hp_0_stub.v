// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Fri Mar 27 11:48:21 2026
// Host        : pcasic6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub u:/ip_repo/pr3hpAXI/pr3hpAXI_1_0/src/pr3hp_0/pr3hp_0_stub.v
// Design      : pr3hp_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "design_1,Vivado 2023.1" *)
module pr3hp_0(b, clk100, g, hsync, note0_track, note0_y, 
  note1_track, note1_y, note2_track, note2_y, note3_track, note3_y, r, rst_n, vsync)
/* synthesis syn_black_box black_box_pad_pin="b[3:0],g[3:0],hsync,note0_track[1:0],note0_y[10:0],note1_track[1:0],note1_y[10:0],note2_track[1:0],note2_y[10:0],note3_track[1:0],note3_y[10:0],r[3:0],rst_n,vsync" */
/* synthesis syn_force_seq_prim="clk100" */;
  output [3:0]b;
  input clk100 /* synthesis syn_isclock = 1 */;
  output [3:0]g;
  output hsync;
  input [1:0]note0_track;
  input [10:0]note0_y;
  input [1:0]note1_track;
  input [10:0]note1_y;
  input [1:0]note2_track;
  input [10:0]note2_y;
  input [1:0]note3_track;
  input [10:0]note3_y;
  output [3:0]r;
  input rst_n;
  output vsync;
endmodule
