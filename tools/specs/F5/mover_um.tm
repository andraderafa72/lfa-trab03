// tira o 1 imediatamente a esquerda da barra, fecha o buraco e escreve um 1 no fim.
// se o numerador ja acabou (sinal seguido de /), para na barra
start v0
final vOk vFim
v0 + + R v1
v0 - - R v1
v1 / / S vFim
v1 1 1 R v2
v2 1 1 R v2
v2 / / L v3
v3 1 _ S vHole
vHole _ _ R vSee
vSee / _ L vWrS
vSee Y _ L vWrY
vSee 1 _ L vWr1
vSee _ _ L vExtra
vWrS _ / R vHole
vWrY _ Y R vHole
vWr1 _ 1 R vHole
vExtra _ 1 L vBack
vBack 1 1 L vBack
vBack Y Y L vBack
vBack / / L vBack
vBack + + S vOk
vBack - - S vOk
