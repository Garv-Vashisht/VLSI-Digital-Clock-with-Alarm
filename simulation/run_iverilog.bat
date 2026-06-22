iverilog -o sim ^
rtl/clk_en.v ^
rtl/time_core.v ^
rtl/alarm_fsm.v ^
rtl/buzzer.v ^
rtl/top.v ^
tb/clock_tb.v

vvp sim
pause