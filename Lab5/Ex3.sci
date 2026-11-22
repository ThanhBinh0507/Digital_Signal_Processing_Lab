// ===== Exercise 3 : kiem chung bien doi Z nguoc theo tung ROC =====
clc; clear;
n = 0:9; d = zeros(1,10); d(1) = 1;
// X1, ROC |z| > 1 : loc xung don vi
x1 = filter([1], [2 -3 1], d);
mprintf("X1 nhan qua: khop = %s\n", string(max(abs(x1 - (1 - 0.5.^(n+1)))) < 1e-9));
// X2, ROC |z| > 2
x2 = filter([1 2 1], [1 4 4], d);
f2 = (n+3)/4 .* (-2).^n;  f2(1) = f2(1) + 1/4;
mprintf("X2 nhan qua: khop = %s\n", string(max(abs(x2 - f2)) < 1e-9));

// ROC hai phia / phan nhan qua: so sanh tong rieng cua chuoi voi X(z0)
m = 1:400; k = 0:399;              // n = -m (phan nhan qua), n = k (nhan qua)
// X1, ROC 0.5 < |z| < 1, z0 = 0.7
z0 = 0.7;
S = sum(-z0.^m) + sum(-(0.5.^(k+1)) .* z0.^(-k));
F = 1/(2 - 3/z0 + z0^(-2));
mprintf("X1 (0.5<|z|<1): chuoi = %.6f, X(z0) = %.6f\n", S, F);
// X1, ROC |z| < 0.5, z0 = 0.3
z0 = 0.3;
S = sum((0.5.^(-m+1) - 1) .* z0.^m);
F = 1/(2 - 3/z0 + z0^(-2));
mprintf("X1 (|z|<0.5)  : chuoi = %.6f, X(z0) = %.6f\n", S, F);
// X2, ROC |z| < 2, z0 = 1
z0 = 1;
S = 1/4 - sum((-m+3)/4 .* (-2).^(-m) .* z0.^m);
F = (1 + 1/z0)^2 / (1 + 2/z0)^2;
mprintf("X2 (|z|<2)    : chuoi = %.6f, X(z0) = %.6f\n", S, F);
// X3, ROC 0.3 < |z| < 0.5, z0 = 0.4
z0 = 0.4;
S = sum(9.75*0.3.^k .* z0.^(-k)) + sum((8.75 + 7.5*m) .* 0.5.^(-m) .* z0.^m);
F = (1 + 1/z0) / ((1 - 0.5/z0)^2 * (1 - 0.3/z0));
mprintf("X3 (0.3<|z|<0.5): chuoi = %.6f, X(z0) = %.6f\n", S, F);
