prompt = "What is your heart rate? ";
heartRate = input(prompt);
if (heartRate < 60)
    disp('You are bradycardic');
elseif (heartRate <= 100)
    disp('Normal heart rate');
else 
    disp("You are tachycardic");
end