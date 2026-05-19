import shared_pkg::*;
module top;
    
    bit clk;

    initial begin
        forever begin
            #1 clk = ~clk;
        end
    end

    FIFO_if fifoIF (clk);

    FIFO #(
        .FIFO_WIDTH (FIFO_WIDTH ),
        .FIFO_DEPTH (FIFO_DEPTH )
    )
    DUT(
        .fifoIF (fifoIF )
    );
    
    FIFO_tb TEST(
        .fifoIF (fifoIF )
    );
    
    FIFO_mon MON(
        .fifoIF (fifoIF )
    );
    
    
endmodule