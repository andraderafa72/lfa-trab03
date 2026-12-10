// copia os n uns do segundo argumento pro fim da fita (marca com Y o que ja copiou)
start s0
final s9
s0 X X R s0
s0 1 1 R s0
s0 # # R s1
s1 Y Y R s1
s1 1 Y R s2
s1 # # L s7
s2 1 1 R s2
s2 # # R s3
s3 1 1 R s3
s3 _ 1 L s4
// volta: s4 anda ate o segundo #, s5 ate o primeiro, e dai procura o proximo 1 sem Y
s4 1 1 L s4
s4 # # L s5
s5 1 1 L s5
s5 Y Y L s5
s5 # # R s1
// copiou tudo: tira os Y e volta pro comeco da fita
s7 Y 1 L s7
s7 # # L s8
s8 X X L s8
s8 1 1 L s8
s8 _ _ R s9
