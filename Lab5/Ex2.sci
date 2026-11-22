// ===== Exercise 2 : tich chap bang conv va bang bien doi Z =====
clc; clear;
// (a) hai tin hieu huu han
x1 = [1 2 3 4 5]; x2 = [1 1 1];
disp("(a) y = "); disp(conv(x1, x2));      // {1,3,6,9,12,9,5}

// (b), (c): cat ngan N mau dau (cac tin hieu deu nhan qua)
N = 12; n = 0:N-1;
// (b) x1 = (1/5)^n u(n), x2 = 2^n u(n)
x1 = 0.2.^n;  x2 = 2.^n;
yb = conv(x1, x2); yb = yb(1:N);
fb = 10/9*2.^n - 1/9*0.2.^n;
mprintf("(b) khop cong thuc: %s\n", string(max(abs(yb - fb)) < 1e-9));

// (c) x1 = n u(n), x2 = 2^n u(n-1)
x1 = n;  x2 = 2.^n .* (n >= 1);
yc = conv(x1, x2); yc = yc(1:N);
fc = 2.^(n+1) - 2*n - 2;
disp("(c) y = "); disp(yc(1:7));
mprintf("(c) khop cong thuc: %s\n", string(max(abs(yc - fc)) < 1e-9));
