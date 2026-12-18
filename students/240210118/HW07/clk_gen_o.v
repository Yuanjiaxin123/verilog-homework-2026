`timescale 1ns / 1ps

module led_blink(led_fast, led_slow);
output led_fast, led_slow;
reg led_fast, led_slow;
reg [3:0] cnt_fast;
reg [5:0] cnt_slow;
wire clk;

clk_gen u_clk(clk);

initial
begin
    cnt_fast = 4'd0;
    cnt_slow = 6'd0;
    led_fast = 1'b0;
    led_slow = 1'b0;
end

always @(posedge clk)
begin
    if(cnt_fast == 4'd4)
    begin
        cnt_fast <= 4'd0;
        led_fast <= ~led_fast;
    end
    else
        cnt_fast <= cnt_fast + 4'd1;
end

always @(posedge clk)
begin
    if(cnt_slow == 6'd49)
    begin
        cnt_slow <= 6'd0;
        led_slow <= ~led_slow;
    end
    else
        cnt_slow <= cnt_slow + 6'd1;
end
endmodule

module clk_gen(clk);
output clk;
reg clk;
initial
begin
    clk = 0;
    forever #10 clk = ~clk;
end
endmodule
