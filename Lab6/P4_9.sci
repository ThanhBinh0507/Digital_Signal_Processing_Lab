// ===== Problem 4.9 : pho bien do va pho pha cau (a), (f), (g) =====
clc; clear;

// X(w) = sum_n x(n) exp(-j w n);  x, n la vector hang
function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

// ve |X| va pha cua X tren cung mot cot
function plotspec(w, X, ttl, col)
    subplot(2, 3, col);
    plot(w, abs(X));
    xtitle("|X(w)| - " + ttl, "w (rad)", "");
    xgrid(color("grey"));
    subplot(2, 3, col + 3);
    plot(w, atan(imag(X), real(X)));
    xtitle("Pha X(w) - " + ttl, "w (rad)", "rad");
    xgrid(color("grey"));
endfunction

w = linspace(-%pi, %pi, 1001);

// (a) x(n) = u(n) - u(n-6)
na = 0:5;
xa = ones(1, 6);

// (f) x(n) = 2 - n/2, |n| <= 4
nf = -4:4;
xf = 2 - nf / 2;

// (g) x(n) = {-2, -1, 0, 1, 2}
ng = -2:2;
xg = ng;

Xa = dtft(xa, na, w);
Xf = dtft(xf, nf, w);
Xg = dtft(xg, ng, w);

// kiem tra voi cong thuc dong
Fa = exp(-%i*2.5*w) .* sin(3*w) ./ sin(w/2);
Fg = -2*%i*(sin(w) + 2*sin(2*w));
mprintf("Sai so cau (a): %g\n", max(abs(Xa - Fa)));
mprintf("Sai so cau (g): %g\n", max(abs(Xg - Fg)));

scf(0); clf();
plotspec(w, Xa, "(a)", 1);
plotspec(w, Xf, "(f)", 2);
plotspec(w, Xg, "(g)", 3);
// xs2png(0, "D:\lab6\Lab6_P4_9.png");
