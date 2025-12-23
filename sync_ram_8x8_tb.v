`timescale 1ns/1ps

module tb_simple_ram;

    reg clk;
    reg we;
    reg [2:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    simple_ram RAM1 (.clk(clk), .we(we), .addr(addr), .data_in(data_in), .data_out(data_out));

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Enable waveform dump
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_simple_ram);

        $display("----- RAM TEST STARTED -----");
        clk = 0;
        we = 0;
        addr = 0;
        data_in = 0;

        // Write 55 to address 2
        #10 we = 1; addr = 3'd2; data_in = 8'h55;
        #10 we = 0;

        // Read from address 2
        #10 addr = 3'd2;

        // Write AA to address 4
        #10 we = 1; addr = 3'd4; data_in = 8'hAA;
        #10 we = 0;

        // Read from address 4
        #10 addr = 3'd4;

        #20;
        $display("----- RAM TEST FINISHED -----");
        $finish;
    end

endmodule
