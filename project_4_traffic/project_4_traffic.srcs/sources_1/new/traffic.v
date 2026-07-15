`timescale 1ns / 1ps

module traffic(
    input clk_1,
    input reset,
    input[7:0] counter_33,               //33秒计数器
    output reg Start_timer_33,          //开始计数信号
    output reg [1:0] H_display_en,      //横向道路倒计时显示使能
    output reg [7:0] H_count,           //横向道路倒计时数值
    output reg [1:0] V_display_en,      //纵向道路倒计时显示使能
    output reg [7:0] V_count,           //纵向道路倒计时数值
    output reg H_light_green,           //横向绿灯
    output reg H_light_yellow,          //横向黄灯
    output reg H_light_red,             //横向红灯
    output reg V_light_green,           //纵向绿灯
    output reg V_light_yellow,          //纵向黄灯
    output reg V_light_red              //纵向红灯
    );
    parameter H_green   = 4'b0001;
    parameter H_yellow  = 4'b0010;
    parameter V_green   = 4'b0100;
    parameter V_yellow  = 4'b1000;
    parameter YES = 1'b1;
    parameter NO = 1'b0;
    parameter ON  = 1'b1;
    parameter OFF = 1'b0;
    parameter DISPLAY_ON = 2'b00;
    parameter DISPLAY_OFF = 2'b11;
    
    reg [3:0] state;
    reg [3:0] next_state;
    
//第一个进程，同步时序always模块，格式化描述次态寄存器转移到现态寄存器；
    always@(posedge clk_1 ,negedge reset)
        begin
            if(!reset)  
                state <= H_green;             
            else
                state <= next_state;    
        end
    
//第二个进程，同步时序always模块，描述次态寄存器的状态转移条件
    always@ (posedge clk_1 ,negedge reset)
        if(!reset)
             next_state <= H_green;
        else
        begin
            case(next_state)
                H_green:
                    if(counter_33 == 4)
                        next_state <= H_yellow;    
                    else
                        next_state <= H_green; 
                                                                
                H_yellow:
                    if(counter_33 == 1)
                        next_state <= V_green;
                    else
                        next_state <= H_yellow;
                V_green:
				    if(counter_33 == 4)
                        next_state <= V_yellow;    
                    else
                        next_state <= V_green;
                V_yellow:
                	if(counter_33 == 1)
                        next_state <= H_green;
                    else
                        next_state <= V_yellow;
                default:
                    next_state <= H_green;
            endcase
        end


    
//第三个进程，同步时序always块，格式化描述次态寄存器的输出
    always@(posedge clk_1 ,negedge reset)
        if(!reset)  
            begin
                H_light_green <= ON;
                H_light_yellow <= OFF;
                H_light_red <= OFF;
                V_light_green <= OFF;
                V_light_yellow <= OFF;
                V_light_red <= ON;
                H_count <= 4'b0000;
                V_count <= 4'b0000;
                H_display_en <= DISPLAY_OFF;
                V_display_en <= DISPLAY_OFF; 
                Start_timer_33 <= YES;
            end
        else
            begin
                case(next_state)
                    H_green:
                        begin
                            H_light_green <= ON;
                            H_light_yellow <= OFF;
                            H_light_red <= OFF;
                            V_light_green <= OFF;
                            V_light_yellow <= OFF;
                            V_light_red <= ON;
                            Start_timer_33 <= NO; 
                            if(counter_33 <= 18 && counter_33 >= 4)
                                begin
                                    H_count <= counter_33 - 3;
                                    H_display_en <= DISPLAY_ON;
                                end
                            else
                                H_display_en <= DISPLAY_OFF;                            
                            if(counter_33 <= 15 && counter_33 >= 1)
                                begin
                                    V_count <= counter_33;
                                    V_display_en <= DISPLAY_ON;
                                end
                            else
                                V_display_en <= DISPLAY_OFF;                                                                                                                                                    
                        end
                    H_yellow:
                        begin
                            H_light_green <= OFF;
                            H_light_yellow <= ON;
                            H_light_red <= OFF;
                            V_light_green <= OFF;
                            V_light_yellow <= OFF;
                            V_light_red <= ON;              
                            if(counter_33 <= 3 && counter_33 >= 1)
                                begin
                                    H_count <= counter_33;
                                    H_display_en <= DISPLAY_ON;
                                end
                            else
                                H_display_en <= DISPLAY_OFF;
                            if(counter_33 <= 15 && counter_33 >= 1)
                                begin
                                    V_count <= counter_33;
                                    V_display_en <= DISPLAY_ON;
                                end
                            else
                                V_display_en <= DISPLAY_OFF;                                                                                               
                            if(counter_33 == 1)
                                Start_timer_33 <= YES;
                            else
                                Start_timer_33 <= NO;                           
                        end                             
                    V_green:
                        begin
                            H_light_green <= OFF;
                            H_light_yellow <= OFF;
                            H_light_red <= ON;
                            V_light_green <= ON;
                            V_light_yellow <= OFF;
                            V_light_red <= OFF;
                            Start_timer_33 <= NO;               
                            if(counter_33 <= 18 && counter_33 >= 4)
                                begin
                                    V_count <= counter_33 - 3;
                                    V_display_en <= DISPLAY_ON;
                                end
                            else
                                V_display_en <= DISPLAY_OFF;
                            if(counter_33 <= 15 && counter_33 >= 1)
                                begin
                                    H_count <= counter_33;
                                    H_display_en <= DISPLAY_ON;
                                end
                            else
                                H_display_en <= DISPLAY_OFF;                      
                        end 
                    V_yellow:
                        begin
                            H_light_green <= OFF;
                            H_light_yellow <= OFF;
                            H_light_red <= ON;
                            V_light_green <= OFF;
                            V_light_yellow <= ON;
                            V_light_red <= OFF;              
                            if(counter_33 <= 3 && counter_33 >= 1)
                                begin
                                    V_count <= counter_33;
                                    V_display_en <= DISPLAY_ON;
                                end
                            else
                                V_display_en <= DISPLAY_OFF;
                            if(counter_33 <= 15 && counter_33 >= 1)
                                begin
                                    H_count <= counter_33;
                                    H_display_en <= DISPLAY_ON;
                                end
                            else
                                H_display_en <= DISPLAY_OFF;                                                                                               
                            if(counter_33 == 1)
                                Start_timer_33 <= YES;
                            else
                                Start_timer_33 <= NO;                           
                        end                                                                                                                                                                                                                                                                   
                    default:
                        begin
                            H_light_green <= ON;
                            H_light_yellow <= OFF;
                            H_light_red <= OFF;
                            V_light_green <= OFF;
                            V_light_yellow <= OFF;
                            V_light_red <= ON;
                            H_count <= 4'b0000;
                            V_count <= 4'b0000;
                            H_display_en <= DISPLAY_OFF;
                            V_display_en <= DISPLAY_OFF; 
                            Start_timer_33 <= YES;
                        end
                endcase                        
            end
                
endmodule