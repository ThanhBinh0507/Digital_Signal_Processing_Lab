// ===== Problem 4.1 - 4.3 : kiem chung so =====
// Tich phan so bang quy tac hinh thang (inttrap) tren luoi diem day
clc; clear;

// 4.1 : c_k cua song sin chinh luu (A = 1, tau = 1)
A = 1; tau = 1;
t = linspace(0, tau, 20001);
for k = 0:3
    y  = A*sin(%pi*t/tau) .* cos(2*%pi*k*t/tau);
    ck = inttrap(t, y) / tau;
    mprintf("4.1: c_%d = %8.5f, cong thuc = %8.5f\n", k, ck, 2*A/(%pi*(1-4*k^2)));
end
kk = -5000:5000;
mprintf("4.1: sum |c_k|^2 = %.6f, P = A^2/2 = %.6f\n", ..
        sum((2*A ./ (%pi*(1-4*kk.^2))).^2), A^2/2);

// 4.3 : c_k = (1/Tp) Xa(k/Tp) voi tau = 1, Tp = 3
Tp = 3;
t = linspace(-tau, tau, 40001);
for k = 0:3
    y  = (1 - abs(t)/tau) .* cos(2*%pi*k*t/Tp);
    ck = inttrap(t, y) / Tp;
    if abs(ck) < 1e-6 then ck = 0; end   // c_3 = 0 (sai so luoi)
    x  = %pi*k*tau/Tp;
    if k == 0 then s = 1; else s = (sin(x)/x)^2; end
    mprintf("4.3: c_%d = %8.5f, (1/Tp)Xa(k/Tp) = %8.5f\n", k, ck, tau/Tp*s);
end

// Ve pho mat do cong suat |c_k|^2 cua 4.1 va c_k cua 4.3
kk = -5:5;
scf(0); clf();
subplot(2,1,1);
plot2d3(kk, (2*A ./ (%pi*(1-4*kk.^2))).^2); plot(kk, (2*A ./ (%pi*(1-4*kk.^2))).^2, "bo");
xgrid(color("grey")); xtitle("4.1: Pho mat do cong suat |c_k|^2", "k", "");
subplot(2,1,2);
F = linspace(-4, 4, 801); env = zeros(F);
env(F <> 0) = (sin(%pi*F(F <> 0)*tau) ./ (%pi*F(F <> 0)*tau)).^2; env(F == 0) = 1;
plot(F, tau/Tp*env, "k");
kk = -8:8; ck = zeros(kk);
for i = 1:size(kk, "*")
    if kk(i) == 0 then ck(i) = tau/Tp; else
        x = %pi*kk(i)*tau/Tp; ck(i) = tau/Tp*(sin(x)/x)^2; end
end
plot2d3(kk/Tp, ck); plot(kk/Tp, ck, "bo");
xgrid(color("grey")); xtitle("4.3: c_k (vach) tren duong bao (1/Tp) Xa(F)", "F (Hz)", "");
