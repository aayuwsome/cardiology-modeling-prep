x = 0:0.0001:2*pi;
y = zeros(size(x));

for i = 1:length(x)
    y(i) = sin(x(i))+cos(x(i))/2;
end

plot(x,y,'-b');

