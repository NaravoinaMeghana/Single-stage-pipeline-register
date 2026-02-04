module single_stage_pipeline_reg(clk,rst,data,in_valid,in_ready,out_valid);

input clk,rst;
input [3:0] data_in;
input in_valid;
input in_ready;
output reg out_valid;
output reg [3:0] data_out;


always@(posedge clk or posedge rst);
if(rst)
data_out<=0;
else if (in_ready && in_valid) 
	begin
	data_out<= data_in;
	out_valid<=1;
	end
	else data_out<=data_out;
endmodule
