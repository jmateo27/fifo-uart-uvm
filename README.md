# fifo-uart-uvm

A SystemVerilog/UVM verification environment for **synchronous and asynchronous FIFOs feeding a UART**. I'm building it to learn industry-style design verification: constrained-random stimulus, scoreboards, SystemVerilog Assertions and functional coverage closure.

**Status:** just started (Dec 2026). Progress is tracked in the milestones below.

## Design under test

```
 wr_clk domain                         rd_clk domain
 ─────────────                         ─────────────
 writer ──► sync FIFO ──► async FIFO (gray-code pointers, 2-flop sync) ──► UART TX ──► serial line
                                                                            UART RX ◄──┘ (loopback)
```

## Milestones

- [ ] **M1 Sync FIFO + SV testbench:** parameterized depth/width, full/empty/almost flags; directed and random tests in plain SystemVerilog with a queue-based reference model
- [ ] **M2 Assertions:** SVA for no write-when-full, no read-when-empty, pointer and flag consistency
- [ ] **M3 Async FIFO:** gray-code pointers and CDC synchronizers; assertions on pointer crossing
- [ ] **M4 UART TX/RX:** configurable baud, 8N1, loopback
- [ ] **M5 UVM environment:** agents (FIFO write, UART monitor), sequences, scoreboard, coverage collector
- [ ] **M6 Coverage closure:** covergroups for fill levels, back-to-back ops, clock ratios, error injection; report closure % here
- [ ] **M7 Write-up:** test plan, coverage report and bugs found, in `docs/`

## Layout

| Path | What goes there |
| --- | --- |
| `rtl/` | Design: `sync_fifo.sv`, `async_fifo.sv`, `uart_tx.sv`, `uart_rx.sv` |
| `tb/sv/` | Plain SystemVerilog testbenches (M1 to M4) |
| `tb/uvm/` | UVM environment (M5 onward) |
| `docs/` | Test plan and results |
| `sim/` | Build output (ignored by git) |

## Running

```sh
make lint            # Verilator lint of rtl/
make sim TB=sync_fifo_tb   # build and run a plain SV testbench with Verilator
```

UVM needs a simulator with UVM support; [EDA Playground](https://www.edaplayground.com/) (free, Questa/Xcelium/VCS) works for the UVM milestones.

## Tools

SystemVerilog · UVM · SVA · Verilator · EDA Playground
