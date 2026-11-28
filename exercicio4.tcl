# input clk, m, rst;
# output [15:0] count;

#!/usr/bin/tclsh

set arquivo [open "contador_netlist.v" r]

set inputs {}
set outputs {}

while {[gets $arquivo linha] >= 0} {

    set linha [string trim $linha]

    if {[string match "input *" $linha]} {
        
        # Adicionar na lista inputs

    } elseif {[string match "output *" $linha]} {

        # Extrair nome
        # Adicionar na lista outputs

    }
}

close $arquivo

# Imprimir lista de entradas

# Imprimir lista de saidas

# Imprimir quantidade de entradas

# Imprimir quantidade de saidas

# Imprimir quantidade total