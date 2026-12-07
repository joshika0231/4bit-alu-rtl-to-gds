# 4-Bit Registered ALU (RTL to GDSII)

This repository contains the RTL-to-GDSII flow for a 4-bit registered Arithmetic Logic Unit (`alu_4bit`) using the Nangate 45nm standard cell library and open-source EDA tools.

## Tools Used
* Simulation and Waveforms: Icarus Verilog (`iverilog`, `vvp`) and GTKWave
* Code Coverage: Covered
* Logic Synthesis: Yosys
* Static Timing and Power Analysis: OpenSTA
* Place and Route and Parasitic Extraction: OpenROAD
* GDSII Layout Viewing: KLayout

## ALU Operations (`sel[2:0]`)

| `sel` | Operation | Description | `Cout` |
| :---: | :--- | :--- | :---: |
| `000` | Addition | `A + B` | Carry out |
| `001` | Subtraction | `A - B` | Borrow out |
| `010` | AND | `A & B` | `0` |
| `011` | OR | `A \| B` | `0` |
| `100` | XOR | `A ^ B` | `0` |
| `101` | NOT | `~A` | `0` |
| `110` | Shift Left | `A << 1` | `0` |
| `111` | Shift Right | `A >> 1` | `0` |

## Folder Structure
* `rtl/` - Behavioral Verilog module (`alu_4bit.v`) with synchronous reset and registered outputs (`Y`, `Cout`).
* `sim/` - Verilog testbench (`alu_tb.v`) with directed corner cases and random vectors, VCD waveform (`alu.vcd`), and coverage database (`alu.cdd`).
* `synth/` - Yosys synthesis script (`synth.tcl`), mapped 45nm gate-level netlist (`alu_netlist.v`), and schematic diagrams.
* `sta/` - Timing constraints (`alu.sdc`), OpenSTA script (`sta_check.tcl`), and timing/power report (`sta_report.txt`).
* `pnr/` - OpenROAD physical design script (`alu_pnr.tcl`), stage-by-stage DEF files, extracted parasitics (`alu_final.spef`), DRC report (`alu_drc.rpt`), KLayout GDS export script (`make_alu_gds.rb`), and final layout (`alu_final.gds`).
* `results/` - Screenshots of simulation waveforms, coverage reports, schematics, timing reports, and the final GDSII layout.

## Summary of Results
* Technology: Nangate 45nm FreePDK
* Clock Period: 10 ns (100 MHz)
* Code Coverage: 100% Line, Toggle, and Combinational Logic coverage
* Synthesized Cell Area: 107.20 um^2 (21.09% sequential, 78.91% combinational)
* Die Area: 30 um x 30 um (Core area: 24 um x 24 um)
* Post-Route DRC Violations: 0

## Results

### Simulation Waveform
![Simulation Waveform](results/waveform.png)

### Code Coverage Report
![Code Coverage Report](results/covarage%20results.png)

### RTL and Gate-Level Schematics
![RTL Block Diagram](results/alu_rtl_block.png)
![Gate-Level Schematic](results/alu_schematic_wide.png)

### Static Timing and Power Reports
![OpenSTA Results 1](results/sta%20results%201.png)
![OpenSTA Results 2](results/sta%20results%202.png)

### Final GDSII Layout
![Final GDSII Layout](results/gds%20file.png)
