clc;
clear;

n = -1:1;
x = [1 3 -2];
x_rev = x($:-1:1);

// Even 
xe = (x + x_rev)/2;

// Odd 
xo = (x - x_rev)/2;

subplot(3,1,1);
plot2d3(n, x,style=3);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(3,1,2);
plot2d3(n, xe,style=3);
title("Even component xe(n)");
xlabel("n");
ylabel("xe(n)");

subplot(3,1,3);
plot2d3(n, xo,style=3);
title("Odd component xo(n)");
xlabel("n");
ylabel("xo(n)");
