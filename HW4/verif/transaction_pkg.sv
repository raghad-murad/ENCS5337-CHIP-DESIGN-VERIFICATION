package transaction_pkg;

    class Transaction;

        // Class variables
        logic [15:0] address;
        logic [7:0]  data_in;
        logic [8:0]  data_out;
        logic [8:0]  expected_data;

        // Static error counter (shared across all objects)
        static int error = 0;

        // Custom constructor to assign a random value to class variables address and data_in
        function new();
            address = $urandom_range(0, 65535);
            data_in = $urandom_range(0, 255);
        endfunction

        // Print out the time and class variable data_outPrint data_out with time
        function void print_data_out();
            $display("\n- t = %0t  - data_out = 9'h%0h", $time, data_out);
        endfunction

        // A static function to print error count with time
        static function void print_error();
            $display("\n - t = %0t - Total Errors = %0d", $time, error);
        endfunction

        // Compare expected_data and data_out and increment error conter if they dont match
        function void check();
            expected_data = {^data_in, data_in};
            if (data_out !== expected_data) begin
                $display("\n- ERROR: addres = %0h | data expected = %0h | data out=%0h",
                    address, expected_data, data_out);
                error++;
            end
        endfunction

        // A deep copy function to return a new Transaction with same values
        function Transaction deep_copy();
            Transaction t = new();
            t.address       = this.address;
            t.data_in       = this.data_in;
            t.data_out      = this.data_out;
            t.expected_data = this.expected_data;
            return t;
        endfunction

    endclass

endpackage
