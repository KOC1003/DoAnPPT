function v = DocVector(s)
% DocVector  Doc chuoi so (vd '1 2 3', '[1,2,3]', '0:0.5:2') thanh vector hang.
s = strtrim(char(s));
if isempty(s)
    error('Chua nhap du lieu.');
end
[v, ok] = str2num(s); %#ok<ST2NM>
if ~ok || isempty(v) || ~isnumeric(v) || any(~isfinite(v(:)))
    error('Du lieu khong hop le: %s', s);
end
v = v(:).';
end
