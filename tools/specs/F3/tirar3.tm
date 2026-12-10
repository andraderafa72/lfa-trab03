// 1^k: se k >= 4 apaga os tres ultimos e volta ao primeiro 1.
// se k <= 3 nao mexe na fita e para no branco logo a direita
start t0
final tOk tDone
t0 1 1 R t1
t1 1 1 R t2
t1 _ _ S tDone
t2 1 1 R t3
t2 _ _ S tDone
t3 1 1 R tFim
t3 _ _ S tDone
tFim 1 1 R tFim
tFim _ _ L ap1
ap1 1 _ L ap2
ap2 1 _ L ap3
ap3 1 _ L volta
volta 1 1 L volta
volta _ _ R tOk
