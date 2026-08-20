clear, close all;

load patient_table.mat;

newrow = {"Jane Doe", categorical({'female'}), true, 77};
t = [t; newrow];

t.heart_rate = [75;69;55;80];

for i=1:height(t)
    if((t{i,"age"} >= 70) && (t{i,"vulnerable"} == true))
        disp(t(i,"name"));
    end
end


