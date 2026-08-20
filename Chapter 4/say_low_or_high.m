function say_low_or_high()
% Usage: 
%   say_low_or_high

a = rand();
if a < 0.5
    fprintf('low\n')
else 
    fprintf('high\n')
end
end
