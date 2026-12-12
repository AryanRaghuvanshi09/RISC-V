## 32-bit Single-Cycle RISC-V Processor

## Overview
Designed and implemented a 32-bit RISC-V processor using Verilog HDL, based on a single-cycle microarchitecture. The project focuses on understanding processor datapath design, instruction execution, control signal generation, and RTL verification.

## Architecture
The processor follows a single-cycle architecture in which each instruction is executed within one clock cycle.

### Main Components
- **Program Counter (PC):** Maintains the address of the current instruction.
- **Instruction Memory:** Stores and provides instructions to the processor.
- **Control Unit:** Generates control signals based on instruction opcode and function fields.
- **Register File:** Contains 32 general-purpose registers for operand storage.
- **Immediate Generator:** Extracts and sign-extends immediate values from instructions.
- **ALU:** Performs arithmetic and logical operations.
- **Data Memory:** Supports memory read and write operations.
- **PC Adder:** Calculates the next sequential instruction address (PC + 4).

## Tools & Technologies
- Verilog HDL
- Icarus Verilog – RTL compilation and simulation
- GTKWave – Waveform analysis
- VS Code – Development environment

## Project Structure
```text
RISC-V-Processor/
│
├── PC.v
├── PC_adder.v
├── instruction_mem.v
├── Registerfile.v
├── alu.v
├── alu_decoder.v
├── control_unit.v
├── datamemory.v
├── signxtend.v
├── single_cycle_top.v
├── single_cycle_top_tb.v
└── README.md
```

## Simulation

### 1. Compile the Verilog design
```bash
iverilog -g2012 -o out.vvp single_cycle_top_tb.v
```

### 2. Run the simulation
```bash
vvp out.vvp
```

### 3. View waveforms
```bash
gtkwave dump.vcd
```

## Key Learning Outcomes
- Understanding RISC-V ISA and processor datapath architecture.
- RTL design using Verilog HDL.
- Instruction decoding and control signal generation.
- ALU design and arithmetic operations.
- Functional verification using testbenches.
- Simulation and waveform debugging.

## Future Improvements
- Extend instruction support to additional RV32I instructions.
- Implement branch and jump instruction handling.
- Improve verification through directed and randomized testbenches.
- Explore pipelined processor architecture.



**Note:** This project is a work in progress. Instruction coverage and functional verification are subject to ongoing development.
