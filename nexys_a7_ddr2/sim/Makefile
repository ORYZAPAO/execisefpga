# Icarus Verilog 簡易Sim。 make addrmap | sim | wave | check
IVERILOG ?= iverilog
VVP      ?= vvp
RTL  := $(wildcard rtl/*.v)
TB   := tb/tb_system.v
GEN  := generated/addrmap.vh
BD   := ../mbv_ddr2/mbv_ddr2.srcs/sources_1/bd/system/system.bd ../create_project.tcl

all: sim

$(GEN): $(BD) tools/extract_bd.py
	python3 tools/extract_bd.py

addrmap: $(GEN)

build/sim.vvp: $(GEN) $(RTL) $(TB)
	@mkdir -p build
	$(IVERILOG) -g2012 -Wall -Wno-timescale -Igenerated -o $@ $(RTL) $(TB)

sim: build/sim.vvp
	$(VVP) $< | tee build/sim.log
	@grep -q "TB PASS" build/sim.log

wave: build/sim.vvp
	$(VVP) $< +wave | tee build/sim.log
	@echo "wave: build/wave.fst"

check: $(GEN)
	python3 tools/check_addrmap.py

clean:
	rm -rf build generated
.PHONY: all addrmap sim wave check clean
