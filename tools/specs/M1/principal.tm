// pra cada 1 de m (marcado com X na propria transicao) soma n no resultado
block preparar preparar
block pular_x pular_x
block somar_n somar_n
block limpar_args limpar_args
state fim
start preparar
final fim
pos preparar 100 150
pos pular_x 300 150
pos somar_n 300 330
pos limpar_args 520 150
pos fim 720 150
preparar ~ ~ S pular_x
pular_x 1 X S somar_n
somar_n ~ ~ S pular_x
pular_x # # S limpar_args
limpar_args ~ ~ S fim
