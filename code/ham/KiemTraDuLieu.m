function KiemTraDuLieu(x, y, soDiemToiThieu)
% KiemTraDuLieu  Kiem tra hai vector x, y cung do dai, du so diem, x khong trung nhau.
if nargin < 3, soDiemToiThieu = 2; end
if length(x) ~= length(y)
    error('x va y phai co cung so phan tu (x co %d, y co %d).', length(x), length(y));
end
if length(x) < soDiemToiThieu
    error('Can it nhat %d diem du lieu.', soDiemToiThieu);
end
if length(unique(x)) < length(x)
    error('Cac gia tri x khong duoc trung nhau.');
end
end
