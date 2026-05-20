function y = linear_convolution_fft(x, h)
    x = x(:)'; 
    h = h(:)';
    
    N = length(x) + length(h) - 1;
    
    X = fft([x, zeros(1, N - length(x))], -1);
    H = fft([h, zeros(1, N - length(h))], -1);
    
    Y = X .* H;
    y = real(fft(Y, 1));
endfunction
