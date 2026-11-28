if 0 {Utilizando os processos de escrever e ler em arquivos, 
criar um script que escreva em um arquivo a linha contendo os nomes abaixo, 
e depois leia essa linha do arquivo e ordene de forma crescente 
adicionando cada elemento em uma nova lista. Linha que deve ser inserida 
ao arquivo:
Arquitetura FPGA ASIC Inovador Circuito Integrado VLSI Microelectronics 
CMOS System-Verilog 
}

set fp [open "input.txt" w+]
puts $fp "Arquitetura FPGA ASIC Inovador Circuito Integrado VLSI Microelectronics CMOS System-Verilog"
close $fp
set fp [open "input.txt" r]
set file_data [read $fp]
set lista $file_data
puts $lista
set lista [lsort $lista]
puts $lista
close $fp