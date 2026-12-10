function d = DaoHamHam(f, x0, h, phuongPhap, saiSo, bac)
% DaoHamHam  Dao ham gan dung cua ham so f tai x0 voi buoc h.
%   d = DaoHamHam(f, x0, h, 'tien'|'lui'|'trungtam', 1|2, bac)
if nargin < 6, bac = 1; end
if h <= 0
    error('Buoc h phai lon hon 0.');
end
[dich, heSo, k] = HeSoDaoHam(phuongPhap, saiSo, bac);
tong = 0;
for i = 1:length(dich)
    if heSo(i) ~= 0
        tong = tong + heSo(i)*f(x0 + dich(i)*h);
    end
end
d = tong/(k*h^bac);
end
