% Determine whether patient is eligible for CRT treatment

nyha = input('What is your NYHA class? ');
distance = input('How far can you walk in 6 minutes (m)? ');
ef = input('What is your left ventricular ejection fraction (%EF)? ');
if (nyha>=3) && (distance<225) && (ef<35)
    disp('Suitable');
else 
    disp('Unsuitable');
end
