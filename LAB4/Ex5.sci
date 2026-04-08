function ex5()
clc;
clear;
    atomsLoad("IPCV");

    file = uigetfile(["*.jpg";"*.png"], "Select image");
    if file == "" then
        disp("No image selected!");
        return;
    end

    I = im2uint8(imread(file));
    if size(I,3) == 3 then
        G = rgb2gray(I);
    else
        G = I;
    end

    // Gray Image
    figure(); imshow(G);
    xtitle("Gray Image");

    // Histogram (Original)
    figure();
    bar(imhist(G));
    xtitle("Histogram (Original)");
    G_eq = equalize_hist(G);

    // After Equalization
    figure(); imshow(G_eq);
    xtitle("After Equalization");

    // Histogram (Equalized)
    figure();
    bar(imhist(G_eq));
    xtitle("Histogram (Equalized)");

   kernel = ones(9,9) / 81;
    tmp = conv2(double(G), kernel, "same");
    blur = uint8(min(max(tmp, 0), 255));

    // Blurred Image
    figure(); imshow(blur);
    xtitle("Blurred Image");

    // Watermark Demo
    figure(); imshow(I);
    xtitle("Watermark Demo");

    sleep(300);
    posX = int(size(I,2) * 0.15);
    posY = int(size(I,1) * 0.85);

    h = xstring(posX, posY, "Watermark");
    h.font_size = 5; 
    show_window();
endfunction

function result = equalize_hist(img)
    img = double(img);
    total = size(img,1) * size(img,2);

    histo = zeros(1,256);
    for k = 0:255
        histo(k+1) = sum(img == k);
    end

    pdf = histo / total;
    cdf = cumsum(pdf);

    transform = floor(255 * cdf);

    result = transform(img + 1);
    result = uint8(result);
endfunction

ex5();
