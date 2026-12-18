# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct U:\vitis\beatstar\platform.tcl
# 
# OR launch xsct and run below command.
# source U:\vitis\beatstar\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {beatstar} -hw {U:\pr4\Vivado\beatstar_p\beatstar.xsa} -out {U:/vitis}
platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {empty_application}
platform generate -domains 
platform active {beatstar}
platform generate -quick
platform generate
platform active {beatstar}
platform config -updatehw {U:/pr4/Vivado/beatstar_p/beatstar.xsa}
platform generate -domains 
