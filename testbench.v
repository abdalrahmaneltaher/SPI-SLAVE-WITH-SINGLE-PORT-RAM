module SPI_Wrapper_tb();
reg MOSI_wrapper_tb,SS_n_wrapper_tb,clk_wrapper_tb,rst_n_wrapper_tb ;
wire MISO_wrapper_tb;
SPI_Wrapper dut(MOSI_wrapper_tb,SS_n_wrapper_tb,clk_wrapper_tb,rst_n_wrapper_tb,MISO_wrapper_tb);
initial begin
    clk_wrapper_tb = 0;
    forever 
    #1 clk_wrapper_tb=~clk_wrapper_tb;
end
initial begin
    $readmemh("mem.dat",dut.RAM.mem);
    //rst IDEL
    rst_n_wrapper_tb = 0 ;SS_n_wrapper_tb = 1;MOSI_wrapper_tb = 0;
    @(negedge clk_wrapper_tb );
    //CHK_CMD
    rst_n_wrapper_tb = 1; SS_n_wrapper_tb =0;
    @(negedge clk_wrapper_tb);
    //WRITE address
    MOSI_wrapper_tb =0;SS_n_wrapper_tb =0;
    @(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 0;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 0;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    //IDEL
    SS_n_wrapper_tb=1;@(negedge clk_wrapper_tb);
    //CHK_CMD 
    SS_n_wrapper_tb =0;@(negedge clk_wrapper_tb);
    //WRITE data
    MOSI_wrapper_tb =0;SS_n_wrapper_tb =0;
    @(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 0;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    //IDEL
    SS_n_wrapper_tb=1;@(negedge clk_wrapper_tb);
    //CHK_CMD 
    SS_n_wrapper_tb =0;@(negedge clk_wrapper_tb);
    //READ address
    MOSI_wrapper_tb =1;SS_n_wrapper_tb =0;
    @(negedge clk_wrapper_tb);    
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 0;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    //IDEL
    SS_n_wrapper_tb=1;@(negedge clk_wrapper_tb);
    //CHK_CMD 
    SS_n_wrapper_tb =0;@(negedge clk_wrapper_tb);
    //READ data.
    MOSI_wrapper_tb =1;SS_n_wrapper_tb =0;
    @(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    MOSI_wrapper_tb = 1;@(negedge clk_wrapper_tb);
    //IDEL 
    SS_n_wrapper_tb=1;@(negedge clk_wrapper_tb);
    //CHK_CMD
    SS_n_wrapper_tb =0;@(negedge clk_wrapper_tb);    
    repeat(10)
    @(negedge clk_wrapper_tb);
    $stop;
end
endmodule
