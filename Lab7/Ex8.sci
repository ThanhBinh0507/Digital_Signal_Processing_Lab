// ===== Exercise 8 : bon cach tinh tich chap tuyen tinh =====
clc; clear;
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

scf(0); clf();
subplot(2,1,1);
plot(0:250, y1, "b"); plot(0:245, y2, "r--");
legend(["Method 1 (conv, dung)", "Method 2 (FFT 246 diem)"], "in_upper_right");
xgrid(color("grey"));
xtitle("Method 2 sai: 5 mau cuoi bi chong len 5 mau dau (aliasing thoi gian)", "n", "y(n)");
subplot(2,1,2);
plot(0:245, abs(y2 - y1(1:246)), "r");
xgrid(color("grey"));
xtitle("Sai lech |y_Method2(n) - y_Method1(n)| (chi khac 0 tai n = 0..4)", "n", "");
