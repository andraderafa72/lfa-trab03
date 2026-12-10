// troca numerador e denominador. numerador 0 nao sai de checar
block checar checar
block marcar_den marcar_den
block mover_um mover_um
block desmarcar desmarcar
state fim
start checar
final fim
pos checar 100 200
pos marcar_den 280 200
pos mover_um 480 80
pos desmarcar 480 320
pos fim 700 200
checar ~ ~ S marcar_den
marcar_den ~ ~ S mover_um
mover_um + + S mover_um
mover_um - - S mover_um
mover_um / / S desmarcar
desmarcar ~ ~ S fim
