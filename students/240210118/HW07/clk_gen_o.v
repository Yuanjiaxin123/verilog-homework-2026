`timescale 1ns / 1ps

module clk_gen_o(clk, clk_1hz, clk_2hz);
input clk;
output clk_1hz, clk_2hz;
reg clk_1hz, clk_2hz;
reg [7:0] cnt_1hz;
reg [6:0] cnt_2hz;

initial
begin
    cnt_1hz = 8'd0;
    cnt_2hz = 7'd0;
    clk_1hz = 1'b0;
    clk_2hz = 1'b0;
end

always @(posedge clk)
begin
    if(cnt_1hz == 8'd249)
    begin
        cnt_1hz <= 8'd0;
        clk_1hz <= ~clk_1hz;
    end
    else
        cnt_1hz <= cnt_1hz + 1'b1;
end

always @(posedge clk)
begin
    if(cnt_2hz == 7'd124)
    begin
        cnt_2hz <= 7'd0;
        clk_2hz <= ~clk_2hz;
    end
    else
        cnt_2hz <= cnt_2hz + 1'b1;
end
endmodule
