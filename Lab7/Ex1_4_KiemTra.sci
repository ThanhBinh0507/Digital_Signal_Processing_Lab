// ===== Exercise 1 - 4 : kiem chung ket qua tinh tay bang fft =====
clc; clear;
// Ex1
mprintf("Ex1a: X = "); disp(fft([20 5]));
mprintf("Ex1b: X = "); disp(fft([3 2 5 1]));

// Ex2: dien cac mau le bang tinh doi xung X(N-k) = conj(X(k)), N = 9
X = zeros(1,9);
X(1) = 3.1; X(3) = 2.5+4.6*%i; X(5) = -1.7+5.2*%i; X(7) = 9.3+6.3*%i; X(9) = 5.5-8.0*%i;
for k = [1 3 5 7]
    X(k+1) = conj(X(9-k+1));
end
mprintf("Ex2: X(1), X(3), X(5), X(7) = "); disp(X([2 4 6 8]));
mprintf("Ex2: max |imag(ifft(X))| = %g (x(n) thuc)\n", max(abs(imag(ifft(X)))));

// Ex3: g(n) = W5^(-2n) x(n)
N = 5; n = 0:N-1;
x = ifft([5 6 1 2 9]);
g = exp(%i*2*%pi*2*n/N) .* x;
mprintf("Ex3: G(k) = "); disp(clean(fft(g)));

// Ex4: tich chap vong 4 diem qua DFT
g = [1 2 1 -1]; h = [0 1/3 -1/3 1/3];
mprintf("Ex4: g (*) h = "); disp(clean(real(ifft(fft(g) .* fft(h)))));
