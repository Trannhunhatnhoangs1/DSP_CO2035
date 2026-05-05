clc;
clear;

// Trục tần số
w = linspace(-%pi, %pi, 1000);

// X(w)
X = 1 ./ (1 - 0.5*exp(-%i*w));

// H(w)
H = 1 + exp(-%i*w);

// Y(w)
Y = H .* X;
figure();

// Biên độ
subplot(2,1,1);
plot(w, abs(Y), 'r', 'LineWidth', 2);
title("Amplitude Spectrum of Y(\omega)");
xlabel("\omega");
ylabel("|Y(\omega)|");
xgrid(1);
a = gca(); a.box = "on";

// Pha
subplot(2,1,2);
plot(w, atan(imag(Y), real(Y)), 'r', 'LineWidth', 2);
title("Phase Spectrum of Y(\omega)");
xlabel("\omega");
ylabel("Phase (rad)");
xgrid(1);
a = gca(); a.box = "on";
