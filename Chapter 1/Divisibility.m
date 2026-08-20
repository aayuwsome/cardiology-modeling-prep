% Create an array of multiples of 9 up till 90
multiples = 9:9:90;

% Calculate sums of digits of each multiple of 90
tens = floor(multiples/10); % floor removes decimal; gives us 10s place
ones = mod(multiples,10); % mod calculates remainder of division; gives us 1s place

% Calculate sum of digits
SumsOfDigits = tens + ones;
disp(SumsOfDigits);