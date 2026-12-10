function [c, T] = NoiSuyNewton(x, y)
% NoiSuyNewton  Tim da thuc noi suy Newton.
%   c: he so da thuc dang chinh tac (dung voi polyval), bac giam dan.
%   T: bang ty sai phan.
%   P(x) = d1 + d2(x-x1) + d3(x-x1)(x-x2) + ...  voi d = T(1,:)
KiemTraDuLieu(x, y, 2);
T = BangTySaiPhan(x, y);
d = T(1,:);
n = length(x);
c = zeros(1, n);
tich = 1;                       % (x-x1)(x-x2)...(x-x(k-1)), bac k-1
for k = 1:n
    c(n-k+1:n) = c(n-k+1:n) + d(k)*tich;
    tich = conv(tich, [1 -x(k)]);
end
end
