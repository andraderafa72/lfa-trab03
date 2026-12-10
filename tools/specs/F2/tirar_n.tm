// tira o ultimo 1 do n e volta pro comeco. Se o n ja estava vazio (a fita termina em #),
// nao mexe em nada e para no branco depois do #, pra o principal saber que acabou
start t0
final t3
t0 1 1 R t0
t0 # # R t0
t0 _ _ L t1
t1 1 _ L t2
t1 # # R t3
t2 1 1 L t2
t2 # # L t2
t2 _ _ R t3
