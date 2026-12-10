// mantem so um vivo a esquerda (o candidato); compara com o proximo vivo e mata o maior.
// morto = todas as celulas viram Z e o # fica, assim nao precisa ficar deslocando a fita
block proximo proximo
block comparar comparar
block eliminar eliminar
block limpar_mortos limpar_mortos
state fim
start proximo
final fim
pos proximo 320 150
pos comparar 470 330
pos eliminar 170 330
pos limpar_mortos 560 150
pos fim 760 150
proximo + + S comparar
proximo - - S comparar
proximo _ _ S limpar_mortos
comparar ~ ~ S eliminar
eliminar ~ ~ S proximo
limpar_mortos ~ ~ S fim
