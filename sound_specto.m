%% ================================================================
%   PERFECT SPECTROGRAM GENERATOR (SAVES PHASE)
%% ================================================================
clear; close all; clc;

%% === Load audio ===
[x, fs] = audioread('wi.acc');
if size(x,2) == 2
    x = mean(x,2);
end

%% === Parameters ===
nfft = 2048;
windowSize = 1024;
overlap = 512;
win = hamming(windowSize,'periodic');

%% === STFT ===
[S, F, T] = spectrogram(x, win, overlap, nfft, fs);

S_mag = abs(S);
S_phase = angle(S);

%% === Save perfect spectrogram data ===
save('spectrogram_data.mat', 'S_mag', 'S_phase', 'fs', ...
     'nfft', 'windowSize', 'overlap', 'win');

%% === Create visualization image ===
S_img = 20*log10(S_mag + 1e-6);
S_img = mat2gray(S_img);

imwrite(S_img, 'spectrogram_image.png');

disp('Perfect spectrogram saved (image + mat).');
