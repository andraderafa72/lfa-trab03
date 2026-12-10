// troca os dois sinais por 1: +- 1^a # +- 1^b vira 1^(a+1) # 1^(b+1)
start m0
final m4
m0 + 1 R m1
m0 - 1 R m1
m1 1 1 R m1
m1 # # R m2
m2 + 1 L m3
m2 - 1 L m3
m3 1 1 L m3
m3 # # L m3
m3 _ _ R m4
