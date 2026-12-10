function [a0, a1, r2] = HoiQuyTuyenTinh(x, y)
% HoiQuyTuyenTinh  Hoi quy tuyen tinh y = a0 + a1*x (binh phuong toi thieu).
KiemTraDuLieuHoiQuy(x, y);
n = length(x);
Sx = sum(x); Sy = sum(y);
Sxy = sum(x.*y); Sx2 = sum(x.^2);
mau = n*Sx2 - Sx^2;
if mau == 0
    error('Khong hoi quy duoc: tat ca gia tri x bang nhau.');
end
a1 = (n*Sxy - Sx*Sy)/mau;
a0 = Sy/n - a1*Sx/n;
r2 = HeSoXacDinh(y, a0 + a1*x);
end
