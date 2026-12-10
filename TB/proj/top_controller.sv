module top_controller (
    input logic clk,
    input logic async_rst,
    output logic spi_clk,
    output logic spi_mosi,
    output logic spi_ss
);
    
    // synchronize async rst
    logic rst, async_rst_s1;
    always_ff @(posedge clk or posedge async_rst) begin
        if(async_rst) begin
            rst <= 1'b1;
            async_rst_s1 <= 1'b1;
        end else begin
            async_rst_s1 <= 1'b0;
            rst <= async_rst_s1;
        end
    end

    logic [7:0] data_in;
    logic valid_in, ready;

    spi_if spi();

    spi_master_fsm #(
        .IF_WIDTH(8),
        .LSB_FIRST(1'b0)
    ) spi_master (
        .clk,
        .rst,
        .data_in,
        .valid_in,
        .ready,
        .data_out(),
        .valid_out(),
        .spi
    );

endmodule