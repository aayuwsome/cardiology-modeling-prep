clear;

load blood_pressure.mat
[sys,dia,pulse] = osc_bp(p,peaks);
disp(['The systolic bp is ' num2str(sys)]);
disp(['The diastolic bp is ' num2str(dia)]);
disp(['The heart rate is ' num2str(pulse)]);