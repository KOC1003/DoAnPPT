classdef DoAnPPT < matlab.apps.AppBase
    % DoAnPPT  Ứng dụng Phương pháp tính (đồ án thực hành Phương pháp tính).
    %   Chạy: mở thư mục code trong MATLAB rồi gõ  >> DoAnPPT
    %   Toàn bộ thuật toán nằm trong thư mục 'ham', ứng dụng chỉ gọi hàm.

    % ===================== THÀNH PHẦN GIAO DIỆN =====================
    properties (Access = public)
        UIFigure        matlab.ui.Figure
        TabGroup        matlab.ui.container.TabGroup

        % --- Tab Nghiệm ---
        TabNghiem       matlab.ui.container.Tab
        NgFx            matlab.ui.control.EditField
        NgA             matlab.ui.control.NumericEditField
        NgB             matlab.ui.control.NumericEditField
        NgSaiSo         matlab.ui.control.NumericEditField
        NgPhuongPhap    matlab.ui.control.DropDown
        NgGx            matlab.ui.control.EditField
        NgNutTim        matlab.ui.control.Button
        NgNutVe         matlab.ui.control.Button
        NgKetQua        matlab.ui.control.EditField
        NgSoLan         matlab.ui.control.EditField
        NgGhiChu        matlab.ui.control.Label
        NgAxes          matlab.ui.control.UIAxes
        NgBang          matlab.ui.control.Table

        % --- Tab Nội suy ---
        TabNoiSuy       matlab.ui.container.Tab
        NsX             matlab.ui.control.EditField
        NsY             matlab.ui.control.EditField
        NsPhuongPhap    matlab.ui.control.DropDown
        NsNutDaThuc     matlab.ui.control.Button
        NsDaThuc        matlab.ui.control.TextArea
        NsXp            matlab.ui.control.EditField
        NsNutNoiSuy     matlab.ui.control.Button
        NsKetQua        matlab.ui.control.EditField
        NsAxes          matlab.ui.control.UIAxes
        NsBang          matlab.ui.control.Table

        % --- Tab Hồi quy ---
        TabHoiQuy       matlab.ui.container.Tab
        HqX             matlab.ui.control.EditField
        HqY             matlab.ui.control.EditField
        HqPhuongPhap    matlab.ui.control.DropDown
        HqNutHoiQuy     matlab.ui.control.Button
        HqNutSoSanh     matlab.ui.control.Button
        HqPhuongTrinh   matlab.ui.control.TextArea
        HqXp            matlab.ui.control.EditField
        HqNutDuDoan     matlab.ui.control.Button
        HqKetQua        matlab.ui.control.EditField
        HqAxes          matlab.ui.control.UIAxes

        % --- Tab Đạo hàm ---
        TabDaoHam       matlab.ui.container.Tab
        DhNguon         matlab.ui.control.DropDown
        DhX             matlab.ui.control.EditField
        DhY             matlab.ui.control.EditField
        DhFx            matlab.ui.control.EditField
        DhH             matlab.ui.control.NumericEditField
        DhSaiSo         matlab.ui.control.DropDown
        DhPhuongPhap    matlab.ui.control.DropDown
        DhBac           matlab.ui.control.Spinner
        DhX0            matlab.ui.control.NumericEditField
        DhNutTinh       matlab.ui.control.Button
        DhKetQua        matlab.ui.control.EditField
        DhGhiChu        matlab.ui.control.Label
        DhAxes          matlab.ui.control.UIAxes
        DhBang          matlab.ui.control.Table

        % --- Tab Tích phân ---
        TabTichPhan     matlab.ui.container.Tab
        TpNguon         matlab.ui.control.DropDown
        TpX             matlab.ui.control.EditField
        TpY             matlab.ui.control.EditField
        TpFx            matlab.ui.control.EditField
        TpA             matlab.ui.control.NumericEditField
        TpB             matlab.ui.control.NumericEditField
        TpN             matlab.ui.control.NumericEditField
        TpPhuongPhap    matlab.ui.control.DropDown
        TpNutTinh       matlab.ui.control.Button
        TpKetQua        matlab.ui.control.EditField
        TpAxes          matlab.ui.control.UIAxes
        TpBang          matlab.ui.control.Table

        % --- Tab Giới thiệu ---
        TabGioiThieu    matlab.ui.container.Tab
    end

    % ===================== HÀM HỖ TRỢ =====================
    methods (Access = private)

        function BaoLoi(app, loi)
            % Hiện hộp thoại lỗi thay vì để chương trình dừng
            if isa(loi, 'MException')
                loi = loi.message;
            end
            uialert(app.UIFigure, loi, 'Lỗi nhập liệu', 'Icon', 'error');
        end

        function s = So(~, v)
            s = num2str(v, 10);
        end

        % ---------- Tab Nghiệm ----------
        function [f, a, b, tol] = DocNghiem(app)
            f = DocHam(app.NgFx.Value);
            a = app.NgA.Value;
            b = app.NgB.Value;
            tol = app.NgSaiSo.Value;
            if a >= b
                error('Cần a < b.');
            end
            if tol <= 0
                error('Sai số phải lớn hơn 0.');
            end
        end

        function VeHamNghiem(app, f, a, b, nghiem)
            ax = app.NgAxes;
            cla(ax);
            xx = linspace(a, b, 400);
            plot(ax, xx, f(xx), 'b-', 'LineWidth', 1.5);
            hold(ax, 'on');
            plot(ax, [a b], [0 0], 'k--');
            if nargin > 4
                plot(ax, nghiem, f(nghiem), 'ro', 'MarkerSize', 9, 'LineWidth', 2);
                legend(ax, {'f(x)', 'y = 0', sprintf('Nghiệm x = %.6f', nghiem)}, 'Location', 'best');
            else
                legend(ax, {'f(x)', 'y = 0'}, 'Location', 'best');
            end
            hold(ax, 'off');
            grid(ax, 'on');
            title(ax, ['f(x) = ' app.NgFx.Value]);
        end

        function NgNutVePushed(app, ~)
            try
                [f, a, b] = DocNghiem(app);
                VeHamNghiem(app, f, a, b);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function NgNutTimPushed(app, ~)
            try
                [f, a, b, tol] = DocNghiem(app);
                app.NgGhiChu.Text = '';
                switch app.NgPhuongPhap.Value
                    case 'Chia đôi'
                        [x, n, ls] = ChiaDoi(f, a, b, tol);
                        app.NgBang.ColumnName = {'n', 'a', 'b', 'c', 'f(c)'};
                    case 'Lặp'
                        if isempty(strtrim(app.NgGx.Value))
                            [g, q] = TaoHamLap(f, a, b);
                            app.NgGhiChu.Text = sprintf('g(x) tự tạo: x - f(x)/f''(c), q = max|g''| ≈ %.3f', q);
                        else
                            g = DocHam(app.NgGx.Value);
                            q = UocLuongHeSoCo(g, a, b);
                            app.NgGhiChu.Text = sprintf('q = max|g''(x)| trên [a, b] ≈ %.3f', q);
                        end
                        if q >= 1
                            app.NgGhiChu.Text = [app.NgGhiChu.Text '  (q ≥ 1: có thể không hội tụ)'];
                        end
                        [x, n, ls] = Lap(g, (a + b)/2, tol);
                        app.NgBang.ColumnName = {'n', 'x(n)', '|x(n) - x(n-1)|'};
                    otherwise
                        [x, n, ls] = TiepTuyen(f, a, b, tol);
                        app.NgBang.ColumnName = {'n', 'x(n)', '|x(n) - x(n-1)|'};
                end
                app.NgKetQua.Value = So(app, x);
                app.NgSoLan.Value = num2str(n);
                app.NgBang.ColumnFormat = repmat({'longG'}, 1, size(ls, 2));
                app.NgBang.Data = ls;
                VeHamNghiem(app, f, min(a, x), max(b, x), x);
            catch loi
                BaoLoi(app, loi);
            end
        end

        % ---------- Tab Nội suy ----------
        function [x, y] = DocXY(~, oX, oY)
            x = DocVector(oX.Value);
            y = DocVector(oY.Value);
            if length(x) ~= length(y)
                error('x và y phải có cùng số phần tử (x có %d, y có %d).', length(x), length(y));
            end
        end

        function c = TimDaThuc(app, x, y)
            if strcmp(app.NsPhuongPhap.Value, 'Newton')
                [c, T] = NoiSuyNewton(x, y);
                app.NsBang.ColumnName = [{'x'}, arrayfun(@(k) sprintf('TSP %d', k), ...
                    0:length(x)-1, 'UniformOutput', false)];
                app.NsBang.Data = [x(:) T];
            else
                c = NoiSuyLagrange(x, y);
                app.NsBang.ColumnName = {'x', 'y'};
                app.NsBang.Data = [x(:) y(:)];
            end
        end

        function VeNoiSuy(app, x, y, c, xp, yp)
            ax = app.NsAxes;
            cla(ax);
            xmin = min(x); xmax = max(x);
            if nargin > 4
                xmin = min(xmin, min(xp)); xmax = max(xmax, max(xp));
            end
            xx = linspace(xmin, xmax, 400);
            plot(ax, x, y, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5);
            hold(ax, 'on');
            plot(ax, xx, polyval(c, xx), 'b-', 'LineWidth', 1.5);
            ten = {'Dữ liệu', ['Đa thức ' app.NsPhuongPhap.Value]};
            if nargin > 4
                plot(ax, xp, yp, 'gs', 'MarkerSize', 9, 'MarkerFaceColor', 'g');
                ten{end+1} = 'Giá trị nội suy';
            end
            hold(ax, 'off');
            grid(ax, 'on');
            legend(ax, ten, 'Location', 'best');
        end

        function NsNutDaThucPushed(app, ~)
            try
                [x, y] = DocXY(app, app.NsX, app.NsY);
                c = TimDaThuc(app, x, y);
                app.NsDaThuc.Value = {DaThucThanhChuoi(c)};
                VeNoiSuy(app, x, y, c);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function NsNutNoiSuyPushed(app, ~)
            try
                [x, y] = DocXY(app, app.NsX, app.NsY);
                xp = DocVector(app.NsXp.Value);
                c = TimDaThuc(app, x, y);
                if strcmp(app.NsPhuongPhap.Value, 'Newton')
                    yp = GiaTriNewton(x, y, xp);
                else
                    yp = GiaTriLagrange(x, y, xp);
                end
                app.NsDaThuc.Value = {DaThucThanhChuoi(c)};
                app.NsKetQua.Value = num2str(yp, 10);
                if any(xp < min(x) | xp > max(x))
                    uialert(app.UIFigure, ['Có điểm nằm ngoài khoảng dữ liệu: đây là ngoại suy, ' ...
                        'sai số có thể rất lớn.'], 'Lưu ý', 'Icon', 'warning');
                end
                VeNoiSuy(app, x, y, c, xp, yp);
            catch loi
                BaoLoi(app, loi);
            end
        end

        % ---------- Tab Hồi quy ----------
        function [ham, chuoi, r2] = HoiQuy(~, x, y, phuongPhap)
            switch phuongPhap
                case 'Tuyến tính: y = a0 + a1·x'
                    [a0, a1, r2] = HoiQuyTuyenTinh(x, y);
                    ham = @(t) a0 + a1*t;
                    chuoi = sprintf('y = %.6g + (%.6g)·x', a0, a1);
                case 'Hàm mũ: y = a·x^b'
                    [a, b, r2] = HoiQuyHamMu(x, y);
                    ham = @(t) a*t.^b;
                    chuoi = sprintf('y = %.6g·x^(%.6g)', a, b);
                case 'Mũ e: y = a·e^(bx)'
                    [a, b, r2] = HoiQuyMuE(x, y);
                    ham = @(t) a*exp(b*t);
                    chuoi = sprintf('y = %.6g·e^(%.6g·x)', a, b);
                otherwise
                    [a, b, r2] = HoiQuyLogarit(x, y);
                    ham = @(t) a + b*log(t);
                    chuoi = sprintf('y = %.6g + (%.6g)·ln(x)', a, b);
            end
        end

        function VeHoiQuy(app, x, y, ham, xp, yp)
            ax = app.HqAxes;
            cla(ax);
            xx = linspace(min(x), max(x), 400);
            if nargin > 4
                xx = linspace(min([x xp]), max([x xp]), 400);
            end
            plot(ax, x, y, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5);
            hold(ax, 'on');
            plot(ax, xx, ham(xx), 'b-', 'LineWidth', 1.5);
            ten = {'Dữ liệu thực', 'Đường hồi quy'};
            if nargin > 4
                plot(ax, xp, yp, 'gs', 'MarkerSize', 9, 'MarkerFaceColor', 'g');
                ten{end+1} = 'Giá trị dự đoán';
            end
            hold(ax, 'off');
            grid(ax, 'on');
            legend(ax, ten, 'Location', 'best');
            title(ax, app.HqPhuongPhap.Value);
        end

        function HqNutHoiQuyPushed(app, ~)
            try
                [x, y] = DocXY(app, app.HqX, app.HqY);
                [ham, chuoi, r2] = HoiQuy(app, x, y, app.HqPhuongPhap.Value);
                app.HqPhuongTrinh.Value = {chuoi; sprintf('Hệ số xác định r² = %.6f', r2)};
                VeHoiQuy(app, x, y, ham);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function HqNutDuDoanPushed(app, ~)
            try
                [x, y] = DocXY(app, app.HqX, app.HqY);
                xp = DocVector(app.HqXp.Value);
                [ham, chuoi, r2] = HoiQuy(app, x, y, app.HqPhuongPhap.Value);
                yp = ham(xp);
                app.HqPhuongTrinh.Value = {chuoi; sprintf('Hệ số xác định r² = %.6f', r2)};
                app.HqKetQua.Value = num2str(yp, 10);
                VeHoiQuy(app, x, y, ham, xp, yp);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function HqNutSoSanhPushed(app, ~)
            % Vẽ cả 4 mô hình (mô hình nào không áp dụng được thì bỏ qua)
            try
                [x, y] = DocXY(app, app.HqX, app.HqY);
                ax = app.HqAxes;
                cla(ax);
                plot(ax, x, y, 'ko', 'MarkerSize', 8, 'LineWidth', 1.5);
                hold(ax, 'on');
                xx = linspace(min(x), max(x), 400);
                ten = {'Dữ liệu thực'};
                dong = {};
                for k = 1:numel(app.HqPhuongPhap.Items)
                    pp = app.HqPhuongPhap.Items{k};
                    try
                        [ham, chuoi, r2] = HoiQuy(app, x, y, pp);
                        plot(ax, xx, ham(xx), 'LineWidth', 1.5);
                        ten{end+1} = sprintf('%s (r² = %.4f)', strtok(pp, ':'), r2); %#ok<AGROW>
                        dong{end+1, 1} = sprintf('%s, r² = %.4f', chuoi, r2); %#ok<AGROW>
                    catch loi
                        dong{end+1, 1} = sprintf('%s: %s', strtok(pp, ':'), loi.message); %#ok<AGROW>
                    end
                end
                hold(ax, 'off');
                grid(ax, 'on');
                legend(ax, ten, 'Location', 'best');
                title(ax, 'So sánh các mô hình hồi quy');
                app.HqPhuongTrinh.Value = dong;
            catch loi
                BaoLoi(app, loi);
            end
        end

        % ---------- Tab Đạo hàm ----------
        function DhNguonChanged(app, ~)
            laDuLieu = strcmp(app.DhNguon.Value, 'Dữ liệu x, y');
            app.DhX.Enable = laDuLieu;
            app.DhY.Enable = laDuLieu;
            app.DhFx.Enable = ~laDuLieu;
            app.DhH.Enable = ~laDuLieu;
            if laDuLieu
                app.DhPhuongPhap.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đa thức nội suy'};
            else
                app.DhPhuongPhap.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'};
            end
        end

        function ma = MaPhuongPhap(~, ten)
            switch ten
                case 'Xấp xỉ tiến',      ma = 'tien';
                case 'Xấp xỉ lùi',       ma = 'lui';
                case 'Xấp xỉ trung tâm', ma = 'trungtam';
                otherwise,               ma = 'noisuy';
            end
        end

        function d = TinhDaoHam(app, ma, saiSo, bac)
            x0 = app.DhX0.Value;
            if strcmp(app.DhNguon.Value, 'Dữ liệu x, y')
                [x, y] = DocXY(app, app.DhX, app.DhY);
                if strcmp(ma, 'noisuy')
                    d = DaoHamNoiSuy(x, y, x0, bac);
                else
                    d = DaoHamDuLieu(x, y, x0, ma, saiSo, bac);
                end
            else
                f = DocHam(app.DhFx.Value);
                d = DaoHamHam(f, x0, app.DhH.Value, ma, saiSo, bac);
            end
        end

        function DhNutTinhPushed(app, ~)
            try
                bac = app.DhBac.Value;
                saiSo = 1 + strcmp(app.DhSaiSo.Value, 'O(h^2)');
                ma = MaPhuongPhap(app, app.DhPhuongPhap.Value);
                app.DhGhiChu.Text = '';
                if strcmp(ma, 'trungtam') && saiSo == 1
                    app.DhGhiChu.Text = 'Xấp xỉ trung tâm luôn có sai số O(h^2).';
                end
                d = TinhDaoHam(app, ma, saiSo, bac);
                app.DhKetQua.Value = So(app, d);

                % Bảng so sánh tất cả phương pháp
                ten = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'};
                bang = cell(0, 3);
                tenSaiSo = {'O(h)', 'O(h^2)'};
                for i = 1:3
                    for s = 1:2
                        if i == 3 && s == 1
                            continue    % trung tâm luôn là O(h^2)
                        end
                        try
                            v = So(app, TinhDaoHam(app, MaPhuongPhap(app, ten{i}), s, bac));
                        catch
                            v = 'không đủ điểm';
                        end
                        bang(end+1, :) = {ten{i}, tenSaiSo{s}, v}; %#ok<AGROW>
                    end
                end
                if strcmp(app.DhNguon.Value, 'Dữ liệu x, y')
                    try
                        v = So(app, TinhDaoHam(app, 'noisuy', 2, bac));
                    catch
                        v = 'lỗi';
                    end
                    bang(end+1, :) = {'Đa thức nội suy', '-', v};
                end
                app.DhBang.Data = bang;

                VeDaoHam(app, d, bac);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function VeDaoHam(app, d, bac)
            ax = app.DhAxes;
            cla(ax);
            x0 = app.DhX0.Value;
            if strcmp(app.DhNguon.Value, 'Dữ liệu x, y')
                [x, y] = DocXY(app, app.DhX, app.DhY);
                plot(ax, x, y, 'ro-', 'LineWidth', 1.2);
                y0 = GiaTriLagrange(x, y, x0);
                rong = (max(x) - min(x))/4;
            else
                f = DocHam(app.DhFx.Value);
                rong = max(1, 20*app.DhH.Value);
                xx = linspace(x0 - rong, x0 + rong, 400);
                plot(ax, xx, f(xx), 'b-', 'LineWidth', 1.5);
                y0 = f(x0);
            end
            hold(ax, 'on');
            ten = {'Hàm / dữ liệu'};
            if bac == 1
                xt = linspace(x0 - rong, x0 + rong, 2);
                plot(ax, xt, y0 + d*(xt - x0), 'g--', 'LineWidth', 1.5);
                ten{end+1} = 'Tiếp tuyến tại x0';
            end
            plot(ax, x0, y0, 'ks', 'MarkerFaceColor', 'k');
            ten{end+1} = 'x0';
            hold(ax, 'off');
            grid(ax, 'on');
            legend(ax, ten, 'Location', 'best');
            title(ax, sprintf('Đạo hàm bậc %d tại x0 = %g: %.6g', bac, x0, d));
        end

        % ---------- Tab Tích phân ----------
        function TpNguonChanged(app, ~)
            laDuLieu = strcmp(app.TpNguon.Value, 'Dữ liệu x, y');
            app.TpX.Enable = laDuLieu;
            app.TpY.Enable = laDuLieu;
            app.TpFx.Enable = ~laDuLieu;
            app.TpA.Enable = ~laDuLieu;
            app.TpB.Enable = ~laDuLieu;
            app.TpN.Enable = ~laDuLieu;
        end

        function I = TinhTichPhan(app, phuongPhap)
            if strcmp(app.TpNguon.Value, 'Dữ liệu x, y')
                [x, y] = DocXY(app, app.TpX, app.TpY);
                switch phuongPhap
                    case 'Hình thang',  I = TichPhanDuLieu(x, y, 'hinhthang');
                    case 'Simpson 1/3', I = TichPhanDuLieu(x, y, 'simpson13');
                    otherwise,          I = TichPhanDuLieu(x, y, 'simpson38');
                end
            else
                f = DocHam(app.TpFx.Value);
                a = app.TpA.Value; b = app.TpB.Value; N = app.TpN.Value;
                switch phuongPhap
                    case 'Hình thang',  I = TichPhanHinhThang(f, a, b, N);
                    case 'Simpson 1/3', I = TichPhanSimpson13(f, a, b, N);
                    otherwise,          I = TichPhanSimpson38(f, a, b, N);
                end
            end
        end

        function TpNutTinhPushed(app, ~)
            try
                I = TinhTichPhan(app, app.TpPhuongPhap.Value);
                app.TpKetQua.Value = So(app, I);

                % Bảng so sánh 3 phương pháp
                bang = cell(0, 3);
                laHam = strcmp(app.TpNguon.Value, 'Hàm số f(x)');
                if laHam
                    f = DocHam(app.TpFx.Value);
                    Ic = integral(f, app.TpA.Value, app.TpB.Value);
                end
                for k = 1:numel(app.TpPhuongPhap.Items)
                    pp = app.TpPhuongPhap.Items{k};
                    try
                        v = TinhTichPhan(app, pp);
                        if laHam
                            ss = sprintf('%.3e', abs(v - Ic));
                        else
                            ss = '-';
                        end
                        bang(end+1, :) = {pp, So(app, v), ss}; %#ok<AGROW>
                    catch loi
                        bang(end+1, :) = {pp, loi.message, '-'}; %#ok<AGROW>
                    end
                end
                if laHam
                    bang(end+1, :) = {'integral (MATLAB)', So(app, Ic), '0'};
                end
                app.TpBang.Data = bang;
                VeTichPhan(app, I);
            catch loi
                BaoLoi(app, loi);
            end
        end

        function VeTichPhan(app, I)
            ax = app.TpAxes;
            cla(ax);
            if strcmp(app.TpNguon.Value, 'Dữ liệu x, y')
                [x, y] = DocXY(app, app.TpX, app.TpY);
                [x, idx] = sort(x); y = y(idx);
                area(ax, x, y, 'FaceColor', [0.75 0.85 1], 'EdgeColor', 'none');
                hold(ax, 'on');
                plot(ax, x, y, 'ro-', 'LineWidth', 1.2);
            else
                f = DocHam(app.TpFx.Value);
                a = app.TpA.Value; b = app.TpB.Value; N = app.TpN.Value;
                xx = linspace(a, b, 400);
                area(ax, xx, f(xx), 'FaceColor', [0.75 0.85 1], 'EdgeColor', 'none');
                hold(ax, 'on');
                plot(ax, xx, f(xx), 'b-', 'LineWidth', 1.5);
                xn = linspace(a, b, N + 1);
                stem(ax, xn, f(xn), 'r', 'Marker', '.');
            end
            hold(ax, 'off');
            grid(ax, 'on');
            title(ax, sprintf('%s: I ≈ %.8g', app.TpPhuongPhap.Value, I));
        end
    end

    % ===================== TẠO GIAO DIỆN =====================
    methods (Access = private)

        function o = NhanVaO(app, tab, nhan, y, loai, giaTri)
            % Tạo 1 nhãn + 1 ô nhập ở cột trái, hàng có tọa độ y
            uilabel(tab, 'Text', nhan, 'Position', [20 y 150 22], 'HorizontalAlignment', 'right');
            switch loai
                case 'chu'
                    o = uieditfield(tab, 'text', 'Value', giaTri, 'Position', [180 y 200 22]);
                case 'so'
                    o = uieditfield(tab, 'numeric', 'Value', giaTri, 'Position', [180 y 200 22], ...
                        'ValueDisplayFormat', '%.10g');
                case 'ketqua'
                    o = uieditfield(tab, 'text', 'Value', giaTri, 'Position', [180 y 200 22], ...
                        'Editable', 'off', 'BackgroundColor', [0.94 0.97 1], 'FontWeight', 'bold');
            end
        end

        function TaoTabNghiem(app)
            t = uitab(app.TabGroup, 'Title', 'Nghiệm');
            app.TabNghiem = t;
            app.NgFx     = NhanVaO(app, t, 'Phương trình f(x) = 0', 520, 'chu', 'x^3 - x - 2');
            app.NgA      = NhanVaO(app, t, 'Khoảng phân ly: a', 485, 'so', 1);
            app.NgB      = NhanVaO(app, t, 'b', 450, 'so', 2);
            app.NgSaiSo  = NhanVaO(app, t, 'Sai số cho phép', 415, 'so', 1e-6);
            uilabel(t, 'Text', 'Phương pháp', 'Position', [20 380 150 22], 'HorizontalAlignment', 'right');
            app.NgPhuongPhap = uidropdown(t, 'Items', {'Chia đôi', 'Lặp', 'Newton (tiếp tuyến)'}, ...
                'Position', [180 380 200 22]);
            app.NgGx     = NhanVaO(app, t, 'Hàm lặp g(x) (PP lặp)', 345, 'chu', '(x + 2)^(1/3)');
            uilabel(t, 'Text', '(để trống: tự tạo g(x) = x - f(x)/f''(c))', 'Position', [180 325 220 18], ...
                'FontSize', 10, 'FontColor', [0.4 0.4 0.4]);
            app.NgNutVe  = uibutton(t, 'push', 'Text', 'Vẽ đồ thị', 'Position', [60 285 140 28], ...
                'ButtonPushedFcn', createCallbackFcn(app, @NgNutVePushed, true));
            app.NgNutTim = uibutton(t, 'push', 'Text', 'Tìm nghiệm', 'Position', [220 285 140 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @NgNutTimPushed, true));
            app.NgKetQua = NhanVaO(app, t, 'Kết quả nghiệm', 240, 'ketqua', '');
            app.NgSoLan  = NhanVaO(app, t, 'Số lần lặp', 205, 'ketqua', '');
            app.NgGhiChu = uilabel(t, 'Text', '', 'Position', [20 150 370 40], 'WordWrap', 'on', ...
                'FontColor', [0.6 0.2 0]);
            app.NgAxes = uiaxes(t, 'Position', [400 250 540 300]);
            xlabel(app.NgAxes, 'x'); ylabel(app.NgAxes, 'f(x)');
            app.NgBang = uitable(t, 'Position', [400 15 540 225], 'ColumnName', {'n', 'x(n)', 'sai lệch'});
        end

        function TaoTabNoiSuy(app)
            t = uitab(app.TabGroup, 'Title', 'Nội suy');
            app.TabNoiSuy = t;
            app.NsX = NhanVaO(app, t, 'Dữ liệu x', 520, 'chu', '0 1 2 4');
            app.NsY = NhanVaO(app, t, 'Dữ liệu y', 485, 'chu', '1 3 2 5');
            uilabel(t, 'Text', 'Phương pháp nội suy', 'Position', [20 450 150 22], 'HorizontalAlignment', 'right');
            app.NsPhuongPhap = uidropdown(t, 'Items', {'Newton', 'Lagrange'}, 'Position', [180 450 200 22]);
            app.NsNutDaThuc = uibutton(t, 'push', 'Text', 'Tìm đa thức nội suy', 'Position', [180 410 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @NsNutDaThucPushed, true));
            uilabel(t, 'Text', 'Kết quả đa thức', 'Position', [20 370 150 22], 'HorizontalAlignment', 'right');
            app.NsDaThuc = uitextarea(t, 'Position', [20 300 360 65], 'Editable', 'off', ...
                'BackgroundColor', [0.94 0.97 1]);
            app.NsXp = NhanVaO(app, t, 'Giá trị cần nội suy x', 260, 'chu', '3');
            app.NsNutNoiSuy = uibutton(t, 'push', 'Text', 'Nội suy', 'Position', [180 220 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @NsNutNoiSuyPushed, true));
            app.NsKetQua = NhanVaO(app, t, 'Kết quả nội suy', 180, 'ketqua', '');
            app.NsAxes = uiaxes(t, 'Position', [400 250 540 300]);
            xlabel(app.NsAxes, 'x'); ylabel(app.NsAxes, 'y');
            app.NsBang = uitable(t, 'Position', [400 15 540 225]);
            uilabel(t, 'Text', 'Bảng: tỷ sai phân (Newton) hoặc dữ liệu (Lagrange)', ...
                'Position', [20 20 360 22], 'FontColor', [0.4 0.4 0.4]);
        end

        function TaoTabHoiQuy(app)
            t = uitab(app.TabGroup, 'Title', 'Hồi quy');
            app.TabHoiQuy = t;
            app.HqX = NhanVaO(app, t, 'Dữ liệu x', 520, 'chu', '2.5 3.5 5 6 7.5 10 12.5 15 17.5 20');
            app.HqY = NhanVaO(app, t, 'Dữ liệu y', 485, 'chu', '13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3');
            uilabel(t, 'Text', 'Phương pháp hồi quy', 'Position', [20 450 150 22], 'HorizontalAlignment', 'right');
            app.HqPhuongPhap = uidropdown(t, 'Items', {'Tuyến tính: y = a0 + a1·x', 'Hàm mũ: y = a·x^b', ...
                'Mũ e: y = a·e^(bx)', 'Logarit: y = a + b·ln(x)'}, 'Position', [180 450 200 22]);
            app.HqNutHoiQuy = uibutton(t, 'push', 'Text', 'Hồi quy', 'Position', [180 410 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @HqNutHoiQuyPushed, true));
            app.HqNutSoSanh = uibutton(t, 'push', 'Text', 'So sánh 4 mô hình', 'Position', [20 410 150 28], ...
                'ButtonPushedFcn', createCallbackFcn(app, @HqNutSoSanhPushed, true));
            uilabel(t, 'Text', 'Kết quả phương trình hồi quy', 'Position', [20 370 360 22]);
            app.HqPhuongTrinh = uitextarea(t, 'Position', [20 280 360 85], 'Editable', 'off', ...
                'BackgroundColor', [0.94 0.97 1]);
            app.HqXp = NhanVaO(app, t, 'Giá trị cần dự đoán x', 240, 'chu', '25');
            app.HqNutDuDoan = uibutton(t, 'push', 'Text', 'Dự đoán', 'Position', [180 200 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @HqNutDuDoanPushed, true));
            app.HqKetQua = NhanVaO(app, t, 'Kết quả dự đoán', 160, 'ketqua', '');
            app.HqAxes = uiaxes(t, 'Position', [400 20 540 530]);
            xlabel(app.HqAxes, 'x'); ylabel(app.HqAxes, 'y');
        end

        function TaoTabDaoHam(app)
            t = uitab(app.TabGroup, 'Title', 'Đạo hàm');
            app.TabDaoHam = t;
            uilabel(t, 'Text', 'Nguồn', 'Position', [20 520 150 22], 'HorizontalAlignment', 'right');
            app.DhNguon = uidropdown(t, 'Items', {'Dữ liệu x, y', 'Hàm số f(x)'}, 'Position', [180 520 200 22], ...
                'ValueChangedFcn', createCallbackFcn(app, @DhNguonChanged, true));
            app.DhX  = NhanVaO(app, t, 'Dữ liệu x', 485, 'chu', '0.1 0.3 0.5 0.7 0.9');
            app.DhY  = NhanVaO(app, t, 'Dữ liệu y', 450, 'chu', '0.1002 0.3047 0.5236 0.7754 1.1198');
            uilabel(t, 'Text', 'hoặc', 'Position', [180 425 200 20], 'HorizontalAlignment', 'center', ...
                'FontAngle', 'italic');
            app.DhFx = NhanVaO(app, t, 'Hàm số f(x)', 400, 'chu', 'exp(x)*sin(x)');
            app.DhH  = NhanVaO(app, t, 'Bước h', 365, 'so', 0.01);
            uilabel(t, 'Text', 'Sai số', 'Position', [20 330 150 22], 'HorizontalAlignment', 'right');
            app.DhSaiSo = uidropdown(t, 'Items', {'O(h)', 'O(h^2)'}, 'Value', 'O(h^2)', 'Position', [180 330 200 22]);
            uilabel(t, 'Text', 'Phương pháp', 'Position', [20 295 150 22], 'HorizontalAlignment', 'right');
            app.DhPhuongPhap = uidropdown(t, 'Items', {'Xấp xỉ tiến'}, 'Position', [180 295 200 22]);
            uilabel(t, 'Text', 'Bậc đạo hàm', 'Position', [20 260 150 22], 'HorizontalAlignment', 'right');
            app.DhBac = uispinner(t, 'Limits', [1 4], 'Value', 1, 'Step', 1, 'RoundFractionalValues', 'on', ...
                'Position', [180 260 200 22]);
            app.DhX0 = NhanVaO(app, t, 'Giá trị cần tính đạo hàm x0', 225, 'so', 0.5);
            app.DhNutTinh = uibutton(t, 'push', 'Text', 'Tính đạo hàm', 'Position', [180 185 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @DhNutTinhPushed, true));
            app.DhKetQua = NhanVaO(app, t, 'Kết quả', 145, 'ketqua', '');
            app.DhGhiChu = uilabel(t, 'Text', '', 'Position', [20 100 370 35], 'WordWrap', 'on', ...
                'FontColor', [0.6 0.2 0]);
            app.DhAxes = uiaxes(t, 'Position', [400 250 540 300]);
            xlabel(app.DhAxes, 'x'); ylabel(app.DhAxes, 'y');
            app.DhBang = uitable(t, 'Position', [400 15 540 225], ...
                'ColumnName', {'Phương pháp', 'Sai số', 'Kết quả'});
            DhNguonChanged(app);
        end

        function TaoTabTichPhan(app)
            t = uitab(app.TabGroup, 'Title', 'Tích phân');
            app.TabTichPhan = t;
            uilabel(t, 'Text', 'Nguồn', 'Position', [20 520 150 22], 'HorizontalAlignment', 'right');
            app.TpNguon = uidropdown(t, 'Items', {'Dữ liệu x, y', 'Hàm số f(x)'}, 'Value', 'Hàm số f(x)', ...
                'Position', [180 520 200 22], 'ValueChangedFcn', createCallbackFcn(app, @TpNguonChanged, true));
            app.TpX  = NhanVaO(app, t, 'Dữ liệu x', 485, 'chu', '0 0.25 0.5 0.75 1 1.25 1.5');
            app.TpY  = NhanVaO(app, t, 'Dữ liệu y', 450, 'chu', '0 0.0605 0.4794 1.3817 2.5244 3.9649 5.0167');
            uilabel(t, 'Text', 'hoặc', 'Position', [180 425 200 20], 'HorizontalAlignment', 'center', ...
                'FontAngle', 'italic');
            app.TpFx = NhanVaO(app, t, 'Hàm số f(x)', 400, 'chu', 'x^3*sin(x)');
            app.TpA  = NhanVaO(app, t, 'Cận dưới a', 365, 'so', 0);
            app.TpB  = NhanVaO(app, t, 'Cận trên b', 330, 'so', 1);
            app.TpN  = NhanVaO(app, t, 'Số đoạn con N', 295, 'so', 12);
            uilabel(t, 'Text', 'Phương pháp', 'Position', [20 260 150 22], 'HorizontalAlignment', 'right');
            app.TpPhuongPhap = uidropdown(t, 'Items', {'Hình thang', 'Simpson 1/3', 'Simpson 3/8'}, ...
                'Position', [180 260 200 22]);
            app.TpNutTinh = uibutton(t, 'push', 'Text', 'Tính tích phân', 'Position', [180 220 200 28], ...
                'FontWeight', 'bold', 'ButtonPushedFcn', createCallbackFcn(app, @TpNutTinhPushed, true));
            app.TpKetQua = NhanVaO(app, t, 'Kết quả', 180, 'ketqua', '');
            uilabel(t, 'Text', ['Lưu ý: Simpson 1/3 cần N chẵn, Simpson 3/8 cần N chia hết cho 3. ' ...
                'Với dữ liệu x, y thì N = số điểm - 1 và x phải cách đều.'], ...
                'Position', [20 110 370 55], 'WordWrap', 'on', 'FontColor', [0.4 0.4 0.4]);
            app.TpAxes = uiaxes(t, 'Position', [400 250 540 300]);
            xlabel(app.TpAxes, 'x'); ylabel(app.TpAxes, 'f(x)');
            app.TpBang = uitable(t, 'Position', [400 15 540 225], ...
                'ColumnName', {'Phương pháp', 'Kết quả', 'Sai số so với integral'});
            TpNguonChanged(app);
        end

        function TaoTabGioiThieu(app)
            t = uitab(app.TabGroup, 'Title', 'Giới thiệu nhóm');
            app.TabGioiThieu = t;
            uilabel(t, 'Text', 'ỨNG DỤNG PHƯƠNG PHÁP TÍNH VỚI MATLAB', 'Position', [100 490 760 40], ...
                'FontSize', 22, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'FontColor', [0 0.3 0.6]);
            uilabel(t, 'Text', {'Đồ án Thực hành Phương pháp tính', ...
                'Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM'}, ...
                'Position', [100 430 760 50], 'FontSize', 14, 'HorizontalAlignment', 'center');
            uitable(t, 'Position', [120 300 720 60], 'RowName', {}, ...
                'ColumnName', {'TT', 'Họ và tên', 'MSSV', 'Lớp', 'Nhiệm vụ', 'Đóng góp'}, ...
                'ColumnWidth', {35, 130, 85, 60, 320, 85}, ...
                'Data', {1, 'Từ Đăng Khoa', '23207072', 'DKD2', 'Toàn bộ thuật toán, giao diện, báo cáo', '100%'});
            uilabel(t, 'Text', {'Chức năng:', ...
                '• Nghiệm: chia đôi, lặp, Newton (tiếp tuyến), vẽ đồ thị, bảng các bước lặp', ...
                '• Nội suy: đa thức Newton (kèm bảng tỷ sai phân), Lagrange, tính giá trị nội suy', ...
                '• Hồi quy: tuyến tính, hàm mũ y = a·x^b, mũ e y = a·e^(bx), logarit, so sánh r²', ...
                '• Đạo hàm: xấp xỉ tiến, lùi, trung tâm với O(h), O(h²), bậc 1 đến 4, từ dữ liệu hoặc hàm số', ...
                '• Tích phân: hình thang, Simpson 1/3, Simpson 3/8, từ dữ liệu hoặc hàm số'}, ...
                'Position', [180 120 640 160], 'FontSize', 13, 'VerticalAlignment', 'top');
        end

        function createComponents(app)
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [80 60 960 600];
            app.UIFigure.Name = 'Đồ án Phương pháp tính - MATLAB';
            try
                theme(app.UIFigure, 'light');   % giao diện sáng để chụp ảnh báo cáo rõ hơn
            catch
            end
            app.TabGroup = uitabgroup(app.UIFigure, 'Position', [0 0 960 600]);
            TaoTabNghiem(app);
            TaoTabNoiSuy(app);
            TaoTabHoiQuy(app);
            TaoTabDaoHam(app);
            TaoTabTichPhan(app);
            TaoTabGioiThieu(app);
            app.UIFigure.Visible = 'on';
        end
    end

    % ===================== KHỞI TẠO / ĐÓNG ỨNG DỤNG =====================
    methods (Access = public)

        function app = DoAnPPT
            addpath(fullfile(fileparts(mfilename('fullpath')), 'ham'));
            createComponents(app);
            registerApp(app, app.UIFigure);
            if nargout == 0
                clear app
            end
        end

        function delete(app)
            delete(app.UIFigure);
        end
    end
end
