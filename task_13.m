clc;            % (clear command window)
clear;          % (clear workspace)
close all; 

%part 1
array = [-2 0 0; -1 0 0; 0 0 0; 1 0 0; 2 0 0];
directions = [30, 0;  35, 0 ;  90, 0];
Z = my_pattern(array);
plot2d3d(Z,0:180,0,'gain in dB','initial pattern');

%part 2
S = spv(array, directions);
Rmm = eye(3,3);
sigma2 = 0.0001; 
Rxx_theoretical = S * Rmm * S' + sigma2 * eye(5,5);

%part 3
Nsnap = 250;
M = (randn(3, Nsnap) + 1j*randn(3, Nsnap)) / sqrt(2);
X = S * M + sqrt(sigma2) * (randn(5, Nsnap) + 1j*randn(5, Nsnap)) / sqrt(2);
Rxx_practical = (X * X') / Nsnap;
eig_values_practical = eig(Rxx_practical);
eig_values_practical_sorted = sort(eig_values_practical, 'descend');

% 
[kAIC, kMDL, AICvals, MDLvals] = aic_mdl_estimate(Rxx_practical, Nsnap);

fprintf('Estimated sources by AIC = %d\n', kAIC);
fprintf('Estimated sources by MDL = %d\n', kMDL);

% 
% k_range = 0:(size(Rxx_practical,1)-1);
% figure;
% plot(k_range, AICvals, '-o', 'LineWidth',1.2); hold on;
% plot(k_range, MDLvals, '-s', 'LineWidth',1.2);
% xlabel('Number of sources k'); ylabel('Criterion value');
% legend('AIC','MDL'); grid on;
% title('AIC and MDL vs model order');
% xlim([0 k_range(end)]);