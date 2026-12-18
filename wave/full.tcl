gtkwave::addSignalsFromList {tb_soc.dut.clk tb_soc.dut.awaddr tb_soc.dut.awvalid tb_soc.dut.awready tb_soc.dut.wdata tb_soc.dut.wstrb tb_soc.dut.wvalid tb_soc.dut.wready tb_soc.dut.bvalid tb_soc.dut.bresp}
gtkwave::addSignalsFromList {tb_soc.dut.araddr tb_soc.dut.arvalid tb_soc.dut.arready tb_soc.dut.rdata tb_soc.dut.rvalid tb_soc.dut.rready}
gtkwave::addSignalsFromList {tb_soc.dut.paddr tb_soc.dut.pwrite tb_soc.dut.pwdata tb_soc.dut.psel_uart tb_soc.dut.penable tb_soc.dut.pready_uart}
gtkwave::addSignalsFromList {tb_soc.pwm_out tb_soc.cap_in tb_soc.timer_irq tb_soc.dut.u_timer.u_timer.cnt}
gtkwave::addSignalsFromList {tb_soc.adc_sample tb_soc.adc_dac tb_soc.dut.u_adc.u_sar.result}
gtkwave::addSignalsFromList {tb_soc.uart_tx tb_soc.uart_rx tb_soc.dut.u_uart.rx_buf}
gtkwave::/Edit/UnHighlight_All
gtkwave::highlightSignalsFromList {tb_soc.dut.u_timer.u_timer.cnt[15:0]}
gtkwave::/Edit/Data_Format/Decimal
gtkwave::/Edit/Data_Format/Analog/Step
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/UnHighlight_All
gtkwave::setZoomRangeTimes 25800000 41000000
