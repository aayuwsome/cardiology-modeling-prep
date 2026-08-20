load bellows_sub.mat;

avg_rcl = respiratory_cycle(bellows_sub);
disp(['The average respiratory cycle length is ' num2str(avg_rcl) ' seconds']);