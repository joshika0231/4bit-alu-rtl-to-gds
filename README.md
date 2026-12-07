# 4-Bit Registered ALU — Complete RTL-to-GDSII Design Flow

End-to-end open-source digital VLSI implementation of a **4-Bit Registered Arithmetic Logic Unit (`alu_4bit`)** targeting the **Nangate 45nm Open Cell Library**. Every stage—from behavioral Verilog RTL and 100% code-coverage verification to logic synthesis, static timing/power sign-off, and physical GDSII layout—was designed, scripted, and verified using open-source EDA tools.

---

## 🛠️ EDA Toolchain Used
* **RTL Simulation & Waveforms**: `Icarus Verilog` (`iverilog`, `vvp`) & `GTKWave`
* **Code Coverage Verification**: `Covered`
* **Logic Synthesis & Optimization**: `Yosys` + Nangate 45nm `.lib`
* **Static Timing & Power Analysis**: `OpenSTA`
* **Physical Design (Place, CTS, Route & RC Extraction)**: `OpenROAD`
* **GDSII Layout Export & Inspection**: `KLayout`

---

## ⚙️ Supported ALU Operations (`sel[2:0]`)

| Opcode (`sel`) | Operation | Behavioral Description | Carry Out (`Cout`) |
| :---: | :--- | :--- | :---: |
| `3'b000` | **Addition** | `A + B` | Unsigned Carry |
| `3'b001` | **Subtraction** | `A - B` | Unsigned Borrow |
| `3'b010` | **Bitwise AND** | `A & B` | `0` |
| `3'b011` | **Bitwise OR** | `A \| B` | `0` |
| `3'b100` | **Bitwise XOR** | `A ^ B` | `0` |
| `3'b101` | **Bitwise NOT** | `~A` | `0` |
| `3'b110` | **Logical Shift Left** | `A << 1` | `0` |
| `3'b111` | **Logical Shift Right** | `A >> 1` | `0` |

---

## 📂 Repository Structure
* **`rtl/`** — Synthesizable behavioral Verilog RTL (`alu_4bit.v`) with synchronous reset and registered outputs (`Y[3:0]`, `Cout`).
* **`sim/`** — Self-checking testbench (`alu_tb.v`), VCD waveform dump (`alu.vcd`), and coverage database (`alu.cdd`).
* **`synth/`** — Yosys synthesis script (`synth.tcl`), mapped 45nm gate-level netlist (`alu_netlist.v`), and schematic diagrams.
* **`sta/`** — Synopsys Design Constraints (`alu.sdc`), OpenSTA sign-off script (`sta_check.tcl`), and timing/power report (`sta_report.txt`).
* **`pnr/`** — OpenROAD physical design script (`alu_pnr.tcl`), stage-by-stage layouts (`1_floorplan.def` through `alu_routed.def`), RC parasitics (`alu_final.spef`), DRC report (`alu_drc.rpt`), Ruby GDS export script (`make_alu_gds.rb`), and final GDSII layout (`alu_final.gds`).
* **`results/`** — Visual verification screenshots across every design stage.

---

## 📊 Key Design & Sign-Off Metrics
* **Technology Library**: Nangate 45nm FreePDK
* **Target Clock Frequency**: `100 MHz` (`10.0 ns` period)
* **Code Coverage**: **100% Line, Toggle (`0→1` & `1→0`), and Combinational Logic Coverage**
* **Synthesized Silicon Area**: `107.20 µm²` (`21.09%` sequential cells, `78.91%` combinational logic)
* **Die Dimensions**: `30 µm × 30 µm` (`24 µm × 24 µm` core area)
* **Post-Route DRC Violations**: `0`

---

## 🖼️ Stage-by-Stage Visual Results

### 1. RTL Simulation Waveform (`GTKWave`)
![Simulation Waveform](results/waveform.png)

### 2. Code Coverage Report (`Covered`)
![Code Coverage Report](results/covarage%20results.png)

### 3. RTL Block & Gate-Level Schematic (`Yosys`)
![RTL Block Diagram](results/alu_rtl_block.png)
![Gate-Level Schematic](results/alu_schematic_wide.png)

### 4. Static Timing & Power Sign-Off (`OpenSTA`)
![OpenSTA Results 1](results/sta%20results%201.png)
![OpenSTA Results 2](results/sta%20results%202.png)

### 5. Final Routed GDSII Chip Layout (`OpenROAD` + `KLayout`)
![Final GDSII Layout](results/gds%20file.png)
