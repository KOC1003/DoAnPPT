function I = TichPhanHinhThang(f, a, b, N)
% TichPhanHinhThang  Tich phan gan dung f tren [a, b] bang cong thuc hinh thang, N doan con.
KiemTraN(N, 1);
h = (b - a)/N;
s = 0;
for i = 1:N-1
    s = s + f(a + i*h);
end
I = h/2*(f(a) + 2*s + f(b));
end
