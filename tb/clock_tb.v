`timescale 1ns/1ps

module clock_tb;

reg clk;
reg rst_n;

reg alarm_enable;
reg [4:0] alarm_hr;
reg [5:0] alarm_min;

wire buzzer_out;

top DUT(

.clk(clk),
.rst_n(rst_n),

.alarm_enable(alarm_enable),

.alarm_hr(alarm_hr),
.alarm_min(alarm_min),

.buzzer_out(buzzer_out)

);

always #10 clk = ~clk;

initial
begin

clk = 0;
rst_n = 0;

alarm_enable = 0;

alarm_hr = 0;
alarm_min = 1;

#100;

rst_n = 1;

alarm_enable = 1;

#70000000000;

$finish;

end

initial
begin

$monitor(
"TIME=%0t HR=%0d MIN=%0d SEC=%0d ALARM=%b BUZZER=%b",
$time,
DUT.hr,
DUT.min,
DUT.sec,
DUT.alarm_out,
buzzer_out);

end

endmodule