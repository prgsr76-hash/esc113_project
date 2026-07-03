 function [X1,Y1] = xydata(A1,B1,C1,A2,B2,C2)
% A1 = 4.06245;
% A2 = 4.07857;
% B1 = 1430.377;
% B2 = 1501.268;
% C1 = -71.355;
% C2 = -78.67;
T = 320;
T_old = 320;

tol = 1e-4;
max_itr = 100;

T_arr = zeros(1,100);
P = 1.01325;
X1=linspace(0,1,100);
for j=1:100
    x1 = X1(j);
 for i = 1:max_itr
    f(j) = (10^(A1-B1/(C1+T)))*x1 - (10^(A2-B2/(C2+T)))*x1 + 10^(A2-B2/(C2+T))- P;
    df(j) = log(10)*((10^(A1-B1/(C1+T)))*B1/(C1+T)^2-(10^(A2-B2/(C2+T)))*B2/(C2+T)^2)*x1 + log(10)*(10^(A2-B2/(C2+T)))*B2/(C2+T)^2;

    T = T - f(j)/df(j);
    err = abs(T-T_old);
    T_old = T;

    if(tol>err)
        break;
    end
 end
 T_arr(j) = T;
 P1(j) = 10^(A1-B1/(C1+T));
 Y1(j) = P1(j)*X1(j)/P;
end

plot(X1,Y1);

