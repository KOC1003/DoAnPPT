function KiemTraN(N, boi)
% KiemTraN  N phai la so nguyen duong va chia het cho 'boi'.
if N < 1 || N ~= round(N)
    error('So doan con N phai la so nguyen duong.');
end
if mod(N, boi) ~= 0
    switch boi
        case 2
            error('Simpson 1/3 can N chan (N = %d).', N);
        case 3
            error('Simpson 3/8 can N chia het cho 3 (N = %d).', N);
    end
end
end
