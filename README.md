# 32-bit Single-Cycle RISC-V Processor

A synthesizable 32-bit single-cycle RISC-V processor designed from scratch using Verilog HDL and verified using Xilinx Vivado.

## Architecture

- 32-bit datapath implementing a subset of RV32I
- Single-cycle execution
- Harvard architecture with separate instruction and data memories
- 32 general-purpose registers
- 1 KiB instruction memory and 1 KiB data memory
- Arithmetic, logical, shift and comparison operations
- Conditional branching and jump instructions
- Aligned word load and store operations

## RTL Modules

- Program Counter
- Instruction Memory
- Instruction Fetch
- Register Bank
- 32-bit ALU
- Immediate Generator
- Main Control Unit
- ALU Control Unit
- Branch Comparator
- Data Memory
- ALU Input Multiplexers
- Writeback Multiplexer
- Next PC Logic
- Integrated RISC-V CPU

## Functional Verification

Self-checking Verilog testbenches were used to verify processor functionality.

| Test | Result |
|---|---|
| Arithmetic operations | PASS |
| Load and store operations | PASS |
| Conditional branching in bubble sort | PASS |
| Bubble sort algorithm | PASS |

Bubble sort input: `[5, 12, 3, 8, 2]`

Verified output: `[2, 3, 5, 8, 12]`

## Synthesis Results

**Tool:** Xilinx Vivado 2025.2

**Target FPGA:** Kintex-7 XC7K70T

| Resource | Utilization |
|---|---:|
| Slice LUTs | 563 |
| LUTs as Logic | 387 |
| LUTs as Memory | 176 |
| Flip-Flops | 40 |
| Block RAM | 0 |
| DSP Blocks | 0 |
| Inferred Latches | 0 |

## Post-Synthesis Timing Analysis

| Parameter | Result |
|---|---:|
| Target Clock Frequency | 100 MHz |
| Clock Period | 10 ns |
| Worst Setup Slack | +3.570 ns |
| Worst Hold Slack | +0.144 ns |
| Total Negative Slack | 0 ns |
| Failing Timing Endpoints | 0 |
| Critical Data Path Delay | 6.076 ns |

All specified post-synthesis timing constraints were met.

These results are preliminary and may reflect optimization of the fixed instruction-memory program. Physical FPGA implementation and board-level verification have not yet been performed.

## Tools Used

- Verilog HDL
- Xilinx Vivado
- VS Code
- Git and GitHub
- RISC-V Assembly

## Future Improvements

- Five-stage pipelined architecture
- Hazard detection and forwarding
- Full RV32I compliance
- Runtime program loading
- Custom hardware accelerators
- FPGA deployment

## Author

**Mukul Dhangar**

B.Tech VLSI Engineering  
National Institute of Technology Delhi
