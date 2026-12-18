module sclk_gen #(
    parameter sys_freq = 100, 
    parameter sclk_freq = 10
) (
    input wire sys_clk,
    input wire arst_n,
    input wire clk_en,
    input wire config_en,
    input wire cpha,
    input wire cpol,
    output reg active_edge,
    output reg sclk
);

// clock divider
localparam  clk_div = sys_freq / (sclk_freq*2);
reg [$clog2(clk_div)-1:0] count;
reg active_edge_next;

always@(posedge sys_clk or negedge arst_n) begin
    if(!arst_n)begin
        count <= 0;
        sclk <= 0;
        active_edge <= 0;
    end else if(config_en) begin
        sclk <= cpol;
        active_edge_next <= ~cpha;
        count <= 0;
        active_edge <= 0;
    end else if(clk_en) begin
        if(count == clk_div-1) begin
            sclk <= ~sclk;
            count <= 0;
            active_edge <= active_edge_next;
            active_edge_next <= ~active_edge_next;
        end else begin
            count <= count + 1'b1;
            sclk <= sclk;
            active_edge <= 1'b0;
        end
    end else begin
        sclk <= cpol;
        active_edge <= 0;
    end
end
endmodule