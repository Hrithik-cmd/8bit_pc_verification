class generator;
    transaction tr;
    mailbox #(transaction) gen_drv;
    int transaction_count;

    function new(
        mailbox #(transaction) gen_drv,
        int transaction_count
    );
        this.gen_drv = gen_drv;
        this.transaction_count = transaction_count;
    endfunction
    task run();
        for(int i=0; i<transaction_count; i++) begin
            tr = new();
            if(i==0) begin
                tr.rst = 1'b1;
                tr.en = 1'b0;
                tr.load = 1'b0;
                tr.load_data = 8'd0;
            end
            else if (i==10 || i==20) begin
                tr.rst = 1'b1;
                tr.en = 1'b1;
                tr.load = 1'b1;
                tr.load_data = 8'd102;
            end
            else begin
                if(!tr.randomize()) begin
                    $fatal(1, "Randomization failed");
                end
            end
            gen_drv.put(tr);
        end
    endtask
endclass