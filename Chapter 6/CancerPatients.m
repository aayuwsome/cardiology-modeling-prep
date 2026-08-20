clear, close all

% Create an array of structures with two fields, ID and Tumor Grade. 

tumors = {'Grade1','Grade3','Grade1','Grade2','Grade2','Grade3','Grade4','Grade4'};
ordering = {'Grade1','Grade2','Grade3','Grade4'};
tumor_grade = categorical(tumors,ordering,'Ordinal',true)

ID = [123,124,125,456,457,458,678,789];

% Group the categorical and double array into a cell array

patients = {tumor_grade, ID};

% Create a for loop to display the ID numbers of all patients with a tumor,
% whose severity exceeds grade 2

for i=1:length(patients{1})
    if(patients{1}(i) > 'Grade2')
        disp(patients{2}(i));
    end
end



