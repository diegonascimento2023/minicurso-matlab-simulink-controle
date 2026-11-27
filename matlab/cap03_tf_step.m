%% Capítulo 3: primeiros passos no MATLAB
clear; clc; close all;          % limpa variáveis, tela e figuras

G = tf(10, [1 3 10])            % G(s) = 10/(s^2 + 3s + 10), sem ; para exibir

fig = figure('Position', [100 100 800 450]);
step(G)                         % resposta ao degrau unitário
grid on
title('Resposta ao degrau de G(s)')

%% (opcional) exportar a figura para a apostila
exportgraphics(fig, 'fig03_step.png', 'Resolution', 200)