module spi_top
(
input pclk,
input preset_n,
input [2:0]paddr,
input pwrite,
input psel,
input penable,
input [7:0]pwdata,
input miso,
output ss,
output sclk,
output spi_int,
output mosi,
output [7:0]prdata,
output pready,
output pslvrr
);

wire [1:0]spi_mode;
wire spiswai,cphase,cpol,miso_receive_posedge,miso_receive_negedge,mosi_send_posedge,mosi_send_negedge;
wire [2:0]sppr,spr;
wire [12:0]baud_divisor;
wire [7:0]data_mosi;
wire [7:0]data_miso;
wire lsbfe;
wire receive_data,tip,mstr,send_data;

// apb_slave
apb_slave  n0(pclk,preset_n,paddr,pwrite,psel,penable,pwdata,ss,data_miso,receive_data,tip,prdata,mstr,cpol,cphase,lsbfe,spiswai,sppr,spr,spi_int,pready,pslvrr,send_data,data_mosi,spi_mode);

//baud gen
br_gen n1(pclk,preset_n,spi_mode,spiswai,sppr,spr,cphase,cpol,ss,sclk,miso_receive_posedge,miso_receive_negedge,mosi_send_posedge,mosi_send_negedge,baud_divisor);

//sc_select

sc_select n2(pclk,preset_n,mstr,spiswai,spi_mode,send_data,baud_divisor,ss,receive_data,tip);

//shift 

shift_reg n3(pclk,preset_n,ss,send_data,lsbfe,cphase,cpol,miso_receive_posedge,miso_receive_negedge,mosi_send_posedge,mosi_send_negedge,data_mosi,miso,receive_data,mosi,data_miso);


endmodule