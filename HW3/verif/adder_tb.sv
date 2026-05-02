module adder_tb;

    // data width
    localparam WIDTH = 8;
    // pipeline stages
    localparam PIPE_DELAY = 5;  

    logic clk;
    logic reset;
    // DUT inputs
    logic [WIDTH-1:0] in1, in2;
    // DUT output
    logic [WIDTH:0] sum;

    // Queues :

    // first input queue
    logic [WIDTH-1:0] in_q1[$];
    // second input queue
    logic [WIDTH-1:0] in_q2[$];
    // expected results queue
    logic [WIDTH:0] expected_q[$];
     // DUT outputs queue
    logic [WIDTH:0] out_q[$];

    // DUT instantiation 
    adder #(.WIDTH(WIDTH)) dut (
        .clk   (clk),
        .reset (reset),
        .in1   (in1),
        .in2   (in2),
        .sum   (sum)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Waveform Dump
    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, adder_tb);
    end

    // Main Initial Block
    initial begin

        // Reset handling: start with reset = 1 then after delay change to 0
        reset = 1;
        in1   = 0;
        in2   = 0;
        repeat(3) @(posedge clk);
        @(posedge clk);
        reset = 0;

        // Fill the 2 input queues with 100 random values
        for (int i = 0; i < 100; i++) begin

            // random value
            logic [WIDTH-1:0] val1, val2;
            val1 = $urandom_range(0, 255);
            val2 = $urandom_range(0, 255);

            // store input 1 in in_q1
            in_q1.push_back(val1);
            // store input 2 in in_q2
            in_q2.push_back(val2);

            // Calculate the expected sum and store it in expected_q
            expected_q.push_back(val1 + val2);
        end

        fork
            // call driver task
            driver();
            // call monitor task
            monitor();
            // call checker task
            checker();
        join

    end

    // Driver Task: drives input pairs from queues into the DUT once per clock cycle
    task driver();
        logic [WIDTH-1:0] d1, d2;
        // Loop for all input data
        while (in_q1.size() > 0) begin
            // One input pair is applied per clock cycle
            @(posedge clk);

            // Pop one pair of inputs from the queues
            d1  = in_q1.pop_front();
            d2  = in_q2.pop_front();

            // Apply inputs to DUT
            in1 <= d1;
            in2 <= d2;
        end
    endtask

    // Monitor Task: captures DUT outputs after pipeline delay and stores them in a queue
    task monitor();

        // Wait until reset is deasserted (DUT is ready)
        wait(reset == 0);

        // Wait for pipeline delay
        repeat(PIPE_DELAY + 1) @(posedge clk);

        // Collect exactly 100 valid outputs from DUT
        repeat(100) begin
            
            @(posedge clk);
            // Capture DUT output and store in output queue out_q
            out_q.push_back(sum);
        end
    endtask

    // Checker Task: compares DUT outputs against expected results and reports pass/fail
    task checker();
        logic [WIDTH:0] exp_val, out_val;
        int error_count;
        error_count = 0;

        // Wait until all outputs are collected by monitor
        wait(out_q.size() >= 100);

        // Compare expected results with actual DUT outputs
        repeat(100) begin

            // Get expected sum value
            exp_val = expected_q.pop_front();

            // Get DUT output
            out_val = out_q.pop_front();

            // Compare values
            if (exp_val !== out_val) begin
                $display("ERROR: expected 9'h%0h, got 9'h%0h",
                         exp_val, out_val);
                error_count++;
            end
        end

        if (error_count == 0)
            $display("\n\n- TEST PASSED - No Errors");
        else
            $display("\n\n- TEST FAILED - %0d Errors", error_count);

        $finish;
    endtask

endmodule

