% Extracted from MATLAB Live Script (.mlx) for archival
%Yeabsra Gebremeskel
%

% Step (a)
n = -20:20; % create array of integer indices

% Step (b)
u = (n >= 0); % create sequence equal to the unit step function

% Step (c)
x = (1/2) * n .* cos(2*pi*n/13) .* u; % form the sequence

% Step (d)
h = u - [0, 0, 0, u(1:end-3)]; % create sequence h[n]

% Step (e)
y = conv(x, h, 'same'); % find y[n] using conv( ) command

% Step (f)
figure; % create new figure

% Plot x[n]
subplot(2,2,1); % set subplot location
stem(n, x, 'r', 'LineWidth', 2); % plot x[n] using stem( ) command
title('x[n]'); % set plot title
xlabel('n'); % set x-axis label
ylabel('x[n]'); % set y-axis label

% Plot u[n]
subplot(2,2,2); % set subplot location
stem(n, u, 'g', 'LineWidth', 2); % plot u[n] using stem( ) command
title('u[n]'); % set plot title
xlabel('n'); % set x-axis label
ylabel('u[n]'); % set y-axis label

% Plot h[n]
subplot(2,2,3); % set subplot location
stem(n, h, 'b', 'LineWidth', 2); % plot h[n] using stem( ) command
title('h[n]'); % set plot title
xlabel('n'); % set x-axis label
ylabel('h[n]'); % set y-axis label

% Plot y[n]
subplot(2,2,4); % set subplot location
stem(n, y, 'm', 'LineWidth', 2); % plot y[n] using stem( ) command
title('y[n]'); % set plot title
xlabel('n'); % set x-axis label
ylabel('y[n]'); % set y-axis label

