clc;
clear;
close;

format(7);

A = 3;
f = 50;
Fs = 300;
Ts = 1/Fs;
Delta = 0.1;

// =========================
// x_a(t)
// =========================
T = 1/f;
t = 0:0.0001:5*T;
xa = A*sin(2*%pi*f*t);

// =========================
// x(n)
// =========================
N0 = 6;                 
n = 0:(5*N0-1);
xn = A*sin(2*%pi*f*n*Ts);

// =========================
// x_q(n)
// =========================
xq = Delta * fix(xn/Delta);

// =========================
// IN KẾT QUẢ
// =========================
disp("x_n:")
disp(xn)

disp("Chu ky roi rac N0 cua x(n) la:")
disp(N0)

disp("x_q_n:")
disp(xq)

// =========================
// VẼ ĐỒ THỊ
// =========================
figure(1);
clf();
set(gcf(), "figure_size", [900, 700]);

// ---- x_a(t)
subplot(3,1,1)
plot(t, xa, "b")
title("Analog signal x_a(t)")
xlabel("Time (s)")
ylabel("Amplitude")
xgrid()

// ---- x(n)
subplot(3,1,2)
plot2d3(n, xn, style=2)
title("Discrete signal x(n)")
xlabel("n")
ylabel("Amplitude")
xgrid()

// ---- x_q(n)
subplot(3,1,3)
plot2d3(n, xq, style=5)
title("Quantized signal x_q(n)")
xlabel("n")
ylabel("Amplitude")
xgrid()
