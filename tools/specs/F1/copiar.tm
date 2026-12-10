// 1^k vira 1^k#1^k. Cada 1 copiado fica marcado com X ate o fim
start a0
final a7
a0 1 1 R a0
a0 _ # L a1
a1 1 1 L a1
a1 _ _ R a2
a2 1 X R a3
a2 # # L a6
a3 1 1 R a3
a3 # # R a4
a4 1 1 R a4
a4 _ 1 L a5
// volta ate o ultimo X marcado; o proximo 1 a copiar e o que vem logo depois dele
a5 1 1 L a5
a5 # # L a5
a5 X X R a2
// acabou (achou o #): desmarca os X voltando pro inicio
a6 X 1 L a6
a6 _ _ R a7
