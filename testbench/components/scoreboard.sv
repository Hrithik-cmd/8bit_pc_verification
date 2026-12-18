class scoreboard;
    int pass_count;
    int fail_count;
    int transaction_count;
    event test_done;

    transaction tr;
    transaction expected_tr;
    mailbox #(transaction) mon_scb;
    mailbox #(transaction) reff_scb;
    function new(
        mailbox #(transaction) mon_scb,
        mailbox #(transaction) reff_scb,
        int transaction_count,
        event test_done
    );
        this.mon_scb = mon_scb;
        this.reff_scb = reff_scb;
        this.transaction_count = transaction_count;
        this.test_done = test_done;
    endfunction

    task run();
        forever begin
            mon_scb.get(tr);
            reff_scb.get(expected_tr);
            if(tr.pc_out !== expected_tr.pc_out) begin
                $display("Transaction Failed: ");
                $display("[%0t] rst=%0b | en=%0b | load=%0b | load_data=%0b | expected_pc=%0b | pc_out=%0b",
                    $time, tr.rst, tr.en, tr.load, tr.load_data, expected_tr.pc_out, tr.pc_out
                );
                fail_count++;
            end
            else begin
                $display("[%0t] rst=%0b | en=%0b | load=%0b | load_data=%0b | expected_pc=%0b | pc_out=%0b",
                    $time, tr.rst, tr.en, tr.load, tr.load_data, expected_tr.pc_out, tr.pc_out
                );
                pass_count++;
            end
            transaction_count--;
            if(transaction_count==0) begin
                -> test_done;
                break;
            end
        end
    endtask

    function void report();
        $display("\n==== SCOREBOARD REPORT====");
        $display("\nPassed Transaction: %0d", pass_count);
        $display("\nFailed Transaction: %0d", fail_count);
        $display("\nTotal Transaction: %0d", pass_count+fail_count);
        if ((fail_count+pass_count) == 0) begin
            $display("No transaction Recieved!");
        end
        else if (fail_count==0) begin
            $display("\nTest Passed");
        end
        else begin
            $display("\nTest Failed");
        end
        $display("\n============== END ==============");
    endfunction
endclass