# ESE 5700 Project 2 -- place and route of cmac_top in Cadence Innovus.
#   make pnr                       all stages
#   make pnr STAGES="floorplan"    one stage at a time (each saves a database
#                                  in out/db/ and the next one restores it)
#
# Knobs (environment variables, all optional; set the floorplan ones on the
# floorplan stage -- later stages restore the database and inherit them):
#   PNR_UTIL=0.70        core utilization (std-cell area / core area)       (2.1)
#   PNR_AR=1.0           aspect ratio, core height / core width              (2.1)
#   PNR_PINS=lr          pin plan: lr = inputs left, outputs right           (2.1)
#                                  tb = inputs top,  outputs bottom
#                                  lrtb = inputs left+top, outputs right+bottom
#   PNR_MARGIN=10        core-to-die margin in um (room for the power ring)  (2.2)
#   PNR_RING_W=2         power ring width (um)                               (2.2)
#   PNR_STRIPE_W=1.0     power stripe width (um)                             (2.2)
#   PNR_STRIPE_PITCH=40  pitch between VDD/VSS stripe pairs (um)             (2.2)
#   PNR_SKEW=0.050       CTS target skew (ns)                                (2.4)
#   PNR_CLK_TRAN=0.100   CTS target clock transition (ns)                    (2.4)
#   PNR_TAG=name         copy this run's reports to out/runs/pnr_<name>/     (2.6)
# Example (2.6):  PNR_UTIL=0.6 PNR_AR=0.5 PNR_TAG=u60_ar05 make pnr
#
# Complete the TODO sections. Keep the database names and the outputs of
# the finish stage: make sta, make gls, make power and make submit read them.
source scripts/setup.tcl
file mkdir $OUT/reports $OUT/db

set STAGES [expr {[info exists env(STAGES)] && $env(STAGES) ne "" ?
                  $env(STAGES) : "floorplan place cts route finish"}]

proc knob {name default} {
  if {[info exists ::env($name)] && $::env($name) ne ""} { return $::env($name) }
  return $default
}
set UTIL      [knob PNR_UTIL 0.70]
set AR        [knob PNR_AR 1.0]
set PINS      [knob PNR_PINS lr]
set MARGIN    [knob PNR_MARGIN 10]
set RING_W    [knob PNR_RING_W 2]
set STRIPE_W  [knob PNR_STRIPE_W 1.0]
set STRIPE_P  [knob PNR_STRIPE_PITCH 40]
set SKEW      [knob PNR_SKEW 0.050]
set CLK_TRAN  [knob PNR_CLK_TRAN 0.100]
set TAG       [knob PNR_TAG ""]
set VCD       [knob PNR_VCD $OUT/cmac_rtl.vcd]
set RPT       $OUT/reports
puts "PNR-KNOBS stages=\{$STAGES\} util=$UTIL ar=$AR pins=$PINS margin=$MARGIN ring=$RING_W stripe_w=$STRIPE_W stripe_pitch=$STRIPE_P skew=$SKEW clk_tran=$CLK_TRAN tag=$TAG"

proc save_db {stage} {
  global OUT
  # saveDesign cannot replace an existing database on PARCC's file system
  # (Tcl's recursive delete fails there), so remove the old one first
  exec rm -rf $OUT/db/$stage.enc $OUT/db/$stage.enc.dat $OUT/db/$stage.enc.dat.tmp
  saveDesign $OUT/db/$stage.enc
}

proc restore_after {stage} {
  global OUT DESIGN
  restoreDesign $OUT/db/$stage.enc.dat $DESIGN
}

# A report that fails must not kill the run: wrap it, note it, keep going.
proc rpt {name cmd} {
  global RPT
  set f $RPT/$name.rpt
  if {[catch {uplevel #0 "$cmd > $f"} err]} {
    puts "PNR-WARNING report '$cmd' failed: $err"
    set fh [open $f w]; puts $fh "FAILED: $cmd\n$err"; close $fh
  }
}
proc pnr_try {cmd} {
  if {[catch {uplevel #0 $cmd} err]} { puts "PNR-WARNING '$cmd' failed: $err" }
}
proc ninsts {} { return [llength [dbGet top.insts]] }

# Timing summary (setup or hold) for the timing-by-stage table.
proc timing_summary {stage mode} {
  global RPT
  set flag [expr {$mode eq "hold" ? "-hold" : ""}]
  set opt  [dict get {floorplan -prePlace place -preCTS cts -postCTS route -postRoute} $stage]
  pnr_try "timeDesign $opt $flag -expandedViews -outDir $RPT/time_${stage}_$mode -prefix $stage"
  rpt timing_${stage}_$mode "report_timing [expr {$mode eq {hold} ? {-early} : {-late}}] -max_paths 20 -nworst 1"
}

proc power_report {stage} {
  global RPT VCD
  if {[file exists $VCD]} {
    pnr_try "read_activity_file -format VCD -scope tb_cmac/dut -reset $VCD"
  }
  pnr_try "set_power_output_dir $RPT/power_$stage"
  pnr_try "report_power -outfile $RPT/power_$stage.rpt"
  pnr_try "report_power -hierarchy all -outfile $RPT/power_hier_$stage.rpt"
}

setMultiCpuUsage -localCpu 8

# ======================================================== 1. floorplan
if {[lsearch $STAGES floorplan] >= 0} {
  set init_verilog   $OUT/$DESIGN.syn.v
  set init_top_cell  $DESIGN
  set init_lef_file  $LEF_FILES
  set init_mmmc_file scripts/mmmc.tcl
  set init_pwr_net   $PWR_NET
  set init_gnd_net   $GND_NET
  init_design
  setDesignMode -process 45

  # ---- TODO(2.1): core size and shape.
  # -r <height/width> <utilization> <left bottom right top core-to-die margins>
  floorPlan -site $SITE -r $AR $UTIL $MARGIN $MARGIN $MARGIN $MARGIN
    set core [lindex [dbGet top.fPlan.coreBox] 0]
  set die  [lindex [dbGet top.fPlan.box] 0]
  puts [format "PNR-FLOORPLAN core %.1f x %.1f um, die %.1f x %.1f um" \
        [expr {[lindex $core 2]-[lindex $core 0]}] [expr {[lindex $core 3]-[lindex $core 1]}] \
        [expr {[lindex $die 2]-[lindex $die 0]}]   [expr {[lindex $die 3]-[lindex $die 1]}]]

  # ---- TODO(2.1): pin placement.
  # Left/right edges take pins on a horizontal layer (Metal3), top/bottom on a
  # vertical one (Metal4). The datapath flows from the inputs (activation and
  # weight data, masks, control) through the MAC cells to the outputs, so by
  # default the inputs sit on one side and the outputs on the opposite side.
  set ins  [dbGet [dbGet -p top.terms.isInput 1].name]
  set outs [dbGet [dbGet -p top.terms.isOutput 1].name]
  puts "PNR-PINS [llength $ins] inputs, [llength $outs] outputs"
  setPinAssignMode -pinEditInBatch true
  switch -- $PINS {
    lr {
      editPin -side Left  -layer Metal3 -spreadType side -fixedPin 1 -pin $ins
      editPin -side Right -layer Metal3 -spreadType side -fixedPin 1 -pin $outs
    }
    tb {
      editPin -side Top    -layer Metal4 -spreadType side -fixedPin 1 -pin $ins
      editPin -side Bottom -layer Metal4 -spreadType side -fixedPin 1 -pin $outs
    }
    lrtb {
      set h [expr {[llength $ins] / 2}]
      editPin -side Left  -layer Metal3 -spreadType side -fixedPin 1 -pin [lrange $ins 0 [expr {$h-1}]]
      editPin -side Top   -layer Metal4 -spreadType side -fixedPin 1 -pin [lrange $ins $h end]
      set h [expr {[llength $outs] / 2}]
      editPin -side Right  -layer Metal3 -spreadType side -fixedPin 1 -pin [lrange $outs 0 [expr {$h-1}]]
      editPin -side Bottom -layer Metal4 -spreadType side -fixedPin 1 -pin [lrange $outs $h end]
    }
    default { error "PNR_PINS must be lr, tb or lrtb (got $PINS)" }
  }
  setPinAssignMode -pinEditInBatch false
  rpt fp_pins {checkPinAssignment}

  # ---- TODO(2.2): power and ground connections and the power grid.
  # Cell rails on Metal1 (followpins), a core ring and a mesh of stripes on the
  # two top layers: Metal9 horizontal, Metal8 vertical. Size RING_W,
  # STRIPE_W and STRIPE_P from the IR-drop hand estimate (2.2).
  globalNetConnect $PWR_NET -type pgpin -pin $PWR_PIN -inst * -override
  globalNetConnect $GND_NET -type pgpin -pin $GND_PIN -inst * -override
  globalNetConnect $PWR_NET -type tiehi -inst *
  globalNetConnect $GND_NET -type tielo -inst *

  addRing -nets [list $PWR_NET $GND_NET] -type core_rings -follow core \
          -layer {top Metal9 bottom Metal9 left Metal8 right Metal8} \
          -width $RING_W -spacing 1.5 -offset 1.5
  addStripe -nets [list $PWR_NET $GND_NET] -layer Metal8 -direction vertical \
            -width $STRIPE_W -spacing 1.5 -set_to_set_distance $STRIPE_P \
            -start_from left -start_offset [expr {$STRIPE_P / 2.0}]
  addStripe -nets [list $PWR_NET $GND_NET] -layer Metal9 -direction horizontal \
            -width $STRIPE_W -spacing 1.5 -set_to_set_distance $STRIPE_P \
            -start_from bottom -start_offset [expr {$STRIPE_P / 2.0}]
  sroute -connect {corePin} -nets [list $PWR_NET $GND_NET] \
         -layerChangeRange {Metal1 Metal9} -allowLayerChange 1 \
         -targetViaLayerRange {Metal1 Metal9}
  rpt fp_pg_connectivity {verifyConnectivity -net [list $PWR_NET $GND_NET] -noAntenna}
  rpt fp_check {checkFPlan}

  save_db floorplan
}

# ======================================================== 2. placement
if {[lsearch $STAGES place] >= 0} {
  if {[lsearch $STAGES floorplan] < 0} { restore_after floorplan }

  # ---- TODO(2.3): placement and pre-CTS optimization; reports.
  # Clocks are ideal until CTS. place_opt_design = global/detail placement
  # plus pre-CTS timing optimization (sizing, buffering, restructuring).
  setPlaceMode -place_global_place_io_pins false
place_opt_design -out_dir $RPT/place_opt

# Check placement before legalization
rpt place_check_before {checkPlace}

# Legalize standard cells
refinePlace

# Check placement after legalization
rpt place_check {checkPlace}
  rpt place_density {reportDensityMap}
  pnr_try "earlyGlobalRoute"
  rpt place_congestion {reportCongestion -hotSpot -overflow}
  timing_summary place setup
  rpt place_area {report_area}

  save_db place
}

# ======================================================== 3. clock tree
if {[lsearch $STAGES cts] >= 0} {
  if {[lsearch $STAGES place] < 0} { restore_after place }

  # ---- TODO(2.4): clock-tree synthesis and post-CTS optimization; reports.
  # Targets: skew well inside the 50 ps setup uncertainty already in the SDC,
  # clock transition below the design's max_transition (0.15 ns).
  set_ccopt_property buffer_cells   {CLKBUFX2 CLKBUFX3 CLKBUFX4 CLKBUFX6 CLKBUFX8 CLKBUFX12 CLKBUFX16 CLKBUFX20}
  set_ccopt_property inverter_cells {CLKINVX2 CLKINVX3 CLKINVX4 CLKINVX6 CLKINVX8 CLKINVX12 CLKINVX16 CLKINVX20}
  set_ccopt_property use_inverters  auto
set_ccopt_property override_minimum_skew_target true
  set_ccopt_property target_skew      $SKEW
  set_ccopt_property target_max_trans $CLK_TRAN
  create_ccopt_clock_tree_spec -file $RPT/ccopt_spec.tcl
# ==================================================
# Skew1: Delay MAC R1 clock arrival by 100 ps
# ==================================================

set R1_cells [get_cells -hierarchical *retime_s1_*reg*]

set R1_count [sizeof_collection $R1_cells]

puts "SKEW-INFO R1 cells = $R1_count"

if {$R1_count != 524} {
    error "Unexpected R1 register count"
}

set skew_count 0
set local_count 0

foreach_in_collection cell $R1_cells {

    set name [get_object_name $cell]

    set pin "${name}/CK"

    set ck [get_pins $pin]

    if {[sizeof_collection $ck] != 1} {
        error "Clock pin not found: $pin"
    }

    if {$name eq "u_core_u_mac_1/retime_s1_45_reg"} {
        set_ccopt_property insertion_delay -0.210 -pin $pin
        puts "LOCAL-SKEW: $pin = -0.210 ns"
        incr local_count
    } elseif {$name eq "u_core_u_mac_3/retime_s1_9_reg" ||
              $name eq "u_core_u_mac_3/retime_s1_112_reg" ||
              $name eq "u_core_u_mac_2/retime_s1_112_reg"} {
        set_ccopt_property insertion_delay -0.180 -pin $pin
        puts "LOCAL-SKEW: $pin = -0.180 ns"
        incr local_count
    } else {
        set_ccopt_property insertion_delay -0.150 -pin $pin
    }

    incr skew_count
}

puts "SKEW-INFO configured pins = $skew_count"
puts "SKEW-INFO default = -0.150 ns"
puts "SKEW-INFO local_count = $local_count"
if {$local_count != 4} { error "Local skew target mismatch" }

# ==================================================
  # place_opt_design leaves a PODv2 database, which needs clock_opt_design
  # (CTS + post-CTS setup optimization) instead of ccopt_design.
  clock_opt_design
set_interactive_constraint_modes func
set_propagated_clock [all_clocks]

  rpt cts_clock_trees {report_ccopt_clock_trees}
  rpt cts_skew_groups {report_ccopt_skew_groups}
  rpt cts_hold_before_fix {report_timing -early -max_paths 50 -nworst 1 -path_type summary}

  # Hold fixing: count and list what it inserts (2.4).
  set n0 [ninsts]
  optDesign -postCTS -hold -outDir $RPT/opt_cts_hold
  set n1 [ninsts]
  set fh [open $RPT/cts_hold_fix.rpt w]
  puts $fh "instances before hold fixing: $n0"
  puts $fh "instances after  hold fixing: $n1"
  puts $fh "inserted by hold fixing:      [expr {$n1 - $n0}]"
  set phc [dbGet -p top.insts.name FE_PHC*]
  if {$phc ne "0x0"} {
    puts $fh "\nhold-fix cells (FE_PHC*):"
    foreach p $phc { puts $fh "  [dbGet $p.name]  [dbGet $p.cell.name]" }
  }
  close $fh
  timing_summary cts setup
  timing_summary cts hold
  power_report cts

  save_db cts
}

# ======================================================== 4. routing
if {[lsearch $STAGES route] >= 0} {
  if {[lsearch $STAGES cts] < 0} { restore_after cts }

  # ---- TODO(2.5): routing and post-route optimization; reports.
  # SI-driven routing and post-route SI optimization need on-chip-variation
  # analysis mode (one view, early/late from the same corner; CPPR removes
  # the common clock path pessimism).
  setAnalysisMode -analysisType onChipVariation -cppr both
  setNanoRouteMode -routeWithTimingDriven true -routeWithSiDriven true \
                   -drouteFixAntenna true -routeInsertAntennaDiode true
set_propagated_clock [all_clocks]
  routeDesign
  setExtractRCMode -engine postRoute
  set n0 [ninsts]
  optDesign -postRoute -setup -hold -outDir $RPT/opt_route
report_timing -late -max_paths 10 -path_type full_clock > $RPT/route_full_clock.rpt
  set fh [open $RPT/route_opt.rpt w]
  puts $fh "instances added by post-route optimization: [expr {[ninsts] - $n0}]"
  close $fh
  timing_summary route setup
  timing_summary route hold
  power_report route

  save_db route
}

# ======================================================== 5. finish + export
if {[lsearch $STAGES finish] >= 0} {
  if {[lsearch $STAGES route] < 0} { restore_after route }

  # ---- TODO(2.5): finish the layout and run the physical checks.
  addFiller -cell $FILLER_CELLS -prefix FILLER
  ecoRoute
  verify_drc -report $RPT/verify_drc.rpt -limit 100000
  verifyConnectivity -report $RPT/verify_connectivity.rpt
  verifyProcessAntenna -report $RPT/verify_antenna.rpt
  pnr_try "summaryReport -noHtml -outfile $RPT/summary.rpt"
  timing_summary route setup
  timing_summary route hold

  # ---- TODO(3.1): parasitic extraction for sign-off, written as SPEF.
  #   -> $OUT/$DESIGN.spef
  # The QRC deck names its layers differently from the LEF; QRC_LAYERMAP
  # (scripts/setup.tcl) is the map between them.
  # 3.1: Save the implementation RC estimate for the finished layout.
  rcOut -rc_corner rc_typ -spef $OUT/$DESIGN.innovus.spef

  # Extract sign-off RC on the same layout using the course layer map.
  setExtractRCMode -engine postRoute -effortLevel signoff \
                   -lefTechFileMap $QRC_LAYERMAP
  extractRC
  rcOut -rc_corner rc_typ -spef $OUT/$DESIGN.spef
  summaryReport -noHtml -outfile $OUT/reports/summary.rpt   ;# core area for make submit
  saveNetlist $OUT/$DESIGN.pnr.v
  saveNetlist $OUT/$DESIGN.pnr.lvs.v -includePowerGround -excludeLeafCell -flat
  defOut -floorplan -netlist -routing $OUT/$DESIGN.def
  streamOut $OUT/$DESIGN.gds -mapFile scripts/streamOut_lvs.map -merge $CELL_GDS -units 2000 -mode ALL
  save_db final
}

# ---- keep a tagged copy of this run's reports (2.6)
if {$TAG ne ""} {
  set d $OUT/runs/pnr_$TAG
  file mkdir $d
  foreach f [glob -nocomplain $RPT/*.rpt] { file copy -force $f $d }
  foreach sub [glob -nocomplain -type d $RPT/time_*] { exec cp -r $sub $d }
  puts "PNR-NOTE copied reports to $d"
}
exit
