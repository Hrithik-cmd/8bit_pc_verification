class transaction;
    rand bit rst;
    rand bit en;
    rand bit load;
    rand bit [7:0] load_data;
         bit [7:0] pc_out;
    constraint reset_disable{
        rst == 1'b0;
    };
endclass