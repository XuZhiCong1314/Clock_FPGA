module CounterModule (
    input  wire       sys_clk,    
    input  wire       sys_rst_n,  
    output reg [4:0]  hour,       
    output reg [5:0]  min,        
    output reg [5:0]  sec         
);

// 内部信号：分频计数器
reg [25:0] div_cnt;  

// 分频计数
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin   
        div_cnt <= 26'd0;
    end else begin
        if (div_cnt == 26'd49_999_999) begin  
            div_cnt <= 26'd0;
        end else begin
            div_cnt <= div_cnt + 25'd1;
        end
    end
end 

// 时钟计数
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        hour <= 5'd0;
        min  <= 6'd0;
        sec  <= 6'd0;
    end else begin

        if (div_cnt == 26'd49_999_999) begin  
            if (sec == 6'd59) begin
                sec <= 6'd0;
                if (min == 6'd59) begin
                    min <= 6'd0;
                    if (hour == 5'd23) begin
                        hour <= 5'd0;
                    end else begin
                        hour <= hour + 5'd1;
                    end
                end else begin
                    min <= min + 6'd1;
                end
            end else begin
                sec <= sec + 6'd1;
            end
        end
    end
end

endmodule