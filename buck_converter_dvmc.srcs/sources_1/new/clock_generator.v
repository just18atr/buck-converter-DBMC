//u1:

`timescale 1ns / 1ps

module clock_generator (clk_in,fsw,clk_adc);
input clk_in;
output reg fsw,clk_adc; // f_sw and f_clk

initial 
begin
fsw=0;clk_adc=0;
end

// clk_adc generation / clk_in/2

always @(posedge clk_in)
      begin
//            
                clk_adc <= ~clk_adc;
      end

// f_sw generation /500kHz
reg [6:0] count=0;
always@(posedge clk_in)
begin
   if (count==199)
         begin
                fsw <= 0;
                count<=0;
         end
   else if(count<=2)
        begin
            count<=count+1;
            fsw<=1;
        end
   else
        begin
            count<=count+1;
            fsw<=0;
        end
  
end
endmodule