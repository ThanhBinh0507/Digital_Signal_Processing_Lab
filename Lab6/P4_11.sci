// ===== Problem 4.11 : kiem chung y(n) =====
clc; clear;
function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

w  = linspace(-%pi, %pi, 1000);
nx = -3:1;
x  = [1 0 -1 2 3];
X  = dtft(x, nx, w);
Yd = imag(X) + real(X) .* exp(2*%i*w);     // pho mong muon

ny = -5:3;
y  = [0.5, 0, 1-0.5*%i, 2, 1+2*%i, 0, 0.5-2*%i, 0, 0.5*%i];
Y  = dtft(y, ny, w);
mprintf("Sai so lon nhat: %g\n", max(abs(Y - Yd)));   // ~ 1e-15

scf(0); clf();
subplot(2,1,1); plot2d3(ny, real(y)); xtitle("Re{y(n)}", "n", "");
subplot(2,1,2); plot2d3(ny, imag(y)); xtitle("Im{y(n)}", "n", "");
