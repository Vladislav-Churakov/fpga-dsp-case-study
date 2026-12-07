`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.10.2023 13:27:39
// Design Name: 
// Module Name: test_complex_signal
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

// ТЕСТОВЫЙ МОДУЛЬ ДЛЯ ГЕНЕРАЦИИ КОМПЛЕКСНОГО СИГНАЛА (SIN/COS)
module test_complex_signal();

reg clk = 0;
    
wire [11:0] out_re;  
wire [11:0] out_im;  
   
    
    complex_signal inst(
     .clk(clk),
     .out_im(out_im),
     .out_re(out_re)
    );
    
parameter period_clk = 130.20833333333; 
        always begin
            #(period_clk/2) clk = ~clk; // Заменено на переключение тактового сигнала
        end
endmodule
