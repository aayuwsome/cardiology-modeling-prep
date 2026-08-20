% load data
load('radial.mat');

% fit curve
p = polyfit(t, radial, 3);

% determine data used to visualize curve
t_curve = linspace(min(t), max(t), 20);
radial_curve = polyval(p, t_curve);

% Plot original data and fitted curve
plot(t, radial, 'or', t_curve, radial_curve, '-b');
title('Radial myocardial displacement versus time');
xlabel('Time (ms)');
ylabel('Radial Displacement (mm)');
legend('Displacement Data', 'Fitted Cubic Polynomial');

% Determine time index for max relaxation and max contraction
[v,end_diastole_frame] = max(radial);
[v,end_systole_frame] = min(radial);

% Determine values from fitted curve using max relaxation and max
% contraction indexes from data
est_end_dia = polyval(p, t(end_diastole_frame));
est_end_sys = polyval(p, t(end_systole_frame));

% Calculate the estimated difference in the frames between max diastole and
% max systole from fitted curve data
radial_difference = est_end_dia - est_end_sys;

