module spi_master_fsm #(
    parameter int IF_WIDTH = 8,
    parameter bit LSB_FIRST = 1'b0 // by default SPI is MSB first
)(
    input logic clk,
    input logic rst,
    input logic [IF_WIDTH-1:0] data_in,  // parallel data to be sent from master to slave
    input logic valid_in,
    output logic ready,
    output logic [IF_WIDTH-1:0] data_out, // parallel data received from slave
    output logic valid_out,
    spi_if.master spi
);
    typedef enum bit [1:0] {IDLE, ACTIVE, DONE} state_t;
    state_t state;
    logic [IF_WIDTH-1:0] data_in_latched;
    logic [$clog2(IF_WIDTH)-1:0] spi_ctr; // ctr size matchng DDR

    // get past edges of sclk
    logic sclk_active;

    // generate spi clk - half of master clk
    always_ff @( posedge clk ) begin
        if(rst || ~sclk_active) begin
            spi.sclk <= 1'b0;
        end else begin
            spi.sclk <= ~spi.sclk;
        end
    end


    always_ff @( posedge clk ) begin
        if (rst) begin
            state           <= IDLE;
            spi_ctr         <= 'd1;
            sclk_active     <= 1'b0;
            valid_out       <= 1'b0;
            data_in_latched <= '0;
            spi.ss          <= 1'b1;
            spi.mosi        <= 1'b0;
            data_out        <= '0;
        end else begin
            case (state)
                IDLE:  begin
                    spi_ctr <= 'd1;
                    valid_out <= 1'b0;
                    if(valid_in) begin
                        sclk_active <= 1'b1;
                        state <= ACTIVE;
                        data_in_latched <= data_in;
                        spi.ss <= 1'b0; // enable slave

                        // TX
                        if (LSB_FIRST) begin
                            spi.mosi <= data_in[0];
                        end else begin
                            spi.mosi <= data_in[IF_WIDTH-1];
                        end
                    end else begin
                        sclk_active <= 1'b0;
                        spi.ss <= 1'b1; // disable slave
                    end
                end

                ACTIVE:  begin
                    if(spi.sclk) begin // set data on negedge
                        spi_ctr <= spi_ctr + 1'b1;
                        if (spi_ctr == IF_WIDTH-1) begin
                            state <= DONE;
                        end
                        
                        // TX
                        if (LSB_FIRST) begin
                            spi.mosi <= data_in_latched[spi_ctr];
                        end else begin
                            spi.mosi <= data_in_latched[IF_WIDTH-1-spi_ctr];
                        end
                    end else begin // read data on posedge
                        // RX
                        if (LSB_FIRST) begin
                            data_out <= {spi.miso, data_out[IF_WIDTH-1:1]};
                        end else begin
                            data_out <= {data_out[IF_WIDTH-2:0], spi.miso};
                        end
                    end
                end

                DONE: begin
                    sclk_active <= 1'b0;
                    valid_out <= 1'b1;
                    state <= IDLE;
                    spi.ss <= 1'b1; // end of frame

                    // RX
                    if (LSB_FIRST) begin
                        data_out <= {spi.miso, data_out[IF_WIDTH-1:1]};
                    end else begin
                        data_out <= {data_out[IF_WIDTH-2:0], spi.miso};
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end

    assign ready = (state != ACTIVE);
endmodule