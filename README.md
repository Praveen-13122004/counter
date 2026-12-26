# 3-Bit Synchronous Up Counter (Verilog)

A 3-bit synchronous up counter designed in Xilinx Vivado. It uses a structural design: gate-level full adders add 1 to the current count, and D flip-flops store the result.

## Overview

The counter goes from 0 to 7, advancing on each rising clock edge, then wraps to 0. A constant `b = 3'b001` is added to the output `y` by a 3-bit ripple-carry adder. The sum is loaded into the flip-flops on the next clock edge.

## Modules

| Module | Modelling style | Description |
|--------|-----------------|-------------|
| `counter_3bit` | Structural | Top module, connects 3 adders and 3 flip-flops |
| `fulladder` | Gate level (`xor`, `and`, `or`) | Adds `a`, `b` and `cin` |
| `ff` | Behavioral | Positive-edge D flip-flop with synchronous reset |

## Ports (`counter_3bit`)

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| `clk` | Input | 1 | Clock, rising-edge triggered |
| `reset` | Input | 1 | Active-high synchronous reset |
| `y` | Output | 3 | Current count |

## Full Adder Logic

- `s = a ^ b ^ cin`
- `cout = (a & cin) | (b & cin) | (a & b)`

The carry out of the last stage is left unconnected, so the count wraps from 7 to 0.

## Count Sequence

| Clock edges after reset release | y[2:0] | Decimal |
|---------------------------------|--------|---------|
| 0 | 000 | 0 |
| 1 | 001 | 1 |
| 2 | 010 | 2 |
| 3 | 011 | 3 |
| 4 | 100 | 4 |
| 5 | 101 | 5 |
| 6 | 110 | 6 |
| 7 | 111 | 7 |
| 8 | 000 | 0 |

## How to Run in Vivado

1. Create a new **RTL Project**.
2. Add the Verilog code under **Design Sources**.
3. Add a testbench under **Simulation Sources** and set it as top.
4. Click **Run Simulation** > **Run Behavioral Simulation**.
5. Hold `reset` high for at least one rising clock edge, then set it low. Before this, `y` shows as unknown (`X`) in simulation.
6. Optionally, click **Open Elaborated Design** to view the schematic.

## Tools

- Verilog HDL
- Xilinx Vivado

## Future Improvements

- Add enable and up/down control
- Make the width configurable
- Test on an FPGA board with a clock divider and LEDs
