load dose_data.mat;
p = polyfit(distance,dose,3);
distance_curve = linspace(min(distance), max(distance), 20);
dose_curve = polyval(p, distance_curve);
plot(distance, dose, '-b', distance_curve, dose_curve, '-r');
title('Effective Radiation Dose vs. Distance From Patient in PET Scanning');
xlabel('Distance');
ylabel('Effective Radiation Dose');
legend('Radiation Data', 'Fitted Cubic Polynomial');
expected_dose = polyval(p, 3.25)