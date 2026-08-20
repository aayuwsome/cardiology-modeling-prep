function [peaks troughs] = find_extremes(s)
% Find peaks/troughs in signal 's'
% Usage: [peaks troughs] = find_extremes(s)
%  s: Input signal
%  peaks: Array of indices of peaks
%  troughs: Array of indices of troughs

% error checking
if isempty(s)
    warning('find_extremes: %s','empty list');
end

% Find peaks/troughs: need to check 2 either side ...
len = length(s);
peaks = [];
troughs = [];
for t=3:len-2
    
    % find troughs
    if (s(t-1) > s(t)) && (s(t-2) > s(t-1)) && ...
       (s(t) < s(t+1)) && (s(t+1) < s(t+2))
        troughs(end+1) = t;
    end
    
    % find peaks
    if (s(t-1) < s(t)) && (s(t-2) < s(t-1)) && ...
       (s(t) > s(t+1)) && (s(t+1) > s(t+2))
        peaks(end+1) = t;
    end
end

end
