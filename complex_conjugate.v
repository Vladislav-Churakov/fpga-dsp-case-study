`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2023 09:59:20
// Design Name: 
// Module Name: complex_conjugate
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


module complex_conjugate(
 a_re,
 a_im,
 out_re,
 out_im
 );


input   signed [11:0] a_re;  // 
input   signed [11:0] a_im;  // U*

output  signed [11:0] out_re;  // sfix14_En5
output  signed [11:0] out_im;  // sfix14_En5


assign out_im =  - (a_im);
assign out_re = a_re;



endmodule  // complex_conjugate_fixpt
