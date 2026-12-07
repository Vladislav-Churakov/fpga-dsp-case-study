`timescale 1ns / 1ps


module cordic_sqrt(aclk, s_axis_cartesian_tdata, s_axis_cartesian_tvalid, m_axis_dout_tdata, m_axis_dout_tvalid);

input aclk;

input [47:0] s_axis_cartesian_tdata;
input  s_axis_cartesian_tvalid;

output [23:0] m_axis_dout_tdata;
output m_axis_dout_tvalid;


cordic_0 inst(
    .aclk(aclk),
    .s_axis_cartesian_tdata(s_axis_cartesian_tdata),
    .s_axis_cartesian_tvalid(s_axis_cartesian_tvalid),
    .m_axis_dout_tdata(m_axis_dout_tdata),
    .m_axis_dout_tvalid(m_axis_dout_tvalid)
    );


endmodule
