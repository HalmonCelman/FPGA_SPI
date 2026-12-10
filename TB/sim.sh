#!/bin/bash

function show_help () {
    echo "HELP FOR SIM.SH"
    echo "this script will simulate snn_fpga project according to sim/tb.sv"
    echo "when gui is needed use -g or --gui flag"
    echo "by default script will run in console and will run simulation after loading"
    echo "Enjoy!"
}

while [[ "$#" -gt 0 ]]; do
    case $1 in
        -h|--help) show_help; exit;;
        -g|--gui) gui=1 ;;
        *) echo "Unknown parameter passed: $1"; show_help; exit 1 ;;
    esac
    shift
done

if [[ $gui -eq 1 ]]; then
    export QGUI=1
    vsim -do sim.do
else
    export QGUI=0
    vsim -c -do sim.do
fi