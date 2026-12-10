function [g, q] = TaoHamLap(f, a, b)
% TaoHamLap  Tu dong tao ham lap g(x) = x - f(x)/M khi nguoi dung khong nhap g(x).
%   M la dao ham f'(x) tai trung diem [a, b] (tinh gan dung xap xi trung tam).
%   q = max|g'(x)| tren [a, b]; q < 1 thi phuong phap lap hoi tu.
h = 1e-6;
d = @(x) (f(x + h) - f(x - h))/(2*h);
M = d((a + b)/2);
if M == 0
    error('Khong tao duoc ham lap tu dong vi f''(x) = 0 tai trung diem.');
end
g = @(x) x - f(x)/M;
q = UocLuongHeSoCo(g, a, b);
end
