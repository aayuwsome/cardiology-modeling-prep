% Display elements of an array one by one

% Array of values
myArray = [12,-1,17,0.5];

for i=1:length(myArray)
    disp(['Number ' num2str(i) ': ' num2str(myArray(i))])
end