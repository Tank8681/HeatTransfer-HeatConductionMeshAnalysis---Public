% Thomas Garcia
% Heat Transfer
% Homework: Programming Project

%Clear Workspace Variables
clc; 
clear; 
close all;

% create function

% i = deltaX
% ii = deltaX
% iii = deltaX

% Taylorseries = taylor(PartialDE);

% TInitial1 = diff(x,2);
% TInitial2 = diff(y,2);
% 
% T1 = 1/TInitial1;
% T2 = 1/TInitial2;
% 
% FullEquation = (T1 + T2 == 0);

% HeatEquation = diff(T(x),2);
% HeatEquation2 = diff(T(y),2);
% FullHeatEquation = HeatEquation + HeatEquation2;
% 

% PartialDE = diff(T,x,2) + diff(T,y,2);

% Taylorseries = taylor(FullEquation);


L = 1;
y = linspace(0,L,20);
x = [linspace(0,0.05,20), linspace(0.5,5,10)];

% Symetry Constant
m = 0;
sol = pdepe(m,@pdefun,@heatic,@heatbc,y,x);

colormap hot
imagesc(y,x,sol)
colorbar
xlabel('Distance x','interpreter','latex')
ylabel('Time t','interpreter','latex')
title('Heat Equation for $0 \le x \le 1$ and $0 \le t \le 5$','interpreter','latex')


% 
% var = 0.1;
% 
% TaylorPositiveSeries = taylor(heatpde,var);
% 
% fprintf(TaylorPositiveSeries)
% 


% n = 100;
% 
% TaylorAnswer = Taylor(heatpde,n);
% 
% disp(TaylorAnswer)

% for n = (1:100)
% 
% TaylorAnswer = (diff(heatpde, n))/(factorial(n));
% 
% TaylorAnswer = TaylorAnswer(n) + TaylorAnswer(n+1);
% 
% end



