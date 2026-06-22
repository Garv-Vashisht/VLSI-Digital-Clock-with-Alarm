module buzzer(

input clk,
input rst_n,
input alarm_out,

output reg buzzer_out

);

reg [15:0] counter;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        counter <= 0;
        buzzer_out <= 0;
    end

    else if(alarm_out)
    begin
        counter <= counter + 1;

        if(counter==50000)
        begin
            counter <= 0;
            buzzer_out <= ~buzzer_out;
        end
    end

    else
    begin
        counter <= 0;
        buzzer_out <= 0;
    end
end

endmodule