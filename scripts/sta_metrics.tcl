# ESE 5700 Project 2 -- the timing numbers that go on the leaderboard.
# Sourced by scripts/tempus.tcl after the design is timed; the course's
# official sign-off run sources this same file, so your numbers and the
# official ones are computed the same way. Do not edit.
#
# Writes one "key value" pair per line:
#   clk_period             ns, from the SDC
#   setup_wns, hold_wns    worst slack (ns); positive means met
#   setup_tns, hold_tns    sum of negative endpoint slacks (ns), <= 0
#   setup_nvp, hold_nvp    number of violating endpoints
#   max_tran_nvp, max_cap_nvp, max_fanout_nvp   design-rule violations

proc p2_endpoint_slacks {early_late} {
  # Worst path to each endpoint (-nworst 1), every endpoint with slack <= 0.
  set paths [report_timing -$early_late -max_paths 100000 -nworst 1 \
                           -max_slack 0 -collection]
  set s {}
  foreach_in_collection p $paths { lappend s [get_property $p slack] }
  return $s
}

proc p2_worst_slack {early_late} {
  set p [report_timing -$early_late -max_paths 1 -collection]
  if {[sizeof_collection $p] == 0} { return 0.0 }
  return [get_property $p slack]
}

proc p2_drv_count {type} {
  set f [file tempfile tmp]
  close $f
  report_constraint -drv_violation_type $type -all_violators > $tmp
  set n 0
  set fh [open $tmp]
  while {[gets $fh line] >= 0} {
    # violator rows end in a negative slack column ("... -0.012 (VIOLATED)")
    if {[string match "*VIOLATED*" $line]} { incr n }
  }
  close $fh
  file delete $tmp
  return $n
}

proc p2_write_metrics {path} {
  set clk [get_property [get_clocks clk] period]
  set fh [open $path w]
  puts $fh "clk_period $clk"
  foreach {kind el} {setup late hold early} {
    set s [p2_endpoint_slacks $el]
    set tns 0.0
    foreach v $s { set tns [expr {$tns + $v}] }
    puts $fh [format "%s_wns %.4f" $kind [p2_worst_slack $el]]
    puts $fh [format "%s_tns %.4f" $kind $tns]
    puts $fh [format "%s_nvp %d"   $kind [llength $s]]
  }
  puts $fh "max_tran_nvp [p2_drv_count max_transition]"
  puts $fh "max_cap_nvp [p2_drv_count max_capacitance]"
  puts $fh "max_fanout_nvp [p2_drv_count max_fanout]"
  close $fh
}
