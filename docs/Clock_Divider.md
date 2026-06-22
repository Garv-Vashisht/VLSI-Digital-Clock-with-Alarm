:::writing{variant="document" id="58213"}
# Clock Divider

## Why Clock Divider?

FPGA clocks operate at very high frequencies (50 MHz or 100 MHz).

Human-readable clocks require:

- 1 second increment
- 60 seconds → 1 minute
- 60 minutes → 1 hour

Therefore, a divider is used.

---

## Formula

DIV = CLK_HZ / TICK_HZ

Example:

CLK_HZ = 50,000,000

TICK_HZ = 1

DIV = 50,000,000

Hence one pulse is generated every second.

---

## Benefits

- Single clock domain
- Low power
- Timing friendly
- Synthesizable
- FPGA safe

---

## Applications

- RTC
- Digital watch
- Timers
- Embedded systems
- Industrial automation
:::