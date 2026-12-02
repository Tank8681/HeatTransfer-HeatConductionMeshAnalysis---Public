function [] = MeshGeneration

close all
clc

% x = 0:0.1:1;
% y = 0:0.1:1;

% n = 100;

% u = zeros(n, n);
% for h = 1:n
  % u(h,:) = linspace(1,2,100);
% end

% deltaX = 0.1;
% deltaY = 0.1;

% A = (T * diff(x, 2));
% B = (T * diff(y, 2));


% HeatEquationX = A == (T(i + 1, j) - (2 * T(i, j)) + T(i - 1, j)) / ((deltaX)^2);
% HeatEquationY = B == (T(i, j + 1) - (2 * T(i, j)) + T(i, j - 1)) / ((deltaY)^2);

% solve(HeatEquationX,HeatEquationY);

% i = 0;
% j = 0;

% FDE = ((T(i + 1, j) - (2 * T(i,j)) + T(i - 1,j))) + ((T(i, j + 1) - (2 * T(i,j)) + T(i,j - 1)));

% FileData = readtable('Testfile.xlsx');
% Find Dimensions
% a = size(u);

% Find length of domain
% L = size(FileData(1:end,1));
% L = a(1);
L = 1;

% Find width of domain
% W = size(FileData(1,1:end));
% W = a(2);
W = 1;

% Find number of grids if 
% mx = zeros(1,100);
% ny = zeros(100,1);

mx = 100;
ny = 100;

% Find Maximum Numbe of Iterations
iterations = 100000;

% Find Convergence
criteria = 0.0001;


% Making the Mesh

dx = L / mx;
dy = W / ny;


% X Direction Mesh
x(1) = 0;
x(2) = 0.5 * dx;

for i = 3:(mx + 1)
    x(i) = x(i-1) + dx;
end

x(mx + 1) = x(mx) + 0.5 * dx;

% Y Direction Mesh
y(1) = 0;
y(2) = 0.5 * dy;

for j = 3:(ny + 1)
    y(j) = y(j-1) + dy;
end

y(ny + 1) = y(ny) + 0.5 * dy;


% u = [x; y];

% Boundary and Initial Conditions

% X Boundaries
for j = 1:(ny + 1)
    % Left Boundary
    u(1, j) = 0;

    % Right Boundary 
    u(mx + 1, j) = 0;
    
end

% Y Boundaries

for i = 1:(mx + 1)

    % Bottom Boundary
    u(i, 1) = 0;

    % Top Boundary
    u(i, ny + 1) = sin(pi * x(i));

end

% Specify Corners

% Bottom Left
u(1,1) = 0;
% Top Left
u(1, ny + 1) = 0;
% Bottom Right
u(mx + 1, 1) = 0;
% Top Right
u(mx + 1, ny + 1) = 0;



% Initial Conditions

for j = 2:ny
    for i = 2:mx
        u(i, j) = 0;
    end
end




% Now Iterate!

for k = 1:(iterations)
    residual = 0;
    u_temp(:,:) = u(:,:);

for j = 2:ny
    for i = 2:mx
        u(i, j) = (u(i + 1, j) + u(i - 1, j) + u(i, j + 1) + u(i, j - 1)) / 4;
    end
end

% Residual
for j = 2:ny
    for i = 2:mx
        residual = residual + abs(u(i, j) - u_temp(i, j));
    end
end

if (residual < criteria)
    % write(*,*) 'Steady State'
    % fprintf('Steady State');

    % Heat Flux
    for j = 2:ny
        for i = 2:mx
            dudx(i, j) = -( u(i + 1, j) - u(i, j) ) / dx;
            dudy(i, j) = -( u(i, j + 1) - u(i, j) ) / dy;
        end
    end

    for j = 1:(ny + 1)

        % Left Boundary
        dudx(1, j) = 0;

        % Right Boundary
        dudy(mx + 1, j) = 0;
    end

    for i = 1:(mx + 1)

        % Bottom Boundary
        dudx(i , 1) = 0;

        % Top Boundary
        dudy(i, ny + 1) = 0;

    end

    % Specify Corners

    % Bottom Left
    dudx(1,1) = 0;
    % Top Left
    dudy(1, ny + 1) = 0;
    % Bottom Right
    dudx(mx + 1, 1) = 0;
    % Top Right
    dudy(mx + 1, ny + 1) = 0;

    % Countour Plot

%     contour(dudx, dudy, u)
%     colormap turbo
%     xlabel('X','interpreter','latex')
%     ylabel('Y','interpreter','latex')
%     title('Heat Equation for $0 \le X \le 1$ and $0 \le Y \le 1$','interpreter','latex')
%     contour(x, y, u)
    
    % write(101, *) 'ZONE T = "Temperature"', 'I =', (mx + 2), 'J =', ny + 2, 'F = POINT';
    % fprintf('ZONE T  = Temperature, I = %0.0f, J = %0.0f, F = POINT',mx + 2, ny + 2);
    
%     for j = 1:(ny + 1)
%         for i = 1:(mx + 1)
%             % write(101, *) x(i), y(j), u(i, j), dudx(i, j), dudy(i, j)
%             % fprintf('%0.0f, %0.0f, %0.0f, %0.0f, %0.0f', x(i), y(j), u(i, j), dudx(i, j), dudy(i, j))
%         
%         end
% 
%     end

end


end


hold on

% Numerican Plotting

figure(1)
imagesc(x, y, u')
axis equal
axis xy

ylim([0 1])
xlim([0 1])

colorbar

title("Numerical Steady State Heat Equation")

xlabel("x (m)")
ylabel("y (m)")



% Analytical Plotting


xGiven = (0:0.1:1);
yGiven = (0:0.1:1);

[XGiven, YGiven] = meshgrid(xGiven, yGiven);

TGiven = sin(pi .* XGiven) .* cosh(pi .* YGiven) ./ cosh(pi);


figure(2)
imagesc(xGiven, yGiven, TGiven)

axis xy

xlim([0 1])
ylim([0 1])

colorbar

title("Analytical Steady State Heat Equation")

% xlabel("x (m)")
% ylabel("y (m)")

% plot(TGiven)

% Final Statements Proving Steady State

fprintf('Mesh size: %d x %d\n', mx, ny);

fprintf('Grid spacing: dx = %.4f, dy = %.4f\n', dx, dy);

fprintf('Residual: %.6f\n', residual);

fprintf('Convergence criteria: %.6f\n', criteria);

fprintf('Steady state reached after %d iterations.\n', k);










