# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct U:\vitis\pr2hp_platform\platform.tcl
# 
# OR launch xsct and run below command.
# source U:\vitis\pr2hp_platform\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {pr2hp_platform} -hw {U:\vitis\pr2hp_platform.xsa} -out {U:/vitis}
platform write
domain create -name {standalone_microblaze_mcs_0_microblaze_I} -display-name {standalone_microblaze_mcs_0_microblaze_I} -os {standalone} -proc {microblaze_mcs_0_microblaze_I} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {pr2hp_platform}
platform generate -quick
platform generate
