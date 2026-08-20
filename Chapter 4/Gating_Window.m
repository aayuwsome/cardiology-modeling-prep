function [high,low] = Gating_Window(bellows_array,efficiency)
% Gating_Window: Obtain high and low signal values from bellows data
%   Input is bellows data from preparatory period in array and a %efficiency
% I feel like using an eff = a/amount

high = max(bellows_array);
minimum = min(bellows_array);
amount = length(bellows_array(:,1));

for i=minimum:high
    a = 0;
    for x=1:amount
        if(bellows_array(x,1) >= i)
            a = a+1;
        end
    end
    if(a/amount <= efficiency)
        low = i;
        break
    end
end

end


    

                

