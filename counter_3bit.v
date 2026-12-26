`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 12:16:51
// Design Name: 
// Module Name: counter_3bit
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


module counter_3bit(
input clk,reset,
output wire[2:0]y
);
wire c0,c1;
wire s0,s1,s2;
reg [2:0]b=3'b001;
fulladder fa0(y[0],b[0],1'b0,s0,c0);
ff f0(clk,reset,s0,y[0]);

fulladder fa1(y[1],b[1],c0,s1,c1);
ff f1(clk,reset,s1,y[1]);

fulladder fa2(y[2],b[2],c1,s2);
ff f2(clk,reset,s2,y[2]);





endmodule



// fulladder

module fulladder(input a,b,cin ,output s,cout);
wire w1,w2,w3;
xor x1(s,a,b,cin);
and a1(w1,a,cin);
and a2(w2,b,cin);
and a3(w3,a,b);

or o1(cout,w1,w2,w3);
endmodule

// d-flip flop

module ff(input clk,reset,d,output reg  q);

always@(posedge clk)
begin
  if(reset)
   q<=1'b0;
   else
   q<=d;
end
endmodule

