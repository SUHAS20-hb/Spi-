remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/sc_select.v 

elaborate sc_select

link 

check_design sc_select

current_design sc_select

compile_ultra

write_file -f verilog -hier -output sc_select_netlist.v


