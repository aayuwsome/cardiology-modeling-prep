% Generate random real numbers for user between 0 and 1, each time asking
% the user if they want to continue. If a "y" is entered, the program
% should display another random number. If not, terminate

%Ask user how many random values they would like; 


answer = 'y';
while (answer == 'y') || (answer =='Y')
    prompt = 'How many random values would you like? ';
    n = input(prompt);
    while (n<=0)
        prompt = 'How many random values would you like? ';
        n = input(prompt);
    end
    for i=1:n
        x=rand;
        disp(['Random number is ' num2str(x)]);
    end
    prompt = 'Do you want to continue?: ';
    answer = input(prompt, "s");
end


