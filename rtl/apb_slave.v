
module apb_slave
#
(parameter data_wi=8,
parameter reg_wi=8,
parameter addr_wi=3
)
(
input pclk,
input preset_n,
input [addr_wi-1:0]paddr,
input pwrite,
input psel,
input penable,
input [data_wi-1:0]pwdata,
input ss,
input [data_wi-1:0]miso_data,
input receive_data,
input tip,
output reg [data_wi-1:0]prdata,
output mstr,
output cpol,
output cphase,
output lsbfe,
output spiswai,
output [2:0]sppr,
output [2:0]spr,
output spi_int,
output pready,
output pslvrr,
output reg send_data,
output reg [data_wi-1:0]mosi_data,
output [1:0]spi_mode_o
);



//control registers *******************

reg [data_wi-1:0]spi_CR1,spi_CR2,spi_BR,spi_SR,spi_DR;

//masked registers

wire [data_wi-1:0]cr2_mask,br_mask;
assign cr2_mask=8'b00000010;
assign br_mask =8'b01110111;

//flags

wire spif,sptef,modf,spe,ssoe,spie,sptie;

// read write signals

wire wr_enb,rd_enb;


//abp fsm var

reg [1:0]apb_ns,apb_ps;
parameter IDLE=2'b00;
parameter SETUP=2'b01;
parameter ENABLE=2'b10;

//********************************************************
//fsm apb seq logic

always@(posedge pclk or negedge preset_n)
begin
if(~preset_n)
apb_ps<=IDLE;
else 
apb_ps<=apb_ns;
end

//fsm apb comb logic

always@(*)
begin
case(apb_ps)
IDLE:if(psel)
	apb_ns=SETUP;
     else if(!psel && !penable)
	apb_ns=IDLE;
     else
	apb_ns=IDLE;
SETUP:if(psel && penable)
	apb_ns=ENABLE;
      else if(psel && penable)
	apb_ns=SETUP;
      else
	apb_ns=SETUP;
ENABLE:if(!psel && !penable)
	apb_ns=IDLE;
      else if(psel && !penable)
	apb_ns=SETUP;
      else
	apb_ns=ENABLE;
default:apb_ns=IDLE;
endcase
end

//fsm variables

reg [1:0]spi_mode,spi_nextmode;
parameter spi_run=2'b00;
parameter spi_wait=2'b01;
parameter spi_stop=2'b10;


//*****************************************************
// spi_mode fsm seq logic

always@(posedge pclk or negedge preset_n)
begin
if(~preset_n)
spi_mode<=spi_run;
else
spi_mode<=spi_nextmode;
end

// spi_mode fsm comb logic

always@(*)
begin
case(spi_mode)
spi_run:if(spe)
	spi_nextmode=spi_run;
        else
	spi_nextmode=spi_wait;
spi_wait:if(spiswai)
	spi_nextmode=spi_stop;
	else if(!spiswai)
	spi_nextmode=spi_run;
	else
	spi_nextmode=spi_wait;
spi_stop:if(spe)
	spi_nextmode=spi_run;
	else if(!spiswai)
	spi_nextmode=spi_wait;
	else
	spi_nextmode=spi_stop;
default:spi_nextmode=spi_run;
endcase
end
assign spi_mode_o=spi_mode;

// control signal

assign pready=(apb_ps==ENABLE)?1'b1:1'b0;
assign pslvrr=(~tip)?1'b1:1'b0;

// write and read enable

assign wr_enb=(pwrite && apb_ps==ENABLE)?1'b1:1'b0;
assign rd_enb=(!pwrite && apb_ps==ENABLE)?1'b1:1'b0;


//*****************************************************
//write operation onto registers
/*
always@(apb_ps==ENABLE or preset_n)
begin
if(~preset_n)
begin
spi_CR1=8'b00000100;
spi_CR2=8'd0;
spi_BR=8'd0;
end
else if(wr_enb)
begin
	spi_CR1=(paddr==3'b000)?pwdata:spi_CR1;
	spi_CR2=(paddr==3'b001)?(pwdata & cr2_mask):spi_CR2;
	spi_BR=(paddr==3'b010)?(pwdata & br_mask):spi_BR;

end
end
*/
always@(posedge pclk or negedge preset_n)
begin
if(~preset_n)
begin
spi_CR1<=8'b00000100;
spi_CR2<=8'b0;
spi_BR<=8'b00000001;
end
else if(wr_enb && pready)
begin
case(paddr)
	3'b000:begin
        	spi_CR1<=pwdata;
		spi_CR2<=spi_CR2;
		spi_BR<=spi_BR;
	       end
		
	3'b001:begin
		spi_CR2<=(pwdata & cr2_mask);
		spi_CR1<=spi_CR1;
		spi_BR<=spi_BR;
	       end
	3'b010:begin
		spi_BR<=(pwdata & br_mask);
		spi_CR1<=spi_CR1;
		spi_CR2<=spi_CR2;
	       end
default:begin
	spi_CR1<=spi_CR1;
	spi_CR2<=spi_CR2;
	spi_BR<=spi_BR;
	end
endcase
end
end


//*****************************************************
//read operation onto registers

always@(*)
begin
if(rd_enb)
begin
case(paddr)
3'b000:prdata=spi_CR1;
3'b001:prdata=spi_CR2;
3'b010:prdata=spi_BR;
3'b011:prdata=spi_SR;
3'b101:prdata=spi_DR;
default:prdata=8'b0;
endcase
end
else
prdata=8'h0;
end

//********************************************************
// decode control register

// CR1
assign spie= spi_CR1[7];
assign spe = spi_CR1[6];
assign sptie =spi_CR1[5];
assign mstr =spi_CR1[4];
assign cpol =spi_CR1[3];
assign cphase = spi_CR1[2];
assign ssoe = spi_CR1[1];
assign lsbfe =spi_CR1[0];

//CR2
assign spiswai=spi_CR2[1];

//BR3

assign sppr = spi_BR[6:4];
assign spr =spi_BR[2:0];

//flags logic
//****************************************************

assign modf = ((!ss)&&(mstr)&&(!ssoe));
assign spi_int=(!spie && !sptie)?(1'b0):(spie && !sptie)?(spif || modf):(sptie && !spie)?(sptef):(spif || modf || sptef);

assign sptef=(spi_DR==8'd0);
assign spif=(spi_DR!=8'd0);

always@(*)
begin
spi_SR={spif,1'b0,sptef,modf,3'b0};
end

//*****************************************************

// send data

always@(posedge pclk or negedge preset_n)
begin
if(~preset_n)
     begin
 	send_data<=0;
     end
else 
     begin
 	if(wr_enb)
 	send_data<=send_data;
 	
	else
 	begin
     		if((spi_DR==pwdata && spi_DR!=miso_data) &&((spi_mode==spi_run )||(spi_mode==spi_wait)))
		send_data<=1'b1;
      		 
		else
      		begin
      			if(((spi_mode==spi_run) || (spi_mode==spi_wait)) && receive_data)
			send_data<=1'b1;
     			else
			send_data<=1'b0;
      		end
 	end	
     end
end

//******************************************************************
// data mosi


always@(posedge pclk or negedge preset_n)
begin
	if(!preset_n)
		mosi_data<=8'd0;
	else
	begin
		if(~wr_enb)
		begin
			if((spi_DR==pwdata && spi_DR!=miso_data)&&((spi_mode==spi_run )||(spi_mode==spi_wait)))
				mosi_data<=spi_DR;
			else
				mosi_data<=mosi_data;
		end
	end
end

//******************************************************************
// data miso

always@(posedge pclk or negedge preset_n)
begin
	if(!preset_n)
		spi_DR<=8'd0;
	else
	begin
		if(wr_enb && pready && apb_ps==ENABLE)
		begin
			if(paddr==3'b101)
				spi_DR<=pwdata;

			else
				spi_DR<=spi_DR;
		end
		else
		begin
			if(spi_DR==pwdata && spi_DR!=miso_data && ((spi_mode==spi_run) || (spi_mode==spi_wait)))
			       spi_DR<=8'd0;
	       
	       		else
				begin
						if(((spi_mode==spi_run)||(spi_mode==spi_wait))&& (receive_data))
							spi_DR<=miso_data;
						else
							spi_DR<=spi_DR;
				end
		 end 
 	end	   		

end


endmodule


