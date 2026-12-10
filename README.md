# Máquinas de Turing no JFLAP

Trabalho de DIM0606. São quatorze funções, uma pasta cada. O relatório está em `relatorio.pdf`.

## Questões

| Questão | O que calcula | Implementada |
| --- | --- | --- |
| F1 | Sucessor ímpar do dobro | sim |
| F2 | Subtração truncada | sim |
| F3 | Resto da divisão por 3 | sim |
| F4 | Norma de Manhattan | sim |
| F5 | Inverso multiplicativo | sim |
| M1 | Multiplicação | sim |
| M2 | Divisão inteira | sim |
| M3 | Quadrado de um inteiro | sim |
| M4 | Logaritmo binário | sim |
| M5 | Produto de racionais | sim |
| D1 | Mínimo de uma tupla de inteiros | sim |
| D2 | Projeção em uma tupla de racionais | sim |
| D3 | Soma de uma tupla de racionais | sim |
| D4 | Soma do produto de duas tuplas de inteiros | sim |

## Abrir uma função

Use o JFLAP 7.1. Em cada pasta, abra `principal.jff`. Os outros `.jff` da mesma pasta são os blocos usados por essa máquina.

No Multiple Run, digite a entrada. A cabeça começa no símbolo mais à esquerda.

A máquina é determinística e tem uma fita. O branco é o do JFLAP. Quando ela aceita, a fita contém só o resultado e a cabeça está no primeiro símbolo. Não sobra símbolo auxiliar.

## Como escrever a entrada

Naturais: `n` é `1` repetido `n + 1` vezes. `0` é `1`, `1` é `11`, `2` é `111`.

Inteiros: sinal `+` ou `-` e depois `|z|` vezes `1`. `0` é `+`, `1` é `+1`, `-2` é `-11`.

Racionais: sinal, `|p|` vezes `1`, `/`, e `q` vezes `1`, com `q` pelo menos 1. `0` é `+/1`. `-3/2` é `-111/11`. A fração de entrada pode não estar irredutível. F5, M5 e D3 também podem devolver fração não irredutível. Em M5 e D3, zero pode sair como `+` com numerador vazio e denominador igual ao produto dos denominadores: `+/11` é `0/2`.

Dois argumentos se separam por `#`. `(3, 2)` em naturais é `1111#111`. `(-1, 0)` em inteiros é `-1#+`. `(4/2, -1/5)` em racionais é `+1111/11#-1/11111`.

Uma tupla é um ou mais itens separados por `#`. Em D4, `##` separa as duas tuplas de inteiros. `X = (+1, -2)` e `Y = (+2, 0)` é `+1#-11##+11#+`, e o resultado é `-11`.

## Entradas em que a máquina não para

Fora do domínio a parada não é exigida.

- F5, inverso multiplicativo: numerador 0.
- M2, divisão inteira: divisor 0.
- M4, logaritmo binário: `n = 0`.
- D2, projeção: índice 0 ou maior que o tamanho da tupla.
