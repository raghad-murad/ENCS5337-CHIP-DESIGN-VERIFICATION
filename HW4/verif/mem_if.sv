interface mem_if (input logic clk);

    // Signals
    logic        write;
    logic        read;
    logic [7:0]  data_in;
    logic [15:0] address;
    logic [8:0]  data_out;

    // Testbench drives and observes signals through this clocking block only
    clocking cb @(posedge clk);
        output write; 
        output read; 
        output data_in;
        output address;
        input  data_out;
    endclocking

    // DUT connects to plain signals without the clocking block
    modport DUT (
        input clk,
        input write,
        input read,
        input data_in,
        input address,
        output data_out
    );

     // Testbench connects through the clocking block only
    modport TEST (clocking cb);

    // Checker to prevent read and write from being active at the same time
    always @(posedge clk) begin
        rd_wr_check: assert (!(read && write))
            else $display("\n- @%0t: CHECKER ERROR - read and write was active at the same time", $time);
    end

endinterface
