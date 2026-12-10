// soma de uma tupla de racionais, dobrando pela esquerda
block conta conta
block isolar isolar
block decompor decompor
block preparar preparar
block pular_x pular_x
block somar_n somar_n
block limpar limpar_args
block est estacionar
block preparar2 preparar
block pular_x2 pular_x
block somar_n2 somar_n
block limpar2 limpar_args
block est2 estacionar
block preparar3 preparar
block pular_x3 pular_x
block somar_n3 somar_n
block limpar3 limpar_args
block aparar aparar
block somar somar
block repor repor
state fim
start conta
final fim
pos conta 60 80
pos fim 280 80
pos isolar 60 280
pos decompor 280 280
pos preparar 500 80
pos pular_x 720 80
pos somar_n 720 280
pos limpar 940 80
pos est 1160 80
pos preparar2 1380 80
pos pular_x2 1600 80
pos somar_n2 1600 280
pos limpar2 1820 80
pos est2 2040 80
pos preparar3 2260 80
pos pular_x3 2480 80
pos somar_n3 2480 280
pos limpar3 2700 80
pos aparar 2700 280
pos somar 2480 460
pos repor 2260 460
conta + + S fim
conta - - S fim
conta # # S isolar
isolar ~ ~ S decompor
decompor ~ ~ S preparar
preparar ~ ~ S pular_x
pular_x 1 X S somar_n
somar_n ~ ~ S pular_x
pular_x # # S limpar
limpar ~ ~ S est
est ~ ~ S preparar2
preparar2 ~ ~ S pular_x2
pular_x2 1 X S somar_n2
somar_n2 ~ ~ S pular_x2
pular_x2 # # S limpar2
limpar2 ~ ~ S est2
est2 ~ ~ S preparar3
preparar3 ~ ~ S pular_x3
pular_x3 1 X S somar_n3
somar_n3 ~ ~ S pular_x3
pular_x3 # # S limpar3
limpar3 ~ ~ S aparar
aparar ~ ~ S somar
somar ~ ~ S repor
repor ~ ~ S conta
