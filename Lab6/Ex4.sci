// ===== Exercise 4 : H(w) cua y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n) =====
clc; clear;
b = 1; a = [1 0.1 0.2];
N = 60; n = 0:N-1;
d = zeros(1,N); d(1) = 1;
h = filter(b, a, d);                       // dap ung xung
disp("h(0..5) = "); disp(h(1:6));

w = linspace(-%pi, %pi, 1000);
H  = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w));
Hd = h * exp(-%i * n' * w);                // DTFT tu dinh nghia
mprintf("khop H(w): %s\n", string(max(abs(H - Hd)) < 1e-9));
[m, i] = max(abs(H));
mprintf("|H|max = %.4f tai w = %.4f rad\n", m, abs(w(i)));

scf(0); clf();
subplot(2,1,1); plot(w, abs(H)); xgrid(color("grey"));
xtitle("Pho bien do |H(w)|", "w (rad)", "");
subplot(2,1,2); plot(w, atan(imag(H), real(H))); xgrid(color("grey"));
xtitle("Pho pha H(w)", "w (rad)", "rad");
