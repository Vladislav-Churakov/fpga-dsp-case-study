`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.11.2023 16:43:17
// Design Name: 
// Module Name: cordic_sqrt_test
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


module cordic_sqrt_test();

parameter period_clk = 130.20833333333; 

reg aclk = 0;

reg [47:0] s_axis_cartesian_tdata = 0;
reg  s_axis_cartesian_tvalid = 1;

wire [23:0] m_axis_dout_tdata;
wire m_axis_dout_tvalid;

cordic_sqrt test(
    .aclk(aclk),
    .s_axis_cartesian_tdata(s_axis_cartesian_tdata),
    .s_axis_cartesian_tvalid(s_axis_cartesian_tvalid),
    .m_axis_dout_tdata(m_axis_dout_tdata),
    .m_axis_dout_tvalid(m_axis_dout_tvalid)
    );
    

always begin
    #(period_clk/2) aclk = ~aclk; // Заменено на переключение тактового сигнала
end
    
initial begin

    # 130.20833333333 s_axis_cartesian_tdata = 9;
    # 130.20833333333 s_axis_cartesian_tdata = 9;
    # 130.20833333333 s_axis_cartesian_tdata = 16;
    # 130.20833333333 s_axis_cartesian_tdata = 25;
    # 130.20833333333 s_axis_cartesian_tdata = 50;

end

endmodule
