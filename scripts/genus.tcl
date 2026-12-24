# ESE 5700 Project 2 -- logic synthesis of cmac_top in Cadence Genus.
#   make syn
# Complete the TODO sections. The rest of the kit reads the outputs at the
# bottom, so keep their names: out/cmac_top.syn.v (make gls0, make pnr),
# out/cmac_top.syn.sdc and out/lec.do (make lec).
source scripts/setup.tcl
file mkdir $OUT/reports

# ---- libraries
set_db init_lib_search_path $LIB_DIR
set_db library $LIB_FILES
set_db lef_library $LEF_FILES

# ---- read and elaborate the RTL named in rtl/filelist.f
set rtl_files {}
foreach line [split [read [open $RTL_FILELIST]] "\n"] {
  set line [string trim $line]
  if {$line ne "" && ![string match "//*" $line]} { lappend rtl_files $line }
}
# Optimization switches
set RETIME none
set CG 0

if {[info exists ::env(SYN_RETIME)]} {
    set RETIME $::env(SYN_RETIME)
}

if {[info exists ::env(SYN_CG)]} {
    set CG $::env(SYN_CG)
}

# Clock gating
if {$CG} {
    set_db lp_insert_clock_gating true
}

puts "SYN-INFO RETIME=$RETIME CG=$CG"
set_db hdl_language sv
read_hdl -define SYNTHESIS $rtl_files
elaborate $DESIGN
read_sdc $SDC_FILE

source scripts/baseline.tcl
# ---- TODO(1.2): synthesize the design to the library.

# ---- TODO(1.4): your synthesis-side optimizations. Record every setting
# you change in the ablation table.

# ---- TODO(1.2): reports for 1.2 to 1.4, written to $OUT/reports/syn_*.rpt.
# Power with activity needs the RTL power workload (make vcd writes
# $OUT/cmac_rtl.vcd; the design instance in the testbench is tb_cmac/dut).

# ---- outputs
write_hdl > $OUT/$DESIGN.syn.v
write_sdc > $OUT/$DESIGN.syn.sdc
write_do_lec -golden_design rtl -revised_design $OUT/$DESIGN.syn.v \
             -logfile $OUT/reports/lec.log > $OUT/lec.do
exit
