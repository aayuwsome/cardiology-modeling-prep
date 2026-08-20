% Test script for evaluate_quadratic.m
clear, close all

x=3;
coeffs = [1 2 1];
y = evaluate_quadratic(coeffs,x);
fprintf('f(%0.1f) = %0.1f\n', x, y)

xs = -1:0.5:3;
ys = evaluate_quadratic(coeffs,xs);
disp(xs), disp(ys)