`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/22/2026 04:55:00 PM
// Design Name: 
// Module Name: rom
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


`timescale 1ns / 1ps

module rom_ctrl(
    input wire clk,              // Clock input
    input wire enable,           // Enable signal (active high)
    input wire [7:0] address,    // One-hot encoded address
    output reg [7:0] data        // 8-bit data output
);
    
    // Combinational logic for address decoding (one-hot)
    reg [7:0] selected_data;
    
    always @(*) begin
        // One-hot address decoding with ROM values directly
        case (address)
            8'b00000001: selected_data = 8'hA5;  // ROM[0]
            8'b00000010: selected_data = 8'h3C;  // ROM[1]
            8'b00000100: selected_data = 8'hF1;  // ROM[2]
            8'b00001000: selected_data = 8'h7E;  // ROM[3]
            8'b00010000: selected_data = 8'hB2;  // ROM[4]
            8'b00100000: selected_data = 8'h4D;  // ROM[5]
            8'b01000000: selected_data = 8'h89;  // ROM[6]
            8'b10000000: selected_data = 8'hC6;  // ROM[7]
            default:     selected_data = 8'h00;  // Invalid address
        endcase
    end
    
    // Sequential logic for output register
    // Data appears on next cycle when enable is HIGH
    // If enable is LOW, output is all zeroes
    always @(posedge clk) begin
        if (enable) begin
            data <= selected_data;
        end else begin
            data <= 8'h00;
        end
    end

endmodule
