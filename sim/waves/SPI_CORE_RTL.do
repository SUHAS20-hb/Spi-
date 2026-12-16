onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/pclk
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/preset_n
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/paddr
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/pwrite
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/psel
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/penable
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/pwdata
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/miso
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/ss
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/sclk
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/spi_int
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/mosi
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/prdata
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/pready
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/pslvrr
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/spi_mode
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/spiswai
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/cphase
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/cpol
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/miso_receive_posedge
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/miso_receive_negedge
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/mosi_send_posedge
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/mosi_send_negedge
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/sppr
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/spr
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/baud_divisor
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/data_mosi
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/data_miso
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/lsbfe
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/receive_data
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/tip
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/mstr
add wave -noupdate -expand -group SPI_CORE_RTL /spi_top_tb/n1/send_data
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 281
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
WaveRestoreZoom {0 ns} {919 ns}
