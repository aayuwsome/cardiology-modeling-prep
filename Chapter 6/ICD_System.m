clear, close all;

diseases = containers.Map;
diseases('Acute sinusitis') = 'Respiratory';
diseases('Coronary Atherosclerosis') = 'Circulatory';
diseases('Epilepsy') = 'Nervous';
diseases('Pneumonia') = 'Respiratory';
diseases('Hypertension') = 'Circulatory';
diseases('Cereberal Ischemia') = 'Nervous';
diseases('Cerebral Palsy') = 'Nervous';
diseases('Heart Valve Disease') = 'Circulatory';

diseases('Acute Bronchitis') = 'Respiratory';;

d = diseases.keys;
for k = 1:length(d)
    fprintf('%s -> %s\n', d{k}, diseases(d{k}));
end






