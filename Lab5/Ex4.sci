// ===== Exercise 4 : y(n) = 0.7 y(n-1) + x(n) =====
clc; clear;
N = 16; n = 0:N-1;
b = 1; a = [1 -0.7];                    // H(z) = 1/(1 - 0.7 z^-1)
d = zeros(1,N); d(1) = 1;
h = filter(b, a, d);                    // dap ung xung
y = filter(b, a, ones(1,N));            // dap ung voi u(n)
disp("h(0..5) = "); disp(h(1:6));
disp("y(0..5) = "); disp(y(1:6));
mprintf("khop h: %s, khop y: %s\n", ..
        string(max(abs(h - 0.7.^n)) < 1e-9), ..
        string(max(abs(y - (10 - 7*0.7.^n)/3)) < 1e-9));

z = poly(0, "z");
scf(0); clf();
subplot(1,3,1); plzr(syslin("d", z, z - 0.7));   // cuc 0.7, khong 0
subplot(1,3,2); plot2d3(n, h); plot(n, h, "bo");
xtitle("h(n) = 0.7^n u(n)", "n", "h(n)");
subplot(1,3,3); plot2d3(n, y); plot(n, y, "ro");
plot(n, (10/3)*ones(n), "k--");
xtitle("y(n) khi x(n) = u(n)", "n", "y(n)");
