function p = GiaTriLagrange(x, y, xp)
% GiaTriLagrange  Tinh gia tri noi suy Lagrange tai cac diem xp (theo dinh nghia).
KiemTraDuLieu(x, y, 2);
n = length(x);
p = zeros(size(xp));
for i = 1:n
    L = ones(size(xp));
    for j = 1:n
        if j ~= i
            L = L.*(xp - x(j))/(x(i) - x(j));
        end
    end
    p = p + y(i)*L;
end
end
