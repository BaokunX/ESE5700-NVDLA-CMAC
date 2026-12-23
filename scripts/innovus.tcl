# ESE 5700 Project 2 -- place and route of cmac_top in Cadence Innovus.
#   make pnr                       all stages
#   make pnr STAGES="floorplan"    one stage at a time (each saves a database
#                                  in out/db/ and the next one restores it)
# Complete the TODO sections. Keep the database names and the outputs of
# the finish stage: make sta, make gls, make power and make submit read them.
source scripts/setup.tcl
file mkdir $OUT/reports $OUT/db

set STAGES [expr {[info exists env(STAGES)] && $env(STAGES) ne "" ?
                  $env(STAGES) : "floorplan place cts route finish"}]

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

# ======================================================== 1. floorplan
if {[lsearch $STAGES floorplan] >= 0} {
  set init_verilog   $OUT/$DESIGN.syn.v
  set init_top_cell  $DESIGN
  set init_lef_file  $LEF_FILES
  set init_mmmc_file scripts/mmmc.tcl
  set init_pwr_net   $PWR_NET
  set init_gnd_net   $GND_NET
  init_design

  # ---- TODO(2.1): core size and shape.

  # ---- TODO(2.1): pin placement.

  # ---- TODO(2.2): power and ground connections and the power grid.

  save_db floorplan
}

# ======================================================== 2. placement
if {[lsearch $STAGES place] >= 0} {
  if {[lsearch $STAGES floorplan] < 0} { restore_after floorplan }

  # ---- TODO(2.3): placement and pre-CTS optimization; reports.

  save_db place
}

# ======================================================== 3. clock tree
if {[lsearch $STAGES cts] >= 0} {
  if {[lsearch $STAGES place] < 0} { restore_after place }

  # ---- TODO(2.4): clock-tree synthesis and post-CTS optimization; reports.

  save_db cts
}

# ======================================================== 4. routing
if {[lsearch $STAGES route] >= 0} {
  if {[lsearch $STAGES cts] < 0} { restore_after cts }

  # ---- TODO(2.5): routing and post-route optimization; reports.

  save_db route
}

# ======================================================== 5. finish + export
if {[lsearch $STAGES finish] >= 0} {
  if {[lsearch $STAGES route] < 0} { restore_after route }

  # ---- TODO(2.5): finish the layout and run the physical checks.

  # ---- TODO(3.1): parasitic extraction for sign-off, written as SPEF.
  #   -> $OUT/$DESIGN.spef
  # The QRC deck names its layers differently from the LEF; QRC_LAYERMAP
  # (scripts/setup.tcl) is the map between them.

  saveNetlist $OUT/$DESIGN.pnr.v
  saveNetlist $OUT/$DESIGN.pnr.lvs.v -includePowerGround -excludeLeafCell
  defOut -floorplan -netlist -routing $OUT/$DESIGN.def
  streamOut $OUT/$DESIGN.gds -mapFile $GDS_MAP -merge $CELL_GDS -units 2000 -mode ALL
  save_db final
}
exit
