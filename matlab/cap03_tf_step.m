%% Capítulo 3: primeiros passos no MATLAB
clear; clc; close all;          % limpa variáveis, tela e figuras

G = tf(10, [1 3 10])            % G(s) = 10/(s^2 + 3s + 10), sem ; para exibir

fig = figure('Position', [100 100 560 340]);
step(G)                         % resposta ao degrau unitário
grid on
title('Resposta ao degrau de G(s)')
fontsize(fig, 12, 'points')     % fonte legível depois de reduzida na página

%% (opcional) exportar a figura para a apostila
theme(fig, 'light')             % fundo branco para impressão
exportgraphics(fig, 'fig03_step.png', 'Resolution', 250)