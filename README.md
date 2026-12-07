![FPGA DSP Engineering](banner.png)

# FPGA DSP — From Mathematical Model to Hardware

![Verilog](https://img.shields.io/badge/HDL-Verilog-007ACC?style=for-the-badge)
![Vivado](https://img.shields.io/badge/IDE-Vivado-E01F27?style=for-the-badge)
![MATLAB](https://img.shields.io/badge/Model-MATLAB-ED8B00?style=for-the-badge)
![FPGA](https://img.shields.io/badge/Platform-FPGA-238636?style=for-the-badge)
![Year](https://img.shields.io/badge/Year-2023-blue)

## Project Overview

This retrospective documents a professional FPGA R&D assignment from 2023 involving digital signal processing for GPS interference suppression. My work involved investigating the mathematical approach, developing portions of the solution and implementing custom RTL on FPGA hardware.

**Key result:** In the original hardware experiments, the implemented design qualitatively reproduced the behavior of the MATLAB reference model, according to my recollection. The project ended at this prototype validation stage.

## My Contribution

- Investigated the mathematical approach supplied with the assignment and independently developed parts of the solution.
- Wrote custom Verilog RTL and developed custom IP cores.
- Integrated vendor-provided computational IP in Xilinx Vivado.
- Used MATLAB-generated test samples stored in FPGA memory.
- Deployed the design on physical FPGA hardware and participated in hardware validation.

## Engineering Challenges

Translating a mathematical model into clock-driven hardware required attention to signed arithmetic, finite numerical precision, intermediate data widths, and synchronization of computational components. The archival files preserve comments and earlier implementation attempts, reflecting an iterative development process.

The project involved more than wrapping standard vendor IP: it also included custom computational RTL.

## Original Verilog Source Code

| Module | Description |
|---|---|
| [compensated_interference.v](compensated_interference.v) | Custom computational RTL from the original project |
| [complex_conjugate.v](complex_conjugate.v) | Signed complex arithmetic |
| [complex_signal.v](complex_signal.v) | Memory-backed test signal source |
| [FFT.v](FFT.v) | Experimental Xilinx FFT IP wrapper |
| [cordic_sqrt.v](cordic_sqrt.v) | Xilinx CORDIC IP wrapper |

The vendor IP cores are not claimed as my own implementations. The FFT excerpt represents an experiment, not evidence of its use in the final design.

## Historical Testbenches

| File | Scope |
|---|---|
| [test_FFT.v](test_FFT.v) | FFT experiment |
| [test_complex_signal.v](test_complex_signal.v) | Test signal source |
| [cordic_sqrt_test.v](cordic_sqrt_test.v) | CORDIC wrapper |

The archived RTL and stimulus-based testbenches have not been re-simulated for this repository. Some require missing vendor IP configurations or memory initialization files.

## Hardware Validation — December 2023

The original project was tested on a physical FPGA using MATLAB-generated samples. The following historical captures document hardware debugging with Xilinx Vivado ILA.

![Hardware debug capture 1](hardware-ila-01.png)

*Figure 1. Original hardware-debug capture.*

![Hardware debug capture 2](hardware-ila-02.png)

*Figure 2. Second original hardware-debug capture.*

These captures are archival evidence, not generated illustrations. They do not independently establish numerical agreement or interference suppression performance.

## Results and Limitations

| Milestone | Outcome |
|---|---|
| Custom RTL development | Implemented |
| Physical FPGA deployment | Performed |
| Comparison with MATLAB model | Qualitative agreement recalled by the author |
| Quantitative accuracy and performance | Not established by available records |
| Field validation and production readiness | Not documented |

## Technology Stack

Verilog HDL · Xilinx Vivado · FPGA · MATLAB · DSP · Custom IP · Testbenches · ILA

## Repository Scope

Selected historical engineering artifacts only. This is not a complete reproducible production design. No new simulation or hardware validation is claimed.

**Project year:** 2023  
**Project type:** Professional R&D  
**Project status:** Historical hardware prototype
