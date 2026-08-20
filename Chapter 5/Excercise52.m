clear, close all

% Get 30 random integers between -10 and 10
vals = randi(21,1,30)-11;
sumOfPositives = 0;

for k=1:length(vals)
    if(vals(k) > 0)
        sumOfPositives = sumOfPositives + vals(k);
    end
end

disp('The sum of the positive values is:')
disp(sumOfPositives)