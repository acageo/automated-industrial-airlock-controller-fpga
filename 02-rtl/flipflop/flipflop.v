module DflipFlop(q, clk, d, a_rst, pre, en);
    parameter WIDTH = 1;
    output reg [WIDTH-1:0] q ;
    input clk, a_rst, pre, en;
    input [WIDTH-1:0] d;

    always @ (posedge clk or posedge a_rst)
    if (a_rst) begin
        q <= 'b0;
        //q_inv <= 'b1;
    end else if (en == 0) ;
    else begin
        q <= d;
        //q_inv <= ~d;
    end
endmodule