# Historical RTL excerpts and hardware validation (2023)

This directory contains selected archival Verilog files and original hardware-debug screenshots from a professional FPGA DSP research project. The files are presented as historical engineering evidence, not as a complete reproducible design.

## Selected source files

| File | Purpose |
| --- | --- |
| [`complex_conjugate.v`](rtl/complex_conjugate.v) | Signed complex arithmetic |
| [`complex_signal.v`](rtl/complex_signal.v) | Memory-backed complex test-signal source |
| [`FFT.v`](rtl/FFT.v) | Wrapper for a Xilinx FFT IP core |
| [`cordic_sqrt.v`](rtl/cordic_sqrt.v) | Wrapper for a Xilinx CORDIC IP core |

The [`testbench`](testbench/) directory contains corresponding historical stimulus-based testbenches for the signal source and the two IP wrappers. These excerpts have not been modified or re-simulated for this repository. The vendor IP configurations and memory initialization files required by some of them are not included. The FFT excerpt represents an experiment, not evidence of use in the final design. The IP cores themselves are not claimed as original implementations.

## Hardware validation

The original December 2023 report includes the following two captures in its hardware-testing section. They are archival evidence of FPGA debugging with an Integrated Logic Analyzer, not newly generated plots.

![Original hardware capture 1](images/hardware-ila-01.png)

*Figure 1. Original hardware-debug capture, December 2023.*

![Original hardware capture 2](images/hardware-ila-02.png)

*Figure 2. Second original hardware-debug capture, December 2023.*

The project author recalls that the hardware implementation reproduced the behavior of the MATLAB reference model. The captures alone do not establish numerical agreement, suppression efficiency, or field performance. No new hardware validation was performed for this retrospective.

## Scope

Selected excerpts only; the complete system, original technical documentation and vendor-generated IP are not distributed.
