clear; close all;

% load data
load('radial_displacements.mat');

% Call the function
sttp1 = std_dev_ttp(patient3);

% Display results
disp([' Std dev of time-to-peak displacement = ' num2str(sttp1) 'ms']);

if (sttp1 >60)
    disp('  Patient is dyssynchronous');
else
    disp('  Patient is not dyssynchronous');
end
