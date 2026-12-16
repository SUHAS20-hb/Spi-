onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/pclk
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/preset_n
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/ss_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/send_data_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/lsbfe_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/cphase_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/cpol_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/miso_receive_sclk
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/miso_receive_sclk_0
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/mosi_sent_sclk
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/mosi_sent_sclk_0
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/miso_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/receive_data_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/data_mosi_i
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/mosi_o
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/data_miso_o
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/shift_reg
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/temp_reg
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/count
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/count1
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/count2
add wave -noupdate -expand -group SHIFT_REG_RTL /spi_top_tb/n1/n3/count3
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 266
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {928 ns}
