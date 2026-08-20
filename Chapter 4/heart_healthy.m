function [sudden_changes] = heart_healthy(a)
% heart_healthy() reads in an array a of heart rate values per minute and
% outputs a matrix of the indices where a sudden change in heart rate is
% displayed (heart rate more than 20% different than average of previous
% five heart rate values) and a value in the second row corresponding to
% that index displaying whether the change was an increase or decrease

sudden_changes = [];

if (length(a) == 0)
    error('heart_healthy: %s', 'Empty array');
end

for i=6:length(a)
    hr_mean = mean(a(i-5:i-1));
    if (a(i) > hr_mean + 0.2*hr_mean)
        sudden_changes(:,end+1) = [i;1];
    elseif (a(i) < hr_mean - 0.2*hr_mean)
        sudden_changes(:,end+1) = [i;0];
    else 
        continue
    end
end

end



        

