function q = UocLuongHeSoCo(g, a, b)
% UocLuongHeSoCo  Uoc luong q = max|g'(x)| tren [a, b] (dieu kien hoi tu cua phuong phap lap).
h = 1e-6;
xs = linspace(a, b, 201);
q = 0;
for i = 1:length(xs)
    q = max(q, abs((g(xs(i) + h) - g(xs(i) - h))/(2*h)));
end
end
