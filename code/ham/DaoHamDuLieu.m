function [d, h] = DaoHamDuLieu(x, y, x0, phuongPhap, saiSo, bac)
% DaoHamDuLieu  Dao ham gan dung tu bang du lieu (x, y) cach deu tai diem x0.
%   x0 phai la mot nut cua bang du lieu. Can du diem phia truoc/sau tuy phuong phap.
if nargin < 6, bac = 1; end
KiemTraDuLieu(x, y, 2);
[x, idx] = sort(x);
y = y(idx);
buoc = diff(x);
h = buoc(1);
if max(abs(buoc - h)) > 1e-9*max(1, abs(h))
    error('Du lieu x phai cach deu de dung cong thuc sai phan.');
end
i0 = find(abs(x - x0) < 1e-9*max(1, abs(h)), 1);
if isempty(i0)
    error('x0 = %g khong phai la mot diem trong du lieu x.', x0);
end
[dich, heSo, k] = HeSoDaoHam(phuongPhap, saiSo, bac);
dung = dich(heSo ~= 0);
if i0 + min(dung) < 1 || i0 + max(dung) > length(x)
    error(['Khong du diem du lieu quanh x0 = %g cho phuong phap nay ' ...
           '(can cac diem tu x0%+dh den x0%+dh).'], x0, min(dung), max(dung));
end
tong = 0;
for i = 1:length(dich)
    if heSo(i) ~= 0
        tong = tong + heSo(i)*y(i0 + dich(i));
    end
end
d = tong/(k*h^bac);
end
