// cabeca no branco a direita de 1 # 1^c. apaga o 1 e o #, sobra o contador
start l0
final lF
l0 _ _ L lWalk
lWalk 1 1 L lWalk
lWalk # # L lWalk
lWalk _ _ R lA
lA 1 _ S lHole
lHole _ _ R lSee
lSee 1 _ L lWr1
lSee # _ L lWrH
lSee _ _ L lHomeB
lWr1 _ 1 R lHole
lWrH _ # R lHole
lHomeB _ _ L lHome
lHome 1 1 L lHome
lHome # # L lHome
lHome _ _ R lB
lB # _ S lHole2
lHole2 _ _ R lSee2
lSee2 1 _ L lWr1b
lSee2 _ _ L lHome2b
lWr1b _ 1 R lHole2
lHome2b _ _ L lHome2
lHome2 1 1 L lHome2
lHome2 _ _ R lF
