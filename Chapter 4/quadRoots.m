function [root1,root2] = quadRoots(a,b,c)
% Usage: [root1, root2] = quadRoots(a,b,c)
% Input: a,b,c : three numeric arguments representing the coefficients of a
% quadratic equation
% Output: [root1,root2] : array containing the answers to the quadratic
% equation

% Need to determine whether discriminant is complex

discriminant = b^2-4*a*c;
if (discriminant < 0)
    error('quadRoots: %s','Quadratic roots are complex');
end

root1 = (-b + sqrt(discriminant))/(2*a);
root2 = (-b - sqrt(discriminant))/(2*a);

end
