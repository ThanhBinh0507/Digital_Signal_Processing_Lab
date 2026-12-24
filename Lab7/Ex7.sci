// ===== Exercise 7 : tich chap tuyen tinh bang DFT (bo sung 0) =====
clc; clear;

// Bo sung 0 cho ca hai day den do dai L = Lx + Lh - 1 roi nhan pho
function y = linconv_fft(x, h)
    Lx = length(x); Lh = length(h); L = Lx + Lh - 1;
    X = fft([x zeros(1, L - Lx)]);
    H = fft([h zeros(1, L - Lh)]);
    y = ifft(X .* H);
    if isreal(x) & isreal(h) then y = real(y); end
endfunction

// Thu 1: hai day ngan khac do dai
x = [1 2 3 4 5]; h = [1 -1 2];
mprintf("linconv_fft: "); mprintf("%7.3f", linconv_fft(x, h)'); mprintf("\n");
mprintf("conv       : "); mprintf("%7.3f", conv(x, h)'); mprintf("\n");

// Thu 2: hai day ngau nhien do dai 30 va 12
rand("seed", 1);
x = rand(1, 30); h = rand(1, 12);
y1 = linconv_fft(x, h); y2 = conv(x, h);
mprintf("Do dai: %d (= 30 + 12 - 1), max |sai lech| = %g\n", length(y1), max(abs(y1 - y2)));

n = 0:length(y2)-1;
scf(0); clf();
subplot(2,1,1);
plot(n, y2, "bo"); plot(n, y1, "r+");
legend(["conv", "linconv_fft"], "in_upper_right"); xgrid(color("grey"));
xtitle("Tich chap tuyen tinh: day 30 diem va day 12 diem", "n", "y(n)");
subplot(2,1,2);
plot2d3(n, abs(y1 - y2)); plot(n, abs(y1 - y2), "ko"); xgrid(color("grey"));
xtitle("Sai lech |linconv_fft - conv|", "n", "");
