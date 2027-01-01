module debounce_btn_srv_single_cycle (
    input  wire CLOCK,
    input  wire BTN_SRV,
    output wire o_BTN_SRV
);
    parameter c_DEBOUNCE_LIMIT = 500000; // 10 ms at 50 MHz

    reg        r_State      = 1'b0;
    reg        r_State_prev = 1'b0;
    reg [18:0] r_Count      = 19'd0;
    reg        btn_ff1      = 1'b0, btn_sync = 1'b0;

    always @(posedge CLOCK) begin
        btn_ff1  <= BTN_SRV;
        btn_sync <= btn_ff1;

        if (btn_sync != r_State) begin
            if (r_Count < c_DEBOUNCE_LIMIT)
                r_Count <= r_Count + 19'd1;
            else begin
                r_Count <= 19'd0;
                r_State <= btn_sync;
            end
        end else begin
            r_Count <= 19'd0;
        end

        r_State_prev <= r_State;
    end

    assign o_BTN_SRV = r_State & ~r_State_prev;
endmodule