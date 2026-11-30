%% Capítulo 8: atividade prática (versão resolvida)
clear; clc; close all;

G = tf(10, [1 3 10]);           % planta comum

%% Item 1: resposta ao degrau da planta
wn   = sqrt(10);                % frequência natural [rad/s]
zeta = 3/(2*wn);                % coeficiente de amortecimento
info = stepinfo(G, 'SettlingTimeThreshold', 0.02);   % critério de 2%

figure; step(G); grid on
title('Resposta ao degrau de G(s)')

fprintf('--- Item 1 ---\n');
fprintf('wn = %.4f rad/s | zeta = %.4f\n', wn, zeta);
fprintf('tp = %.3f s | Mp = %.2f %% | ts (2%%) = %.2f s\n', ...
    info.PeakTime, info.Overshoot, info.SettlingTime);

%% Item 2: malha fechada
T        = feedback(G, 1);      % realimentação negativa unitária
ess      = 1 - dcgain(T);       % erro em regime permanente
polos_MF = pole(T);             % polos da malha fechada

figure; step(G, T); grid on
title('Malha aberta e malha fechada')
legend('Malha aberta', 'Malha fechada', 'Location', 'southeast')

fprintf('\n--- Item 2 ---\n');
fprintf('ess = %.4f\n', ess);
disp(polos_MF)
fprintf('Estável? %d (1 = sim)\n', all(real(polos_MF) < 0));

%% Item 3: discretização por ZOH
Ts1 = 0.1;   Ts2 = 0.5;
Gd1 = c2d(G, Ts1, 'zoh');
Gd2 = c2d(G, Ts2, 'zoh');

figure; step(G, Gd1, Gd2); grid on
title('Contínuo e discretizado (ZOH)')
legend('Contínuo', 'T_s = 0,1 s', 'T_s = 0,5 s', 'Location', 'southeast')

r1 = abs(pole(Gd1));   r2 = abs(pole(Gd2));
fprintf('\n--- Item 3 ---\n');
fprintf('|polos| Ts = 0,1 s: %.4f | dentro do círculo? %d\n', max(r1), all(r1 < 1));
fprintf('|polos| Ts = 0,5 s: %.4f | dentro do círculo? %d\n', max(r2), all(r2 < 1));