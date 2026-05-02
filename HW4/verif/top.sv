`include "mem_if.sv"
`include "my_mem.sv"
`include "test_program.sv"

module top;

    // 10MHz clock means period = 100ns, toggle every 50ns
    logic clk;
    initial clk = 0;
    always #50 clk = ~clk;

    // Interface instance with clock connected
    mem_if mem_bus (.clk(clk));

    // Initialize signals to avoid undefined state at t=0
    initial begin
	mem_bus.write = 0;
	mem_bus.read = 0;
	mem_bus.data_in = 0;
	mem_bus.address = 0;
    end

    // DUT connects through the DUT modport
    my_mem dut (.mem_bus(mem_bus.DUT));

    // Program connects through the TEST modport
    test t1 (.mem_bus(mem_bus.TEST));

endmodule
