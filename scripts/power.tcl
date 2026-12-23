# ESE 5700 Project 2 -- power of the routed design in Innovus.
#   make power   (after make pnr and make gls_power)
# The activity is out/cmac_gls.vcd: the power workload simulated on the
# routed netlist with SDF; the design instance is tb_cmac/dut.
# Complete the TODO section.
source scripts/setup.tcl
file mkdir $OUT/reports
restoreDesign $OUT/db/final.enc.dat $DESIGN

# ---- TODO(3.7): vector-based power analysis of the workload. Write the
# totals to $OUT/reports/signoff_power.rpt and the breakdowns 3.7 asks for
# to $OUT/reports/signoff_power_*.rpt.

exit
