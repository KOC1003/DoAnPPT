% ChupAnhApp  Tu dong chay app qua cac truong hop kiem thu va luu anh tung tab
% vao thu muc baocao/hinh (dung exportapp). Chay tu thu muc code:
%   >> run('kiemthu/ChupAnhApp.m')
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
out = fullfile(here, '..', '..', 'baocao', 'hinh');
app = DoAnPPT;
drawnow; pause(1);
bam  = @(nut) feval(nut.ButtonPushedFcn, nut, []);
doi  = @(dd) feval(dd.ValueChangedFcn, dd, []);
chup = @(ten) exportapp(app.UIFigure, fullfile(out, [ten '.png']));

% ----- Nghiem -----
app.TabGroup.SelectedTab = app.TabNghiem;
app.NgPhuongPhap.Value = 'Chia đôi';            bam(app.NgNutTim); drawnow; chup('app_nghiem_chiadoi');
app.NgPhuongPhap.Value = 'Lặp';                 bam(app.NgNutTim); drawnow; chup('app_nghiem_lap');
app.NgPhuongPhap.Value = 'Newton (tiếp tuyến)'; bam(app.NgNutTim); drawnow; chup('app_nghiem_newton');

% ----- Noi suy -----
app.TabGroup.SelectedTab = app.TabNoiSuy;
app.NsPhuongPhap.Value = 'Newton';   bam(app.NsNutNoiSuy); drawnow; chup('app_noisuy_newton');
app.NsPhuongPhap.Value = 'Lagrange'; bam(app.NsNutNoiSuy); drawnow; chup('app_noisuy_lagrange');

% ----- Hoi quy -----
app.TabGroup.SelectedTab = app.TabHoiQuy;
app.HqPhuongPhap.Value = 'Tuyến tính: y = a0 + a1·x'; bam(app.HqNutDuDoan); drawnow; chup('app_hoiquy_tuyentinh');
app.HqPhuongPhap.Value = 'Hàm mũ: y = a·x^b';         bam(app.HqNutDuDoan); drawnow; chup('app_hoiquy_hammu');
app.HqPhuongPhap.Value = 'Mũ e: y = a·e^(bx)';        bam(app.HqNutDuDoan); drawnow; chup('app_hoiquy_mue');
bam(app.HqNutSoSanh); drawnow; chup('app_hoiquy_sosanh');

% ----- Dao ham -----
app.TabGroup.SelectedTab = app.TabDaoHam;
app.DhNguon.Value = 'Dữ liệu x, y'; doi(app.DhNguon);
app.DhPhuongPhap.Value = 'Xấp xỉ trung tâm'; app.DhX0.Value = 0.5;
bam(app.DhNutTinh); drawnow; chup('app_daoham_dulieu');
app.DhNguon.Value = 'Hàm số f(x)'; doi(app.DhNguon);
app.DhPhuongPhap.Value = 'Xấp xỉ tiến'; app.DhX0.Value = 1;
bam(app.DhNutTinh); drawnow; chup('app_daoham_ham');

% ----- Tich phan -----
app.TabGroup.SelectedTab = app.TabTichPhan;
app.TpNguon.Value = 'Hàm số f(x)'; doi(app.TpNguon);
app.TpPhuongPhap.Value = 'Simpson 1/3'; bam(app.TpNutTinh); drawnow; chup('app_tichphan_ham');
app.TpNguon.Value = 'Dữ liệu x, y'; doi(app.TpNguon);
app.TpPhuongPhap.Value = 'Simpson 3/8'; bam(app.TpNutTinh); drawnow; chup('app_tichphan_dulieu');

% ----- Gioi thieu -----
app.TabGroup.SelectedTab = app.TabGioiThieu; drawnow; chup('app_gioithieu');
disp('Da luu anh vao baocao/hinh');
