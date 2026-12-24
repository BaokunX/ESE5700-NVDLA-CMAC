restoreDesign out/db/fixed.enc.dat cmac_top
set_interactive_constraint_modes [all_constraint_modes -active]
foreach a {-early -late} {foreach e {-rise -fall} {set_clock_latency -source $a -max $e 0.0 [get_ports clk] -clock clk}}
file mkdir out/planI_recheck
foreach a {early late} {report_timing -$a -max_paths 3 -path_type full_clock -net > out/planI_recheck/$a.rpt}
timeDesign -postRoute -expandedViews -outDir audit -prefix fixed
foreach a {late early} {report_timing -$a -from [get_ports rstn] -max_paths 3 -path_type full_clock > out/planI_recheck/reset_$a.rpt}
report_ccopt_skew_groups > skew.rpt
report_power -outfile power.rpt
exit
