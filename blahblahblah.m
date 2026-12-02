% a = size(x);
% 
% disp(a)
% 
% Find length of domain
% L = size(FileData(1:end,1));
% L = a(1);
% 
% Find width of domain
% W = size(FileData(1,1:end));
% W = a(2);

function dydx = bvpfcn(x,y)
dydx = zeros(2,1);
dydx = [y(2)
       -y(1)];
end