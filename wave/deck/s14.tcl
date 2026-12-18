source wave/deck/common.tcl
add_sigs {clk adc_sample}
add_in tb_soc.dut.u_adc. {adc_dac adc_cmp done result}
add_in tb_soc.dut.u_timer. {cnt}
add_sigs {pwm_out}
