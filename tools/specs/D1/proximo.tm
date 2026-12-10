// pula os mortos (Z) ate o candidato, atravessa ele e para no sinal do proximo vivo.
// se nao tiver proximo, para no branco do fim da fita
start p0
final p2
p0 Z Z R p0
p0 # # R p0
p0 + + R p1
p0 - - R p1
p1 1 1 R p1
p1 # # R p1
p1 Z Z R p1
p1 + + S p2
p1 - - S p2
p1 _ _ S p2
