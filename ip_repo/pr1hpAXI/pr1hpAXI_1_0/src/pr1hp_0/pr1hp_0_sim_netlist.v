// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon May 11 11:43:33 2026
// Host        : pcasic6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim u:/ip_repo/pr1hpAXI/pr1hpAXI_1_0/src/pr1hp_0/pr1hp_0_sim_netlist.v
// Design      : pr1hp_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pr1hp_0,pr1hp,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "pr1hp,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module pr1hp_0
   (clk100,
    rst_n,
    bin,
    an,
    sseg);
  input clk100;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [7:0]bin;
  output [7:0]an;
  output [7:0]sseg;

  wire \<const1> ;
  wire [7:0]an;
  wire [7:0]bin;
  wire clk100;
  wire rst_n;
  wire [7:1]\^sseg ;

  assign sseg[7:1] = \^sseg [7:1];
  assign sseg[0] = \<const1> ;
  pr1hp_0_pr1hp U0
       (.an(an),
        .bin(bin),
        .clk100(clk100),
        .rst_n(rst_n),
        .sseg(\^sseg ));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* ORIG_REF_NAME = "pr1hp" *) 
module pr1hp_0_pr1hp
   (an,
    sseg,
    rst_n,
    clk100,
    bin);
  output [7:0]an;
  output [6:0]sseg;
  input rst_n;
  input clk100;
  input [7:0]bin;

  wire [7:0]an;
  wire [7:0]bin;
  wire clk100;
  wire rst_n;
  wire [6:0]sseg;

  pr1hp_0_sseg2disp sseg2disp_unit
       (.an(an),
        .bin(bin),
        .clk100(clk100),
        .rst_n(rst_n),
        .sseg(sseg));
endmodule

(* ORIG_REF_NAME = "sseg2disp" *) 
module pr1hp_0_sseg2disp
   (an,
    sseg,
    rst_n,
    clk100,
    bin);
  output [7:0]an;
  output [6:0]sseg;
  input rst_n;
  input clk100;
  input [7:0]bin;

  wire [7:0]an;
  wire \an[3]_i_1_n_0 ;
  wire \an[4]_i_1_n_0 ;
  wire \an[5]_i_1_n_0 ;
  wire \an[6]_i_1_n_0 ;
  wire \an[7]_i_1_n_0 ;
  wire \an[7]_i_2_n_0 ;
  wire an_count;
  wire \an_count[0]_i_1_n_0 ;
  wire \an_count[1]_i_1_n_0 ;
  wire \an_count[2]_i_1_n_0 ;
  wire \an_count[2]_i_3_n_0 ;
  wire \an_count[2]_i_4_n_0 ;
  wire \an_count[2]_i_5_n_0 ;
  wire \an_count_reg_n_0_[0] ;
  wire \an_count_reg_n_0_[1] ;
  wire \an_count_reg_n_0_[2] ;
  wire [7:0]bin;
  wire clk100;
  wire \refresh_count[0]_i_1_n_0 ;
  wire \refresh_count[0]_i_3_n_0 ;
  wire [16:0]refresh_count_reg;
  wire \refresh_count_reg[0]_i_2_n_0 ;
  wire \refresh_count_reg[0]_i_2_n_1 ;
  wire \refresh_count_reg[0]_i_2_n_2 ;
  wire \refresh_count_reg[0]_i_2_n_3 ;
  wire \refresh_count_reg[0]_i_2_n_4 ;
  wire \refresh_count_reg[0]_i_2_n_5 ;
  wire \refresh_count_reg[0]_i_2_n_6 ;
  wire \refresh_count_reg[0]_i_2_n_7 ;
  wire \refresh_count_reg[12]_i_1_n_0 ;
  wire \refresh_count_reg[12]_i_1_n_1 ;
  wire \refresh_count_reg[12]_i_1_n_2 ;
  wire \refresh_count_reg[12]_i_1_n_3 ;
  wire \refresh_count_reg[12]_i_1_n_4 ;
  wire \refresh_count_reg[12]_i_1_n_5 ;
  wire \refresh_count_reg[12]_i_1_n_6 ;
  wire \refresh_count_reg[12]_i_1_n_7 ;
  wire \refresh_count_reg[16]_i_1_n_7 ;
  wire \refresh_count_reg[4]_i_1_n_0 ;
  wire \refresh_count_reg[4]_i_1_n_1 ;
  wire \refresh_count_reg[4]_i_1_n_2 ;
  wire \refresh_count_reg[4]_i_1_n_3 ;
  wire \refresh_count_reg[4]_i_1_n_4 ;
  wire \refresh_count_reg[4]_i_1_n_5 ;
  wire \refresh_count_reg[4]_i_1_n_6 ;
  wire \refresh_count_reg[4]_i_1_n_7 ;
  wire \refresh_count_reg[8]_i_1_n_0 ;
  wire \refresh_count_reg[8]_i_1_n_1 ;
  wire \refresh_count_reg[8]_i_1_n_2 ;
  wire \refresh_count_reg[8]_i_1_n_3 ;
  wire \refresh_count_reg[8]_i_1_n_4 ;
  wire \refresh_count_reg[8]_i_1_n_5 ;
  wire \refresh_count_reg[8]_i_1_n_6 ;
  wire \refresh_count_reg[8]_i_1_n_7 ;
  wire rst_n;
  wire [6:0]sseg;
  wire \sseg[1]_i_1_n_0 ;
  wire \sseg[1]_i_3_n_0 ;
  wire \sseg[1]_i_4_n_0 ;
  wire \sseg[1]_i_5_n_0 ;
  wire \sseg[1]_i_6_n_0 ;
  wire \sseg[1]_i_7_n_0 ;
  wire \sseg[1]_i_8_n_0 ;
  wire \sseg[2]_i_1_n_0 ;
  wire \sseg[2]_i_3_n_0 ;
  wire \sseg[2]_i_4_n_0 ;
  wire \sseg[2]_i_5_n_0 ;
  wire \sseg[2]_i_6_n_0 ;
  wire \sseg[2]_i_7_n_0 ;
  wire \sseg[2]_i_8_n_0 ;
  wire \sseg[3]_i_1_n_0 ;
  wire \sseg[3]_i_3_n_0 ;
  wire \sseg[3]_i_4_n_0 ;
  wire \sseg[3]_i_5_n_0 ;
  wire \sseg[4]_i_1_n_0 ;
  wire \sseg[4]_i_3_n_0 ;
  wire \sseg[4]_i_4_n_0 ;
  wire \sseg[4]_i_5_n_0 ;
  wire \sseg[4]_i_6_n_0 ;
  wire \sseg[4]_i_7_n_0 ;
  wire \sseg[5]_i_1_n_0 ;
  wire \sseg[5]_i_3_n_0 ;
  wire \sseg[5]_i_4_n_0 ;
  wire \sseg[5]_i_5_n_0 ;
  wire \sseg[5]_i_6_n_0 ;
  wire \sseg[6]_i_1_n_0 ;
  wire \sseg[6]_i_2_n_0 ;
  wire \sseg[6]_i_3_n_0 ;
  wire \sseg[6]_i_4_n_0 ;
  wire \sseg[6]_i_5_n_0 ;
  wire \sseg[7]_i_10_n_0 ;
  wire \sseg[7]_i_1_n_0 ;
  wire \sseg[7]_i_3_n_0 ;
  wire \sseg[7]_i_4_n_0 ;
  wire \sseg[7]_i_5_n_0 ;
  wire \sseg[7]_i_6_n_0 ;
  wire \sseg[7]_i_7_n_0 ;
  wire \sseg[7]_i_8_n_0 ;
  wire \sseg[7]_i_9_n_0 ;
  wire \sseg_reg[1]_i_2_n_0 ;
  wire \sseg_reg[2]_i_2_n_0 ;
  wire \sseg_reg[3]_i_2_n_0 ;
  wire \sseg_reg[4]_i_2_n_0 ;
  wire \sseg_reg[5]_i_2_n_0 ;
  wire \sseg_reg[7]_i_2_n_0 ;
  wire [3:0]\NLW_refresh_count_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_refresh_count_reg[16]_i_1_O_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h8)) 
    \an[3]_i_1 
       (.I0(\an_count_reg_n_0_[2] ),
        .I1(rst_n),
        .O(\an[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \an[4]_i_1 
       (.I0(\an_count_reg_n_0_[1] ),
        .I1(\an_count_reg_n_0_[0] ),
        .O(\an[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \an[5]_i_1 
       (.I0(\an_count_reg_n_0_[1] ),
        .I1(\an_count_reg_n_0_[0] ),
        .O(\an[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \an[6]_i_1 
       (.I0(\an_count_reg_n_0_[0] ),
        .I1(\an_count_reg_n_0_[1] ),
        .O(\an[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \an[7]_i_1 
       (.I0(rst_n),
        .I1(\an_count_reg_n_0_[2] ),
        .O(\an[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \an[7]_i_2 
       (.I0(\an_count_reg_n_0_[1] ),
        .I1(\an_count_reg_n_0_[0] ),
        .O(\an[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \an_count[0]_i_1 
       (.I0(\an_count_reg_n_0_[0] ),
        .I1(an_count),
        .I2(rst_n),
        .O(\an_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6A00)) 
    \an_count[1]_i_1 
       (.I0(\an_count_reg_n_0_[1] ),
        .I1(an_count),
        .I2(\an_count_reg_n_0_[0] ),
        .I3(rst_n),
        .O(\an_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAA0000)) 
    \an_count[2]_i_1 
       (.I0(\an_count_reg_n_0_[2] ),
        .I1(an_count),
        .I2(\an_count_reg_n_0_[0] ),
        .I3(\an_count_reg_n_0_[1] ),
        .I4(rst_n),
        .O(\an_count[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000200)) 
    \an_count[2]_i_2 
       (.I0(\an_count[2]_i_3_n_0 ),
        .I1(\an_count[2]_i_4_n_0 ),
        .I2(\an_count[2]_i_5_n_0 ),
        .I3(refresh_count_reg[4]),
        .I4(refresh_count_reg[5]),
        .I5(refresh_count_reg[14]),
        .O(an_count));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    \an_count[2]_i_3 
       (.I0(refresh_count_reg[6]),
        .I1(refresh_count_reg[0]),
        .I2(refresh_count_reg[8]),
        .I3(refresh_count_reg[9]),
        .I4(refresh_count_reg[16]),
        .I5(refresh_count_reg[10]),
        .O(\an_count[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \an_count[2]_i_4 
       (.I0(refresh_count_reg[7]),
        .I1(refresh_count_reg[12]),
        .I2(refresh_count_reg[1]),
        .I3(refresh_count_reg[13]),
        .O(\an_count[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \an_count[2]_i_5 
       (.I0(refresh_count_reg[2]),
        .I1(refresh_count_reg[11]),
        .I2(refresh_count_reg[15]),
        .I3(refresh_count_reg[3]),
        .O(\an_count[2]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \an_count_reg[0] 
       (.C(clk100),
        .CE(1'b1),
        .D(\an_count[0]_i_1_n_0 ),
        .Q(\an_count_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \an_count_reg[1] 
       (.C(clk100),
        .CE(1'b1),
        .D(\an_count[1]_i_1_n_0 ),
        .Q(\an_count_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \an_count_reg[2] 
       (.C(clk100),
        .CE(1'b1),
        .D(\an_count[2]_i_1_n_0 ),
        .Q(\an_count_reg_n_0_[2] ),
        .R(1'b0));
  FDSE \an_reg[0] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[4]_i_1_n_0 ),
        .Q(an[0]),
        .S(\an[3]_i_1_n_0 ));
  FDSE \an_reg[1] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[5]_i_1_n_0 ),
        .Q(an[1]),
        .S(\an[3]_i_1_n_0 ));
  FDSE \an_reg[2] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[6]_i_1_n_0 ),
        .Q(an[2]),
        .S(\an[3]_i_1_n_0 ));
  FDSE \an_reg[3] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[7]_i_2_n_0 ),
        .Q(an[3]),
        .S(\an[3]_i_1_n_0 ));
  FDSE \an_reg[4] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[4]_i_1_n_0 ),
        .Q(an[4]),
        .S(\an[7]_i_1_n_0 ));
  FDSE \an_reg[5] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[5]_i_1_n_0 ),
        .Q(an[5]),
        .S(\an[7]_i_1_n_0 ));
  FDSE \an_reg[6] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[6]_i_1_n_0 ),
        .Q(an[6]),
        .S(\an[7]_i_1_n_0 ));
  FDSE \an_reg[7] 
       (.C(clk100),
        .CE(rst_n),
        .D(\an[7]_i_2_n_0 ),
        .Q(an[7]),
        .S(\an[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \refresh_count[0]_i_1 
       (.I0(an_count),
        .I1(rst_n),
        .O(\refresh_count[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \refresh_count[0]_i_3 
       (.I0(refresh_count_reg[0]),
        .O(\refresh_count[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[0] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[0]_i_2_n_7 ),
        .Q(refresh_count_reg[0]),
        .R(\refresh_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\refresh_count_reg[0]_i_2_n_0 ,\refresh_count_reg[0]_i_2_n_1 ,\refresh_count_reg[0]_i_2_n_2 ,\refresh_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\refresh_count_reg[0]_i_2_n_4 ,\refresh_count_reg[0]_i_2_n_5 ,\refresh_count_reg[0]_i_2_n_6 ,\refresh_count_reg[0]_i_2_n_7 }),
        .S({refresh_count_reg[3:1],\refresh_count[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[10] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[8]_i_1_n_5 ),
        .Q(refresh_count_reg[10]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[11] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[8]_i_1_n_4 ),
        .Q(refresh_count_reg[11]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[12] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[12]_i_1_n_7 ),
        .Q(refresh_count_reg[12]),
        .R(\refresh_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_count_reg[12]_i_1 
       (.CI(\refresh_count_reg[8]_i_1_n_0 ),
        .CO({\refresh_count_reg[12]_i_1_n_0 ,\refresh_count_reg[12]_i_1_n_1 ,\refresh_count_reg[12]_i_1_n_2 ,\refresh_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_count_reg[12]_i_1_n_4 ,\refresh_count_reg[12]_i_1_n_5 ,\refresh_count_reg[12]_i_1_n_6 ,\refresh_count_reg[12]_i_1_n_7 }),
        .S(refresh_count_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[13] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[12]_i_1_n_6 ),
        .Q(refresh_count_reg[13]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[14] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[12]_i_1_n_5 ),
        .Q(refresh_count_reg[14]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[15] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[12]_i_1_n_4 ),
        .Q(refresh_count_reg[15]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[16] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[16]_i_1_n_7 ),
        .Q(refresh_count_reg[16]),
        .R(\refresh_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_count_reg[16]_i_1 
       (.CI(\refresh_count_reg[12]_i_1_n_0 ),
        .CO(\NLW_refresh_count_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_refresh_count_reg[16]_i_1_O_UNCONNECTED [3:1],\refresh_count_reg[16]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,refresh_count_reg[16]}));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[1] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[0]_i_2_n_6 ),
        .Q(refresh_count_reg[1]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[2] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[0]_i_2_n_5 ),
        .Q(refresh_count_reg[2]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[3] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[0]_i_2_n_4 ),
        .Q(refresh_count_reg[3]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[4] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[4]_i_1_n_7 ),
        .Q(refresh_count_reg[4]),
        .R(\refresh_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_count_reg[4]_i_1 
       (.CI(\refresh_count_reg[0]_i_2_n_0 ),
        .CO({\refresh_count_reg[4]_i_1_n_0 ,\refresh_count_reg[4]_i_1_n_1 ,\refresh_count_reg[4]_i_1_n_2 ,\refresh_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_count_reg[4]_i_1_n_4 ,\refresh_count_reg[4]_i_1_n_5 ,\refresh_count_reg[4]_i_1_n_6 ,\refresh_count_reg[4]_i_1_n_7 }),
        .S(refresh_count_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[5] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[4]_i_1_n_6 ),
        .Q(refresh_count_reg[5]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[6] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[4]_i_1_n_5 ),
        .Q(refresh_count_reg[6]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[7] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[4]_i_1_n_4 ),
        .Q(refresh_count_reg[7]),
        .R(\refresh_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[8] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[8]_i_1_n_7 ),
        .Q(refresh_count_reg[8]),
        .R(\refresh_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_count_reg[8]_i_1 
       (.CI(\refresh_count_reg[4]_i_1_n_0 ),
        .CO({\refresh_count_reg[8]_i_1_n_0 ,\refresh_count_reg[8]_i_1_n_1 ,\refresh_count_reg[8]_i_1_n_2 ,\refresh_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_count_reg[8]_i_1_n_4 ,\refresh_count_reg[8]_i_1_n_5 ,\refresh_count_reg[8]_i_1_n_6 ,\refresh_count_reg[8]_i_1_n_7 }),
        .S(refresh_count_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_count_reg[9] 
       (.C(clk100),
        .CE(1'b1),
        .D(\refresh_count_reg[8]_i_1_n_6 ),
        .Q(refresh_count_reg[9]),
        .R(\refresh_count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFCFFBBBBFCFF8888)) 
    \sseg[1]_i_1 
       (.I0(\sseg_reg[1]_i_2_n_0 ),
        .I1(\an_count_reg_n_0_[0] ),
        .I2(\sseg[1]_i_3_n_0 ),
        .I3(bin[7]),
        .I4(\an_count_reg_n_0_[1] ),
        .I5(\sseg[1]_i_4_n_0 ),
        .O(\sseg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0F1F)) 
    \sseg[1]_i_3 
       (.I0(bin[5]),
        .I1(bin[3]),
        .I2(bin[6]),
        .I3(bin[4]),
        .O(\sseg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \sseg[1]_i_4 
       (.I0(\sseg[1]_i_7_n_0 ),
        .I1(\sseg[1]_i_8_n_0 ),
        .I2(bin[0]),
        .I3(\sseg[7]_i_7_n_0 ),
        .I4(bin[1]),
        .I5(\sseg[7]_i_8_n_0 ),
        .O(\sseg[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0626747000099111)) 
    \sseg[1]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[4]),
        .I5(bin[6]),
        .O(\sseg[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0675267000910991)) 
    \sseg[1]_i_6 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[2]),
        .I5(bin[6]),
        .O(\sseg[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h4969924992499692)) 
    \sseg[1]_i_7 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[2]),
        .I5(bin[6]),
        .O(\sseg[1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h2496692469244969)) 
    \sseg[1]_i_8 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[2]),
        .O(\sseg[1]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFCBBBBFFFC8888)) 
    \sseg[2]_i_1 
       (.I0(\sseg_reg[2]_i_2_n_0 ),
        .I1(\an_count_reg_n_0_[0] ),
        .I2(\sseg[2]_i_3_n_0 ),
        .I3(bin[7]),
        .I4(\an_count_reg_n_0_[1] ),
        .I5(\sseg[2]_i_4_n_0 ),
        .O(\sseg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hCCC80000)) 
    \sseg[2]_i_3 
       (.I0(bin[2]),
        .I1(bin[6]),
        .I2(bin[4]),
        .I3(bin[3]),
        .I4(bin[5]),
        .O(\sseg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \sseg[2]_i_4 
       (.I0(\sseg[2]_i_7_n_0 ),
        .I1(\sseg[2]_i_8_n_0 ),
        .I2(bin[0]),
        .I3(\sseg[7]_i_8_n_0 ),
        .I4(bin[1]),
        .I5(\sseg[7]_i_9_n_0 ),
        .O(\sseg[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6664998811199266)) 
    \sseg[2]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[2]),
        .I3(bin[3]),
        .I4(bin[4]),
        .I5(bin[6]),
        .O(\sseg[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h66D91196669819B6)) 
    \sseg[2]_i_6 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[2]),
        .O(\sseg[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h69DBDB966D6969DB)) 
    \sseg[2]_i_7 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[6]),
        .I4(bin[2]),
        .I5(bin[4]),
        .O(\sseg[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hB6966DB66DB6696D)) 
    \sseg[2]_i_8 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[2]),
        .O(\sseg[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFCBBFCBBFCBBFC88)) 
    \sseg[3]_i_1 
       (.I0(\sseg_reg[3]_i_2_n_0 ),
        .I1(\an_count_reg_n_0_[0] ),
        .I2(\sseg[7]_i_3_n_0 ),
        .I3(\an_count_reg_n_0_[1] ),
        .I4(\sseg[3]_i_3_n_0 ),
        .I5(bin[0]),
        .O(\sseg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sseg[3]_i_3 
       (.I0(\sseg[7]_i_9_n_0 ),
        .I1(bin[1]),
        .I2(\sseg[7]_i_10_n_0 ),
        .O(\sseg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9EAC266F9296F664)) 
    \sseg[3]_i_4 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9EDBB6F6BE966FF6)) 
    \sseg[3]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[2]),
        .O(\sseg[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFAEFEFFFFAEAEA)) 
    \sseg[4]_i_1 
       (.I0(\an_count_reg_n_0_[2] ),
        .I1(\sseg_reg[4]_i_2_n_0 ),
        .I2(\an_count_reg_n_0_[0] ),
        .I3(\sseg[7]_i_3_n_0 ),
        .I4(\an_count_reg_n_0_[1] ),
        .I5(\sseg[4]_i_3_n_0 ),
        .O(\sseg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \sseg[4]_i_3 
       (.I0(\sseg[4]_i_6_n_0 ),
        .I1(\sseg[4]_i_7_n_0 ),
        .I2(bin[0]),
        .I3(\sseg[7]_i_9_n_0 ),
        .I4(bin[1]),
        .I5(\sseg[7]_i_10_n_0 ),
        .O(\sseg[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1EAC020F1216F040)) 
    \sseg[4]_i_4 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1E5380F03E160BD0)) 
    \sseg[4]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[2]),
        .O(\sseg[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h4DFBB24DB24DDFB2)) 
    \sseg[4]_i_6 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[2]),
        .I5(bin[6]),
        .O(\sseg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h24DFFB24FB244DFB)) 
    \sseg[4]_i_7 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[2]),
        .I5(bin[6]),
        .O(\sseg[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFC88FC88FCBBFC88)) 
    \sseg[5]_i_1 
       (.I0(\sseg_reg[5]_i_2_n_0 ),
        .I1(\an_count_reg_n_0_[0] ),
        .I2(\sseg[5]_i_3_n_0 ),
        .I3(\an_count_reg_n_0_[1] ),
        .I4(\sseg[5]_i_4_n_0 ),
        .I5(bin[0]),
        .O(\sseg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAA80000)) 
    \sseg[5]_i_3 
       (.I0(bin[6]),
        .I1(bin[4]),
        .I2(bin[3]),
        .I3(bin[5]),
        .I4(bin[7]),
        .O(\sseg[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \sseg[5]_i_4 
       (.I0(\sseg[7]_i_8_n_0 ),
        .I1(bin[1]),
        .I2(\sseg[7]_i_9_n_0 ),
        .O(\sseg[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6011401008000802)) 
    \sseg[5]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[6]),
        .I4(bin[2]),
        .I5(bin[4]),
        .O(\sseg[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6001401000000800)) 
    \sseg[5]_i_6 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[6]),
        .I4(bin[2]),
        .I5(bin[4]),
        .O(\sseg[5]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFE2FFFFFFE20000)) 
    \sseg[6]_i_1 
       (.I0(\sseg[6]_i_2_n_0 ),
        .I1(bin[1]),
        .I2(\sseg[6]_i_3_n_0 ),
        .I3(\an_count_reg_n_0_[1] ),
        .I4(\an_count_reg_n_0_[0] ),
        .I5(\sseg[6]_i_4_n_0 ),
        .O(\sseg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h80005A20000540A0)) 
    \sseg[6]_i_2 
       (.I0(bin[7]),
        .I1(bin[2]),
        .I2(bin[5]),
        .I3(bin[4]),
        .I4(bin[6]),
        .I5(bin[3]),
        .O(\sseg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8060806000680148)) 
    \sseg[6]_i_3 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[4]),
        .I3(bin[6]),
        .I4(bin[2]),
        .I5(bin[3]),
        .O(\sseg[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FCE230E2)) 
    \sseg[6]_i_4 
       (.I0(\sseg[6]_i_5_n_0 ),
        .I1(bin[1]),
        .I2(\sseg[7]_i_10_n_0 ),
        .I3(bin[0]),
        .I4(\sseg[7]_i_9_n_0 ),
        .I5(\an_count_reg_n_0_[1] ),
        .O(\sseg[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0420204992040420)) 
    \sseg[6]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFAEFEFFFFAEAEA)) 
    \sseg[7]_i_1 
       (.I0(\an_count_reg_n_0_[2] ),
        .I1(\sseg_reg[7]_i_2_n_0 ),
        .I2(\an_count_reg_n_0_[0] ),
        .I3(\sseg[7]_i_3_n_0 ),
        .I4(\an_count_reg_n_0_[1] ),
        .I5(\sseg[7]_i_4_n_0 ),
        .O(\sseg[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4920004900499200)) 
    \sseg[7]_i_10 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[4]),
        .I4(bin[2]),
        .I5(bin[6]),
        .O(\sseg[7]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h5A5A5A4A0A0A0AAA)) 
    \sseg[7]_i_3 
       (.I0(bin[7]),
        .I1(bin[2]),
        .I2(bin[6]),
        .I3(bin[4]),
        .I4(bin[3]),
        .I5(bin[5]),
        .O(\sseg[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \sseg[7]_i_4 
       (.I0(\sseg[7]_i_7_n_0 ),
        .I1(\sseg[7]_i_8_n_0 ),
        .I2(bin[0]),
        .I3(\sseg[7]_i_9_n_0 ),
        .I4(bin[1]),
        .I5(\sseg[7]_i_10_n_0 ),
        .O(\sseg[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0EAC020700007040)) 
    \sseg[7]_i_5 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0E2E000340007050)) 
    \sseg[7]_i_6 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0092920449000092)) 
    \sseg[7]_i_7 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[3]),
        .I3(bin[2]),
        .I4(bin[6]),
        .I5(bin[4]),
        .O(\sseg[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h2440022409904009)) 
    \sseg[7]_i_8 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[2]),
        .I3(bin[6]),
        .I4(bin[4]),
        .I5(bin[3]),
        .O(\sseg[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h9002099024400224)) 
    \sseg[7]_i_9 
       (.I0(bin[7]),
        .I1(bin[5]),
        .I2(bin[6]),
        .I3(bin[2]),
        .I4(bin[4]),
        .I5(bin[3]),
        .O(\sseg[7]_i_9_n_0 ));
  FDSE \sseg_reg[1] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[1]_i_1_n_0 ),
        .Q(sseg[0]),
        .S(\an[3]_i_1_n_0 ));
  MUXF7 \sseg_reg[1]_i_2 
       (.I0(\sseg[1]_i_5_n_0 ),
        .I1(\sseg[1]_i_6_n_0 ),
        .O(\sseg_reg[1]_i_2_n_0 ),
        .S(bin[1]));
  FDSE \sseg_reg[2] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[2]_i_1_n_0 ),
        .Q(sseg[1]),
        .S(\an[3]_i_1_n_0 ));
  MUXF7 \sseg_reg[2]_i_2 
       (.I0(\sseg[2]_i_5_n_0 ),
        .I1(\sseg[2]_i_6_n_0 ),
        .O(\sseg_reg[2]_i_2_n_0 ),
        .S(bin[1]));
  FDSE \sseg_reg[3] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[3]_i_1_n_0 ),
        .Q(sseg[2]),
        .S(\an[3]_i_1_n_0 ));
  MUXF7 \sseg_reg[3]_i_2 
       (.I0(\sseg[3]_i_4_n_0 ),
        .I1(\sseg[3]_i_5_n_0 ),
        .O(\sseg_reg[3]_i_2_n_0 ),
        .S(bin[1]));
  FDSE \sseg_reg[4] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[4]_i_1_n_0 ),
        .Q(sseg[3]),
        .S(1'b0));
  MUXF7 \sseg_reg[4]_i_2 
       (.I0(\sseg[4]_i_4_n_0 ),
        .I1(\sseg[4]_i_5_n_0 ),
        .O(\sseg_reg[4]_i_2_n_0 ),
        .S(bin[1]));
  FDSE \sseg_reg[5] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[5]_i_1_n_0 ),
        .Q(sseg[4]),
        .S(\an[3]_i_1_n_0 ));
  MUXF7 \sseg_reg[5]_i_2 
       (.I0(\sseg[5]_i_5_n_0 ),
        .I1(\sseg[5]_i_6_n_0 ),
        .O(\sseg_reg[5]_i_2_n_0 ),
        .S(bin[1]));
  FDSE \sseg_reg[6] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[6]_i_1_n_0 ),
        .Q(sseg[5]),
        .S(\an[3]_i_1_n_0 ));
  FDSE \sseg_reg[7] 
       (.C(clk100),
        .CE(rst_n),
        .D(\sseg[7]_i_1_n_0 ),
        .Q(sseg[6]),
        .S(1'b0));
  MUXF7 \sseg_reg[7]_i_2 
       (.I0(\sseg[7]_i_5_n_0 ),
        .I1(\sseg[7]_i_6_n_0 ),
        .O(\sseg_reg[7]_i_2_n_0 ),
        .S(bin[1]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
