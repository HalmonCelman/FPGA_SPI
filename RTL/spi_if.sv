interface spi_if ();
    logic sclk; // clock signal from master
    logic mosi; // serial data output from master
    logic miso; // serial data output from slave
    logic ss;   // active-low chip select signal from master
    // single slave for now

    modport master (
        input miso,
        output sclk,
        output mosi,
        output ss
    );

    modport slave (
        input sclk,
        input mosi,
        input ss,
        output miso
    );
endinterface