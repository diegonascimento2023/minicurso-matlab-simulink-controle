%% Capítulo 3: primeiros passos no MATLAB
clear; clc; close all;
salvar_figuras = false;         % true: exporta a figura em PNG (uso dos autores)

G = tf(10, [1 3 10])            % G(s) = 10/(s^2 + 3s + 10), sem ; para exibir

fig = figure('Position', [100 100 560 340]);
step(G)                         % resposta ao degrau unitário
grid on
title('Resposta ao degrau de G(s)')

%% Exportar a figura da apostila (só autores)
if salvar_figuras
    fontsize(fig, 12, 'points')
    theme(fig, 'light')
    exportgraphics(fig, 'fig03_step.png', 'Resolution', 250)
end