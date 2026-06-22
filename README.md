:::writing{variant="document" id="81436"}
# ⏰ VLSI-Based Digital Clock with Alarm Functionality

![Verilog](https://img.shields.io/badge/Verilog-HDL-blue)
![FPGA](https://img.shields.io/badge/FPGA-VLSI-green)
![License](https://img.shields.io/badge/license-MIT-red)

---

## Overview

A complete Verilog HDL implementation of a digital clock with alarm functionality suitable for FPGA and simulation environments.

The project demonstrates:

- Clock Divider Design
- HH:MM:SS Counters
- Alarm Comparator Logic
- Buzzer Driver
- Seven-Segment Display Interface
- Testbench Verification
- FPGA Synthesis Flow

---

## Architecture

```
Clock
 ↓
Clock Divider
 ↓
Time Core
 ↓
Alarm Comparator
 ↓
Buzzer
 ↓
Display
```

---

## Folder Structure

```
rtl/
tb/
constraints/
simulation/
waveforms/
images/
reports/
docs/
scripts/
.github/
```

---

## Features

✔ 24-hour format

✔ Seconds Counter

✔ Minutes Counter

✔ Hours Counter

✔ Alarm Enable

✔ Buzzer Output

✔ Modular RTL Design

✔ Testbench

✔ FPGA Ready

---

## Simulation

### Icarus Verilog

```bash
iverilog -o sim rtl/*.v tb/clock_tb.v
vvp sim
```

### ModelSim

```
do run_modelsim.do
```

---

## Synthesis

```bash
yosys scripts/synth.ys
```

---

## Applications

- Digital watches
- Embedded systems
- Industrial timers
- IoT devices
- Consumer electronics

---

## Future Work

- Snooze Function
- 12-Hour Mode
- Seven Segment Multiplexing
- LCD Interface
- Multiple Alarms

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- ModelSim
- Vivado
- Yosys

---

## Author

Garv Vashisht
:::