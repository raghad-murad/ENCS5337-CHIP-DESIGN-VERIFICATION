module my_mem (mem_if.DUT mem_bus);

    // Associative array contains 8-bit data + 1-bit parity
    logic [8:0] mem_array [int];

    always @(posedge mem_bus.clk) begin
	// If Write, then store data with calculated parity bit
        if (mem_bus.write)
            mem_array[mem_bus.address] = {^mem_bus.data_in, mem_bus.data_in};
	// If Read, then retrieve data from associative array
        else if (mem_bus.read)
            mem_bus.data_out = mem_array[mem_bus.address];
    end

endmodule
