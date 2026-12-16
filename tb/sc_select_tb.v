module sc_select_tb;

reg pclk;
reg preset_n;
reg mstr_i;
reg spiswai_i;
reg [1:0]spi_mode;
reg send_data;
reg [12:0]BRvalue;

wire ss;
wire receive_data;
wire tip;

sc_select n1(pclk,preset_n,mstr_i,spiswai_i,spi_mode,send_data,BRvalue,ss,receive_data,tip);


always #5 pclk=~pclk;

task init();
begin
	pclk=1'b1;
	@(posedge pclk)
	mstr_i=1'b1;
	spiswai_i=1'b1;
	BRvalue=12'b0;
        spi_mode=2'b00;

	@(negedge pclk)
	mstr_i=1'b1;
	spiswai_i=1'b0;
	send_data=1'b1;
	BRvalue=12'b100;
	@(negedge pclk)
	send_data=1'b0;

end
endtask



initial
begin
preset_n=1'b0;

#10;
preset_n=1'b1;
init();
#500;
$finish;
end

endmodule
