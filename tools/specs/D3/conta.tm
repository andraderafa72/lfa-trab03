// sem # devolve a cabeca ao sinal; com # para nesse #
start c0
final cF
c0 + + R c1
c0 - - R c1
c1 1 1 R c1
c1 / / R c2
c2 1 1 R c2
c2 # # S cF
c2 _ _ L cB
cB + + L cB
cB - - L cB
cB 1 1 L cB
cB / / L cB
cB _ _ R cD
cD + + S cF
cD - - S cF
