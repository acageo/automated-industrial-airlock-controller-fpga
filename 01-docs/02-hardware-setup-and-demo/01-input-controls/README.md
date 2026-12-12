# 01 — Input Controls Pin Mappings

Hardware pin assignments for user control buttons, master reset, and timer completion inputs on the Tang Primer 25K (`LVCMOS33`).

## Control Signals (`J4` — `LVCMOS33`)

| Signal Name | FPGA Pin | Header | I/O Standard |
| :--- | :--- | :--- | :--- |
| `BTN_I` | `G10` | `J4` | `LVCMOS33` |
| `BTN_O` | `G11` | `J4` | `LVCMOS33` |
| `BTN_SRV` | `D10` | `J4` | `LVCMOS33` |
| `BTN_SOS` | `D11` | `J4` | `LVCMOS33` |

## Reset Signal (`J5` — `LVCMOS33`)

| Signal Name | FPGA Pin | Header | I/O Standard |
| :--- | :--- | :--- | :--- |
| `RESET` | `K11` | `J5` | `LVCMOS33` |

## Timer Signals (`J6` — `LVCMOS33`)

| Signal Name | FPGA Pin | Header | I/O Standard |
| :--- | :--- | :--- | :--- |
| `T1_DONE` | `G7` | `J6` | `LVCMOS33` |
| `T2_DONE` | `G8` | `J6` | `LVCMOS33` |
| `T3_DONE` | `G5` | `J6` | `LVCMOS33` |
| `T4_DONE` | `F5` | `J6` | `LVCMOS33` |
