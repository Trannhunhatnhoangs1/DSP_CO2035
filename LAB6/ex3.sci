clc;
clear;
w = linspace(0, 2*%pi, 1000);

//////////////////////////
// ===== Câu a =====
//////////////////////////
a = 0.1;
X1 = 1 ./ (1 - a*exp(-%i*w));

figure();

// Amplitude
subplot(2,1,1);
plot(w, abs(X1), 'r', 'LineWidth', 2);
title("Amplitude Spectrum of x1(n) = 0.1^n u(n)");
xlabel("Omega (rad/sample)");
ylabel("|X1(w)|");
xgrid(1);
a = gca(); a.box = "on";

subplot(2,1,2);
plot(w, atan(imag(X1), real(X1)), 'r', 'LineWidth', 5);
title("Phase Spectrum of x1(n)");
xlabel("Omega (rad/sample)");
ylabel("∠X1(w) [radians]");
xgrid(1);
a = gca(); a.box = "on";


//////////////////////////
// ===== Câu b =====
//////////////////////////
X2 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);

figure();

// Amplitude
subplot(2,1,1);
plot(w, abs(X2), 'r', 'LineWidth', 2);
title("Amplitude Spectrum of x2(n) = δ(n)+δ(n-1)+δ(n-2)+δ(n-3)");
xlabel("Omega (rad/sample)");
ylabel("|X2(w)|");
xgrid(1);
a = gca(); a.box = "on";

subplot(2,1,2);
plot(w, atan(imag(X2), real(X2)), 'r', 'LineWidth', 5);
title("Phase Spectrum of x2(n)");
xlabel("Omega (rad/sample)");
ylabel("∠X2(w) [radians]");
xgrid(1);
a = gca(); a.box = "on";
