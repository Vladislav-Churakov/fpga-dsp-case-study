# Historical RTL & Hardware Validation

> Original engineering materials from the 2023 FPGA DSP research project.

## Overview

This directory presents selected original Verilog modules,
testbenches, and hardware validation captures from my
professional FPGA development experience.

## RTL Source Code

| Module | Description |
|---|---|
| [complex_conjugate.v](rtl/complex_conjugate.v) | Signed complex arithmetic |
| [complex_signal.v](rtl/complex_signal.v) | Memory-backed complex signal source |
| [FFT.v](rtl/FFT.v) | Xilinx FFT IP core wrapper |
| [cordic_sqrt.v](rtl/cordic_sqrt.v) | Xilinx CORDIC IP core wrapper |

## Verification

The [testbench](testbench/) directory contains original
Verilog testbenches developed during the project.

These files are preserved as historical development
artifacts and have not been re-simulated.

Some modules require additional Xilinx IP configurations
and memory initialization files.

The FFT module represents an experimental part of
the development process.

## Hardware Validation

The following screenshots were captured during physical
FPGA testing in December 2023 using Xilinx Vivado ILA.

### Hardware Debug Capture 01

![Hardware validation 01](images/hardware-ila-01.png)

*Figure 1. Original FPGA hardware debug capture.*

### Hardware Debug Capture 02

![Hardware validation 02](images/hardware-ila-02.png)

*Figure 2. Original hardware validation waveform.*

## Results

During the original hardware experiments, the FPGA
implementation reproduced the behavior of the MATLAB
reference model, according to my recollection.

Quantitative accuracy and interference suppression
metrics are not available.

## Scope and Limitations

- Selected original RTL modules and testbenches.
- Original hardware debugging screenshots.
- No newly generated experimental results.
- No complete production implementation.
- Standalone build reproducibility has not been verified.

---

[Back to project overview](../README.md)
