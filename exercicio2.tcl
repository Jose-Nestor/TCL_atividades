if 0 {Criar um proc (”funcao”) que seja capaz de encontrar 
o numero de elementos de uma lista sem utilizar o comando llength. 
O retorno desse proc deve ser o tamanho da lista.}

set lista {m i c r o e l e t r o n i c a}


proc meu_lenght {lista} {
    set count 0
    foreach lista $lista {
        incr count
    }
    return $count
}

puts [meu_lenght $lista]




if 0 {proc meu_lenght_estranho {lista} {
    set count 0
    while {$lista ne {}} {
        incr count
        set lista [lreplace $lista end end]
    }
    return $count
}}

#puts [meu_lenght_estranho $lista]