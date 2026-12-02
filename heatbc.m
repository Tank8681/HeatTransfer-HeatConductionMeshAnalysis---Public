function [pl,ql,pr,qr] = heatbc(yl,Tl,yr,Tr,x)

% Left Boundary Coefficients
pl = Tl;
ql = 0;
% Right Boundary Coefficients
pr = Tr - 1;
qr = 0;

end