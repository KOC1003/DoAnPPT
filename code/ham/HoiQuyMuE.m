function [a, b, r2] = HoiQuyMuE(x, y)
% HoiQuyMuE  Hoi quy mu e: y = a*e^(b*x).
%   Lay ln hai ve: ln(y) = ln(a) + b*x  -> hoi quy tuyen tinh tren (x, ln y).
KiemTraDuLieuHoiQuy(x, y);
if any(y <= 0)
    error('Hoi quy y = a*e^(bx) can y > 0.');
end
[A0, A1] = HoiQuyTuyenTinh(x, log(y));
a = exp(A0);
b = A1;
r2 = HeSoXacDinh(y, a*exp(b*x));
end
