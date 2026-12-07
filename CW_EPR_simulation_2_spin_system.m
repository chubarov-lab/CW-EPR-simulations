clc;
clear all;

% Load spectrum
addpath('S:\path')
[B_exp,S_exp,Params]=eprload('FileName.DTA');

% Magnetic field correction (central line shift)
% /10, G to mT conversion
B_exp = (B_exp/10)+0;

% Frequency and the field
Exp.mwFreq = Params.MWFQ/1e9;
Exp.Range = [min(B_exp) max(B_exp)];
Exp.nPoints = length(S_exp);

%% Spin system (for nitroxide/nitroxyl radical with different g);
% g and A tensor (14N hyperfine coupling)
Exp.ModAmp=0.15;

% System 1 
Sys.S = 1/2;
gx = 2.0085;
gy = 2.006;
gz = 2.002;
Sys.g = [gx gy gz];
Sys.Nucs = '14N';
Ax = 13.0;
Ay = 13.0;
Az = 95.0;
Sys.A = [Ax Ay Az];

% Rotational сorrelation time, log10(tau); tau [s]
Sys.logtcorr = -8.05;
% use in case of anisotropy of tau
%Sys.logtcorr = [-8.11 -9.28 -8.51];
corr_time = 10.^Sys.logtcorr;

% Linewidth (mT)
Sys.lw = 0.1;

% System 2
Sys2.S = 1/2;
gx = 2.008;
gy = 2.006;
gz = 2.002;
Sys2.g = [gx gy gz];
Sys2.Nucs = '14N';
Ax = 15.0;
Ay = 15.0;
Az = 95.0;
Sys2.A = [Ax Ay Az];

% Rotational сorrelation time, log10(tau); tau [s]
Sys2.logtcorr = -9.3;
corr_time2 = 10^(Sys2.logtcorr);

% Linewidth (mT)
Sys2.lw = 0.1;

% Relative weight of the second spectral component 
% not directly the spin population!
Sys2.weight = 0.01;
Sys.weight = 1 - Sys2.weight;
%% Variation of values for simulation
SysVary = struct();
SysVary.g=[0.0005 0.00051 0.00051];
SysVary.A = [5 5 5];
SysVary.logtcorr = 0.8;
% use in case of anisotropy of tau
%SysVary.logtcorr=[0.5 0.5 0.5];

Sys2Vary = struct();
Sys2Vary.g=[0.0002 0.0001 0.0001];
Sys2Vary.logtcorr = 0.5;
Sys2Vary.A = [3 3 3];
Sys2Vary.weight = 0.1;

esfit(S_exp, @chili, { {Sys, Sys2}, Exp }, { {SysVary, Sys2Vary} })
%% 
% CHILI Simulation (e.g., for slow-motion regime in solution)
[B_sim,S_sim] = chili({Sys, Sys2},Exp); 
%% Report
disp(['Correlation time 1 (ns): ', num2str(corr_time*1e9, '%.2f')]);
disp(['Сorrelation time 2 (ns): ', num2str(corr_time2*1e9, '%.2f')]);

% Change Title
sampleName = "Title2";

figure(1), clf;
hold on
plot(B_sim,S_sim/max(S_sim), 'r')
plot(B_exp,S_exp/max(S_exp), 'b')
t = sampleName + "; tau_c (ns) = " + ...
    join(compose('%.2f', [corr_time, corr_time2]*1e9), ", ");
title(t);
xlim([336 352])
ylim([-1.05 1.05])
legend('Simulation', 'Experimental spectrum')
xlabel('B field (mT)')
ylabel('Normalized intensity')

% Save experimental data and simulation to a text file
exp_data = [B_exp, S_exp/max(S_exp)];
sim_data = [B_sim, S_sim/max(S_sim)];
writematrix(exp_data, sampleName + ".txt", 'Delimiter', 'tab');
writematrix(sim_data, sampleName + "_simulated.txt", 'Delimiter', 'tab');

% Save as vector .PDF and .tif
exportgraphics(gcf, sampleName + ".pdf", 'ContentType', 'vector');
exportgraphics(gcf, sampleName + ".tif", 'Resolution', 600);