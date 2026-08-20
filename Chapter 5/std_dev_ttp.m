function [ttp_SD] = std_dev_ttp(radial)
% std_dev_ttp: Calculates the standard deviation of the time-to-peak for
% each left-ventricular segment defined by the AHA
%   Takes a matrix input of time-to-peak data from a patient and logs the
%   index of the max radial displacement for each segment to calculate the
%   time-to-peak data for each segment. Then, the standard deviation of the
%   time-to-peak data is calculated and outputted. 

nSegments = 17;
peakTimes_array = [];

% Check if second dimension of input array has 17 values by AHA standards
if (size(rad,2)) ~= nSegments)
    error('std_dev_ttp: Expecting exactly 17 columns in the input array.')
end


% Loop over the 17 segments and compute the time-to-peak displacements for
% each one
for seg = 1:nSegments
    [peak, peak_index] = max(radial(:,seg));
    peak_time = (peak_index-1)*30;
    peakTimes_array(end+1) = peak_time;

end

% Return standard deviation of time-to-peak
ttp_SD = std(peakTimes_array);


end
