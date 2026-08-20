prompt = "What is the patient's height in meters? ";
height_meters = input(prompt);
prompt = "What is the patient's weight in kilograms? ";
weight_kg = input(prompt);
bmi = weight_kg / (height_meters^2);
if (bmi <= 18.5)
    disp('Underweight');
elseif (bmi <= 25)
    disp('Normal');
elseif (bmi <= 30)
    disp('Overweight');
else
    disp('Obese');
end
