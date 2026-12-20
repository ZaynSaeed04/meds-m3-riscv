# RISC-V Assembly Challenge

A hands-on RISC-V assembly programming project covering array operations, recursion, machine-code encoding, and the RISC-V privileged architecture and instruction-set extensions.

The goal of this project is to develop a practical understanding of how RISC-V instructions work, how assembly programs interact with memory and registers, and how high-level operations are represented at the machine-code level.

---

## Project Overview

This assignment is divided into three programming tasks and two self-study deliverables.

| Part | Topic | Main Objective |
|---|---|---|
| Part 1 | Array Operations | Implement array-processing functions in RISC-V assembly. |
| Part 2 | Recursion | Implement a recursive algorithm while following the RISC-V calling convention. |
| Part 3 | Instruction Encoding | Understand and decode RISC-V machine instructions. |
| Self-Study 1 | Privileged Architecture | Study privilege levels, CSRs, and trap handling. |
| Self-Study 2 | ISA Extension | Explore an extension of the RISC-V ISA. |

## Repository Structure

```text
riscv-assembly-challenge/
│
├── README.md
├── .gitignore
│
├── part1_array_ops.asm
├── part2_recursion.asm
├── part3_encoding.asm
│
├── docs/
│   ├── ENCODING_WORKSHEET.pdf
│   ├── PRIVILEGED_SUMMARY.pdf
│   └── EXTENSION_SUMMARY.pdf
│
└── screenshots/
    ├── part1/
    ├── part2/
    └── part3/
```

---

# Part 1 — Array Operations

**Objective:** Implement basic array-processing functions using RISC-V assembly.

The program works with an array containing at least 12 signed integers, including positive values, negative values, and zero.

### Required Functions

| Function | Description |
|---|---|
| `sum_array` | Calculate the sum of all array elements. |
| `find_min` | Find the minimum element. |
| `find_max` | Find the maximum element. |
| `count_negative` | Count the number of negative elements. |

### Function Calling Convention

Each function receives its arguments through the following registers:

| Register | Purpose |
|---|---|
| `a0` | Address of the array |
| `a1` | Number of array elements |
| `a0` (return) | Function result |

The implementation should follow the RISC-V calling convention and preserve registers where required.

### Concepts Covered

- Memory addressing and pointers
- Array traversal
- Loops and conditional branches
- Signed integer comparisons
- Function calls and return values
- Register usage and calling conventions

**Source file:** `part1_array_ops.s`

---

# Part 2 — Recursive Programming

**Objective:** Implement a genuine recursive algorithm in RISC-V assembly.

This part focuses on understanding how recursive function calls work at the assembly level.

The planned implementation uses **memoized Fibonacci**, where previously calculated results are stored and reused to avoid unnecessary recursive calculations.

### Concepts Covered

- Recursive function calls
- Base cases and recursive cases
- Stack pointer (`sp`)
- Return address (`ra`)
- Saving and restoring registers
- Stack frame management
- Function calling convention
- Memoization and memory usage

The implementation should demonstrate correct handling of recursive calls and stack management.

**Source file:** `part2_recursion.s`

---

# Part 3 — RISC-V Machine-Code Encoding

**Objective:** Understand how RISC-V assembly instructions are represented as 32-bit machine instructions.

This part covers the six fundamental instruction formats of the base RISC-V ISA.

### Instruction Formats

| Format | Description |
|---|---|
| R-Type | Register-to-register operations |
| I-Type | Immediate and load operations |
| S-Type | Store operations |
| B-Type | Conditional branch operations |
| U-Type | Upper immediate operations |
| J-Type | Unconditional jump operations |

### Required Work

1. Select one instruction from each of the six formats.
2. Convert each assembly instruction into its 32-bit machine-code representation.
3. Identify the relevant instruction fields.
4. Extract the fields programmatically using RISC-V assembly instructions.
5. Display the extracted values.

### Instruction Fields

The decoder examines the following bit positions:

| Field | Bit Positions |
|---|---|
| Opcode | `[6:0]` |
| Field 1 | `[11:7]` |
| Field 2 | `[19:15]` |
| Field 3 | `[14:12]` |

**Important:** These are fixed bit slices. Their semantic meanings differ between instruction formats. For example, bits `[11:7]` represent an immediate portion in S-Type and B-Type instructions rather than a destination register.

### Concepts Covered

- 32-bit instruction representation
- Binary and hexadecimal conversion
- RISC-V instruction formats
- Bitwise operations
- Logical shifts
- Instruction decoding
- Machine-code analysis

**Source file:** `part3_encoding.s`

**Supporting worksheet:** `docs/ENCODING_WORKSHEET.md`

---

# Self-Study Deliverables

## 1. RISC-V Privileged Architecture

**File:** `docs/PRIVILEGED_SUMMARY.md`

A summary of the RISC-V privileged architecture covering:

- Privilege levels: Machine (M), Supervisor (S), and User (U).
- Control and Status Registers (CSRs).
- Important CSRs, including:
  - `mstatus`
  - `mtvec`
  - `mepc`
  - `mcause`
  - `mtval`
- Exceptions and interrupts.
- Trap handling flow.
- Returning from traps using `MRET`.

**Reference:** [RISC-V Privileged Architecture Specification](https://docs.riscv.org/reference/isa/priv/priv-index.html)

## 2. RISC-V Instruction Set Extension

**File:** `docs/EXTENSION_SUMMARY.md`

Study an optional RISC-V extension and explain:

- What the extension adds to the base ISA.
- Its important instructions.
- How it works.
- Its practical applications.

Possible extensions:

| Extension | Purpose |
|---|---|
| A — Atomic | Atomic memory operations and synchronization. |
| C — Compressed | 16-bit compressed instruction encodings. |
| V — Vector | Vector processing and data-parallel operations. |

**Official References:**

- [A — Atomic Extension](https://docs.riscv.org/reference/isa/unpriv/a-st-ext.html)
- [C — Compressed Extension](https://docs.riscv.org/reference/isa/unpriv/c-st-ext.html)
- [V — Vector Extension](https://docs.riscv.org/reference/isa/unpriv/v-st-ext.html)

---

# Development Environment

The project is developed using:

| Tool | Purpose |
|---|---|
| RARS | RISC-V assembly programming and simulation |
| Git | Version control |
| GitHub | Project hosting and submission |
| Linux | Development environment |

### Installing and Running RARS

RARS requires Java.

Check whether Java is installed:

```bash
java -version
```

Run RARS:

```bash
java -jar rars1_6.jar
```

Alternatively, if RARS is configured as a command:

```bash
rars
```

### Running an Assembly Program

1. Open RARS.
2. Open the required `.asm` file.
3. Assemble the program using `F3`.
4. Execute it using `F5`.
5. Observe the output in the Run I/O window.
6. Verify the result against the expected output.

**Compatibility note:** The assignment originally specifies Venus compatibility. RARS is being used as the development simulator; compatibility with Venus and its system-call conventions must be checked separately before claiming Venus validation.

---

# Screenshots and Verification

The `screenshots/` directory contains execution evidence for the three programming tasks.

Suggested organization:

```text
screenshots/
├── part1/
│   └── array_operations.png
│
├── part2/
│   └── recursive_fibonacci.png
│
└── part3/
    └── instruction_decoder.png
```

Each screenshot should demonstrate successful program execution and relevant output.

---

# Learning Outcomes

By completing this project, the following concepts should become clearer:

- How RISC-V assembly instructions operate.
- How registers and memory are used in assembly programming.
- How functions receive arguments and return results.
- How recursion is implemented using the stack.
- How machine instructions are encoded into binary.
- How instruction fields can be extracted using bitwise operations.
- How privilege levels and traps are handled by a processor.
- How optional ISA extensions expand processor capabilities.

---

# Project Progress

- [ ] Part 1 — Array Operations
- [ ] Part 2 — Recursive Algorithm
- [ ] Part 3 — Machine-Code Encoding and Decoder
- [ ] Encoding Worksheet
- [ ] Privileged Architecture Summary
- [ ] ISA Extension Summary
- [ ] Execution Screenshots
- [ ] Final GitHub Repository Review

---

## Author

**Zain Saeed**  
MS IC Design — UET Lahore

**Project:** RISC-V Assembly Challenge

**Focus Areas:** Computer Architecture | RISC-V ISA | Assembly Programming | Processor Design

---

*This repository is an educational project focused on understanding RISC-V assembly programming and the underlying architecture of modern processors.*