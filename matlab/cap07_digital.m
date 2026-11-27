%% Capítulo 7: sistemas de controle digital
clear; clc; close all;
salvar_figuras = false;         % true: exporta as figuras em PNG (uso dos autores)

G   = tf(10, [1 3 10]);         % planta comum
Ts1 = 0.1;   Ts2 = 0.5;         % períodos de amostragem [s]

%% 7.2 Discretização por ZOH
Gd1 = c2d(G, Ts1, 'zoh')        % esperado: (0.04498 z + 0.04069)/(z^2 - 1.655 z + 0.7408)
Gd2 = c2d(G, Ts2, 'zoh')        % esperado: (0.6655 z + 0.3896)/(z^2 - 0.1681 z + 0.2231)

%% 7.3 Polos no plano z e círculo unitário
p1 = pole(Gd1);   p2 = pole(Gd2);
abs(p1), abs(p2)                % esperado: 0.8607 e 0.4724

fig1 = figure('Position', [100 100 480 480]);
th = linspace(0, 2*pi, 200);
plot(cos(th), sin(th), 'k--'); hold on          % círculo unitário
plot(real(p1), imag(p1), 'bx', 'MarkerSize', 10, 'LineWidth', 1.5)
plot(real(p2), imag(p2), 'rx', 'MarkerSize', 10, 'LineWidth', 1.5)
axis equal; grid on
xlabel('Parte real'); ylabel('Parte imaginária')
title('Polos no plano z')
legend('Círculo unitário', 'T_s = 0,1 s', 'T_s = 0,5 s', 'Location', 'northwest')

%% 7.4 Comparação entre dois períodos de amostragem
fig2 = figure('Position', [100 100 560 340]);
step(G, Gd1, Gd2); grid on
title('Resposta ao degrau: contínuo e discretizado')
legend('Contínuo', 'T_s = 0,1 s', 'T_s = 0,5 s', 'Location', 'southeast')

%% 7.5 Erro em regime permanente no caso digital
Td1 = feedback(Gd1, 1);   Td2 = feedback(Gd2, 1);
ess1 = 1 - dcgain(Td1)          % esperado: 0.5
ess2 = 1 - dcgain(Td2)          % esperado: 0.5
max(abs(pole(Td1))), max(abs(pole(Td2)))        % esperado: 0.8840 e 0.7827

%% Exercício proposto: Ts = 1 s
Gd3 = c2d(G, 1, 'zoh');
max(abs(pole(Gd3)))                  % malha aberta: 0.2231
max(abs(pole(feedback(Gd3, 1))))     % malha fechada: 1.3191 (>1)

%% Exportar as figuras da apostila (só autores)
if salvar_figuras
    figs  = {fig1, fig2};
    nomes = {'fig07_plano_z.png', 'fig07_step_comparacao.png'};
    for k = 1:numel(figs)
        fontsize(figs{k}, 12, 'points')
        theme(figs{k}, 'light')
        exportgraphics(figs{k}, nomes{k}, 'Resolution', 250)
    end
end