% Electromagnetic Induction Heater: approximate ZVS MOSFET peak drain stress
% Theory-only model: V_DS(peak) ~ pi * V_CC; real switching can have spikes.
clear; clc; close all;
Vcc = 8:0.1:30;
Vds_peak = pi*Vcc;
plot(Vcc,Vds_peak,'LineWidth',2); hold on; grid on;
yline(100,'--','IRF540 V_DS rating (100 V)');
xline(20,':','Unprotected gate V_GS limit (20 V)');
xlabel('DC supply voltage (V)'); ylabel('Peak drain voltage (V)');
title('Estimated MOSFET Drain Stress');
for V = [12 18 24 30]
    fprintf('Vcc = %d V, Vds peak ~ %.1f V\n',V,pi*V);
end
