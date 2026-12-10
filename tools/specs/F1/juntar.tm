// 1^a#1^b vira 1^(a+b): troca o # por 1 e apaga o ultimo 1
start j0
final j4
j0 1 1 R j0
j0 # 1 R j1
j1 1 1 R j1
j1 _ _ L j2
j2 1 _ L j3
j3 1 1 L j3
j3 _ _ R j4
