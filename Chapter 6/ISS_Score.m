clear, close all;
load ais.mat;

% Calculating Injury Severity Score: In ais.mat, we have three structures
% each corresponding to AIS scores of an individual's injuries. We need to
% go through the 6 fields of each structure to find the three highest AIS
% scores, which we will square and add together to produce the ISS

% Lets try to convert the structure into a cell array and then a double
% array and then a sorted array by column to obtain the three greatest ais
% values
cell_ais = struct2cell(ais);
double_ais = cell2mat(cell_ais);
sort_ais = sort(double_ais);

% For each individual's sorted column, calculate ISS by squaring the three
% highest ais scores and adding them together

h = height(sort_ais);
[rows,columns] = size(sort_ais);

for i=1:columns
    a = sort_ais(h-2,i);
    b = sort_ais(h-1,i);
    c = sort_ais(h,i);
    ISS_score = a^2 + b^2 + c^2;
    disp(['The ISS score for patient ' num2str(i) ' is ' num2str(ISS_score)]);
end


