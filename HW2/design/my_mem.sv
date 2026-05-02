module my_mem(
	input  var logic        clk,
	input  var logic        write,
	input  var logic        read,
	input  var logic [7:0]  data_in,
	input  var logic [15:0] address,
	output logic     [8:0]  data_out
);

	// 9-bit associative array (8-bit data + 1-bit parity)
	logic [8:0] mem_array [logic [15:0]];

	always @(posedge clk) begin

        	if (write)
			// Calculate even parity and place it in the 9th bit
            		mem_array[address] = {^data_in, data_in};

        	else if (read)
			// Read 9-bit data from the memory
            		data_out = mem_array[address];
    	end

endmodule
