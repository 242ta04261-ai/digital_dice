`timescale 1ns / 1ps

module digital_dice_tb;

    reg clk;
    reg reset;
    reg roll_btn;

    wire [6:0] seg;

    // ------------------------------------------------------------
    // Instantiate Digital Dice
    // ------------------------------------------------------------

    digital_dice uut (
        .clk(clk),
        .reset(reset),
        .roll_btn(roll_btn),
        .seg(seg)
    );

    // ------------------------------------------------------------
    // Clock generation
    // 10 ns period = 100 MHz
    // ------------------------------------------------------------

    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end

    // ------------------------------------------------------------
    // Test sequence
    // ------------------------------------------------------------

    initial begin

        // Initial values
        reset    = 1'b1;
        roll_btn = 1'b0;

        // Reset
        #100;
        reset = 1'b0;

        // Roll 1
        #100;
        roll_btn = 1'b1;

        #20;
        roll_btn = 1'b0;

        // Wait
        #200;

        // Roll 2
        roll_btn = 1'b1;

        #20;
        roll_btn = 1'b0;

        #200;

        // Roll 3
        roll_btn = 1'b1;

        #20;
        roll_btn = 1'b0;

        #200;

        $finish;

    end

    // ------------------------------------------------------------
    // Monitor
    // ------------------------------------------------------------

    initial begin
        $monitor(
            "Time = %0t | Reset = %b | Roll = %b | Dice = %d | Seg = %b",
            $time,
            reset,
            roll_btn,
            uut.dice_value,
            seg
        );
    end

endmodule
