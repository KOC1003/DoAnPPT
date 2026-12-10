function s = DaThucThanhChuoi(c, soLe)
% DaThucThanhChuoi  Doi vector he so (bac giam dan) thanh chuoi de hien thi.
%   DaThucThanhChuoi([1 0 -2 5]) -> 'P(x) = x^3 - 2*x + 5'
if nargin < 2, soLe = 6; end
c(abs(c) < 1e-12*max(1, max(abs(c)))) = 0;
n = length(c) - 1;
s = '';
for k = 1:length(c)
    if c(k) == 0, continue; end
    e = n - k + 1;
    a = abs(c(k));
    so = num2str(a, soLe);
    if e == 0
        t = so;
    else
        if a == 1, he = ''; else, he = [so '*']; end
        if e == 1, t = [he 'x']; else, t = sprintf('%sx^%d', he, e); end
    end
    if isempty(s)
        if c(k) < 0, s = ['-' t]; else, s = t; end
    elseif c(k) < 0
        s = [s ' - ' t];
    else
        s = [s ' + ' t];
    end
end
if isempty(s), s = '0'; end
s = ['P(x) = ' s];
end
