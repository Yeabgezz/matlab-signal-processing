% Extracted from MATLAB Live Script (.mlx) for archival
%Yeabsra Gezahgne
%

% Step 1: Audio Frequency Analysis
% Read the audio file into an array and get the sampling frequency Fs
[x, Fs] = audioread('noisyaudio.wav');

% Step 1b: Calculate and plot the magnitude of the DFT of the audio sample vs frequency

% Calculate the DFT of the audio sample
N = length(x);
X = fft(x);

% Create a frequency vector for the DFT plot
f = linspace(0, Fs, N);

% Plot the magnitude of the DFT vs frequency
plot(f, abs(X));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Magnitude of DFT of Noisy Audio');


% Step 2: Filter Design
% Define the desired frequencies in Hz
fp = 2000; % End of passband frequency
fs = 2500; % Beginning of stopband frequency

% Normalize the frequencies
wp = 2*pi*fp/Fs; % End of passband digital frequency
ws = 2*pi*fs/Fs; % Beginning of stopband digital frequency

% Calculate the Butterworth cutoff frequency
N = 8; % Filter order
A_min = 40; % Minimum stopband attenuation in dB
delta_omega = ws - wp; % Transition bandwidth
Omega_c = wp + delta_omega / (2 * tanh(0.5 * log(10^(0.1*A_min) - 1) / N));

% Convert the analog cutoff frequency to the digital domain
omega_c = 2 * Fs * tan(Omega_c / (2 * Fs));

% Step 3: Filter Implementation
% Design a digital Butterworth lowpass filter
Wn = omega_c / pi; % Cutoff frequency as a percentage of pi
[b, a] = butter(N, Wn);

% Apply the filter to the original noisy audio sample
y_filtered = filter(b, a, x);

%Analyze Filtered Audio
% Calculate the DFT of the filtered audio sample and plot the magnitude vs frequency
Y_filtered = fft(y_filtered);
L = length(Y_filtered);
magY_filtered = 2*abs(Y_filtered(1:L/2+1))/L;
plot(f,magY_filtered)
title('Magnitude of DFT of Filtered Audio Sample')
xlabel('Frequency (Hz)')
ylabel('Magnitude')

% Compare the DFT plots of the unfiltered audio and filtered audio
figure
subplot(2,1,1)
magY = 2*abs(X(1:N/2+1))/N;
plot(f, magY)
title('DFT of Unfiltered Audio')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
subplot(2,1,2)
plot(f, magY_filtered)
title('DFT of Filtered Audio')
xlabel('Frequency (Hz)')
ylabel('Magnitude')

% Listen to the original audio and filtered audio
sound(x, Fs) % Original audio
pause(length(x)/Fs) % Pause between sounds
sound(y_filtered, Fs) % Filtered audio

% Write the filtered audio to 'filteredaudio.wav' using the same sampling frequency
audiowrite('filteredaudio.wav', y_filtered, Fs);

