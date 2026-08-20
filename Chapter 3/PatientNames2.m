load patient_strings.mat;

% Get size of patients array
[r,c] = size(patients);

% Initialize output arrays
first_names = [];
last_names = [];

% Create for loop to separate names in patients string array
for i=1:r
    name = patients(i,:);
    full_name = strsplit(name, " ");
    
    first_name = full_name(1);
    last_name = full_name(2);
   
    first_names = [first_names; first_name];
    last_names = [last_names; last_name];
end

% Save output arrays
save('Firstpatientnames.mat', 'first_names');
save('Lastpatientnames.mat', 'last_names');


first_names
last_names
