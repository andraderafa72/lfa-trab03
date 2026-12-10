// uma passada so: o elemento com sinal P/M vira todo Z, e os a que sobraram da comparacao voltam a ser 1
start e0
final e3
e0 a 1 R e0
e0 1 1 R e0
e0 # # R e0
e0 Z Z R e0
e0 + + R e0
e0 - - R e0
e0 P Z R e1
e0 M Z R e1
e0 _ _ L e2
e1 1 Z R e1
e1 a Z R e1
e1 # # R e0
e1 _ _ L e2
e2 + + L e2
e2 - - L e2
e2 1 1 L e2
e2 Z Z L e2
e2 # # L e2
e2 _ _ R e3
