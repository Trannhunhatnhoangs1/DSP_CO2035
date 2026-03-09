function Ex2()
    n = -5:5;
    msignal = bool2s(n >= 0);
    plot2d3(n, msignal)
endfunction

function Ex3()
    n = -5:5;
    msignal = bool2s(n == 0);
    plot2d3(n, msignal)
endfunction

function Ex4()
    n = -5:5;
    msignal = bool2s(n >= 0).* n;
    plot2d3(n, msignal);
endfunction
Ex2()
//Ex3()
//Ex4()
