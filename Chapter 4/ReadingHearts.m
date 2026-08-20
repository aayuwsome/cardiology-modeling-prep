load heart.txt;
a = heart_healthy(heart);
for(i=1:length(a(1,:)))
    if(a(2,i)==1)
        disp(['Warning - abnormal increase in heart rate at '  num2str(a(1,i))  ' minutes']);
    else
        disp(['Warning - abnormal decrease in heart rate at '  num2str(a(1,i))  ' minutes']);
    end
end



