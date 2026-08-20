clear, close all;
% Determine the recommended dose for phase II of the trail through data of
% cell array 
% 
% Cell Array(1) -> Array of dose levels for each cohort of three patients
% Cell Array(2) -> 2-D array of logical values, each row of which contains
% three toxicity results of a single cohort of patients. 

load phaseI_data2.mat;

doses = phaseI_data{1};
toxicity_results = phaseI_data{2};

% "3+3" Rule: We can assume that phase I trials continued until at least
% two patients in a cohort experienced significant toxicity

num_trials = height(doses);

% Determine the recommended dose for phase II of the trial from these data

toxic_dose = doses(num_trials,1);

% Robust case: if the first cohort has at least two patients who experience
% toxicity, we need to perform a calculation to find the next lesser dose: 

num_trials_I = false;

if(num_trials == 1)
    phaseII_dose = (toxic_dose)/(1.67);
    num_trials_I = true;
end



% We need to work our way down to find the next lesser dose from the toxic
% dose in our data. 
% 
% We need to keep in mind that if one of three patients
% in a cohort experiences toxicity, the same dose is tried with another
% cohort

lower_dose_found = false;
n = num_trials;

while lower_dose_found == false && num_trials_I == false
    phaseII_dose = 0;
    n = n-1;
    if (toxic_dose == doses(n,1))
        continue
    else
        lower_dose_found = true;
        phaseII_dose = doses(n,1);
    end
end

disp(['The recommended dose for phase II of the trial is ' num2str(phaseII_dose)]);














