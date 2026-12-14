# Half Adder

## Objective
Design and verify a Half Adder using Verilog HDL.

## Boolean Equations

Sum = A XOR B
Carry = A AND B

## Files

- half_adder.v : RTL implementation
- tb_half_adder.v : Simulation testbench

## Simulation

Compile:

iverilog -g2012 -o sim.out half_adder.v tb_half_adder.v

Run:

vvp sim.out

## Waveform Analysis

Waveform generated using GTKWave.

## Synthesis

Yosys was used to synthesize the Half Adder.

Command:

yosys -p "read_verilog half_adder.v; synth -top half_adder; stat; write_verilog -noattr half_adder_synth.v"

## Synthesis Results

- 1 AND cell
- 1 XOR cell
- 2 inputs
- 2 outputs

## Post-Synthesis Verification

The synthesized netlist was simulated using the
same testbench.

The output matched the original RTL simulation.