`include "transaction_pkg.sv"

program automatic test (mem_if.TEST mem_bus);

    import transaction_pkg::*;

    // Queue from generator to driver
    Transaction drive_q[$];
    // Queue from monitor to checker
    Transaction monitor_q[$];

    // Creates N transactions with random values and pushes them into drive_q
    task generate_transactions(int n);
        Transaction t;
        repeat (n) begin
            t = new();
            drive_q.push_back(t);
            $display("\n- @%0t: generated data | address = %0h | data_in = %0h", $time, t.address, t.data_in);
        end
    endtask

    // Pops transactions from drive_q, performs write then read for each, and pushes a copy into monitor_q
    task drive_transactions();
        Transaction t, t_copy;
        while (drive_q.size() > 0) begin
            t = drive_q.pop_front();

            // Write
            @mem_bus.cb;
            mem_bus.cb.write   <= 1;
            mem_bus.cb.read    <= 0;
            mem_bus.cb.address <= t.address;
            mem_bus.cb.data_in <= t.data_in;
            @mem_bus.cb;
            mem_bus.cb.write <= 0;

            t.expected_data = {^t.data_in, t.data_in};

            // Read
            @mem_bus.cb;
            mem_bus.cb.read    <= 1;
            mem_bus.cb.write   <= 0;
            mem_bus.cb.address <= t.address;
            @mem_bus.cb;
            mem_bus.cb.read <= 0;

	    @mem_bus.cb;
	    t.data_out = mem_bus.cb.data_out;
	    
	    t.print_data_out();

            monitor_q.push_back(t);

            $display("\n- @%0t: drive data | address = %0h | data_in = %0h | expected_data = %0h",
                     $time, t.address, t.data_in, t.expected_data);
        end
    endtask

    // Pops each transaction from monitor_q and compares data_out with expected_data
    task check_results();
        Transaction t;
        while (monitor_q.size() > 0) begin
            t = monitor_q.pop_front();
            t.check();
        end
    endtask

    initial begin
	$fsdbDumpfile("waves.fsdb");
	$fsdbDumpvars(0, top);

        mem_bus.cb.write   <= 0;
        mem_bus.cb.read    <= 0;
        mem_bus.cb.data_in <= 0;
        mem_bus.cb.address <= 0;

        repeat(2) @mem_bus.cb;

        generate_transactions(5);
        drive_transactions();
        check_results();

        repeat(2) @mem_bus.cb;
        Transaction::print_error();
        $display("\n- @%0t: Simulation Complete ...\n\n", $time);
    end

endprogram
