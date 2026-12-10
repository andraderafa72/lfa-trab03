// produto de cada tupla, somados. as tuplas se separam por ##
block seguir seguir
block estacionar estacionar
block prep preparar_mult
block preparar preparar
block pular_x pular_x
block somar_n somar_n
block limpar limpar_args
block fmt formatar_int
block repor repor
block somar somar
state fim
start seguir
final fim
pos seguir 80 220
pos estacionar 80 400
pos prep 300 80
pos preparar 520 80
pos pular_x 740 80
pos somar_n 740 280
pos limpar 960 80
pos fmt 1180 80
pos repor 1400 220
pos somar 300 400
pos fim 520 400
seguir + + S prep
seguir - - S prep
seguir # # S estacionar
seguir _ _ S somar
estacionar ~ ~ S seguir
prep + + S seguir
prep 1 1 S preparar
preparar ~ ~ S pular_x
pular_x 1 X S somar_n
somar_n ~ ~ S pular_x
pular_x # # S limpar
limpar ~ ~ S fmt
fmt ~ ~ S repor
repor ~ ~ S seguir
somar ~ ~ S fim
