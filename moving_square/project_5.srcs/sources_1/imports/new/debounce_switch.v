
module debounce_switch (
    input wire i_Clk,
    input wire i_Switch,
    output reg o_Switch
);

    // 25 MHz clock
    // 10 ms debounce time
    localparam COUNT_MAX = 250000 - 1;

    reg [17:0] r_Count = 0;

    // Synchronization registers
    reg r_Sync1 = 0;
    reg r_Sync2 = 0;

    // Initialize output
    initial begin
        o_Switch = 0;
    end

    // Synchronize input signal
    always @(posedge i_Clk) begin
        r_Sync1 <= i_Switch;
        r_Sync2 <= r_Sync1;
    end

    // Debounce logic
    always @(posedge i_Clk) begin

        if (r_Sync2 == o_Switch) begin
            r_Count <= 0;
        end

        else if (r_Count == COUNT_MAX) begin
            o_Switch <= r_Sync2;
            r_Count <= 0;
        end

        else begin
            r_Count <= r_Count + 1'b1;
        end

    end

endmodule
