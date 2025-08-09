/*------------------- RAM -------------------*/
module spr_sync(din,clk,rst_n,rx_valid,dout,tx_valid);
//parameter
parameter MEM_DEPTH = 256 , ADDR_SIZE = 8 ;
// input 
input clk,rst_n,rx_valid;
input [9:0] din ;
//output 
output reg[7:0] dout ;
output reg tx_valid ;
//wire address
reg [ADDR_SIZE-1:0] address ;
// memory array 
reg [7:0] mem [MEM_DEPTH-1:0] ; 
//behavioral modeling
always @(posedge clk) begin
    if(~rst_n) begin
        dout<=0;
        address<=0;
        tx_valid<=0;
    end    
    else begin 
        if(rx_valid)begin
            //write
            if(~din[9])begin
                if(~din[8])begin
                    address <=din[7:0];
                    tx_valid<=0;
                end
                else begin
                    mem[address]<=din[7:0];
                    tx_valid<=0;
                end
            end
            //read
            else begin
                if(~din[8])begin
                   address <=din[7:0];
                    tx_valid<=0;
                end
                else begin
                    dout<=mem[address];
                    tx_valid <= 1;
                end     
            end
        end
    end    
end
endmodule
/*------------------ SPI SLAVE----------------------*/

module SPI(clk,rst_n,ss_n,MOSI,tx_data,tx_valid,rx_data,rx_valid,MISO);

//parameter
parameter IDEL =3'b000 , CHK_CMD = 3'b001 , WRITE = 3'b010, READ_ADD=3'b011,READ_DATA=3'b100;
//input 
input clk ,rst_n,ss_n,tx_valid,MOSI;
input [7:0] tx_data;
//output 
output reg  [9:0] rx_data;
output reg rx_valid,MISO;
// curent state (cs)and next stat (ns)
(*fsm_encoding = "gray" *)
 reg [2:0] cs,ns ;
//wire 
reg control_read_add;
reg [3:0]count;
//state memory 
always @(posedge clk ) begin
    if(~rst_n) begin
        cs<=IDEL;
    end    
    else
        cs<=ns ;
end
//next state
always @(*) begin
    ns= cs;
    case (cs)
        IDEL:
            begin
                if(~ss_n)
                    ns = CHK_CMD ;
                else
                    ns = IDEL ;
            end    
        CHK_CMD :
            begin
                if(ss_n)
                    ns = IDEL;   
                else if(~ss_n && ~MOSI)
                    ns = WRITE ;
                else begin
                    if(~ss_n && MOSI)begin
                        if(~control_read_add)
                            ns = READ_ADD ;
                        else
                            ns = READ_DATA ;
                    end
                end
            end       
        WRITE :
            begin    
                if(~ss_n)
                    ns = WRITE ;
                else
                    ns = IDEL ;
            end
        READ_ADD :
            begin
                if(~ss_n) 
                    ns = READ_ADD ;
                else
                    ns = IDEL ; 
            end
        READ_DATA :
            begin
                if(~ss_n)
                    ns = READ_DATA ;
                else
                    ns = IDEL;
            end
               
            default: ns=IDEL;
    endcase
    
end
//output logic.
always @(posedge clk) begin
    if(~rst_n) begin
        control_read_add<=0;
        count<=0;
        rx_data<=0;
        rx_valid<=0;
        MISO<=0;
    end
    else begin
        case (cs)
            IDEL:
                begin
                    rx_valid<=0;
                end
            CHK_CMD: 
                begin
                    rx_valid <=0 ;
                    count <= 0 ;
                end
            WRITE :
                begin
                    if(count <= 9 ) begin
                        rx_valid <=0;
                        rx_data <={rx_data[8:0],MOSI};
                        count<=count+1;
                    end
                    else
                        rx_valid <=1;
                end            
            READ_ADD:
                begin
                    if(count <= 9)begin
                        rx_valid<=0;
                        rx_data={rx_data[8:0],MOSI};
                        count<=count+1;
                         
                    end
                    else begin
                        rx_valid<=1;
                        control_read_add <=1;
                    end
                end
            READ_DATA :
                begin
                    if(tx_valid)begin
                        if(count<=7) begin
                            MISO <= tx_data[7-count];
                            count<=count+1;
                        end
                        else
                            control_read_add <=1;
                    end
                    else begin
                        if(count<=9) begin
                            rx_valid<=0;
                            rx_data ={rx_data[8:0],MOSI};
                            count <=count+1;
                            
                       end
                        else begin
                            rx_valid<= 1 ;
                        end
                    end
                end
            default:ns <= IDEL;
        endcase
    end
end
endmodule
/*-----------------------SPI_Wrapper--------------------*/
module SPI_Wrapper(MOSI_wrapper,SS_n_wrapper,clk_wrapper,rst_n_wrapper,MISO_wrapper);
// input
input MOSI_wrapper,SS_n_wrapper,clk_wrapper,rst_n_wrapper ;
// output
output MISO_wrapper;
(*fsm_encoding="gray"*)
//wire
wire [9:0] rx_data_wrapper ;
wire rx_valid_wrapper,tx_valid_wrapper;
wire [7:0]tx_data_wrapper ;
//instantiation module
SPI spi_slave(.clk(clk_wrapper),.rst_n(rst_n_wrapper),.ss_n(SS_n_wrapper),
                .MOSI(MOSI_wrapper),.MISO(MISO_wrapper),.rx_data(rx_data_wrapper),
                .rx_valid(rx_valid_wrapper),.tx_data(tx_data_wrapper),.tx_valid(tx_valid_wrapper));
spr_sync RAM(.clk(clk_wrapper),.rst_n(rst_n_wrapper),.din(rx_data_wrapper),.rx_valid(rx_valid_wrapper),.dout(tx_data_wrapper),.tx_valid(tx_valid_wrapper));
endmodule

