# Vivado xsim 環境: MIG (DDR2) RTL + Micron DDR2 モデル + AXI4 BFM
#
#   make sim          コンパイル/エラボレート/実行。"TB PASS" で成功
#   make wave         波形を build/tb_ddr2.wdb に保存
#   make neg          書込みデータの故意の誤りを注入し、TB が検出(FAIL)することを確認
#   make clean        生成物を削除
#
# 前提: Vivado 2025.2 の bin が PATH にあること (xvlog / xelab / xsim)

ROOT      := $(abspath ../..)
MIG_DIR   := $(ROOT)/mbv_ddr2/mbv_ddr2.gen/sources_1/bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0
DDR_SIM   := $(MIG_DIR)/example_design/sim
DDR_MODEL := $(DDR_SIM)/ddr2_model.v
TB        := $(abspath tb/tb_ddr2.sv)
# シミュレーション版 (_mig_sim.v, SIM_BYPASS_INIT_CAL=FAST) を使い、非シミュレーション版 (_mig.v) は除外する
MIG_RTL   := $(shell find $(MIG_DIR)/user_design/rtl -name '*.v' ! -name 'system_mig_7series_0_0_mig.v' | sort)

XILINX_VIVADO ?= $(shell dirname $(shell dirname $(shell which xvlog)))
GLBL      := $(XILINX_VIVADO)/data/verilog/src/glbl.v

BUILD     ?= build
TB_DEFS   ?=
TB_DEFINES := $(foreach d,$(TB_DEFS),-d $(d))

.PHONY: all sim wave neg clean

all: sim

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/.compiled: $(TB) $(MIG_RTL) $(DDR_MODEL) | $(BUILD)
	cd $(BUILD) && xvlog -sv $(TB_DEFINES) $(TB)
	cd $(BUILD) && xvlog -i $(DDR_SIM) -d x1Gb -d sg25E -d x16 $(DDR_MODEL)
	cd $(BUILD) && xvlog $(MIG_RTL) $(GLBL)
	touch $@

$(BUILD)/.elaborated: $(BUILD)/.compiled
	cd $(BUILD) && xelab -debug typical -L unisims_ver -L secureip \
		-s tb_ddr2_sim work.tb_ddr2 work.glbl -log xelab.log
	touch $@

sim: $(BUILD)/.elaborated
	cd $(BUILD) && xsim tb_ddr2_sim -runall -log xsim.log
	@grep -q "TB PASS" $(BUILD)/xsim.log && echo "[OK] TB PASS" || { echo "[NG] TB FAIL (see $(BUILD)/xsim.log)"; exit 1; }

wave: $(BUILD)/.elaborated
	cd $(BUILD) && xsim tb_ddr2_sim -tclbatch $(abspath scripts/wave.tcl) \
		-wdb tb_ddr2.wdb -log xsim_wave.log
	@echo "wave: $(BUILD)/tb_ddr2.wdb"

neg:
	@$(MAKE) -s sim BUILD=build/neg TB_DEFS=INJECT_ERR >/dev/null 2>&1 \
		&& { echo "[NG] 故意の誤りが検出されませんでした"; exit 1; } \
		|| echo "[OK] 故意の誤りを検出 (TB FAIL)"

clean:
	rm -rf build
