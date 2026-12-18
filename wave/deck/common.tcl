proc add_sigs {names} {
  set n_facs [gtkwave::getNumFacs]
  array unset found
  for {set i 0} {$i < $n_facs} {incr i} {
    set f [gtkwave::getFacName $i]
    set p $f
    regsub {\[[0-9:]+\]$} $p "" p
    foreach pre {tb_soc.dut. tb_soc.} {
      foreach n $names {
        if {$p eq "$pre$n" && ![info exists found($n)]} {set found($n) $f}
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
proc add_in {prefix names} {
  set n_facs [gtkwave::getNumFacs]
  foreach n $names {
    set best ""
    for {set i 0} {$i < $n_facs} {incr i} {
      set f [gtkwave::getFacName $i]
      if {![string match "$prefix*" $f]} continue
      set p $f
      regsub {\[[0-9:]+\]$} $p "" p
      if {[lindex [split $p .] end] eq $n} {
        if {$best eq "" || [string length $f] < [string length $best]} {set best $f}
      }
    }
    if {$best ne ""} {
      gtkwave::addSignalsFromList [list $best]
    } else {
      puts "missing signal: $n"
    }
  }
}
