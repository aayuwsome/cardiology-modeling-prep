answer = 'y';
while (answer == 'y') || (answer =='Y')
    prompt = 'How many random values would you like? ';
    n = input(prompt);
    if (n<=0)
        continue
    end
    for i=1:n
        x=rand;
        disp(['Random number is ' num2str(x)]);
    end
    prompt = 'Do you want to continue?: ';
    answer = input(prompt, "s");
end


