import os
import matplotlib.pyplot as plt

# Ensure images folder exists
os.makedirs("images", exist_ok=True)

# ---------------------------------
# 1. Architecture Diagram
# ---------------------------------
plt.figure(figsize=(14,2))
plt.axis('off')

plt.text(
    0.5,
    0.5,
    "Clock Input → Clock Divider → Time Counter → Alarm Comparator → Buzzer → 7-Segment Display",
    fontsize=14,
    ha='center'
)

plt.savefig("images/architecture_diagram.png",
            bbox_inches='tight',
            dpi=300)

plt.close()


# ---------------------------------
# 2. Counter Rollover Waveform
# ---------------------------------
time = [0,1,2,3,4,5]
seconds = [58,59,0,1,2,3]
minutes = [10,10,11,11,11,11]

plt.figure(figsize=(8,5))

plt.plot(time,seconds,'o-',linewidth=2,label='Seconds')
plt.plot(time,minutes,'s-',linewidth=2,label='Minutes')

plt.xlabel("Time")
plt.ylabel("Count")
plt.title("Counter Rollover Waveform")
plt.grid()
plt.legend()

plt.savefig("images/counter_rollover_waveform.png",
            dpi=300)

plt.close()


# ---------------------------------
# 3. Alarm Match Waveform
# ---------------------------------
alarm=[0,0,0,1,1,0]

plt.figure(figsize=(8,5))

plt.step(time,alarm,where='post',linewidth=3)

plt.xlabel("Time")
plt.ylabel("Alarm Output")
plt.title("Alarm Match Waveform")
plt.grid()

plt.savefig("images/alarm_match_waveform.png",
            dpi=300)

plt.close()


# ---------------------------------
# 4. Seven Segment Display
# ---------------------------------
plt.figure(figsize=(8,2))
plt.axis('off')

plt.text(
    0.5,
    0.5,
    "12 : 34",
    fontsize=40,
    ha='center'
)

plt.title("7-Segment Display Output")

plt.savefig("images/seven_segment_output.png",
            bbox_inches='tight',
            dpi=300)

plt.close()

print("✓ architecture_diagram.png generated")
print("✓ counter_rollover_waveform.png generated")
print("✓ alarm_match_waveform.png generated")
print("✓ seven_segment_output.png generated")
print("\nAll 4 images created successfully.")