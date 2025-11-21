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

Rmm = [1 1 0;
       1 1 0;
       0 0 1];

sigma2 = 0.0001; 
Rxx_theoretical = S * Rmm * S' + sigma2 * eye(5,5);

%part 3
% load Xaudio\Xaudio.mat;
% load Ximage\Ximage.mat;
% soundsc(real(X_au(2,:)),11025);
% displayimage(X_im(2,:),image_size,201,'The received signal at the 2nd antenna');
% Rxx_au=X_au*X_au'/length(X_au(1,:));
% Rxx_im=X_im*X_im'/length(X_im(1,:));

%part 4
directions=[];
Rmm=[];
S=[];
sigma2=[];

%part 5.1
eig_values = eig(Rxx_theoretical);
eig_values_sorted = sort(eig_values, 'descend');

% %part 5.3
% eig_values_au = eig(Rxx_au);
% eig_values_au_sorted = sort(eig_values_au, 'descend');
% 
% eig_values_im = eig(Rxx_im);
% eig_values_im_sorted = sort(eig_values_im, 'descend');

%part 6
% Sd = spv(array,[90,0]);
% alpha = 1 / (Sd' * (Rxx_theoretical \ Sd));
% Wopt= alpha*inv(Rxx_theoretical)*Sd;
% Z6 = my_pattern(array, Wopt);
% plot2d3d(Z6,0:180,0,'gain in dB','W-H  array pattern');

%part 7
%part 8

%part 9
[Z,theta] = music(array, Rxx_theoretical, 3);
Z = abs(Z);
plot2d3d(Z,[0:180],0,'dB', 'MuSIC spectrum');

% %part 10
% Z_au = music(array, Rxx_au, 3);
% Z_au = abs(Z_au);
% plot2d3d(Z_au,[0:180],0,'dB', 'MuSIC spectrum audio');
% 
% Z_im = music(array, Rxx_im, 3);
% Z_im = abs(Z_im);
% plot2d3d(Z_im,[0:180],0,'dB', 'MuSIC spectrum image');

% part 11
numof_subarray = 5 - 4 + 1;
Rxx_smooth = SM(numof_subarray,4,Rxx_theoretical);

eig_values_SM = eig(Rxx_smooth);
eig_values_SM_sorted = sort(eig_values_SM, 'descend');

[Z_SM,theta]= music_SM(array, Rxx_smooth, 3, 4);
Z_SM = abs(Z_SM);
plot2d3d(Z_SM,[0:180],0,'dB', 'MuSIC spectrum');