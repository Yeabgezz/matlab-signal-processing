% Extracted from MATLAB Live Script (.mlx) for archival
%Name: Yeabsra Gebremeskel || ID: 

clc;
clear all;
close all;



User_Input = "Please enter the file (.wav)";
File_name = input(User_Input,'s');

[y,Fs] = readaudio(File_name);

fig=1;
N = length(y);
pow = abs(fft(y));
f = (Fs/N)*(0:N-1);

figure(fig)
plot(f,pow)
title('DTF Amplitude Spectrum')
xlabel('Frequency(Hz)')
ylabel('Power Frequency(dB/Hz)')
grid on
axis([600 1500 0 100])

[val,ind] = findpeaks(pow, f,'SortStr','descend','Npeaks',3);
hold on
plot(ind,val,'o','MarkerFaceColor','r','MarkerSize',5)

High_frequency = ((ind(1)/(1.0e+03))*1000);
Low_frequency = ((ind(3)/(1.0e+03))*1000);


if (Low_frequency <= 732.59) && (High_frequency <= 1270.91)
     fprintf('The sound corresponds to Key 1');
elseif (Low_frequency <= 732.59) && (High_frequency <= 1404.73)
    fprintf('The sound corresponds to Key 2');
elseif (Low_frequency <= 732.59) && (High_frequency <= 1553.04)
    fprintf('The sound corresponds to Key 3');
elseif (Low_frequency <= 809.96) && (High_frequency <= 1270.91)
    fprintf('The sound corresponds to Key 4');
elseif (Low_frequency <= 809.96) && (High_frequency <= 1404.73)
    fprintf('The sound corresponds to Key 5');
elseif (Low_frequency <= 809.96) && (High_frequency <= 1553.04)
    fprintf('The sound corresponds to Key 6');
elseif (Low_frequency <= 895.39) && (High_frequency <= 1270.91)
    fprintf('The sound corresponds to Key 7');
elseif (Low_frequency <= 895.39) && (High_frequency <= 1404.73)
    fprintf('The sound corresponds to Key 8');
elseif (Low_frequency <= 895.39) && (High_frequency <= 1553.04)
    fprintf('The sound corresponds to Key 9');
elseif (Low_frequency > 895.40) && (High_frequency <= 1270.91)
    fprintf('The sound corresponds to Key *');
elseif (Low_frequency > 895.40) && (High_frequency <= 1404.73)
    fprintf('The sound corresponds to Key 0');
elseif (Low_frequency > 895.40) && (High_frequency <= 1553.04)
    fprintf('The sound corresponds to Key #');
else
    fprintf('Could not determine the key.\n');
end




