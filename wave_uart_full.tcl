set want {}
lappend want tb_soc.clk tb_soc.uart_tx tb_soc.uart_rx
foreach s {paddr[31:0] pwrite psel_uart penable pwdata[31:0] prdata_uart[31:0] pready_uart} { lappend want tb_soc.dut.$s }
set n [gtkwave::getNumFacs]
for {set i 0} {$i < $n} {incr i} {
  set f [gtkwave::getFacName $i]
  if {[regexp -nocase {^tb_soc\.dut\.u_uart[^.]*\.} $f]} { lappend want $f }
}
gtkwave::addSignalsFromList $want
gtkwave::setZoomRangeTimes 31400ns 34000ns
