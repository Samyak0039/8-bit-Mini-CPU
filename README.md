# 8-Bit CPU – Week 1 Submission

## Project Overview
This project involves designing a simple 8-bit CPU with a custom Instruction Set Architecture (ISA) and datapath. The processor uses an 8-bit instruction format, consisting of a 3-bit opcode and a 5-bit operand.

## 1. Instruction Set Architecture (ISA)

| Opcode | Instruction | Description |
|:---:|:---:|---|
| 000 | HALT | Stops processor execution |
| 001 | LOAD | Loads data from RAM into the accumulator |
| 010 | STORE | Stores accumulator data into RAM |
| 011 | ADD | Adds RAM data to the accumulator |
| 100 | SUB | Subtracts RAM data from the accumulator |
| 101 | JMP | Performs an unconditional jump |
| 110 | JZ | Jumps if the Zero Flag is set |
| 111 | AND | Performs bitwise AND operation |

**Instruction Format:** `[7:5] Opcode | [4:0] Operand`

## 2. Datapath Architecture

The datapath consists of the following major components:

- Program Counter (PC)
- Instruction ROM
- Control Unit
- Program Counter Incrementer
- PC Multiplexer
- RAM
- Accumulator Register
- Accumulator Multiplexer
- Arithmetic Logic Unit (ALU)
- Zero Detector
- Zero Flag Register

The datapath supports instruction fetching, decoding, arithmetic and logical operations, memory access, and conditional branching.

## 3. Assembly Program

The following program calculates the sum of integers from 1 to 10.

```asm
LOAD 16
LOOP:
ADD 15
STORE 15
LOAD 16
SUB 14
STORE 16
JZ DONE
JMP LOOP
DONE:
HALT
```

### Initial Memory Values

| Memory Address | Initial Value | Purpose |
|:---:|:---:|---|
| 14 | 1 | Decrement value |
| 15 | 0 | Stores the running sum |
| 16 | 10 | Loop counter |

### Expected Result

After execution:

- Memory location 15 = 55
- Memory location 16 = 0
- Zero Flag = 1
- Processor enters HALT state

## 4. Week 1 Deliverables

- Custom 8-bit Instruction Set Architecture
- Datapath architecture diagram
- Assembly program for calculating the sum from 1 to 10

**Note:** This submission covers the initial CPU architecture design. RTL implementation and simulation will be addressed in subsequent stages.
