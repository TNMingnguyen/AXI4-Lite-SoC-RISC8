proc add_sigs {names} {
  set n_facs [gtkwave::getNumFacs]
  array unset found
  for {set i 0} {$i < $n_facs} {incr i} {
    set f [gtkwave::getFacName $i]
    set p [string trim $f]
    regsub {\[[0-9:]+\]$} $p "" p
    foreach pre {tb_soc.dut. tb_soc.} {
      foreach n $names {
        if {$p eq "$pre$n" && ![info exists found($n)]} {
          set found($n) $f
        }
      }
    }
  }
  foreach n $names {
    if {[info exists found($n)]} {
      gtkwave::addSignalsFromList [list $found($n)]
    } else {
      puts "missing signal: $n"
    }
  }
}
