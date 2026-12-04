module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output [5:0] state
);
    wire [5:0] decremented;
    wire [5:0] next_state;

    assign decremented[0] = ~state[0];
    assign decremented[1] = state[1] ^ ~state[0];
    assign decremented[2] = state[2] ^ (~|state[1:0]);
    assign decremented[3] = state[3] ^ (~|state[2:0]);
    assign decremented[4] = state[4] ^ (~|state[3:0]);
    assign decremented[5] = state[5] ^ (~|state[4:0]);

    assign next_state = load ? load_value :
                        (en && (state != 6'd0)) ? decremented : state;

    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : counter_bits
            dff bit_ff(.d(next_state[i]), .clk(clk), .rst(rst), .q(state[i]));
        end
    endgenerate
endmodule
