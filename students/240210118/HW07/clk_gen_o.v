`timescale 1ns/1ns

module clk_gen_o(zkb, zq, clk);
	input [7:0] zkb;
	input [7:0] zq;
	output clk;
	reg clk;
	parameter DIV = 1;

	initial
	begin
		clk = 1'b0;
		forever
		begin
			#(((zq*(100-zkb))/100) * DIV) clk = 1'b1;
			#(((zq*zkb)/100) * DIV) clk = 1'b0;
		end
	end
endmodule
