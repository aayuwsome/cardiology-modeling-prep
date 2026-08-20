age_data = load("age.txt");
dbp_data = load("dbp.txt");
sbp_data = load("sbp.txt");
plot(age_data, dbp_data, '.b', age_data, sbp_data, '.r');
xlabel('Age');
ylabel('BP');
title('Systolic and Diastolic Blood Pressure of Various Ages');
legend('Diastolic BP', 'Systolic BP');