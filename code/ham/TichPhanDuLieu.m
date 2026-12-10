function I = TichPhanDuLieu(x, y, phuongPhap)
% TichPhanDuLieu  Tich phan gan dung tu bang du lieu (x, y).
%   'hinhthang' : cho phep x khong cach deu.
%   'simpson13' : x cach deu, so doan N = length(x) - 1 phai chan.
%   'simpson38' : x cach deu, N chia het cho 3.
KiemTraDuLieu(x, y, 2);
[x, idx] = sort(x);
y = y(idx);
N = length(x) - 1;
switch lower(phuongPhap)
    case 'hinhthang'
        I = 0;
        for i = 1:N
            I = I + (x(i+1) - x(i))*(y(i) + y(i+1))/2;
        end
        return
    case 'simpson13'
        KiemTraN(N, 2);
    case 'simpson38'
        KiemTraN(N, 3);
    otherwise
        error('Phuong phap tich phan khong hop le: %s', phuongPhap);
end
buoc = diff(x);
h = buoc(1);
if max(abs(buoc - h)) > 1e-9*max(1, abs(h))
    error('Cong thuc Simpson can du lieu x cach deu.');
end
% Tra ve ham tra bang theo chi so de dung lai cong thuc tren ham so
fChiSo = @(t) y(round((t - x(1))/h) + 1);
if strcmpi(phuongPhap, 'simpson13')
    I = TichPhanSimpson13(fChiSo, x(1), x(end), N);
else
    I = TichPhanSimpson38(fChiSo, x(1), x(end), N);
end
end
