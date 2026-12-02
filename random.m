% Analytical Solution

x = (0:0.1:1);
y = (0:0.1:1);

T = sin(pi .* x) .* cosh(pi .* y) ./ (cosh(pi));

plot(T)