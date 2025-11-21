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
load Xaudio\Xaudio.mat;
load Ximage\Ximage.mat;
% soundsc(real(X_au(2,:)),11025);
% displayimage(X_im(2,:),image_size,201,'The received signal at the 2nd antenna');
Rxx_au=X_au*X_au'/length(X_au(1,:));
Rxx_im=X_im*X_im'/length(X_im(1,:));

%part 4
directions=[];
Rmm=[];
S=[];
sigma2=[];

%part 5.1
eig_values = eig(Rxx_theoretical);
eig_values_sorted = sort(eig_values, 'descend');

%part 5.3
eig_values_au = eig(Rxx_au);
eig_values_au_sorted = sort(eig_values_au, 'descend');

eig_values_im = eig(Rxx_im);
eig_values_im_sorted = sort(eig_values_im, 'descend');

%part 6
% Sd = spv(array,[90,0]);
% alpha = 1 / (Sd' * (Rxx_theoretical \ Sd));
% Wopt= alpha*inv(Rxx_theoretical)*Sd;
% Z6 = my_pattern(array, Wopt);
% plot2d3d(Z6,0:180,0,'gain in dB','W-H  array pattern');

%part 7
%part 8

% %part 9
[Z,theta] = music(array, Rxx_theoretical, 3);
Z = abs(Z);
plot2d3d(Z,[0:180],0,'dB', 'MuSIC spectrum');

%part 10
[Z_au,theta]= music(array, Rxx_au, 3);
Z_au = abs(Z_au);
plot2d3d(Z_au,[0:180],0,'dB', 'MuSIC spectrum audio');

[Z_im,theta]= music(array, Rxx_im, 3);
Z_im = abs(Z_im);
plot2d3d(Z_im,[0:180],0,'dB', 'MuSIC spectrum image');

% %part 12.1_audio
% Sd = spv(array,[90,0]);
% alpha_au = 1 / (Sd' * (Rxx_au \ Sd));
% Wopt_au= alpha_au*inv(Rxx_au)*Sd;
% % Wopt_au= inv(Rxx_au)*Sd;
% Z12_au = my_pattern(array, Wopt_au);
% plot2d3d(Z12_au,0:180,0,'gain in dB','W-H  array pattern');
% 
% yt_au = Wopt_au'*X_au;
% soundsc(real(yt_au),11025);
% 
% %part 12.2_image
% Sd = spv(array,[90,0]);
% alpha_im = 1 / (Sd' * (Rxx_im \ Sd));
% Wopt_im= alpha_im*inv(Rxx_im)*Sd;
% % Wopt_au= inv(Rxx_au)*Sd;
% Z12_im = my_pattern(array, Wopt_im);
% plot2d3d(Z12_im,0:180,0,'gain in dB','W-H  array pattern');
% 
% yt_im = Wopt_im'*X_im;
% displayimage(yt_im,image_size,202,'The received signal at at o/p of W-H beamformer');

% part 12.3
[pk, locs] = findpeaks(Z, 'MinPeakProminence', 10);
DOA_est = sort(theta(locs));
DOA_est_full = [DOA_est(:), zeros(length(DOA_est), 1)];

S = spv(array, DOA_est_full);
Sd = S(:, 3);
Sj = S(:, [1 2]);
w_superresolution = projection_beamformer(Sd,Sj);
Z12_3_theoretical = my_pattern(array, w_superresolution);
plot2d3d(Z12_3_theoretical,0:180,0,'gain in dB','superresolution array pattern');

% f = [0; 0; 1];
% % f = [0; 1; 0];
% % f = [1; 0; 0];
% W_lcmv_theoretical = beamformer(Rxx_theoretical, S, f);
% Z12_3_theoretical = my_pattern(array, W_lcmv_theoretical);
% plot2d3d(Z12_3_theoretical,0:180,0,'gain in dB','LCMV array pattern');

% % part 12.3_im
[pk, locs] = findpeaks(Z_im, 'MinPeakProminence', 10);
DOA_est_im = sort(theta(locs));
DOA_est_full_im = [DOA_est_im(:), zeros(length(DOA_est_im), 1)];

S = spv(array, DOA_est_full_im);
Sd_im = S(:, 3);
Sj_im = S(:, [1 2]);
w_im_superresolution = projection_beamformer(Sd_im,Sj_im);
w_im_superresolution = w_im_superresolution / (Sd_im' * w_im_superresolution);
Z12_3_im = my_pattern(array, w_im_superresolution);
plot2d3d(Z12_3_im,0:180,0,'gain in dB','superresolution_im array pattern');

yt_superresolution_im = w_im_superresolution'*X_im;
displayimage(yt_superresolution_im,image_size,202,'The received signal at at o/p of superresolution beamformer');

% % f = [0; 0; 1];
% % f = [0; 1; 0];
% f = [1; 0; 0];
% W_lcmv_im = beamformer(Rxx_im, S, f);
% Z12_3_im = my_pattern(array, W_lcmv_im);
% plot2d3d(Z12_3_im,0:180,0,'gain in dB','LCMV_im array pattern');
% 
% yt_LCMV_im = W_lcmv_im'*X_im;
% displayimage(yt_LCMV_im,image_size,202,'The received signal at at o/p of LCMV beamformer');