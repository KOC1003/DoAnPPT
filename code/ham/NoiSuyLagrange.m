function c = NoiSuyLagrange(x, y)
% NoiSuyLagrange  Tim da thuc noi suy Lagrange, tra ve he so bac giam dan.
%   P(x) = sum y(i)*L_i(x),  L_i(x) = prod_{j~=i} (x - x(j))/(x(i) - x(j))
KiemTraDuLieu(x, y, 2);
n = length(x);
c = zeros(1, n);
for i = 1:n
    L = 1;
    for j = 1:n
        if j ~= i
            L = conv(L, [1 -x(j)])/(x(i) - x(j));
        end
    end
    c = c + y(i)*L;
end
end
