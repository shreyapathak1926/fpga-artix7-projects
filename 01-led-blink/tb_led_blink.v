`timescale 1ns / 1ps

module tb_led_blink;
    reg  clk = 0;
    reg  rst = 1;
    wire led;
    integer errors = 0;

    // Tiny values so the LED toggles every 10 cycles in simulation
    led_blink #(.CLK_HZ(20), .BLINK_HZ(1)) dut (.clk(clk), .rst(rst), .led(led));

    always #5 clk = ~clk;

    initial begin
        repeat (5) @(negedge clk);
        if (led !== 1'b0) errors = errors + 1;

        rst = 0;
        repeat (2) @(negedge clk);    // reset synchronizer delay

        repeat (10) @(negedge clk);
        if (led !== 1'b1) errors = errors + 1;

        repeat (10) @(negedge clk);
        if (led !== 1'b0) errors = errors + 1;

        if (errors == 0) $display("PASS");
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
