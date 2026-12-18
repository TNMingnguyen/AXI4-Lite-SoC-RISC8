gtkwave::addSignalsFromList {tb_soc.adc_sample tb_soc.adc_dac tb_soc.adc_cmp tb_soc.dut.u_adc.u_sar.done tb_soc.dut.u_adc.u_sar.result}
gtkwave::addSignalsFromList {tb_soc.uart_tx tb_soc.dut.u_uart.tx_busy tb_soc.uart_rx tb_soc.dut.u_uart.rx_valid tb_soc.dut.u_uart.rx_buf}
gtkwave::addSignalsFromList {tb_soc.pwm_out tb_soc.cap_in tb_soc.timer_irq tb_soc.dut.u_timer.u_timer.cnt}
gtkwave::/Edit/UnHighlight_All
gtkwave::highlightSignalsFromList {tb_soc.adc_dac[7:0]}
gtkwave::/Edit/Data_Format/Decimal
gtkwave::/Edit/UnHighlight_All
gtkwave::highlightSignalsFromList {tb_soc.dut.u_adc.u_sar.result[7:0]}
gtkwave::/Edit/Data_Format/Decimal
gtkwave::/Edit/UnHighlight_All
gtkwave::highlightSignalsFromList {tb_soc.dut.u_timer.u_timer.cnt[15:0]}
gtkwave::/Edit/Data_Format/Decimal
gtkwave::/Edit/Data_Format/Analog/Step
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/UnHighlight_All
gtkwave::setZoomRangeTimes 455000 855000
