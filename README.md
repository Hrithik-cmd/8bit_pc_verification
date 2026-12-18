# 8-bit Sequential Program Counter Verification Using SystemVerilog

## Overview

This project implements a class-based SystemVerilog verification environment for an 8-bit sequential Program Counter (PC).

The objective is to develop a reusable, modular, and scalable verification environment using native SystemVerilog features without relying on UVM.

The verification architecture follows a transaction-based approach and includes a generator, driver, monitor, reference model, and scoreboard.

This project focuses on strengthening sequential verification fundamentals, including clock synchronization, state-transition checking, reset handling, and functional correctness.

## Design Under Test (DUT)

The DUT is an 8-bit sequential Program Counter supporting the following operations:

| Signal           | Direction | Description                   |
| ---------------- | --------- | ----------------------------- |
| `clk`            | Input     | Clock signal                  |
| `rst`            | Input     | Active-high synchronous reset |
| `en`             | Input     | Enables PC increment          |
| `load`           | Input     | Enables loading external data |
| `load_data[7:0]` | Input     | Data to be loaded into PC     |
| `pc_out[7:0]`    | Output    | Current PC value              |

### State Transition and Control Priority

The PC updates on the rising edge of the clock.

The control priority is:

**Reset > Load > Enable/Increment > Hold**

| Condition                       | Operation                     |
| ------------------------------- | ----------------------------- |
| `rst = 1`                       | PC is reset to 0              |
| `rst = 0`, `load = 1`           | PC loads `load_data`          |
| `rst = 0`, `load = 0`, `en = 1` | PC increments by 1            |
| `rst = 0`, `load = 0`, `en = 0` | PC retains its previous value |

The PC uses 8-bit arithmetic, so overflow from 255 to 0 is handled naturally.

## Verification Architecture

The testbench follows a modular, class-based architecture.

### Components

| Component       | Responsibility                                          |
| --------------- | ------------------------------------------------------- |
| Generator       | Generates directed and randomized transactions          |
| Driver          | Applies stimulus to the DUT through a virtual interface |
| Monitor         | Samples DUT inputs and outputs synchronously            |
| Reference Model | Predicts the expected PC state                          |
| Scoreboard      | Compares the DUT output against the reference model     |
| Transaction     | Encapsulates stimulus and observed data                 |

### Communication Architecture

SystemVerilog mailboxes are used for communication between verification components.

The monitor distributes observed transactions to both the reference model and scoreboard.

The reference model calculates the expected PC value and forwards it to the scoreboard for comparison.

The scoreboard reports transaction-level pass/fail results and signals test completion.

## Project Structure

```text
8bit_pc_verification/
│
├── rtl/
│   └── pc.sv
│
├── testbench/
│   ├── components/
│   │   ├── transaction.sv
│   │   ├── generator.sv
│   │   ├── driver.sv
│   │   ├── monitor.sv
│   │   ├── pc_reff.sv
│   │   └── scoreboard.sv
│   │
│   ├── pc_interface.sv
│   ├── pc_pkg.sv
│   └── testbench.sv
│
├── sim/
│   └── run.do
│
├── outputs/
│   ├── logs/
│   ├── screenshots/
│   └── waveforms/
│
├── docs/
│
├── .gitignore
└── README.md
```

## Verification Features

The current verification environment includes:

- Class-based, transaction-driven stimulus generation.
- Directed and randomized testing.
- Virtual interface-based DUT communication.
- Clock-synchronized stimulus application.
- Monitor sampling using a SystemVerilog clocking block.
- Stateful reference model for sequential behavior prediction.
- Mailbox-based inter-component communication.
- Scoreboard-based output checking.
- Reset, load, increment, and hold operation checking.
- Reset priority checking.
- Automatic test completion and pass/fail reporting.

## Simulation Environment

The project is developed and simulated using:

- **HDL:** SystemVerilog
- **Simulator:** Siemens QuestaSim 10.7c
- **Editor:** Visual Studio Code
- **Version Control:** Git and GitHub

### Running the Simulation

Ensure QuestaSim is installed and accessible from the terminal.

From the project root directory, execute:

```bash
vsim -do sim/run.do
```

The simulation script handles compilation, elaboration, waveform setup, and execution.

## Learning Objectives

This project is part of a broader progression toward advanced functional verification.

Key learning objectives include:

- Understanding sequential RTL verification.
- Developing reusable class-based testbench components.
- Managing clock synchronization and simulation scheduling.
- Implementing stateful reference models.
- Understanding transaction-level communication.
- Developing effective scoreboard architectures.
- Building confidence in debugging and simulation-based verification.

## Future Enhancements

Planned enhancements include:

- Functional coverage implementation.
- SystemVerilog Assertions (SVA).
- Directed corner-case testing.
- Improved constrained-random stimulus.
- Coverage-driven verification.
- Regression testing and verification documentation.

## Author

**Hrithik Sarkar**

B.Tech - Electronics Engineering
Specialization: VLSI Design & Technology

**Interests:** RTL Design, Functional Verification, FPGA, ASIC, and Semiconductor Engineering.

---

*This project is developed as part of a hands-on learning progression toward professional SystemVerilog and UVM-based functional verification.*