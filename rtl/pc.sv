module pc(
    input logic clk,
    input logic rst,
    input logic en,
    input logic load,
    input logic [7:0] load_data,
    output logic [7:0] pc_out
);
always_ff @(posedge clk) begin
    if(rst) begin
        pc_out <= 8'd0;
    end
    else if (load) begin
        pc_out <= load_data;
    end
    else if(en) begin
        pc_out <= pc_out + 1'b1;
    end
end
endmodule