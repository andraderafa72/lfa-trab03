// se a celula depois do sinal e /, o numerador e 0 e a maquina nao para.
// se e 1, devolve a cabeca ao sinal
start c0
final c2
c0 + + R c1
c0 - - R c1
c1 1 1 L c2
c1 / / S cLoop
cLoop / / S cLoop
