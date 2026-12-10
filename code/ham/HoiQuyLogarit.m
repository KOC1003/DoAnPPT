function [a, b, r2] = HoiQuyLogarit(x, y)
% HoiQuyLogarit  Hoi quy logarit: y = a + b*ln(x).
%   Dat X = ln(x) -> hoi quy tuyen tinh tren (ln x, y).
KiemTraDuLieuHoiQuy(x, y);
if any(x <= 0)
    error('Hoi quy y = a + b*ln(x) can x > 0.');
end
[a, b] = HoiQuyTuyenTinh(log(x), y);
r2 = HeSoXacDinh(y, a + b*log(x));
end
