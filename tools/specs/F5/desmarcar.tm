// a cabeca entra na barra. troca /Y por Y/ ate os Y passarem, e depois Y vira 1
start s0
final sF
s0 / / R s1
s1 Y Y L s2
s1 1 1 L sConv
s2 / Y R s3
s3 Y / L s4
s4 Y Y R s0
sConv / / L sConv
sConv Y 1 L sConv
sConv + + S sF
sConv - - S sF
