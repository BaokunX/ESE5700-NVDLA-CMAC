source scripts/setup.tcl

file mkdir $OUT/reports

# Restore Skew6 physical design
restoreDesign $OUT/db/final.enc.dat $DESIGN

# Apply final 2.81 ns constraints
set_interactive_constraint_modes [all_constraint_modes -active]
source $SDC_FILE
set_propagated_clock [all_clocks]
editChangeVia -from M6_M5_2x1_HV_W -to M6_M5_2x1_HV_E -at {31.9 139.175}
set RPT out/reports
  verify_drc -report $RPT/verify_drc.rpt -limit 100000
  verifyConnectivity -report $RPT/verify_connectivity.rpt
  verifyProcessAntenna -report $RPT/verify_antenna.rpt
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
saveDesign out/db/eco.enc
exit
