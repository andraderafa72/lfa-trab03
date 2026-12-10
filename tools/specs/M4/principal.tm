// conta quantas vezes da para dividir n por 2 ate sobrar 1. n = 0 nao sai de checar
block checar checar
block preparar preparar
block metade metade
block somar1 somar1
block limpar limpar
state fim
start checar
final fim
pos checar 80 180
pos preparar 250 180
pos metade 450 80
pos somar1 450 300
pos limpar 680 180
pos fim 900 180
checar ~ ~ S preparar
preparar ~ ~ S metade
metade 1 1 S somar1
somar1 ~ ~ S metade
metade _ _ S limpar
limpar ~ ~ S fim
