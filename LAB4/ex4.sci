clc;
clear;

//tao tin hieu am thanh song sin 440hz trong 2 giay
fs = 44100;
t = 0:1/fs:2;
f = 440;
x = 0.5*sin(2*%pi*f*t); //tin hieu am thanh

//ghi vao file wav
wavwrite(x,fs,"sin440.wav");

//ve mot doan ngan de minh hoa song
start_time = 0.005;
end_time = 0.02;

start_index = int(start_time*fs) + 1;
end_index = int(end_time*fs);

t_zoom = t(start_index:end_index);
x_zoom = x(start_index:end_index);

//ve do thi
scf(0);
plot(t_zoom, x_zoom);
xlabel("thoi gian (s)");
ylabel("bien do");
xtitle("phong to tin hieu song am thanh hinh sin 400Hz");
