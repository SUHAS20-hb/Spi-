remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/br_gen.v 
analyze -format verilog ../rtl/sc_select.v 
analyze -format verilog ../rtl/shift_reg.v 
analyze -format verilog ../rtl/apb_slave.v 
analyze -format verilog ../rtl/spi_top.v 

elaborate spi_top

link 

check_design

current_design  spi_top

compile_ultra

write_file -f verilog -hier -output spi_top_netlist.v

