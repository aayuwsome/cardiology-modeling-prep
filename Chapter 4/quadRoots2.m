function [root1,root2] = quadRoots(d)

a = d(1);
b = d(2);
c = d(3);

discriminant = b^2-4*a*c;
if (discriminant < 0)
    error('quadRoots: %s','Quadratic roots are complex');
end

root1 = (-b + sqrt(discriminant))/(2*a);
root2 = (-b - sqrt(discriminant))/(2*a);

end