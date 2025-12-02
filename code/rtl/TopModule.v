
module TopModule (
    sys_clk,  
    sys_rst_n,

    pos_sel,
    display
    
);


input  wire       sys_clk;  
input  wire       sys_rst_n;  

wire [4:0] hour;       
wire [5:0] min;        
wire [5:0] sec;        

output wire [7:0]       display;    
output wire [5:0]       pos_sel; 


CounterModule u_Counter (
    .sys_clk  (sys_clk),            
    .sys_rst_n    (sys_rst_n),      
    .hour     (hour),               
    .min      (min),                
    .sec      (sec)                 
);

DisplayModule u_DisplayModule (
    .sys_clk    (sys_clk),
    .sys_rst_n  (sys_rst_n),
    .hour       (hour),
    .min        (min),
    .sec        (sec),
    .pos_sel    (pos_sel),
    .display    (display)
);
endmodule