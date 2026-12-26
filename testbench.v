`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 13:47:21
// Design Name: 
// Module Name: testbench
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


module testbench(

    );
    
    reg clk,reset;
    wire [2:0]y;
    
    counter_3bit dut(clk,reset,y);
    initial
    begin
    clk=0;
    reset=1;
    end
    
    always #5 clk=~clk;
    
    initial
    begin
    #10 reset=0;
    #100;
    $finish; 
    end
    
    initial begin
    $monitor("Time=%0t | reset=%b | Count=%b",
              $time, reset, y);
end
    
endmodule
