:::writing{variant="document" id="67194"}
# Alarm Logic

Alarm compares current time with programmed alarm time.

Condition:

```
hr == alarm_hr &&
min == alarm_min &&
sec == 0 &&
alarm_enable == 1
```

When condition becomes true:

alarm_out = 1

which activates:

- Buzzer
- LED
- External speaker

---

## Truth Table

| Alarm Enable | Time Match | Alarm Output |
|---------------|------------|---------------|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

---

## Features

- Enable/Disable
- Reset
- Alarm trigger
- Extendable to snooze
- Multiple alarms possible

---

## Real Applications

- Smart clocks
- Watches
- Medical devices
- Automotive systems
:::