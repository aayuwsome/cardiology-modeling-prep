% Read 20 numbers from user and display sum of square roots -> modify so
% negative numbers are ignored and entering the number 0 causes the current
% sum to display and then terminate the program

sum = 0;
for x=1:20
    n = input('Enter a number: ');
    if (n<0)
        disp('Ignored!');
        continue
    elseif (n==0)
        break
    end
    sum = sum + sqrt(n);
end
disp(['Sum of square roots = ' num2str(sum)]);