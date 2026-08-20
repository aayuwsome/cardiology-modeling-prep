prompt = "What is the first radius of the left-ventricle (mm)? ";
a = input(prompt);
prompt = "What is the second radius of the left-ventricle (mm)? ";
b = input(prompt);
prompt = "What is the height of the left-venticle (mm)? ";
c2 = input(prompt);
c = c2 / 2;

LV_volume_mm3 = 4/3*pi*a*b*c;
LV_volume_mL = LV_volume_mm3 / 1000;
str = ['The volume of the left-ventricle in mm is ' num2str(LV_volume_mm3)];
strr2 = ['The volume of the left-ventricle in mL is ' num2str(LV_volume_mL)];
disp(str);
disp(strr2);
