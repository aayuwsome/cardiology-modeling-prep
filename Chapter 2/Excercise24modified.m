char1 = 'k';

while(char1 ~= 'x')
    num1 = input('Type number ');
    if(num1 < -100) || (num1 >100)
        disp('Enter another number');
        continue
    end

    num2 = input('Type number ');
    if(num2 < -100) || (num2 >100)
        disp('Enter another number');
        continue
    end
    char1 = input('Type character ', "s");

    if(char1 == 'x')
        break
    end

    switch char1
        case '+'
            disp(num1+num2);
        case '-'
            disp(num1-num2);
        case '*'
            disp(num1*num2);
        case '/'
            disp(num1/num2);
        otherwise
            disp('Error');
    end
end


