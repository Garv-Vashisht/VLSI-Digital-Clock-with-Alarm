module alarm_fsm(

input clk,
input rst_n,

input [4:0] hr,
input [5:0] min,
input [5:0] sec,

input [4:0] alarm_hr,
input [5:0] alarm_min,

input alarm_enable,

output reg alarm_out

);

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        alarm_out <= 0;

    else
    begin
        if(alarm_enable &&
           hr==alarm_hr &&
           min==alarm_min &&
           sec==0)
            alarm_out <= 1;

        else
            alarm_out <= 0;
    end
end

endmodule