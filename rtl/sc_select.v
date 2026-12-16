module sc_select
(
input pclk,
input preset_n,
input mstr_i,
input spiswai_i,
input [1:0]spi_mode,
input send_data,
input [12:0]BRvalue,
output reg ss,
output reg receive_data,
output tip
);

wire [15:0] target;
reg [15:0] count;
reg rcv;

assign target = (BRvalue*8);
assign tip=~ss;


always@(posedge pclk or negedge preset_n)
begin
	if(~preset_n)
	begin
		ss<=1'b1;
		count<=16'hffff;

	end

	else if(mstr_i && ( spi_mode==2'b00 || (spi_mode==2'b01 && (~spiswai_i)) ) )
	begin
		if(send_data)
		begin
		ss<=1'b0;
		count<=0;
		end
		
		else
		begin
			if(count<=target-1'b1)
			begin
			ss<=1'b0;
			count<=count+1'b1;
			end

			else
			begin
			ss<=1'b1;
			count<=16'hffff;
			end
		end
	end
end



always@(posedge pclk or negedge preset_n)
begin
	if(~preset_n)
	begin
		rcv<=0;
	end
	
	else if(mstr_i && (spi_mode==2'b00 || (spi_mode==2'b01 && (~spiswai_i))))
	begin
		if(send_data)
		begin
			rcv<=1'b0;
		end

		else
		begin
			if(count<=target-1'b1)
			begin
				if(count==target-1'b1)
				begin
					rcv<=1'b1;
				end
				else
				begin
					rcv<=1'b0;
				end
			end
			
			else
			begin
				rcv<=0;
			end
		end
	end
end


always@(posedge pclk)
begin
	if(~preset_n)
		receive_data<=1'b0;
	else
		receive_data<=rcv;
end


endmodule
