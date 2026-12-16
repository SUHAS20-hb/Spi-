remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/shift_reg.v 

elaborate shift_reg

link 

check_design

current_design  shift_reg

compile_ultra

write_file -f verilog -hier -output shft_reg__netlist.v


