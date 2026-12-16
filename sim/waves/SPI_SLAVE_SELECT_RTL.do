onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/pclk
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/preset_n
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/mstr_i
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/spiswai_i
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/spi_mode
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/send_data
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/BRvalue
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/ss
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/receive_data
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/tip
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/target
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/count
add wave -noupdate -expand -group SLAVE_SELECT /spi_top_tb/n1/n2/rcv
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
