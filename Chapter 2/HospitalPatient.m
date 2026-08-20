name = 'Joe Bloggs';
initial1 = name(1);
initial2 = name(strfind(name, ' ') +1);

heart_rates = [76 80 95 84 70];
cholesterol = 4.3;

bradycardia = heart_rates <60
tachycardia = heart_rates > 100

class(name)
ischar(initial1)
isnumeric(initial2)
isa(heart_rates, 'int16')
class(cholesterol)
class(bradycardia)
class(tachycardia)
