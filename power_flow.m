% Calculate bus voltages
%Using Newton-Raphson Power Flow Solver

function[V,iterations,converged] = power_flow(Ybus, P_load, Q_load, baseMVA, V1)
%Convert loads to power injections per unit(p.u.)
%since loads consume power, injections are negative
P = -P_load/baseMVA; 
Q = -Q_load/baseMVA;

%inital voltage magnitudes and angles(in radians) - all have flat start
Vm= [V1;1;1];
theta = [0;0;0];% now all buses 1.0<0 degrees, where < is phase angle sign

%solver settings
tolerance = 1e-6; max_iter = 50; h=1e-6;
converged = false;
iterations = 0;

%Unknown varables: 
% x = [theta2; theta3; Vm2; Vm3]
x=[theta(2:3); Vm(2:3)];

for k = 1:max_iter
    %power mismatches
    mismatch = calculate_mismatch(x, Ybus, P, Q, V1);

    %checking convergence
    if max(abs(mismatch)) < tolerance
        converged = true;
        iterations = k-1; 
        break; 
    end

    %numerical Jacobian
    J=zeros(4,4);
    for j= 1:4
        x_new = x;
        x_new(j)= x_new(j) +h;
        mismatch_new = calculate_mismatch(x_new,Ybus, P, Q, V1);
        J(:,j) = (mismatch_new - mismatch)/h;
    end 

    %Newton-Raphson correction
    dx = -J\mismatch;
    %Update unknown variables
    x = x+dx;
    iterations = k;
end 
%Final complex bus voltages
Vm=[V1; x(3); x(4)];
theta= [0;x(1); x(2)];
V=Vm.* exp(1i*theta);
end 

function mismatch = calculate_mismatch(x,Ybus, P, Q, V1)

%get unknown variables
theta = [0;x(1);x(2)];
Vm = [V1; x(3); x(4)];

%Complex voltages
V=Vm .* exp(1i*theta);

%Calculated current injections and complex power injections
I = Ybus*V;
S=V.* conj(I);

%Pull active and reactive power
P_calc=real(S);
Q_calc = imag(S);

%Power mismatch at PQ buses
mismatch = [P_calc(2)-P(2); P_calc(3)-P(3); Q_calc(2)-Q(2); Q_calc(3)-Q(3)];
end

