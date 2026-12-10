// C = candidato (unico vivo a esquerda), E = elemento onde a cabeca comeca (no sinal).
// Marca o sinal de quem perde: + vira P, - vira M. Empate: E perde
start k0
final kf
k0 + + L kLp
k0 - - L kLn
// guarda o sinal de E no estado e volta ate o sinal de C
kLp # # L kLp
kLp Z Z L kLp
kLp 1 1 L kLp
kLp + + R m1p
kLp - - R goE
kLn # # L kLn
kLn Z Z L kLn
kLn 1 1 L kLn
kLn + P S rw
kLn - - R m1n
// C negativo e E positivo: E perde
goE 1 1 R goE
goE # # R goE
goE Z Z R goE
goE + P S rw
// os dois positivos: vai e volta marcando um 1 de C e um de E com a, ate um acabar.
// m1 = proximo 1 de C, m2 = anda ate E, m3 = proximo 1 de E, m4/m4b = volta ate C
m1p a a R m1p
m1p 1 a R m2p
m1p # # R m5p
m2p 1 1 R m2p
m2p # # R m2p
m2p Z Z R m2p
m2p + + R m3p
m3p a a R m3p
m3p 1 a L m4p
m3p # # L toCp
m3p _ _ L toCp
// m4p passa primeiro pelo sinal do proprio E, so o proximo sinal a esquerda e o de C
m4p a a L m4p
m4p 1 1 L m4p
m4p + + L m4bp
m4bp # # L m4bp
m4bp Z Z L m4bp
m4bp 1 1 L m4bp
m4bp a a L m4bp
m4bp + + R m1p
// C acabou primeiro (ou empatou): entre positivos quem perde e E nos dois casos
m5p # # R m5p
m5p Z Z R m5p
m5p + + R m6p
m6p a a R m6p
m6p 1 1 L markEp
m6p # # L markEp
m6p _ _ L markEp
markEp a a L markEp
markEp 1 1 L markEp
markEp + P S rw
// E acabou primeiro, entao C tem mais uns: C perde
toCp a a L toCp
toCp 1 1 L toCp
toCp + + L toC2p
toC2p # # L toC2p
toC2p Z Z L toC2p
toC2p a a L toC2p
toC2p 1 1 L toC2p
toC2p + P S rw
// os dois negativos: mesma coisa, mas o de modulo maior e o menor numero,
// entao os resultados ficam invertidos (E acabou primeiro -> E perde)
m1n a a R m1n
m1n 1 a R m2n
m1n # # R m5n
m2n 1 1 R m2n
m2n # # R m2n
m2n Z Z R m2n
m2n - - R m3n
m3n a a R m3n
m3n 1 a L m4n
m3n # # L markEn
m3n _ _ L markEn
m4n a a L m4n
m4n 1 1 L m4n
m4n - - L m4bn
m4bn # # L m4bn
m4bn Z Z L m4bn
m4bn 1 1 L m4bn
m4bn a a L m4bn
m4bn - - R m1n
// C acabou: se E ainda tem 1, E e mais negativo e C perde; se empatou, E perde
m5n # # R m5n
m5n Z Z R m5n
m5n - - R m6n
m6n a a R m6n
m6n 1 1 L toCn
m6n # # L markEn
m6n _ _ L markEn
markEn a a L markEn
markEn 1 1 L markEn
markEn - M S rw
toCn a a L toCn
toCn 1 1 L toCn
toCn - - L toC2n
toC2n # # L toC2n
toC2n Z Z L toC2n
toC2n a a L toC2n
toC2n 1 1 L toC2n
toC2n - M S rw
rw + + L rw
rw - - L rw
rw 1 1 L rw
rw a a L rw
rw Z Z L rw
rw # # L rw
rw P P L rw
rw M M L rw
rw _ _ R kf
