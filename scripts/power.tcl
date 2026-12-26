source scripts/setup.tcl

file mkdir $OUT/reports

# Restore Skew6 physical design
restoreDesign $OUT/db/final.enc.dat $DESIGN

# Apply final 2.81 ns constraints
set_interactive_constraint_modes [all_constraint_modes -active]
source $SDC_FILE
set_propagated_clock [all_clocks]

# Signoff RC extraction
setExtractRCMode -engine postRoute \
    -effortLevel signoff \
    -lefTechFileMap [file normalize $QRC_LAYERMAP]

extractRC

# Gate-level switching activity
read_activity_file -format VCD \
    -scope tb_cmac/dut \
    -reset $OUT/cmac_gls.vcd

# Total power
report_power \
    -outfile $OUT/reports/signoff_power.rpt

# Hierarchical power breakdown
report_power -hierarchy all \
    -outfile $OUT/reports/signoff_power_hier.rpt

exit
