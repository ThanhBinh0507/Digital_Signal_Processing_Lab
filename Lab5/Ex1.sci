// ===== Exercise 1 : dap ung xung cua y(n) - y(n-2) = x(n) =====
// H(z) = 1/(1 - z^-2)  =>  h(n) = 0.5*[1 + (-1)^n] u(n)
clc; clear;
N = 11; n = 0:N-1;
d = zeros(1,N); d(1) = 1;                  // xung don vi
h = filter(1, [1 0 -1], d);                // loc xung qua H(z)
hf = 0.5*(1 + (-1).^n);                    // cong thuc dong
disp("h(n) = "); disp(h);
mprintf("khop cong thuc: %s\n", string(max(abs(h - hf)) < 1e-9));

// Gian do cuc - khong: cuc +1, -1 nam tren duong tron don vi
z = poly(0, "z");
scf(0); clf();
subplot(1,2,1); plzr(syslin("d", z^2, z^2 - 1));
xtitle("Ex1: poles +1, -1 (khong on dinh BIBO)");
subplot(1,2,2); plot2d3(n, h); plot(n, h, "bo");
xtitle("h(n) = 0.5[1+(-1)^n]u(n)", "n", "h(n)");
