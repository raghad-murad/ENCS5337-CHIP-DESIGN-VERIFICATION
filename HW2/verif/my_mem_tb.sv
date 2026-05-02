module my_mem_tb;

	// Sigmals
    	logic        clk;
    	logic        write, read;
    	logic [7:0]  data_in;
    	logic [15:0] address;
    	logic [8:0]  data_out;

	// The memory model under test
    	my_mem dut (
        	.clk     (clk),
        	.write   (write),
        	.read    (read),
        	.data_in (data_in),
        	.address (address),
        	.data_out(data_out)
    	);

	// Clock generation 10ns period
    	initial clk = 0;
    	always #5 clk = ~clk;

	// Dynamic array for random addresses
    	logic [15:0] address_array[];
	// Dynamic array for random data
    	logic [7:0]  data_to_write_array[];
	// Data storage
    	logic [8:0]  data_read_expect_assoc [logic [15:0]];
	// Queue to store read results
    	logic [7:0]  data_read_queue[$];
	// Error counter for self-checking
    	int error_counter;

    	initial begin
		// Waveform setup
        	$fsdbDumpfile("waves.fsdb");
        	$fsdbDumpvars(0, my_mem_tb);
    	end

    	initial begin
		// Initialize values
        	write         = 0;
        	read          = 0;
        	data_in       = 0;
        	address       = 0;
        	error_counter = 0;

		// Initialize random data
        	address_array       = new[6];
        	data_to_write_array = new[6];

        	for (int i = 0; i < 6; i++) begin
            		address_array[i]       = $urandom;
            		data_to_write_array[i] = $urandom;
        	end

		// Write 6 values
        	for (int i = 0; i < 6; i++) begin
            		@(negedge clk);
            		write   = 1;
            		read    = 0;
            		address = address_array[i];
            		data_in = data_to_write_array[i];
            		@(posedge clk);
            		#1;
			// Save expected data with parity for checking
            		data_read_expect_assoc[address_array[i]] = {^data_to_write_array[i], data_to_write_array[i]};
            		write = 0;
        	end

        	repeat(2) @(posedge clk);

		// Read 6 values in reverse order
        	for (int i = 5; i >= 0; i--) begin
            		@(negedge clk);
            		read    = 1;
            		write   = 0;
            		address = address_array[i];
            		@(posedge clk);
            		#1;
            		read = 0;
			// Save result to queue and check for errors
            		data_read_queue.push_back(data_out[7:0]);
            		if (data_out !== data_read_expect_assoc[address_array[i]]) begin
                		$display("ERROR at addr %0h: expected 9'b%0b, got 9'b%0b",
                    			address_array[i],
                    			data_read_expect_assoc[address_array[i]],
                    			data_out);
                		error_counter++;
            		end
        	end

		// Final printouts
        	$display("\n- data_read_queue : ");
        	foreach (data_read_queue[i])
            	$display("  [%0d] = 8'h%0h", i, data_read_queue[i]);

        	$display("\n- Error Counter = %0d", error_counter);

        	repeat(2) @(posedge clk);
        	$finish;
    	end

endmodule
