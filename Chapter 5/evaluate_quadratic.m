function [ ys ] = evaluate_quadratic(coeffs,xs)
% Usage: evaluate_quadratic(coeffs,xs)
%
% Find the result of calculating a quadratic polynomial with coefficients
% given at the x value(s) given. Return the result in the variable ys which
% must contain the same number of elements as xs. 

ys = zeros(1,length(xs));


a = coeffs(1);
b = coeffs(2);
c = coeffs(3);

for iterations=1:length(xs)
    ys(iterations) = a * xs(iterations).^2 + b *xs(iterations) + c;
end


end
