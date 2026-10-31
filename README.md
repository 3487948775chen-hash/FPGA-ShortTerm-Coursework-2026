 <p align="center">
  <b>FPGA 数字逻辑设计与实践</b>
  <br>
  2026 Short-Term Coursework · Verilog HDL · Xilinx Vivado 2018.2
</p>

<p align="center">
  <img src="https://img.shields.io/badge/FPGA-XC7A75T-blue" />
  <img src="https://img.shields.io/badge/Language-Verilog%20HDL-orange" />
  <img src="https://img.shields.io/badge/IDE-Vivado%202018.2-purple" />
  <img src="https://img.shields.io/badge/Board-XC7A75T-green" />
  <img src="https://img.shields.io/badge/Status-Coursework%20Completed-success" />
</p>

## 1. Introduction

This repository contains a collection of FPGA design experiments completed during the 2026 short-term coursework.

The experiments are implemented using Verilog HDL and cover fundamental digital logic design, arithmetic circuits, input signal processing, dynamic seven-segment display scanning, and simple digital systems.

The projects were developed on the 硬木课堂 XC7A75TFGG484-2 FPGA development board using Xilinx Vivado 2018.2.

The repository preserves the individual Vivado projects, Verilog source code, simulation files, and related coursework materials.

## 2. Hardware & Development Environment

| Category | Configuration |
|---|---|
| FPGA Development Board | 硬木课堂 XC7A75TFGG484-2 |
| FPGA Device | XC7A75T |
| FPGA Family | Xilinx Artix-7 |
| Development IDE | Xilinx Vivado 2018.2 |
| Hardware Description Language | Verilog HDL |

## 3. Project Structure

```text
FPGA-ShortTerm-Coursework-2026/
│
├── project_1/
│   └── project_1.srcs/
│
├── project_1_1/
│   └── project_1_1.srcs/
│
├── project_1_2/
│   └── project_1_2.srcs/
│
├── project_1_3/
│   └── project_1_3.srcs/
│
├── project_1_4/
│   └── project_1_4.srcs/
│
├── project_1_5/
│   └── project_1_5.srcs/
│
├── project_1_6/
│   └── project_1_6.srcs/
│
├── project_1_7/
│   └── project_1_7.srcs/
│
├── project_1_8/
│   └── project_1_8.srcs/
│
├── project_1_9/
│   └── project_1_9.srcs/
│
├── project_2_4bin_bcd/
│   └── project_2_4bin_bcd.srcs/
│
├── project_3_8bin_bcd/
│   └── project_3_8bin_bcd.srcs/
│
├── project_4_traffic/
│   └── project_4_traffic.srcs/
│
├── .gitignore
├── README.md
└── [Coursework Documents]
```

Each experiment is organized as an independent Vivado project, making it convenient to open, inspect, simulate, and reproduce individual designs.

## 4. Experiments

### 4.1 Basic Digital Logic Design

**Project 1.1 — 4-bit Serial Carry Adder**

Directory: `project_1_1/`

- Design a 4-bit serial carry adder.
- Implement binary addition using sequential carry propagation.

**Project 1.2 — 3-to-8 Decoder**

Directory: `project_1_2/`

- Design a 3-to-8 decoder.
- Convert a 3-bit binary input into 8 corresponding output signals.

**Project 1.3 — Three-Input Comparator**

Directory: `project_1_3/`

- Compare three 3-bit binary numbers.
- Output the largest 3-bit binary number.

**Project 1.4 — 3-to-8 Decoder with Digital Display**

Directory: `project_1_4/`

- Extend the 3-to-8 decoder with numerical display functionality.
- Combine decoder logic with digital display control.

### 4.2 Arithmetic Circuit Design

**Project 1.5 — 3-bit Adder and Subtractor**

Directory: `project_1_5/`

- Perform addition or subtraction on two 3-bit binary numbers.
- Select the arithmetic operation using an input switch.
- Display the tens digit using LEDs.
- Display the units digit using a seven-segment display.

**Project 1.9 — 4-bit Adder and Subtractor**

Directory: `project_1_9/`

- Perform addition or subtraction on two 4-bit binary numbers.
- Select the operation using an input switch.
- Display the arithmetic result in decimal format using seven-segment displays.

### 4.3 Input Processing and Display Control

**Project 1.6 — Push-Button Debouncing**

Directory: `project_1_6/`

- Use a push button as the clock input of a counter.
- Implement button debouncing to eliminate unwanted repeated triggers.
- Increment the counter once for each valid button press.

**Project 1.7 — Four-Digit Seven-Segment Display Scanning**

Directory: `project_1_7/`

- Implement dynamic scanning for four seven-segment displays.
- Display the digits 0, 1, 2, and 3 on the four displays respectively.

**Project 1.8 — Digital Stopwatch**

Directory: `project_1_8/`

- Design a digital stopwatch.
- Display the time using seven-segment displays.
- Use the time format:

```text
23:59:59
```

### 4.4 Binary-to-BCD Conversion

**Project 2 — 4-bit Binary to BCD Conversion**

Directory: `project_2_4bin_bcd/`

- Implement binary-to-BCD conversion for a 4-bit binary input.
- Explore the representation and conversion of binary numbers into decimal-coded digits.

**Project 3 — 8-bit Binary to BCD Conversion**

Directory: `project_3_8bin_bcd/`

- Implement binary-to-BCD conversion for an 8-bit binary input.
- Extend the conversion range to support wider binary inputs.

### 4.5 Digital System Design

**Project 4 — Traffic Light Controller**

Directory: `project_4_traffic/`

- Implement a traffic light controller using digital logic.
- Explore the design of a simple control system using Verilog HDL.

*Detailed timing specifications and control logic are not listed here because they have not yet been independently documented.*

## 5. Key Learning Topics

Through these experiments, I gained practical experience in the following areas:

- **Verilog HDL:** RTL description, module design, and hardware logic implementation.
- **Combinational Logic:** Decoders, comparators, and arithmetic circuits.
- **Sequential Logic:** Counters, timing control, and sequential circuit design.
- **Arithmetic Circuits:** Binary addition, subtraction, and binary-to-BCD conversion.
- **Input Processing:** Push-button debouncing and digital input handling.
- **Display Control:** Seven-segment decoding and dynamic scanning.
- **Digital System Design:** Stopwatch and traffic light controller experiments.
- **FPGA Development Flow:** RTL design, simulation, synthesis, implementation, and bitstream generation.

## 6. Repository Notes

- This repository is a personal archive of FPGA experiments completed during the 2026 short-term coursework.
- The projects are based on coursework requirements and implemented using Verilog HDL.
- Each experiment is maintained in its own Vivado project directory.
- The repository is intended for personal learning, technical reference, and future review.
- Some project descriptions may be expanded as more implementation details and experimental results are documented.

---

<p align="center">
  <b>Author: Still</b>
  <br>
  FPGA Short-Term Coursework · 2026
</p>
