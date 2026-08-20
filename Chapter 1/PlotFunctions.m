radial = linspace(0, 2*pi, 1000);
x = cos(radial);
y = sin(radial);
z = tan(radial);
plot(radial,x, '-b', radial, y,'-r', radial, z, '-y');
title('Plot of sin, cos, and tan waves');
xlabel('x (radians)');
ylabel('Function Value');
legend('sin(x)', 'cos(x)', 'tan(x)');

axis([0, 2*pi, -2, 2]);