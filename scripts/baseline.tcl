# Read RTL switching activity
read_stimulus -file $OUT/cmac_rtl.vcd -dut_instance tb_cmac/dut

# Retiming configuration
switch -- $RETIME {
    none {}

    all {
        set_db design:$DESIGN .retime true
    }

    mac {
        set m [get_db modules *CMAC_CORE_mac*]

        if {$m eq ""} {
            error "No MAC module found"
        }

        set_db $m .retime true
        puts "SYN-INFO retiming enabled on $m"
    }

    default {
        error "Invalid SYN_RETIME"
    }
}

# Logic synthesis
# Logic synthesis
#set_db syn_generic_effort high
#set_db syn_map_effort high
#set_db syn_opt_effort high

syn_generic
syn_map
syn_opt

# Generate reports
report_qor > $OUT/reports/syn_qor.rpt
report_area > $OUT/reports/syn_area.rpt
report_gates > $OUT/reports/syn_gates.rpt
report_timing -max_paths 1 > $OUT/reports/syn_timing.rpt
report_timing -max_paths 20 > $OUT/reports/syn_timing_top20.rpt
report_power > $OUT/reports/syn_power.rpt

if {$CG} {
    report_clock_gating > $OUT/reports/syn_clock_gating.rpt
}
