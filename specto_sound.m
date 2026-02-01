%% ================================================================
%   PERFECT AUDIO RECONSTRUCTION (USES SAVED PHASE)
%% ================================================================
clear; close all; clc;

%% === Load spectrogram data ===
load('spectrogram_data.mat');

%% === Reconstruct complex spectrogram ===
S_complex = S_mag .* exp(1i * S_phase);

%% === ISTFT (manual overlap-add) ===
hop = windowSize - overlap;
numFrames = size(S_complex, 2);
sigLength = (numFrames - 1) * hop + windowSize;

x_recon = zeros(sigLength,1);
wsum = zeros(sigLength,1);

for frame = 1:numFrames
    specFrame = S_complex(:, frame);
    
    % Full FFT spectrum
    specFull = [specFrame; flipud(conj(specFrame(2:end-1)))];
    
    frameSignal = real(ifft(specFull));
    frameSignal = frameSignal(1:windowSize);
    
    pos = (frame-1)*hop + (1:windowSize);
    
    x_recon(pos) = x_recon(pos) + frameSignal .* win;
    wsum(pos) = wsum(pos) + win.^2;
end

x_recon = x_recon ./ (wsum + 1e-6);

%% === Normalize and save ===
x_recon = x_recon / max(abs(x_recon));
audiowrite('reconstructed_perfect.wav', x_recon, fs);

disp('Perfect audio reconstructed: reconstructed_perfect.wav');
