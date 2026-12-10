// z^2 = |z| * |z|: tira o sinal, duplica a fita e roda a multiplicacao da M1
block modulo modulo
block copiar copiar
block preparar preparar
block pular_x pular_x
block somar_n somar_n
block limpar_args limpar_args
state fim
start modulo
final fim
pos modulo 100 150
pos copiar 280 150
pos preparar 460 150
pos pular_x 640 150
pos somar_n 640 330
pos limpar_args 840 150
pos fim 1020 150
modulo ~ ~ S copiar
copiar ~ ~ S preparar
preparar ~ ~ S pular_x
pular_x 1 X S somar_n
somar_n ~ ~ S pular_x
pular_x # # S limpar_args
limpar_args ~ ~ S fim
