num = input('Choose a number: ');
a = 1;
for i=1:100
    a = a + (num^i)/factorial(i);
end
a
exp(num)