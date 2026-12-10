function I = TichPhanSimpson38(f, a, b, N)
% TichPhanSimpson38  Tich phan gan dung bang cong thuc Simpson 3/8, N doan con (N chia het cho 3).
%   I = 3h/8 * [f0 + 3(f1 + f2 + f4 + f5 + ...) + 2(f3 + f6 + ...) + fN]
KiemTraN(N, 3);
h = (b - a)/N;
s = 0;
for i = 1:N-1
    if mod(i, 3) == 0
        s = s + 2*f(a + i*h);
    else
        s = s + 3*f(a + i*h);
    end
end
I = 3*h/8*(f(a) + s + f(b));
end
