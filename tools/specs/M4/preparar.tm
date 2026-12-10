// 1^(n+1) vira 1^n # 1, com o contador comecando em 0. n >= 1
start p0
final pF
p0 1 _ R pSee
pSee 1 _ L pWr
pWr _ 1 R pHole
pHole _ _ R pSee
pSee _ _ L pHash
pHash _ # R pOne
pOne _ 1 L pBack
pBack 1 1 L pBack
pBack # # L pBack
pBack _ _ R pF
