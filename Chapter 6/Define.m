name = 'Joe Bloggs';
heart_rates = [76 72 80 85 110]
cholesterol = 4.3;

patient1 = {name, heart_rates, cholesterol};

class(patient1{1})
class(patient1(1))
class(patient1{2})

name = 'Zhang San';
heart_rates = [60 61 58 59 60 66 64];
cholesterol = 7.0;

patient2 = {name, heart_rates, cholesterol};

patients = [patient1 patient2];

class(patients)
class(patients(2))