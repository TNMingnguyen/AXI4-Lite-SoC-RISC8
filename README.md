# AXI4-Lite SoC with a 5-stage RISC8 CPU (Sky130, 100 MHz)

Author: Than Nguyen Minh Nguyen

In this project I built a small SoC in Verilog: my 5-stage RISC8 CPU from the earlier
labs talks to its peripherals over an AXI4-Lite bus. Slow peripherals (UART, GPIO) sit behind an
AXI-to-APB bridge. I then took the design from RTL through synthesis, STA, equivalence
checking, gate-level simulation and layout on the Sky130 PDK with open-source tools.

## Summary

| Step | Result |
|---|---|
| RTL simulation (Icarus) | TEST PASSED, 0 AXI/APB protocol errors |
| Synthesis (Yosys, sky130_fd_sc_hd) | 3,383 cells, 36,002 µm² (`reports/synth_stat.txt`) |
| Pre-layout STA (OpenSTA, tt corner) | met, setup WNS +3.108 ns, hold WNS +0.114 ns |
| Equivalence check (LEC) | 781 / 781 proven (`reports/lec_status.txt`) |
| Gate-level simulation | TEST PASSED |
| Layout at 100 MHz (LibreLane) | timing met at 9 / 9 corners |
| DRC / LVS / antenna | clean |

## Block diagram

```
                 +-------------+        +------------------+
  prog_rom  ---> |  risc8_pipe | -----> |   axil_master    |   LD / ST become AXI4-Lite transfers
  256 x 16       |  IF ID EX   |  data  | (CPU data port)  |   (instruction fetch stays local)
  (local fetch)  |  MEM WB     |  port  +--------+---------+
                 +-------------+                 | AXI4-Lite
                                    +------------+-------------+
                                    |    axil_interconnect     |  address decoder
                                    |  (default slave: DECERR) |
                                    +--+--------+--------+--+--+
                          0x00-0x0F    |        |        |  |   0xE0-0xFF
                       +---------------+        |        |  +-------------------+
                       |              0x10-0x1F |        | 0x30-0x3F            |
                  +----+-----+      +-----------+--+  +--+-----------+   +------+-------+
                  | axil_ram |      |  axil_adc    |  |  axil_timer  |   |  axil2apb    |
                  | 16 bytes |      |  SAR ADC     |  |  timer       |   | AXI -> APB   |
                  +----------+      |  registers   |  |  PWM/capture |   |  bridge      |
                                    +--------------+  +--------------+   +--+--------+--+
                                     adc_dac[7:0]      pwm_out, cap_in      |  APB   |
                                     adc_sample        timer_irq       +----+---+ +--+-------+
                                     adc_cmp                           |apb_gpio| | apb_uart |
                                                                       |  0xE0  | | 0xF0-0xFF|
                                                                       +--------+ +----------+
                                                                        gpio_out   uart_tx/rx
```

## Address map

| Address | Slave | Registers |
|---|---|---|
| `0x00 – 0x0F` | `axil_ram` (AXI4-Lite) | 16-byte data RAM |
| `0x10 – 0x13` | `axil_adc` (AXI4-Lite) | `0x10` ADC_DATA, `0x11` ADC_MVH, `0x12` ADC_MVL, `0x13` ADC_STAT |
| `0x30 – 0x3A` | `axil_timer` (AXI4-Lite) | `0x30` CTRL, `0x31` PSC, `0x34/35` TOP, `0x36/37` CMP, `0x3A` STATUS |
| `0xE0 – 0xEF` | `apb_gpio` (via `axil2apb`) | `0xE0` GPIO out |
| `0xF0 – 0xFF` | `apb_uart` (via `axil2apb`) | `0xF0` TX, `0xF4` status, `0xF8` RX, 115200 8N1 |
| anything else | default slave | `DECERR`, latches `bus_err` |

Any other address goes to a default slave that returns DECERR. The CPU fetches
instructions from its local ROM, and only LD / ST go on the bus.

The firmware in `src/prog_rom.v` prints "OK" on the UART, sets up a 25% PWM on the timer,
then keeps reading the ADC, shows the value on the GPIO pins and prints the voltage
(for example "625mV") on the UART.

## Folders

```
src/            RTL: CPU, AXI master, interconnect, RAM, ADC, timer, AXI-APB bridge, UART, GPIO
tb/             testbench tb_soc.v and an AXI/APB protocol checker
scripts/        simulation, synthesis, STA, LEC and GLS scripts
constraints/    SDC files (10 ns for signoff, 6 ns for place and route)
config*.json    LibreLane configs
results/        synthesized netlist
reports/        synthesis, STA and LEC reports
wave/, waves/   GTKWave scripts I used for screenshots
```

## How to run

Tools: Icarus Verilog, GTKWave, and LibreLane (Yosys, OpenROAD/OpenSTA, KLayout) with the Sky130 PDK.

```bash
# RTL simulation (should end with TEST PASSED)
bash scripts/run_sim.sh
gtkwave sim/tb_soc.vcd

# forwarding / wait-state experiments
bash scripts/run_experiments.sh

# inside the LibreLane container (librelane --dockerized)
bash scripts/run_synth.sh     # Yosys synthesis
bash scripts/run_sta.sh       # OpenSTA, pre-layout
bash scripts/run_lec.sh       # equivalence check RTL vs netlist
bash scripts/run_gls.sh       # gate-level simulation

# layout
librelane config.json --run-tag run_100mhz
python3 scripts/corners.py run_100mhz
```

## Experiments

`run_experiments.sh` runs the same testbench with different switches:

| Experiment | CPI | bus wait cycles | flush | stall | Result |
|---|---|---|---|---|---|
| normal | 3.10 | 2432 | 546 | 592 | PASSED |
| no forwarding | 4.03 | 1869 | 400 | 1909 | PASSED |
| APB wait states (UART) | 3.60 | 2980 | 456 | 501 | PASSED |
| AXI wait states (timer/ADC) | 3.20 | 2559 | 527 | 573 | PASSED |
| APB + AXI wait states | 3.73 | 3102 | 437 | 483 | PASSED |

The CPI is quite high because every LD / ST is a full AXI4-Lite transfer and the
program spends a lot of time polling the UART and timer status.

## Timing results at 100 MHz

| Check | Result |
|---|---|
| Corners checked | 9 (ff / tt / ss × min / nom / max) |
| Worst setup slack | +2.172 ns |
| Worst hold slack | +0.108 ns |
| DRC | clean |
| LVS | clean |
| Antenna | clean |

I also tried 200 MHz, but it did not meet timing (about 3 ns short at the ss corner).

## What I learned

- How the AXI4-Lite handshake (valid/ready) and the APB setup/access phases work
- How forwarding and stalls in a pipeline change the CPI
- Writing SDC constraints and reading STA reports
- Why LEC and gate-level simulation are needed after synthesis
- The full RTL-to-GDSII flow with open-source tools
