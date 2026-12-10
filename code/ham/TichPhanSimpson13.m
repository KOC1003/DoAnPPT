function I = TichPhanSimpson13(f, a, b, N)
% TichPhanSimpson13  Tich phan gan dung bang cong thuc Simpson 1/3, N doan con (N chan).
KiemTraN(N, 2);
h = (b - a)/N;
s1 = 0; s2 = 0;
for i = 1:N-1
    if mod(i, 2) == 1
        s1 = s1 + f(a + i*h);
    else
        s2 = s2 + f(a + i*h);
    end
end
I = h/3*(f(a) + 4*s1 + 2*s2 + f(b));
end
