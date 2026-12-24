// ===== Exercise 5 : y(n) = h(n) * x(n) bang bien doi Fourier =====
clc; clear;
N = 40; n = 0:N-1;
x = 0.5.^n;  h = [1 1];
y = conv(h, x); y = y(1:N);                // tich chap truc tiep
yf = 3*0.5.^n; yf(1) = yf(1) - 2;          // y(n) = -2 delta(n) + 3 (0.5)^n u(n)
disp("y(0..4) = "); disp(y(1:5));
mprintf("khop cong thuc: %s\n", string(max(abs(y - yf)) < 1e-9));

w = linspace(-%pi, %pi, 1000);
X = 1 ./ (1 - 0.5*exp(-%i*w));
H = 1 + exp(-%i*w);
Y = H .* X;

scf(0); clf();
subplot(2,1,1);
plot(w, abs(X), "b", w, abs(H), "g--", w, abs(Y), "r");
legend(["|X(w)|", "|H(w)|", "|Y(w)|"]); xgrid(color("grey"));
xtitle("Pho bien do", "w (rad)", "");
subplot(2,1,2);
plot(w, atan(imag(X), real(X)), "b", w, atan(imag(H), real(H)), "g--", ..
     w, atan(imag(Y), real(Y)), "r");
legend(["pha X", "pha H", "pha Y"]); xgrid(color("grey"));
xtitle("Pho pha", "w (rad)", "rad");
