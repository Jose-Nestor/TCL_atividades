#!/usr/bin/tclsh

set arquivo [open "contador_netlist.v" r]

set inputs {}
set outputs {}

while {[gets $arquivo linha] >= 0} {

    set linha [string trim $linha]

    if {[regexp {^input\s+(.+);} $linha _ pinos]} {

        foreach pino [split $pinos ","] {
            lappend inputs [string trim $pino]
        }

    } elseif {[regexp {^output\s+\[(\d+):(\d+)\]\s+(\w+);} $linha _ msb lsb nome]} {

        for {set i $lsb} {$i <= $msb} {incr i} {
            lappend outputs [format {%s[%d]} $nome $i]
        }

    } elseif {[regexp {^output\s+(.+);} $linha _ pinos]} {

        foreach pino [split $pinos ","] {
            lappend outputs [string trim $pino]
        }
    }
}

close $arquivo

set total_inputs [llength $inputs]
set total_outputs [llength $outputs]
set total [expr {$total_inputs + $total_outputs}]

puts "Entradas: $inputs"
puts "Saidas: $outputs"

puts "Quantidade de entradas: $total_inputs"
puts "Quantidade de saidas: $total_outputs"
puts "Quantidade total: $total"