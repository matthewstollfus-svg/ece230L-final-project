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

    dff ff0(.d(next_state[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff ff1(.d(next_state[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff ff2(.d(next_state[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff ff3(.d(next_state[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff ff4(.d(next_state[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff ff5(.d(next_state[5]), .clk(clk), .rst(rst), .q(state[5]));
endmodule
