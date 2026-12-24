restoreDesign out/db/route.enc.dat cmac_top
set root [dbGet -p top.nets.name FE_OFN2_rstn]
set terms [lsearch -all -inline -glob [dbGet $root.instTerms.name] *out_rt_pd_d1_reg*/RN]
puts "TARGET $terms"
if {[llength $terms] != 9 || [llength [dbGet $root.instTerms]] != 36} {error BAD_RESET_NET}
ecoAddRepeater -term [join $terms] -cell BUFX8 -name ECO_RST_PD -newNetName ECO_RST_PD_N -loc {188 113}
foreach n {FE_OFN2_rstn ECO_RST_PD_N} {puts "AFTER $n [llength [dbGet [dbGet -p top.nets.name $n].instTerms]]"}
ecoRoute
verify_drc -report drc.rpt -limit 100000
verifyConnectivity -report conn.rpt
verifyProcessAntenna -report ant.rpt
saveDesign out/db/fixed.enc
exit
