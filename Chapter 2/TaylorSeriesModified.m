

% Inputting number user chooses to compute for Taylor series
num = input('Choose a number: ');
answer = exp(num);

% Creating value for approximation
a = 1;

% Create logical statement to whether approximation is accurate enough
good_estimation = false;

% Create variable i for index of terms for Taylor Series
i = 1;

% Create a while loop that continues adding terms to Taylor Series until a
% level of within 0.01 approximation is reached
while (good_estimation == false)
    a = a + (num^i)/(factorial(i));
    if(abs(answer - a) > 0.01)
        good_estimation = false;
        i = i+1;
    else
        good_estimation = true;
    end
end

% Display result of Taylor series expansion and display number of terms
% required for approximation to be accurate

disp(['Number of terms to be accurate is ' num2str(i)]);
disp(['Approximation is ' num2str(a)]);
disp(['Real ansswer is ' num2str(answer)]);
