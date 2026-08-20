`timescale 1ns/1ps

module smart_parking_tb;

reg clk;
reg reset;
reg car_entry;
reg car_exit;

wire [2:0] available_slots;
wire parking_full;
wire entry_grant;

// Instantiate DUT
smart_parking dut (
    .clk(clk),
    .reset(reset),
    .car_entry(car_entry),
    .car_exit(car_exit),
    .available_slots(available_slots),
    .parking_full(parking_full),
    .entry_grant(entry_grant)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin

    // Initial values
    reset = 1;
    car_entry = 0;
    car_exit = 0;

    #10;

    // Release reset
    reset = 0;

    // Car 1 enters
    car_entry = 1;
    #10;
    car_entry = 0;

    // Car 2 enters
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    // Car 3 enters
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    // Car 4 enters
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    // Car 5 enters - parking becomes full
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    // Try another car when parking is full
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    // Car exits
    #10;
    car_exit = 1;
    #10;
    car_exit = 0;

    // Another car enters
    #10;
    car_entry = 1;
    #10;
    car_entry = 0;

    #20;

    $finish;
end

// Monitor
initial begin
    $monitor("Time=%0t | Reset=%b | Entry=%b | Exit=%b | Slots=%d | Full=%b | Grant=%b",
             $time, reset, car_entry, car_exit,
             available_slots, parking_full, entry_grant);
end

endmodule
