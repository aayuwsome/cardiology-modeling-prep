function [sys, dia, pulse] = osc_bp(p, peaks)
% osc_bp: This function takes input arrays p and peaks which respectively
% show the amount of pressure exerted on an artery and the corresponding
% oscillatory vibrations of the artery at an interval between diastolic and
% systolic blood pressure of the patient.
%
% Inputs: p and peaks arrays
% Outputs: sys, dia, and pulse variables


% Find Systolic BP
sys_index = find(peaks>0,1,'first');
sys = p(sys_index);


% Find Diastolic BP
dia_index = find(peaks>0,1,'last');
dia = p(dia_index);

% Find Pulse
pulse_index = find(peaks>0)
pulse_times = [];

for i=1:length(pulse_index)-1;
    pulse_time = pulse_index(i+1) - pulse_index(i);
    pulse_times(end+1) = pulse_time;
end

pulse_times
avg_pulse = mean(pulse_times);
pulse = 60/(avg_pulse/20);


end
