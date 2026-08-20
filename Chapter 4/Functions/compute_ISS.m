function ISS_value = compute_ISS(a)
% Usage: compute_ISS(a) -> a is an array of 6 values

b = sort(a);

ISS_value = b(length(b))^2 + b(length(b)-1)^2 + b(length(b)-2)^2;

end



