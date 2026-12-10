// 1^a # 1^c vira 1^a # 1^(c+1). cabeca volta ao primeiro 1
start s0
final sF
s0 1 1 R s0
s0 # # R s1
s1 1 1 R s1
s1 _ 1 L s2
s2 1 1 L s2
s2 # # L s2
s2 _ _ R sF
