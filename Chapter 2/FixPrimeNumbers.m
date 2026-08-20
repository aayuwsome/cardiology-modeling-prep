x = 0;
nPrimes = 0;
while (nPrimes < 20)
    if(isprime(x) == true)
        if(x<10)
            x=x+1;
            continue
        end
        disp(x);
        x = x+1;
        nPrimes = nPrimes + 1;
    else 
        x=x+1;
    end
end
