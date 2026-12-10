vlib work
vlog -work work -F spi_master_tb.f
vsim work.spi_master_tb -voptargs="+acc" -L altera_mf_ver

if {$env(QGUI) == "1"} {
    do wave.do
}

run -all