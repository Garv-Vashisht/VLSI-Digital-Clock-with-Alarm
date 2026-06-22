vlib work

vlog rtl/clk_en.v
vlog rtl/time_core.v
vlog rtl/alarm_fsm.v
vlog rtl/buzzer.v
vlog rtl/top.v

vlog tb/clock_tb.v

vsim clock_tb

add wave *

run -all