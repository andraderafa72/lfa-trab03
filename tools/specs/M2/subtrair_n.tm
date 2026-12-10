// tenta tirar n uns do m: cada 1 do n vira Y e apaga um 1 do comeco do m.
// deu certo -> soma 1 no resultado e volta pro comeco (cabeca no 1 ou no # mais a esquerda)
// m acabou no meio -> desfaz os Y e para no branco a esquerda do primeiro #
start s0
final s9 f3
s0 1 1 R s0
s0 # # R s1
s1 Y Y R s1
s1 1 Y L s2
s1 # # R s5
s2 Y Y L s2
s2 # # L s3
s3 1 1 L s3
s3 _ _ R s4
s4 1 _ R s0
s4 # # R f1
// nao deu: tira os Y e para fora da fita, do lado esquerdo
f1 Y 1 R f1
f1 1 1 R f1
f1 # # L f2
f2 1 1 L f2
f2 # # L f3
// deu: +1 no resultado, e na volta os Y viram 1 de novo
s5 1 1 R s5
s5 _ 1 L s6
s6 1 1 L s6
s6 # # L s7
s7 Y 1 L s7
s7 # # L s8
s8 1 1 L s8
s8 _ _ R s9
