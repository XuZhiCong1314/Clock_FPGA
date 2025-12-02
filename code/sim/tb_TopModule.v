`timescale 1ns/1ns

module tb_TopModule (
);

reg sys_clk;
reg sys_rst_n;
wire [5:0] pos_sel;
wire [7:0] display;

initial begin
    sys_clk = 1'b0;
    sys_rst_n = 1'b0;
    #100 sys_rst_n = 1'b1;
end
always #10 sys_clk = ~sys_clk; // 50MHz时钟周期为20ns




TopModule u_TopModule (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .pos_sel(pos_sel),
    .display(display)
);

endmodule