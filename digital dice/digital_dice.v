`timescale 1ns / 1ps

module digital_dice (
    input  wire       clk,        // FPGA clock
    input  wire       reset,      // Active-high reset
    input  wire       roll_btn,   // Push button
    output reg  [6:0] seg        // 7-segment display
);

    // ------------------------------------------------------------
    // Parameters
    // ------------------------------------------------------------
    parameter CLK_FREQ = 50_000_000;

    // ------------------------------------------------------------
    // Internal signals
    // ------------------------------------------------------------
    reg [31:0] counter;
    reg [2:0]  dice_value;

    reg roll_btn_prev;

    // ------------------------------------------------------------
    // Clock counter
    // Continuously runs so the value changes rapidly.
    // When the user presses the button, the current counter
    // value is converted into a dice value from 1 to 6.
    // ------------------------------------------------------------
    always @(posedge clk) begin

        if (reset) begin
            counter      <= 32'd0;
            dice_value   <= 3'd1;
            roll_btn_prev <= 1'b0;
        end

        else begin

            // Free-running counter
            counter <= counter + 1'b1;

            // Detect button rising edge
            roll_btn_prev <= roll_btn;

            if (roll_btn && !roll_btn_prev) begin

                // Generate value from 1 to 6
                dice_value <= (counter % 6) + 1;

            end

        end
    end

    // ------------------------------------------------------------
    // 7-Segment Display
    //
    // Segment order:
    //       -- a --
    //      |       |
    //      f       b
    //      |       |
    //       -- g --
    //      |       |
    //      e       c
    //      |       |
    //       -- d --
    //
    // This version assumes ACTIVE-LOW segments.
    // ------------------------------------------------------------

    always @(*) begin

        case (dice_value)

            3'd1: seg = 7'b1111001;
            3'd2: seg = 7'b0100100;
            3'd3: seg = 7'b0110000;
            3'd4: seg = 7'b0011001;
            3'd5: seg = 7'b0010010;
            3'd6: seg = 7'b0000010;

            default: seg = 7'b1111111;

        endcase

    end

endmodule
