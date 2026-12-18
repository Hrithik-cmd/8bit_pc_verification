`timescale 1ns/1ps
import pc_pkg::*;
module testbench();
    bit clk;
    always #5 clk = ~clk;

    pc_interface intf(clk);
    mailbox #(transaction) gen_drv;
    mailbox #(transaction) mon_scb;
    mailbox #(transaction) mon_reff;
    mailbox #(transaction) reff_scb;
    generator gen;
    driver drv;
    monitor mon;
    pc_reff reff;
    scoreboard scb;

    int transaction_count = 30;
    event test_done;

    pc dut(
        .clk(intf.clk),.rst(intf.rst),.en(intf.en),.load(intf.load),
        .load_data(intf.load_data),.pc_out(intf.pc_out)
    );

    initial begin
        gen_drv = new();
        mon_scb = new();
        mon_reff = new();
        reff_scb = new();
        gen = new(gen_drv, transaction_count);
        drv = new(gen_drv, intf);
        mon = new(mon_scb, mon_reff, intf);
        reff = new(mon_reff, reff_scb);
        scb = new(mon_scb, reff_scb, transaction_count, test_done);
        
        fork
            drv.run();
            mon.run();
            reff.run();
            scb.run();
        join_none

        gen.run();
        @(test_done);
        scb.report();
        $display("======Test Completed=====");
        $finish;
    end
endmodule