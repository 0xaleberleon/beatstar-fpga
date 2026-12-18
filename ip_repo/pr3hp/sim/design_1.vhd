--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
--Date        : Fri Mar 27 11:19:22 2026
--Host        : pcasic6 running 64-bit major release  (build 9200)
--Command     : generate_target design_1.bd
--Design      : design_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1 is
  port (
    b : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk100 : in STD_LOGIC;
    g : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync : out STD_LOGIC;
    note0_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note0_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note1_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note1_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note2_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note2_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note3_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note3_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    r : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rst_n : in STD_LOGIC;
    vsync : out STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_vgacontroller_0_0 is
  port (
    clk100 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    video_on : out STD_LOGIC;
    px_x : out STD_LOGIC_VECTOR ( 10 downto 0 );
    px_y : out STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  end component design_1_vgacontroller_0_0;
  component design_1_graphics_0_0 is
  port (
    clk100 : in STD_LOGIC;
    video_on : in STD_LOGIC;
    px_x : in STD_LOGIC_VECTOR ( 10 downto 0 );
    px_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note0_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note1_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note2_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note3_track : in STD_LOGIC_VECTOR ( 1 downto 0 );
    note0_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note1_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note2_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    note3_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    r : out STD_LOGIC_VECTOR ( 3 downto 0 );
    g : out STD_LOGIC_VECTOR ( 3 downto 0 );
    b : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component design_1_graphics_0_0;
  signal clk100_0_1 : STD_LOGIC;
  signal graphics_0_b : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal graphics_0_g : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal graphics_0_r : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal note0_track_0_1 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal note0_y_0_1 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal note1_track_0_1 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal note1_y_0_1 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal note2_track_0_1 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal note2_y_0_1 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal note3_track_0_1 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal note3_y_0_1 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal rst_n_0_1 : STD_LOGIC;
  signal vgacontroller_0_hsync : STD_LOGIC;
  signal vgacontroller_0_px_x : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal vgacontroller_0_px_y : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal vgacontroller_0_video_on : STD_LOGIC;
  signal vgacontroller_0_vsync : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 RST.RST_N RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME RST.RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW";
begin
  b(3 downto 0) <= graphics_0_b(3 downto 0);
  clk100_0_1 <= clk100;
  g(3 downto 0) <= graphics_0_g(3 downto 0);
  hsync <= vgacontroller_0_hsync;
  note0_track_0_1(1 downto 0) <= note0_track(1 downto 0);
  note0_y_0_1(10 downto 0) <= note0_y(10 downto 0);
  note1_track_0_1(1 downto 0) <= note1_track(1 downto 0);
  note1_y_0_1(10 downto 0) <= note1_y(10 downto 0);
  note2_track_0_1(1 downto 0) <= note2_track(1 downto 0);
  note2_y_0_1(10 downto 0) <= note2_y(10 downto 0);
  note3_track_0_1(1 downto 0) <= note3_track(1 downto 0);
  note3_y_0_1(10 downto 0) <= note3_y(10 downto 0);
  r(3 downto 0) <= graphics_0_r(3 downto 0);
  rst_n_0_1 <= rst_n;
  vsync <= vgacontroller_0_vsync;
graphics_0: component design_1_graphics_0_0
     port map (
      b(3 downto 0) => graphics_0_b(3 downto 0),
      clk100 => clk100_0_1,
      g(3 downto 0) => graphics_0_g(3 downto 0),
      note0_track(1 downto 0) => note0_track_0_1(1 downto 0),
      note0_y(10 downto 0) => note0_y_0_1(10 downto 0),
      note1_track(1 downto 0) => note1_track_0_1(1 downto 0),
      note1_y(10 downto 0) => note1_y_0_1(10 downto 0),
      note2_track(1 downto 0) => note2_track_0_1(1 downto 0),
      note2_y(10 downto 0) => note2_y_0_1(10 downto 0),
      note3_track(1 downto 0) => note3_track_0_1(1 downto 0),
      note3_y(10 downto 0) => note3_y_0_1(10 downto 0),
      px_x(10 downto 0) => vgacontroller_0_px_x(10 downto 0),
      px_y(10 downto 0) => vgacontroller_0_px_y(10 downto 0),
      r(3 downto 0) => graphics_0_r(3 downto 0),
      video_on => vgacontroller_0_video_on
    );
vgacontroller_0: component design_1_vgacontroller_0_0
     port map (
      clk100 => clk100_0_1,
      hsync => vgacontroller_0_hsync,
      px_x(10 downto 0) => vgacontroller_0_px_x(10 downto 0),
      px_y(10 downto 0) => vgacontroller_0_px_y(10 downto 0),
      rst_n => rst_n_0_1,
      video_on => vgacontroller_0_video_on,
      vsync => vgacontroller_0_vsync
    );
end STRUCTURE;
