![FPGA DSP Engineering](banner.png)
# FPGA DSP — From Mathematical Model to Hardware

**Engineering case study · Professional R&D project · 2023**

`Verilog HDL` · `FPGA` · `Xilinx Vivado` · `MATLAB` · `DSP` · `IP Cores`

[Русская версия](README.ru.md) · [Verification & results](docs/verification.md)

---

## Overview

In 2023, I worked on a professional FPGA-based digital signal processing project related to GNSS (GPS) interference suppression. The engineering objective was to translate an investigated mathematical approach into a hardware prototype and evaluate its behavior against a reference model.

**Outcome:** during bench testing, the implementation on physical FPGA hardware reproduced the behavior of the MATLAB reference model, according to my project recollection. The work concluded at this prototype-validation stage.

This repository is a retrospective engineering case study, not a release of the original implementation.

## My contribution

- Investigated a mathematical approach provided in part by the project team and independently developed parts of the solution.
- Implemented custom RTL modules in Verilog HDL.
- Developed custom IP cores and worked with existing IP components in Xilinx Vivado.
- Worked with test data generated in MATLAB and stored in FPGA memory.
- Deployed the design to physical FPGA hardware and evaluated its behavior against the reference model.

## Development journey

```mermaid
flowchart LR
    A["Research & requirements"] --> B["RTL development"]
    B --> C["Functional verification"]
    C --> D["FPGA prototype"]
    D --> E["Hardware validation"]
```

*Development milestones, not a system architecture or signal-processing diagram.*

| Period | Activity |
| --- | --- |
| September 2023 | Early development and verification experiments |
| October–November 2023 | RTL development, IP integration and component testing |
| December 2023 | Prototype evaluation and engineering report |

The timeline is reconstructed from dates in the retained source files and report.

## Engineering skills

| Area | Experience |
| --- | --- |
| RTL design | Verilog HDL, custom digital logic |
| FPGA development | Xilinx Vivado, IP core development and integration |
| DSP | Translating mathematical requirements into hardware-oriented logic |
| Verification | Verilog testbenches, MATLAB reference data |
| Hardware | FPGA deployment, embedded memory, bench evaluation |

## Results and scope

| Milestone | Evidence / status |
| --- | --- |
| RTL development | Retained source files |
| Functional verification | Retained testbenches and modeling figures |
| Physical FPGA deployment | Confirmed by personal recollection and historical report |
| Reference-model agreement | Qualitative result reported from personal recollection |
| Quantitative accuracy / performance | Not established in the available records |
| Field validation | Not performed or documented within the scope of this case study |

The project ended after hardware validation. It was a research prototype, not a field-qualified product. I do not claim a measured interference suppression level, bit-exact agreement, throughput, or production readiness.

For additional context, see [Verification & results](docs/verification.md).

## Engineering takeaways

- A hardware prototype is best assessed against a clearly defined reference.
- RTL development, functional verification and hardware validation are distinct milestones.
- Qualitative agreement is meaningful, but should not be confused with quantified performance.
- A retrospective is more useful when it separates completed work from unverified claims.

## Repository scope

This public-facing case study is intentionally documentation-only. Original employer-owned RTL, test vectors, mathematical details, hardware captures and internal reports are excluded. No permission to redistribute those materials is assumed.

The focus is my engineering contribution and the demonstrated development milestone, rather than the disclosure of an employer's implementation.

---

**Project status:** historical hardware-validated research prototype · 2023
