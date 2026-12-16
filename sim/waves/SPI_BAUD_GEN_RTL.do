onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/pclk
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/preset_n
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/spi_mode
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/spiswai
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/sppr_i
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/spr_i
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/cphase
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/cpol
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/ss_i
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/sclk
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/miso_receive_posedge
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/miso_receive_negedge
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/mosi_send_posedge
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/mosi_send_negedge
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/baud_divisor
add wave -noupdate -expand -group BAUD_GEN /spi_top_tb/n1/n1/count
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 310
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
WaveRestoreZoom {0 ns} {901 ns}
