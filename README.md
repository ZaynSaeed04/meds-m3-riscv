# MEDS — Module 3: RISC-V Instruction Set Architecture

A structured collection of exercises, practical implementations, reference materials, and a comprehensive RISC-V assembly programming assignment completed during **Module 3 of MEDS**.

This workspace documents my learning journey through the RISC-V Instruction Set Architecture (ISA), assembly programming, processor fundamentals, and machine-level operations.

---

## Repository Structure

```text
Meds-M3/
│
├── D1/
│   ├── d1-ex1
│   ├── d1-ex2.asm
│   ├── d1-ex3.asm
│   ├── d1-ex4.asm
│   ├── d1-ex5.asm
│   ├── d1-ex6.asm
│   ├── data.asm
│   └── hello.asm
│
├── D2/
│   ├── d2-ex1.asm
│   ├── d2-ex2.asm
│   ├── d2-ex3.asm
│   ├── d2-ex4.asm
│   └── d2-ex5.asm
│
├── D3/
│   ├── d3-ex1.asm
│   ├── d3-ex2.asm
│   ├── d3-ex3.asm
│   ├── d3-ex4.asm
│   ├── d3-ex5.asm
│   └── d3-ex6.asm
│
├── D4/
│   ├── d4-ex1.asm
│   ├── d4-ex2.asm
│   ├── d4-ex3.asm
│   ├── d4-ex6.asm
│   └── Day4-Exercise.pdf
│
├── Documents/
│   ├── Module3_RISCV_ISA.docx.pdf
│   ├── riscv-privileged.pdf
│   └── riscv-unprivileged.pdf
│
└── riscv-assembly-challenge/
    ├── docs/
    │   ├── ENCODING_WORKSHEET.pdf
    │   ├── EXTENSION_SUMMARY.pdf
    │   └── PRIVILEGED_SUMMARY.pdf
    │
    ├── screenshots/
    │   ├── Part.png
    │   ├── Part2.png
    │   └── Part3.png
    │
    ├── part1_array_ops.asm
    ├── part2_recursion.asm
    ├── part3_encoding.asm
    ├── .gitignore
    └── README.md
```

---

# Module Overview

The workspace is organized into four daily exercise directories, supporting documentation, and a separate comprehensive assembly programming assignment.

## Day 1 — Introduction to RISC-V Assembly

**Directory:** `D1/`

This directory contains the initial assembly exercises and introductory programs.

Files include:

- `hello.asm` — introductory assembly program.
- `data.asm` — data declarations and memory-related practice.
- `d1-ex1` to `d1-ex6` — daily exercise files.

**Learning focus:**

- RISC-V assembly fundamentals.
- Registers and basic instructions.
- Data declarations and memory representation.
- Basic program structure.
- Running assembly programs in a simulator.

## Day 2 — RISC-V Assembly Exercises

**Directory:** `D2/`

Contains five assembly exercise files.

```text
D2/
├── d2-ex1.asm
├── d2-ex2.asm
├── d2-ex3.asm
├── d2-ex4.asm
└── d2-ex5.asm
```

This directory maintains the practical exercises completed during the second day of the module.

## Day 3 — RISC-V Assembly Exercises

**Directory:** `D3/`

Contains six assembly exercise files.

```text
D3/
├── d3-ex1.asm
├── d3-ex2.asm
├── d3-ex3.asm
├── d3-ex4.asm
├── d3-ex5.asm
└── d3-ex6.asm
```

These exercises form the third part of the module's practical work.

## Day 4 — RISC-V Assembly Exercises

**Directory:** `D4/`

Contains the fourth day's assembly exercises and the corresponding exercise document.

```text
D4/
├── d4-ex1.asm
├── d4-ex2.asm
├── d4-ex3.asm
├── d4-ex6.asm
└── Day4-Exercise.pdf
```

The PDF provides the exercise reference material for Day 4.

---

# Reference Documents

**Directory:** `Documents/`

This directory contains the main reference documents used throughout Module 3.

| Document | Description |
|---|---|
| `Module3_RISCV_ISA.docx.pdf` | Module 3 RISC-V ISA learning material. |
| `riscv-privileged.pdf` | RISC-V Privileged Architecture specification. |
| `riscv-unprivileged.pdf` | RISC-V Unprivileged Architecture specification. |

These documents provide the architectural background for understanding RISC-V instructions, processor operation, privilege levels, and ISA extensions.

---

# Grand Assignment — RISC-V Assembly Challenge

**Directory:** `riscv-assembly-challenge/`

The Grand Assignment is maintained as a separate project within the Module 3 workspace.

It focuses on applying the concepts learned throughout the module through three major programming tasks and supporting architectural documentation.

### Part 1 — Array Operations

**File:** `part1_array_ops.asm`

Implementation of array-processing functions in RISC-V assembly.

Main objectives:

- Array traversal.
- Calculating array sums.
- Finding minimum and maximum values.
- Counting negative elements.
- Function arguments and return values.

### Part 2 — Recursion

**File:** `part2_recursion.asm`

Implementation of a recursive algorithm using RISC-V assembly.

Main objectives:

- Recursive function calls.
- Stack management.
- Saving and restoring registers.
- Return address handling.
- RISC-V calling conventions.

### Part 3 — Machine-Code Encoding

**File:** `part3_encoding.asm`

A practical implementation for understanding and extracting fields from RISC-V machine instructions.

The work covers all six fundamental instruction formats:

- R-Type
- I-Type
- S-Type
- B-Type
- U-Type
- J-Type

Main objectives:

- Understanding 32-bit instruction encoding.
- Extracting opcode and instruction fields.
- Logical shift operations.
- Bitwise masking.
- Machine-code representation.

### Supporting Documentation

| File | Description |
|---|---|
| `ENCODING_WORKSHEET.pdf` | Instruction encoding and field extraction. |
| `PRIVILEGED_SUMMARY.pdf` | Privilege levels, CSRs, and trap handling. |
| `EXTENSION_SUMMARY.pdf` | Study of RISC-V ISA extensions. |

### Execution Evidence

The `screenshots/` directory contains execution screenshots for the Grand Assignment.

---

# Development Environment

| Tool | Purpose |
|---|---|
| RARS | RISC-V assembly development and simulation. |
| Java | Runtime environment for RARS. |
| Linux (Ubuntu) | Development environment. |
| Git | Version control. |
| GitHub | Project hosting and documentation. |

### Running Assembly Programs

Launch RARS:

```bash
java -jar rars1_6.jar
```

To execute an assembly program:

1. Open the `.asm` file in RARS.
2. Assemble the program using `F3`.
3. Run the program using `F5`.
4. Inspect the output in the Run I/O window.

---

# Learning Outcomes

Through Module 3, I am developing practical knowledge of:

- RISC-V ISA fundamentals.
- Assembly programming and instruction execution.
- Register-based operations.
- Memory addressing and data representation.
- Conditional branching and loops.
- Function calls and calling conventions.
- Stack management and recursion.
- Machine-code encoding and instruction decoding.
- RISC-V privilege levels and control/status registers.
- Atomic, compressed, and vector instruction-set extensions.

---

# Author

**Zain Saeed**

MS IC Design  
University of Engineering and Technology (UET), Lahore, Pakistan.

**Technical Interests:**

- Computer Architecture
- RISC-V ISA
- Digital IC Design
- RTL Development
- Processor Microarchitecture
- VLSI Design

---

*MEDS — Module 3 | Learning by building, experimenting, and understanding the architecture beneath the code.*