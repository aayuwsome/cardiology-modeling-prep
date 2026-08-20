% Find peaks and troughs in gait tracking data
% Tasks are load in data, identify data type used, display a plot of
% z-coordinates against time, and automatically identify the times of all
% peaks and troughs of the z-coordinates
clear, close all

% load and separate data
load('LAnkle_tracking1.mat');
class(LAnkle)

times = LAnkle.t;
z_coord = LAnkle.z;
class(z_coord)

a = LAnkle.t(1);

% plot data
plot(times, z_coord, '-b');
title('Inferior-superior left ankle motion over time');
xlabel('Time (seconds)');
ylabel('Inferior-superior left ankle motion (mm)');

% find peaks/troughs
[peaks troughs] = find_extremes(z_coord);
peakTimesZ = times(peaks);
troughTimesZ = times(troughs);
