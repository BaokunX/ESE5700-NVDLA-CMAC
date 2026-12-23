#!/usr/bin/env python3
"""Package a Project 2 leaderboard submission.

    make submit TEAM=<team> AREA=<um2> POWER=<mW>

Reads your own sign-off numbers from out/reports/sta_metrics.txt (written by
make sta), records them with your area and power in claims.json, and bundles
the routed design so the course staff can run the official sign-off on it:

    rtl/ scripts/ constraints/          your sources and flow
    out/cmac_top.{pnr.v,def,spef}      the routed netlist, layout and your SPEF
    out/reports/sta_*                   your Tempus reports
    out/reports/{drc.sum,lvs.rpt}       your DRC and LVS summaries (make drc, make lvs)
    claims.json                         your numbers

Upload the resulting submit-<team>-<time>.tar.gz to Canvas.
"""
import argparse
import datetime as dt
import json
import re
import sys
import tarfile
from pathlib import Path

DESIGN = "cmac_top"
OUT = Path("out")
REQUIRED = [OUT / f"{DESIGN}.pnr.v", OUT / f"{DESIGN}.def", OUT / f"{DESIGN}.spef",
            OUT / "reports" / "sta_metrics.txt"]
SOURCES = ["rtl", "scripts", "constraints", "Makefile"]


def read_metrics(path):
    m = {}
    for line in Path(path).read_text().splitlines():
        if line.strip():
            k, v = line.split()
            m[k] = float(v) if "." in v or "e" in v.lower() else int(v)
    return m


def sdc_period(path="constraints/cmac_top.sdc"):
    for line in Path(path).read_text().splitlines():
        hit = re.match(r"\s*set\s+CLK_PERIOD\s+([0-9.]+)", line)
        if hit:
            return float(hit.group(1))
    sys.exit(f"error: no 'set CLK_PERIOD' line in {path}")


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--team", required=True, help="team name as registered on Canvas")
    ap.add_argument("--area", type=float, required=True, help="core area, um^2")
    ap.add_argument("--power", type=float, required=True, help="sign-off power, mW")
    a = ap.parse_args()

    if not re.fullmatch(r"[A-Za-z0-9_-]{1,32}", a.team):
        sys.exit("error: TEAM may use letters, digits, - and _ only (max 32)")
    missing = [str(p) for p in REQUIRED if not p.exists()]
    if missing:
        sys.exit("error: run make pnr and make sta first; missing " + ", ".join(missing))

    metrics = read_metrics(OUT / "reports" / "sta_metrics.txt")
    period = sdc_period()
    if abs(metrics.get("clk_period", period) - period) > 1e-6:
        sys.exit(f"error: sta_metrics.txt was timed at {metrics['clk_period']} ns but the "
                 f"SDC now says {period} ns; re-run make sta")

    now = dt.datetime.now().astimezone()
    claims = {
        "team": a.team,
        "submitted": now.isoformat(timespec="seconds"),
        "clk_period": period,
        "area_um2": a.area,
        "power_mw": a.power,
        "team_sta": metrics,
    }
    (OUT / "claims.json").write_text(json.dumps(claims, indent=2) + "\n")

    name = f"submit-{a.team}-{now:%Y%m%d-%H%M%S}.tar.gz"
    with tarfile.open(name, "w:gz") as tar:
        for s in SOURCES:
            tar.add(s)
        for p in REQUIRED[:3]:
            tar.add(p)
        for p in sorted((OUT / "reports").glob("sta_*")):
            tar.add(p)
        for p in [OUT / "reports" / "drc.sum", OUT / "reports" / "lvs.rpt"]:
            if p.exists():
                tar.add(p)
        tar.add(OUT / "claims.json", arcname="claims.json")

    w, h = metrics["setup_wns"], metrics["hold_wns"]
    print(f"{name}: T_clk {period:.3f} ns, setup WNS {w:+.3f} ns, hold WNS {h:+.3f} ns")
    if w < 0 or h < 0:
        print("note: your own STA shows violations; the entry will not rank until "
              "the official sign-off is clean")


if __name__ == "__main__":
    main()
