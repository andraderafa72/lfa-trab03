// comeca no branco depois do fim. Vem apagando Z e # pra esquerda, pula o vivo,
// apaga o resto e volta ate o sinal dele
start l0
final lf
l0 _ _ L l1
l1 Z _ L l1
l1 # _ L l1
l1 1 1 L l2
l1 + + L l3
l1 - - L l3
l2 1 1 L l2
l2 + + L l3
l2 - - L l3
l3 Z _ L l3
l3 # _ L l3
l3 _ _ R r1
r1 _ _ R r1
r1 + + S lf
// se sobrou um - sozinho (-0), troca por +
r1 - - R r2
r2 1 1 L r3
r2 _ _ L r4
r3 - - S lf
r4 - + S lf
