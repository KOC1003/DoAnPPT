function [c, n, lichSu] = ChiaDoi(f, a, b, saiSo, maxLap)
% ChiaDoi  Tim nghiem f(x) = 0 tren [a, b] bang phuong phap chia doi.
%   [c, n, lichSu] = ChiaDoi(f, a, b, saiSo, maxLap)
%   c: nghiem gan dung, n: so lan lap, lichSu: [n a b c f(c)] moi buoc.
if nargin < 5, maxLap = 1000; end
if a > b, t = a; a = b; b = t; end
if f(a) == 0, c = a; n = 0; lichSu = zeros(0,5); return; end
if f(b) == 0, c = b; n = 0; lichSu = zeros(0,5); return; end
if f(a)*f(b) > 0
    error('f(a) va f(b) cung dau: khoang [%g, %g] khong chac co nghiem.', a, b);
end
n = 0;
lichSu = zeros(0,5);
while n < maxLap
    n = n + 1;
    c = (a + b)/2;
    lichSu(n,:) = [n a b c f(c)];
    if f(c) == 0 || (b - a)/2 < saiSo
        return
    end
    if f(a)*f(c) < 0
        b = c;
    else
        a = c;
    end
end
warning('Chia doi: da dat so lan lap toi da %d.', maxLap);
end
