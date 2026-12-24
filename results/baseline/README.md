# ESE 5700 Project 2 | CMAC synthesis baseline

Starter kit revision `cff73aa`. Original CMAC RTL with DESIGNWARE_NOEXIST defined. No manual CSA rewrite or extra retiming. Values transcribed from the December 23 RTL simulation and Genus reports.

## RTL simulation

Xcelium, seed 1, 400 stripes. PASS. The DUT produced all 3,342 expected beats with a fixed 9-cycle latency. The testbench counted 54,090 nonzero MACs.

## Genus synthesis

Slow corner, 0.9 V, 125 °C. Power uses the RTL activity workload.

| Metric | Value |
| --- | ---: |
| Clock period | 5.20 ns |
| Target frequency | 192.31 MHz |
| Setup WNS / TNS | 0.0 / 0.0 ps |
| Violating paths | 0 |
| Critical data path | 4,924 ps |
| Setup time / uncertainty | 226 / 50 ps |
| Sequential / combinational instances | 1,600 / 9,887 |
| Total leaf instances | 11,487 |
| Cell area | 51,171.066 µm² |
| Estimated net area | 14,033.578 µm² |
| Total estimated area | 65,204.644 µm² |
| Register / logic power | 1.05816 / 3.22929 mW |
| Total power | 4.28745 mW |
| Energy per MAC at 32 MACs per cycle | 0.696710625 pJ |
| Estimated FOM using total synthesis area | 236,229.60 |

The critical path runs from `u_core_u_active_dat_actv_data_reg0_reg[60]/CK` to `u_core_u_mac_3_sum_out_d0_d1_reg[18]/D`. The reported path has no setup margin. Physical sign-off uses routed core area and post-layout power.

LEC: Equivalent. GLS0: PASS, 3342/3342 beats, 9 cycles.

## [5.20 ns post-route PPA and reports](postroute/)
