// ===== Exercise 5 : DFT 20 diem cua x(n) = sin(2*pi*2*n/N) =====
clc; clear;
N = 20; n = 0:N-1; k = 0:N-1;
x = sin(2*%pi*2*n/N);
X = clean(fft(x), 1e-10);                 // lam tron cac sai so ~1e-15 ve 0

mprintf("  k       Re X(k)     Im X(k)\n");
for i = 1:N
    mprintf("%3d   %10.4f  %10.4f\n", k(i), real(X(i)), imag(X(i)));
end

ph = atan(imag(X), real(X));              // pha (= 0 khi X(k) = 0)
scf(0); clf();
subplot(3,1,1);
plot2d3(n, x); plot(n, x, "bo"); xgrid(color("grey"));
xtitle("x(n) = sin(2*pi*2n/20), 0 <= n <= 19", "n", "x(n)");
subplot(3,1,2);
plot2d3(k, abs(X)); plot(k, abs(X), "ro"); xgrid(color("grey"));
xtitle("|X(k)|", "k", "");
subplot(3,1,3);
plot2d3(k, ph); plot(k, ph, "ro"); xgrid(color("grey"));
xtitle("Pha X(k) (rad)", "k", "rad");
