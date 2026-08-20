% Read in the table of data from subjects who have volunteered for research
% study into a new drug

subjects = table;
subjects.StudyID = '13267033';
subjects.Gender = categorical({'Female'});
subjects.Age = 51;
subjects.Diet = categorical({'Poor'});
subjects.LifeStyle = categorical({'Normal'});
subjects.Cholesterol = 5.5;

newrow = {'18927460', categorical({'Female'}),37,categorical({'Good'}),categorical({'Normal'}),4.2};
subjects = [subjects; newrow];

newrow = {'12666831', categorical({'Male'}),66,categorical({'Poor'}),categorical({'Sedentary'}),6.0};
subjects = [subjects; newrow];

newrow = {'19931878', categorical({'Female'}),27,categorical({'Medium'}),categorical({'Active'}),3.6};
subjects = [subjects; newrow];

newrow = {'11189371', categorical({'Male'}),40,categorical({'Good'}),categorical({'Normal'}),4.8};
subjects = [subjects; newrow];

% For each subject in the table, compute a risk score and add it do a
% columnar array

risk_scores = [];

for i=1:height(subjects)
    risk_score = 100;
    switch subjects{i,"Diet"}
        case 'Good'
            risk_score = risk_score - 20;
        case 'Medium'
            risk_score = risk_score - 10;
    end
    
    switch subjects{i,"LifeStyle"}
        case 'Active'
            risk_score = risk_score - 20;
        case 'Normal'
            risk_score = risk_score - 10;
    end
    
    age = subjects{i,"Age"};
    risk_score = risk_score - (100-age)/2;

    if(subjects{i,"Cholesterol"} <=5)
        risk_score = risk_score - 10;
    end
    risk_scores(i,1) = risk_score;
end

subjects.RiskScore = risk_scores;

% Form and display a new table, which contains the same columns, but only
% those subjects who haven't been excluded from the study

newSubjects = table;

for i=1:height(subjects)
    if(subjects{i,"RiskScore"} <= 60)
        newSubjects(end+1,:) = subjects(i,:);
    end
end
newSubjects

