package shared_pkg;
    
    int error_count;
    int correct_count;
    bit test_finished;
    
    event drive;
    
    parameter FIFO_WIDTH = 16;
    parameter FIFO_DEPTH = 8;

endpackage