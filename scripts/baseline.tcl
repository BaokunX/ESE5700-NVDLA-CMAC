# Read RTL switching activity
read_stimulus -file $OUT/cmac_rtl.vcd -dut_instance tb_cmac/dut

# Logic synthesis
syn_generic
syn_map
syn_opt

# Generate reports
report_qor > $OUT/reports/syn_qor.rpt
report_area > $OUT/reports/syn_area.rpt
report_gates > $OUT/reports/syn_gates.rpt
report_timing -max_paths 1 > $OUT/reports/syn_timing.rpt
report_timing -max_paths 20 > $OUT/reports/syn_timing_top20.rpt
report_power > $OUT/reports/syn_power.rpt
