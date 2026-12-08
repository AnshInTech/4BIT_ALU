# 4-Bit ALU Design Using Verilog HDL

## 📌 Project Overview

This project focuses on the design and implementation of a **4-bit Arithmetic Logic Unit (ALU)** using Verilog HDL.

An Arithmetic Logic Unit (ALU) is a fundamental component of a CPU responsible for performing arithmetic and logical operations on binary data.

The objective of this project is to understand digital logic design, modular Verilog programming, combinational circuits, and how individual hardware components work together to build a basic processor datapath.

## 🎯 Project Objectives

- Understand the internal working of an ALU.
- Implement arithmetic circuits using Verilog HDL.
- Design and integrate individual logic modules.
- Understand multiplexers and operation selection.
- Develop and simulate digital circuits.
- Build a foundation for designing an 8-bit RISC processor.

## 🏗️ Architecture

The planned ALU architecture consists of parallel operation modules connected to an 8:1 multiplexer.

**Block diagram:**

```text
          A[3:0]       B[3:0]
             |            |
       +-----+------------+-----+
       |                        |
       v                        v
  +----------+             +----------+
  |  Adder   |             | Subtractor|
  +----------+             +----------+
       |                        |
       +-----------+------------+
                   |
       +-----------+------------+
       |           |            |
       v           v            v
   +--------+  +--------+  +-----------+
   | Logic  |  |Compare |  | Other Ops |
   |  Unit  |  |  Unit  |  |           |
   +--------+  +--------+  +-----------+
       |           |            |
       +-----------+------------+
                   |
                   v
             +-----------+
 S[2:0] ---->|  8:1 MUX  |
             +-----------+
                   |
                   v
                Y[3:0
