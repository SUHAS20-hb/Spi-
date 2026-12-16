module br_gen
(
input pclk,
input preset_n,
input [1:0]spi_mode,
input spiswai,
input [2:0]sppr_i,
input [2:0]spr_i,
input cphase,
input cpol,
input ss_i,
output reg sclk,
output reg miso_receive_posedge,
output reg miso_receive_negedge,
output reg mosi_send_posedge,
output reg mosi_send_negedge,
output [12:0] baud_divisor 
);
reg [12:0]count;
assign baud_divisor = (sppr_i+1'b1)*(2**(spr_i+1'b1));



// SCLK AND COUNT


always@(posedge pclk or negedge preset_n)
begin
	if(~preset_n)                                     //COMPLETE RESET OF GENERATOR
	begin
		sclk<=0;
		count<=0;
	end

	else if((spi_mode==2'b00||(spi_mode==2'b01 && ~spiswai))&&(~ss_i))                  //CHECKS WHEATHER RUN MODE OR WAIT MODE AND SPISAWI AND SS BITS CONDITION
	begin
		if(count==(baud_divisor/2)-1'b1)
		begin
			count<=0;
			sclk<=~sclk;
		end
		else
		begin
			count<=count+1'b1;
			sclk<=sclk;
		end
	end
	else       
	begin
		count<=0;
		sclk<=0;
	end

end


// MISO RECEIVE AT BOTH EDGES


always@(posedge pclk or negedge preset_n)
begin
	if(~preset_n)                                                 // COMPLETE RESET OF THE GENERATOR
	begin
		miso_receive_posedge<=0;
		miso_receive_negedge<=0;
	end

	else if(~(cpol^cphase))                                      // ACCORDING TO CPOL AND CPHASE WHEATHER FLAG MUST BE AT POSEDGE
	begin
		if(~sclk)
		begin
			if(count==(baud_divisor/2)-1'b1)
			begin
				miso_receive_posedge<=1'b1;
			end
			else
			begin
				miso_receive_posedge<=1'b0;
			end
	        end
		else
		begin
			miso_receive_posedge<=1'b0;
	        end
	end


	else if((cpol^cphase))                                        // ACCORDING TO CPOL AND CPHASE WHEATHER FLAG MUST BE AT POSEDGE
	begin
		if(sclk)
		begin
			if(count==(baud_divisor/2)-1'b1)
			begin
				miso_receive_negedge<=1'b1;
			end
			else
			begin
				miso_receive_negedge<=1'b0;
			end
	        end
		else
		begin
			miso_receive_negedge<=1'b0;
	        end
	end
end




// MOSI SEND AT BOTH EDGE


always@(posedge pclk or negedge preset_n)
begin
	if(~preset_n)                                                 // COMPLETE RESET OF THE GENERATOR
	begin
		mosi_send_posedge<=0;
		mosi_send_negedge<=0;
	end

	else if(~(cpol^cphase))                                      // ACCORDING TO CPOL AND CPHASE WHEATHER FLAG MUST BE AT POSEDGE
	begin
		if(~sclk)
		begin
			if(count==(baud_divisor/2)-2'b10)
			begin
				mosi_send_posedge<=1'b1;
			end
			else
			begin
				mosi_send_posedge<=1'b0;
			end
	        end
		else
		begin
			mosi_send_posedge<=1'b0;
	        end
	end


	else if((cpol^cphase))                                     // ACCORDING TO CPOL AND CPHASE WHEATHER FLAG MUST BE AT POSEDGE
	begin
		if(sclk)
		begin
			if(count==(baud_divisor/2)-2'b10)
			begin
				mosi_send_negedge<=1'b1;
			end
			else
			begin
				mosi_send_negedge<=1'b0;
			end
	        end
		else
		begin
			mosi_send_negedge<=1'b0;
	        end
	end
end

endmodule


