prompt = "Type a character ";
character = input(prompt,"s");
prompt = "Type a number ";
number = input(prompt);

switch character
    case {'s', 'S'}
        disp(num2str(sin(number)));
    case {'c', 'C'}
        disp(num2str(cos(number)));
    case {'t', 'T'}
        disp(num2str(tan(number)));
    otherwise 
        disp('Invalid character. Please enter ''s'', ''c'', or ''t''.');
end