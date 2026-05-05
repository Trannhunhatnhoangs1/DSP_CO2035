clc;
clear;

// Trục tần số
w = linspace(-%pi, %pi, 1000);

H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));


figure();

// Biên độ
subplot(2,1,1);
plot(w, abs(H), 'r', 'LineWidth', 2);
title("Phổ biên độ của H(\omega)");
xlabel("\omega (rad/mẫu)");
ylabel("|H(\omega)|");
xgrid(1);
a = gca(); a.box = "on";

// Pha
subplot(2,1,2);
plot(w, atan(imag(H), real(H)), 'r', 'LineWidth', 2);
title("Phổ pha của H(\omega)");
xlabel("\omega (rad/mẫu)");
ylabel("Pha (rad)");
xgrid(1);
a = gca(); a.box = "on";
