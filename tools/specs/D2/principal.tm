// joga fora o primeiro elemento i-1 vezes; o que ficar na frente e o X_i
block tirar_i tirar_i
block apagar_primeiro apagar_primeiro
block extrair_primeiro extrair_primeiro
state fim
start tirar_i
final fim
pos tirar_i 140 150
pos apagar_primeiro 340 340
pos extrair_primeiro 420 150
pos fim 660 150
tirar_i + + S apagar_primeiro
tirar_i - - S apagar_primeiro
apagar_primeiro ~ ~ S tirar_i
tirar_i # # S extrair_primeiro
extrair_primeiro ~ ~ S fim
