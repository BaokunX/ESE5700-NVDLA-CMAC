# ESE 5700 Project 2 -- one corner, one mode, one view. The same analysis
# view is used for setup and hold (single-corner sign-off).
# Read by Innovus (init_mmmc_file) after scripts/setup.tcl.
create_library_set -name libs_tt -timing $LIB_FILES
create_rc_corner   -name rc_typ -qx_tech_file $QRC_TECH -T 125
create_delay_corner -name dc_tt -library_set libs_tt -rc_corner rc_typ
create_constraint_mode -name func -sdc_files [list $SDC_FILE]
create_analysis_view -name view_tt -constraint_mode func -delay_corner dc_tt
set_analysis_view -setup [list view_tt] -hold [list view_tt]
