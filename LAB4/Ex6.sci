clc;
clear;
close;

x = [1  2 -3 2 1];
h = [1  0 -1];

Nx = length(x);
Nh = length(h);
Ny = Nx + Nh - 1;


// Folding and Shifting  

y1 = zeros(1, Ny);

for n = 1:Ny
    sum_val = 0;
    
    for k = 1:Nx
        idx = n - k + 1;
        if (idx >= 1 & idx <= Nh) then
            sum_val = sum_val + x(k) * h(idx);
        end
    end
    y1(n) = sum_val;
end

// Matrix method
H = zeros(Ny, Nx);

for i = 1:Ny
    for j = 1:Nx
        idx = i - j + 1;
        if (idx >= 1 & idx <= Nh) then
            H(i,j) = h(idx);
        end
    end
end

y2 = H * x';

//  Energy
Ex = sum(x.^2);
Ey = sum(y1.^2);

disp("=== Folding & Shifting ===");
disp(y1);

disp("=== Matrix method ===");
disp(y2');

disp("=== Energy ===");
disp("E_x = "), disp(Ex);
disp("E_y = "), disp(Ey);

clf();
scf(0);
f = gcf();
f.figure_size = [800,600];
ny = 0:(Ny-1);

subplot(3,1,1);
plot2d3(ny, y1,style=5);
title("y(n) - Folding & Shifting");
xlabel("n"); ylabel("Amplitude");

subplot(3,1,2);
plot2d3(ny, y2',style = 5);
title("y(n) - Matrix Method");
xlabel("n"); ylabel("Amplitude");

subplot(3,1,3);
bar([1 2], [Ex Ey]);
xtitle("Energy Comparison (Ex vs Ey)");
