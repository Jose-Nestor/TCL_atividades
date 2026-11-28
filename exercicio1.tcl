#!usr/bin/tclsh

if 0 {"Criar uma lista de numeros aleatorios, pelo menos 10 numeros, 
e depois indexar os numeros em ordem crescente em uma nova lista. 
No final, imprimir os valores contidos na lista de numeros aleatorios e 
na lista indexada crescente."}

set num_random {}
for { set i 0} {$i < 10} {incr i} {
    set num [expr {int(rand()*1000)}]
    lappend num_random $num
    
}

set tamanho [llength $num_random]
puts $num_random

set num_random [lsort -integer $num_random]
puts $num_random

