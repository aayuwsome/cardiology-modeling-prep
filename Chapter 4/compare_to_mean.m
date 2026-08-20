function [l,m] = compare_to_mean(x)
% Usage
%   [l,m] = compare_to_mean(x)
% Input
%   x is a list of numbers
% Output
%   l is the number of values in x less than the mean
%   m is the number of values in x greater than the mean

if (nargin ~=1)
    error('compare_to_mean: %s', 'Wrong number of arguments.');
end

% Function continues as before


m = mean(x);

less_array = find(x < m);
l = length(less_array);

more_array = find(x > m);
m = length(more_array);

end