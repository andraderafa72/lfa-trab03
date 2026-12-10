// (p1/q1)*(p2/q2) = (p1*p2)/(q1*q2), sem reduzir. zero sai com sinal +
block extrair extrair
block preparar preparar
block pular_x pular_x
block somar_n somar_n
block limpar_args limpar_args
block guardar guardar
block preparar2 preparar
block pular_x2 pular_x
block somar_n2 somar_n
block limpar2 limpar_args
block formatar formatar
state fim
start extrair
final fim
pos extrair 60 220
pos preparar 250 80
pos pular_x 430 80
pos somar_n 430 280
pos limpar_args 640 80
pos guardar 860 220
pos preparar2 1100 80
pos pular_x2 1300 80
pos somar_n2 1300 280
pos limpar2 1520 80
pos formatar 1740 220
pos fim 1960 220
extrair ~ ~ S preparar
preparar ~ ~ S pular_x
pular_x 1 X S somar_n
somar_n ~ ~ S pular_x
pular_x # # S limpar_args
limpar_args ~ ~ S guardar
guardar ~ ~ S preparar2
preparar2 ~ ~ S pular_x2
pular_x2 1 X S somar_n2
somar_n2 ~ ~ S pular_x2
pular_x2 # # S limpar2
limpar2 ~ ~ S formatar
formatar ~ ~ S fim
