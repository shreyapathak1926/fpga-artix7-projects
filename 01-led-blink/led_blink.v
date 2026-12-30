`timescale 1ns / 1ps

module led_blink #(
    parameter integer CLK_HZ   = 100_000_000,  // set to your board's clock
    parameter integer BLINK_HZ = 1
)(
    input  wire clk,
    input  wire rst,   // active-high
    output reg  led
);
    localparam integer HALF_PERIOD = CLK_HZ / (2 * BLINK_HZ);

    reg [$clog2(HALF_PERIOD)-1:0] count;
    reg [1:0] rst_sync;

    // Two flip-flops bring the asynchronous button into the clock domain
    always @(posedge clk)
        rst_sync <= {rst_sync[0], rst};

    always @(posedge clk) begin
        if (rst_sync[1]) begin
            count <= 0;
            led   <= 1'b0;
        end else if (count == HALF_PERIOD - 1) begin
            count <= 0;
            led   <= ~led;
        end else begin
            count <= count + 1'b1;
        end
    end
endmodule
