// P ## Resto -> P | Resto, cabeca no sinal do resto
start e0
final eF
e0 # | R e1
e1 # _ S hH
hH _ _ R hS
hS + _ L hW0
hW0 _ + R hH
hS - _ L hW1
hW1 _ - R hH
hS 1 _ L hW2
hW2 _ 1 R hH
hS # _ L hW3
hW3 _ # R hH
hS | _ L hW4
hW4 _ | R hH
hS _ _ L hD
hD _ _ L hM
hM + + L hM
hM - - L hM
hM 1 1 L hM
hM # # L hM
hM | | L hM
hM _ _ R eFind
eFind + + R eFind
eFind - - R eFind
eFind 1 1 R eFind
eFind # # R eFind
eFind | | R eOn
eOn + + S eF
eOn - - S eF
