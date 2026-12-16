//neww tb
module shift_reg_tb;
reg pclk;
reg preset_n;
wire ss_i;
reg send_data;
reg lsbfe;
reg cpol;
reg cphase;


reg [7:0] data_mosi;
reg miso;
wire mosi;
wire [7:0]data_miso;

// baud gen
reg [1:0]spi_mode;
reg spiswai;
reg [2:0]sppr_i;
reg [2:0]spr_i;

//slave select
reg mstr_i;
wire receive_data;
wire tip;


wire sclk;
wire [12:0]baud_divisor;
wire miso_receive_posedge_br;
wire miso_receive_negedge_br;
wire mosi_send_posedge_br;
wire mosi_send_negedge_br;
integer i;

br_gen n2(pclk,preset_n,spi_mode,spiswai,sppr_i,spr_i,cphase,cpol,ss_i,sclk,miso_receive_posedge_br,miso_receive_negedge_br,mosi_send_posedge_br,mosi_send_negedge_br,baud_divisor);

sc_select n1(pclk,preset_n,mstr_i,spiswai,spi_mode,send_data,baud_divisor,ss_i,receive_data,tip);

shift_reg n3(pclk,preset_n,ss_i,send_data,lsbfe,cphase,cpol,miso_receive_posedge_br,miso_receive_negedge_br,mosi_send_posedge_br,mosi_send_negedge_br,data_mosi,miso,receive_data,mosi,data_miso);


always #5 pclk=~pclk;

task rst();
begin
pclk=1;	
preset_n=1'b0;
send_data=0;
lsbfe=1;
cpol=1;
cphase=1;
mstr_i=1;
data_mosi=8'hfa;
miso=1'b0;
spi_mode=2'b00;
spiswai=1'b0;
sppr_i=3'b001;
spr_i=3'b001;
end
endtask

task rst1();
begin
pclk=1;	
preset_n=1'b0;
send_data=0;
lsbfe=1;
cpol=1;
cphase=1;
mstr_i=1;
data_mosi=8'hfa;
miso=1'b0;
spi_mode=2'b00;
spiswai=1'b0;
sppr_i=3'b001;
spr_i=3'b001;
end
endtask

task send(input [7:0]data,input lsb);
begin
lsbfe=lsb;
data_mosi=data;
@(negedge pclk)
send_data=1;
@(negedge pclk)
send_data=0;
end
endtask


task rec(input [7:0]data);
begin
miso=1'bz;
wait(~ss_i)
for(i=0;i<8;i=i+1)
begin
@(posedge sclk)
begin
miso= data[i];
end
end
end
endtask


initial
begin
rst();
#10;
preset_n=1'b1;
send(8'hfa,1);
rec(8'ha5);

#100;
rst1();
preset_n=1;
#10;
send(8'h66,0);
rec(8'h1f);

#1000;
$finish;
end
	
endmodule

















// SHIFT REGISTER

