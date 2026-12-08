# Plain-SV flows with Verilator 5.x. UVM milestones run on EDA Playground.
RTL   := $(wildcard rtl/*.sv)
TB    ?= sync_fifo_tb
SIMDIR := sim

.PHONY: lint sim clean

lint:
	verilator --lint-only -Wall $(RTL)

sim:
	verilator --binary --timing --assert -Wno-fatal \
	  --top-module $(TB) -Mdir $(SIMDIR)/$(TB) $(RTL) tb/sv/$(TB).sv
	./$(SIMDIR)/$(TB)/V$(TB)

clean:
	rm -rf $(SIMDIR)/*
