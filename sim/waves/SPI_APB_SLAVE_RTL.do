onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/pclk
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/preset_n
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/paddr
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/pwrite
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/psel
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/penable
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/pwdata
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/ss
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/miso_data
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/receive_data
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/tip
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/prdata
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/mstr
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/cpol
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/cphase
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/lsbfe
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spiswai
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/sppr
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spr
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_int
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/pready
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/pslvrr
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/send_data
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/mosi_data
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_mode_o
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_CR1
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_CR2
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_BR
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_SR
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_DR
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/cr2_mask
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/br_mask
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spif
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/sptef
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/modf
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spe
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/ssoe
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spie
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/sptie
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/wr_enb
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/rd_enb
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/apb_ns
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/apb_ps
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_mode
add wave -noupdate -expand -group APB_SLAVE /spi_top_tb/n1/n0/spi_nextmode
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
