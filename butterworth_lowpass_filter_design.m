% Yeabsra Gebremeskel 
% 
% Analog Butterworth lowpass filter design and bilinear transformation

% Step 1: Determine digital filter specifications
delta_p = 0.01;   % Passband ripple
omega_p = 0.6*pi; % Passband edge frequency

omega_s = 0.8*pi; % Stopband edge frequency
delta_s = 0.0001; % Stopband attenuation

% Step 2: Calculate filter coefficients k_s and k_p
A = -20*log10(delta_p);
epsilon = sqrt(10^(0.1*A)-1);
delta = sqrt(delta_s);
k_s = omega_s/((1/delta)-1);
k_p = omega_p/((1/epsilon)-1);

% Step 3: Determine analog frequencies
omega_c = sqrt(k_p*k_s);
omega_c_prime = 2*atan(sqrt((1-delta)/(1+delta))*tan(omega_c/2));

% Step 4: Determine filter parameters
N = ceil(log10((10^(A/10)-1)/(10^(delta_s/10)-1))/(2*log10(tan(omega_p/2)/tan(omega_s/2))));
if mod(N,2) == 1 % Make N even
    N = N + 1;
end
k = 1:1:N/2;
p = -sinh(pi*k/(2*N))./sin(pi*k/(2*N))*sin(omega_c_prime);
s = omega_c_prime*ones(1,N/2);

% Step 5: Convert to digital filter coefficients using bilinear transformation
[num,den] = bilinear(p,s,1/T);

% Step 6: Apply digital filter to input signal
T = 0.01; % Sampling period
t = 0:T:10;
x = 2*sin(0.5*t) + 2*sin(0.2*t);
y = filter(num,den,x);

% Step 7: Plot input signal and filßtered output signal
subplot(2,1,1);
plot(t,x);
title('Input signal');
xlabel('Time (s)');
ylabel('Amplitude');
subplot(2,1,2);
plot(t,y);
title('Filtered output signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Step 8: Plot frequency response of digital filter
omeg = linspace(0,pi/T,1000);
h = freqz(num,den,omeg,T);
mag = 20*log10(abs(h));
phase = unwrap(angle(h));
subplot(2,1,1);
plot(omeg,mag);
title('Frequency response of digital filter (dB)');
ylabel('Magnitude');
subplot(2,1,2);
plot(omeg,phase);
ylabel('Phase');
xlabel('Digital frequency (rad/sample)');
