clc;
clear;
//Ex1
function [yn, yorigin] = delay (xn, xorigin, k)
   yn = xn;
   yorigin = xorigin - k;
   nx = (1:length(xn)) - xorigin; 
   ny = (1:length(yn)) - yorigin;
   
   clf;
   
   subplot(2, 1, 1);
   plot2d3(nx, xn, style=2);
   xtitle("tin hieu x(n)", "n", "x(n)");
   
   subplot(2, 1, 2);
   plot2d3(ny, yn, style = 5);
   xtitle("tin hieu delay y(n)", "n", "y(n)");
endfunction


//Ex2
function [yn, yorigin] = advance(xn, xorigin, k)

    yn = xn;
    yorigin = xorigin + k;

    n = -(xorigin-1):(length(xn)-xorigin);
    ny = -(yorigin-1):(length(yn)-yorigin);

    clf();

    subplot(2,1,1);
    plot2d3(n, xn,style =5);
    title("x(n)");
    xlabel("n");
    ylabel("Amplitude");

    subplot(2,1,2);
    plot2d3(ny, yn,style =5);
    title("y(n) = x(n+1)");
    xlabel("n");
    ylabel("Amplitude");
    disp("yorigin:");
    disp(yorigin);

    disp("yn:");
    disp(yn);
endfunction
//Ex3
function [yn, yorigin] = fold (xn, xorigin)
    yn = flipdim(xn, 2);
    yorigin = length(xn) - xorigin + 1;
    nx = (1:length(xn)) - xorigin;
    ny = flipdim (-nx, 2);
    
    subplot(2, 1, 1);
    plot2d3(nx, xn, style = 2);
    xtitle("tin hieu goc x(n)", "n", "x(n)");
    
    subplot(2, 1, 2);
    plot2d3(ny, yn, style = 5);
    xtitle("tin hieu fold y(n)", "n", "y(n)");
    
endfunction

//Ex4
function [yn, yorigin] = add(x1n, x1origin, x2n, x2origin)

    start = min(-(x1origin-1), -(x2origin-1));
    endd = max(length(x1n)-x1origin, length(x2n)-x2origin);

    n = start:endd;

    y1 = zeros(1,length(n));
    y2 = zeros(1,length(n));

    for i=1:length(x1n)
        index = (-(x1origin-1)+(i-1)) - start +1;
        y1(index) = x1n(i);
    end

    for i=1:length(x2n)
        index = (-(x2origin-1)+(i-1)) - start +1;
        y2(index) = x2n(i);
    end

    yn = y1 + y2;
    yorigin = 1 - start;
    clf();
    subplot(3,1,1);
    plot2d3(n,y1,style =5);
    title("x1(n)");
    subplot(3,1,2);
    plot2d3(n,y2,style =5);
    title("x2(n)");
    subplot(3,1,3);
    plot2d3(n,yn,style =5);
    title("y(n)=x1(n)+x2(n)");
    disp("yorigin:");
    disp(yorigin);
    disp("yn:");
    disp(yn);
endfunction
//Ex5
function [yn, yorigin] = multi(x1n, x1origin, x2n, x2origin)
    //tinh pham vi ket qua
    n1_start = 1 - x1origin;
    n1_end = length(x1n) - x1origin;
    n2_start = 1 - x2origin;
    n2_end = length(x2n) - x2origin;
    n_start = min(n1_start, n2_start);
    n_end = max(n1_end, n2_end);
    yorigin = 1 - n_start;
    //tao vector thoi gian va vector ket qua
    n = n_start:n_end;
    yn = zeros(1, length(n));
    //nhan cac mau tin hieu
    for i = 1 : length(n)
        val1 = 0;
        val2 = 0;
        
        if (n(i) >= n1_start) & (n(i) <= n1_end) then
            idx1 = n(i) + x1origin;
            val1 = x1n(idx1);
        end
        
        if (n(i) >= n2_start) & (n(i) <= n2_end) then
            idx2 = n(i) + x2origin;
            val2 = x2n(idx2);
        end
        yn(i) = val1*val2;
    end
    
    clf;
    //hien thi ket qua
    subplot(3, 1, 1);
    plot2d3(n1_start:n1_end, x1n, style = 5);
    xtitle("tin hieu x1(n)", "n", "Amplitude");
    a = gca();
    
    subplot(3, 1, 2);
    plot2d3(n2_start:n2_end, x2n, style = 2);
    xtitle("tin hieu x2(n)", "n", "Amplitude");
    a = gca();
    
    subplot(3, 1, 3);
    plot2d3(n, yn, style = 3);
    xtitle("tin hieu tong y(n) = x1(n).x2(n)", "n", "Amplitude");
endfunction

//Ex6
function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)

    yn = conv(xn,hn);

    yorigin = xorigin + horigin -1;

    nx = -(xorigin-1):(length(xn)-xorigin);
    nh = -(horigin-1):(length(hn)-horigin);
    ny = -(yorigin-1):(length(yn)-yorigin);

    clf();

    subplot(3,1,1);
    plot2d3(nx,xn,style =5);
    title("x(n)");

    subplot(3,1,2);
    plot2d3(nh,hn,style =5);
    title("h(n)");

    subplot(3,1,3);
    plot2d3(ny,yn,style =5);
    title("y(n)=x(n)*h(n)");
    disp("yorigin:");
    disp(yorigin);

    disp("yn:");
    disp(yn);
endfunction
//Test
// Exercise 1,2,3 example
xn = [1 -2 3 6];
xorigin = 3;
k = 1;
//[yn1,yorigin1]= delay(xn,xorigin,k)
[yn2, yorigin2] = advance(xn, xorigin, k)
//[yn3,yorigin3]= fold(xn,xorigin,k)

// Exercise 4,5 example
//[yn4, yorigin4] = add([0 1 3 -2],1,[1 1 2 3],2)
//[yn5,yorigin5]= multi([0 1 3 -2],1,[1 1 2 3],2)

// Exercise 6 example
//xn = [0 1 3 -2];
//xorigin = 1;

//hn = [1 1 2 3];
//horigin = 2;

//[yn6, yorigin6] = convolution(xn, xorigin, hn, horigin)
