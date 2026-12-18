class driver;
    transaction tr;
    mailbox #(transaction) gen_drv;
    virtual pc_interface.driver vif;
    function new(
        mailbox #(transaction) gen_drv,
        virtual pc_interface.driver vif
    );
        this.gen_drv = gen_drv;
        this.vif = vif;
    endfunction

    task run();
        forever begin
            gen_drv.get(tr);
        //waits for the negative edge of clock
            @(negedge vif.clk);
                vif.rst = tr.rst;
                vif.en = tr.en;
                vif.load = tr.load;
                vif.load_data = tr.load_data;
        end
    endtask
endclass