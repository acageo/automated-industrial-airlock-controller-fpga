# 12-State One-Hot Airlock Controller (Gowin GW5A / Sipeed Tang Primer 25K)

A hardware-first, 12-state Finite State Machine (FSM) controller for an automated industrial airlock, designed from first principles using a hand-drawn state diagram, truth tables, Boolean equations, and low-level structural SystemVerilog targeting the **Sipeed Tang Primer 25K** (**Gowin GW5A** FPGA).

## Hardware Demonstration

[![12-State One-Hot Airlock Controller — FPGA (Gowin GW5A / Sipeed Tang Primer 25K)](https://img.youtube.com/vi/f01e7e1W9bY/maxresdefault.jpg)](https://youtu.be/f01e7e1W9bY)

*Click the image above to watch the full 23-minute walkthrough and live Tang Primer 25K demo on YouTube.*


## Project Overview

This controller manages safe entry and exit sequences through a sealed airlock chamber across 12 One-Hot states (`S00_READY` through `S11_SOS`), coordinating inner/outer door locks, pressurization/depressurization, decontamination spray, multi-state timers, and service/emergency overrides:

- **Idle / Ready (`00_READY`):** Waits for valid entry (`BTN_I`) or exit (`BTN_O`) requests while enforcing a simultaneous-press safety interlock.
- **Entry Sequence (`01_PREP_ENTER` -> `05_ENTER`):** Pressurizes/preps chamber, unlocks inner door (`L_LOCK_I` = 0), runs decontamination spray (`L_D_SPRAY` = 1), depressurizes (`L_DE_PRESS` = 1), and unlocks outer door (`L_LOCK_O` = 0) for entry.
- **Exit Sequence (`06_PREP_EXIT` -> `09_EXIT`):** Preps chamber, unlocks outer door (`L_LOCK_O` = 0), pressurizes (`L_PRESS` = 1), and unlocks inner door (`L_LOCK_I` = 0) for exit.
- **Service & Emergency Modes (`10_SRV`, `11_SOS`):** Triggered by `BTN_SRV` or `BTN_SOS`, safely de-energizing active actuators/timers and unlocking doors per the failsafe specification.
## Architectural Upgrades Over the EEPROM Implementation

This FPGA implementation builds upon the earlier discrete/EEPROM-based airlock controller while overcoming the physical and architectural bottlenecks imposed by fixed memory-mapped hardware:

- **Decoupled Pressurization & Depressurization Signals:** In the prior EEPROM implementation, strict output pin limitations forced pressurization and depressurization into a single shared control line. Moving to the Sipeed Tang Primer 25K provides ample I/O, allowing `L_PRESS` and `L_DE_PRESS` to be segregated into two independent, dedicated control signals.
- **12-Bit One-Hot State Encoding:** Whereas the EEPROM design had to pack states tightly to stay within address and data bus constraints, the abundance of LUTs and flip-flops on the Gowin GW5A FPGA provides the architectural headroom to implement a clean, 12-bit One-Hot state machine (`S00`–`S11`), simplifying next-state decoding and hardware debugging.


## Target Hardware & Toolchain

- **FPGA Board:** Sipeed Tang Primer 25K (`Gowin GW5A` family)
- **EDA & Simulation:** Gowin EDA (synthesis, place-and-route, bitstream generation, and built-in/project simulation)
- **Design Style:** Structural and continuous-assignment (`assign`) SystemVerilog aligned directly with hand-drawn schematics, truth tables, and simplified Boolean equations
- Interactive Logic Simulation & Demonstration: CircuitVerse (used for pre-HDL schematic validation, static gate/latch verification, and interactive browser-based demonstration — [12-State One-Hot Airlock Controller Walkthrough](https://circuitverse.org/users/487835/projects/v1-1-automated-industrial-airlock-public)


## State Machine & Safety Interlocks

- **State Encoding:** 12-bit One-Hot encoding (`S[11:0]`), resetting cleanly to `S00_READY`.
- **Simultaneous Button Interlock in `00_READY`:** Pressing `BTN_I` and `BTN_O` together (`11`) holds the FSM in `S00_READY` rather than triggering an ambiguous entry or exit transition.
- **Door Lock Mutual Exclusion:** During normal sequencing (`S00`–`S09`), inner (`L_LOCK_I`) and outer (`L_LOCK_O`) locks are never unlocked simultaneously.
- **Timer Edge / State-Change Reset:** Because timers (such as `T4` across `04_DE_PRESS -> 05_ENTER` and `08_PRESS -> 09_EXIT`) are reused across states, timer control logic uses edge detection / state-change resets so back-to-back timer states do not prematurely complete.
- **Override Priority:** `BTN_SRV` and `BTN_SOS` provide deterministic transition paths into service and emergency states.

## Repository Structure

```text

## Repository Structure

```text
automated-industrial-airlock-controller-fpga/
├── README.md
├── LICENSE
├── .gitkeep
├── IAC.gprj                                # Gowin EDA project file
├── 01-docs/
│   ├── 01-fpga-internal-logic/
│   │   ├── 00-state-diagram/               # State flow, transitions, and safety interlock notes
│   │   ├── 01-truth-tables/                # Next-state and Moore output truth tables
│   │   ├── 02-equations/                   # Boolean equations for S00'-S11 and all 9 outputs
│   │   └── 03-schematics/                  # Next-state and output logic schematics
│   └── 02-hardware-setup-and-demo/
│       ├── 01-input-controls/              # Schematics
│       ├── 02-output-actuators/            # Schematics
│       └── 03-state-indicators/            # Schematics
├── 02-rtl/
│   ├── debounce/                           # Input debounce logic
│   ├── flipflop/
│   │   └── flipflop.v                      # Flip-flop / register RTL
│   └── iac.v                               # Core airlock FSM RTL
├── 03-sim/                                 # Testbenches, scripts, and waveforms
├── 04-sw/                                  # Host-side / software utilities
└── 05-gowin-project/
    └── constraints/
        ├── physical/
        │   └── iac.cst                     # Tang Primer 25K physical pin constraints
        └── timing/
            └── iac.sdc                     # Timing constraints 

```

## Future Roadmap & System Integration

Once the core 12-state airlock FSM and self-checking testbench are fully validated on the Tang Primer 25K, planned next steps focus on wrapping the core logic engine with system-level utilities:

- **Communication & Telemetry Interfaces:** Adding standard serial protocol wrappers (such as SPI or UART) around the airlock engine so external microcontrollers or host systems can monitor real-time state transitions, fault/override flags, and operational telemetry.
- **Portability Beyond the Dev Board:** Decoupling the core controller from development-board-specific utilities through clean register and bus boundaries, preparing the design for migration onto a custom PCB or target production environment.

## Hardware Demonstrations & Errata Verification

- **Full Walkthrough (v1.0):** [12-State Airlock Controller — FPGA Demo](https://youtu.be/f01e7e1W9bY)
- **Erratum Fix Verification (v1.1):** [12-State Airlock Controller (FPGA) — v1.1 Erratum Fix: L_LOCK_I in State S_09](https://youtu.be/nuboabtLrbU)

### Known Errata (Resolved in v1.1)
- **`L_LOCK_I` in State `S_09` (Exit):** Initial design erratum asserted `L_LOCK_I` HIGH during `S_09` (not a fault in the truth tables, Boolean equations, or structural SystemVerilog). Resolved on the output-logic side by removing the `S_09` term (single OR gate); the 12-state FSM transition core is unchanged.


## Acknowledgments

- **AI Engineering Co-Pilot (Gemini):** Assisted throughout the project with repository organization, README documentation, and co-piloting Boolean equation verification.
