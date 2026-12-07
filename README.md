![FPGA DSP Engineering](banner.png)

# FPGA DSP — From Mathematical Model to Hardware

![Verilog](https://img.shields.io/badge/HDL-Verilog-007ACC?style=for-the-badge)
![Vivado](https://img.shields.io/badge/IDE-Vivado-E01F27?style=for-the-badge)
![MATLAB](https://img.shields.io/badge/Model-MATLAB-ED8B00?style=for-the-badge)
![FPGA](https://img.shields.io/badge/Platform-FPGA-238636?style=for-the-badge)

![Status](https://img.shields.io/badge/Status-Hardware_Validated-success)
![Year](https://img.shields.io/badge/Year-2023-blue)

[Русская версия](README.ru.md)

---

## Project Overview

A professional FPGA engineering case study based on an
R&D project conducted in 2023.

The original engineering task involved implementing
a digital signal processing algorithm related to GPS
interference suppression on FPGA hardware.

## Key Result

> The FPGA implementation reproduced the behavior
> of the MATLAB reference model during hardware testing.

The project concluded at the hardware validation stage.

## My Contribution

- Investigation of the mathematical approach.
- Independent development of parts of the solution.
- RTL development using Verilog HDL.
- Development of custom IP cores.
- Integration of Xilinx IP components.
- Working with MATLAB-generated test data.
- FPGA deployment and hardware debugging.

## Development Workflow

| Stage | Activity |
|---|---|
| 01 | Problem definition |
| 02 | Algorithm investigation |
| 03 | RTL development |
| 04 | IP core integration |
| 05 | Functional verification |
| 06 | FPGA deployment |
| 07 | Hardware validation |

## Original Verilog Source Code

Selected historical source files from the 2023 project.

| Module | Description |
|---|---|
| [complex_conjugate.v](complex_conjugate.v) | Signed complex arithmetic |
| [complex_signal.v](complex_signal.v) | Memory-backed signal source |
| [FFT.v](FFT.v) | Xilinx FFT IP core wrapper |
| [cordic_sqrt.v](cordic_sqrt.v) | Xilinx CORDIC IP core wrapper |

## Original Testbenches

| File | Purpose |
|---|---|
| [test_FFT.v](test_FFT.v) | FFT verification |
| [test_complex_signal.v](test_complex_signal.v) | Signal source verification |
| [cordic_sqrt_test.v](cordic_sqrt_test.v) | CORDIC verification |

These historical files have not been re-simulated.
Some require additional vendor IP configurations.
The vendor IP cores are not my original implementations.

## Hardware Validation

Original screenshots captured during physical FPGA
testing in December 2023 using Xilinx Vivado ILA.

### Hardware Debug Capture 01

![Hardware validation 01](hardware-ila-01.png)

*Figure 1. Original FPGA hardware debug capture.*

### Hardware Debug Capture 02

![Hardware validation 02](hardware-ila-02.png)

*Figure 2. Original hardware validation waveform.*

## Results and Limitations

### Achievements

- Hardware implementation of a mathematical approach.
- Custom RTL and IP core development.
- Successful deployment to physical FPGA hardware.
- Qualitative agreement with the MATLAB reference model,
  according to my recollection.

### Limitations

- Quantitative accuracy metrics are not available.
- Field validation was not documented.
- Standalone build reproducibility has not been verified.
- The FFT module represents an experimental component.

## Technology Stack

| Area | Technology |
|---|---|
| HDL | Verilog |
| IDE | Xilinx Vivado |
| Reference model | MATLAB |
| Hardware | FPGA |
| Application | Digital Signal Processing |
| Hardware debugging | Integrated Logic Analyzer |

## Repository Scope

This repository presents selected historical engineering
materials rather than a complete production implementation.

---

**Project year:** 2023

**Project type:** Professional R&D

**Project status:** Hardware-validated research prototype
