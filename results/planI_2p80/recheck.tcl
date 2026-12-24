restoreDesign out/db/route.enc.dat cmac_top
set_interactive_constraint_modes [all_constraint_modes -active]
foreach a {-early -late} {foreach e {-rise -fall} {set_clock_latency -source $a -max $e 0.0 [get_ports clk] -clock clk}}
file mkdir out/planI_recheck
foreach a {early late} {report_timing -$a -max_paths 3 -path_type full_clock -net > out/planI_recheck/$a.rpt}
exit
