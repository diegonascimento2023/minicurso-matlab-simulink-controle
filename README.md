# Minicurso: MATLAB/Simulink aplicados a Sistemas de Controle

Projeto final da disciplina **Sistemas de Controle I** (Engenharia de Computação, UFERSA, Campus Pau dos Ferros), Grupo 1.
Professor: Ádller de Oliveira Guimarães. Apresentação: 10/12/2026.

## Ambiente

Usamos o **MATLAB Online** (gratuito, roda no navegador, sem instalação):

1. Acesse <https://matlab.mathworks.com> e crie uma conta gratuita da MathWorks.
2. Baixe este repositório (botão **Code > Download ZIP**) e envie a pasta `matlab/` e `simulink/` para o MATLAB Drive.
3. No MATLAB Online, abra o arquivo desejado e clique em **Run**.

**Dependências:** MATLAB, Simulink e Control System Toolbox (todos disponíveis no MATLAB Online gratuito).

> Limites do plano gratuito: 20 horas de uso por mês, sessão cai após 15 min parado. Salve o trabalho com frequência.

## Estrutura

```
apostila/      apostila em LaTeX (main.tex + um arquivo por capítulo)
matlab/        scripts .m
simulink/      modelos .slx
slides/        apresentação
```

## Ordem de execução

| Ordem | Arquivo | O que faz |
|---|---|---|
| 0 | `matlab/validar_gabarito.m` | confere os resultados da planta comum com os valores esperados |
| ... | (a preencher conforme os blocos forem concluídos) | |

## Planta comum e critérios

G(s) = 10 / (s² + 3s + 10)

- **Critério de acomodação adotado: 2%.**
- Valores de referência: ωn ≈ 3,162 rad/s, ζ ≈ 0,474, sobressinal ≈ 18,4%, tempo de pico ≈ 1,136 s, tempo de acomodação ≈ 2,61 s.
- Malha fechada com realimentação unitária: e_ss = 0,5.

## Compilar a apostila

```
cd apostila
pdflatex main.tex
pdflatex main.tex   # segunda vez, para o sumário
```

## Licenças

Código: MIT (ver `LICENSE`). Texto da apostila: CC BY 4.0.
