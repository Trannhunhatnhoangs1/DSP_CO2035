clc;
clear;

// Original signal
n = -2:1;
x = [1 -2 3 6];

// ================== a) y1(n) = x(-n) ==================
figure(1);

n1 = -1:2;
y1 = x($:-1:1);

subplot(2,1,1);
plot2d3(n, x, style=5);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(2,1,2);
plot2d3(n1, y1, style=5);
title("y1(n) = x(-n)");
xlabel("n");
ylabel("y1(n)");


// ================== b) y2(n) = x(n+3) ==================
figure(2);

n2 = -5:-2;
y2 = x;

subplot(2,1,1);
plot2d3(n, x, style=5);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(2,1,2);
plot2d3(n2, y2, style=5);
title("y2(n) = x(n+3)");
xlabel("n");
ylabel("y2(n)");


// ================== c) y3(n) = 2x(-n-2) ==================
figure(3);

n3 = -3:0;
y3 = 2 * x($:-1:1);

subplot(2,1,1);
plot2d3(n, x, style=5);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(2,1,2);
plot2d3(n3, y3, style=5);
title("y3(n) = 2x(-n-2)");
xlabel("n");
ylabel("y3(n)");
