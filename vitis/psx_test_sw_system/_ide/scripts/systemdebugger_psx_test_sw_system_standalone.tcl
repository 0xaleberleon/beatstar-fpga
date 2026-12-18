# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: U:\vitis\psx_test_sw_system\_ide\scripts\systemdebugger_psx_test_sw_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source U:\vitis\psx_test_sw_system\_ide\scripts\systemdebugger_psx_test_sw_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Nexys4DDR 210292745144A" && level==0 && jtag_device_ctx=="jsn-Nexys4DDR-210292745144A-13631093-0"}
fpga -file U:/vitis/psx_test_sw/_ide/bitstream/psx_test.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw U:/vitis/psx_test/export/psx_test/hw/psx_test.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow U:/vitis/psx_test_sw/Debug/psx_test_sw.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
