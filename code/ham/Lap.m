function [x1, n, lichSu] = Lap(g, x0, saiSo, maxLap)
% Lap  Tim nghiem bang phuong phap lap don x = g(x).
%   [x1, n, lichSu] = Lap(g, x0, saiSo, maxLap)
%   lichSu: [n x(n) |x(n) - x(n-1)|] moi buoc.
if nargin < 4, maxLap = 1000; end
n = 0;
lichSu = zeros(0,3);
while n < maxLap
    n = n + 1;
    x1 = g(x0);
    lichSu(n,:) = [n x1 abs(x1 - x0)];
    if ~isfinite(x1)
        error('Phuong phap lap phan ky (gia tri tien ra vo cung). Hay chon ham g(x) khac.');
    end
    if abs(x1 - x0) < saiSo
        return
    end
    x0 = x1;
end
error('Phuong phap lap khong hoi tu sau %d lan lap. Kiem tra dieu kien |g''(x)| < 1.', maxLap);
end
