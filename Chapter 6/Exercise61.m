clear, close all
c = {'the' ' ' 'cow' ' ' 'jumped' ' ' 'over' ' ' 'the' ' ' 'moon'};
for(i=1:length(c))
    if(mod(i,2) > 0)
        disp(c(i));
    end
end

for(i=1:length(c))
    if(mod(i,2) ==0 )
        disp(c(i));
    end
end

index5 = c{5}
disp(index5(length(index5)));
d = {5, 'six', "seven"};
whos;

