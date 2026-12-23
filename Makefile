# ESE 5700 Project 2 -- starter-kit flow. Run every target from this directory.
#
#   make sim        RTL simulation against the golden model (Icarus by default,
#                   SIM=xrun for Xcelium); SEED=, STRIPES=, ARGS="+vcd ..." override
#   make vcd        RTL simulation of the power workload -> out/cmac_rtl.vcd
#   make syn        Genus synthesis              -> out/cmac_top.syn.v
#   make lec        Conformal LEC, RTL vs. synthesized netlist
#   make gls0       zero-delay simulation of the synthesized netlist
#   make pnr        Innovus place and route      -> out/cmac_top.pnr.v, .spef, .gds
#   make sta        Tempus sign-off STA          -> out/cmac_top.sdf
#   make gls        SDF-annotated simulation of the routed netlist (Xcelium)
#   make gls_power  ... of the power workload    -> out/cmac_gls.vcd
#   make power      Innovus vector-based power of the routed design
#   make drc        Pegasus sign-off DRC of out/cmac_top.gds -> out/reports/drc.sum
#   make lvs        Pegasus LVS, GDS vs. routed netlist     -> out/reports/lvs.rpt
#   make fom AREA=<um2> POWER=<mW>   figure of merit (see the handout)
#   make submit TEAM=<team> AREA=<um2> POWER=<mW>
#                   leaderboard submission tarball (after make pnr, make sta)
#
# CELL_VERILOG must match scripts/setup.tcl; CELL_CDL is the same library for LVS.
CELL_VERILOG ?= /vast/projects/radway/cad-tools/pdks/gsclib045_all_v4.8/gsclib045/verilog/slow_vdd1v0_basicCells.v
CELL_CDL     ?= /vast/projects/radway/cad-tools/pdks/gsclib045_all_v4.8/gsclib045/cdl/gsclib045.cdl
PV_RULES     ?= /vast/projects/radway/cad-tools/pdks/gpdk045_v_6_0/pvs
SIM          ?= iverilog
SEED         ?= 1
STRIPES      ?= 400
ARGS         ?=
SCRIPTS      ?= scripts
export SCRIPTS
OUT          := out
RTL          := $(shell grep -v '^//' rtl/filelist.f)
TCLK         := $(shell awk '/^set CLK_PERIOD/ {print $$3}' constraints/cmac_top.sdc)

.PHONY: sim vcd syn lec gls0 pnr sta gls gls_power power drc lvs fom submit clean

$(OUT):
	mkdir -p $(OUT)

ifeq ($(SIM),xrun)
RUN_RTL = xrun -q -sv -define SYNTHESIS -timescale 1ns/1ps -access +r tb/tb_cmac.sv $(RTL) ref/ref_cmac.v +seed=$(SEED) +stripes=$(STRIPES) +tclk=$(TCLK) $(ARGS)
else
RUN_RTL = iverilog -g2012 -DSYNTHESIS -o $(OUT)/sim tb/tb_cmac.sv $(RTL) ref/ref_cmac.v && vvp -n $(OUT)/sim +seed=$(SEED) +stripes=$(STRIPES) +tclk=$(TCLK) $(ARGS)
endif

sim: | $(OUT)
	$(RUN_RTL)

vcd: | $(OUT)
	$(RUN_RTL) +power +vcd +vcdfile=$(OUT)/cmac_rtl.vcd

syn: | $(OUT)
	genus -batch -files $(SCRIPTS)/genus.tcl -log $(OUT)/genus

lec: $(OUT)/lec.do
	lec -XL -nogui -dofile $(OUT)/lec.do

gls0: | $(OUT)
	xrun -q -sv -define NO_REF -timescale 1ns/1ps tb/tb_cmac.sv $(OUT)/cmac_top.syn.v -v $(CELL_VERILOG) +tclk=$(TCLK) +seed=$(SEED)

pnr: | $(OUT)
	STAGES="$(STAGES)" innovus -no_gui -batch -files $(SCRIPTS)/innovus.tcl -log $(OUT)/innovus

sta: | $(OUT)
	tempus -no_gui -batch -files $(SCRIPTS)/tempus.tcl -log $(OUT)/tempus

# Tempus writes (min::max) SDF triplets with no typical value: annotate the max
GLS = xrun -q -sv -define NO_REF -define GLS -define SDF_FILE=\"$(OUT)/cmac_top.sdf\" \
      -timescale 1ns/1ps -access +r -sdf_verbose -maxdelays \
      tb/tb_cmac.sv $(OUT)/cmac_top.pnr.v -v $(CELL_VERILOG) +tclk=$(TCLK)

gls: | $(OUT)
	$(GLS) +seed=$(SEED) +stripes=$(STRIPES)

gls_power: | $(OUT)
	$(GLS) +power +vcd +vcdfile=$(OUT)/cmac_gls.vcd

power: | $(OUT)
	innovus -no_gui -batch -files $(SCRIPTS)/power.tcl -log $(OUT)/power

drc: | $(OUT)
	mkdir -p $(OUT)/drc $(OUT)/reports
	cd $(OUT)/drc && pegasus -drc -dp 8 -gds ../cmac_top.gds -top_cell cmac_top \
	    -ascrdb cmac_top.drc.db -log drc.log $(PV_RULES)/pvlDRC.rul
	cp $(OUT)/drc/result.sum $(OUT)/reports/drc.sum
	@grep 'Total DRC Results' $(OUT)/drc/drc.log

# the LVS rules include ./pvs_control_file
lvs: | $(OUT)
	mkdir -p $(OUT)/lvs $(OUT)/reports
	cp $(PV_RULES)/pvs_control_file $(OUT)/lvs/
	cd $(OUT)/lvs && pegasus -lvs -dp 8 -gds ../cmac_top.gds -layout_top_cell cmac_top \
	    -source_verilog ../cmac_top.pnr.lvs.v -source_cdl $(CELL_CDL) -source_top_cell cmac_top \
	    -spice cmac_top.lvs.sp -log lvs.log $(PV_RULES)/pvlLVS.rul
	cp $(OUT)/lvs/cmac_top.lvsrpt.cls $(OUT)/reports/lvs.rpt
	@grep -m1 'Run Result' $(OUT)/reports/lvs.rpt

fom:
	python3 tools/fom.py --tclk $(TCLK) --area $(AREA) --power $(POWER)

submit:
	python3 tools/submit.py --team $(TEAM) --area $(AREA) --power $(POWER)

clean:
	rm -rf $(OUT) xcelium.d xrun.* *.log *.vcd INCA_libs
