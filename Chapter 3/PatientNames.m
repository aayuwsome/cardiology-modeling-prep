% First load in 2D array of first and last names
load patient_names.mat;

% Create two new 2D arrays of first names and last names
first_names = [];
last_names = [];

% Make variables of number of rows and columns in patients
[numRows,numCols] = size(patients);

% For every row, separate the first and last name using strfind to find
% space

for i=1:numRows
    name = patients(i,:);

    % Find index of first space
    space = strfind(name, ' ');
    space = space(1);
    
    % Split string into both names
    first_name = name(1 : space-1);
    last_name = name(space+1:end);

    % Pad both strings by making each 20 characters
    l = length(first_name);
    first_name(l+1:20) = blanks(20-l); % Makes first_name array 20 characters and pads it by making every character after the length blanks

    l = length(last_name);
    last_name(l+1:20) = blanks(20-l);

    % Build up output arrays
    first_names = [first_names; first_name];
    last_names = [last_names; last_name];
end

first_names
last_names



