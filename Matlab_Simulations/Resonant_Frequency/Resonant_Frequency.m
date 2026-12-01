% Electromagnetic Induction Heater: LC resonant frequency analysis
% Theoretical calculation from project report, not measured data.
clear; clc; close all;
C = 660e-9; % two parallel 330 nF capacitors
L_uH = 0.5:0.05:5;
frequency_kHz = 1 ./ (2*pi*sqrt((L_uH*1e-6)*C)) / 1e3;
plot(L_uH, frequency_kHz, 'LineWidth', 2); grid on;
xlabel('Work coil inductance (uH)'); ylabel('Resonant frequency (kHz)');
title('Resonant Frequency vs Work-Coil Inductance (C = 660 nF)');
for L = [0.5 1 2 3 5]
    fprintf('L = %.1f uH, f = %.1f kHz\n',L,1/(2*pi*sqrt(L*1e-6*C))/1e3);
end
