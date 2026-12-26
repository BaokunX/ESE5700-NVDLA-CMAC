source scripts/setup.tcl
file mkdir $OUT/reports
restoreDesign ../out/db/route.enc.dat $DESIGN
set_interactive_constraint_modes [all_constraint_modes -active]
source $SDC_FILE
set_propagated_clock [all_clocks]
setExtractRCMode -engine postRoute -effortLevel signoff -lefTechFileMap [file normalize $QRC_LAYERMAP]
extractRC
rcOut -rc_corner rc_typ -spef $OUT/$DESIGN.spef
summaryReport -noHtml -outfile $OUT/reports/summary.rpt
saveNetlist $OUT/$DESIGN.pnr.v
exit
