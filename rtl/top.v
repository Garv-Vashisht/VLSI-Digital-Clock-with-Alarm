module top(

input clk,
input rst_n,

input alarm_enable,

input [4:0] alarm_hr,
input [5:0] alarm_min,

output buzzer_out

);

wire tick_1hz;

wire [5:0] sec;
wire [5:0] min;
wire [4:0] hr;

wire alarm_out;

clk_en #(
.CLK_HZ(50000000),
.TICK_HZ(1)
)

clock_divider(

.clk(clk),
.rst_n(rst_n),
.tick(tick_1hz)

);

time_core U1(

.clk(clk),
.rst_n(rst_n),
.tick_1hz(tick_1hz),

.sec(sec),
.min(min),
.hr(hr)

);

alarm_fsm U2(

.clk(clk),
.rst_n(rst_n),

.hr(hr),
.min(min),
.sec(sec),

.alarm_hr(alarm_hr),
.alarm_min(alarm_min),

.alarm_enable(alarm_enable),

.alarm_out(alarm_out)

);

buzzer U3(

.clk(clk),
.rst_n(rst_n),

.alarm_out(alarm_out),

.buzzer_out(buzzer_out)

);

endmodule