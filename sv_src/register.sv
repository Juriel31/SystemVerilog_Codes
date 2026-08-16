timeunit 1ns;
timeprecision 1ps;

module register (
  input logic [7:0] data, 
  input logic enable,
  input logic rst_,
  input logic clk,
  output logic [7:0] out );
  
  always_ff @(posedge clk or negedge rst_)
    begin
      if(!rst_)
        out <= 0;
      else
        if(enable)
          out <= data;
    end
endmodule