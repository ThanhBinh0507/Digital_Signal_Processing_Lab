// ===== Problem 3.14 : kiem chung bien doi Z nguoc (cau a - i) =====
// Loc xung don vi qua X(z) = B(z^-1)/A(z^-1) va so sanh voi cong thuc dong
clc; clear;
N = 10; n = 0:N-1;
d = zeros(1,N); d(1) = 1;
dn = bool2s(n == 0);                       // delta(n)
c = cos(%pi*n/4); s = sin(%pi*n/4);

B = list(); A = list(); F = list(); ten = [];
// (a)
B($+1) = [1 3];          A($+1) = [1 3 2];
F($+1) = 2*(-1).^n - (-2).^n;                                  ten($+1) = "a";
// (b)
B($+1) = 1;              A($+1) = [1 -1 0.5];
F($+1) = sqrt(2)*(1/sqrt(2)).^n .* sin((n+1)*%pi/4);           ten($+1) = "b";
// (c)
B($+1) = [0 0 0 0 0 0 1 1]; A($+1) = [1 -1];
F($+1) = bool2s(n >= 6) + bool2s(n >= 7);                      ten($+1) = "c";
// (d)
B($+1) = [1 0 2];        A($+1) = [1 0 1];
F($+1) = 2*dn - cos(%pi*n/2);                                  ten($+1) = "d";
// (e)
B($+1) = [1 6 1]/4;      A($+1) = conv([1 -2 2], [1 -0.5]);
F($+1) = 0.85*0.5.^n + sqrt(2).^n .* (-0.6*c + 2.3*s);         ten($+1) = "e";
// (f)
B($+1) = [2 -1.5];       A($+1) = [1 -1.5 0.5];
F($+1) = 1 + 0.5.^n;                                           ten($+1) = "f";
// (g)
B($+1) = [1 2 1];        A($+1) = [1 4 4];
F($+1) = dn/4 + (n+3)/4 .* (-2).^n;                            ten($+1) = "g";
// (h)
B($+1) = [1 0.75 0.125]/4; A($+1) = conv([1 -0.5], [1 -1 0.5]);
F($+1) = 0.75*0.5.^n + (1/sqrt(2)).^n .* (-0.5*c + 0.875*s);   ten($+1) = "h";
// (i)
B($+1) = [1 -0.5];       A($+1) = [1 0.5];
F($+1) = -dn + 2*(-0.5).^n;                                    ten($+1) = "i";

for k = 1:size(ten, "*")
    x = filter(B(k), A(k), d);
    mprintf("(%s) khop cong thuc: %s,  x(0..5) =", ten(k), ..
            string(max(abs(x - F(k))) < 1e-9));
    mprintf(" %8.4f", x(1:6)'); mprintf("\n");
end
