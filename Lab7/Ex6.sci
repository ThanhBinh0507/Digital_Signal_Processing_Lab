// ===== Exercise 6 : kiem chung tinh chat tich chap vong cua DFT =====
clc; clear;

// Tich chap vong dung DFT (FFT): y = IDFT{ DFT(x) . DFT(h) }
function y = circconv_dft(x, h)
    if length(x) <> length(h) then error("x va h phai cung do dai"); end
    y = ifft(fft(x) .* fft(h));
    if isreal(x) & isreal(h) then y = real(y); end   // bo phan ao do lam tron
endfunction

// Tich chap vong tinh truc tiep: y(n) = sum_m x(m) h((n-m) mod N)
function y = circconv_direct(x, h)
    if length(x) <> length(h) then error("x va h phai cung do dai"); end
    N = length(x); y = zeros(1, N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1) + x(m+1) * h(pmodulo(n-m, N) + 1);
        end
    end
endfunction

// Thu 1: tin hieu cua Exercise 4
g = [1 2 1 -1]; h = [0 1/3 -1/3 1/3];
y1 = circconv_dft(g, h); y2 = circconv_direct(g, h);
mprintf("Ex4 - DFT   : "); mprintf("%8.4f", y1'); mprintf("\n");
mprintf("Ex4 - truc tiep: "); mprintf("%8.4f", y2'); mprintf("\n");

// Thu 2: hai day ngau nhien N = 16
rand("seed", 0);
N = 16; x = rand(1, N); h = rand(1, N);
y1 = circconv_dft(x, h); y2 = circconv_direct(x, h);
mprintf("N = 16: max |y_dft - y_truc_tiep| = %g\n", max(abs(y1 - y2)));

n = 0:N-1;
scf(0); clf();
subplot(2,1,1);
plot(n, y2, "bo"); plot(n, y1, "r+");
legend(["truc tiep", "dung DFT"], "in_upper_right"); xgrid(color("grey"));
xtitle("Tich chap vong 16 diem cua hai day ngau nhien", "n", "y(n)");
subplot(2,1,2);
plot2d3(n, abs(y1 - y2)); plot(n, abs(y1 - y2), "ko"); xgrid(color("grey"));
xtitle("Sai lech |y_DFT(n) - y_truc_tiep(n)|", "n", "");
