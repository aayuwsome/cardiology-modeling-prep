clear, close all;
patient_data = readmatrix('patient_data.txt');

% Determine how many of the oldest patients we want to display data for
n = input('Input a single integer value: ');

% Find the n oldest patients
ages = patient_data(:,2);
sort_ages = sort(ages);

n_oldest = [];

for i=1:n
    n_oldest(i) = sort_ages(length(sort_ages)-(i-1));
end

% Find the patients with the n_oldest ages and display their height and
% weight data
[rows,columns] = size(patient_data);
count = 0;
for i=1:rows
    for a=1:length(n_oldest)
        if(patient_data(i,2) == n_oldest(a))
            count = count+1;
            disp(['The height of patient ' num2str(count) ' is: ' num2str(patient_data(i,3))])
            disp(['The weight of patient ' num2str(count) ' is: ' num2str(patient_data(i,4))])
        else
            continue
        end
    end
end



    
