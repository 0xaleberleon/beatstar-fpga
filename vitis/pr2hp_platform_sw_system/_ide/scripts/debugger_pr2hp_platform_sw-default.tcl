# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: U:\vitis\pr2hp_platform_sw_system\_ide\scripts\debugger_pr2hp_platform_sw-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source U:\vitis\pr2hp_platform_sw_system\_ide\scripts\debugger_pr2hp_platform_sw-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Nexys4DDR 210292744422A" && level==0 && jtag_device_ctx=="jsn-Nexys4DDR-210292744422A-13631093-0"}
fpga -file U:/vitis/pr2hp_platform_sw/_ide/bitstream/pr2hp_platform.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw U:/vitis/pr2hp_platform/export/pr2hp_platform/hw/pr2hp_platform.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow U:/vitis/pr2hp_platform_sw/Debug/pr2hp_platform_sw.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
