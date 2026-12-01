clc;
clear all;

% Load spectrum
addpath('S:\path')
[B_exp,S_exp,Params]=eprload('FileName.DTA');
% Magnetic field correction (central line shift)
% /10, G to mT conversion
B_exp = (B_exp/10)+0.23;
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
Ax = 13.0;
Ay = 13.0;
Az = 95.0; 
Sys.A = [Ax Ay Az];

% Rotational сorrelation time, log10(tau); tau [s]
Sys.logtcorr = -8.81;

% Linewidth (mT)
Sys.lw = 0.10; 

% Fitting parameters
SysVary.g=[0.0002 0.0001 0.0001];
SysVary.A=[10 10 0];
SysVary.logtcorr=0.8;

% CHILI Simulation (e.g., for slow-motion regime in solution)
[B_sim,S_sim] = chili(Sys,Exp);
B_sim = transpose(B_sim);
S_sim = transpose(S_sim);

figure(1), clf;
hold on
plot(B_sim,S_sim/max(S_sim), 'r')
plot(B_exp,S_exp/max(S_exp), 'b')
xlim([336 352])
ylim([-1.05 1.05])
legend('Simulaton', 'Experimental spectrum')
xlabel('B field (mT)')
ylabel('Normalized intensity')

esfit(S_exp,@chili,{Sys,Exp},{SysVary})