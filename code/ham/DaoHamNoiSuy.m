function d = DaoHamNoiSuy(x, y, x0, bac)
% DaoHamNoiSuy  Dao ham gan dung nho da thuc noi suy Lagrange (giao trinh Bai 7, muc 1.2).
%   Dung duoc ca khi x khong cach deu va x0 khong phai la nut du lieu.
if nargin < 4, bac = 1; end
c = NoiSuyLagrange(x, y);
for k = 1:bac
    c = polyder(c);
end
d = polyval(c, x0);
end
