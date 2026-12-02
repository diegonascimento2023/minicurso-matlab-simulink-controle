%% Capítulo 6: estabilidade e erro em regime permanente
clear; clc; close all;
salvar_figuras = false;         % true: exporta as figuras em PNG (uso dos autores)

G = tf(10, [1 3 10]);           % planta comum

%% 6.1 Polos e zeros
pole(G)                         % polos de G(s)
zero(G)                         % zeros de G(s)
fig1 = figure('Position', [100 100 560 340]);
pzmap(G);              % mapa de polos e zeros
title('Polos e zeros de G(s)')

%% 6.1 Estável, marginalmente estável e instável
G1 = tf(1, [1 3 10]);   G2 = tf(1, [1 0 4]);   G3 = tf(1, [1 -1 4]);
fig2 = figure('Position', [100 100 560 520]);
subplot(3,1,1); step(G1, 10); title('Estável')
subplot(3,1,2); step(G2, 10); title('Marginalmente estável')
subplot(3,1,3); step(G3, 10); title('Instável')

%% 6.2 Malha fechada e erro em regime
T   = feedback(G, 1);           % realimentação negativa unitária
ess = 1 - dcgain(T)             % esperado: 0.5
pole(T)                         % esperado: -1.5 +/- 4.21i
fig3 = figure('Position', [100 100 560 340]);
step(G, T); grid on
title('Malha aberta e malha fechada')
legend('Malha aberta', 'Malha fechada', 'Location', 'southeast')

%% 6.3 Exportar as figuras da apostila (só autores)
if salvar_figuras
    figs  = {fig1, fig2, fig3};
    nomes = {'fig06_pzmap.png', 'fig06_comparacao_estabilidade.png', ...
        'fig06_malha_aberta_fechada.png'};
    for k = 1:numel(figs)
        fontsize(figs{k}, 12, 'points')
        theme(figs{k}, 'light')
        exportgraphics(figs{k}, nomes{k}, 'Resolution', 250)
    end
end

%% 6.4 Simplificação de blocos com linmod
% Requer ex1_linmod.slx (In1 -> Sum -> Transfer Fcn -> Out1, com Gain H = 2
% na realimentação) na pasta atual.
H = 2;                          % ganho da realimentação (o mesmo do modelo)
[A,B,C,D] = linmod('ex1_linmod');
sys = ss(A,B,C,D);
Tsimp = tf(sys)                 % esperado: 10/(s^2 + 3s + 30)
[num,den] = ss2tf(A,B,C,D)      % esperado: [10] e [1 3 30]
Tref = feedback(G, H)           % conferência: deve dar o mesmo resultado