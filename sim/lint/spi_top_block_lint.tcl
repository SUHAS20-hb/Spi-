#Liberty files are needed for logical and physical netlist designs
set search_path "./"
set link_library " "

set_app_var enable_lint true

#configure_lint_tag -enable -tag "W241" -goal lint_rtl
#configure_lint_tag -enable -tag "W240" -goal lint_rtl

configure_lint_setup -goal lint_rtl

analyze -verbose -format verilog "../rtl/spi_top.v"
analyze -verbose -format verilog "../rtl/br_gen.v"
analyze -verbose -format verilog "../rtl/sc_select.v"
analyze -verbose -format verilog "../rtl/apb_slave.v"
analyze -verbose -format verilog "../rtl/shift_reg.v"


elaborate spi_top

check_lint

report_lint -verbose -file report_lint_top_block.txt
