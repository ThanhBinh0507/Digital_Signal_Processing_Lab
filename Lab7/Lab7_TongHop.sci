// =====================================================================
// LAB 7 - DFT VA FFT : TONG HOP CODE SCILAB (Exercise 1 - 8)
// Chay toan bo: exec("Lab7_TongHop.sci", -1)
// Moi bai ve tren mot cua so do thi rieng: Ex5 -> 1, Ex6 -> 2, Ex7 -> 3, Ex8 -> 4
// =====================================================================
clc; clear;

// ------------------------- CAC HAM DUNG CHUNG -------------------------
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

// Bo sung 0 cho ca hai day den do dai L = Lx + Lh - 1 roi nhan pho
function y = linconv_fft(x, h)
    Lx = length(x); Lh = length(h); L = Lx + Lh - 1;
    X = fft([x zeros(1, L - Lx)]);
    H = fft([h zeros(1, L - Lh)]);
    y = ifft(X .* H);
    if isreal(x) & isreal(h) then y = real(y); end
endfunction

// ---------------------------------------------------------------------
// ===== Exercise 1 - 4 : kiem chung ket qua tinh tay bang fft =====
// Ex1
mprintf("Ex1a: X = "); disp(fft([20 5]));
mprintf("Ex1b: X = "); disp(fft([3 2 5 1]));

// Ex2: dien cac mau le bang tinh doi xung X(N-k) = conj(X(k)), N = 9
X = zeros(1,9);
X(1) = 3.1; X(3) = 2.5+4.6*%i; X(5) = -1.7+5.2*%i; X(7) = 9.3+6.3*%i; X(9) = 5.5-8.0*%i;
for k = [1 3 5 7]
    X(k+1) = conj(X(9-k+1));
end
mprintf("Ex2: X(1), X(3), X(5), X(7) = "); disp(X([2 4 6 8]));
mprintf("Ex2: max |imag(ifft(X))| = %g (x(n) thuc)\n", max(abs(imag(ifft(X)))));

// Ex3: g(n) = W5^(-2n) x(n)
N = 5; n = 0:N-1;
x = ifft([5 6 1 2 9]);
g = exp(%i*2*%pi*2*n/N) .* x;
mprintf("Ex3: G(k) = "); disp(clean(fft(g)));

// Ex4: tich chap vong 4 diem qua DFT
g = [1 2 1 -1]; h = [0 1/3 -1/3 1/3];
mprintf("Ex4: g (*) h = "); disp(clean(real(ifft(fft(g) .* fft(h)))));

// ---------------------------------------------------------------------
// ===== Exercise 5 : DFT 20 diem cua x(n) = sin(2*pi*2*n/N) =====
N = 20; n = 0:N-1; k = 0:N-1;
x = sin(2*%pi*2*n/N);
X = clean(fft(x), 1e-10);                 // lam tron cac sai so ~1e-15 ve 0

mprintf("  k       Re X(k)     Im X(k)\n");
for i = 1:N
    mprintf("%3d   %10.4f  %10.4f\n", k(i), real(X(i)), imag(X(i)));
end

ph = atan(imag(X), real(X));              // pha (= 0 khi X(k) = 0)
scf(1); clf();
subplot(3,1,1);
plot2d3(n, x); plot(n, x, "bo"); xgrid(color("grey"));
xtitle("x(n) = sin(2*pi*2n/20), 0 <= n <= 19", "n", "x(n)");
subplot(3,1,2);
plot2d3(k, abs(X)); plot(k, abs(X), "ro"); xgrid(color("grey"));
xtitle("|X(k)|", "k", "");
subplot(3,1,3);
plot2d3(k, ph); plot(k, ph, "ro"); xgrid(color("grey"));
xtitle("Pha X(k) (rad)", "k", "rad");

// ---------------------------------------------------------------------
// ===== Exercise 6 : kiem chung tinh chat tich chap vong cua DFT =====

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
scf(2); clf();
subplot(2,1,1);
plot(n, y2, "bo"); plot(n, y1, "r+");
legend(["truc tiep", "dung DFT"], "in_upper_right"); xgrid(color("grey"));
xtitle("Tich chap vong 16 diem cua hai day ngau nhien", "n", "y(n)");
subplot(2,1,2);
plot2d3(n, abs(y1 - y2)); plot(n, abs(y1 - y2), "ko"); xgrid(color("grey"));
xtitle("Sai lech |y_DFT(n) - y_truc_tiep(n)|", "n", "");

// ---------------------------------------------------------------------
// ===== Exercise 7 : tich chap tuyen tinh bang DFT (bo sung 0) =====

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
scf(3); clf();
subplot(2,1,1);
plot(n, y2, "bo"); plot(n, y1, "r+");
legend(["conv", "linconv_fft"], "in_upper_right"); xgrid(color("grey"));
xtitle("Tich chap tuyen tinh: day 30 diem va day 12 diem", "n", "y(n)");
subplot(2,1,2);
plot2d3(n, abs(y1 - y2)); plot(n, abs(y1 - y2), "ko"); xgrid(color("grey"));
xtitle("Sai lech |linconv_fft - conv|", "n", "");

// ---------------------------------------------------------------------
// ===== Exercise 8 : bon cach tinh tich chap tuyen tinh =====
rand("seed", 2);
x = rand(1,126);
g = rand(1,126);                          // conv dung co do dai 126+126-1 = 251

// METHOD 1
y1 = conv(x, g);
// METHOD 2 (do dai FFT 246)
y2 = real(ifft(fft([x zeros(1,120)]) .* fft([g zeros(1,120)])));
// METHOD 3 (do dai FFT 251)
y3 = real(ifft(fft([x zeros(1,125)]) .* fft([g zeros(1,125)])));
// METHOD 4 (do dai FFT 256 = 2^8)
y4 = real(ifft(fft([x zeros(1,130)]) .* fft([g zeros(1,130)])));

mprintf("Do dai: M1 = %d, M2 = %d, M3 = %d, M4 = %d\n", ..
        length(y1), length(y2), length(y3), length(y4));
mprintf("M2: max |y2 - y1(1:246)| = %g\n", max(abs(y2 - y1(1:246))));
mprintf("M3: max |y3 - y1|        = %g\n", max(abs(y3 - y1)));
mprintf("M4: max |y4(1:251) - y1| = %g, max |y4(252:256)| = %g\n", ..
        max(abs(y4(1:251) - y1)), max(abs(y4(252:256))));

// Do thoi gian trung binh (lap R lan)
R = 500;
tic(); for r = 1:R, y = conv(x, g); end; t1 = toc()/R;
tic(); for r = 1:R, y = real(ifft(fft([x zeros(1,120)]) .* fft([g zeros(1,120)]))); end; t2 = toc()/R;
tic(); for r = 1:R, y = real(ifft(fft([x zeros(1,125)]) .* fft([g zeros(1,125)]))); end; t3 = toc()/R;
tic(); for r = 1:R, y = real(ifft(fft([x zeros(1,130)]) .* fft([g zeros(1,130)]))); end; t4 = toc()/R;
mprintf("Thoi gian TB (us): M1 = %.1f, M2 = %.1f, M3 = %.1f, M4 = %.1f\n", ..
        1e6*t1, 1e6*t2, 1e6*t3, 1e6*t4);

scf(4); clf();
subplot(2,1,1);
plot(0:250, y1, "b"); plot(0:245, y2, "r--");
legend(["Method 1 (conv, dung)", "Method 2 (FFT 246 diem)"], "in_upper_right");
xgrid(color("grey"));
xtitle("Method 2 sai: 5 mau cuoi bi chong len 5 mau dau (aliasing thoi gian)", "n", "y(n)");
subplot(2,1,2);
plot(0:245, abs(y2 - y1(1:246)), "r");
xgrid(color("grey"));
xtitle("Sai lech |y_Method2(n) - y_Method1(n)| (chi khac 0 tai n = 0..4)", "n", "");
