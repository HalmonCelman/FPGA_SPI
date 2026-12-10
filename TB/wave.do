onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /spi_master_tb/DUT/IF_WIDTH
add wave -noupdate /spi_master_tb/DUT/LSB_FIRST
add wave -noupdate /spi_master_tb/DUT/CPOL
add wave -noupdate /spi_master_tb/DUT/CPHA
add wave -noupdate /spi_master_tb/DUT/clk
add wave -noupdate /spi_master_tb/DUT/rst
add wave -noupdate /spi_master_tb/DUT/data_in
add wave -noupdate /spi_master_tb/DUT/valid_in
add wave -noupdate /spi_master_tb/DUT/data_out
add wave -noupdate /spi_master_tb/DUT/valid_out
add wave -noupdate /spi_master_tb/DUT/state
add wave -noupdate /spi_master_tb/DUT/data_in_latched
add wave -noupdate /spi_master_tb/DUT/spi_ctr
add wave -noupdate /spi_master_tb/DUT/phase
add wave -noupdate /spi_master_tb/DUT/sclk_prv
add wave -noupdate /spi_master_tb/DUT/sclk_negedge
add wave -noupdate /spi_master_tb/DUT/sclk_posedge
add wave -noupdate /spi_master_tb/DUT/set_data
add wave -noupdate /spi_master_tb/spi/sclk
add wave -noupdate /spi_master_tb/spi/mosi
add wave -noupdate /spi_master_tb/spi/miso
add wave -noupdate /spi_master_tb/spi/ss
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {50 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 289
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
WaveRestoreZoom {0 ns} {148 ns}
