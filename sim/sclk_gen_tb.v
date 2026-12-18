module sclk_gen_tb;
    wire active_edge;
    wire sclk;
    reg sys_clk, arst_n, clk_en, cpha, cpol;

    slk_gen #(.sys_freq(100), .sclk_freq(10)) sclk_generator (.sys_clk(sys_clk), .arst_n(arst_n), 
    .clk_en(clk_en), .cpha(cpha), .cpol(cpol), .active_edge(active_edge), .sclk(sclk));

    always #5 sys_clk = ~sys_clk;
    integer i;
    initial begin
        for(i = 0; i < 4; i = i + 1) begin
            {cpol, cpha} <= i;
            sys_clk = 0;
            arst_n = 0;
            clk_en = 0;
            #20;
            arst_n = 1;
            #40;
            clk_en = 1;
            #1000;
        end
        $finish;
    end

    initial begin
        $dumpfile("sim/sclk_tb.vcd");
        $dumpvars(0);
    end
    
endmodule