import shared_pkg::*;
import FIFO_transaction_pkg::*;
module FIFO_tb (
    FIFO_if.TEST fifoIF
);
    FIFO_transaction tb_txn;
initial begin
    $display("start testing FIFO Module");
    $display("initial reset =================================");
    tb_txn = new();
    fifoIF.rst_n = 0;
    fifoIF.data_in = 0;
    fifoIF.wr_en = 0;
    fifoIF.rd_en = 0;
    @(posedge fifoIF.clk);
    $display("start randomized test =========================");
    repeat(10000) begin
        @(negedge fifoIF.clk);
        wait(drive);
        assert(tb_txn.randomize());
        fifoIF.rst_n = tb_txn.rst_n;
        fifoIF.data_in = tb_txn.data_in;
        fifoIF.wr_en = tb_txn.wr_en;
        fifoIF.rd_en = tb_txn.rd_en;        
    end
    test_finished = 1;
end

endmodule