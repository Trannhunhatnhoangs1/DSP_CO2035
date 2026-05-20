function y=circular_conv_direct(g, h)
    N = length(g);
    y = zeros(1, N);
    for n = 0:N-1
        sum_val = 0;
        for m = 0:N-1
            idx = pmodulo(n - m, N) + 1; 
            sum_val = sum_val + g(m + 1) * h(idx);
        end
        y(n + 1) = sum_val;
    end
endfunction
function y=circular_conv_fft(g, h)
    G = fft(g);
    H = fft(h); 
    Y = G .* H;
    y = real(ifft(Y));
endfunction

g = [1,1,2,2];
h = [0,1,2,3];
n_axis = 0:length(g)-1;

y_direct = circular_conv_direct(g, h);
y_fft = circular_conv_fft(g, h);

printf("Kết quả chập vòng trực tiếp: "); disp(y_direct);
printf("Kết quả chập vòng qua FFT:   "); disp(y_fft);

clf(); 
// Đồ thị g[n]
subplot(3, 1, 1);
plot2d3('gnn', n_axis, g, 5);
gca().data_bounds = [0, 0; 3, 5]; 
xtitle("Tín hiệu g[n]", "n", "Biên độ");

// Đồ thị h[n]
subplot(3, 1, 2);
plot2d3('gnn', n_axis, h, 5); 
gca().data_bounds = [0, 0; 3, 5];
xtitle("Tín hiệu h[n]", "n", "Biên độ");

// Đồ thị y[n]
subplot(3, 1, 3);
plot2d3('gnn', n_axis, y_fft, 5); 
max_y = max(y_fft) + 2; 
gca().data_bounds = [0, 0; 3, max_y]; 
xtitle("Kết quả chập vòng y[n]", "n", "Biên độ");
