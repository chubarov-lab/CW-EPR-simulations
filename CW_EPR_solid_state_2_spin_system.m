clc;
clear all;

% Load spectrum
addpath('S:\path');
name = "gCN";
[B_exp, S_exp, Params] = eprload('FileName');

% Magnetic field correction (central line shift)
% /10, G to mT conversion
B_exp = (B_exp/10) + 0; 
S_exp = basecorr(S_exp, 1, 1); 
S_exp = S_exp / max(abs(S_exp));

% Spin system 1
Sys1.S = 1/2;
% Sys1.g = 2.00332; 
% use in case of anisotropy of g
% Axial g tensor: [g_perp, g_parallel]
Sys1.g = [2.00315 2.00325];
Sys1.lwpp = [0.20 0.20]; 
Sys1.gStrain = [0.00046 0.022];
Sys1.weight = 1;
%Vary1.g = 0.005;
Vary1.g = [0.002 0.002]; 
Vary1.lwpp = [0.3 0.2];
Vary1.gStrain = [0.003 0.003]; 

% Spin system 2
Sys2.S = 1/2;
Sys2.g = 1.922;        
Sys2.lwpp = 5.73;        
Sys2.weight = 0.80;    
Vary2.g = 0.1;        
Vary2.lwpp = 3;       
Vary2.weight = 1;

Exp.mwFreq = Params.MWFQ/1e9;
Exp.Range = [min(B_exp) max(B_exp)];
Exp.nPoints = length(B_exp);
Exp.Harmonic = 1;

[B_sim, S1] = pepper(Sys1, Exp);
[~, S2] = pepper(Sys2, Exp);
S_sim = (S1 * Sys1.weight + S2 * Sys2.weight);
S_sim = S_sim / max(abs(S_sim));

FitOpt.Method = 'genetic';
FitOpt.PopulationSize = 30;
FitOpt.maxGenerations = 20;
FitOpt.AutoScale = 'maxabs';

esfit(S_exp, @pepper, {{Sys1, Sys2}, Exp}, {{Vary1, Vary2}}, FitOpt);

figure(1); clf; hold on;
plot(B_exp, S_exp, 'k', 'MarkerSize', 4);
plot(B_sim, S_sim, 'r', 'LineWidth', 1.5);

legend('Experiment', 'Simulation', 'FontSize',14);
xlabel('B field (mT)', 'FontSize',16)
ylabel('Normalized intensity', 'FontSize',16)
xticks(320:10:370)
yticks(-1:0.2:1)
title(name);
xlim([320 370]);
set(gca,'FontSize',14,'LineWidth',1.2)
grid off;

figure(2); clf; hold on;
% Recalculation into g scale of x axis                 
nu_GHz = Params.MWFQ/1e9;
K = 71.45 * nu_GHz;
g_exp = K ./ B_exp;
g_sim = K ./ B_sim;
plot(g_exp, S_exp, 'k', 'MarkerSize', 4);
plot(g_sim, S_sim, 'r', 'LineWidth', 1.5);
legend('Experiment', 'Simulation', 'FontSize', 14);
xlabel('g-factor', 'FontSize', 16)
ylabel('Normalized intensity', 'FontSize', 16)
xticks(1.8:0.1:2.2)
yticks(-1:0.2:1)
title(name);
set(gca,'FontSize',14,'LineWidth',1.2)
xlim([1.8 2.2]);
grid off;
set(gca, 'XDir', 'reverse');