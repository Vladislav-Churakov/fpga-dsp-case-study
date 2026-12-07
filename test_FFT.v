`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.10.2023 16:27:44
// Design Name: 
// Module Name: test_FFT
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


module test_FFT();

    reg aclk;
    reg aresetn;
    
    reg [31:0] in_data;
    reg in_valid;
    reg in_last;
    wire in_ready;
    
    reg [7:0] config_data;
    reg config_valid;
    wire config_ready; // Wire for outputs for all Groups of Stream Signals
    
    wire [31:0] out_data;
    wire out_valid;
    wire out_last;
    reg out_ready;
     
    reg [31:0] input_data [15:0]; // Creating a ROM, for the input data to the FFT IP
    
    integer i;
    
    FFT test_fft(
       .aclk(aclk),
       .aresetn(aresetn),
       
       .in_data(in_data),
       .in_valid(in_valid),
       .in_ready(in_ready),
       .in_last(in_last),
       
       .config_data(config_data),
       .config_valid(config_valid),
       .config_ready(config_ready),
    
       .out_data(out_data),
       .out_valid(out_valid),
       .out_last(out_last),
       .out_ready(out_ready)
    );
    
    always 
    begin
        #5 aclk = ~aclk; // CLK with 10 unit period
    end

    initial begin 
        aclk = 0;
        aresetn = 0;
        
        in_valid = 1'b0;
        in_data = 32'd0;
        in_last = 1'b0;
        
        out_ready = 1'b1; // Initializing OUT_READY to i inorder to tell the FFT
                          // that outputs can be generated whenever ready 
                          // Failure to do so leads to "back-pressure"
                          
        config_data = 8'd0;
        config_valid = 1'b0;
     end
     
     
     initial begin 
        #70 // As Reset needs to be activated for atleast 2 cycles ve have given 70 uints of delay
        aresetn = 1;
        
        input_data [0] = 32'b001_001_011_000_110_100_110_001_001_100_10;//
        input_data [1] = 32'b001_111_110_011_111_000_111_110_101_111_01;//
        input_data [2] = 32'b001_111_110_111_111_010_011_000_111_111_01;//
        input_data [3] = 32'b001_111_110_001_011_001_111_001_000_110_00;//
        input_data [4] = 32'b101_111_100_101_010_011_100_110_110_011_01;//
        input_data [5] = 32'b101_111_110_101_110_110_110_011_110_101_11;//
        input_data [6] = 32'b101_111_110_111_001_101_111_000_011_100_01;//
        input_data [7] = 32'b101_111_101_101_000_000_111_111_110_010_01;//
        input_data [8] = 32'b001_111_101_101_000_000_111_111_110_010_01;//
        input_data [9] = 32'b001_111_110_111_001_101_111_000_011_100_01;//
        input_data [10] = 32'b001_111_110_101_110_110_110_011_110_101_11;//
        input_data [11] = 32'b001_111_100_101_010_011_100_110_110_011_01;//
        input_data [12] = 32'b101_111_110_001_011_001_111_001_000_110_00;//
        input_data [13] = 32'b101_111_110_111_111_010_011_000_111_111_01;//
        input_data [14] = 32'b101_111_110_011_111_000_111_110_101_111_01;//  Input Data generated from python
        input_data [15] = 32'b101_001_011_000_110_100_110_001_001_100_10;//        
     end 
     
     initial begin // Config Data Initial Block
        #100 
        config_data  = 1; // 1: Foward FFT 
        #5 config_valid = 1;
        
        while(config_ready == 0)begin 
            config_valid = 1;
        end
        #5 config_valid = 0;
     end
     
     initial begin  //  Config Data Initial block
        #100
        for(i = 15; i>=0; i = i - 1)begin // Input Port Initial Block
            #10
            if (i == 0)begin // Last signal needs to be generated once the last data is sent
                             // In this case once we reach the 0th position we can assert
                             // last signal to be 1.
                in_last = 1'b1;
            end
            
            in_data = input_data[i]; // Passing data stored in memory to in data port
            in_valid = 1'b1; // Once data is put on the bus make the valid HIGH.
            
            while (in_ready == 0)begin // Waiting for AXI Handshake, for the in_ready to be 1.
                in_valid = 1'b1;
            end
        end    
        #10
        in_valid = 1'b0;
        in_last = 1'b0;
            // Once all transactions are completed assert the valid and last to 0
            
//       end
     end
        
     initial begin // Output Port Initial Block
         #100 // Giving delay so that all the input data can be stored in ROM          
         wait(out_valid == 1);
         #300 out_ready = 1'b0; // adding a 300 unit delay so that all the data that needs to be sent 
     end 
                
     
     
endmodule
