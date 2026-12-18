# Synchronous FIFO
This repository contains the Verilog Code of a Parameterized Synchronous FIFO.
## Table of Contents
1.  [Author](#author)
2.  [Introduction](#introduction)
3.  [Operation](#operation)
4.  [Design](#design)
5.  [Testbench](#testbench)
6.  [Results](#results)
7.  [Conclusion](#conclusion)
8.  [References](#references)

## Author
[Gundra Samuel Rohan](www.linkedin.com/in/samuel-rohan-gundra-466645252), M. Tech - Microelectronics & VLSI Design 2026-28,   NITC
## Introduction
- FIFO stands for "First-In, First-Out." It is a type of data structure or buffer in which the first data element added (the "first in") is the first one to be removed (the "first out"). This structure is commonly used in scenarios where order of operations is important.
- In a Synchronous FIFO, both read and write operations are performed synchronously by the same clock signal. This design ensures the order of processed data is same as the order of received data.
- Synchronous FIFOs are primarily used to buffer data when the rate of data transfer exceeds the rate of data processing. This is particularly important in high-speed systems where timing discrepancies can lead to data loss or corruption.
### Depth and Width
 - The depth of a FIFO refers to the total number of data entries it can hold at any given time. It determines how much data can be buffered between the writing and reading processes.
 - The width of a FIFO refers to the number of bits that can be stored in each entry or slot within the FIFO. It essentially defines how much data can be written or read in one operation.
## Operation
In a Synchronous FIFO, the read and write operations are handled by the same clock input. The write pointer always points to the next word to be written. On a FIFO-write operation, the memory location pointed to by the write pointer is written, and then the write pointer is incremented to point to the next location to be written. Similarly, the read pointer always points to the current FIFO word to be read. On reset, both pointers are set to zero. When the first data word is written to the FIFO, the write pointer increments, the empty flag is cleared, and the read pointer, which is still addressing the contents of the first FIFO memory word, immediately drives that first valid word onto the FIFO data output port to be read by the receiver logic. The FIFO is empty when the read and write pointers are both equal, and it is full when the write pointer has wrapped around and caught up to the read pointer.
![Sync FIFO](https://github.com/rohann-9/Synchronous-FIFO/blob/main/Assets/Sync.png)
### Full, empty and wrap around condition
The conditions for the FIFO to be full or empty are as follows:

-   **Empty Condition**: The FIFO is empty when the read and write pointers are both equal. This condition happens when both pointers are reset to zero during a reset operation, or when the read pointer catches up to the write pointer, having read the last word from the FIFO.
    
-   **Full Condition**: The FIFO is full when the write pointer has wrapped around and caught up to the read pointer. This means that the write pointer has incremented past the final FIFO address and has wrapped around to the beginning of the FIFO memory buffer.
    

To distinguish between the full and empty conditions when the pointers are equal, an extra bit is added to each pointer. This extra bit helps in identifying whether the pointers have wrapped around:

-   **Wrapping Around Condition**: When the write pointer increments past the final FIFO address, it will increment the unused Most Significant Bit (MSB) while setting the rest of the bits back to zero. The same is done with the read pointer. If the MSBs of the two pointers are different, it means that the write pointer has wrapped one more time than the read pointer. If the MSBs of the two pointers are the same, it means that both pointers have wrapped the same number of times.

This design technique helps in accurately determining the full and empty conditions of the FIFO.
### Signal Definition
1. **clk** : Clock Signal.
2. **wr** : Write enable.
3. **rd** : Read enable.
4. **rst** : Active high synchronous reset.
5. **data_in** : Write data bits.
6. **data_out** : Read data bits.
7. **full** : FIFO full flag. Goes high if the FIFO memory is full.
8. **empty** : FIFO empty flag. Goes high if the FIFO memory is empty.
## Design
[syn_fifo.v](https://github.com/rohann-9/Synchronous-FIFO/blob/main/Synchronous%20FIFO/syn_fifo.v) is the verilog code for the design module. This module is a FIFO implementation with Synchronous clock for write and read operations. It consists of a 16x8 memory, a procedural assignment block for write and operations, handling write and read pointers and continuous assignments for the full and empty flags. The RTL Schematics of this module is given below.
![RTL Schematic](https://github.com/rohann-9/Synchronous-FIFO/blob/main/Assets/Schematic.png)

## Testbench
[syn_fifo_tb.v](https://github.com/rohann-9/Synchronous-FIFO/blob/main/Synchronous%20FIFO/syn_fifo_tb.v) is the verilog code for the testbench module. The testbench for the FIFO module generates random data and writes it to the FIFO, then reads it back and compares the results. The testbench includes two cases : 
1. Write data to make the FIFO full.
2. Read data to make the FIFO empty.

The testbench uses clock signals for writing and reading, and includes reset signals to initialize the FIFO. The testbench finishes after running the test cases. Simulation waveform is given below.
![Sim Waveform](https://github.com/rohann-9/Synchronous-FIFO/blob/main/Assets/Sim%20Waveform.png)
## Results
The Synchronous FIFO design was tested using a testbench. The following results are observed :
1. **Correct Data Write and Read operations** : The FIFO correctly stored data when written to and retrieved the exact same data when read from. This was validated across multiple test cases.
2. **Full and Empty conditions** : The FIFO accurately indicated full and empty conditions. When the FIFO was full, additional write operations were correctly prevented, and when the FIFO was empty, additional read operations were correctly halted.
## Conclusion
The design and implementation of a Synchronous FIFO (First-In-First-Out) memory using Verilog HDL successfully demonstrates the core principles of data buffering between producer and consumer modules operating under a common clock domain. The testbench validated the FIFO's functionality across different scenarios, proving the design's correctness and efficiency.

Overall, the Synchronous FIFO serves as a fundamental building block in digital systems for applications such as data buffering between modules of differing throughput, pipeline stalling management. 

## References
[Chip Verify Blog - Synchronous FIFO](https://chipverify.com/verilog/synchronous-fifo)


