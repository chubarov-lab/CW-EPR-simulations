clc;
clear all;

% Load spectrum
addpath('S:\path');
[B_exp, S_exp, Params] = eprload('FileName.DTA');
% Magnetic field correction (central line shift)
% /10, G to mT conversion
B_exp = (B_exp/10)+0.21452;

% Frequency and the field
Exp.mwFreq = Params.MWFQ/1e9;
Exp.Range = [min(B_exp) max(B_exp)];

% Spin system (for nitroxide/nitroxyl radical with different g);
% g and A tensor (14N hyperfine coupling)
Sys.S = 1/2;
gx = 2.008;
gy = 2.006;
gz = 2.002;
Sys.g = [gx gy gz];

Sys.Nucs = '14N';
Ax = 15.0; 
Ay = 15.0;
Az = 95.0;
Sys.A = [Ax Ay Az];

% Rotational сorrelation time, log10(tau); tau [s]
Sys.logtcorr = -8.61;
% use in case of anisotropy of tau
%Sys.logtcorr = [-8.5675 -9.0942 -7.2802];
corr_time = 10.^Sys.logtcorr;

% Linewidth (mT)
Sys.lw = 0.10;

% Fitting parameters
SysVary.g=[0.0002 0.0001 0.0001];
SysVary.A=[5 5 5];
SysVary.logtcorr=0.8;
% use in case of anisotropy of tau
% SysVary.logtcorr=[0.6 0.6 0.6];

% CHILI Simulation (e.g., for slow-motion regime in solution)
[B_sim,S_sim] = chili(Sys,Exp);
B_sim = transpose(B_sim);
S_sim = transpose(S_sim);

%% Calculation central line shift, put into line 9
[~, idx_max_exp] = max(S_exp);
[~, idx_max_sim] = max(S_sim);
delta_B = B_sim(idx_max_sim) - B_exp(idx_max_exp);
disp(['Central line shift (mT): ', num2str(delta_B, '%.5f')]);
%% Approximate linewidth / Sys.lw calculation (to start with), put into line 36
S_norm = S_sim / max(S_sim);           
[~, idx_max] = max(S_norm);
N = 5;
min_left  = min(S_norm(max(idx_max-N,1):idx_max));
min_right = min(S_norm(idx_max:min(idx_max+N,length(S_norm))));
peak_to_peak = 2 * max([S_norm(idx_max)-min_left, S_norm(idx_max)-min_right]);
disp(['Central line linewidth (mT): ', num2str(peak_to_peak, '%.3f')]);
line=peak_to_peak/12; 
disp(['Approximate Sys.lw (mT): ', num2str(line,'%.2f')]);
%% Report
disp(['log correlation time: ', num2str(Sys.logtcorr)]);
corr_time_ns = corr_time * 1e9;
disp("Correlation time (ns): " + ...
    join(compose('%.2f', corr_time_ns), ", "));
disp(sprintf('g: %.4f %.4f %.4f', gx, gy, gz));
disp(sprintf('A (MHz): %.2f %.2f %.2f', Ax, Ay, Az));
% Convert hyperfine coupling from MHz to mT using the corresponding g-tensor values
magnetonB_over_h = 13.99624555; % GHz/T
A_mT = Sys.A ./ (Sys.g * magnetonB_over_h);
Ax_mT = A_mT(1);
Ay_mT = A_mT(2);
Az_mT = A_mT(3);
disp(sprintf('A (mT): %.3f %.3f %.3f', Ax_mT, Ay_mT, Az_mT));

% Change Title
sampleName = "Title";

figure(1), clf;
hold on
plot(B_sim,S_sim/max(S_sim), 'r')
plot(B_exp,S_exp/max(S_exp), 'b')
t = sampleName + "; \tau_c (ns) = " + join(compose('%.1f', corr_time*1e9), ", ");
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

esfit(S_exp,@chili,{Sys,Exp},{SysVary})