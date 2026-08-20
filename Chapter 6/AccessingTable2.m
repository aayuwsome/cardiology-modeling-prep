clear, close all;

load patient_table.mat;

newrow = {"Jane Doe", categorical({'female'}), true, 77};
t = [t; newrow];

t.heart_rate = [75;69;55;80];

disp(t.name(t.age>=70 & t.vulnerable == true));
