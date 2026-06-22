module debounce_sync(
    input clk,
    input rst_n,
    input button,
    output reg pulse
);

reg q0,q1;
reg [19:0] count;

always @(posedge clk)
begin
    q0 <= button;
    q1 <= q0;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        count <= 0;
        pulse <= 0;
    end
    else
    begin
        if(q1)
        begin
            if(count < 100000)
                count <= count + 1;
            else
                pulse <= 1;
        end
        else
        begin
            count <= 0;
            pulse <= 0;
        end
    end
end

endmodule