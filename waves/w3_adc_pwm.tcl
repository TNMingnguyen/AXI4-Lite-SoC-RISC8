gtkwave::addSignalsFromList [list {tb_soc.adc_sample} {tb_soc.adc_dac[7:0]} {tb_soc.adc_cmp} {tb_soc.dut.u_adc.u_sar.done} {tb_soc.dut.u_adc.u_sar.result[7:0]} {tb_soc.pwm_out} {tb_soc.cap_in} {tb_soc.timer_irq} {tb_soc.dut.u_timer.u_timer.cnt[15:0]}]
gtkwave::highlightSignalsFromList [list {tb_soc.dut.u_timer.u_timer.cnt[15:0]}]
gtkwave::/Edit/Data_Format/Decimal
gtkwave::/Edit/Data_Format/Analog/Step
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/Insert_Analog_Height_Extension
gtkwave::/Edit/UnHighlight_All
gtkwave::setZoomRangeTimes 30000ns 34000ns
