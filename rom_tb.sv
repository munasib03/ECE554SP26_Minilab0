`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/22/2026 05:35:18 PM
// Design Name: 
// Module Name: rom_tb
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
//////////////////////////////////////////////////////////////////////////////////
// Simple Testbench for ROM Controller
// Tests basic functionality with clear pass/fail messages
//////////////////////////////////////////////////////////////////////////////////

module rom_tb();

    // Testbench signals
    logic clk;
    logic enable;
    logic [7:0] address;
    logic [7:0] data;
    
    // Expected ROM values
    logic [7:0] expected [0:7] = '{
        8'hA5, 8'h3C, 8'hF1, 8'h7E,
        8'hB2, 8'h4D, 8'h89, 8'hC6
    };
    
    // Instantiate the ROM
    rom_ctrl dut (
        .clk(clk),
        .enable(enable),
        .address(address),
        .data(data)
    );
    
    // Clock generation - 100MHz (10ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Test sequence
    initial begin
        $display("========================================");
        $display("ROM Controller Testbench - Simple Version");
        $display("========================================\n");
        
        // Initialize
        enable = 0;
        address = 8'h00;
        #20;
        
        // Test 1: Enable LOW
        $display("Test 1: Enable LOW - should output 0x00");
        enable = 0;
        address = 8'b00000001;
        @(posedge clk);
        #1;
        if (data == 8'h00)
            $display("PASS: Output is 0x00\n");
        else
            $display("FAIL: Expected 0x00, got 0x%02h\n", data);
        
        // Test 2-9: Test all 8 ROM locations
        $display("Testing all ROM locations with enable HIGH:");
        enable = 1;
        
        // ROM[0]
        address = 8'b00000001;
        @(posedge clk);
        #1;
        if (data == expected[0])
            $display("PASS: ROM[0] = 0x%02h", data);
        else
            $display("FAIL: ROM[0] expected 0x%02h, got 0x%02h", expected[0], data);
        
        // ROM[1]
        address = 8'b00000010;
        @(posedge clk);
        #1;
        if (data == expected[1])
            $display("PASS: ROM[1] = 0x%02h", data);
        else
            $display("FAIL: ROM[1] expected 0x%02h, got 0x%02h", expected[1], data);
        
        // ROM[2]
        address = 8'b00000100;
        @(posedge clk);
        #1;
        if (data == expected[2])
            $display("PASS: ROM[2] = 0x%02h", data);
        else
            $display("FAIL: ROM[2] expected 0x%02h, got 0x%02h", expected[2], data);
        
        // ROM[3]
        address = 8'b00001000;
        @(posedge clk);
        #1;
        if (data == expected[3])
            $display("PASS: ROM[3] = 0x%02h", data);
        else
            $display("FAIL: ROM[3] expected 0x%02h, got 0x%02h", expected[3], data);
        
        // ROM[4]
        address = 8'b00010000;
        @(posedge clk);
        #1;
        if (data == expected[4])
            $display("PASS: ROM[4] = 0x%02h", data);
        else
            $display("FAIL: ROM[4] expected 0x%02h, got 0x%02h", expected[4], data);
        
        // ROM[5]
        address = 8'b00100000;
        @(posedge clk);
        #1;
        if (data == expected[5])
            $display("PASS: ROM[5] = 0x%02h", data);
        else
            $display("FAIL: ROM[5] expected 0x%02h, got 0x%02h", expected[5], data);
        
        // ROM[6]
        address = 8'b01000000;
        @(posedge clk);
        #1;
        if (data == expected[6])
            $display("PASS: ROM[6] = 0x%02h", data);
        else
            $display("FAIL: ROM[6] expected 0x%02h, got 0x%02h", expected[6], data);
        
        // ROM[7]
        address = 8'b10000000;
        @(posedge clk);
        #1;
        if (data == expected[7])
            $display("PASS: ROM[7] = 0x%02h", data);
        else
            $display("FAIL: ROM[7] expected 0x%02h, got 0x%02h", expected[7], data);
        
        $display("\n========================================");
        $display("Test Complete!");
        $display("========================================\n");
        
        #50;
        $finish;
    end

endmodule
