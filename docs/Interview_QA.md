:::writing{variant="document" id="72564"}
# Interview Questions

## Explain your project.

This project implements a digital clock with alarm functionality using Verilog HDL. A clock divider generates a 1 Hz signal from a 50 MHz clock. Time counters maintain HH:MM:SS. Comparator logic checks alarm conditions and activates the buzzer.

---

## Why is a clock divider needed?

FPGA clocks are very fast. Clock divider generates a slower frequency suitable for seconds counting.

---

## Why are counters used?

Counters track seconds, minutes and hours.

---

## Why use synchronous design?

Synchronous design improves timing closure and reliability.

---

## What is a rollover?

Transition:

59 seconds → 00 seconds

with carry generation.

---

## Why avoid multiple clock domains?

Multiple clock domains increase timing complexity and metastability risk.

---

## What is metastability?

Temporary uncertain state caused by asynchronous inputs.

---

## What verification method did you use?

Testbench and waveform simulation.

---

## Which tools were used?

- Verilog HDL
- Icarus Verilog
- ModelSim
- Vivado
- Yosys

---

## Future improvements

- 12-hour mode
- Snooze
- LCD display
- Multiple alarms
- FPGA implementation
:::