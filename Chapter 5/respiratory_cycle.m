function [avg_rcl] = respiratory_cycle(bellows_data)
% respiratory_cycle: Creates smooth plot of bellows data over time and
% calculates the average length of the patient's respiratory cycle
%   
%   Output: avg_rcl is the average length of the respiratory cycle
%   
%   Inputs: bellows_data is the subset of bellows_data that we use to
%   calculate the avg_rcl and what we use to plot the data.

% Error Detection
if isempty(bellows_data)
    error('bellows_data cannot be empty.');
end


% Determine measurement times (s) of bellows data using fact that signals
% were acquired at rate of 500 Hz. 
n = length(bellows_data);
time = (0:(n-1))/500;

% Smooth signal data to eliminate peaks caused by noise
smooth_bellows = smooth(bellows_data, 500);

% Create a plot with smoothed bellows signal on y-axis and measurement time
% on the x-axis to judge whether smoothing is good
plot(time,smooth_bellows, '-b');
xlabel('Time (s)');
ylabel('Smooth Bellows Data');
title('Plotted Representation of Respiratory Cycles');

% Determine measurement times of all peaks in the smoothed bellows signal.
[peak_indexes, troughs] = find_extremes(smooth_bellows);
measurement_times = time(peak_indexes)

% Find lengths of all respiratory cycles (times between successive peaks)
% and compute average of these times
rcl = diff(measurement_times);

avg_rcl = mean(rcl);