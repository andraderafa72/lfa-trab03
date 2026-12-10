// |x|+|y|: os dois sinais viram 1, junta, e tira o 1 que sobrou das duas codificacoes
block modulos modulos
block juntar juntar
block tirar_um tirar_um
state fim
start modulos
final fim
pos modulos 120 180
pos juntar 360 180
pos tirar_um 600 180
pos fim 840 180
modulos ~ ~ S juntar
juntar ~ ~ S tirar_um
tirar_um ~ ~ S fim
