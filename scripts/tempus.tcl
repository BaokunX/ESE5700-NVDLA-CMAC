# ESE 5700 Project 2 -- sign-off static timing analysis in Cadence Tempus.
#   make sta
# Times the routed design (out/cmac_top.pnr.v, out/cmac_top.spef) at the
# single corner in scripts/setup.tcl, for both setup and hold. This run is
# your estimate of the official sign-off (handout 3.3).
# Complete the TODO sections. Keep the two outputs at the bottom: make gls
# reads the SDF, and make submit reads the metrics file.
source scripts/setup.tcl
file mkdir $OUT/reports
set R $OUT/reports

# ---- TODO(3.2): load the libraries, the routed netlist, the constraints
# and the parasitics, and set up the analysis.

# ---- TODO(3.2): reports for 3.2, written to $R/sta_*.rpt.

# ---- outputs
# Load the routed design, constraints, and Quantus parasitics.
read_lib $LIB_FILES
read_verilog $OUT/$DESIGN.pnr.v
set_top_module $DESIGN
read_sdc $SDC_FILE
read_spef $OUT/$DESIGN.spef
set_propagated_clock [all_clocks]
update_timing

# Save the worst setup and hold paths and the constraint checks.
report_timing -late  -max_paths 1 -path_type full_clock > $R/sta_setup.rpt
report_timing -early -max_paths 1 -path_type full_clock > $R/sta_hold.rpt
check_timing > $R/sta_check_timing.rpt
check_timing -verbose > $R/sta_check_timing_verbose.rpt
foreach type {max_transition max_capacitance max_fanout} {
    report_constraint -drv_violation_type $type -all_violators \
        > $R/sta_${type}.rpt
}
source scripts/sta_metrics.tcl
p2_write_metrics $R/sta_metrics.txt
write_sdf -version 3.0 -edges noedge -recompute_delay_calc $OUT/$DESIGN.sdf
exit
