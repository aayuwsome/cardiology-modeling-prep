clear, close all

theta = 30;
radial = theta * pi/180;
value1 = sin(radial);
value2 = 1/2;

fprintf('These should be equal: ')
fprintf(' %0.2f and %0.2f/n', value1, value2)

