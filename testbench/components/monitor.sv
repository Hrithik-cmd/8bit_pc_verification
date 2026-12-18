class monitor;
    transaction tr;
    mailbox #(transaction) mon_scb;
    mailbox #(transaction) mon_reff;
    virtual pc_interface.monitor vif;
    function new(
        mailbox #(transaction) mon_scb,
        mailbox #(transaction) mon_reff,
        virtual pc_interface.monitor vif
    );
        this.mon_scb = mon_scb;
        this.mon_reff = mon_reff;
        this.vif = vif;
    endfunction
    task run();
        forever begin
            tr = new();
                @(vif.mon_cb);
                tr.rst = vif.mon_cb.rst;
                tr.en = vif.mon_cb.en;
                tr.load = vif.mon_cb.load;
                tr.load_data = vif.mon_cb.load_data;
                tr.pc_out = vif.mon_cb.pc_out;

                mon_reff.put(tr);
                mon_scb.put(tr);
        end
    endtask
endclass