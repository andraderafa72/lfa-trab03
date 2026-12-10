// conta quantas vezes da pra tirar n do m. Reusa o preparar e o limpar_args da M1
block preparar preparar
block subtrair_n subtrair_n
block limpar_args limpar_args
state fim
start preparar
final fim
pos preparar 100 200
pos subtrair_n 320 200
pos limpar_args 540 200
pos fim 740 200
preparar ~ ~ S subtrair_n
subtrair_n 1 1 S subtrair_n
subtrair_n # # S subtrair_n
subtrair_n _ _ R limpar_args
limpar_args ~ ~ S fim
