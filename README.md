# Máquinas de Turing no JFLAP

Trabalho prático de DIM0606. O enunciado é o PDF `trabalho_jflap_mt.pdf`, na pasta acima deste repositório. Cada função tem um diretório com o código dela (`F1/` a `F5/`, `M1/` a `M5/`, `D1/` a `D4/`). Dentro fica `principal.jff`, a máquina montada com blocos de construção do JFLAP 7.1. Cada bloco usado por essa função também fica nessa pasta, como um `.jff` separado. Um bloco reutilizado aparece em cada pasta que o usa, com o mesmo nome de arquivo.

A máquina é determinística e tem uma única fita. O símbolo branco é o padrão do JFLAP. Símbolos auxiliares somem da fita antes do estado final. Cada `principal.jff` calcula a função da pasta.

## Codificação

Naturais (`n` em N): unário com `n + 1` símbolos `1`. `0` é `1`, `1` é `11`, `2` é `111`, `3` é `1111`.

Inteiros (`z` em Z): sinal `+` ou `-` seguido de `|z|` símbolos `1`. `0` é `+`, `1` é `+1`, `2` é `+11`, `-1` é `-1`, `-2` é `-11`.

Racionais (`p/q` em Q): sinal, numerador `|p|` em unário, `/`, denominador `q` maior ou igual a 1 em unário. O zero tem sinal `+` e numerador vazio: `+/1`. `-3/2` é `-111/11`. `2/4` é `+11/1111`. Na entrada a fração pode não estar irredutível. Na saída, a forma irredutível só vale quando o enunciado da função pede. F5, M5 e D3 aceitam fração não irredutível. Em M5 e D3 o zero pode sair sem reduzir: sinal `+`, numerador vazio e denominador igual ao produto dos denominadores. `+/11` é `0/2`.

Argumentos se separam por `#`. `(3, 2)` em naturais é `1111#111`. `(-1, 0)` em inteiros é `-1#+`. `(4/2, -1/5)` em racionais é `+1111/11#-1/11111`. Uma tupla é um ou mais itens separados por `#`. Em D4, `##` separa as duas tuplas de inteiros. `X = (+1, -2)` e `Y = (+2, 0)` é `+1#-11##+11#+`, e o resultado é `-11`.

## Cabeça e fita final

No Multiple Run a cabeça começa no símbolo mais à esquerda da entrada. Ao terminar, a máquina para em estado final, a fita contém só o resultado e a cabeça está no símbolo mais à esquerda desse resultado.

## Funções parciais

A máquina para em toda entrada bem formada do domínio. Fora do domínio a parada não é exigida.

- F5, inverso multiplicativo: numerador 0.
- M2, divisão inteira: divisor 0.
- M4, logaritmo binário: `n = 0`.
- D2, projeção: índice 0 ou maior que o tamanho da tupla.

D4 é o produto da primeira tupla somado ao produto da segunda.

## Blocos

A cabeça entra e sai no símbolo mais à esquerda do trecho que o bloco trata, salvo quando a especificação daquele bloco disser outra posição.

Cada bloco é especificado neste formato:

- Arquivo: nome do `.jff`.
- Pré-condição: conteúdo da fita e célula da cabeça na entrada.
- Pós-condição: conteúdo da fita e célula da cabeça na saída.
- Símbolos auxiliares: o que cada um significa.
- Funcionamento: uma frase sobre o que o bloco faz.

## Entrega

O zip leva as pastas de função na raiz e o relatório como `relatorio.pdf`. O texto fonte do relatório está em [doc/relatorio.tex](doc/relatorio.tex) e é compilado no Overleaf. Este `README.md` fica de fora do zip.
