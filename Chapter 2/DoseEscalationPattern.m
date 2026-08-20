% Determine the dose escalation pattern of a drug

prompt = "Enter starting dose (mg/kg): ";
startingDose = input(prompt);
f = startingDose;
disp([num2str(f)]);
for i = 1:9
    if (i==1)
        f = f*0.67+f;
        disp([num2str(f)]);
    elseif (i==2)
        f = f*0.5+f;
        disp([num2str(f)]);
    elseif (i==3)
        f=f*0.4+f;
        disp([num2str(f)]);
    else
        f=f*0.33+f;
        disp([num2str(f)]);
    end
end


