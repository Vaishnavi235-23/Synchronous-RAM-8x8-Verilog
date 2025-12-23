// Code your design here
// ---------------------------
// Simple Synchronous RAM (8x8)
// ---------------------------
module simple_ram (
    input wire clk,
    input wire we,                 // write enable
    input wire [2:0] addr,         // 3-bit address (0–7)
    input wire [7:0] data_in,      // data to write
    output reg [7:0] data_out      // data read
);

    reg [7:0] ram [7:0];           // 8x8 RAM

    always @(posedge clk) begin
        if (we)
            ram[addr] <= data_in;  // Write on posedge
        data_out <= ram[addr];     // Read on posedge
    end

endmodule
