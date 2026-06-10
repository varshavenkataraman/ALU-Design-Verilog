# 8-bit ALU Design

An 8-bit ALU implemented in Verilog supporting 8 operations including arithmetic, logical, and shift operations.

## Files
- `alu.v` — RTL design
- `alu_tb.v` — Testbench

## Simulation
```bash
iverilog -Wall -o alu_sim alu.v alu_tb.v
vvp alu_sim
```

## Waveform
![alt text](image.png)

## Tools
- Icarus Verilog 13.0
- Surfer (waveform viewer)