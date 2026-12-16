module spi_top_tb();

reg pclk,preset_n,pwrite,psel,penable,miso;
reg [7:0]pwdata;
reg [2:0]paddr;

wire ss,sclk,spi_int,mosi,pready,pslverr;
wire [7:0]prdata;

spi_top n1(pclk,preset_n,paddr,pwrite,psel,penable,pwdata,miso,ss,sclk,spi_int,mosi,prdata,pready,pslverr);


task initialize;
	begin
		paddr=3'd0;
		penable=1'b0;
		miso=1'b0;
		pwdata=8'd0;
	end
endtask

always
begin
	#5 pclk=~pclk;
	
end

task rst;
	begin
	pclk=0;
		@(negedge pclk)
		  preset_n=1'b0;
		@(negedge pclk)
		  preset_n=1'b1;
	end
endtask

task write_stimulus(input sel,wr_enb,input [2:0]wraddr,input [7:0]wrdata);
	begin
		@(negedge pclk)
		  psel=sel;
		  pwrite=wr_enb;
		  paddr=wraddr;
		  pwdata=wrdata;
	end
endtask

task read_stimulus(input sel,wr_enb,input [2:0]wraddr);
	begin
		@(negedge pclk)
		  psel=sel;
		  pwrite=wr_enb;
		  paddr=wraddr;
	end
endtask
task enable;
	begin
		@(negedge pclk)
		  penable=1'b1;
		@(negedge pclk)
		  psel=1'b0;
		  penable=1'b0;
	end
endtask
task misoo(input i);
	begin
		@(negedge pclk)
		  miso=i;
		  #40;

	end
endtask

initial 
begin
initialize;
rst;
write_stimulus(1'b1,1'b1,3'b000,8'b01111011);
enable;

write_stimulus(1'b1,1'b1,3'b001,8'b00000000);
enable;

write_stimulus(1'b1,1'b1,3'b010,8'b00000001);
enable;

write_stimulus(1'b1,1'b1,3'b101,8'hF5);
enable;
#10;
misoo(1'b1);
misoo(1'b0);
misoo(1'b1);
misoo(1'b0);
misoo(1'b1);
misoo(1'b0);
misoo(1'b0);
misoo(1'b1);
#30;
read_stimulus(1'b1,1'b0,3'b101);
enable;
#300;
$finish;
end

endmodule
