module ui_fsm(

input clk,
input rst_n,
input mode_button,

output reg set_time,
output reg set_alarm

);

reg state;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        state <= 0;
        set_time <= 0;
        set_alarm <= 0;
    end

    else if(mode_button)
    begin
        state <= ~state;

        if(state==0)
        begin
            set_time <= 1;
            set_alarm <= 0;
        end
        else
        begin
            set_time <= 0;
            set_alarm <= 1;
        end
    end
end

endmodule