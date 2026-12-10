% KiemThuHam  Kiem thu tat ca ham cua do an, so sanh voi ham co san cua MATLAB.
% Chay tu thu muc code:  >> addpath('ham'); run('kiemthu/KiemThuHam.m')
clc;
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', 'ham'));
fprintf('===== 1. TIM NGHIEM =====\n');
f = DocHam('x^3 - x - 2');                 % nghiem ~ 1.52138
xr = fzero(f, [1 2]);
[c, n] = ChiaDoi(f, 1, 2, 1e-6);   fprintf('Chia doi : x = %.8f, n = %d, sai so = %.2e\n', c, n, abs(c - xr));
g = DocHam('(x + 2)^(1/3)');
[c, n] = Lap(g, 1.5, 1e-6);         fprintf('Lap      : x = %.8f, n = %d, sai so = %.2e\n', c, n, abs(c - xr));
[gA, q] = TaoHamLap(f, 1, 2);
[c, n] = Lap(gA, 1.5, 1e-6);        fprintf('Lap (g tu dong, q = %.3f): x = %.8f, n = %d\n', q, c, n);
[c, n] = TiepTuyen(f, 1, 2, 1e-6);  fprintf('Newton   : x = %.8f, n = %d, sai so = %.2e\n', c, n, abs(c - xr));
fprintf('fzero    : x = %.8f\n', xr);

fprintf('\n===== 2. NOI SUY =====\n');
x = [0 1 2 4]; y = [1 3 2 5]; xp = 3;
cN = NoiSuyNewton(x, y); cL = NoiSuyLagrange(x, y); cP = polyfit(x, y, length(x) - 1);
fprintf('Newton  : %s\n', DaThucThanhChuoi(cN));
fprintf('Lagrange: %s\n', DaThucThanhChuoi(cL));
fprintf('polyfit : %s\n', DaThucThanhChuoi(cP));
fprintf('P(%g): Newton = %.6f, Lagrange = %.6f, polyval = %.6f, interp1(spline) khong dung de so sanh\n', ...
    xp, GiaTriNewton(x, y, xp), GiaTriLagrange(x, y, xp), polyval(cP, xp));
fprintf('Sai lech he so Newton - polyfit: %.2e\n', max(abs(cN - cP)));

fprintf('\n===== 3. HOI QUY =====\n');
x = [2.5 3.5 5 6 7.5 10 12.5 15 17.5 20];
y = [13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3];
[a0, a1, r2] = HoiQuyTuyenTinh(x, y); p = polyfit(x, y, 1);
fprintf('Tuyen tinh: y = %.4f + %.4f x, r2 = %.4f | polyfit: %.4f + %.4f x\n', a0, a1, r2, p(2), p(1));
[a, b, r2] = HoiQuyHamMu(x, y); p = polyfit(log10(x), log10(y), 1);
fprintf('Ham mu    : y = %.4f x^%.4f, r2 = %.4f | polyfit: a = %.4f, b = %.4f\n', a, b, r2, 10^p(2), p(1));
[a, b, r2] = HoiQuyMuE(x, y); p = polyfit(x, log(y), 1);
fprintf('Mu e      : y = %.4f e^(%.4f x), r2 = %.4f | polyfit: a = %.4f, b = %.4f\n', a, b, r2, exp(p(2)), p(1));
[a, b, r2] = HoiQuyLogarit(x, y); p = polyfit(log(x), y, 1);
fprintf('Logarit   : y = %.4f + %.4f ln x, r2 = %.4f | polyfit: a = %.4f, b = %.4f\n', a, b, r2, p(2), p(1));

fprintf('\n===== 4. DAO HAM =====\n');
x = [0.1 0.3 0.5 0.7 0.9]; y = [0.1002 0.3047 0.5236 0.7754 1.1198];
dc = 1/sqrt(1 - 0.5^2);
fprintf('Du lieu arcsin tai x = 0.5, chinh xac = %.6f\n', dc);
pp = {'tien', 'lui', 'trungtam'};
for i = 1:3
    for s = 1:2
        try
            d = DaoHamDuLieu(x, y, 0.5, pp{i}, s);
            fprintf('  %-8s O(h^%d): %.6f (sai so %.2e)\n', pp{i}, s, d, abs(d - dc));
        catch e
            fprintf('  %-8s O(h^%d): LOI - %s\n', pp{i}, s, e.message);
        end
    end
end
f = DocHam('exp(x)*sin(x)'); x0 = 1; h = 0.01;
dc = exp(1)*(sin(1) + cos(1));
fprintf('Ham e^x sin x tai x = 1, h = %g, chinh xac f'' = %.8f\n', h, dc);
for i = 1:3
    for s = 1:2
        d = DaoHamHam(f, x0, h, pp{i}, s);
        fprintf('  %-8s O(h^%d): %.8f (sai so %.2e)\n', pp{i}, s, d, abs(d - dc));
    end
end
dc2 = 2*exp(1)*cos(1);
fprintf('Dao ham bac 2 chinh xac = %.8f\n', dc2);
for i = 1:3
    d = DaoHamHam(f, x0, h, pp{i}, 2, 2);
    fprintf('  %-8s O(h^2) bac 2: %.8f (sai so %.2e)\n', pp{i}, d, abs(d - dc2));
end

fprintf('\n===== 5. TICH PHAN =====\n');
f = DocHam('x^3*sin(x)');
Ic = integral(f, 0, 1);
fprintf('Chinh xac (integral) = %.10f\n', Ic);
I = TichPhanHinhThang(f, 0, 1, 12);  fprintf('Hinh thang N=12 : %.10f (sai so %.2e)\n', I, abs(I - Ic));
I = TichPhanSimpson13(f, 0, 1, 12);  fprintf('Simpson 1/3 N=12: %.10f (sai so %.2e)\n', I, abs(I - Ic));
I = TichPhanSimpson38(f, 0, 1, 12);  fprintf('Simpson 3/8 N=12: %.10f (sai so %.2e)\n', I, abs(I - Ic));
xd = linspace(0, 1, 13); yd = f(xd);
fprintf('Tu du lieu 13 diem: hinh thang = %.10f (trapz = %.10f)\n', TichPhanDuLieu(xd, yd, 'hinhthang'), trapz(xd, yd));
fprintf('                    simpson13  = %.10f, simpson38 = %.10f\n', TichPhanDuLieu(xd, yd, 'simpson13'), TichPhanDuLieu(xd, yd, 'simpson38'));
xu = [0 0.1 0.35 0.5 0.8 1]; 
fprintf('Du lieu khong cach deu: hinh thang = %.10f (trapz = %.10f)\n', TichPhanDuLieu(xu, f(xu), 'hinhthang'), trapz(xu, f(xu)));

fprintf('\n===== 6. CA LOI (phai bao loi dung) =====\n');
ca = {@() ChiaDoi(DocHam('x^2 + 1'), -1, 1, 1e-6), ...
      @() Lap(DocHam('2*x + 1'), 0, 1e-6, 200), ...
      @() NoiSuyNewton([1 1 2], [1 2 3]), ...
      @() HoiQuyHamMu([0 1 2], [1 2 3]), ...
      @() DaoHamDuLieu([0.1 0.3 0.5], [1 2 3], 0.5, 'tien', 1), ...
      @() TichPhanSimpson13(@(x) x, 0, 1, 5), ...
      @() TichPhanSimpson38(@(x) x, 0, 1, 4), ...
      @() DocHam('x^^2'), ...
      @() DocVector('1 2 a')};
for i = 1:length(ca)
    try
        ca{i}();
        fprintf('  Ca %d: KHONG bao loi (can xem lai)\n', i);
    catch e
        fprintf('  Ca %d: %s\n', i, e.message);
    end
end
