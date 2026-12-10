function f = DocHam(s)
% DocHam  Chuyen chuoi bieu thuc theo bien x thanh ham (function handle).
%   f = DocHam('x^3 - 2*x - 5')  ->  f = @(x) x.^3 - 2.*x - 5
%   Cac phep * / ^ duoc doi sang phep tinh tung phan tu de dung duoc voi vector.
s = strtrim(char(s));
if isempty(s)
    error('Chua nhap ham so.');
end
s = strrep(s, '.*', '*');
s = strrep(s, './', '/');
s = strrep(s, '.^', '^');
s = strrep(s, '*', '.*');
s = strrep(s, '/', './');
s = strrep(s, '^', '.^');
try
    g = str2func(['@(x) ' s]);
    v = g(1);   % thu tinh tai x = 1 de bat loi cu phap som
    if ~isnumeric(v)
        error('loi');
    end
    % Cong them 0*x de ham hang (vd f(x) = 5) cung tra ve vector khi x la vector
    f = @(x) g(x) + 0*x;
catch
    error('Bieu thuc ham so khong hop le: %s', s);
end
end
