`timescale 1ns / 1ps

// 作业七：用作业三的 clk_gen 产生时钟，驱动两个 LED 一快一慢闪烁
// 快闪：每 5 个时钟翻转一次；慢闪：每 50 个时钟翻转一次，正好 10 倍关系
module led_blink(led_fast, led_slow);
output led_fast, led_slow;      // 两个 LED 输出
reg led_fast, led_slow;
reg [3:0] cnt_fast;             // 快闪计数器
reg [5:0] cnt_slow;             // 慢闪计数器
wire clk;                       // 内部时钟

clk_gen u_clk(clk);             // 作业三的时钟模块，周期 20ns

initial
begin
    cnt_fast = 4'd0;
    cnt_slow = 6'd0;
    led_fast = 1'b0;
    led_slow = 1'b0;
end

// 数够 5 个时钟，快闪 LED 翻转一次，周期 200ns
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

// 数够 50 个时钟，慢闪 LED 翻转一次，周期 2000ns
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

// 作业三的时钟模块，原样引入
module clk_gen(clk);
output clk;
reg clk;
initial
begin
    clk = 0;
    forever #10 clk = ~clk;     // 周期 20ns，高低电平各 10ns
end
endmodule
