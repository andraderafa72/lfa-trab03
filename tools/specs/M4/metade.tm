// 1^a # 1^c. a = 1: fita igual, cabeca no branco a direita.
// a >= 2: 1^(piso(a/2)) # 1^c, cabeca no primeiro 1.
// X fica, Z sai. um 1 solto no fim tambem vira Z
start h0
final hOk hDone
h0 1 1 R h1
h1 # # R hSkip
h1 1 1 L hPair
hSkip 1 1 R hSkip
hSkip _ _ S hDone
hPair 1 X R hSecond
hPair # # L hHome
hSecond 1 Z R hPair
hSecond # # L hLeft
hLeft X Z L hHome
hHome X X L hHome
hHome Z Z L hHome
hHome 1 1 L hHome
hHome # # L hHome
hHome _ _ R hScan
hScan X X R hScan
hScan Z _ S hHole
hScan # # L hConv
hHole _ _ R hSee
hSee X _ L hWrX
hSee Z _ L hWrZ
hSee # _ L hWrH
hSee 1 _ L hWr1
hSee _ _ L hBack
hWrX _ X R hHole
hWrZ _ Z R hHole
hWrH _ # R hHole
hWr1 _ 1 R hHole
hBack _ _ L hHome
hConv X 1 L hConv
hConv _ _ R hOk
