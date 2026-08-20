% Find peaks and troughs in gait tracking data
% Tasks are load in data, identify data type used, display a plot of
% z-coordinates against time, and automatically identify the times of all
% peaks and troughs of the z-coordinates
clear, close all

% load and separate data
load('LAnkle_tracking2.mat');
class(LAnkle)
l = length(LAnkle)

times = [];
z_coord = [];
for(i=1:l)
    times(end+1) = LAnkle(i).t;
    z_coord(end+1) = LAnkle(i).z;
end

class(times)
class(z_coord)

% plot data
plot(times, z_coord, '-b');
title('Inferior-superior left ankle motion over time');
xlabel('Time (seconds)');
ylabel('Inferior-superior left ankle motion (mm)');

% find peaks/troughs
[peaks troughs] = find_extremes(z_coord);
peakTimesZ = times(peaks);
troughTimesZ = times(troughs);
