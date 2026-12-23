#!/usr/bin/env python3
"""ESE 5700 Project 2 figure of merit.

    FOM = A * E_MAC * T_clk     (um^2 * pJ * ns; lower is better)

A      core area of the routed block (um^2), from the Innovus summary report
P      average power of the +power workload on the routed netlist (mW),
       from out/reports/signoff_power.rpt
T_clk  sign-off clock period (ns): CLK_PERIOD in constraints/cmac_top.sdc,
       with zero setup and hold violations in Tempus
E_MAC  energy per multiply-accumulate slot = P * T_clk / 32 (pJ), since the
       block issues 32 int8 MACs per cycle in the workload (no bubbles)
"""
import argparse

MACS_PER_CYCLE = 32

ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
ap.add_argument("--area", type=float, required=True, help="core area, um^2")
ap.add_argument("--power", type=float, required=True, help="average power, mW")
ap.add_argument("--tclk", type=float, required=True, help="clock period, ns")
a = ap.parse_args()

e_cycle = a.power * a.tclk           # mW * ns = pJ
e_mac = e_cycle / MACS_PER_CYCLE
fom = a.area * e_mac * a.tclk
print(f"T_clk           {a.tclk:10.3f} ns   ({1e3 / a.tclk:.0f} MHz)")
print(f"throughput      {MACS_PER_CYCLE / a.tclk:10.1f} GMAC/s")
print(f"area            {a.area:10.0f} um^2")
print(f"power           {a.power:10.3f} mW")
print(f"E per cycle     {e_cycle:10.3f} pJ")
print(f"E per MAC       {e_mac:10.4f} pJ")
print(f"FOM             {fom:10.1f} um^2*pJ*ns")
