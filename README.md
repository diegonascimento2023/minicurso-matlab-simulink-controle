# Minicurso: MATLAB/Simulink aplicados a Sistemas de Controle

Projeto final da disciplina **Sistemas de Controle I** (Engenharia de Computação, UFERSA, Campus Pau dos Ferros), Grupo 1.
Professor: Ádller de Oliveira Guimarães.

**Integrantes:** Diego Nascimento de Oliveira, Douglas Patrick Cardozo Freitas e Paulo Henrique Medeiros da Silva.

## Conteúdo

| Pasta | O que tem |
|---|---|
| `apostila/` | apostila em LaTeX (`main.tex` + um arquivo por capítulo) e o PDF `main.pdf` |
| `matlab/` | scripts `.m` |
| `simulink/` | modelos `.slx` |
| `slides/` | apresentação |

## Como executar

Usamos o **MATLAB Online** (gratuito, roda no navegador, sem instalação):

1. Acesse <https://matlab.mathworks.com> e entre com uma conta gratuita da MathWorks.
2. Baixe este repositório (botão **Code > Download ZIP**) e extraia no computador.
3. No painel *Files* do MATLAB Online, envie as pastas `matlab/` e `simulink/` (*Upload Folders*).
4. Abra o arquivo desejado e clique em **Run** (scripts) ou **Run** na aba *Simulation* (modelos).

**Dependências:** MATLAB, Simulink e Control System Toolbox, todos disponíveis no MATLAB Online gratuito. Para conferir, digite `ver` na Command Window.

> Limites do plano gratuito: 20 horas de uso por mês, sessão cai após cerca de 15 min parado. Salve o trabalho com frequência.

## Ordem de execução

| Ordem | Arquivo | Capítulo | O que faz |
|---|---|---|---|
| 0 | `matlab/validar_gabarito.m` | - | confere os resultados da planta comum com os valores esperados |
| 1 | `matlab/cap03_tf_step.m` | 3 | cria `G(s)` com `tf` e simula o degrau |
| 2 | `simulink/malha_aberta.slx` | 4 | Step, Transfer Fcn e Scope em malha aberta |
| 3 | `matlab/cap05_transitoria.m` | 5 | primeira e segunda ordem, `stepinfo` |
| 4 | `matlab/cap06_estabilidade_erro.m` | 6 | polos e zeros, malha fechada, erro em regime e simplificação com `linmod` |
| 5 | `simulink/malha_fechada.slx` | 6 | malha fechada com realimentação unitária |
| 6 | `simulink/ex1_linmod.slx` | 6 | modelo com In1/Out1 e Gain H = 2, usado pelo `linmod` na seção 6.4 do script |
| 7 | `matlab/cap08_atividade.m` | 8 | atividade prática (versão resolvida) |

Nos modelos Simulink, *Stop time* = 10 e *Max step size* = 0.01.
Os scripts dos capítulos 5 a 7 têm a variável `salvar_figuras` (padrão `false`); ela serve apenas para os autores exportarem as figuras da apostila.

## Planta comum e critérios

G(s) = 10 / (s² + 3s + 10)

- **Critério de acomodação adotado: 2%.**
- Valores de referência: ωn ≈ 3,162 rad/s, ζ ≈ 0,474, sobressinal ≈ 18,4%, tempo de pico ≈ 1,136 s, tempo de acomodação ≈ 2,61 s.
- Malha fechada com realimentação unitária: e_ss = 0,5.
- Discretização por ZOH com Ts = 0,1 s e Ts = 0,5 s: polos dentro do círculo unitário (|z| ≈ 0,861 e 0,472).

## Compilar a apostila

O PDF pronto está em `apostila/main.pdf`. Para recompilar:

```
cd apostila
pdflatex main.tex
pdflatex main.tex   # segunda vez, para o sumário
```

## Licenças

Código e texto da apostila: MIT (ver `LICENSE`).