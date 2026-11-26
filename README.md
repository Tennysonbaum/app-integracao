# Verificador de integração numérica

Aplicativo web (um único arquivo `index.html`, sem instalação nem dependências) que resolve integrais definidas por métodos numéricos passo a passo, para conferir contas feitas à mão.

**No ar:** https://tennysonbaum.github.io/app-integracao/ · Companheiro do [verificador de interpolação](https://tennysonbaum.github.io/app-interpolacao/).

## O que ele faz

- **Entrada:** `f(x)` num intervalo `[a; b]` com `n` subintervalos, ou uma **tabela de pontos** `(x_i; y_i)`.
- **Trapézio composto** (com `n = 1`, o simples): tabela com `x_i`, `f(x_i)`, pesos `1, 2, …, 2, 1`, produtos e soma. Com nós não uniformes, soma painel a painel.
- **Simpson 1/3** (pesos `1, 4, 2, …, 4, 1`, `n` par) e **Simpson 3/8** (pesos `1, 3, 3, 2, …`, `n` múltiplo de 3), avisando quando não se aplicam.
- **Gauss–Legendre** com 1 a 8 pontos, no intervalo inteiro ou em cada subintervalo: nós e pesos (forma exata até 5 pontos), mudança de variável e cada parcela.
- **Romberg:** tabela `R(j,k)` e cada conta da extrapolação.
- **Elementos finitos (Galerkin)**, como no trabalho da disciplina: `φ'' = f`, `φ'(a) = 0`, `φ(b) = 0`, `I = φ'(b)`. Mostra a matriz de rigidez montada, o vetor de carga componente a componente, os fluxos `σ_l`, os valores nodais `φ_l` (comparados com os exatos) e `I_h = ΣF_l`, para elementos **lineares (P1 = trapézio)** e **quadráticos (P2 = Simpson 1/3)**, com carga interpolada ou exata (Gauss 5 pontos), e a derivada ingênua `φ̂'(b)`.
- **Erros:** cotas `(b−a)h²/12·max|f''|`, `(b−a)h⁴/180·max|f⁽⁴⁾|`, `(b−a)h⁴/80·max|f⁽⁴⁾|` e a de Gauss. Se você não informar os máximos, eles são estimados por derivação automática (séries de Taylor) em 601 pontos.
- **Erro real** contra o valor exato que você digitar (ex.: `atan(3)-pi/4`) ou, se vazio, contra uma referência numérica adaptativa; **tabela de convergência** `E(n)/E(2n)` (→ 4 no trapézio, → 16 em Simpson).
- **“Seu resultado”:** digite o número que você achou à mão e o app diz se confere em todas as casas que você escreveu.
- **Gráfico** de `f`, dos nós e da área que o método escolhido realmente integra (cordas, parábolas, cúbicas ou o polinômio pelos pontos de Gauss).

Entradas com vírgula decimal (`1,5`), frações (`1/3`) ou expressões (`pi/4`). Quando `a`, `b` e os valores são decimais/frações e `f` é racional (ex.: `1/(x^2+1)`), a aritmética é **exata** (frações com BigInt): por exemplo `f(1,5) = 4/13` e `T₄ = 713/1508 ≈ 0,4728116711`.

Funções aceitas em `f(x)`: `sin`/`sen`, `cos`, `tan`/`tg`, `exp`, `ln`, `log` (base 10), `sqrt`/`raiz`, `abs`, `asin`, `acos`, `atan`/`arctg`, `sinh`, `cosh`, `tanh`, constantes `pi` e `e`, potência com `^`.

## Como usar

Abra `index.html` em qualquer navegador (duplo clique). Não precisa de internet, exceto para carregar as fontes.

## Publicar no GitHub Pages (pelo cmd do Windows)

Pré-requisitos: `git` e `gh` instalados e `gh auth login` já feito (igual ao app de interpolação).

Descompacte `app-integracao.zip` em `C:\Users\User\Downloads\app-integracao` e rode:

```bat
cd C:\Users\User\Downloads\app-integracao
git init -b main
git add index.html README.md LICENSE publicar.bat
git commit -m "App de integracao numerica"
gh repo create app-integracao --public --source=. --push
gh api -X POST repos/Tennysonbaum/app-integracao/pages -f "source[branch]=main" -f "source[path]=/"
```

Ou simplesmente dê dois cliques em `publicar.bat`, que faz os mesmos passos.

Em um ou dois minutos o app fica em **https://tennysonbaum.github.io/app-integracao/**.

Para atualizar depois de mudar algo: `git add -A`, `git commit -m "..."` e `git push`.

## Exemplos de teste (Atividade 3)

| Integral | n | Trapézio | Simpson 1/3 | Exato |
|---|---|---|---|---|
| ∫₁³ 1/(x²+1) dx | 4 | 0,4728116711 | 0,4637488948 | 0,4636476090 |
| ∫₀^π x·sen x dx | 4 | 2,9784166000 | 3,1487551000 | π ≈ 3,1415926536 |
| ∫₀^π x·sen x dx (3/8) | 6 | — | 3,1429485 | 3/8: 3,1447497 |

MEF P1 (E = 4) dá o mesmo valor do trapézio e MEF P2 (E = 2) o mesmo de Simpson; a derivada ingênua dá 0,4446507515 no primeiro exemplo.

## Referências

- BURDEN, R. L.; FAIRES, J. D. *Numerical Analysis*. Cap. 4 (integração numérica, Romberg, quadratura gaussiana).
- RUGGIERO, M. A. G.; LOPES, V. L. R. *Cálculo numérico: aspectos teóricos e computacionais*.
- Apostila de elementos finitos da disciplina (método de Galerkin, cap. 3).
