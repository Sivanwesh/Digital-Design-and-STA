# Full Adder

## Objective
Implement and verify a Full Adder using Verilog HDL.

## RTL Architecture

Implemented using Propagate and Generate signals.

- P = A XOR B
- G = A AND B
- Sum = P XOR Cin
- Cout = G OR (P AND Cin)

## Files

- `full_adder.v` - RTL implementation
- `tb_full_adder.v` - Simulation testbench

## Functional Simulation

Tool: Icarus Verilog

Compile:
```bash
iverilog -g2012 -o sim.out full_adder.v tb_full_adder.v