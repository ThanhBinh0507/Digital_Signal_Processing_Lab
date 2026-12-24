// ===== Exercise 3 : pho bien do va pho pha =====
clc; clear;
w = linspace(-%pi, %pi, 1000);           // mot chu ky DTFT

X1 = 1 ./ (1 - 0.1*exp(-%i*w));           // x1(n) = 0.1^n u(n)
X2 = 1 + exp(-%i*w) + exp(-2*%i*w) + exp(-3*%i*w);

scf(0); clf();
subplot(2,2,1); plot(w, abs(X1)); xgrid(color("grey"));
xtitle("|X1(w)|", "w (rad)", "");
subplot(2,2,2); plot(w, atan(imag(X1), real(X1))); xgrid(color("grey"));
xtitle("Pha X1(w)", "w (rad)", "rad");
subplot(2,2,3); plot(w, abs(X2)); xgrid(color("grey"));
xtitle("|X2(w)|", "w (rad)", "");
subplot(2,2,4); plot(w, atan(imag(X2), real(X2))); xgrid(color("grey"));
xtitle("Pha X2(w)", "w (rad)", "rad");

// kiem tra voi bieu thuc dong
F1 = 1 ./ sqrt(1.01 - 0.2*cos(w));
F2 = abs(sin(2*w) ./ sin(w/2));
mprintf("khop |X1|: %s, khop |X2|: %s\n", ..
        string(max(abs(abs(X1) - F1)) < 1e-9), ..
        string(max(abs(abs(X2) - F2)) < 1e-9));
