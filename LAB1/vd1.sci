    // 1. Tạo vecto dạng (x1 + 1, x2 + 1, x3 + 1, x4 + 1)
    x = 1:4;
    vector1 = x + 1;
    disp("Vector 1: ");
    disp(vector1);

    // 2. Tạo vector dạng (x1y1, x2y2, x3y3, x4y4)
    y = 5:8;
    vector2 = x .* y;
    disp("Vector 2: ");
    disp(vector2);

    // 3. Tạo vector dạng (sin(x1), sin(x2), ..., sin(x10))
    x_values = linspace(0, %pi, 10);
    vector3 = sin(x_values);
    vector3(abs(vector3) < 1e-10) = 0; 
    disp("Vector 3: ");
    disp(vector3);

