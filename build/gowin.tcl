# Gowin EDA build for NanoSys2 on the Tang Nano 20K  (UNTESTED - see README)
#   cd nanosys2 && gw_sh build/gowin.tcl
# Same file list and macros as build/build_oss.sh. The VHDL parts of the core (T65, POKEY,
# TMS5220) are used as the GHDL-converted Verilog in rtl/lib/vhdl_v, as in the open-source flow.
# Gowin EDA could instead compile rtl/lib's original VHDL directly; that has not been tried.
set proj [file normalize [file dirname [info script]]/..]

set_device GW2AR-LV18QN88C8/I7 -device_version C
set_option -synthesis_tool gowinsynthesis
set_option -top_module nanosys2
set_option -verilog_std sysv2017
set_option -output_base_name nanosys2
set_option -use_mspi_as_gpio 1
set_option -use_sspi_as_gpio 1
set_option -rw_check_on_ram 0
set_option -place_option 2
set_option -include_path "$proj"

# macros (build/defines.txt) as a header compiled ahead of everything
set fh [open "$proj/build/work_gowin_defines.vh" w]
set df [open "$proj/build/defines.txt" r]
while {[gets $df line] >= 0} {
    set line [string trim $line]
    if {$line eq ""} continue
    set kv [split $line "="]
    if {[llength $kv] == 1} { puts $fh "`define [lindex $kv 0]" } else { puts $fh "`define [lindex $kv 0] [join [lrange $kv 1 end] =]" }
}
close $df
close $fh
add_file -type verilog "$proj/build/work_gowin_defines.vh"

set fl [open "$proj/build/files.txt" r]
while {[gets $fl path] >= 0} {
    set path [string trim $path]
    if {$path eq "" || [string index $path 0] eq "#"} continue
    add_file -type verilog "$proj/$path"
}
close $fl
add_file -type cst "$proj/src/tangnano20k.cst"
# the menu text and font are read with $readmemh from the working directory
file copy -force "$proj/src/menu_text.hex" "$proj/src/font0.hex" [pwd]
run all
