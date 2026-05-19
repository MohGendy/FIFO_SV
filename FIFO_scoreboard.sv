package FIFO_scoreboard_pkg;
    import shared_pkg::*;
    import FIFO_transaction_pkg::*;
    class FIFO_scoreboard;

            logic [FIFO_WIDTH-1:0] data_out_ref;
            logic wr_ack_ref, overflow_ref;
            logic full_ref, empty_ref, almostfull_ref, almostempty_ref, underflow_ref;

            logic [FIFO_WIDTH-1:0] ref_FIFO [$];

            function void check_data(FIFO_transaction F_txn);
                reference_model(F_txn);
                if(
                    data_out_ref == F_txn.data_out 
                    && wr_ack_ref == F_txn.wr_ack 
                    && overflow_ref == F_txn.overflow 
                    && full_ref == F_txn.full 
                    && empty_ref == F_txn.empty 
                    && almostfull_ref == F_txn.almostfull 
                    && almostempty_ref == F_txn.almostempty 
                    && underflow_ref == F_txn.underflow 
                ) 
                    correct_count++;
                else begin
                    error_count++;
                    $display("@%0t invalid output:",$time);
                    $display("  inputs: data_in=%0h WE=%0b RE=%0b rst=%0b",
                            F_txn.data_in, F_txn.wr_en, F_txn.rd_en, F_txn.rst_n);
                    $display("  REF: data_out=%0h full=%0b empty=%0b almostfull=%0b almostempty=%0b overflow=%0b underflow=%0b wr_ack=%0b",
                            data_out_ref, full_ref, empty_ref, almostfull_ref, almostempty_ref,
                            overflow_ref, underflow_ref, wr_ack_ref);
                    $display("  TXN: data_out=%0h full=%0b empty=%0b almostfull=%0b almostempty=%0b overflow=%0b underflow=%0b wr_ack=%0b",
                            F_txn.data_out, F_txn.full, F_txn.empty, F_txn.almostfull, F_txn.almostempty,
                            F_txn.overflow, F_txn.underflow, F_txn.wr_ack);
                    $display("------------------------------------------------------------");
                end

                
            endfunction
            
            function void reference_model(FIFO_transaction F_txn);
                if(!F_txn.rst_n) begin
                    ref_FIFO.delete();
                    data_out_ref = 0;
                    wr_ack_ref = 0;
                    overflow_ref = 0;
                    full_ref = 0;
                    empty_ref = 1;
                    almostfull_ref = 0;
                    almostempty_ref = 0;
                    underflow_ref = 0;
                end else begin
                    // ? seq flags
                    overflow_ref = F_txn.wr_en && (ref_FIFO.size() == FIFO_DEPTH);
                    underflow_ref = F_txn.rd_en && (ref_FIFO.size() == 0);
                    
                    if(F_txn.wr_en && !full_ref) begin
                        ref_FIFO.push_back(F_txn.data_in);
                        wr_ack_ref = 1;
                    end else wr_ack_ref = 0;
                    if(F_txn.rd_en && !empty_ref) begin
                        data_out_ref = ref_FIFO.pop_front();
                    end
                    
                    // ? comp flags
                    full_ref = (ref_FIFO.size() == FIFO_DEPTH);
                    almostfull_ref = (ref_FIFO.size() == FIFO_DEPTH-1);
                    empty_ref = (ref_FIFO.size() == 0);
                    almostempty_ref = (ref_FIFO.size() == 1);
                end
                
            endfunction

    endclass
endpackage