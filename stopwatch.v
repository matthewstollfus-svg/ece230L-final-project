module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);
    wire [5:0] next_state;

    assign next_state = !en ? state :
                        (state == 6'd59) ? 6'd0 : state + 6'd1;

    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : counter_bits
            dff bit_ff(.d(next_state[i]), .clk(clk), .rst(rst), .q(state[i]));
        end
    endgenerate
endmodule
