module DisplayModule (
    sys_clk,
    sys_rst_n,
    hour,
    min,
    sec,
    pos_sel,
    display
);

input    wire          sys_clk;     
input    wire          sys_rst_n;   
input    wire [4:0]    hour;        
input    wire [5:0]    min;         
input    wire [5:0]    sec;         

output reg [7:0]       display;     
output reg [5:0]       pos_sel;     

// 共阳极显示
parameter DIG_0 = 8'b11000000;  
parameter DIG_1 = 8'b11111001;  
parameter DIG_2 = 8'b10100100;  
parameter DIG_3 = 8'b10110000;  
parameter DIG_4 = 8'b10011001;  
parameter DIG_5 = 8'b10010010;  
parameter DIG_6 = 8'b10000010;  
parameter DIG_7 = 8'b11111000;  
parameter DIG_8 = 8'b10000000;  
parameter DIG_9 = 8'b10010000;  

parameter DOT_ON  = 8'b01111111;
parameter DOT_OFF = 8'b11111111;

reg [13:0] scan_total_cnt;  
reg [2:0]  scan_cnt;        

always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        scan_total_cnt <= 14'd0; 
        scan_cnt <= 3'd0;        
    end else begin
        if (scan_total_cnt == 14'd8191) begin  
            scan_total_cnt <= 14'd0;           
            scan_cnt <= scan_cnt + 1'b1;       
        end else begin
            scan_total_cnt <= scan_total_cnt + 14'd1; 
        end
    end
end


always @(*) begin
    pos_sel = 6'b111111;  
    case (scan_cnt) 
        3'd0: pos_sel = 6'b111110;  
        3'd1: pos_sel = 6'b111101;  
        3'd2: pos_sel = 6'b111011;  
        3'd3: pos_sel = 6'b110111;  
        3'd4: pos_sel = 6'b101111;  
        3'd5: pos_sel = 6'b011111;  
        default: pos_sel = 6'b111111;
    endcase
end


always @(*) begin
    case(scan_cnt)

        3'd5: begin
            if (hour / 10 == 3'd0) display = DIG_0;
            else if (hour / 10 == 3'd1) display = DIG_1;
            else display = DIG_2;
        end
        3'd4: begin
            case(hour % 10)
                4'd0: display = DIG_0 & DOT_ON;
                4'd1: display = DIG_1 & DOT_ON;
                4'd2: display = DIG_2 & DOT_ON;
                4'd3: display = DIG_3 & DOT_ON;
                4'd4: display = DIG_4 & DOT_ON;
                4'd5: display = DIG_5 & DOT_ON;
                4'd6: display = DIG_6 & DOT_ON;
                4'd7: display = DIG_7 & DOT_ON;
                4'd8: display = DIG_8 & DOT_ON;
                4'd9: display = DIG_9 & DOT_ON;
                default: display = DIG_0 & DOT_ON;
            endcase
        end
        3'd3: begin
            case(min / 10)
                3'd0: display = DIG_0;
                3'd1: display = DIG_1;
                3'd2: display = DIG_2;
                3'd3: display = DIG_3;
                3'd4: display = DIG_4;
                3'd5: display = DIG_5;
                default: display = DIG_0;
            endcase
        end
        3'd2: begin
            case(min % 10)
                4'd0: display = DIG_0 & DOT_ON;
                4'd1: display = DIG_1 & DOT_ON;
                4'd2: display = DIG_2 & DOT_ON;
                4'd3: display = DIG_3 & DOT_ON;
                4'd4: display = DIG_4 & DOT_ON;
                4'd5: display = DIG_5 & DOT_ON;
                4'd6: display = DIG_6 & DOT_ON;
                4'd7: display = DIG_7 & DOT_ON;
                4'd8: display = DIG_8 & DOT_ON;
                4'd9: display = DIG_9 & DOT_ON;
                default: display = DIG_0 & DOT_ON;
            endcase
        end
        3'd1: begin
            case(sec / 10)
                3'd0: display = DIG_0;
                3'd1: display = DIG_1;
                3'd2: display = DIG_2;
                3'd3: display = DIG_3;
                3'd4: display = DIG_4;
                3'd5: display = DIG_5;
                default: display = DIG_0;
            endcase
        end
        3'd0: begin
            case(sec % 10)
                4'd0: display = DIG_0 & DOT_OFF;
                4'd1: display = DIG_1 & DOT_OFF;
                4'd2: display = DIG_2 & DOT_OFF;
                4'd3: display = DIG_3 & DOT_OFF;
                4'd4: display = DIG_4 & DOT_OFF;
                4'd5: display = DIG_5 & DOT_OFF;
                4'd6: display = DIG_6 & DOT_OFF;
                4'd7: display = DIG_7 & DOT_OFF;
                4'd8: display = DIG_8 & DOT_OFF;
                4'd9: display = DIG_9 & DOT_OFF;
                default: display = DIG_0 & DOT_OFF;
            endcase
        end
        default: display = 8'b11111111;
    endcase
end

endmodule