module sclk_gen_tb;
    wire active_edge;
    wire sclk;
    reg sys_clk, arst_n, clk_en, cpha, cpol, config_en;

    sclk_gen #(.sys_freq(100), .sclk_freq(10)) sclk_generator (.sys_clk(sys_clk), .arst_n(arst_n), 
    .clk_en(clk_en), .config_en(config_en), .cpha(cpha), .cpol(cpol), .active_edge(active_edge), .sclk(sclk));

    always #5 sys_clk = ~sys_clk;
    integer i;
    initial begin
        sys_clk = 0;
        arst_n = 0;
        clk_en = 0;
        config_en = 0;
        cpol = 0;
        cpha = 0;
        #20;
        for(i = 0; i < 4; i = i + 1) begin
            sys_clk = 0;
            arst_n = 0;
            clk_en = 0;
            config_en = 0;
            #20;
            arst_n = 1;
            #20;
            config_en = 1;
            {cpol, cpha} <= i;
            #40;
            config_en = 0;
            clk_en = 1;
            #1000;
        end
        $finish;
    end

    initial begin
`ifdef VCD_FILE
        $dumpfile(`VCD_FILE);
`else
        $dumpfile("build/sclk_tb.vcd");
`endif
        $dumpvars(0, sclk_gen_tb);
    end
    
endmodule