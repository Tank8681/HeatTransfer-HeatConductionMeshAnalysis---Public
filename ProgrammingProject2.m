FileData = readtable('Testfile.xlsx');

% Find length of domain
% L = size(FileData(1:end,1));
L = 10

% Find width of domain
% W = size(FileData(1,1:end));
W = 10

% Find number of grids if 
mx = zeros(1,100)
ny = zeros(100,1)

% Find Maximum Numbe of Iterations
iterations = 100000

% Find Convergence
criteria = 1


% Making the Mesh

dx = L / mx
dy = W / ny


% X Direction Mesh
x(0) = 0
x(1) = 0.5 * dx

for i = [2,mx]
    x(i) = x(i-1)+dx;
end

x(mx + 1) = x(mx) + 0.5 * dx;



% Y Direction Mesh
y(0) = 0
y(1) = 0.5 * dy

for j = [2,ny]
    y(j) = y(j-1) + dy
end

y(ny + 1) = y(ny) + 0.5 * dy;



