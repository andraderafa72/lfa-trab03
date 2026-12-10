// tira um 1 do indice (o ultimo argumento). Se ainda sobrar mais de um 1, volta pro comeco
// e para no sinal do primeiro elemento. Se sobrar so um 1, apaga ele tambem e para no #
// do fim: o primeiro elemento da fita e a resposta
start u0
final u6
u0 + + R u0
u0 - - R u0
u0 1 1 R u0
u0 / / R u0
u0 # # R u0
u0 _ _ L u1
u1 1 _ L u2
// em u2 olho mais uma celula pra tras pra saber se sobrou um 1 so ou mais
// (se ja vier # o indice era 0, fora do dominio: o bloco trava aqui em cima do #, e como o
// JFLAP sai do bloco quando ele trava, o principal acaba devolvendo o primeiro elemento)
u2 1 1 L u3
u3 1 1 L u4
u3 # # R u5
u5 1 _ L u6
u4 + + L u4
u4 - - L u4
u4 1 1 L u4
u4 / / L u4
u4 # # L u4
u4 _ _ R u6
