import shared_pkg::*;
import FIFO_transaction_pkg::*;
import FIFO_scoreboard_pkg::*;
import FIFO_coverage_pkg::*;
module FIFO_mon (
    FIFO_if.MON fifoIF
);
    
    FIFO_transaction txn;
    FIFO_scoreboard scoreBoard;
    FIFO_coverage cov;

    initial begin
        txn = new();
        scoreBoard = new();
        cov = new();
        @(posedge fifoIF.clk)
        forever begin
            @(negedge fifoIF.clk)
            txn.data_in = fifoIF.data_in;
            txn.rst_n = fifoIF.rst_n;
            txn.wr_en = fifoIF.wr_en;
            txn.rd_en = fifoIF.rd_en;
            txn.data_out = fifoIF.data_out;
            txn.wr_ack = fifoIF.wr_ack;
            txn.overflow = fifoIF.overflow;
            txn.full = fifoIF.full;
            txn.empty = fifoIF.empty;
            txn.almostfull = fifoIF.almostfull;
            txn.almostempty = fifoIF.almostempty;
            txn.underflow = fifoIF.underflow;
            fork
                begin
                    cov.sample_data(txn);
                end
                begin
                    scoreBoard.check_data(txn);
                end
            join
            if (test_finished) begin
                $display("===============================================");
                $display(" Simulation Report at time %0t", $time);
                $display("   Correct transactions : %0d", correct_count);
                $display("   Errors detected      : %0d", error_count);
                $display("===============================================");
                $stop;
            end
            -> drive;
        end
    end

endmodule