%% validar_gabarito.m
% Confere os resultados da planta comum G(s) = 10/(s^2 + 3s + 10).
% Criterio de acomodacao adotado: 2%.
% Uso: abra este arquivo no MATLAB Online e clique em Run.
% Requer: Control System Toolbox.

clear; clc; close all;

G = tf(10, [1 3 10]);

%% 1) Malha aberta
wn   = sqrt(10);
zeta = 3/(2*wn);
info = stepinfo(G, 'SettlingTimeThreshold', 0.02);

fprintf('--- 1) Malha aberta ---\n');
conferir('wn [rad/s]',           wn,                3.1623, 1e-3);
conferir('zeta',                 zeta,              0.4743, 1e-3);
conferir('Overshoot [%]',        info.Overshoot,    18.40,  0.1);
conferir('PeakTime [s]',         info.PeakTime,     1.136,  0.05);
conferir('SettlingTime 2% [s]',  info.SettlingTime, 2.61,   0.1);
conferir('Valor final',          dcgain(G),         1,      1e-6);

%% 2) Malha fechada (realimentacao negativa unitaria)
T  = feedback(G, 1);
pT = pole(T);

fprintf('\n--- 2) Malha fechada ---\n');
conferir('Valor final (MF)',          dcgain(T),       0.5,  1e-6);
conferir('Erro em regime e_ss',       1 - dcgain(T),   0.5,  1e-6);
conferir('Max Re(polos MF) (<0)',     max(real(pT)),  -1.5,  1e-3);

%% 3) Discretizacao por ZOH
Ts_lista = [0.1 0.5];
raio_esp = [0.8607 0.4724];

fprintf('\n--- 3) Discretizacao ZOH ---\n');
for k = 1:numel(Ts_lista)
    Gd = c2d(G, Ts_lista(k), 'zoh');
    r  = max(abs(pole(Gd)));
    conferir(sprintf('|polo| max, Ts = %.1f s', Ts_lista(k)), r, raio_esp(k), 1e-3);
    conferir(sprintf('Ganho DC, Ts = %.1f s',   Ts_lista(k)), dcgain(Gd), 1, 1e-6);
end

function conferir(nome, obtido, esperado, tol)
    if abs(obtido - esperado) <= tol
        status = 'OK   ';
    else
        status = 'FALHA';
    end
    fprintf('[%s] %-26s obtido = %9.4f | esperado = %9.4f\n', status, nome, obtido, esperado);
end
