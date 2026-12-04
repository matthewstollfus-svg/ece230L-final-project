module clk_div 
# (
    parameter INPUT_FREQ  = 100_000_000, 
    parameter OUTPUT_FREQ = 1            
)
(
    input iclk,
    input rst,
    output reg  oclk   
);


localparam COUNT_MAX = INPUT_FREQ / (2*OUTPUT_FREQ);


localparam WIDTH = (COUNT_MAX > 1) ? $clog2(COUNT_MAX) : 1;

reg [WIDTH:0] count;

always @(posedge iclk) begin
    if (rst) begin
        count <= 0;
        oclk  <= 0;
    end else begin
        if (count == (COUNT_MAX - 1)) begin
            count   <= 0;
            oclk    <= ~oclk;       
        end else begin
            count <= count + 1;
        end
    end
end

endmodule