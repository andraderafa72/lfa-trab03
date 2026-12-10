// a fita ta q1#q2#...#qr#. Volta pro comeco, pula o q1 e apaga tudo depois dele
start e0
final e5
e0 + + L e0
e0 - - L e0
e0 1 1 L e0
e0 / / L e0
e0 # # L e0
e0 _ _ R e1
e1 + + R e1
e1 - - R e1
e1 1 1 R e1
e1 / / R e1
e1 # _ R e2
e2 + _ R e2
e2 - _ R e2
e2 1 _ R e2
e2 / _ R e2
e2 # _ R e2
e2 _ _ L e3
e3 _ _ L e3
e3 1 1 L e4
e3 / / L e4
e4 + + L e4
e4 - - L e4
e4 1 1 L e4
e4 / / L e4
e4 _ _ R e5
