function r2 = HeSoXacDinh(y, yMoHinh)
% HeSoXacDinh  He so xac dinh r^2 = (St - Sr)/St, tinh tren du lieu goc.
ym = mean(y);
St = sum((y - ym).^2);
Sr = sum((y - yMoHinh).^2);
if St == 0
    r2 = 1;
else
    r2 = (St - Sr)/St;
end
end
