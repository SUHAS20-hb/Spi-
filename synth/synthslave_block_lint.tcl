remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/apb_slave.v 

elaborate apb_slave

link 

check_design apb_slave

current_design apb_slave

compile_ultra

write_file -f verilog -hier -output apb_slave_netlist.v

