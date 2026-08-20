prompt = "What is the patient's height in meters? ";
height_meters = input(prompt);
prompt = "What is the patient's weight in kilograms? ";
weight_kg = input(prompt);
bmi = weight_kg / (height_meters^2);
str = ['Patient BMI = ' num2str(bmi)];
disp(str);