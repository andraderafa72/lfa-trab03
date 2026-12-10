// a cada volta tira um 1 do fim do n (tirar_n) e um do comeco do m (na propria transicao do laco).
// quem acabar primeiro decide: n acabou -> fechar, m acabou -> zerar
block tirar_n tirar_n
block fechar fechar
block zerar zerar
state fim
start tirar_n
final fim
pos tirar_n 140 200
pos zerar 400 90
pos fechar 400 310
pos fim 640 200
tirar_n 1 _ R tirar_n
tirar_n # # S zerar
tirar_n _ _ S fechar
zerar ~ ~ S fim
fechar ~ ~ S fim
