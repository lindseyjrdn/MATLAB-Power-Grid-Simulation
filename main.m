% Runs the simulation


%MATLAB Power Grid Simulation
%Main Program

clc;
clear;
close all;

system_data;%load system parameters

%Run power flow
[V, iterations,converged]=power_flow(Ybus, P_load, Q_load, baseMVA,V1);

%Check convergence
if converged
    disp('Power flow converged successfully!');

    fprintf('Iterations: %d\n', iterations);

    %Voltage magnitudes and angle in degrees
    Vm= abs(V);
    theta_deg = angle(V)*180/pi;

    %Showing results
    fprintf('\nBus Voltage Results:\n');

    for i = 1:3
        fprintf('Bus %d: %.6f p.u., %.4f degrees\n',i,Vm(i), theta_deg(i));
    end 
    %adding in lin_losses.m portion
    [P_losses,P_total_loss, I_lines] = line_losses(V,Z12,Z23,Z13,baseMVA);

    %Display line currents
    fprintf('\nTransmission Line Currents:\n');
    fprintf('Line 1-2: %.6f p.u.\n',abs(I_lines(1)));
    fprintf('Line 2-3: %.6f p.u.\n',abs(I_lines(2)));
    fprintf('Line 1-3: %.6f p.u.\n',abs(I_lines(3)));

    %Display transmission line losses
    fprintf('\nTransmission Line Losses:\n');
    fprintf('Line 1-2: %.6f MW\n', P_losses(1));
    fprintf('Line 2-3: %.6f MW\n', P_losses(2));
    fprintf('Line 1-3: %.6f MW\n', P_losses(3));

    fprintf('\nTotal Transmission Loss: %.6f MW\n', P_total_loss);
    % Calculate generator power injection
    I_bus = Ybus*V;

    S_bus = V .* conj(I_bus) * baseMVA;

    P_generation = real(S_bus(1));

    % Calculate total load
    P_total_load = sum(P_load);

    % Verify power balance
    P_balance_error = P_generation - ...
        (P_total_load + P_total_loss);

    fprintf('\nPower Balance Verification:\n');

    fprintf('Generator Power: %.6f MW\n', P_generation);

    fprintf('Total Load: %.6f MW\n', P_total_load);

    fprintf('Total Losses: %.6f MW\n', P_total_loss);

    fprintf('Power Balance Error: %.8f MW\n', P_balance_error);

else 
    disp('Power flow did not converge.');

end 

   