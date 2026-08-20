function result = my_factorial(n)
% my_factorial(n) : return the factorial of the integer n


if(n<=0)
    result = 1;
else 
    result = n * my_factorial(n-1);
end


end
