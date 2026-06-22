:::writing{variant="document" id="48271"}
# VLSI-Based Digital Clock with Alarm Functionality

## Architecture

```
50 MHz Clock
      │
      ▼
Clock Divider (1 Hz)
      │
      ▼
Time Core
(Hours Minutes Seconds)
      │
      ▼
Alarm Comparator
      │
      ▼
Buzzer Driver
      │
      ▼
Alarm Output

      │
      ▼
7-Segment Decoder
      │
      ▼
Display
```

---

## Data Flow

Input Clock
↓
Clock Divider
↓
Seconds Counter
↓
Minutes Counter
↓
Hours Counter
↓
Alarm Comparator
↓
Buzzer
↓
Display

---

## Major Modules

### clk_en.v

Generates 1 Hz timing signal from 50 MHz clock.

### time_core.v

Maintains HH:MM:SS.

### alarm_fsm.v

Checks whether current time equals alarm time.

### buzzer.v

Generates audio output when alarm is triggered.

### seg_mux.v

Converts BCD values to seven-segment outputs.

### top.v

Integrates all modules.
:::