// os 1 do denominador viram Y. a cabeca volta ao sinal
start d0
final d4
d0 + + R d1
d0 - - R d1
d1 1 1 R d1
d1 / / R d2
d2 1 Y R d2
d2 _ _ L d3
d3 Y Y L d3
d3 / / L d3
d3 1 1 L d3
d3 + + S d4
d3 - - S d4
