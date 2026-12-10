function [a, b, r2] = HoiQuyHamMu(x, y)
% HoiQuyHamMu  Hoi quy ham mu y = a*x^b.
%   Lay log10 hai ve: lg(y) = lg(a) + b*lg(x)  -> hoi quy tuyen tinh tren (lg x, lg y).
KiemTraDuLieuHoiQuy(x, y);
if any(x <= 0) || any(y <= 0)
    error('Hoi quy y = a*x^b can x > 0 va y > 0.');
end
[A0, A1] = HoiQuyTuyenTinh(log10(x), log10(y));
a = 10^A0;
b = A1;
r2 = HeSoXacDinh(y, a*x.^b);
end
