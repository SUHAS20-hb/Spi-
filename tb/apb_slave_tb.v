
module apb_slave_tb;
parameter data_wi=8;
parameter reg_wi=8;
parameter addr_wi=3;
reg pclk;
reg preset_n;
reg [addr_wi-1:0]paddr;
reg pwrite;
reg psel;
reg penable;
reg [data_wi-1:0]pwdata;
reg ss;
reg [data_wi-1:0]miso_data;
reg receive_data;
reg tip;
wire [data_wi-1:0]prdata;
wire mstr;
wire cpol;
wire cphase;
wire lsbfe;
wire spiswai;
wire [2:0]sspr;
wire [2:0]spr;
wire spi_int;
wire pready;
wire pslvrr;
wire send_data;
wire [data_wi-1:0]mosi_data;
wire [1:0]spi_mode_o;



apb_slave  n2(pclk,preset_n,paddr,pwrite,psel,penable,pwdata,ss,miso_data,receive_data,tip,prdata,mstr,cpol,cphase,lsbfe,spiswai,sspr,spr,spi_int,pready,pslvrr,send_data,mosi_data,spi_mode_o);

always #5 pclk=~pclk;

task rst();
begin
pclk=1;
paddr=000;
psel=0;
penable=0;
pwdata=0;
pwrite=1;
@(negedge pclk)
begin
preset_n=1'b0;
ss=1'b1;
end
@(negedge pclk)
begin
preset_n=1'b1;
ss=1'b0;
end
end
endtask

//*******************writing*****************

task write_reg(input [7:0]d_cr1,input [7:0]d_cr2,input [7:0]d_br);
begin
@(negedge pclk)
paddr=3'b000;
pwrite=1;
psel=0;                                   // idle cr1
penable=0;

@(negedge pclk)
paddr=3'b000;
pwrite=1;
psel=1;                                   // setup cr1
penable=0;
pwdata=d_cr1;

@(negedge pclk)
paddr=3'b000;
pwrite=1;
psel=1;                                   // enable cr1
penable=1;
@(negedge pclk)
pwdata=d_cr1;


@(negedge pclk)
paddr=3'b001;
pwrite=1;                                   // idle cr2
psel=0;
penable=0;

@(negedge pclk)
paddr=3'b001;
pwrite=1;
psel=1;                                     // setup cr2
penable=0;
pwdata=d_cr2;

@(negedge pclk)
paddr=3'b001;
pwrite=1;                                  // enable cr2
psel=1;
penable=1;

@(negedge pclk)
pwdata=d_cr2;

@(negedge pclk)
paddr=3'b010;
pwrite=1;
psel=0;                                   //idle br
penable=0;

@(negedge pclk)
paddr=3'b010;
pwrite=1;
psel=1;                                   //setup br
penable=0;
pwdata=d_br;

@(negedge pclk)
paddr=3'b010;
pwrite=1;
psel=1;                                   //enable br
penable=1;

@(negedge pclk)
pwdata=d_br;

end
endtask


//********************reading********************


task read_reg(input [2:0]addr);
begin
@(negedge pclk)
pwrite=0;
psel=0;                                   // idle 
penable=0;

@(negedge pclk)
paddr=addr;
pwrite=0;
psel=1;                                   // setup 
penable=0;

@(negedge pclk)
paddr=addr;
pwrite=0;
psel=1;                                   // enable
penable=1;

end
endtask

//wrting on data reg

task write_data_reg(input [7:0]data_reg);
begin
@(negedge pclk)
paddr=3'b101;
pwrite=1;
psel=0;                                   // idle 
penable=0;
pwdata=data_reg;

@(negedge pclk)
paddr=3'b101;
pwrite=1;
psel=1;                                   // setup 
penable=0;
pwdata=data_reg;

@(negedge pclk)
paddr=3'b101;
pwrite=1;
psel=1;                                   // enable
penable=1;
@(negedge pclk)
pwdata=data_reg;
end
endtask


initial
begin
rst();
tip=1;
receive_data=0;
miso_data=8'hfa;
#10;
write_reg(8'b01111011,8'b00000000,8'b00010001);
#10;
write_data_reg(8'hAA);
#30;
read_reg(3'b000);
#10;
read_reg(3'b001);
#10;
read_reg(3'b010);
#10;
read_reg(3'b011);
#10;
receive_data=1;
read_reg(3'b101);
#10;
end

initial
begin
#500;
$finish;
end

endmodule