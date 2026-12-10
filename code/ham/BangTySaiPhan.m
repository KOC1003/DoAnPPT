function T = BangTySaiPhan(x, y)
% BangTySaiPhan  Lap bang ty sai phan (divided difference) cho noi suy Newton.
%   T(i, k) la ty sai phan cap (k-1) bat dau tu diem i.
%   Hang dau T(1, :) la cac he so cua da thuc Newton.
n = length(x);
T = zeros(n, n);
T(:,1) = y(:);
for k = 2:n
    for i = 1:n-k+1
        T(i,k) = (T(i+1,k-1) - T(i,k-1))/(x(i+k-1) - x(i));
    end
end
end
