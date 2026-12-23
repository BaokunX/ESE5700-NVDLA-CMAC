# ESE 5700 Project 2 -- technology and design setup shared by every tool script.
#
# The course GPDK is Cadence's GPDK045 with the gsclib045 standard cells, as
# installed on PARCC. Everything else reads these variables.

# ---- design
set DESIGN      cmac_top
set RTL_FILELIST rtl/filelist.f
set SDC_FILE    constraints/cmac_top.sdc
set OUT         out

# ---- the ONE sign-off corner, used for both setup and hold. gsclib045 has
# no typical library; its slow corner is 0.9 V, 125 C.
set CORNER      ss_0p90v_125c
set GSCLIB      /vast/projects/radway/cad-tools/pdks/gsclib045_all_v4.8/gsclib045
set LIB_DIR     $GSCLIB/timing
set LIB_FILES   [list $LIB_DIR/slow_vdd1v0_basicCells.lib]
set CELL_VERILOG $GSCLIB/verilog/slow_vdd1v0_basicCells.v

# ---- physical
# LEF_FILES and QRC_TECH: literal paths on one line each (signoff.sh reads them)
set LEF_FILES   [list /vast/projects/radway/cad-tools/pdks/gsclib045_all_v4.8/gsclib045/lef/gsclib045_tech.lef /vast/projects/radway/cad-tools/pdks/gsclib045_all_v4.8/gsclib045/lef/gsclib045_macro.lef]
set QRC_TECH    /vast/projects/radway/cad-tools/pdks/gpdk045_v_6_0/qrc/typical/qrcTechFile
set QRC_LAYERMAP scripts/qrc.layermap   ;# LEF layer names -> QRC_TECH layer names
set CELL_GDS    $GSCLIB/gds/gsclib045.gds
set GDS_MAP     /vast/projects/radway/cad-tools/pdks/gpdk045_v_6_0/soce/streamOut.map
set SITE        CoreSite
set PWR_NET     VDD
set GND_NET     VSS
set PWR_PIN     VDD
set GND_PIN     VSS
set FILLER_CELLS  [list FILL64 FILL32 FILL16 FILL8 FILL4 FILL2 FILL1]
set DONT_USE_CELLS [list]

# ---- clock period (ns): set CLK_PERIOD in constraints/cmac_top.sdc
file mkdir $OUT
