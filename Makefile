SIM ?= iverilog
VVP ?= vvp
GTKWAVE ?= gtkwave

TOP ?= sclk_gen_tb
TB ?= sim/sclk_gen_tb.v
RTL_SRCS ?= $(shell find src -type f -name '*.v' | sort)
EXTRA_SRCS ?=

BUILD_DIR ?= build/$(TOP)
OUT ?= $(BUILD_DIR)/$(TOP).vvp
VCD ?= $(BUILD_DIR)/$(TOP).vcd

IVERILOG_FLAGS ?= -g2012 -Wall -Wimplicit -Wportbind -Wselect-range

SRCS := $(RTL_SRCS) $(TB) $(EXTRA_SRCS)

.PHONY: all compile simulate run wave clean help show-vars

all: simulate

compile: $(OUT)

simulate: $(OUT)
	$(VVP) $(OUT)

run: simulate

wave: simulate
	$(GTKWAVE) $(VCD)

$(BUILD_DIR):
	mkdir -p $@

$(OUT): $(SRCS) | $(BUILD_DIR)
	$(SIM) $(IVERILOG_FLAGS) -D VCD_FILE=\"$(VCD)\" -s $(TOP) -o $@ $(SRCS)

clean:
	rm -rf $(BUILD_DIR)

show-vars:
	@echo "SIM=$(SIM)"
	@echo "VVP=$(VVP)"
	@echo "TOP=$(TOP)"
	@echo "TB=$(TB)"
	@echo "RTL_SRCS=$(RTL_SRCS)"
	@echo "EXTRA_SRCS=$(EXTRA_SRCS)"
	@echo "BUILD_DIR=$(BUILD_DIR)"
	@echo "OUT=$(OUT)"
	@echo "VCD=$(VCD)"

help:
	@echo "Targets:"
	@echo "  make              Build and simulate the selected testbench"
	@echo "  make compile      Build only"
	@echo "  make simulate     Build and simulate"
	@echo "  make wave         Build, simulate, and open the VCD in GTKWave"
	@echo "  make clean        Remove this target's build directory"
	@echo ""
	@echo "Common overrides:"
	@echo "  TOP=top_module"
	@echo "  TB=sim/path/to/testbench.v"
	@echo "  RTL_SRCS=\"src/a.v src/b.v\""
	@echo "  EXTRA_SRCS=\"src/common.v\""
	@echo "  SIM=iverilog VVP=vvp GTKWAVE=gtkwave"
