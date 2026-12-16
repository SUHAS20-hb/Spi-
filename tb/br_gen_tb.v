module br_gen_tb;
reg pclk;
reg preset_n;
reg [1:0]spi_mode;
reg spiswai;
reg [2:0]sppr_i;
reg [2:0]spr_i;
reg cphase;
reg cpol;
reg ss_i;
wire sclk;
wire miso_receive_posedge;
wire miso_recieve_negedge;
wire mosi_send_posedge;
wire mosi_send_negedge;
wire [12:0] baud_divisor;



br_gen n1(pclk,preset_n,spi_mode,spiswai,sppr_i,spr_i,cphase,cpol,ss_i,sclk,miso_receive_posedge,miso_recieve_negedge,mosi_send_posedge,mosi_send_negedge,baud_divisor);


always #5 pclk=~pclk;

task init();
	begin
	pclk=1'b1;
		@(posedge pclk)
                begin
		preset_n=1'b0;
		spi_mode=2'b00;
		ss_i=1'b1;
		spiswai=1'b1;
                end

		@(negedge pclk)
		begin
		preset_n=1'b1;
		spiswai=1'b0;
		end
	end
endtask

task inputs(input [1:0]x, input [2:0]y ,input [2:0]z ,input a,b);
	begin
		spi_mode=x;
		sppr_i=y;
		spr_i=z;
		cpol=a;
		cphase=b;
	end
endtask

initial
begin


init();
#20;
ss_i=1'b0;

	inputs(2'b01,3'b000,3'b001,0,0);
	#100;
	inputs(2'b01,3'b000,3'b001,1,1);
	#100;

	inputs(2'b01,3'b000,3'b000,1,0);
	#100;
	inputs(2'b01,3'b000,3'b000,0,1);
	#100;

        inputs(2'b01,3'b001,3'b001,1,0);
	#300;
	inputs(2'b01,3'b001,3'b001,0,1);
	#300;
 	$finish;
end
initial
$monitor($time,sclk,mosi_send_posedge,miso_receive_posedge,baud_divisor);
endmodule




