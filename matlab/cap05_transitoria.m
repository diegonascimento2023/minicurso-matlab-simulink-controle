%% Capítulo 5: modelagem e análise transitória
clear; clc; close all;
salvar_figuras = false;         % true: exporta as figuras em PNG (uso dos autores)

G = tf(10, [1 3 10]);           % planta comum

%% 5.1 Sistemas de primeira ordem
tau  = [0.5 1 2];
fig1 = figure('Position', [100 100 560 340]);
hold on
for k = 1:numel(tau)
    step(tf(1, [tau(k) 1]))     % G1(s) = 1/(tau*s + 1)
end
hold off; grid on
title('Resposta ao degrau (primeira ordem)')
legend('\tau = 0,5', '\tau = 1', '\tau = 2', 'Location', 'southeast')

%% 5.2 Sistemas de segunda ordem
wn   = sqrt(10);
zeta = [0.2 0.474 1];
fig2 = figure('Position', [100 100 560 340]);
hold on
for k = 1:numel(zeta)
    step(tf(wn^2, [1 2*zeta(k)*wn wn^2]))
end
hold off; grid on
title('Efeito do amortecimento')
legend('\zeta = 0,2', '\zeta = 0,474', '\zeta = 1', 'Location', 'northeast')

%% 5.3 Indicadores da resposta (critério de 2%)
info = stepinfo(G, 'SettlingTimeThreshold', 0.02)

fig3 = figure('Position', [100 100 560 340]);
step(G); grid on                % clique direito na curva > Characteristics
title('Resposta ao degrau de G(s)')

%% Exportar as figuras da apostila (só autores)
if salvar_figuras
    figs  = {fig1, fig2};
    nomes = {'fig05_primeira_ordem.png', 'fig05_segunda_ordem_zeta.png'};
    for k = 1:numel(figs)
        fontsize(figs{k}, 12, 'points')
        theme(figs{k}, 'light')
        exportgraphics(figs{k}, nomes{k}, 'Resolution', 250)
    end
end