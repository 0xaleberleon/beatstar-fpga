# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct U:\vitis\psx_test\platform.tcl
# 
# OR launch xsct and run below command.
# source U:\vitis\psx_test\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {psx_test} -hw {U:\pr7\pr7\vivado\pr7hp_psxtest\psx_test.xsa} -out {U:/vitis}
platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {empty_application}
platform generate -domains 
platform active {psx_test}
platform generate -quick
platform generate
platform write
