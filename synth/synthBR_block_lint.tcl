remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/br_gen.v 

elaborate br_gen

link 

check_design

current_design  br_gen

compile_ultra

write_file -f verilog -hier -output br_gen_netlist.v


