clc
clear all

A1 = 4.06245;
A2 = 4.07857;
B1 = 1430.377;
B2 = 1501.268;
C1 = -71.355;
C2 = -78.67;


xd = 0.85;
xb = 0.25;

F_N=40;
F_D = 25;

xf = F_N/(F_N+F_D);
[X1,Y1] = xydata(A1,B1,C1,A2,B2,C2);

yfe = find_y(xf,Y1,X1);

slope=(yfe-xd)/(xf-xd);

rmin=slope/(1-slope);

R = linspace(1,8,100);

for i = 1:length(R)
    r=R(i);
    x=xd;
    j=0;
    % Taking feed as saturated liquid: slope of q-line = inf
    xfr = r/(r+1)*xf + 1/(r+1)*xd;
    num1=0;
    num2=0;
    N=0;
while x>xb
    j=j+1;
    if (x>xf)
        y_trays(i,j) = r/(r+1)*x + 1/(r+1)*xd;
        N=N+1;
    else
        y_trays(i,j) = xb + (xfr - xb)/(xf - xb)*(x-xb);
        N=N+1;
    end
    x_trays(i,j) = find_x(y_trays(i,j),Y1,X1);
    x=x_trays(i,j);
end
N=N-1+(y_trays(i,j)-xb)/(y_trays(i,j-1)-y_trays(i,j));
N_trays(i) = N;
end
% graph of reflux ratio vs no. of trays at that particular r
 plot(R,N_trays)

function x=find_x(y,Y1,X1)
for i=1:99
    if y>Y1(i) && y<Y1(i+1)
        y1 = Y1(i);y2=Y1(i+1);
        x1 = X1(i);x2=X1(i+1);
        x=x1 + (y-y1)*(x2-x1)/(y2-y1);
    end
end
end

function y=find_y(x,Y1,X1)
for i=1:99
    if x>X1(i) && x<X1(i+1)
        y1 = Y1(i);y2=Y1(i+1);
        x1 = X1(i);x2=X1(i+1);
        y=y1 + (x-x1)*(y2-y1)/(x2-x1);
    end
end
end