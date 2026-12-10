function KiemTraDuLieuHoiQuy(x, y)
% KiemTraDuLieuHoiQuy  x, y cung do dai va co it nhat 2 diem.
if length(x) ~= length(y)
    error('x va y phai co cung so phan tu (x co %d, y co %d).', length(x), length(y));
end
if length(x) < 2
    error('Can it nhat 2 diem du lieu de hoi quy.');
end
end
