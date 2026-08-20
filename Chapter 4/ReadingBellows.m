load bellows.mat;
prep_phase = bellows(1:5000,1);
[high,low] = Gating_Window(prep_phase,0.25)

a=0;
for i=1:length(bellows(:,1))
    if(bellows(i,1) >= low)
        a = a+1;
    else
        continue
    end
end
final_scan_efficiency = (a/length(bellows(:,1)))*100



