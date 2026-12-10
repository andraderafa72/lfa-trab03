// 1^(m+1)#1^(n+1) vira 1^m#1^n#1, o ultimo bloco e o resultado comecando em 0
start p0
final p6
p0 1 _ R p1
p1 1 1 R p1
p1 # # R p2
p2 1 1 R p2
p2 _ _ L p3
// em vez de apagar um 1 do comeco de n (ia deixar buraco), o ultimo 1 de n vira o # novo
p3 1 # R p4
p4 _ 1 L p5
p5 1 1 L p5
p5 # # L p5
p5 _ _ R p6
