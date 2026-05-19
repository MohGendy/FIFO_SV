vlib work
vlog FIFO.sv +cover -covercells +define+SIM
vlog shared_pkg.sv FIFO_if.sv FIFO_transaction.sv FIFO_coverage.sv FIFO_scoreboard.sv FIFO_tb.sv FIFO_monitor.sv top.sv
vsim -voptargs=+acc work.top -cover -l sim.log
run 0
add wave -divider "DUT"
add wave /top/DUT/fifoIF/*
add wave /top/DUT/*
add wave -divider "Assertions"
add wave -group "Assertions" /top/DUT/assert_data_out /top/DUT/assert_wr_ack /top/DUT/assert_overflow /top/DUT/assert_full /top/DUT/assert_empty /top/DUT/assert_almostfull /top/DUT/assert_almostempty /top/DUT/assert_underflow /top/DUT/assert_wr_ptr /top/DUT/assert_rd_ptr /top/DUT/assert_count /top/DUT/assert__ack_Assert /top/DUT/assert__overFLow_Assert /top/DUT/assert__underFLow_Assert /top/DUT/assert__empty_Assert /top/DUT/assert__full_Assert /top/DUT/assert__almostempty_Assert /top/DUT/assert__almostfull_Assert /top/DUT/assert__wr_ptr_Assert /top/DUT/assert__rd_ptr_Assert /top/DUT/assert__wr_ptr_th_Assert /top/DUT/assert__rd_ptr_th_Assert
add wave -divider "Cover Assertions"
add wave -group "Cover Assertions" /top/DUT/cover__ack_Assert /top/DUT/cover__overFLow_Assert /top/DUT/cover__underFLow_Assert /top/DUT/cover__empty_Assert /top/DUT/cover__full_Assert /top/DUT/cover__almostempty_Assert /top/DUT/cover__almostfull_Assert /top/DUT/cover__wr_ptr_Assert /top/DUT/cover__rd_ptr_Assert /top/DUT/cover__wr_ptr_th_Assert /top/DUT/cover__rd_ptr_th_Assert
coverage save -du FIFO FIFO.ucdb -onexit
run -all

quit -sim
vcover report FIFO.ucdb -details -annotate -all -output FIFO.txt