source scripts/setup.tcl
file mkdir $OUT/reports
restoreDesign ../out/db/route.enc.dat $DESIGN
set_interactive_constraint_modes [all_constraint_modes -active]
source $SDC_FILE
set_propagated_clock [all_clocks]
setExtractRCMode -engine postRoute -effortLevel signoff -lefTechFileMap [file normalize $QRC_LAYERMAP]
extractRC
read_activity_file -format VCD -scope tb_cmac/dut -reset $OUT/cmac_gls.vcd
report_power -outfile $OUT/reports/signoff_power.rpt
report_power -hierarchy all -outfile $OUT/reports/signoff_power_hier.rpt
exit
