function p = GiaTriNewton(x, y, xp)
% GiaTriNewton  Tinh gia tri noi suy Newton tai cac diem xp (luoc do Horner).
KiemTraDuLieu(x, y, 2);
T = BangTySaiPhan(x, y);
d = T(1,:);
n = length(x);
p = d(n)*ones(size(xp));
for k = n-1:-1:1
    p = p.*(xp - x(k)) + d(k);
end
end
