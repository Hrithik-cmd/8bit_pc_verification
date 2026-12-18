class pc_reff;
    bit [7:0] expected_pc;
    bit initialized;
    transaction tr;
    transaction expected_tr;
    mailbox #(transaction) mon_reff;
    mailbox #(transaction) reff_scb;
    function new(
        mailbox #(transaction) mon_reff,
        mailbox #(transaction) reff_scb
    );
        this.mon_reff = mon_reff;
        this.reff_scb = reff_scb;
    endfunction
    task run();
        forever begin
            mon_reff.get(tr);
            expected_tr = new();
            if(tr.rst) begin
                expected_pc = 8'd0;
                initialized = 1'b1;
            end
            else if (!initialized) begin
                $fatal(1, "Initialization Error: Requires reset before applying transaction");
            end
            else if (tr.load) begin
                expected_pc = tr.load_data;
            end
            else if (tr.en) begin
                expected_pc = expected_pc+1'b1;
            end

            expected_tr.pc_out = expected_pc;
            reff_scb.put(expected_tr);
        end
    endtask
endclass