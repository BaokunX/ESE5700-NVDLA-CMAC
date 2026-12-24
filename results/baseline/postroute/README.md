# CMAC baseline at 5.20 ns

Original RTL at e5cc3c8. Fixed period, no frequency sweep, retiming, automatic clock gating or manual skew. Innovus 23.1 used a 0.95 utilization target, square core and left/right pins.

| Post-route metric | Value |
|---|---:|
| Clock | 192.31 MHz |
| RTL latency | 9 cycles (46.8 ns) |
| Peak throughput | 6.154 GMAC/s |
| VCD power | 1.95923 mW |
| Internal / switching / leakage | 1.32783 / 0.63065 / 0.000753 mW |
| Energy per MAC at 32 MACs/cycle | 0.3184 pJ |
| Standard cells | 11,222 |
| Cell / core / die area (um^2) | 32,761.206 / 53,880.390 / 63,600.866 |
| Core density | 60.804% |
| Wire length | 167,179 um |
| Clock skew | 11 ps |

The [power run](simulation.txt) passed with 200 stripes, 3,200 beats and 54,502 nonzero MACs. Energy uses [VCD power](power_route.rpt) times 5.20 ns divided by 32.

The original timing_route reports show +124 ps setup and +295 ps hold. With source latency zeroed and propagated clocks retained, [setup](late.rpt) was +55 ps and [hold](early.rpt) was +181 ps.

[Route checks](checks.txt) show zero DRC and antenna violations. Six fanout violations remain. Innovus reported IMPSP-9099 twice because 37.12% of flops lacked scan chain definitions.
