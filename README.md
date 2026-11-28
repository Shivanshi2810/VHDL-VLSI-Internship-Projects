# Digital Electronics & VLSI Design Projects (VHDL)

This repository contains RTL designs and testbenches developed in **VHDL** and verified using **GHDL / EPWave** on EDA Playground as part of my Digital Electronics & VLSI Design internship at **Codec Technologies**.

---

## Project 1: 4-Bit Arithmetic Logic Unit (ALU)
- **Architecture:** Combinational behavioral modeling using `IEEE.NUMERIC_STD`.
- **Capabilities:** Executes 4 arithmetic operations (`Addition`, `Subtraction`, `Increment`, `Decrement`) and 4 bitwise logic operations (`AND`, `OR`, `XOR`, `NOT`) selected via a 3-bit `Sel` opcode, with a 1-bit `Carry_Out` / Borrow flag.
- **Files:** `ALU_4bit.vhd.vhd`, `tb_ALU_4bit.vhd.vhd`, `ALU.png.png`

![4-Bit ALU Simulation Waveform](./ALU.png.png)

---

## Project 2: 4-Way FPGA Traffic Light Controller
- **Architecture:** Two-process **Moore Finite State Machine (FSM)** with synchronous clock timing and asynchronous active-high `Reset`.
- **States:** `S0_NS_GREEN` (5 cycles) → `S1_NS_YELLOW` (2 cycles) → `S2_EW_GREEN` (5 cycles) → `S3_EW_YELLOW` (2 cycles).
- **Files:** `Traffic_Light_Controller.vhd.vhd`, `tb_Traffic_Controller.vhd.vhd`, `Traffic_Control.png.png`

![Traffic Light Controller Simulation Waveform](./Traffic_Control.png.png)

---

**Tools Used:** VHDL (IEEE 1076) • GHDL 5.1.1 • EDA Playground • EPWave  
**Author:** Shivanshi Pandey | B.Tech ECE (VLSI Design & Technology), KIET Group of Institutions
