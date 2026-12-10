function [x1, n, lichSu] = TiepTuyen(f, a, b, saiSo, maxLap)
% TiepTuyen  Tim nghiem bang phuong phap Newton (tiep tuyen).
%   Dao ham f' va f'' tinh gan dung bang xap xi trung tam.
%   Diem dau x0 chon theo dieu kien Fourier: f(x0)*f''(x0) > 0.
%   lichSu: [n x(n) |x(n) - x(n-1)|] moi buoc.
if nargin < 5, maxLap = 1000; end
h = 1e-5;
f1 = @(x) (f(x + h) - f(x - h))/(2*h);
f2 = @(x) (f(x + h) - 2*f(x) + f(x - h))/h^2;
if f(a)*f2(a) > 0
    x0 = a;
elseif f(b)*f2(b) > 0
    x0 = b;
else
    x0 = (a + b)/2;
end
n = 0;
lichSu = zeros(0,3);
while n < maxLap
    d = f1(x0);
    if abs(d) < 1e-12
        error('f''(x) = 0 tai x = %g, phuong phap Newton khong tiep tuc duoc.', x0);
    end
    n = n + 1;
    x1 = x0 - f(x0)/d;
    lichSu(n,:) = [n x1 abs(x1 - x0)];
    if ~isfinite(x1)
        error('Phuong phap Newton phan ky.');
    end
    if abs(x1 - x0) < saiSo
        return
    end
    x0 = x1;
end
error('Phuong phap Newton khong hoi tu sau %d lan lap.', maxLap);
end
