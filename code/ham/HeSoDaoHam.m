function [dich, heSo, k] = HeSoDaoHam(phuongPhap, saiSo, bac)
% HeSoDaoHam  Bang he so xap xi dao ham theo cong thuc Taylor (giao trinh Bai 7).
%   k*h^bac*f^(bac)(x) ~ sum heSo(i)*f(x + dich(i)*h)
%   phuongPhap: 'tien' | 'lui' | 'trungtam'
%   saiSo     : 1 -> O(h), 2 -> O(h^2). Xap xi trung tam luon la O(h^2).
%   bac       : bac dao ham, 1..4
if nargin < 3, bac = 1; end
if bac < 1 || bac > 4 || bac ~= round(bac)
    error('Bac dao ham chi ho tro tu 1 den 4.');
end
switch lower(phuongPhap)
    case 'trungtam'
        dich = -2:2;
        B = [ 0 -1  0  1  0;
              0  1 -2  1  0;
             -1  2  0 -2  1;
              1 -4  6 -4  1];
        K = [2 1 2 1];
    case 'tien'
        if saiSo == 1
            dich = 0:4;
            B = [-1  1  0  0  0;
                  1 -2  1  0  0;
                 -1  3 -3  1  0;
                  1 -4  6 -4  1];
            K = [1 1 1 1];
        else
            dich = 0:5;
            B = [-3   4  -1   0   0  0;
                  2  -5   4  -1   0  0;
                 -5  18 -24  14  -3  0;
                  3 -14  26 -24  11 -2];
            K = [2 1 2 1];
        end
    case 'lui'
        [dich, heSo, k] = HeSoDaoHam('tien', saiSo, bac);
        % Cong thuc lui doi xung voi cong thuc tien: thay h bang -h
        dich = -dich;
        heSo = heSo*(-1)^bac;
        [dich, idx] = sort(dich);
        heSo = heSo(idx);
        return
    otherwise
        error('Phuong phap dao ham khong hop le: %s', phuongPhap);
end
heSo = B(bac, :);
k = K(bac);
end
