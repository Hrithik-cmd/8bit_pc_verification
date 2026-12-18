interface pc_interface(input logic clk);
    logic rst;
    logic en;
    logic load;
    logic [7:0] load_data;
    logic [7:0] pc_out;

    modport driver (
    input clk, //reads
    output rst, en, load, load_data //drives
    );

    clocking mon_cb @(posedge clk);
        default input #0;
        input rst, en, load, load_data, pc_out;
    endclocking

    modport monitor (
        clocking mon_cb
    );
endinterface