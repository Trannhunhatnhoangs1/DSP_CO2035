x = [1, 2, -3, 2, 1];
h = [1, 0, -1, -1, 1];
N = length(x);
y = zeros(1, N);

//phuong phap shifting va folding
for n = 0:N-1
    for k = 0:N-1
        idx = pmodulo(n - k, N) + 1; // +1 vì Scilab bắt đầu từ index 1
        y(n+1) = y(n+1) + h(k+1) * x(idx);
    end
end
disp("Ket qua (Folding & Shifting):", y);

//phuong phap ma tran
H = zeros(N, N);
for i = 1:N
    for j = 1:N
        H(i, j) = h(pmodulo(i - j, N) + 1);
    end
end

y_matrix = H * x';
disp("Ket qua (Ma tran):", y_matrix');

clf();
n = 0:N-1;
Energy = y.^2; // Nang luong tuc thoi cua tin hieu ra

// Ve x(n)
subplot(3,1,1);
plot2d3(n, x, -4); 
xtitle("Tin hieu x(n)", "n", "Bien do");

// Ve y(n)
subplot(3,1,2);
plot2d3(n, y, -4);
xtitle("Tich chap tron y(n)", "n", "Bien do");

// Ve Nang luong
subplot(3,1,3);
plot2d3(n, Energy, -4);
xtitle("Nang luong tin hieu y(n)", "n", "Gia tri")
