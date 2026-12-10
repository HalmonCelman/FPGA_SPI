module spi_master_tb ();

logic clk;
initial begin
    clk = 1'b0;
    forever begin
        #10ns;
        clk = ~clk;
    end
end

logic rst, valid_in, valid_out, ready;
logic [7:0] data_in, data_out;

spi_if spi();

spi_master_fsm #(
    .IF_WIDTH(8),
    .LSB_FIRST(1'b0) // by default SPI is MSB first
) DUT (
    .clk,
    .rst,
    .data_in,
    .valid_in,
    .data_out,
    .valid_out,
    .ready,
    .spi(spi.master)
);

assign spi.miso = 1'b0; // disable slave for now

initial begin
    rst = 1'b1;
    repeat (10) @(posedge clk);
    rst = 1'b0;

    data_in = 8'hAA;
    valid_in = 1'b1;
    @(posedge clk);
    valid_in = 1'b0;

    repeat (20) @(posedge clk);
    $finish();
end

endmodule